Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381188;
	b=fR8dBCSwmylmqs9u0o7/PUVa/dKmi2LZKrsgk2wJThmOqoZCfDMHN4XoIOiKgELNGgO1
	 NQS1hNLUiMJjsi16QEFXooncGbxNbXes07ikZN6gyXLEPijhKug3+a6SIglG8P58ztfB3
	 LYxAfI2bCDziYm9yMT6++R9va9pDltPdF89pW/c+wzVNYPXpLHk03ZtLdjzPyFc6rwTIi
	 AM8UV0FXtkjQBq9xAsKVSoVoxVLiR6yc6Tqi01u7nuEhhox7w1ifbya3AP47UfiIL33PZ
	 FuHZAj4H5EQhxD/jP4GJige/HnHUn1oqIXYEIC4YkxyxqqpLKVsBSvZQXDXZJnli96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aP6RHGx/CPiCxWLIgvTPyhQadUZD9Abh/sHODw3QLco=;
	b=IQdAElFoEZqoCUBFlZl7NkTdt9HX/a4WiVz6grS+aKdcfSGvpFV9ikvPoVWbCf7Wihmy
	 rPV3imDl7V83m/6FWEWJC5Ff4ui0bXNFWgn5iGKq/UbgFVAoZfoTc4p3iTE1T+ZKKrCBk
	 pQV4+ADKde5sGj5at8YiyNRSsZhPhNr08bPQ1CFMqvx0qDwuedWmaNLOvtlOzudKWJZdP
	 R6j5FmiEwECDIURYEGLkMe0KlhVdke7IC2EuUenzItaH396iZbCSACvaqUZ2kMAmpxxgl
	 dsBZh3F8EbsN9IgWnNabgLeXHeG4IEN/qlBUpABCyCVtCMm2xQr28AEY3DfdLYygbmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppuL7LQR;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3F1606A333
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 10:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3F1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppuL7LQR
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso15965585e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 02:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381186; x=1796985986; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aP6RHGx/CPiCxWLIgvTPyhQadUZD9Abh/sHODw3QLco=;
        b=ppuL7LQRLQU4mFwpLUo5iPvW7I547bftAg5HYCVXfW8bBEDmj1z5eEramv5xOLhpqk
         9iltC1mo7VhHnMwpSO51JQXKAz8aIKmCTyXjIu419Rw6c09Ute8Lz07NfLUzu5JNSYRl
         y1W8RbcIl2SO1VCH22TNYDOf7GwyQsKLdDPw5Bj/74fO6kOBnuguRZ6qJ1KEGXOK1U/T
         mKU1Im7XDuIlGtL1PPbUgTrnC+8mEIARt4PJ5f6PGFgDoA0nctPy+gYJAnTM3ZLMDYgU
         9docEn2MiUivLMWA0lQ/hpBtMeU10HSci7AP60b00il/5MfVOB1lKpavRagqnnauKlZ/
         OwNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381186; x=1796985986;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aP6RHGx/CPiCxWLIgvTPyhQadUZD9Abh/sHODw3QLco=;
        b=R4e9ye59eIQ8c5zWiZgEssDD4X0XlaKMbpqI8iKISdUX5VtcaeOowLrmgGUGFHRZX3
         QNzbnsd0TyJbWOPkQ/QCr6p36x2ekiM896pS4aaikfDv0sCgRLmh4ydEC75hroH4YhvD
         xq9s9zReW1Air0ExoeIArArm8QUYKouHCqvIJ8B5hyl+D+D1dbG8soqx+3cqPDQhG+d4
         7Om/eq19QTnDNGfIlVaWyLAjiekMkatNW7xXaEzQCB50XN5yEM74js3s30rzsm/GJg/C
         54K7vfnDVwkpURXQMqkY79OydPxzWwPVYrbM25d/9Yh7Plac3Y8YRroqyTfcyTDP5uAj
         VTnw==
X-Forwarded-Encrypted: i=1; AL+hErHCjsVppJ3R6Z5EC1SwtoCabIAMzEjkypP5LVIBtlFNA5ycsR6H9n/8Ly7bi0mLL3zS24k7Mg/rRJFu3F73@vger.kernel.org
X-Gm-Message-State: APuU4Z80DlDSchFqe1v7rId/skKFJ9PnrG82cn4qRSX39QfoAVw9ajSG
	/nQJ5ilnHutx70eYSqab2zqzTnDOElthLigfKJwMFqW2jVO2HnQStTgP
X-Gm-Gg: AZFdTZczc8C4oQCjT595l02jb/7rOZ4P7mHLJd/Qy1aUs639heIsv7RcPzidlggHtjH
	4OmNLvIC4vtQ9yJWZztQ/+rVw/9JqwbEA5phAsfA2auqDA15hVHxy41PNojDlrIAocCuZNGpSBE
	B0qzFBTDAg/6iIabfq9FnWLNgV/QGFV1t7cro7cGdac/wXtD4GiZLTbI7c6QACDvyeWx462SOwI
	ZySeAGwPFrqHJ82Gxv3IxS0WGBelBIatAuQdZx38bbEhz/tITCQh2MFKPefMVa4yOWdeHLPNncJ
	Z0JVeqM5urjB8728ar9DNCRBfWG6tyOGvPvRmLBaSF8OEbNp1vOg6gq6umWe7g719ydXvBpMDHZ
	y7P8jgGnn4rlQRvSNLyDL+YiD6udv9JwJ9pfRg+t0zEiQRLnOmPDMlmBRGBUjGNPClzpEzDL0+n
	R33Vp06t87GoUNg87hr2674LL8XlS/8U89+SSlZ1Q6pNEgw8QjrpDag+4o0/rKlvaRrDUnf9fOt
	7+M5QZHvPaxEngaYXO7v5jj8AMn2Qr+MzlOBPiKs3jpg9h50B82r7yE+z3dKnOC0wxdAXpJ6V/1
	c0XFEHIeEdPhCLTLSvAnoxW9lcFipK0cYnSEevOiqTIxVxdyf4wFvQtN
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr27208375e9.4.1796381186066;
        Fri, 04 Dec 2026 02:46:26 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6bb90bsm28592495e9.2.2026.12.04.02.46.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:46:25 -0800 (PST)
Message-ID: <5685aff7-3c37-4316-a3af-fcfe59b6e2bf@gmail.com>
Date: Fri, 4 Dec 2026 11:46:22 +0100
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
Subject: Re: [PATCH v2 09/35] mm/hugetlb: free surplus folios of other nodes
 on free
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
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
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Surplus hugetlb folios are accounted per node, but reservations are
> global. When free_huge_folio() frees a hugetlb folio whose node doesn't
> have any surplus folios, we currently keep it as a free hugetlb folio.
> 
> However, we might then have surplus folios on other nodes that are no
> longer required for the global reservations.
> 
> This can be reproduced with two NUMA nodes, nr_hugepages=1 on node 0 and
> nr_overcommit_hugepages=1:
> 
>  (1) Allocate the single hugetlb folio on node 0 from the pool.
>  (2) With MPOL_BIND to node 1, mmap(MAP_SHARED) a hugetlb memfd that
>      needs a single folio. This will reserve + allocate a surplus folio
>      on node 1.
>  (3) Free the folio from (1).
>  (4) With MPOL_BIND to node 0, fault in the folio of the memfd, which
>      consumes the reservation and allocates node 0's free folio, and
>      immediately punch a hole, freeing the folio without restoring the
>      reservation. Node 0 has no surplus folios, so the folio is kept.
> 
> The pool ends up with a free surplus folio on node 1 that nobody
> reserved:
> 
>   HugePages_Total:       2
>   HugePages_Free:        2
>   HugePages_Rsvd:        0
>   HugePages_Surp:        1
> 
> Let's fix it by freeing a surplus folio of another node when
> free_huge_folio() keeps a folio whose node has no surplus folios, using
> the same rule as for the folio's own node: the free folios cover all
> reservations without it.
> 
> With this fix, the surplus folio is already freed in (3), as the two
> free folios then exceed the single reservation, and we correctly end up
> with a single free folio on node 0 and no surplus folios.
> 
> Note that the freed surplus folio might have been required by a task
> that was bound to that node. But we don't care about that: reservations
> are inherently not NUMA aware, and anybody who needs guarantees on
> specific nodes has to preallocate, like QEMU does, for example.
> 
> This has low urgency.
> 
> Fixes: 7893d1d505d5 ("hugetlb: Try to grow hugetlb pool for MAP_PRIVATE mappings")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Tested-by: Hongfu Li <lihongfu@kylinos.cn>
> Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/hugetlb.c | 31 +++++++++++++++++++++++++------
>  1 file changed, 25 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 662cb87fe740a..5984377160d37 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -142,6 +142,8 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
>  				unsigned long end, struct folio *folio,
>  				zap_flags_t zap_flags);
>  static struct resv_map *vma_resv_map(struct vm_area_struct *vma);
> +static struct folio *remove_pool_hugetlb_folio(struct hstate *h,
> +		nodemask_t *nodes_allowed, bool acct_surplus);
>  
>  static inline bool subpool_is_free(struct hugepage_subpool *spool)
>  {
> @@ -1767,6 +1769,7 @@ void free_huge_folio(struct folio *folio)
>  	struct hstate *h = folio_hstate(folio);
>  	int nid = folio_nid(folio);
>  	struct hugepage_subpool *spool = hugetlb_folio_subpool(folio);
> +	struct folio *surplus_folio = NULL;
>  	bool restore_reserve;
>  	unsigned long flags;
>  
> @@ -1815,19 +1818,35 @@ void free_huge_folio(struct folio *folio)
>  		folio_clear_hugetlb_temporary(folio);
>  		spin_unlock_irqrestore(&hugetlb_lock, flags);
>  		update_and_free_hugetlb_folio(h, folio, true);
> +		return;
>  	} else if (h->surplus_huge_pages_node[nid] &&
>  		   h->free_huge_pages >= h->resv_huge_pages) {
>  		/* Free this surplus folio that is not required globally. */
>  		remove_hugetlb_folio(h, folio, true);
>  		spin_unlock_irqrestore(&hugetlb_lock, flags);
>  		update_and_free_hugetlb_folio(h, folio, true);
> -	} else {
> -		mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
> -				    -(long)pages_per_huge_page(h));
> -		arch_clear_hugetlb_flags(folio);
> -		enqueue_hugetlb_folio(h, folio);
> -		spin_unlock_irqrestore(&hugetlb_lock, flags);
> +		return;
>  	}
> +
> +	mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
> +			    -(long)pages_per_huge_page(h));
> +	arch_clear_hugetlb_flags(folio);
> +	enqueue_hugetlb_folio(h, folio);
> +
> +	/*
> +	 * This is not a surplus folio on this node, but we might have surplus
> +	 * folios on other nodes that are no longer required, as reservations
> +	 * are global and surplus folios are per node. So free another folio
> +	 * instead.
> +	 */
> +	if (h->surplus_huge_pages &&
> +	    h->free_huge_pages > h->resv_huge_pages)
> +		surplus_folio = remove_pool_hugetlb_folio(h, &node_states[N_MEMORY],
> +							  /* acct_surplus= */ true);

with Chris's hwpoison check folded in here:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
