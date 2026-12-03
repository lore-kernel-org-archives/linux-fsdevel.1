Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309665;
	b=TB6y2ZS0F4CX+9r/BqHKEffjX3ksuEfUxJB61gCQuVokJHg9bFzBucTKDB7SSbxhfFOj
	 EI8gLuBmrPmRrN3F0DoPqLCpoaMCsQ0XopkNkmqGmMcKcTRuMRyOHHfB52KVGXwNdMDKm
	 V4kd9Vx+78Txpe31/HL4/WZUNlMAZ4Vkqs4bzUyQrXrfi+5IVnTbvj0S+qj6Zff1U/ZLr
	 TgqsyytkNz650+NZMIXevD3UNtA5mTLx0NVdtvz5cFFqGBVbJTiQR8bz+4nC+AZE4PfzC
	 yWwGTKtjDdwGWCu+vz+o5F75LokVkw7VD4NIGaX1SU36DbdLT+Wq96WTr1fFXPEXM7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309665;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vr+TtZJgfVmeIhXaLogqILLBoPcEPlzoj9fxq4BzxU8=;
	b=DEC2IJzQJrpdWSselCKtjNXMQE8G1CtWp/F191Z5SjV5wq7r+wN3iPo8FCj246nUyNhB
	 Xrkjo8u0YVNI45kR+yecfAfmQ4PX5uDJzu+9s7rgEySnWyqSE+Fa+enpEvik3FhsJZnUj
	 IB3ujkIulPiKZNWj4B/BSl4jJoNX6vTNjY9yaw7z3sOMGRbaIofBAcyWFxOvahsLQjhZj
	 f5/fL+gdoA4AlUJrFDChyDEh3uJi5x2wWzER1CY7I6dqGU5CvdVVdLh0QrH54KwS2ulsY
	 S0t9kYZhIFqCEuwA7EfEfsCAJ8/uwpcDgeL9X1p1AAtHSWoLKtPOGmTE3spGMMnpqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XlE+oefo;
	arc=none smtp.remote-ip=91.218.175.55
Received: from mta0.migadu.com (out-55.mta0.migadu.com [91.218.175.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703A1606A32F
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 14:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703A1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XlE+oefo
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iwCUXFDxQLBnDBnEd5fjt8hGs5mZYn7dX3009oDR0Xc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309662; v=1; x=1796914462;
 b=XlE+oefo76xGVjyt8GZTxEP3yiXheoP13flppAaQrzvDp7WVDDDj4VAn89bBI6jDHZw4EbDp
 e9D5jiYVJjaPxhzPxW0gaY7vmEzKeAjJjESkLj3ZVldTdPbKz5Wrk6/Ny8FNNAVv4K29yKgwIvg
 CQy6IENCjNo8cxMc+bRnngNc=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2d3019dcc0b60f67;
	Thu, 03 Dec 2026 14:54:22 +0000
X-Mizu-Trace-ID: 2d3019dcc0b60f67
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:53:47 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH slab/for-next v2 07/14] arm64/mm: specify
 SLAB_MAY_ACCOUNT for pgd_cache
Message-ID: <axGCYYL4G7x3jnQz@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-7-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-7-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:08PM +0000, Harry Yoo (Meta) wrote:
> When PGD_SIZE != PAGE_SIZE, user PGDs are allocated from pgd_cache
> with GFP_PGTABLE_USER, which includes __GFP_ACCOUNT. Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path (e.g. 64K pages): copy_process() -> mm_init() -> pgd_alloc()
>   -> kmem_cache_alloc(pgd_cache, GFP_PGTABLE_USER)
> 
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Mark Rutland <mark.rutland@arm.com>
> Cc: Anshuman Khandual <anshuman.khandual@arm.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  arch/arm64/mm/pgd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
