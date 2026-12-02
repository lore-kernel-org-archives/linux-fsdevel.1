Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222539;
	b=Ho+mQiJeuO4QFbd2GKg4TIcCf/W20mBDTViIZF+Uas7y46gWlgSCpYh2Hzrq0c2TuyNj
	 6SKpKqqJ8JPuBCFnmM+F88gR173l5JZriMYt+Oyw4E04vv+2VCF56I1Q/Bf8B0Sjb7Ii0
	 olDn40wLe10JWnzoO4Er9D+SxT5MIFg9u+zfR1A0iG9uJZMhcgVJaNCaPwTdKSCo1cfCQ
	 saeGOB7xNDEKeEGkQ1hhBwHAoRyv3fCLUv146KIBhmSseNoYj1meN+MXith8cAn5IyFZT
	 E/CsJZaOTOoZmGcpux1P90DsgUTYd23kS2rKueBL/vKh5ryu26qR5yV49wy5MJeSqbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222539;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=J/xVutXHoXdMYSb6i8j/1rrNJ5KqJ6hsS+flkM7JdbRuIZObeb49wxezRs6nX0iC0D0F
	 MpQBq3xyxXMvUUYY7yi9AqsvWRwGPuhJ1757rCaxJaES0SLXNtPxLqtWZCqvKvjzA/l4A
	 6778fwTOpoODHmiE+Zzma4zeblFqHi0f054FlZ3tYucFf9IDm/1+KvOuKoXEPOABKY+EI
	 UxvjI+jYn33t3RcUWcRQLIxySVNm6m0CeOafljZyhZlHESSLVjmRc8d9JtsVz2e2uw4fA
	 qI2eb7DDob7VJlgwvyYs3KC1cOwm+LAQ+sM4lt9TLpJ4vGOtXJ2icXquPv0HI5BgQew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XRglOh4G;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oH3541uR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Grl2GnLg;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EwTcblS0;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E0C606A322;
	Wed,  2 Dec 2026 14:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E0C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XRglOh4G;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oH3541uR;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Grl2GnLg;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EwTcblS0
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CB9B21FB55;
	Wed,  2 Dec 2026 14:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796222536; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=XRglOh4G7DJke+rf9ShTLeqxbNGN9AC+obJDSlGwN9yotRjIqaNl8Sb2CLUy4eNOYaqbsI
	pBTyEbFRcgBWdcijgtUAlTDttXREoSWeov0gajrG7sC3hZqRqrOYUY/nRC73YWHgV+Ca9e
	dzPcqUQq/JCvCGPIt4KT72JAvKpepj8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796222536;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=oH3541uRlUQZ7+wQooF/mXg4snNoVvK+l+P1whU5/1hMdDcgFWMFTNCWhDmnim/ahxeloo
	XbJouDK7DJrPg1CA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Grl2GnLg;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=EwTcblS0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796222534; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=Grl2GnLgtaaYGUAgLq2F8XNXVgItcYFpW12WfKN4Y761t+osI4VWFOXqcCQp9DLpG1soWK
	F3LAhpB0CBmaaE07WYhiCe+XqH8S0aeJF6ySIYKbZPMRuDPRmuebzKJqq/zoU2erq29Rk0
	Mt6+IdQ26wVkhM/W3xFodGPifJ1mukQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796222534;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=EwTcblS0lxsrvQ7oqvDTSDMFE2jfNFSX9IA5Db6QkBo2wKXQ4UMD7x4yzAWsMnfjE2MJjU
	uB+Vm+/2hE1NZRDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9A63213505;
	Wed,  2 Dec 2026 14:42:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id C5FiHUYuEGuhbgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 14:42:14 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 34D018D3CD; Wed, 02 Dec 2026 15:42:14 +0100 (CET)
Date: Wed, 2 Dec 2026 15:42:14 +0100
From: Jan Kara <jack@suse.cz>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org, 
	jack@suse.cz, david@kernel.org, axboe@kernel.dk, 
	Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, 
	tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, 
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, 
	joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, 
	clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, 
	shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the
 folio lock
Message-ID: <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-3-usama.arif@linux.dev>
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
In-Reply-To: <20261202142513.2951661-3-usama.arif@linux.dev>
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWELVE(0.00)[35];
	RCVD_TLS_LAST(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[linux-foundation.org,infradead.org,suse.cz,kernel.org,kernel.dk,lst.de,cmpxchg.org,columbia.edu,gmail.com,didiglobal.com,nvidia.com,linutronix.de,suse.com,sk.com,gourry.net,intel.com,linux.alibaba.com,goodmis.org,kvack.org,vger.kernel.org,lists.linux.dev,surriel.com,linux.dev,meta.com];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	R_RATELIMIT(0.00)[to_ip_from(RLzpx5pxryempfw56thk9gumsg)];
	DBL_BLOCKED_OPENRESOLVER(0.00)[linux.dev:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.cz:dkim,suse.com:email]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: CB9B21FB55

On Wed 02-12-26 06:24:37, Usama Arif wrote:
> Lookups without FGP_LOCK clear PG_dropbehind and then test PG_dirty to
> adjust WB_DONTCACHE_DIRTY without holding the folio lock, so they race
> with dirtying and cleaning and the counter drifts. Do it under the folio
> lock and inside the wb transaction, and leave the flag set if the lock
> is contended.
> 
> With a 50us delay widening the race, the counter was left at 25 to 522
> pages after sync in three five-minute runs; with this it was 0.
> 
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

Although I have a nagging feeling I've seen a fix for this somewhere
already.

								Honza

> ---
>  mm/filemap.c | 25 +++++++++++++++++++------
>  1 file changed, 19 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/filemap.c b/mm/filemap.c
> index 64eefcdb24b393..a49cca600f8c3e 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -2104,19 +2104,32 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
>  
>  	if (!folio)
>  		return ERR_PTR(-ENOENT);
> -	/* not an uncached lookup, clear uncached if set */
> -	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio)) {
> -		if (folio_test_dirty(folio) &&
> -		    mapping_can_writeback(mapping)) {
> +	/*
> +	 * Not an uncached lookup, clear uncached if set. Dirtying and cleaning
> +	 * normally hold the folio lock; take it to keep WB_DONTCACHE_DIRTY in
> +	 * sync.
> +	 */
> +	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_dropbehind(folio)) {
> +		bool locked = fgp_flags & FGP_LOCK;
> +
> +		if (!locked && !folio_trylock(folio))
> +			return folio;
> +		if (mapping_can_writeback(mapping)) {
>  			struct inode *inode = mapping->host;
>  			struct bdi_writeback *wb;
>  			struct wb_lock_cookie cookie = {};
> -			long nr = folio_nr_pages(folio);
>  
>  			wb = unlocked_inode_to_wb_begin(inode, &cookie);
> -			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
> +			if (folio_test_clear_dropbehind(folio) &&
> +			    folio_test_dirty(folio))
> +				wb_stat_mod(wb, WB_DONTCACHE_DIRTY,
> +					    -folio_nr_pages(folio));
>  			unlocked_inode_to_wb_end(inode, &cookie);
> +		} else {
> +			folio_clear_dropbehind(folio);
>  		}
> +		if (!locked)
> +			folio_unlock(folio);
>  	}
>  	return folio;
>  }
> -- 
> 2.53.1-Meta
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
