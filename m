Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455629;
	b=t0XxQzWy2JlNDySYKp1bds8PzD1bsEsYJRhWRZrbTGDFr9VWRRklkie+AAL76esXdMTY
	 IzTUQL7eGLTjQ/EfNr6vyDvwUdD1FketzjtB+40+WyE5b4ODFkpOOLKlXoE75lFKR4Xpw
	 p0+fbXBi5TiNX9b1qDOIdC20J2S8Qg8KtRTwvkgIfM4Qgtcuu0VxYhTXAZbZrKKCGtJjV
	 plK8KYyKTkK6IMARB0cCPrwSFb0Y7tzlRwteKfvTPQdRVhQQ7ESu2PlQF6O7p3K3nqF6H
	 OAzcqSW7Ns6i58M8ag3AW1AMqiBAFXp8/3xIE/Q4HuWYOMpsKjlyKyW7OyZ/gFaONaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455629;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=7dXueeds0U4sy5ulhi5PZsotHBGQR0bu6GcuFv1MPlA=;
	b=EXvEb4RhatQQNuXUABE4AP+2glAfW8enM0QJU9ESSIneRI1W4rRkpNxLvL28SPRp6AXY
	 SPUK0dpx0OzX1N9D4iigENsumwCtA/nlTAPX/Jb6cNCsuGObzdbYyH+bCDNAK2TLzyyrY
	 P7FZsFgZqCKuyvzbOt2ZbsGjjItAGvSBINzVCsQQRqwoJ0kdotw5lKBrSppLWPZGpOm8N
	 VW4zYbnm4Q8+rk4QNYL+3cKwtkzq9jE9oXjA4W4GX3rJ5FaYM45SDpwkul9dgIpuTY7E7
	 xAUo/KeEvNsnM4vVmm1+JHzy5p1v/DwdE8xtNSqLKNPWp8PTol3a4VGX8uAbVv2r3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=C3BaoMFv;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5443D606A320;
	Wed, 16 Dec 2026 21:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5443D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=C3BaoMFv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Type:MIME-Version:Message-ID:Subject:Cc:To:From:Date:
	From:Reply-To; bh=7dXueeds0U4sy5ulhi5PZsotHBGQR0bu6GcuFv1MPlA=; t=1797455627;
	x=2112815627; b=C3BaoMFvyzwPYnG+Vrt07dpwqxRwd2dNlahRk+xnznxIA3ycw7BpI91EeWZs+
	A6Yc5wV844oB6kDfi7j2jtp3j9LguURt3Rx6Ox50HwcO30dcPkck5cL2FaJ0C7UVIcznHb6d+Y4u5
	7lU0V/bgr7DxjU3IO57RzxDvqfKWGnGQC/MA+iutvyAgdQVseAHJAY1SKUTo5dajj4Fb0hx7HCONr
	SBOIfBO2YX4kxGllVIK82fzcJWtRY/MDOZGWFXSF3Gwis3cM/584j2RN/9IYVmO2ah8lvZfxKX9uH
	GbzqtustMruuWP28txHlCRJ3w98THa16+VmhSb1E+q2cdwBPaA==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=quatroqueijos.cascardo.eti.br)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xdwJY-000000071Kb-0fhW;
	Wed, 16 Dec 2026 22:13:32 +0100
Date: Wed, 16 Dec 2026 18:13:22 -0300
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
To: kasong@tencent.com
Cc: linux-mm@kvack.org, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Matthew Wilcox <willy@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH RFC 7/8] mm/huge_memory: walk the after-split anon folios
 in reverse order
Message-ID: <ayL-8uYp7GEgUpL_@quatroqueijos.cascardo.eti.br>
References: <20261114-swap-thp-split-v1-0-dfa8d4fa448d@tencent.com>
 <20261114-swap-thp-split-v1-7-dfa8d4fa448d@tencent.com>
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
In-Reply-To: <20261114-swap-thp-split-v1-7-dfa8d4fa448d@tencent.com>

On Sat, Nov 14, 2026 at 05:26:23AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
> 
> Just like the file folio, walk the after-split range with folio_prev()
> so the pieces are queued in ascending reclaim order where the forward
> walk left them descending, and the cached "next" goes away. All of its
> users either expects an ascending or do not care.
> 
> Signed-off-by: Kairui Song <kasong@tencent.com>

As I was working on reproducers for [1], I noticed split folios being
swapped out-of-order.

            swap-43      [000] .....    18.058584: mm_vmscan_write_folio: page=(ptrval) pfn=0x3000 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.058587: mm_vmscan_write_folio: page=(ptrval) pfn=0x31ff flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.058589: mm_vmscan_write_folio: page=(ptrval) pfn=0x31fe flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.058591: mm_vmscan_write_folio: page=(ptrval) pfn=0x31fd flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            [...]
            swap-43      [000] .....    18.059590: mm_vmscan_write_folio: page=(ptrval) pfn=0x3003 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.059592: mm_vmscan_write_folio: page=(ptrval) pfn=0x3002 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.059593: mm_vmscan_write_folio: page=(ptrval) pfn=0x3001 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC

I was working on a fix for that, and was pointed out at this work. So I tested
patches 1 and 7 (this one), and got a similar result as the fix I was working on:

            swap-42      [000] .....    15.066417: mm_vmscan_write_folio: page=(ptrval) pfn=0x3000 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-42      [000] .....    15.066420: mm_vmscan_write_folio: page=(ptrval) pfn=0x3001 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-42      [000] .....    15.066421: mm_vmscan_write_folio: page=(ptrval) pfn=0x3002 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-42      [000] .....    15.066423: mm_vmscan_write_folio: page=(ptrval) pfn=0x3003 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            [...]
            swap-42      [000] .....    15.067372: mm_vmscan_write_folio: page=(ptrval) pfn=0x31fd flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC                                                                                       swap-42      [000] .....    15.067374: mm_vmscan_write_folio: page=(ptrval) pfn=0x31fe flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-42      [000] .....    15.067375: mm_vmscan_write_folio: page=(ptrval) pfn=0x31ff flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC

With that, you can add:

Tested-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>

Feel free to use these results in the commit message, if you find them
appropriate.

By the way, this happens on 32-bit x86 as that has no THP_SWAP support, but
I suspect it would happen whenever swap is fragmented enough to not be able
to allocate room for the full large folio.

Regards.
Cascardo.

[1] https://lore.kernel.org/linux-mm/20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com/

> ---
>  mm/huge_memory.c | 18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index e16b93318613..2ff201a5e5f3 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -4076,7 +4076,7 @@ static int __folio_freeze_split_anon(struct folio *folio,
>  	struct folio *end_folio = folio_next(folio);
>  	struct swap_cluster_info *ci = NULL;
>  	const int old_order = folio_order(folio);
> -	struct folio *new_folio, *next;
> +	struct folio *new_folio;
>  	struct anon_vma *anon_vma = NULL;
>  	enum ttu_flags ttu_flags = 0;
>  	struct lruvec *lruvec;
> @@ -4137,15 +4137,15 @@ static int __folio_freeze_split_anon(struct folio *folio,
>  	ret = __split_frozen_folio(folio, new_order, split_at, NULL, split_type);
>  
>  	/*
> -	 * Unfreeze the after-split folios and put them back to the right
> -	 * place. Keep the head @folio frozen until the end: sub entries
> -	 * in swap cache must be updated first, so a concurrent
> -	 * swap_cache_get_folio() cannot return the head folio for a sub
> -	 * entry (folio_try_get() will fail on the head @folio until unfreeze).
> +	 * Unfreeze the after-split folios and put them back, keeping @folio
> +	 * frozen until every sub entry in the swap cache is repointed, so
> +	 * that a racing swap_cache_get_folio() cannot folio_try_get() the
> +	 * head.  Backward is also the reclaim order: the pieces queue just
> +	 * before @folio on the LRU, or at the tail of @list, both drained
> +	 * from the tail.
>  	 */
> -	for (new_folio = folio_next(folio); new_folio != end_folio;
> -	     new_folio = next) {
> -		next = folio_next(new_folio);
> +	for (new_folio = folio_prev(end_folio); new_folio != folio;
> +	     new_folio = folio_prev(new_folio)) {
>  		zone_device_private_split_cb(folio, new_folio);
>  		folio_ref_unfreeze(new_folio,
>  				   folio_swapcache_ref_count(new_folio) + 1);
> 
> -- 
> 2.56.1
> 
> 
> 
