Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309414;
	b=Ar4gINvpsLRZmln7oRlGZIirW0biRmDNqu/BEmtPlI88eVJOT2xMUmuMTwoxPOH4cFg/
	 OnpSCmN84WdXnU9SCPE/SCjb51m5VH0CpLg6rdZz6/tlE52B7sNO/55pNn0jrP1x00Wos
	 hG9WQmv9TVFifMgr89J4pRLCzw5M5OcuL5+/D9a3afF6KdIarkbUh6p/YUNkP09PFLrcf
	 UFnsY9KWjTrrThHlt/amMXfscLZX91+4RQn8SwTw0XjV3hBznQZmZL91zUgpOjjFQEuMs
	 6T1hsvna12rPblQt7X+JQ3Q1Fh+xvR7viXI0O7KWl6tlY1axptE+sbpRX54p3JZAOiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309414;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=wO6Ua75870FLOSViKBW2NlIoZHVoiKbwwEWIZXdWFkU=;
	b=tyM++8OPi8q32oAlAXOTNW10KKNRBJnnLJcuJeElDA8kT6sD4da6gBqAjYS2OwGrfn1I
	 s/KNqqncv4NTpkaPvFbzYxSIMwjvNkEWCcMDbEZhBkBpKQkYxFt5Lvvvpz1VrJEO96WxT
	 YeVZLwn4TjBKT3QYYWYcUOVUudUVgd3e3kMGS0mkkIEe5mGzvAHsBxSintZ5xdcQzYzD7
	 0P1hsi6JF9q9i7pfPsmkVqpS+LUX6MTOh29VvNkAjiaEMHFOTuj+xDwAgSWL/jaz5L+0G
	 PeH4FtzmTLQCHwrheEuGhBn8ej4SILgj2cNaGZyeaSSKd9TZ2jcimlOcodtz2WGk0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tTSdicqw;
	arc=none smtp.remote-ip=95.215.58.9
Received: from mta1.migadu.com (out-9.mta1.migadu.com [95.215.58.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845BD606A335
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 14:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845BD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tTSdicqw
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=c86YPZ76pKx8ieXydSvu7hqzMk+xVcpNoMjBwJDOOXA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309409; v=1; x=1796914209;
 b=tTSdicqwrozftfgjBjHYh1hdC0gmSTtWTOdKxqLw6nnI3e71oiizcGKbhP+1+nbA356XQ1Es
 4ysbjslULID0FDG93uCAN2gq5+3yN0SVHshqDgBCP3zjvgGjwzjqv8NAhtnuv9vobFD5DLzEZ+I
 UGpxvZ6CVYxiBvxRjf3RY6ww=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4622d42f232e1368;
	Thu, 03 Dec 2026 14:50:07 +0000
X-Mizu-Trace-ID: 4622d42f232e1368
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:49:32 +0000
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
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jason Xing <kerneljasonxing@gmail.com>, Willem de Bruijn <willemb@google.com>, 
	Mina Almasry <almasrymina@google.com>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Subject: Re: [PATCH slab/for-next v2 05/14] net: skbuff: specify
 SLAB_MAY_ACCOUNT for skbuff_head_cache
Message-ID: <axGBYPHMMWPi8d0h@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-5-7c680f02a734@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-5-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:06PM +0000, Harry Yoo (Meta) wrote:
> AF_UNIX sets sk->sk_allocation to GFP_KERNEL_ACCOUNT, so skbs can be
> allocated from skbuff_head_cache with __GFP_ACCOUNT. Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: unix_dgram_sendmsg() -> sock_alloc_send_pskb(sk->sk_allocation)
>   -> alloc_skb_with_frags() -> __alloc_skb()
>   -> kmem_cache_alloc_node(skbuff_head_cache)
> 
> Cc: "David S. Miller" <davem@davemloft.net>
> Cc: Eric Dumazet <edumazet@google.com>
> Cc: Jakub Kicinski <kuba@kernel.org>
> Cc: Paolo Abeni <pabeni@redhat.com>
> Cc: Simon Horman <horms@kernel.org>
> Cc: Jason Xing <kerneljasonxing@gmail.com>
> Cc: Willem de Bruijn <willemb@google.com>
> Cc: Mina Almasry <almasrymina@google.com>
> Cc: "Björn Töpel" <bjorn@kernel.org>
> Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> Cc: Jiayuan Chen <jiayuan.chen@linux.dev>
> Cc: netdev@vger.kernel.org
> Acked-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  net/core/skbuff.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
