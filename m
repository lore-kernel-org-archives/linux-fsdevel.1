Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675409;
	b=Cy5OJ/CCBe7HK3dwgE1w4vq80znJVSeapnYiD8nJB6MQjA5gfPpGIJd2hfJsznjh0sh7
	 8eTZl5UAFd/eZwZ0gnFWPB9fDcAA+SM2ZvaY1Oeit1UgSGqb236Hk5ByCXOT7dWXMzo1Q
	 XmueVF5Xaud5MJDniJtdpX4g4LyNR+vdIFYrWaxJ84VWCoQpNsGJdYgnIh3XPTZ6G7jm1
	 Mhy6Hh1ONLh03Bh0wEdiBZKxVZl3n+FL8st1yDKXJMr8Rpdp4xq/GSgkHRZhjpP1FUxPi
	 OKwzOwbWioYDOMx/hhrvJ8CwHhdYWDbmCjCBZeSs0OrAFKOq8dIc7Bv9rXaSsdMYd+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675409;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=kTC34fTsO0e0LTgcHW0smWeEl10RIGKo1/BRFfbgwbA=;
	b=ApEE/w3eeGpoawwmnnWUZqw3n+tlp4ZCZUJh8TE7HQ+pfPxSMArAw/sl7Ecptgu8KuB7
	 eezCqPBB3Pc/NEbBt3cABV10NuKjYPAjXgBNNej3qp9g6j3gZDGvrhibZIqu+iSK4serY
	 6fb5MV2QEK7Je7u4QRfsD4ZLCNduSgjfYlG5g7UBJUeOwE1EEMh9wFSFsziPR/ckULf1f
	 oHSj9hyr5QhftxPoyKaq5UQD0FBvJwT7oZ+hY5YejSupbKS4xagmHFI/5yzlRUCz81qxD
	 Beu0jLDV7NRkCVrvVABIikTEL69JrP369l6Gw+S2O+Hs4ce10ox+gfb138I2Vdrc/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=P+O0Mrbw;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6A7606A33B;
	Mon,  7 Dec 2026 20:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6A7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=P+O0Mrbw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kTC34fTsO0e0LTgcHW0smWeEl10RIGKo1/BRFfbgwbA=; b=P+O0MrbwDUhzU+QJxb1ORBR8dF
	/GJGFXndhES/azaGL6oBs1a6OqADYgoopiy4C85g1LjHzUIbc2cKWdNluwruSZnAADGwsA4CVpY97
	PaqKNf1kw5OyONXe9j44L5cSZcUVLENgdVW3KRf1isqyIJS0ad4927RD70BSS25UuXU4MMlABA6Xu
	o96qPV/ECcnP224C5GLcGjImz6UkP7Q60pDO5vbGKr8DU0vrMV/bC0At6S1WmSx+1wvdReSvmjhOL
	Jk0dzvoJg3uUW9KljyiZEMNTyVlez1YBtlltd+W8tEt5bgEYPkwKYIE0W+BgkeC/Lg3Owf0kCCz5V
	ljT+1GFA==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafLA-0000000AcAL-1ziq;
	Mon, 07 Dec 2026 20:29:40 +0000
Date: Mon, 7 Dec 2026 20:29:38 +0000
From: Matthew Wilcox <willy@infradead.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, jack@suse.cz,
	david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org,
	tz2294@columbia.edu, ritesh.list@gmail.com,
	chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
	mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
	gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
	ying.huang@linux.alibaba.com, clrkwllms@kernel.org,
	rostedt@goodmis.org, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev,
	kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] mm/filemap: clear PG_dropbehind only on clean
 folios
Message-ID: <axcXMjumrwrtxKOv@casper.infradead.org>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
 <20261207195856.2262491-2-usama.arif@linux.dev>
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
In-Reply-To: <20261207195856.2262491-2-usama.arif@linux.dev>

On Mon, Dec 07, 2026 at 11:58:05AM -0800, Usama Arif wrote:
> +/*
> + * PG_dropbehind may only change on a locked folio that is clean under the
> + * i_pages lock. Dirtiers set PG_dirty before taking that lock to count the
> + * folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be counted yet.

Don't leak so much of the underlying implementation into comments.  It's
cnfusing bcause there's no mentin of PG_dropbehind in the function.
Say instead:

 * The dropbehind flag may only change on a locked folio that is clean
 * under the i_pages lock.  The dirty flag is set before taking that lock
 * to count the folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be
 * counted yet.

Except this is miserably bad writing.  Instead:

 * Both the i_pages lock and the folio lock must be held to change the
 * dropbehind flag.

I'm confused why you mention WB_DONTCACHE_DIRTY here.  Maybe because you
used to adjust it in a previous version of this patch, but does it still
make sense to mention it now that this function doesn't adjust it?

> +static bool filemap_clear_dropbehind(struct address_space *mapping,
> +				     struct folio *folio)
> +{
> +	unsigned long flags;
> +	bool cleared = false;
> +
> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> +
> +	xa_lock_irqsave(&mapping->i_pages, flags);
> +	if (!folio_test_dirty(folio))
> +		cleared = folio_test_clear_dropbehind(folio);
> +	xa_unlock_irqrestore(&mapping->i_pages, flags);
> +	return cleared;
> +}

The function itself is fine.

> +/* A lookup without FGP_DONTCACHE keeps a clean folio cached */
> +static void filemap_lookup_clear_dropbehind(struct address_space *mapping,
> +					    struct folio *folio, fgf_t fgp_flags)

Indenting to match the opening paren is a mistake.  It forces a
reindentation when function names or return types change which obscures
the mening of the change.  Just use two tabs.
