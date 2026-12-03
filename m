Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298139;
	b=A04ZKH0GN50glwZoODn2NrQMUBQTofkk9JWnuubFXZs55E7/32cROjLxebinZTVLnDJb
	 ma2LiVxsqsy/49G1IBed4HsIQoYKGSNX47MsqUxervr/Xjad6tuyankdBpHf4c+MjxoYo
	 cGiev+f0vg0S/6Don/haKWfNSZuVnBKyFQm9+cAKwSHsgu/av8OL7JvyLMZMfANqjFugR
	 NsD/lcdjpjTAbjMvL38yAVk6cBM30BrgHYnLREyxoCxujWGQ/jLfFUWIz4cOawrAFAxAk
	 OvRn8if693EA4TdjHFOoDxM0giXm2CL/TWw37zG7rxrS3XYDOgtgQXfFopTtWV4lPdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298139;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kKSk+K1lZ8BA/NuP5ptOPoUUpV4fKGxCjJgOl6oCmGI=;
	b=Nu3J+Yl6PYoHgExyy9hyG0x6AQD/tvxqhmIn3DQZWkWiSKrApgjRyK9hBla2NYYMs2+2
	 oLjuCfX2hMsPTTyD+pR/QF34W34bnwGPAovcejV4jkpEMXYOisBegLK9YEgIxzg7b1XM+
	 7bEEaFhyL8VMmPMXtZxKCaOrbeA+amW+IHvKe9AC7bqCyXYkhuY6lNc43IG5omBfpt9Dv
	 QcXZwetuKckBFrncH4Qzj0dgqB6avgp2LOHwuTXTvyVZQAYw5xtM8o5V3q50q9oBaLp/B
	 stKkC2AUxnYXTloOKrVyLn73AeVre0ibLLmMW92qWXnAI1waWaXVO4TYHwLK09+K0gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkWFkTyv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40F8606A322;
	Thu,  3 Dec 2026 11:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkWFkTyv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0DC91F000C1;
	Thu,  3 Dec 2026 11:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298139;
	bh=kKSk+K1lZ8BA/NuP5ptOPoUUpV4fKGxCjJgOl6oCmGI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XkWFkTyveVp44ll3p7MzpXo4XTCnLbb/JMFf4qHa1eVdCmGzwQWDc0MyeHQADI3av
	 AjCHsWkf2z1kc1Rxbyf1eic1hH6j1+ENWH/jXMPY9S3CHLrALSD5+eciOokiwMb4NK
	 K6EKd7rHjSQN63XrcmaZzSPR4ZO7tONSY3mHXttlxl3UtX3cAXQRhTd4Gucx6Eq5G/
	 QDCcsNkO/fmwIlxT9FHGV7PGq5P4ZVN03oFhtOzhQd1+tfmCx/8RRU3fBs3jTW6LEm
	 GziC/MiQwXl1ogzVOsoy8fSPeZ5pmemd0cSgWBis0zDQimhBhsk7zfCIRG0jQTWzD2
	 Yfm4GfVtwauqw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:41 +0100
Subject: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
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
Message-Id: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1967; i=david@kernel.org;
 h=from:subject:message-id; bh=IP1T7MjtGphxN7M3XfrLxhf+XjSNGN8FrA+qYH1SHIw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6q/fuHrm+d04CjD4vXh0o8Z3KsO567LmRFo/YlpW
 0VDgsirjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACby6h0jw5qlNzoXL1ZbGdCk
 +bttq+zMCcuCOSamvpb7YFHa+efjtGpGhhMTjrl8kaz6FHDGJMDnq3TAX/Eo/alLGl7waVqHKkU
 sYAUA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When truncating a file or punching a hole, hugetlb_vmdelete_list() uses
vma_offset_end() to translate the end of the range in the file to an
address in the VMA, limited to the end of the VMA.

However, the end of the range can lie far beyond the end of the VMA, and
on 32-bit, calculating the address can overflow before we limit it.

Consequently, we might unmap only part of the VMA, or nothing at all. For
example, when punching a hole covering the first 4.5 GiB of a file that
is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
hugetlb_unmap_file_folio() later unmaps the page cache folios, but
anonymous folios in private mappings, and for example poison markers,
stay in the hole.

Let's fix it by checking whether the range ends beyond the VMA before
calculating the address, which also simplifies the code.

This has low urgency, as it requires 32-bit and punching a hole that
extends 4 GiB or more past the start of a mapping. No need to CC stable.

Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to take a range to delete")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 81c5a3efdc4dc..9b2c61339f830 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -363,15 +363,12 @@ static unsigned long vma_offset_start(struct vm_area_struct *vma, pgoff_t start)
 
 static unsigned long vma_offset_end(struct vm_area_struct *vma, pgoff_t end)
 {
-	unsigned long t_end;
+	const pgoff_t nr_pages = end - vma->vm_pgoff;
 
-	if (!end)
+	if (!end || nr_pages >= vma_pages(vma))
 		return vma->vm_end;
 
-	t_end = ((end - vma->vm_pgoff) << PAGE_SHIFT) + vma->vm_start;
-	if (t_end > vma->vm_end)
-		t_end = vma->vm_end;
-	return t_end;
+	return vma->vm_start + (nr_pages << PAGE_SHIFT);
 }
 
 /*

-- 
2.56.1

