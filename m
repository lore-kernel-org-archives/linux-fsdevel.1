Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307708;
	b=Zlgx2N5RNnsxu7HsD8hcXcKFngWgs6VZQloJC6RgynCVrlNmtFtv6UOv3tZbAhUCQS8O
	 n7xjQYXVsxX2m+nir9d1/rYKfzc4XyC007Exe8fLpg8utNGq1PpqmwuL/RlLSIUeYlS7F
	 1HaX22h74PzORSWblNfTAWIv7Lzsbzfg+r3co03pZqlQSJcrTHvLiq25g9mjIg5Q/ShOs
	 S63fkTvpQ069Cgt9d7f68RqAalQ0OcYjc4WkToYJaHKEn6zpxsAcFJvjywy8ZOzTokH4H
	 TcZoOHQpcqstSLhz7asNEpHCM37i8jRtP9PpTvEAvvkCZkWB6yi4OH/QTk70sZTdb1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307708;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NQ6Bf3IqVk23A8Rl2YbWxLunbsPV8/gtBhqHBsRkwzY=;
	b=INZnSbmidQLU8SUpWpcjiLkQkGG7H3T4kDySSL+HXbVFlrC/y8Dz4E55C5x0Om7Zvm8E
	 qX4hUb9H0xj0fZRfduCaXuOZdrLyDnJCKHJOySvbSory/CfmDFMt3y7zoScEoaUj9AEsu
	 Pi13BpLueeg0JMwwb5iWtevnCdSswFtiYD1HKtvnY1hVU71uG8Rs6SrgJwa12L0Ve7K49
	 E79kGeHsVkmP5KQlmU/8+G3tIgmj74kSUwhVaup3QH0qSB64PGAycacmme3U/7E9iNb5L
	 VAxt8bzmQ0FE5WadaLj+HffK9/aDw4+B3EvpDZHyOuiLAEw1QBmCa849kHM8UksTtOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="YGJ/SXkz";
	arc=none smtp.remote-ip=95.215.58.215
Received: from mta1.migadu.com (out-215.mta1.migadu.com [95.215.58.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ECE606A330
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 14:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38ECE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YGJ/SXkz
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=emgn/yDVRMTecepzvFuRi0o4KdC5NKjw2dERziCK4gM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307706; v=1; x=1796912506;
 b=YGJ/SXkzHiGOMHqplM1+9OOugLWS1znrsPxNKOiiW+dJXf19nGBF5WMRiRJN3uF0xjtoSpPW
 FU5wcEnfPQkQR8bi/8uufLd8w0aDUL2BuCyRHXxVTY5x9ECgaVMpARYJowCJH/He9725H9ooVpO
 bGoPdadGENl5gooXM9axywBU=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 28e63dcba7c177ba;
	Thu, 03 Dec 2026 14:21:46 +0000
X-Mizu-Trace-ID: 28e63dcba7c177ba
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:21:00 +0000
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
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 13/14] mm/memcontrol: do not allow
 charging objects without SLAB_MAY_ACCOUNT
Message-ID: <axF6fxtwhiVSmpwI@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-13-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-13-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:14PM +0000, Harry Yoo (Meta) wrote:
> Objects of a cache without SLAB_MAY_ACCOUNT cannot store the objcg
> pointer once slabobj_ext space is no longer reserved for every cache.
> Skip charging when __GFP_ACCOUNT hits such a cache, and warn once under
> CONFIG_DEBUG_VM to catch callers that did not opt in.
> 
> Refusing the charge here is sufficient for correctness: an object that
> is never charged does not access the objcg slot again, and the free
> path already skips such caches via slab_needs_objcg().
> 
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: cgroups@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  mm/memcontrol.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index a07cc73acfc7..0eddb16173fd 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -3707,6 +3707,12 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
>  	if (unlikely(*p == NULL))
>  		return true;
>  
> +	/* Do not allow __GFP_ACCOUNT without SLAB_MAY_ACCOUNT */
> +	if (unlikely(!cache_needs_objcg(s))) {
> +		VM_WARN_ON_ONCE(1);
> +		return true;
> +	}
> +

Would it be better to put this check before `if (!objcg ||
obj_cgroup_is_root(objcg))`, so we can catch abnormal cases more aggressively?

>  	flags &= gfp_allowed_mask;
>  
>  	if (lru) {
> 
> -- 
> 2.54.0
> 

-- 
Thanks,
Hao
