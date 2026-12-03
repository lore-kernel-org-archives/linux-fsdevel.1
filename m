Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291904;
	b=rkL2ol++Ny74CBFD4FOCtog8wXZ7+bXzWA37RCTX59MuyveQ4+ijfbGdBYps0ohfHwc8
	 t23Be50xQWmhL/BUNvjiujxf7Rf/Ovkl8GY9MaLvbGjW3UFUvILrXFjZWLcH8v1t8NZDT
	 T0GPcFwWrZ4Noagl7emHNJUYV3965vlOxtOg/6EcYpQR3UvFwsKBkClEOWFR01CddLwcB
	 neVRJPnlTdCLxlJDxixACyCieQZZRvrDG+N5QsJRi4n/Q2zneininpWux+FVxB3QdlzZZ
	 fNGLlfTSywrvPunmwLThRcde9Lu1jsOm33NAs5Jq5iS1j2nQ/cIuc795C0eoap056dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291904;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=PGYKHB5meHMWouS5GUSdrTv86vVQqPzPy8FYpX7T3b2YVcEIAQPdj2ThOyFUVIy9dx7r
	 ov2lW83zbJL8wc7wvCMdu+KksFximBSb3+Yc+z2WtfNDj2J4HOyw1+XMudO7j5w3K+LIb
	 RdSnIubbAWTheBXxPTuEdwwf+S+z25iJ1h6dPTU2UVBeOksjmKPeDhVqlFLnpYZUKjHR+
	 DTM/nDI/NK3Cv7tddneOZ48S0XqPLQ6hfHKbduapqMNT8PNG+dxaDUL0lp6fe5AKgbke6
	 ANFRVTsv/cYuvTd1jIXmKUeoByzVg2W/0P2O0oVp7C2DSF8dIcelA5K0y6mLmzDzJAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DOG6Tcz5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t6KBlf4g;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=y9WHbtiL;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zkn+wYAE;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6FE606A68D
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 09:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6FE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DOG6Tcz5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t6KBlf4g;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=y9WHbtiL;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zkn+wYAE
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CCC7F5CA05;
	Thu,  3 Dec 2026 09:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796291901; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=DOG6Tcz5dcR9CVKi/M1s7LMiB8ngVV090L1rR0+3+QKgwLpFaP8hG0Qu7r2UrhsP4Iu5xo
	oOD10PB4SIW+5wWcF6OjTldmADEa0/Wo24T3rijleQPQfSMAJMSLOTHlxWPecp0m9UMEYK
	svNDBOQGaVD3ZxNB57krsOJY6OLmFzo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796291901;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=t6KBlf4gQYw/HWELL0iA7clOphGs8xPlCETPaZ/CARrnsgn6qrTZU4OAHxBMhAZ5AOaqUc
	jmeNJvvV1Ew44nBg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=y9WHbtiL;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=zkn+wYAE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796291899; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=y9WHbtiLLNsExW4o1kCvXHMB+4eBNxntkB9zrtmck+EAw3x20e5SC1GQW199KlQboqDvOR
	FihpIrFx1iFfDz2tf2IMQvJ8uKglrnkth9eZMZuEZTWxDnESIvQHwQwWG/ymumCqHZb5kQ
	5vkqyfbRFyjU+XMxSFPYyUlBG7oOKcQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796291899;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=zkn+wYAEMKdTnYYgnB2HokbSvKM6dX+34y+0ojjJ4KTJEkh3Twf4HGgsicoHtgAkvs76dt
	O4FevU0yQcGQ0hBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A0F311348F;
	Thu,  3 Dec 2026 09:58:19 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZNkBHzs9EWtFfwAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 03 Dec 2026 09:58:19 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 337178D7DE; Thu, 03 Dec 2026 10:58:15 +0100 (CET)
Date: Thu, 3 Dec 2026 10:58:15 +0100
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
	shakeel.butt@linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
Message-ID: <whn4cxqhnpqrmctzikfqjmjckt4elijgma3ulj7smxyd6ta5u6@pws3o7sb3bey>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-5-usama.arif@linux.dev>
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
In-Reply-To: <20261202142513.2951661-5-usama.arif@linux.dev>
X-Rspamd-Queue-Id: CCC7F5CA05
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	RCPT_COUNT_TWELVE(0.00)[34];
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[linux.dev:email,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.51

On Wed 02-12-26 06:24:39, Usama Arif wrote:
> POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
> under writeback when invalidating. With large folios one writeback bio
> can hold hundreds of megabytes, none of which leaves writeback until all
> of it completes, so on XFS DONTNEED right after writing a new 256 MiB
> file left all of it cached. Syncing first avoids this but blocks the
> caller, and RWF_DONTCACHE does not help writers using a shared mapping.
> 
> Mark the unmapped dirty folios in the range dropbehind before starting
> writeback, and the unmapped writeback folios after it, so that writeback
> completion drops them as it does for RWF_DONTCACHE writes. Marking the
> dirty ones before submission lets their writeback complete in task
> context, where they can be dropped. Folios that were already under
> writeback and complete in interrupt context stay cached.
> 
> Skip the folio extending past EOF, which an appender calling DONTNEED
> after each write would otherwise have to read back. Only do this for
> regular files on filesystems that support RWF_DONTCACHE: those are
> prepared to drop folios at writeback completion, and unlike block
> devices, regular files rarely dirty an unmapped folio without its lock,
			^^^^^^^^
This doesn't put peace into my mind. So we "sometimes" corrupt the
WB_DONTCACHE_DIRTY counter. Not good and I'm not sure why you thought this
is good enough. See below for more details.

> which would race with the WB_DONTCACHE_DIRTY accounting.
> 
> On XFS and ext4, new files and overwrites, written with write() or
> through a shared mapping, were then dropped within a second, apart from
> the EOF folio; before, most stayed cached.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

...

> +/*
> + * Folios under writeback cannot be invalidated. Mark the unmapped dirty and
> + * writeback ones dropbehind so that writeback completion drops them, as for
> + * RWF_DONTCACHE writes. Only filesystems that support those can do that.
> + */
> +static void fadvise_mark_dropbehind(struct address_space *mapping,
> +		pgoff_t start, pgoff_t end, xa_mark_t tag)
> +{
> +	loff_t isize = i_size_read(mapping->host);
> +	struct folio_batch fbatch;
> +	pgoff_t index = start;
> +	unsigned int i;
> +
> +	folio_batch_init(&fbatch);
> +	while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
> +		for (i = 0; i < folio_batch_count(&fbatch); i++) {
> +			struct folio *folio = fbatch.folios[i];
> +
> +			/* Don't mark the EOF folio, appenders write it again */
> +			if (folio->index < start ||
> +			    folio_next_index(folio) - 1 > end ||
> +			    folio_next_pos(folio) > isize)
> +				continue;
> +			if (folio_test_dropbehind(folio) ||
> +			    !folio_trylock(folio))
> +				continue;
> +			if (folio->mapping == mapping && !folio_mapped(folio) &&
> +			    (folio_test_dirty(folio) ||
> +			     folio_test_writeback(folio)))
> +				folio_mark_dropbehind(folio);
> +			folio_unlock(folio);
> +		}
> +		folio_batch_release(&fbatch);
> +		cond_resched();
> +	}
> +}
> +
>  int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
>  {
>  	struct inode *inode;
> @@ -37,6 +75,7 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
>  	pgoff_t start_index;
>  	pgoff_t end_index;
>  	unsigned long nrpages;
> +	bool dropbehind;
>  
>  	inode = file_inode(file);
>  	if (S_ISFIFO(inode->i_mode))
> @@ -111,8 +150,6 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
>  		spin_unlock(&file->f_lock);
>  		break;
>  	case POSIX_FADV_DONTNEED:
> -		filemap_flush_range(mapping, offset, endbyte);
> -
>  		/*
>  		 * First and last FULL page! Partial pages are deliberately
>  		 * preserved on the expectation that it is better to preserve
> @@ -135,14 +172,27 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
>  			 * file cache which is not what was asked.
>  			 */
>  			if (end_index == 0)
> -				break;
> -
> -			end_index--;
> +				start_index = 1;
> +			else
> +				end_index--;
>  		}
>  
> +		dropbehind = end_index >= start_index &&
> +			     S_ISREG(inode->i_mode) &&
> +			     (file->f_op->fop_flags & FOP_DONTCACHE);
> +		if (dropbehind)
> +			fadvise_mark_dropbehind(mapping, start_index, end_index,
> +						PAGECACHE_TAG_DIRTY);

Why do you mark dirty folios as dropbehind here? Isn't that unnecessarily
expensive? We could just filemap_flush_range(), then mark dropbehind folios
under writeback and then invalidate whatever is already clean and that
should be good enough, shouldn't it?

> +
> +		filemap_flush_range(mapping, offset, endbyte);
> +
>  		if (end_index >= start_index) {
>  			unsigned long nr_failed = 0;
>  
> +			if (dropbehind)
> +				fadvise_mark_dropbehind(mapping, start_index,
> +						end_index, PAGECACHE_TAG_WRITEBACK);
> +

...

> +/*
> + * Mark a locked page cache folio dropbehind, and account it in
> + * WB_DONTCACHE_DIRTY if it is dirty.
> + */
> +void folio_mark_dropbehind(struct folio *folio)
> +{
> +	struct address_space *mapping = folio->mapping;
> +	struct inode *inode = mapping->host;
> +	struct wb_lock_cookie cookie = {};
> +	struct bdi_writeback *wb;
> +
> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> +
> +	if (folio_test_dropbehind(folio))
> +		return;
> +
> +	wb = unlocked_inode_to_wb_begin(inode, &cookie);
> +	folio_set_dropbehind(folio);
> +	if (folio_test_dirty(folio) && mapping_can_writeback(mapping))
> +		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, folio_nr_pages(folio));
> +	unlocked_inode_to_wb_end(inode, &cookie);
> +}

So as you glossed over in the changelog, this can race with
folio_account_dirtied() which isn't necessarily called under the folio
lock. Both places will see dirty & dropbehind set and increase
WB_DONTCACHE_DIRTY. You need to hold xa_lock for &mapping->i_pages to make
this safe, which luckily shouldn't be that hard to do...

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
