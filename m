Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738288;
	b=Xn7a+QNPBkS/TmkBREcaYLVYNFTVhtgxIQMxnYqb7pYE/47VSIUKisAnsiB/7ScHzw6O
	 bjaaUcnBcnCQZTfe5LsGI4U0yGALdLnnCM7WR1/ZOejyRyaeUeoEIq2n/cVOQ1hyiY0Fx
	 8q/cQ1S28M+oYR8L0LhHe+aP9AoRd1nfq+gVu8spL2NM1P/f+gEjc2pYd4gtbQVsBY8tB
	 HI+FfeUtVTFV9qRv63cmEwISrzLSLiSoBQqWF6Rvko+3+xGP8S+gBgoxCdBFBDxvDoIQo
	 lcjZsyfp5/a+vGyQcOe0YZVpfekImllWn7bUevpPWVZxygEGLPW+gVrUy9svyBNWzag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738288;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+EOmxOdLUkfoeWIer6A23VNKjk9KIfuM6vr655cW8m8=;
	b=AdiKm3F0PkxIZGULueTpi17DqIkM3X0o9fBD9QRFbIecgGl64/pJjalfHzjEOnJ9ltw7
	 3h8nLgcHYmSeyfyA1vDfiXZYEBm2TUOZgiUDj6JStrMP1P9kxf1o+uxNGm/zCW52B1j5H
	 JNG9It2ghhcNOGHOrHOcviyqEgoSiPGAdvPJB+kq7Lp/aMBobWVhF5wmJ5Al/NC9vhXro
	 23fNK+SLg6/V6jssjKFP/K0dHkr88QNiH9bGtrqdC93J2Y3a/BJXKfzLNJu+jbuohN7zK
	 q7/DbAX4u2uLZDSJ+93Ak9zoXJDOMQPYJAZs9WK4tUKZvm62DTO2J3l6oOTj+4uFVGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G10Uv22O;
	arc=none smtp.remote-ip=95.215.58.35
Received: from mta1.migadu.com (out-35.mta1.migadu.com [95.215.58.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA51606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 13:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G10Uv22O
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UQble36XNi2lP2VcUFfibtQyWUr/BHXtIgPzDdm9H2Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738285; v=1; x=1797343085;
 b=G10Uv22OdOsrjNgTsG460ywD5jlX/PFKfjUMMxpzASJip5a2m6gGcVwFv5CzfF0y0/uf8ck/
 lMew/S5c8kyK1SYe1IDZtXj36IAdqpOsfWCQUzTAMS8b+CsfNqMPFgs1fK/DVmogf8Z4WZgtuoz
 G39K6mnEcVFJESUMITNC/WYI=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 015fc34c4ed00886;
	Tue, 08 Dec 2026 13:58:05 +0000
X-Mizu-Trace-ID: 015fc34c4ed00886
X-Migadu-Flow: FLOW_OUT
Message-ID: <9e7a0735-3ffb-4b5c-ab07-8f1030458f19@linux.dev>
Date: Tue, 8 Dec 2026 13:58:04 +0000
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
Subject: Re: [PATCH v2 1/3] mm/filemap: clear PG_dropbehind only on clean
 folios
To: Matthew Wilcox <willy@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, jack@suse.cz,
 david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org,
 tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com,
 ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com,
 byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com,
 matthew.brost@intel.com, ying.huang@linux.alibaba.com, clrkwllms@kernel.org,
 rostedt@goodmis.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
References: <20261207195856.2262491-1-usama.arif@linux.dev>
 <20261207195856.2262491-2-usama.arif@linux.dev>
 <axcXMjumrwrtxKOv@casper.infradead.org>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <axcXMjumrwrtxKOv@casper.infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 07/12/2026 12:29, Matthew Wilcox wrote:
> On Mon, Dec 07, 2026 at 11:58:05AM -0800, Usama Arif wrote:
>> +/*
>> + * PG_dropbehind may only change on a locked folio that is clean under the
>> + * i_pages lock. Dirtiers set PG_dirty before taking that lock to count the
>> + * folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be counted yet.
> 
> Don't leak so much of the underlying implementation into comments.  It's
> cnfusing bcause there's no mentin of PG_dropbehind in the function.
> Say instead:
> 
>  * The dropbehind flag may only change on a locked folio that is clean
>  * under the i_pages lock.  The dirty flag is set before taking that lock
>  * to count the folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be
>  * counted yet.
> 
> Except this is miserably bad writing.  Instead:
> 
>  * Both the i_pages lock and the folio lock must be held to change the
>  * dropbehind flag.
> 
> I'm confused why you mention WB_DONTCACHE_DIRTY here.  Maybe because you
> used to adjust it in a previous version of this patch, but does it still
> make sense to mention it now that this function doesn't adjust it?
> 


Yes, v1 still decremented it when a lookup cleared the flag on a dirty
folio, as the code before this patch does. I kept it to explain why the
folio has to be clean, but the changelog covers that, so I'll drop it.

I'll use your sentence (Thanks!), but keep the part about the folio being clean.
A folio is counted when it is dirtied and uncounted when it is cleaned,
both only if the flag is set, so the flag must not change while the
folio is dirty:

 * Both the i_pages lock and the folio lock must be held to change the
 * dropbehind flag, and the folio must be clean.


>> +static bool filemap_clear_dropbehind(struct address_space *mapping,
>> +				     struct folio *folio)
>> +{
>> +	unsigned long flags;
>> +	bool cleared = false;
>> +
>> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
>> +
>> +	xa_lock_irqsave(&mapping->i_pages, flags);
>> +	if (!folio_test_dirty(folio))
>> +		cleared = folio_test_clear_dropbehind(folio);
>> +	xa_unlock_irqrestore(&mapping->i_pages, flags);
>> +	return cleared;
>> +}
> 
> The function itself is fine.
> 
>> +/* A lookup without FGP_DONTCACHE keeps a clean folio cached */
>> +static void filemap_lookup_clear_dropbehind(struct address_space *mapping,
>> +					    struct folio *folio, fgf_t fgp_flags)
> 
> Indenting to match the opening paren is a mistake.  It forces a
> reindentation when function names or return types change which obscures
> the mening of the change.  Just use two tabs.

Will do, here and in patch 3.

Thanks for the review!
Usama
