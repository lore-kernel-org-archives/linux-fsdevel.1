Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741810;
	b=326NBaFxMvaZbjdR25FTg6Q/2OmRIkiVi0lLZ9sYtwucmgzNSBg2d/+IYpJfsZ7JY/4x
	 lg95BaXUy39hxSzH25i+vePZZql41M+uhuRKAXooiIJb3m0I/1yfv/Z+Bu6s5BgbJ+EHJ
	 PBDELAXsMuaiWepBe1zOy9FFTio6jmhHy6orrw2Wp7oY8heONDFtUgE/7SbDgc/JpjwFD
	 2a90Jpm/Sdnrt5dLq9LssA2/fYxTb1E5qx1/EDHX1i9ugGjYf2YSv2fKKS2f1XxGiCbxA
	 8VVlHGfoqJTnQC03bOTlE05oMV+9e8xOjs+Oajxd+om27iNnFSStUCMKDSGCpVefOBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741810;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NrmKniGWDJ/vwDONbPBJJOKyJLjvhF0E79jhQWqpQkM=;
	b=OaVFjtAriuRvdeo7+1ry66zO1232U0gWaO1KX9NtxoE+wpZp1OU/Xk7SnJOnZT4t6Wpo
	 1F4FP0buoBwrwvamnlvDNRekiABJWzdQ/rnR+RaB0mQ0pG7pb29OqUdzWAqXWKMgSggmU
	 4l5899uT271mgiI5Pma0CbM1msSxDLMR26oETSj+CuA4uEDEQV5VOp4tzJVI93h0OmPQs
	 N5/jZm91jtgrBIXLVJJycz4OqNDT2L54awMYLVWR8GXwoxD8T7Qgsq9QjVW6TLoPzLo2t
	 27sEb5WOyukDVtWOemc8uOtN1hY5nYpkzFynkSPtQ2z1AlziSy1id2tzl+8Y2Rzuq5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBPio8c3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53A4606A31D;
	Tue,  8 Dec 2026 14:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBPio8c3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3CEE1F00A12;
	Tue,  8 Dec 2026 14:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741809;
	bh=NrmKniGWDJ/vwDONbPBJJOKyJLjvhF0E79jhQWqpQkM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aBPio8c39sbpWekU/zSWdTMjXE0vy7sHCcBG6EvABANj5XxctRjgdVl3l6ocu5DxP
	 XZevTqTboeAtGloYNLZG+z8r79HTWSgxYUEs8VJT6qqS2F6HOYfGGa9vM2ukWUO05T
	 VboOk2xu7K5XNLXmIFmv1r9Ffiaz1pETsC1kmFVomEDX8olh5CuiW0Y9BxJkENnVMn
	 lw9Lkd7IvEJWo39CEY+qi1aDLd5cb7dgL886VKaokGw/qAwKw59U78P2d1caQDEsfG
	 toQS6i5U7sdHIBQALzqBOWAmgfAjh7uP1rQa53T573LFN4tqKade3o5JNAyOr64CCb
	 mR3SgFn/7J4Qw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:18 +0100
Subject: [PATCH v3 26/33] mm/hugetlb: don't share page tables of a VMA
 during mprotect()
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
Message-Id: <20261208-hugetlb_fixes_2-v3-26-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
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
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3223; i=david@kernel.org;
 h=from:subject:message-id; bh=rrlzbCUGz++Pd04YgMGB+8P8h8z5463iV+oDk0zPUBw=;
 b=kA0DAAgWx+nLGEVVu3kByyZiAGsYGRqgu9B+z3w7uVNox8K+N44E7kCyg9pmp8FfVdaY1/f4v
 Ih1BAAWCAAdFiEEUlPfMOnprn17Rg4Dx+nLGEVVu3kFAmsYGRoACgkQx+nLGEVVu3kxPgEA3XA8
 Pl+XE6CNXKjVlYtEDIRlaewUOXzytqSP60raVX4A/R6dQ3LPQ8elI1MCJibO4vlRgv2AHyejFFp
 JuYXzmxwE
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When mprotect() of a shared hugetlb mapping races with a hugetlb fault
in another process that can share the same PMD table, we can end up with
page table entries that don't match the VMA flags, such as writable ones
in a PROT_READ mapping or PROT_NONE ones in accessible VMAs.

huge_pmd_share() takes i_mmap_rwsem and shares a PMD table if the flags
of the two VMAs match, so while that lock is held the entries in a
table have to match the flags of its VMA.

However, mprotect_fixup() stores the new flags without i_mmap_rwsem, and
only hugetlb_change_protection() takes it. A fault in between shares a
table that still has the old entries, and the walk then unshares the
table instead of changing them:

    process A                        process C
    VMA is RW, entries are RW        VMA is R, PUD is empty
    =========================        ======================
    mprotect_fixup()
      VMA flags = R
                                     huge_pmd_share()
                                       i_mmap_lock_read()
                                       flags match, take A's table
                                       i_mmap_unlock_read()
      hugetlb_change_protection()
        i_mmap_lock_write()
        huge_pmd_unshare()
          clear A's PUD, return 1
        skip the entries
                                     VMA is R, entries are RW

mprotect() changes both the flags and the entries while holding the
mmap lock in write mode.

Let's fix it by only sharing the page tables of another VMA if we can
try-read-lock the mmap lock of its mm. If the trylock fails, we simply
try the next VMA, or allocate our own page table.

A trylock is fine, as we hold i_mmap_rwsem, which is usually taken under
the mmap lock.

This has medium urgency, as it can result in endless page fault loops if
mprotect() races with PMD table sharing and we end up with PROT_NONE
entries in accessible VMAs. If the kernel accesses such memory, for
example in copy_to_user(), the loop happens in the kernel and the task
cannot be killed.

Fixes: 39dde65c9940 ("[PATCH] shared page table for hugetlb page")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 827b480894ee3..67b33d732e136 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -7300,15 +7300,23 @@ pte_t *huge_pmd_share(struct mm_struct *mm, struct vm_area_struct *vma,
 		if (svma == vma)
 			continue;
 
+		/*
+		 * Stabilize the svma flags, as mprotect() changes flags
+		 * before adjusting page tables.
+		 */
+		if (!mmap_read_trylock(svma->vm_mm))
+			continue;
+
 		saddr = page_table_shareable(svma, vma, addr, idx);
 		if (saddr) {
 			spte = hugetlb_walk(svma, saddr,
 					    vma_mmu_pagesize(svma));
-			if (spte) {
+			if (spte)
 				ptdesc_pmd_pts_inc(virt_to_ptdesc(spte));
-				break;
-			}
 		}
+		mmap_read_unlock(svma->vm_mm);
+		if (spte)
+			break;
 	}
 
 	if (!spte)

-- 
2.56.1

