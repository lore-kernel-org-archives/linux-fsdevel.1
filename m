Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308116;
	b=zTjEQ/1hX2zdxxhkMzTNyP7hyX1RzBuRIGwRol5j7V3K6OUNQGpDJesr7TWya+tSyQez
	 RiNLADwE1/3ycPiHcXNfGhVWRX6vuZMylQ41NP/pwk1uUzkZIO+GIZg0uPT20PALGutBA
	 kMXDd6WFukTiUu+0EQGpWnwPVkWV7DNedVOOloNzk9t6k3EXKvCeIn+q4OR064lXogoJ3
	 KSOJPu0sHZm3/wVBsebGcq3k9rSG3Hptwty/dK3Z2USpy95dBACRAyLhB8X7chdIt8GRp
	 /Uykfmb2nOoZB9Hn2jsYOM1kZ1nSfMVyr3WVLrE61A36Ra/8kJgmYMnNkRdLvPVqleQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308116;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/JuIOXgy8hUSvLfuvjqpZQrTecp1iOTRVBZeuHSZ1eQ=;
	b=m5pn324XOtjApUV40vb/uq3xmgY6177j0ts+ffR93FSTrPF9/TFNlpWm+nlAWdWZtGTd
	 zhgDLdizrQm7vmruLBR6xNt3GEBRff7tebrxiGQQ6LoHg7DAwQOLorE8VbMGhNnKyj7fh
	 qugkVqvTOGshWtkVXCA772VEMSWsDdSF/R8jPRoGuGa770jRQ1RsPbOdjEXsus+AwgnXW
	 2/PNlY8Sud67o1WbkSko6cYNRN9UN0r8hspkDgMn7LbmWiLcJDOPM8Nw4ydtQlqOv/nlR
	 GlvoO7iPRNzScISSwH4i1qmI/Wxf7QiT/fVqTL4oHTOYhG72enM60T6uahDvzb5tMHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iDLbdGs2;
	arc=none smtp.remote-ip=91.218.175.87
Received: from mta0.migadu.com (out-87.mta0.migadu.com [91.218.175.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FF3606A334
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 14:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94FF3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iDLbdGs2
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cS8WrMlhtH9dTFlpUE2/8kWMJA5Uu/FmyFrIh+vZjb4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308113; v=1; x=1796912913;
 b=iDLbdGs27RjVjlZOvEcLGkiSrlF8TAelZO/LLhUlqxiwU0QCTvP9P6UeNAlkSSLgf5ZCEagJ
 QUJzxjfnvP+wlTmM7eRzTRih9QPV6zSq7d0zEvz7+QLxRKRGBMzxIBg7ePYGm15ABGCRQ3cZ+sd
 Dd5exIfVhqBZ0vfCY66+tu1g=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 97a71b34de019d2b;
	Thu, 03 Dec 2026 14:28:33 +0000
X-Mizu-Trace-ID: 97a71b34de019d2b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:27:56 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 03/14] lib/xarray: specify SLAB_MAY_ACCOUNT
 for radix_tree_node cache
Message-ID: <axF8SrxQ2iQ44XV7@fedora>
References: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-0-096800aa3330@kernel.org>
 <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-3-096800aa3330@kernel.org>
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
In-Reply-To: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-3-096800aa3330@kernel.org>

On Wed, Oct 21, 2026 at 12:46:44PM +0100, Harry Yoo (Meta) wrote:
> XArrays with XA_FLAGS_ACCOUNT (e.g. the page cache) allocate nodes with
> __GFP_ACCOUNT, and xarray/IDR callers can also pass GFP_KERNEL_ACCOUNT
> directly. Specify SLAB_MAY_ACCOUNT when the object may be charged to a
> memcg. __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: __filemap_add_folio() (i_pages has XA_FLAGS_ACCOUNT)
>   -> xas_store() -> xas_alloc() (gfp |= __GFP_ACCOUNT)
>   -> kmem_cache_alloc_lru(radix_tree_node_cachep)
> 
> Assisted-by: LLM
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  lib/radix-tree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
