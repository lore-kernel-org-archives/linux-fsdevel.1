Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036730;
	b=juBFMiYyzT7QQTV2s3Vos4p0fxxwyIxfPhV0FX/owGwz2wjW1p4PMj6u5VyXHagT11+i
	 w9HXv1f71SrqJK1AP3dtZ3A2s50t8LvFxAyZLh+X9xOSQUiy2VZ013RuzG1VfZT+8XBTI
	 7vmnuiyLA0iZuY49p/MaW37Jnr5TTvTnH66iSJ9Tv+9UCdyt/f9NR5R0aueshhE5avCgP
	 PuGXFvEuUIyOAmdoNSotgHh7rzOMEr70wV0BxULIbOxRIqP25CadXDdCPxqzcMB95Zy56
	 7O6bsPD8JoH2PreI24SRA/Wql7n9esfsoTMJzEU3JdAHXi5KBZAn/2Lb8Dk8T7CErqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036730;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FadpDPz6u6gwyGnABLuGbRPiipixstH2VZmbvlCtQHU=;
	b=WdapBxobaEgqliY/+ToylSuZYKG+CmZf8eBA6NVHjht++br/H9z49r0rQlLHKh5Z2/Q9
	 2gQ4G+l8znweQl5D/x36tydvxskJgu24naWJablHAWGDuPjNExiX/CTmMMiQvcMyUok82
	 4o2Uzo3108myYkD3GRiyAUHIYi9+auWw99H9UyEkV54yVb9NZ2eJ7oExLGg4sxAxZf/xV
	 sIIyKPnOUcCL81fOyEAeKLTQJAelP68yYEwyRCsiTIHZt5sIGLvnrOgReOX21INFpk+yY
	 1yX/6TFJY1v+eog0HmVOW2r1RT4w79Et9ngdws8hCnn4VYWS4DrtC/pgJD4UeaqlncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="OVIjj/Rc";
	arc=none smtp.remote-ip=91.218.175.152
Received: from mta0.migadu.com (out-152.mta0.migadu.com [91.218.175.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADAC606A31C
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 11:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADAC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OVIjj/Rc
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=S4NCGfcJvWbyUZjtJpyjjX0IRn+Ez7TFeN1uGaiNS28=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796036726; v=1; x=1796641526;
 b=OVIjj/Rc7DmDmuFMaBskZBy+GHw78Q6L+pgdWRz7/n1KYuZ3Jg4WUq8VEl82cQ/ERPRwBNOd
 alyRPGsQVKWRekwzU8Dtayv6293IqZeezxRqSms282u2Fe2HFJuR1x+IV3Dfqo4d9EpLRf0xjRW
 naXgQwP272VbbMtCSb7YCODA=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 66770b0e36ba3cb7;
	Mon, 30 Nov 2026 11:05:18 +0000
X-Mizu-Trace-ID: 66770b0e36ba3cb7
X-Migadu-Flow: FLOW_OUT
Message-ID: <2557ed4c-6ce6-4ca0-ac4a-14be90cb5288@linux.dev>
Date: Mon, 30 Nov 2026 19:05:00 +0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 21/21] RFC: mm/hugetlb_cgroup: charge faults to mm->owner
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie
 <airlied@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Mel Gorman <mel@csn.ul.ie>, Dave McCracken <dave.mccracken@oracle.com>,
 Andy Whitcroft <apw@shadowen.org>, Adam Litke <agl@us.ibm.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Lance Yang <lance.yang@linux.dev>, James Houghton <jthoughton@google.com>,
 Yang Shi <shy828301@gmail.com>, Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Wanpeng Li
 <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>,
 Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>,
 Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>,
 Joern Engel <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>,
 KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>,
 "Kirill A. Shutemov" <kirill@shutemov.name>,
 Sasha Levin <sasha.levin@oracle.com>, Guillaume Morin
 <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>
Cc: linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org,
 Chris Mason <mason@kernel.org>, hongfu.li@linux.dev
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-21-db27fd2f71a8@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <20261125-hugetlb_fixes_2-v1-21-db27fd2f71a8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 11/26/26 06:33, David Hildenbrand (Arm) 写道:
> We can bypass hugetlb cgroup limits when a kernel thread faults in
> hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
> charges the hugetlb cgroup of current, and kernel threads usually live
> in the root cgroup, which has no limit.
>
> For example, a KVM's async page fault repeats a fault of a vCPU that
> just failed at the limit in a kworker, which then charges the root
> cgroup:
>
>      vCPU thread                     kworker
>      ===========                     =======
>      __kvm_mmu_faultin_pfn()
>        hva_to_pfn(), FOLL_NOWAIT
>          hugetlb_alloc_folio()
>            charge fails
>          KVM_PFN_ERR_NEEDS_IO
>        kvm_setup_async_pf()
>                                      async_pf_execute()
>                                        get_user_pages_remote()
>                                          hugetlb_alloc_folio()
>                                            charges the root
>
> Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
> allocate for an mm, like memcg does. Unlike memcg, which falls back to
> the root cgroup, we fail the charge if the mm has no owner (anymore), as
> we would otherwise bypass the limits again. As mm->owner depends on
> CONFIG_MEMCG, nothing changes without it.
>
> This changes the charged hugetlb cgroup in these scenarios:
>
>   (1) Kernel threads that fault on a user mm, such as KVM async page
>       faults, kvm_xen_set_evtchn() in the irqfd work item and
>       iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
>       of the root cgroup.
>   (2) vhost kthread workers, which join the cgroups of the task that
>       created them, now charge the cgroup of mm->owner.
>   (3) With cgroup v1, threads of a process that are in different hugetlb
>       cgroups now all charge the cgroup of mm->owner.
>   (4) Processes that fault on the mm of another process, such as a
>       userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
>       /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
>       target's mm->owner instead of their own cgroup.
>
> ... which should just be the right thing to do.
>
> This has low urgency, as it only affects hugetlb cgroup limits. Let's
> not CC stable, as this might not be particularly easy to backport.
>
> Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for hugetlb cgroup")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>   include/linux/hugetlb_cgroup.h | 10 +++++-----
>   mm/hugetlb.c                   | 11 ++++++-----
>   mm/hugetlb_cgroup.c            | 30 +++++++++++++++++++++++-------
>   3 files changed, 34 insertions(+), 17 deletions(-)
>
> diff --git a/include/linux/hugetlb_cgroup.h b/include/linux/hugetlb_cgroup.h
> index 1c437eb2e1c30..97208bb9d9639 100644
> --- a/include/linux/hugetlb_cgroup.h
> +++ b/include/linux/hugetlb_cgroup.h
> @@ -139,9 +139,9 @@ static inline void resv_map_put_hugetlb_cgroup_uncharge_info(
>   }
>   
>   extern int hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
> -					struct hugetlb_cgroup **ptr);
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr);
>   extern int hugetlb_cgroup_charge_cgroup_rsvd(int idx, unsigned long nr_pages,
> -					     struct hugetlb_cgroup **ptr);
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr);
>   extern void hugetlb_cgroup_commit_charge(int idx, unsigned long nr_pages,
>   					 struct hugetlb_cgroup *h_cg,
>   					 struct folio *folio);
> @@ -225,14 +225,14 @@ static inline void resv_map_put_hugetlb_cgroup_uncharge_info(
>   }
>   
>   static inline int hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
> -					       struct hugetlb_cgroup **ptr)
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr)
>   {
>   	return 0;
>   }
>   
>   static inline int hugetlb_cgroup_charge_cgroup_rsvd(int idx,
> -						    unsigned long nr_pages,
> -						    struct hugetlb_cgroup **ptr)
> +		unsigned long nr_pages, struct mm_struct *mm,
> +		struct hugetlb_cgroup **ptr)
>   {
>   	return 0;
>   }
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 438263c2ba3d9..2b0ae201e1e60 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -2305,7 +2305,7 @@ struct folio *alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
>   	int idx = hstate_index(h);
>   	int ret;
>   
> -	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, &h_cg))
> +	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, NULL, &h_cg))
>   		return NULL;
>   
>   	spin_lock_irq(&hugetlb_lock);
> @@ -3000,7 +3000,8 @@ void wait_for_freed_hugetlb_folios(void)
>    * hugetlb_alloc_folio - Allocate a hugetlb folio.
>    * @h: Hugetlb state control block.
>    * @mpoli: Interpreted memory policy to use for allocation.
> - * @mm: Memory descriptor of the allocation target.
> + * @mm: Memory descriptor of the allocation target. With CONFIG_MEMCG, the
> + *      hugetlb cgroup of the owner of @mm is charged.
>    * @alloc_flags: Flags controlling the allocation behavior.
>    *
>    * Allocates a hugetlb folio and handles cgroup charging and global hstate
> @@ -3026,10 +3027,10 @@ struct folio *hugetlb_alloc_folio(struct hstate *h,
>   	int ret;
>   
>   	if (charge_hugetlb_cgroup_rsvd &&
> -	    hugetlb_cgroup_charge_cgroup_rsvd(idx, nr_pages, &h_cg_rsvd))
> +	    hugetlb_cgroup_charge_cgroup_rsvd(idx, nr_pages, mm, &h_cg_rsvd))
>   		return ERR_PTR(-ENOSPC);
>   
> -	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, &h_cg)) {
> +	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, &h_cg)) {
>   		ret = -ENOSPC;
>   		goto err_uncharge_hugetlb_cgroup_rsvd;
>   	}
> @@ -7011,7 +7012,7 @@ long hugetlb_reserve_pages(struct inode *inode,
>   	}
>   
>   	err = hugetlb_cgroup_charge_cgroup_rsvd(hstate_index(h),
> -				chg * pages_per_huge_page(h), &h_cg);
> +						chg * pages_per_huge_page(h), NULL, &h_cg);
>   	if (err < 0)
>   		goto out_err;
>   
> diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
> index 6ee771334a3bd..be6a3e0f13209 100644
> --- a/mm/hugetlb_cgroup.c
> +++ b/mm/hugetlb_cgroup.c
> @@ -281,9 +281,20 @@ static inline void hugetlb_event(struct hugetlb_cgroup *hugetlb, int idx,
>   		 !hugetlb_cgroup_is_root(hugetlb));
>   }
>   
> +static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
> +{
> +	struct task_struct *task = current;
> +
> +#ifdef CONFIG_MEMCG
> +	/* Like memcg, charge the owner of the mm we allocate for. */
> +	if (mm)
> +		task = rcu_dereference(mm->owner);
> +#endif
> +	return task ? hugetlb_cgroup_from_task(task) : NULL;
> +}

Hi David,

hugetlb_cgroup_from_mm() falls back to current for mm == NULL, while
get_mem_cgroup_from_mm() uses current->mm. Should
hugetlb_cgroup_from_mm() follow memcg and use current->mm->owner when
current->mm is non-NULL, and fall back to current otherwise? Something
like this:

--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -287,6 +287,8 @@ static struct hugetlb_cgroup 
*hugetlb_cgroup_from_mm(struct mm_struct *mm)
  #ifdef CONFIG_MEMCG
      /* Like memcg, charge the owner of the mm we allocate for. */
+    if (!mm)
+        mm = current->mm;
      if (mm)
          task = rcu_dereference(mm->owner);
  #endif

> +
>   static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
> -					  struct hugetlb_cgroup **ptr,
> -					  bool rsvd)
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr, bool rsvd)
>   {
>   	int ret = 0;
>   	struct page_counter *counter;
> @@ -293,7 +304,12 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>   		goto done;
>   again:
>   	rcu_read_lock();
> -	h_cg = hugetlb_cgroup_from_task(current);
> +	h_cg = hugetlb_cgroup_from_mm(mm);

hugetlb_reserve_pages() has a vma but passes NULL, so the reservation
is charged to current instead of mm->owner. Would it make sense to
charge it to mm->owner as well? Something like this:

--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6974,7 +6974,8 @@ long hugetlb_reserve_pages(struct inode *inode,
      err = hugetlb_cgroup_charge_cgroup_rsvd(hstate_index(h),
-                        chg * pages_per_huge_page(h), NULL, &h_cg);
+                        chg * pages_per_huge_page(h),
+                        vma ? vma->vm_mm : NULL, &h_cg);

> +	if (!h_cg) {
> +		rcu_read_unlock();
> +		ret = -ENOMEM;
> +		goto done;
> +	}
>   	if (!css_tryget(&h_cg->css)) {
>   		rcu_read_unlock();
>   		goto again;
> @@ -318,15 +334,15 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>   }
>   
>   int hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
> -				 struct hugetlb_cgroup **ptr)
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr)
>   {
> -	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, ptr, false);
> +	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, ptr, false);
>   }
>   
>   int hugetlb_cgroup_charge_cgroup_rsvd(int idx, unsigned long nr_pages,
> -				      struct hugetlb_cgroup **ptr)
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr)
>   {
> -	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, ptr, true);
> +	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, ptr, true);
>   }
>   
>   /* Should be called with hugetlb_lock held */
>
-- 
Best regards,
Hongfu

