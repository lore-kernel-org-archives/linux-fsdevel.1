Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755467;
	b=kwOW3Un8hcvMCSGpVQStX6qwXoDlpUgPb6A2qKdkVhD5QaMNFLTllJWQX++f1WpKqiv8
	 Ke8+t2CciiGfD1cUxI4tPWvbYzFPA83fF4JZvs0W+JlbVKRMD2zoRqn/LO4IL0ivzIuEq
	 Fzw1sR6wTbM2EG9ZnIFceCdRCpOLHrMKgRT3ZA+bJiAW9RqR6upWDwlyrJ9xmCO3m62cq
	 2g6H0KnuzGHcRF+YLnBLIqAg/dvAHAOoJQMv8vEgaAmfAU9xw0Aw4DcuqaYTo92M0VH/Z
	 8a8ynN5TBmiMGTIDxW+fYffUS9U7JVgvrmxNoelL3+WY36hjkwoG3XRKYKwG1ed/L1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cVGbkOUeqv1vdal9hFcoZjkYaUKQcf5xuFd9V2jEPfQ=;
	b=Rxvks5kXtu0U9+V/FNDa0bri+hW09anlk9DjwahoFDLmvkFKouSOgikFAdRQIOMB++uc
	 iqNI6MXD2doFBpb//U7k8xlAeU0VxOmir0p/vjlePZeyH2anGPA8DlBnHhOho/g3FUzRi
	 2LdH2hFgHiji+fBz9zbg4oVULvc09llaoV56b4R10cvnfyBKzGake5Dm2NpWv9koDnA6C
	 pcytJ/vcqaKhxMl5vr6pvRhzPxl/+/gXDufEjGFtcsJGKCslsAq3l1h7EoA2ON9nDKc2J
	 tF8c38SahzsaP5OA0kOknFekNYPhyP5no2seh/XnIbXDflxJlD5OejKCgrmaMTHo8Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FjoUJ5Rt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0269606A32F;
	Tue,  8 Dec 2026 18:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FjoUJ5Rt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5951F00936;
	Tue,  8 Dec 2026 18:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796755466;
	bh=cVGbkOUeqv1vdal9hFcoZjkYaUKQcf5xuFd9V2jEPfQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FjoUJ5RtoP39EGKfO2KpB3D/rzPzYZmBVuVg4CubaXS63p4Az5H0bi9yrtfD9F6ql
	 IKJ0f18iHPoOkp3SwniC7qyw5ep4l1qCqRKnBM8i+FpIVr9YA+oS6gFyJTVzbDGXEW
	 IIiuqmJD+47Rv2AiPfyVnZGImd8f3ap47CogcvBY=
Date: Tue, 8 Dec 2026 10:44:24 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador
 <osalvador@kernel.org>, Hongfu Li <lihongfu@kylinos.cn>, Jinmeng Zhou
 <jinmengzhou22@gmail.com>, Mina Almasry <almasrymina@google.com>, Davidlohr
 Bueso <dave@stgolabs.net>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Vivek
 Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, Hugh
 Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, Andy
 Whitcroft <apw@canonical.com>, Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>, Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, Yang
 Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, Rik van
 Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, Lance Yang
 <lance.yang@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, Peter Xu
 <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau
 <kas@kernel.org>, Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, Hongbo Li
 <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, Zi Yan
 <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim
 <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, Matthew
 Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-mm@kvack.org,
 linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Johannes
 Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>, Jiaqi Yan
 <jiaqiyan@google.com>, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 linuxppc-dev@lists.ozlabs.org, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>
Subject: Re: [PATCH v3 00/33] mm/hugetlb: various fixes (2)
Message-Id: <20261208104424.b4e51f61fe6b628c73a9b7a2@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 08 Dec 2026 15:49:52 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> Hi,
> 
> this is a bunch of hugetlb fixes, which I didn't want to send separately
> to not cause a mess on the list. Most of them are from Sashiko reports,
> and some found while working on them. Chris reported quite some as well.
> 
> I was able to reproduce and test most of them.
> 
> Based on the same base as v1 and v2 for simplicity.

Updated, thanks.

> Changes in v3:
> - Collected tags (thanks!).
> - Dropped "mm/hugetlb: wait for deferred frees before failing an allocation".
>  - Shaky and not worth it.
> - Dropped "hugetlbfs: don't skip private VMAs when unmapping on truncation"
>   and "mm/hugetlb: serialize private faults with truncation", I'll send
>   reworked versions separately.
> - "mm/hugetlb: return the reservation to the subpool on error"
>   - Fixed the Fixes: tag.
>   - Updated the HPG_restore_reserve comment.
> - "mm/hugetlb: free surplus folios of other nodes on free"
>   - Don't free surplus folios of other nodes when freeing hwpoisoned
>     folios or folios in isolated pageblocks.
> - "hugetlbfs: don't overflow the end of the unmap range on 32-bit"
>   - Updated the comment above vma_offset_start().
> - "mm/hugetlb: only check PMD table sharing for PMD-sized folios"
>   - Updated the folio_maybe_mapped_shared() documentation.
> - Added "mm/hugetlb: don't unshare PMDs without PMD table sharing".
> - Link to v2: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org

Here's how v3 altered mm.git:

 fs/hugetlbfs/inode.c    |   16 +++++++---------
 include/linux/hugetlb.h |    4 ++--
 include/linux/mm.h      |    4 ++--
 mm/hugetlb.c            |   38 +++++++++++++++++++-------------------
 mm/rmap.c               |    2 +-
 5 files changed, 31 insertions(+), 33 deletions(-)

--- a/fs/hugetlbfs/inode.c~b
+++ a/fs/hugetlbfs/inode.c
@@ -482,16 +482,10 @@ hugetlb_vmdelete_list(struct address_spa
 	 */
 	mapping_rmap_tree_foreach(vma, mapping, start,
 				  end ? end - 1 : ULONG_MAX) {
-		const bool need_vma_lock = __vma_shareable_lock(vma);
 		unsigned long v_start;
 		unsigned long v_end;
 
-		/*
-		 * We only need additional VMA locking here for PMD table
-		 * sharing, which synchronizes on the shareable lock. Other VMAs
-		 * never share PMD tables, so we can unmap them without it.
-		 */
-		if (need_vma_lock && !hugetlb_vma_trylock_write(vma))
+		if (!hugetlb_vma_trylock_write(vma))
 			continue;
 
 		v_start = vma_offset_start(vma, start);
@@ -499,8 +493,12 @@ hugetlb_vmdelete_list(struct address_spa
 
 		unmap_hugepage_range(vma, v_start, v_end, NULL, zap_flags);
 
-		if (need_vma_lock)
-			hugetlb_vma_unlock_write(vma);
+		/*
+		 * Note that vma lock only exists for shared/non-private
+		 * vmas.  Therefore, lock is not held when calling
+		 * unmap_hugepage_range for private vmas.
+		 */
+		hugetlb_vma_unlock_write(vma);
 	}
 }
 
--- a/include/linux/hugetlb.h~b
+++ a/include/linux/hugetlb.h
@@ -592,8 +592,8 @@ hugetlb_get_unmapped_area(struct file *f
  * HPG_restore_reserve - Set when a hugetlb page consumes a reservation at
  *	allocation time.  Cleared when page is fully instantiated.  Free
  *	routine checks flag to restore a reservation on error paths.
- *	Cleared when allocating for a CoW mapping using a subpool
- *	reservation, which the free routine returns to the subpool.
+ *	Cleared when allocating using a subpool reservation, which the
+ *	free routine returns to the subpool.
  *	Synchronization:  Examined or modified by code that knows it has
  *	the only reference to page.  i.e. After allocation but before use
  *	or when the page is being freed.
--- a/include/linux/mm.h~b
+++ a/include/linux/mm.h
@@ -3199,8 +3199,8 @@ static inline size_t folio_size(const st
  *    #. If the folio might get mapped in the (near) future (e.g., swapcache,
  *       pagecache, temporary unmapping for migration).
  *    #. If the folio is mapped differently (VM_PFNMAP).
- *    #. If hugetlb page table sharing applies. Callers might want to check
- *       hugetlb_pmd_shared().
+ *    #. If hugetlb page table sharing applies. Callers might want to use
+ *       hugetlb_folio_maybe_mapped_shared().
  *
  * Return: Whether the folio is estimated to be mapped into more than one MM.
  */
--- a/mm/hugetlb.c~b
+++ a/mm/hugetlb.c
@@ -1838,8 +1838,13 @@ void free_huge_folio(struct folio *folio
 	 * folios on other nodes that are no longer required, as reservations
 	 * are global and surplus folios are per node. So free another folio
 	 * instead.
+	 *
+	 * Don't do that if this folio cannot be allocated, because it is
+	 * hwpoisoned or in an isolated pageblock: we would replace a usable
+	 * free folio by an unusable one.
 	 */
-	if (h->surplus_huge_pages &&
+	if (h->surplus_huge_pages && !folio_test_hwpoison(folio) &&
+	    !is_migrate_isolate_page(&folio->page) &&
 	    h->free_huge_pages > h->resv_huge_pages)
 		surplus_folio = remove_pool_hugetlb_folio(h, &node_states[N_MEMORY],
 							  /* acct_surplus= */ true);
@@ -3220,9 +3225,6 @@ static struct folio *__alloc_hugetlb_fol
 	};
 
 	folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
-	/* Wait for deferred freeing and retry once before giving up. */
-	if (IS_ERR(folio) && flush_work(&free_hpage_work))
-		folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
 
 	mpol_cond_put(mpol);
 
@@ -5997,7 +5999,6 @@ static vm_fault_t hugetlb_no_page(struct
 	const bool pagecache_folio = vmf->vma->vm_flags & VM_MAYSHARE;
 	u32 hash = hugetlb_fault_mutex_hash(mapping, vmf->pgoff);
 	bool folio_locked = true, new_anon_folio = false;
-	bool invalidate_locked = false;
 	struct vm_area_struct *vma = vmf->vma;
 	struct mm_struct *mm = vma->vm_mm;
 	struct hstate *h = hstate_vma(vma);
@@ -6057,19 +6058,15 @@ static vm_fault_t hugetlb_no_page(struct
 			ret = __vmf_anon_prepare(vmf);
 			if (unlikely(ret))
 				goto out;
-			ret = VM_FAULT_SIGBUS;
+		} else {
+			/* Recheck EOF before consuming an inode reservation. */
+			filemap_invalidate_lock_shared(mapping);
+			if (!hugetlb_pgoff_valid(mapping, vmf->pgoff, /* partial= */ false)) {
+				filemap_invalidate_unlock_shared(mapping);
+				goto out;
+			}
 		}
 
-		/*
-		 * Recheck EOF and keep truncation out until the folio is in the
-		 * page cache, or until we mapped the new anonymous folio:
-		 * truncation unmaps or removes it afterwards.
-		 */
-		filemap_invalidate_lock_shared(mapping);
-		invalidate_locked = true;
-		if (!hugetlb_pgoff_valid(mapping, vmf->pgoff, /* partial= */ false))
-			goto out;
-
 		folio = alloc_hugetlb_folio(vma, vmf->address, false);
 		if (IS_ERR(folio)) {
 			/*
@@ -6088,6 +6085,8 @@ static vm_fault_t hugetlb_no_page(struct
 				ret = vmf_error(PTR_ERR(folio));
 			else
 				ret = 0;
+			if (pagecache_folio)
+				filemap_invalidate_unlock_shared(mapping);
 			goto out;
 		}
 		folio_zero_user(folio, vmf->real_address);
@@ -6108,10 +6107,10 @@ static vm_fault_t hugetlb_no_page(struct
 							folio);
 				folio_put(folio);
 				ret = VM_FAULT_SIGBUS;
+				filemap_invalidate_unlock_shared(mapping);
 				goto out;
 			}
 			filemap_invalidate_unlock_shared(mapping);
-			invalidate_locked = false;
 			folio_set_hugetlb_migratable(folio);
 		} else {
 			new_anon_folio = true;
@@ -6210,8 +6209,6 @@ static vm_fault_t hugetlb_no_page(struct
 	 */
 	spin_unlock(vmf->ptl);
 out:
-	if (invalidate_locked)
-		filemap_invalidate_unlock_shared(mapping);
 	hugetlb_vma_unlock_read(vma);
 
 	/*
@@ -7714,6 +7711,9 @@ static void hugetlb_unshare_pmds(struct
 	spinlock_t *ptl;
 	pte_t *ptep;
 
+	if (!IS_ENABLED(CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING))
+		return;
+
 	if (!(vma->vm_flags & VM_MAYSHARE))
 		return;
 
--- a/mm/rmap.c~b
+++ a/mm/rmap.c
@@ -48,7 +48,7 @@
  * hugetlbfs PageHuge() take locks in this order:
  *   hugetlb_fault_mutex (hugetlbfs specific page fault mutex)
  *     vma_lock (hugetlb specific lock for pmd_sharing)
- *       mapping->invalidate_lock (when allocating folios)
+ *       mapping->invalidate_lock (when allocating page cache folios)
  *         folio_lock
  *           mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
  */
_

