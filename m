Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344659;
	b=rqfoAplsf6hrD78MIHhVKOhRRwicj9Hc2q9EJpE3S+oFtdM0dGugsJwbSkc86xY4w7ed
	 eh6D2hkOAAdbCa2RixuQDsVOVyUMXqNxndf2thEgcRImcFMEAPN72klViE6KTP0jGBdsT
	 8uTE6TUD77AWshTRj9ipndqPAom059ymXLat3nSiwpZMiSyiO5LDXdC+kE3vko4x38XBA
	 3qiac3Cf2uBOWDfJ4oa/KqUdTJOlfQvuy9jME8611f5OGI6o1vg95qist+Aj3WysomPt5
	 SkLS7g3jqYfoQ9t9BghUtmQwhh12Co7CREkKUHYvfnFMYZRfz/p/MRYQUzZ0IzBsPmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344659;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=q3/5GSAEh19Cmb0aBXE6r60oVwGjR6PO0xNjcwKtGOM=;
	b=l32VVe9FBPB2OpfutdFByWnlbk0jSvwFkauMRXnJ5ISvP5ovmhRus49qT5PPyZAzgj6a
	 gyORso7EQGCmT4RmhYzdCkfcmbMGa/bxrev+vkqCL6PhzFxHOJtpVBWYmZ2V4B37QABqM
	 3xxTtAtvtpqDlu90jd0mSze3I3WpCiyky1mlSs5reXPMqvg7UqGe7PXY16eyBS6SkiMXl
	 7Ab+OcJcpSSl4Z2Ce/Hbgm5O1MVenMBF06R6uLt0mjdYSTDGpB54zYjBR5yqHITneUAiR
	 nHw+nYmgKdkvf4UJocVVlCZ1r7wK92P/v9UvCg7DxkMW/nOGmKz1cb9dxIRPr3xL3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NknQIFlN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04244606A31D;
	Tue, 15 Dec 2026 14:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NknQIFlN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E86AF1F01564;
	Tue, 15 Dec 2026 14:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344658;
	bh=q3/5GSAEh19Cmb0aBXE6r60oVwGjR6PO0xNjcwKtGOM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NknQIFlN2JbCnveEoNUWnWO3my0CJIggFlxagY/5h5QKYd+u7YJcv91vLcE4cYr/3
	 BQUk/EqWTsyCLTSdtOArovObW/npwQvqDtKfNvkL4YAwaWAunmu+JCshrLQj6nihd9
	 /3DuP2lbZyRHoRCWBoqbBhAwXNoml8dhnbkEtt5O/6yfAPo42Vd7krcTyURUcCzeek
	 Gb/3KBT0690ZZQGxdgu4QLbNySy6akJUAKFEnNRf7o9eM0EdW0NzPksX+MfCAOJOmh
	 pv2wm00O66vaFGQBHTfjNYsrpHA3kjgYpJLlyVA1A/0ArwiM6ktX+a7SiDaLJHpVSI
	 Rq+DSmmW1PhGA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 14:22:49 +0000
Subject: [PATCH 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial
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
Message-Id: <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1948; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Rb1NYV0aLsu7e2pMYazsegfniQLUhYDgq297Sp2GQq4=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVfUunr1/V+8n7+vuwiZ3XAnWdbxjL2/iKvss9Ne9Di
 QK/ttqZjlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEwkzJORYbve/wmdWz3zov1W
 WzP5XJXu38fzNvXKjykdmi8sXhS0lTP89+76eeHNO56Ir5MNJbUNjpo9uFlkKz4t8bHFLdZHVSH
 szAA=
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
same hugetlb page indefinitely, so also terminate the loop there if the
walk made no progress.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 fs/proc/task_mmu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index e3d894ed2b91..4fb8f26985d2 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -2896,7 +2896,7 @@ static int pagemap_scan_hugetlb_entry(pte_t *ptep, unsigned long hmask,
 		/* Partial HugeTLB page WP isn't possible. */
 		pagemap_scan_backout_range(p, start, end);
 		p->arg.walk_end = start;
-		ret = 0;
+		ret = -ENOSPC;
 		goto out_unlock;
 	}
 
@@ -3178,7 +3178,8 @@ static long do_pagemap_scan(struct mm_struct *mm, unsigned long uarg)
 		if (ret != -ENOSPC)
 			break;
 
-		if (p.arg.vec_len == 0 || p.found_pages == p.arg.max_pages)
+		if (p.arg.vec_len == 0 || p.found_pages == p.arg.max_pages ||
+		    p.arg.walk_end == walk_start)
 			break;
 	}
 

-- 
2.56.1

