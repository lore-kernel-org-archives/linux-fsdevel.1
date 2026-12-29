Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546513;
	b=jzEI651avaEcwIdJLT9No6z1zwGDWgS/9REE0iU9SRUCzn7GydZknH2wbDO0R1Ki0Uf6
	 QjrytrOj/XFHKKr5LZXRG3tRkvOYx9UM/yeWZfXuyYGcvbzZw+jSFrFSoMM9/WfKyYgpr
	 sY62cEoms1hZkrYgc9CyAYvjiuf2DL5BRNW9u0KZXtFckmUST6985Tcaj9uZ8e+plcK00
	 Nc0isoL5es5Lr/2FlNSn9FWSTgQ/T7Zff3P6STT9Rlgh0szvETvBT9cqL8nSBd2rQvBUh
	 6BRln5xOg4Hz6YtT8B+k62DHwgSEH7joZcJwKUASSIxzjwAVxgB9H7wybggBH6twJwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546513;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/WTdIzwIwiHG0F3RBPrCrs+D5ta9euFKGpm2rL4B8Yk=;
	b=B9uC9PjzZiBTun0ARCrgPuGtehmOVcIFDqolUP3fBuyhxjc1e6hSi8esLc/tggSsr32C
	 FlPjB6yohJuamJjK/mjHaTRx5GVRQSQNp4/jeES/NTXjzvyCx9CmIO9aH6S6Sk2Tuyl37
	 YisYvOmfDbBvNpPKVI9I6HSRvosSixuynDrF3O0EUtBoSfWL5Lf5/QU88uAwoom6buy+y
	 zKYVT/HLOZw40Qcgo6/bAR6n1TWbW/avND1jvIgtX5b532u9YfotTWhWAWZulhK7Oil6U
	 dcRJEVukrRXnc/iUPNCuVUBTOe7242RlcABkDQGrwg1OXO4RkNEm8kPgj8rYOGn1fDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcQl0ct0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B29606A31F;
	Tue, 29 Dec 2026 12:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcQl0ct0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D937E1F000D9;
	Tue, 29 Dec 2026 12:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546513;
	bh=/WTdIzwIwiHG0F3RBPrCrs+D5ta9euFKGpm2rL4B8Yk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TcQl0ct0oc3ur7o1h8YB9xQtKqKDwQzfxoORxvc6M+9EP8f/tE+shXHcJ4CyBYZUp
	 s9QBREquhq7OX61033nhyETBYzkboCEyZ27e/Kuxa7Uus7JQiilMc/rVrV9y7TId81
	 5ytwJxV0/WXVqCclnGqCNFQbRHCjODdD9S7XpKWqv9jqFE73XRULknfcaCsvxZPoMC
	 K9eg+ZeEE4N+DUEhBp+Kq4CVqh5rBV8PRKObulIwomGE6yXPLlByPtl1fQELjTEMCe
	 RarHG5SnAyp0iTLxjpWeOfmvukiOrmv661kGbIfWzthBXHt7aAAIzNuMO/vZUrgCVL
	 ZwjEIFABT+S+Q==
Date: Tue, 29 Dec 2026 12:15:11 +0000
From: Harry Yoo <harry@kernel.org>
To: Astolfo <git@astolfo.dev>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	vbabka@kernel.org, hannes@cmpxchg.org, nat@pixelcluster.dev, 
	arunpravin.paneerselvam@amd.com, corbet@lwn.net, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [RFC PATCH] mm: include shrinkable GPU pool pages in MemAvailable
Message-ID: <azOcmZFU3T1QxeIC@kernel.org>
References: <110961a5-bc9e-4be2-bed2-10c3d8895a23@app.fastmail.com>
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
In-Reply-To: <110961a5-bc9e-4be2-bed2-10c3d8895a23@app.fastmail.com>

On Fri, Dec 25, 2026 at 11:33:05PM +0000, Astolfo wrote:
> When a GPU workload releases its buffers, TTM can keep the backing
> pages in a pool for reuse. The pool shrinker can return these pages
> to the page allocator under memory pressure.
> 
> The kernel reports these pages as GPUReclaim in /proc/meminfo. They
> are outside both the file LRUs and KReclaimable, so si_mem_available()
> misses them. On systems with integrated graphics, the pool can hold a
> substantial fraction of system RAM.
> 
> Include NR_GPU_RECLAIM in the reclaimable kernel memory estimate
> before applying the existing low-watermark discount. This leaves
> GPUActive out of the estimate and keeps the reclaim policy unchanged.
> Update the description of MemAvailable in the proc documentation.
> 
> This change depends on fixing TTM's DMA pool accounting first. Stale
> GPUReclaim charges could otherwise inflate the estimate.
> 
> Codex helped investigate the discrepancy, wrote the reproducer and
> drafted the patch, changelog and validation harness.
> 
> Link: https://lore.kernel.org/r/20261008-ttm-gpu-stats-dma-v1-1-8660b659fe52@proton.me
> Signed-off-by: Astolfo <git@astolfo.dev>

You cannot contribute to the Linux kernel as an anime character.
Please provide your real identity (as mentioned in the process
documentation).

> ---
> I observed that reported memory usage remained high after a local
> LLM inference process exited. On inspecting /proc/meminfo, I found
> that GPUReclaim accounted for much of the apparent usage.
> 
> To test whether applications could use those pages, I filled and
> released Vulkan buffers on an Intel Arc B390 running Fedora's
> unmodified 7.3.11-300.fc45.x86_64 kernel. After three seconds, I
> began allocating anonymous memory in increments, touching each page
> and retaining all allocations until the end of the test. I did not
> invoke drop_caches.
> 
> The following measurements are in MiB, rounded down.
> 
>   Stage                      MemAvailable  GPUActive  GPUReclaim
>   Before GPU allocation             26347        947          50
>   GPU buffers filled                13020      14273          21
>   GPU buffers released              13069        933       13347
>   21504 MiB of CPU memory held       4897        696           0
>   CPU memory released               26441        483          23
> 
> The process touched more memory than MemAvailable reported just
> after the GPU buffers were freed. Sampled swap usage stayed below
> 1 MiB. A safety stop ended the run before the planned allocation
> target, by which point GPUReclaim had fallen below 1 MiB.
> 
> Is there a particular reason why NR_GPU_RECLAIM is currently
> excluded from si_mem_available()? Are there any concerns with
> including it alongside other reclaimable kernel memory?
> 
> Please keep me on Cc, as I am not subscribed to the lists.
> 
> Thank you for your consideration.
> 
> Best regards,
> Astolfo
> 
>  Documentation/filesystems/proc.rst | 4 ++--
>  mm/show_mem.c                      | 3 ++-
>  2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index 7d5d3763d..06182ef28 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1130,8 +1130,8 @@ MemFree
>  MemAvailable
>                An estimate of how much memory is available for starting new
>                applications, without swapping. Calculated from MemFree,
> -              SReclaimable, the size of the file LRU lists, and the low
> -              watermarks in each zone.
> +              KReclaimable, GPUReclaim, the size of the file LRU lists,
> +              and the low watermarks in each zone.
>                The estimate takes into account that the system needs some
>                page cache to function well, and that not all reclaimable
>                slab will be reclaimable, due to items being in use. The
> diff --git a/mm/show_mem.c b/mm/show_mem.c
> index ae85ff955..98239387a 100644
> --- a/mm/show_mem.c
> +++ b/mm/show_mem.c
> @@ -64,7 +64,8 @@ long si_mem_available(void)
>  	 * low watermark.
>  	 */
>  	reclaimable = global_node_page_state_pages(NR_SLAB_RECLAIMABLE_B) +
> -		global_node_page_state(NR_KERNEL_MISC_RECLAIMABLE);
> +		global_node_page_state(NR_KERNEL_MISC_RECLAIMABLE) +
> +		global_node_page_state(NR_GPU_RECLAIM);
>  	reclaimable -= min(reclaimable / 2, wmark_low);
>  	available += reclaimable;
>  
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> prerequisite-patch-id: 57400b0d37cb4c4e455b89a9631d79f5b0e9a9da
> -- 
> 2.98.0

-- 
Cheers,
Harry / Hyeonggon
