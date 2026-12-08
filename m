Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752274;
	b=vOJdEpv0bd+hyaLDraOZLXqfILHxVf7nudnpbytwSQ9t48w4kLIRmbA8JRhrTsdJGyrE
	 G7R2oMK/5d/tO7iSe0pn/0CdMD/QBZbxGj/j1/Xct8KsxK3JxPKNyKWecw1ZM31tob7WO
	 mTLHnsmjbIxn50Jdca39C6m/Edu/o+C/kf5sAfzGPHwtYzIYXHYY50Ssk7xM4jm4ZNRwv
	 A4PctavieTDQB6z+lid0PYrgU8VUAevY0yaA3tTohdZKbWdA62me2PpKnQr28468nSJLk
	 WMZS+9HKiXBsBLs0bN4rgzUw11nEAyoT5tJ2SZACk6z4rZl7xK77eKlE/4W+p6zaqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0iqz2/t9/4gOcuRCVsYxe1Bjg+m0IVgsSXYsk0FrrpI=;
	b=qabQd4qmEpKe7KIhs2D8FGWTTCaxlzWbRgzYf+RxH31jAl+KD6r6jhnx5Aj3FyUCtksg
	 zu9Wek6SqoAWV1WGnQvgT5eZonwwObKwRv0AIQhG2iUORt/osJXxJJPn1f0bQNKh+JduL
	 efZLhepA4AkhRniHOTFowZSHvpAO6nEnSmJj+vCcY0fe8mrwuqAsf2rOmlrlv51kkDth4
	 xhacuNOQM8l6FU20l6ZNl6F+YWHmz1ykJDvUcmNy8uvaycaPOkNrjhV8C0tBxyomX4Ydd
	 cX32iYYYbDaAhAh/gaUxOYCsr/c5CYvHJZIxwlMgU4O7PhhBEsGH44S8cD6htpz1RoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgEyYagR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5FB606A330;
	Tue,  8 Dec 2026 17:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgEyYagR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D351F00A10;
	Tue,  8 Dec 2026 17:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752274;
	bh=0iqz2/t9/4gOcuRCVsYxe1Bjg+m0IVgsSXYsk0FrrpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kgEyYagRnX08EvHWg8Zb1K8+Mmz7lHKdXh4Ko+IvzA8sl9HZd+luC5htUpCWGUhSw
	 uyDSOG+z8SWQjRb5MfiwCslMcfy+djs47ERNlEsFwQnqdhCLH0BBTvPuZnK1bqzgRO
	 BVw1TStnCXvpjUbVxdZb1m0+OpyYrtVu96+8US3WGqlo69/YznZvuud6zTKzlpJ3TT
	 axT2WZptJRSxhVKlB+GtESsPU4jp0kxNojIsGESg/koTuuf+YWO0YsE2yE1XqTyMv0
	 Jju6NVLJnYvUXeZlwPJNw2gkLm+WWJqNzRgOPPZUbVySP70PU5ZnQzyp+8a+L7QHK8
	 jOb53Nwua4u6g==
Date: Tue, 8 Dec 2026 17:51:12 +0000
From: Harry Yoo <harry@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Hongfu Li <lihongfu@kylinos.cn>, Jinmeng Zhou <jinmengzhou22@gmail.com>, 
	Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Andy Whitcroft <apw@canonical.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Barry Song <baohua@kernel.org>, Andrea Arcangeli <aarcange@redhat.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Yang Shi <shy828301@gmail.com>, 
	James Houghton <jthoughton@google.com>, Rik van Riel <riel@surriel.com>, 
	Lance Yang <lance.yang@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	"Steven Rostedt (Google)" <rostedt@goodmis.org>, Hongbo Li <lihongbo22@huawei.com>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
	Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 32/33] mm/hugetlb_cgroup: charge faults to mm->owner
Message-ID: <axhDBkyFMnas_mW5@thinkstation>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-32-c58829b0625c@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-hugetlb_fixes_2-v3-32-c58829b0625c@kernel.org>

On Tue, Dec 08, 2026 at 03:50:24PM +0100, David Hildenbrand (Arm) wrote:
> We can bypass hugetlb cgroup limits when a kernel thread faults in
> hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
> charges the hugetlb cgroup of current, and kernel threads usually live
> in the root cgroup, which has no limit.
> 
> For example, a KVM's async page fault repeats a fault of a vCPU that
> just failed at the limit in a kworker, which then charges the root
> cgroup:
> 
>     vCPU thread                     kworker
>     ===========                     =======
>     __kvm_mmu_faultin_pfn()
>       hva_to_pfn(), FOLL_NOWAIT
>         hugetlb_alloc_folio()
>           charge fails
>         KVM_PFN_ERR_NEEDS_IO
>       kvm_setup_async_pf()
>                                     async_pf_execute()
>                                       get_user_pages_remote()
>                                         hugetlb_alloc_folio()
>                                           charges the root
> 
> Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
> allocate or reserve for an mm, like memcg does. If we don't allocate for
> a specific mm, we use current->mm, again like memcg. Unlike memcg, which
> falls back to the root cgroup, we fail the charge if the mm has no owner
> (anymore), as we would otherwise bypass the limits again. As mm->owner
> depends on CONFIG_MEMCG, nothing changes without it.
> 
> This changes the charged hugetlb cgroup in these scenarios:
> 
>  (1) Kernel threads that fault on a user mm, such as KVM async page
>      faults, kvm_xen_set_evtchn() in the irqfd work item and
>      iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
>      of the root cgroup.
>  (2) vhost kthread workers, which join the cgroups of the task that
>      created them, now charge the cgroup of mm->owner.
>  (3) With cgroup v1, threads of a process that are in different hugetlb
>      cgroups now all charge the cgroup of mm->owner.
>  (4) Processes that fault on the mm of another process, such as a
>      userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
>      /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
>      target's mm->owner instead of their own cgroup.
> 
> ... which should just be the right thing to do.
> 
> This has low urgency, as it only affects hugetlb cgroup limits. Let's
> not CC stable, as this might not be particularly easy to backport.
> 
> Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for hugetlb cgroup")
> Reported-by: Chris Mason <mason@kernel.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Looks good to me,
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
