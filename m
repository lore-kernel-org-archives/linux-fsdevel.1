Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054127;
	b=BdpiGN/5HJDdQmWmE0co9FSn3fBIsGE9OjSVTWmEbgyTw5igKy87fdC5EC39/muKCVbM
	 MNPb8G60v/fVO8kPPNx5VTWvaWilo7znuc5gguj4bzyhivt0e58C9eNR7hDuwE/N07YYJ
	 EV/fHw6SyN0OhzSzNn4VK1HUdoDsnl/7DQuVo4VhHaMhLhoOT9LBQlF4vrSXyQmBh0fdn
	 9tsON2Dd94b78QgXcinYFMkpnNVEVRuisiI0bPKAfriNZZVeY/iukrvN1jB+/EXTX1RCQ
	 hSjSdXB1a1CS9nke2bSOW5JpJ3AXOfSZeAc5ywIDx3Z1WCf4+MRwuJkDCHCFx0Ch/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RFtCN3hBbgYmHbKXPMbh4xn9UudSR2VF5rq3RIzp7Y4=;
	b=syKJPGHMku6+Bgggve1JWmZIbMsdW8jcgKZftjiZe4VRiLajK7dviB60frbO9LxshpfP
	 0KpvcS/laIE9uYBf/+1xDlwo6ynqndH5pkrbrmIGSWQ/8BSai3XOuuiFdzmXojT/051MB
	 MLCLk2wo85BrgJrU1dgHXfUCimldrRg2jLrTO+rJCj7V2UVYya5nVSoW2gIqWPQMDoNw1
	 RRih+Z90ElP3RgH2jp4rWajMUJeLobNA88ekkxQzacv2/qe8Ce8MQbCpcsinukZSfinUx
	 MujRV/AVCPJefjLjF2401DPD57w60hMNJdIZhWULbRF5SHcKuSq9AHDtbs60l6yP5TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Af1GyG/v";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976F8606A320
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 15:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976F8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Af1GyG/v
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-70bf1671c21so6056754eaf.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 07:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054124; x=1796658924; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFtCN3hBbgYmHbKXPMbh4xn9UudSR2VF5rq3RIzp7Y4=;
        b=Af1GyG/v1xn/UaIaGPx7yxAiVymkEMryb2quf/bO0AddcsUizyJJ5vTSwfE7PdbTMW
         DJu4u53lQUrax32RkXkneRLosNlVrcz3d/Aw0CmEVmj2OAV8XHt2Xm8ozXiX2Ao6f+0p
         fndCIAz0on9ji6SP4GEoZ+nixYXT6+VjUrqFEW8gbSYH2UQtZQMUvMVjt9eDai9XGsYm
         Y2yV0KtXIsdxDih+mpmNiju2ExACscs3RmBG6I9t4Tz2EjP7BXaU/whyRYCSYSwKG2M8
         7COq7EFekNMv4Eov1vsR0j0Dz2wqNW/NrXLFVsC+oYH7TiNKQJosr8GeU0c0fPzvbLXu
         TqAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054124; x=1796658924;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RFtCN3hBbgYmHbKXPMbh4xn9UudSR2VF5rq3RIzp7Y4=;
        b=ti/gd7eF07ART8FDgog8bFg3jNHDy1QD9b6QhaWUaMqkN0GdBNRG5Y3+kejxr4cVNp
         YO7hr1YhFnufIdp3R7VXqbZDPhQutwce7uJNK4QX71Uvg/xv7SqWZDo+7enkFMEYYXVQ
         o/GtIpRVLBnWmg/gY8zd80KYC/2NjOCG1BAL6lMhDp+29oSF2d6P2ltvqW8iafcy/ZGb
         z+m7h//Xyv3SV2WCMS7uyGnpq6bdF7CMy6V5fEUE2ZsqeAqow1aXHA0VW0PvxQ62/ijQ
         05v74W+AqH210YxtrujA9gG1mat8Y1SZctt6YcaT1AhL/kBVIgGZXdaooVGelCUOhsen
         0xxQ==
X-Forwarded-Encrypted: i=1; AL+hErG8MmU0/jkMphMxPr/RBkd1biyGW8AHZzvPnTCOOOzvBbnIuCpdPPXQOptYIdo9BopuOlH+2/9juZzoY/Fe@vger.kernel.org
X-Gm-Message-State: APuU4Z8H9xgJwy8d4JKQy4fqvvPHkcb4fs+YgQygWiq1/5WFl0DoFoMT
	HfUSXOV0DBI5UaROCsXQC3mE4gRK2vID0MrhtfLqK4AoJSLlGymyZ17T
X-Gm-Gg: AZFdTZdgwjB1Fal5rd1ozTWnv200bGk9sJJTc5b5THEBcYPa2/JR0CNYe7pK5gEIpga
	odvIBFAhQ18mq4nAEA0ugElrTVSpOF8pTodQ8jKfPDRUVpxVAKJSbJ8jFfgoKHfGR0eJJw3oU/x
	/cgf5lmRJgfdOZMRC1ApD+5CzAmIU2nouWyYmYtuXmAzylsI8TmodK0zFFLpJelOUGCKj4CIgck
	tsg9JncHZ99Xk8awRAUp2MhDMjFtiFt1uB1sfG2IHJjObI+T1fleqe5z61nb/3fPYGXaJA/NlGA
	fKSIrH7LcXLmVl5p3VLIYv+fNSze5jT6YIwKtdYAlRdUnt/LZ7pPQciDKVFlHRHwde8M1qkw7S0
	in1LkTkyffhLoqgG2K+Zx/QuNmDHtcOlX0Glsm556WB5ieet0yJ0KSIUjihaab8Od4iCKpUMEVC
	pdgWpbBE3HDoJgUD96YEFi+qwU+4NEXu8R39hwgTIlwOR1yKGNJN4YGK1efGso9aD5Ph74rkmhB
	VJgnItOeUE5ckNuqV3x3TQOxFkkMPy5MGFl2mj5PA2osiIVf6MFCWJxIvKpnhaKEx+RIwYU8EM2
	m0nu9iw+CSaE6UT4ow5dD28oN9DO3zhaF6tMsaI09HHmc8UJuIk9O8F/yZ8d
X-Received: by 2002:a05:6820:441a:b0:6da:9dae:a2a with SMTP id 006d021491bc7-71b39571fdbmr26894275eaf.55.1796054124419;
        Mon, 30 Nov 2026 07:55:24 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:44::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380c6815sm22645860eaf.12.2026.11.30.07.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:55:24 -0800 (PST)
Date: Mon, 30 Nov 2026 07:55:23 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
Message-ID: <aw2cCGYgk7XnIbv8@devbig011.atn3.facebook.com>
Mail-Followup-To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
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
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>

On Sun, Nov 29, 2026 at 11:06:56AM +0100, David Hildenbrand (Arm) wrote:
> kmalloc_nolock() must not wait for locks, including seqlocks.
> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> spinning is not allowed.
> 
> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> mempolicy_slab_node() calls interleave_nodes() or
> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> functions with tsk->mems_allowed_seq"). The same applies to
> apply_strict_numa_policy() with slab_strict_numa.
> 
> Consequently, a BPF program that allocates using kmalloc_nolock() within
> the write section of that seqcount, for example in
> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> the seqcount can then even sleep in atomic context.
> 
> Let's fix it by passing whether spinning is allowed to
> mempolicy_slab_node(), simply using the local node for interleave
> policies if disallowed.
> 
> While not perfect, it shouldn't matter in practice, is in line with
> !in_task() handling, and slab interleaving is best-effort either way,
> unless slab_strict_numa is set.

In general this one looks good to me but I just want to note that below,
we turn the strict slab_strict_numa into a best-effort case when
spinning is not allowed. Maybe something that is worth documenting?

Otherwise, LGTM:
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> This has low urgency, as it requires a BPF program to allocate with
> kmalloc_nolock() while the task's mems_allowed are being updated.
> 
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  include/linux/mempolicy.h |  2 +-
>  mm/mempolicy.c            |  8 +++++++-
>  mm/slub.c                 | 15 +++++++++------
>  3 files changed, 17 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/mempolicy.h b/include/linux/mempolicy.h
> index 828e7de6dee73..93ad83fe25a81 100644
> --- a/include/linux/mempolicy.h
> +++ b/include/linux/mempolicy.h
> @@ -147,7 +147,7 @@ extern int huge_node(struct vm_area_struct *vma,
>  extern bool init_nodemask_of_mempolicy(nodemask_t *mask);
>  extern bool mempolicy_in_oom_domain(struct task_struct *tsk,
>  				const nodemask_t *mask);
> -extern unsigned int mempolicy_slab_node(void);
> +extern unsigned int mempolicy_slab_node(bool allow_spin);
>  
>  extern enum zone_type policy_zone;
>  
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 746fd0a137515..c93a278d840b3 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -2236,7 +2236,7 @@ static unsigned int interleave_nodes(struct mempolicy *policy)
>   * Depending on the memory policy provide a node from which to allocate the
>   * next slab entry.
>   */
> -unsigned int mempolicy_slab_node(void)
> +unsigned int mempolicy_slab_node(bool allow_spin)
>  {
>  	struct mempolicy *policy;
>  	int node = numa_mem_id();
> @@ -2253,9 +2253,15 @@ unsigned int mempolicy_slab_node(void)
>  		return first_node(policy->nodes);
>  
>  	case MPOL_INTERLEAVE:
> +		/* We'd have to spin on tsk->mems_allowed_seq. */
> +		if (!allow_spin)
> +			return node;
>  		return interleave_nodes(policy);
>  
>  	case MPOL_WEIGHTED_INTERLEAVE:
> +		/* We'd have to spin on tsk->mems_allowed_seq. */
> +		if (!allow_spin)
> +			return node;
>  		return weighted_interleave_nodes(policy);
>  
>  	case MPOL_BIND:
> diff --git a/mm/slub.c b/mm/slub.c
> index 5c33d12470601..f970f1e5a9e6a 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -4027,7 +4027,8 @@ static void *get_from_any_partial(struct kmem_cache *s, gfp_t gfp_flags,
>  		if (allow_spin)
>  			cpuset_mems_cookie = read_mems_allowed_begin();
>  
> -		zonelist = node_zonelist(mempolicy_slab_node(), gfp_flags);
> +		zonelist = node_zonelist(mempolicy_slab_node(allow_spin),
> +					 gfp_flags);
>  		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
>  			struct kmem_cache_node *n;
>  
> @@ -4640,12 +4641,14 @@ static void *___slab_alloc(struct kmem_cache *s, gfp_t gfpflags, int node,
>  	return object;
>  }
>  
> -static __always_inline int apply_strict_numa_policy(int node)
> +static __always_inline int apply_strict_numa_policy(int node,
> +		unsigned int alloc_flags)
>  {
>  #ifdef CONFIG_NUMA
>  	if (static_branch_unlikely(&strict_numa) &&
>  			node == NUMA_NO_NODE) {
>  
> +		const bool allow_spin = alloc_flags_allow_spinning(alloc_flags);
>  		struct mempolicy *mpol = current->mempolicy;
>  
>  		if (mpol) {
> @@ -4658,7 +4661,7 @@ static __always_inline int apply_strict_numa_policy(int node)
>  			 */
>  			if (mpol->mode != MPOL_BIND ||
>  					!node_isset(numa_mem_id(), mpol->nodes))
> -				node = mempolicy_slab_node();
> +				node = mempolicy_slab_node(allow_spin);
>  		}
>  	}
>  #endif
> @@ -5016,7 +5019,7 @@ static __fastpath_inline void *slab_alloc_node(struct kmem_cache *s,
>  	if (unlikely(object))
>  		goto out;
>  
> -	node = apply_strict_numa_policy(node);
> +	node = apply_strict_numa_policy(node, ac->alloc_flags);
>  
>  	object = alloc_from_pcs(s, gfpflags, ac->alloc_flags, node);
>  
> @@ -5577,7 +5580,7 @@ static void *__kmalloc_nolock_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t gfp_f
>  	if (!can_spin_trylock())
>  		return NULL;
>  
> -	node = apply_strict_numa_policy(node);
> +	node = apply_strict_numa_policy(node, ac->alloc_flags);
>  
>  retry:
>  	if (unlikely(size > KMALLOC_MAX_CACHE_SIZE))
> @@ -7481,7 +7484,7 @@ __refill_objects_any(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min
>  
>  	do {
>  		cpuset_mems_cookie = read_mems_allowed_begin();
> -		zonelist = node_zonelist(mempolicy_slab_node(), gfp);
> +		zonelist = node_zonelist(mempolicy_slab_node(/* allow_spin */ true), gfp);
>  		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
>  			struct kmem_cache_node *n;
>  			unsigned int r;
> 
> -- 
> 2.56.1
> 
