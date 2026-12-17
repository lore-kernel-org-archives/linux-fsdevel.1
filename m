Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531279;
	b=Z5lSTtEuf2kDjQsI/mEdobWr3U0BA3eB5op06jN7zfi6jqUhosb8r3Oh8c3z1VvPF78T
	 TghXCiHTJcUaRZRux0kQ2yqoQv9sDYwIpvmTXRBt6L9BoJvTGofcpxYouE+Yy8ygwhG0e
	 uZJnQPIjc+0JPQ/y4u18Ezjd7LMBnPby/iFwBkVnCBeLVWR7nS/zSIgSg2jdCPSfQq13T
	 BkTUAwAScIqeAcRX3UPur2QM7oUvhHxLy3PYbRjEmyX0smATXaQl2pl9TFwgFs3VAvfV+
	 sgXnpN76+8NhjaScxNmZMgc1suRPqmOx50pP/LijDOe6M2ZNEtcX/Kldj7UXypV2h+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531279;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0GmAm13s7nfWabQhpdGsrWu45q/Z4A2C1VncLpfHRds=;
	b=IXu4MSgqVDz4L1QKGoJHyES7reEtYY2vQRdtMNmZIHPSZQonyXZMT8WEHkUJDptA2omA
	 j4W29pWPMufQRVSds65B1Tgf69OKRkHqk+FwpmMF+TaiHV1sP/vdQTF4Gik40Y9z3uJX6
	 71sSPXggrTBl3pffrlv9kcKPHCB5Z/sdjOA+T8kowcoTRB1vQtJEr63vchET6IZ5nIS3T
	 TzH0mjwn1MrVtCgH/W0oihbEDq0/6yq018F8+NHeQfYYHxab206d2uqSd4e5GMrFYpmiO
	 +BBNk4e/Qo0zeQgvAjPc8GvO8gZNcQJf6s6osgRhyl6FOdw8Qg/LvVkWuxJXCU7qj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPTNq12h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BAD606A31D;
	Thu, 17 Dec 2026 18:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPTNq12h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38EE31F000DB;
	Thu, 17 Dec 2026 18:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531279;
	bh=0GmAm13s7nfWabQhpdGsrWu45q/Z4A2C1VncLpfHRds=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jPTNq12h2lMYDEY255KrSKakcwkci4PrfH5MGCrAyfIsvM2jQOAJxBpRBNGVpXFxA
	 mwYKO5CUAibP/KsZhkv2EWgAwYxArwTe6Uyt128Mei9TRAmfqLl6qIAt1j/tT/Fr8Z
	 TUkgYm130XqcguVCcErKYDxqNAnCxXU/OW+bdUwYImM+X5VO/RB1P/sqOUn6NGfVk9
	 GM4KsUnPbplR9/5BwvRFtTUVv2362im68ZaJGXxu8KaRGLRUrLjXqlVBu0x393pB4k
	 3wDmbz19PT2yRIU+mHw1igAT6HAYM8B8XKLXAhemuZENq+NMlG46J2f+ENulBdkrT+
	 urkMLWg98shcA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Thu, 17 Dec 2026 18:14:16 +0000
Subject: [PATCH v2 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial
 hugetlb page
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sashiko-bug-fixups-v2-3-87011d1a841f@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
In-Reply-To: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2299; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Kvd8b+uAj0/pyTDvLwYzm3YnkTSx7qsSj2eM89SIf7A=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJV1Gpeqop+k034xuV8nFN22vJvIa1noh/IXjHl0/1/f
 9083lnyHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZiI03pGhuP7spPSf4oasxnP
 bVjIGr3cZfqxXyJt2SvmuRzva/srLcDw3/uYec3DaZftdz17LfPzYiPLPuna7PMtflqbUv8XrHw
 mxAYA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

When using the PAGEMAP_SCAN ioctl specifying PM_SCAN_WP_MATCHING, hugetlb
pages cause a bit of a headache in do_pagemap_scan().

This ultimately calls (via the pagewalk API) pagemap_scan_hugetlb_entry(),
and if a written hugetlb page does not fit within the remaining
max_pages budget (i.e. a partial hugetlb page), it skips the range by
resetting walk_end to the start of the page.

However, when it does this, it still returns 0, so the walk continues.

Subsequent smaller entries may still fit, meaning that pages beyond
walk_end are reported and write-protected, and walk_end may then be
overwritten such that the hugetlb page is skipped altogether.

Fix this by returning -ENOSPC to stop the walk.

Since the range was reset, do_pagemap_scan() would then retry from the
same hugetlb page indefinitely.

To avoid this, introduce a stop field in struct pagemap_scan_private, set
it at this point, and terminate the loop there, if set.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 fs/proc/task_mmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index e3d894ed2b91..3c44997b0644 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -2318,6 +2318,7 @@ struct pagemap_scan_private {
 	struct page_region *vec_buf;
 	unsigned long vec_buf_len, vec_buf_index, found_pages;
 	struct page_region __user *vec_out;
+	bool stop;
 };
 
 static unsigned long pagemap_page_category(struct pagemap_scan_private *p,
@@ -2896,7 +2897,8 @@ static int pagemap_scan_hugetlb_entry(pte_t *ptep, unsigned long hmask,
 		/* Partial HugeTLB page WP isn't possible. */
 		pagemap_scan_backout_range(p, start, end);
 		p->arg.walk_end = start;
-		ret = 0;
+		p->stop = true;
+		ret = -ENOSPC;
 		goto out_unlock;
 	}
 
@@ -3178,7 +3180,8 @@ static long do_pagemap_scan(struct mm_struct *mm, unsigned long uarg)
 		if (ret != -ENOSPC)
 			break;
 
-		if (p.arg.vec_len == 0 || p.found_pages == p.arg.max_pages)
+		if (p.arg.vec_len == 0 || p.found_pages == p.arg.max_pages ||
+		    p.stop)
 			break;
 	}
 

-- 
2.56.1

