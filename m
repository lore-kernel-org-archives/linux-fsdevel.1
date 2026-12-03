Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308162;
	b=rSfiFPwMCKwzlsiwfajK4ik1nXANfMt0snawnta4a/i3r0smwWeRcLOi9b+dEOGdaPFe
	 j625TNd0xGT4pDrhXqlVSVIPDLWo5iXQ9ifYejEeeECV3CNLuW/SQJ8tqMpuYl1US5I3f
	 J+lAOLJXmgfza/6DisSMbbgL/MYtCnu0O4MpAOjuc/LFX/WmeYnW19LqZn+vo9mQixPmy
	 PYTkkNnvlaZr9rdJZi0aCV3znlNYWs4pD8HnaANy9rO8gM8xHPmy5u313d0mdoxMPhPFO
	 eg8Obds7fbQnH+gFrGRcOFLLW0tl/GUhYFxkaEVnImPn/MSEY7IacgaKrR56rVEplbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308162;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZfIWeUkLgKwD9uOjyyaHuM2ETMB5FE7mHJtMmgutLfI=;
	b=M1w9w8+k383MQkxbzh4K+BmnNgtQINWZAaEM1Y55KKQ2D0FHcIXFHSl6XY45xZXUNTx2
	 jDwJhYadRg/VFrf/y6ISfylNa+419zIgSS/V8DJFvUkteh2KGYlwyQNoPqoK/ol2/ybrc
	 jFJm6yHdLGCZsXqtU+eNoj1Wno+dthF9G4XhffF0UYzpUM1B4b0zLgjfR23+CWPd3faEm
	 8StR+JZFIeds6Wi5yywCCNktNHc/iRj+CGkAUV4bOJAiUZNg8V8Dv0NdwrJkpJuM07aHh
	 rFOPSrgkv5l6uk7F+QCosa2sMJ6J+53bMdUaae1xQ4S7o+7w8LQgaST2S+0rHEN5qDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="RDOX/yHb";
	arc=none smtp.remote-ip=95.215.58.118
Received: from mta1.migadu.com (out-118.mta1.migadu.com [95.215.58.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD1B606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 14:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD1B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RDOX/yHb
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sDpN/V7ZZ+tvVqaRsebHUavraugGN6uMyfkjPEzzLe8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308159; v=1; x=1796912959;
 b=RDOX/yHbh3vApQXIQAab7LBNq+MRV731ojU56SKfIRcGBLbp9qoN/jix6jMh1NOLlRd1Bua2
 j/RG67yXpIWdDeEpqNDGL08arBv8/gSh3xRdEwptVi6vaR6HD6ojifUjCuOfFUDasrxrnvSB5N3
 4gXBkD7bXNuvepNUab5DLSes=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7eb592b1862e2177;
	Thu, 03 Dec 2026 14:29:19 +0000
X-Mizu-Trace-ID: 7eb592b1862e2177
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:28:59 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 04/14] fs/buffer: specify SLAB_MAY_ACCOUNT
 for buffer_head cache
Message-ID: <axF8lYTLSa4XsoZX@fedora>
References: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-0-096800aa3330@kernel.org>
 <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-4-096800aa3330@kernel.org>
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
In-Reply-To: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-4-096800aa3330@kernel.org>

On Wed, Oct 21, 2026 at 12:46:45PM +0100, Harry Yoo (Meta) wrote:
> Buffer heads are allocated with __GFP_ACCOUNT to charge them to the
> memcg of the folio they are attached to. Specify SLAB_MAY_ACCOUNT when
> the object may be charged to a memcg. __GFP_ACCOUNT without
> SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: ext4_getblk() -> folio_alloc_buffers(GFP_NOFS | __GFP_ACCOUNT)
>   -> alloc_buffer_head() -> kmem_cache_zalloc(bh_cachep)
> 
> Assisted-by: LLM
> Cc: Alexander Viro <viro@zeniv.linux.org.uk>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: Jan Kara <jack@suse.cz>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  fs/buffer.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
