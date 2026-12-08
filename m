Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741527;
	b=tzM1wAH7cJuNdJBcRcqQqluQYpzDlquqzMyVH0SolVFESOq5CnhvIU6s6J3uC4ABXmug
	 MjAYMdyW5wxWKNi7S/u1O5leu8Yr6vByu592MpYXXpZCl+zXoa0i45fZyqJtfLAeLeWqs
	 +vXTpzgBS1bY6ZXT9znKDmClPVJQEHo/jLSMOZ4NIxI3kgNqzIi7TPAOys0LvZIPinWw4
	 qjfHsk2FdNre34opJE9qW3CLaKbsfiVNai8dRIbVOD0aIgxwlB94UYivYgRDMEnvFA9H7
	 zCeVQNOx7qE4uM2Fp6c3YusFoYCcajuv7DJuh5g5RX3F4FMx4qZBdnrLdrQ5HXjkEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741527;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JI0SD4rtvlN/EMNagfFUEtLB1wN/Owmj3o4E2jLEnz0=;
	b=DzHh+Qng6SJvwQkT3pqrVNTfV/DAig4NJU72OedRdzjn1gHbs2jzkaPKQMDlQWHRJJ8N
	 1Lw40w5/GpXgCe656ReK1CtVESCQ8XBL8KO3s2UxV00FUjn8lX9vEfqz5A0BOi4KXgPPG
	 SxV482cEIp00VjWDFaq4QhdBdS4p+IXf81FqU+KHsz1J0WlZyTZ26mg+mXZf5aBkCmm6Q
	 M4RZn3BHy3tigbJsS40VxaM3diQyX449G9ZIaP78LnNxTd0X6/ZPrrI5SuE1ZbIzAOpBL
	 zBnRwUeugUwmSy7oLA1FeLlFxfnhyyVgaA/Q8SrTpidorl5cBf1JeJbekhXtS98hoAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz4fXKO4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDEF606A32D;
	Tue,  8 Dec 2026 14:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz4fXKO4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0A21F00936;
	Tue,  8 Dec 2026 14:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741527;
	bh=JI0SD4rtvlN/EMNagfFUEtLB1wN/Owmj3o4E2jLEnz0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Bz4fXKO49MdE9EAOVB8poXyTuqU8rFbSD+M/AFFYkOjIV3KRerJ9ip0Jrrn462pSa
	 j0laJz5BhCaTKjUc+UHsJpW/IJ90Xa/ePg67PESWWvbSQsWdzsp3QjH63fzxmkfY6E
	 klpKC2JHnoChhTDoqzdEfwaz/+BCAOyLZRbnTN8XprLiL34QLjBoY6Tezl9wUJQ1Qp
	 3y/8ew5roPCNSzhJee6xSS0WABZOg4FLJiBckIHSmV5QWPAUlIgOWu4EWUJzwZWRaA
	 LHkLP9F7x56V4TMMoywachcsfal9aDnQoz7DbQInYFoWjK4fK2DKHVD1FBAvcv7p+q
	 YIW6DvtB5Jtvw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:59 +0100
Subject: [PATCH v3 07/33] mm/hugetlb: always mark new page cache folios
 migratable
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
Message-Id: <20261208-hugetlb_fixes_2-v3-7-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4156; i=david@kernel.org;
 h=from:subject:message-id; bh=7SWfIoF/EX+I4g/tivCmScq9Ld0186eOOx8ViynGPhc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMVTlR4ZLY584lUjY8KyWl+reusaQYkXGYJeF4K6F
 C9PaUntKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCKbZBkZDv3LyvzG623TOs3k
 TaavBffe1lMztvxh5lBqWheqr/jxGMM/c0P+n+3XPmuXVtj3qB5d8KU/q+zZbfeHb6S8mmyfLlz
 LCQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

hugetlb_no_page() and hugetlb_mfill_atomic_pte() only set
hugetlb_migratable for a new folio once they installed the PTE.

If they back out after adding the new folio to the page cache, for
example because the PTE changed or is no longer empty, the folio will
stay in the page cache without the migratable flag set.

Later faults will find it as an existing folio and never reset the flag.
Such a folio can never be isolated for migration, which breaks memory
offlining, alloc_contig_range(), longterm pinning and memory failure
handling.

Worse, if the folio is not longterm pinnable, because it resides in
ZONE_MOVABLE or CMA, memfd_pin_folios() and the longterm GUP path retry
forever on -EAGAIN. memfd_pin_folios() cannot even be killed, which will
be fixed independently.

Let's fix it by setting hugetlb folios migratable whenever (1) a new
anon folio gets mapped; or (2) a new folio was added to the page cache,
like hugetlbfs_fallocate() already does.

This has low urgency.

Fixes: cb6acd01e2e4 ("hugetlbfs: fix races and page leaks during migration")
Cc: stable@vger.kernel.org
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index f64c3293fd109..662cb87fe740a 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5972,12 +5972,11 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 {
 	const bool pagecache_folio = vmf->vma->vm_flags & VM_MAYSHARE;
 	u32 hash = hugetlb_fault_mutex_hash(mapping, vmf->pgoff);
-	bool new_folio, new_anon_folio = false;
+	bool folio_locked = true, new_anon_folio = false;
 	struct vm_area_struct *vma = vmf->vma;
 	struct mm_struct *mm = vma->vm_mm;
 	struct hstate *h = hstate_vma(vma);
 	vm_fault_t ret = VM_FAULT_SIGBUS;
-	bool folio_locked = true;
 	struct folio *folio;
 	pte_t new_pte;
 
@@ -5997,7 +5996,6 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	 * Use page lock to guard against racing truncation
 	 * before we get page_table_lock.
 	 */
-	new_folio = false;
 	folio = filemap_lock_hugetlb_folio(h, mapping, vmf->pgoff);
 	if (IS_ERR(folio)) {
 		if (!hugetlb_pgoff_valid(mapping, vmf->pgoff, /* partial= */ false))
@@ -6067,7 +6065,6 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 		}
 		folio_zero_user(folio, vmf->real_address);
 		__folio_mark_uptodate(folio);
-		new_folio = true;
 
 		if (pagecache_folio) {
 			int err = hugetlb_add_to_page_cache(folio, mapping,
@@ -6088,6 +6085,7 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 				goto out;
 			}
 			filemap_invalidate_unlock_shared(mapping);
+			folio_set_hugetlb_migratable(folio);
 		} else {
 			new_anon_folio = true;
 			folio_lock(folio);
@@ -6170,11 +6168,10 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	}
 
 	/*
-	 * Only set hugetlb_migratable in newly allocated pages.  Existing pages
-	 * found in the pagecache may not have hugetlb_migratable if they have
-	 * been isolated for migration.
+	 * We must set hugetlb folios migratable whenever (1) a new anon folio
+	 * gets mapped; or (2) a new folio was added to the pagecache.
 	 */
-	if (new_folio)
+	if (new_anon_folio)
 		folio_set_hugetlb_migratable(folio);
 
 	if (folio_locked)
@@ -6668,6 +6665,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 		if (ret)
 			goto out_release_nounlock;
 		folio_in_pagecache = true;
+		folio_set_hugetlb_migratable(folio);
 	}
 
 	ptl = huge_pte_lock(h, dst_mm, dst_pte);
@@ -6716,7 +6714,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 
-	if (!is_continue)
+	if (!folio_in_pagecache)
 		folio_set_hugetlb_migratable(folio);
 	if (vm_shared || is_continue)
 		folio_unlock(folio);

-- 
2.56.1

