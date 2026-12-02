Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213351;
	b=WcrGiqjhSN1/ifBvcM/TjEqm4oYcXQyipC7AdYeNuJ3Y6RSYmZZTB+wnOiick4Cpz8gd
	 719C8Ss3M+cQDp5JlpMd+C4LPo6fnVeTMGpYJlz/PI3FAo1Rn29UzL6NfZRl6WmRVt/95
	 ML6iCcgkkmFHA8Dk3dC0ySX50tgACNBeZk34Fz7s1CE2l4BfUet77G1NpavDxBaHRGQNk
	 NdZpw47lEJHqVy09wBaeDdIR36JtDhtrBGWRm+0xkZ/bUfPNXPttjq1owk6qJxc04LENX
	 xvJEU5DDtzw21loGRSC2GB+zPradYWmXHNSbOtiG7U3YnH3LzpUEmbN8+7K6uosvbHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213351;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=1fsB9qF+vdoGwBFQVemGNzHvq1D9pWogq2kOh2Hx5jiMi6ju0YxBIweleRwdyIqMcLS1
	 P+vFYVmmkR9y1YnmRGPzVTzxkL6YVNCsoyRZcI/KVoTPN17gZY+AuR3BFu91EzomFmUx0
	 fR44V0wGIFhW6UYO+6KmeJKwIegvNNd71llDlCe6wwE9AtPR5wFkCd7yNJWDJ3PaIMYfp
	 5y0K+oUAOTsWl9HQNwZnUd7KIXKFgCjuZfkpqosG1BYUOwcQh+j1D/5KLB1/1SCSzREbX
	 3ngQweoz8Pn76gHpTD1pxs5cFeksCd9sa/SgNGEM6NQ7asxWEnQAqO7r7hB7JeG/pOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5Xs0Cvu+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5Xs0Cvu+;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BB7606A334;
	Wed,  2 Dec 2026 12:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42BB7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5Xs0Cvu+;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5Xs0Cvu+
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 34128222DC;
	Wed,  2 Dec 2026 12:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796213348; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=IwX7tCrKZ6tuYDWsgKuls1eVKZhUNcGqML1sWAhKdJgmiglMQW+G9pIwJeyhOiGM/ZqSTX
	VPB4aw+xKJjtnbltavjY7jKCjKfuSNlBvRRuhhaCCwppumLWH+AcP1jMmtj3qjT+cGWfyt
	Ywsqv+4kTzoV7IFWCdYXUlUqD92hjD0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796213348;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=5Xs0Cvu+yr0DFJqTN7Vmsim04tju42T0NGZTZ8QiwOBTIi4lKV5+8QX7tbG+c30Jwz+Et6
	wp5htUuwxUhCZoBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=5Xs0Cvu+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796213348; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=IwX7tCrKZ6tuYDWsgKuls1eVKZhUNcGqML1sWAhKdJgmiglMQW+G9pIwJeyhOiGM/ZqSTX
	VPB4aw+xKJjtnbltavjY7jKCjKfuSNlBvRRuhhaCCwppumLWH+AcP1jMmtj3qjT+cGWfyt
	Ywsqv+4kTzoV7IFWCdYXUlUqD92hjD0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796213348;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=5Xs0Cvu+yr0DFJqTN7Vmsim04tju42T0NGZTZ8QiwOBTIi4lKV5+8QX7tbG+c30Jwz+Et6
	wp5htUuwxUhCZoBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0F0A01348F;
	Wed,  2 Dec 2026 12:09:08 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 9IhBOWMKEGt/UQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 12:09:08 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 98BE18D374; Wed, 02 Dec 2026 13:09:07 +0100 (CET)
Date: Wed, 2 Dec 2026 13:09:07 +0100
From: Jan Kara <jack@suse.cz>
To: Carol L Soto <csoto@nvidia.com>
Cc: willy@infradead.org, jack@suse.cz, akpm@linux-foundation.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	John Hubbard <jhubbard@nvidia.com>
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks
 below EOF are uptodate
Message-ID: <mw5nwobi2nqdpmescw4tt77pysmiypbsefft2uxzorqgm7kaqz@lr4spdzfpu2h>
References: <20261201212140.1168851-1-csoto@nvidia.com>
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
In-Reply-To: <20261201212140.1168851-1-csoto@nvidia.com>
X-Rspamd-Queue-Id: 34128222DC
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[nvidia.com:email,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Score: -13.01

On Tue 01-12-26 13:21:40, Carol L Soto wrote:
> When a filesystem block is smaller than a folio, a write that ends
> before the last block of a new folio leaves the folio partially
> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
> file is such a write.
> 
> A read of that folio takes the folio lock and checks the blocks in the
> range that the caller asked for. If one of those blocks is not uptodate,
> the read calls ->read_folio(), which brings the whole folio uptodate.
> If, on the other hand, all of those blocks are uptodate, then the read
> copies its data and leaves PG_uptodate clear. For the 1280-byte file, an
> 8 KiB request is the first case and a 1280-byte request is the second.
> 
> A reader whose requests are all in the second case never brings the
> folio uptodate, so every one of its reads takes the folio lock.
> Concurrent readers of a small, newly written file therefore end up being
> serialized on the folio lock.
> 
> Fix this by making a blocking read bring the folio uptodate in the
> second case as well. If every block of the folio below EOF is uptodate,
> the read calls ->read_folio(), as in the first case. The call does not
> issue any I/O for the blocks below EOF, because they are already
> uptodate. The filesystem zeroes each block beyond EOF, or reads a block
> that holds fsverity metadata, and sets PG_uptodate. Every later read
> then finds PG_uptodate set, so it does not take the folio lock.
> 
> The read path calls ->read_folio() and does not zero the folio itself,
> because only the filesystem knows whether a block beyond EOF is zero.
> The filesystem also keeps an uptodate state for each block, and iomap
> requires that state to agree with PG_uptodate.
> 
> A read with IOCB_NOWAIT, IOCB_NOIO or IOCB_WAITQ set is not allowed to
> start I/O and wait for it to complete. A ->read_folio() call may do
> both, so the read path never makes that call for such a read. The fix
> keeps that rule, so such a read still takes the folio lock, as before.
> 
> The fix provides a 4.32x speed-up for the test case, which runs 48 nginx
> workers on one 1280-byte file. The test ran on v7.4-rc1, on arm64 with
> 64 KiB pages and ext4 with 4 KiB blocks: three nginx instances of 16
> workers each served the file over HTTPS to 16 wrk threads per instance.
> Each figure is the median of three 90-second runs, in million requests
> per second:
> 
>     How the file was created                Before    After
>     1280-byte write                          1.255    5.417
>     1280-byte write, fsync, FADV_DONTNEED    5.041    5.169
>     64 KiB write, truncate to 1280 bytes     5.369    4.949
> 
> In the last two rows, the reads never find a partially uptodate folio,
> so the fix does not apply.
> 
> Co-developed-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Carol L Soto <csoto@nvidia.com>
> ---
> Changes since v1:
> - Simplify the EOF-folio completion comment as suggested in review.
> - Separate the can_read declaration and assignment as suggested in review.
> - No functional changes; retain the v7.4-rc1 measurements.
> 
> v1: https://lore.kernel.org/all/20261130181703.836051-1-csoto@nvidia.com/
> 
>  mm/filemap.c | 22 +++++++++++++++++++---
>  1 file changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/filemap.c b/mm/filemap.c
> index b74bc1e..b0d93a6 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -2553,8 +2553,10 @@ static int filemap_read_folio(struct file *file, filler_t filler,
>  
>  static bool filemap_range_uptodate(struct address_space *mapping,
>  		loff_t pos, size_t count, struct folio *folio,
> -		bool need_uptodate)
> +		bool need_uptodate, bool can_read)
>  {
> +	loff_t isize;
> +
>  	if (folio_test_uptodate(folio))
>  		return true;
>  	/* pipes can't handle partially uptodate pages */
> @@ -2575,6 +2577,17 @@ static bool filemap_range_uptodate(struct address_space *mapping,
>  	if (pos == 0 && count >= folio_size(folio))
>  		return false;
>  
> +	/*
> +	 * If all blocks below i_size are uptodate, complete the folio now
> +	 * so later reads need not take the folio lock.
> +	 */
> +	isize = i_size_read(mapping->host);
> +	if (can_read && isize > folio_pos(folio) &&
> +	    isize < folio_next_pos(folio) &&
> +	    mapping->a_ops->is_partially_uptodate(folio, 0,
> +						  isize - folio_pos(folio)))
> +		return false;

Hrm, this is the classical dilema. Do we pay higher cost upfront to reduce
future costs (folio locking) or do we go as fast as we can for this request
(current behavior). So I can forsee some heuristics back-and-forth here :)

I can imagine that with e.g. 2M folios there is non-negligible chance some
of the blocks actually is not uptodate and then this would just add
pointless scanning of bitmaps / buffer heads on each read.

A more conservative way to fix your particular case would be to just do:

	uptodate = mapping->a_ops->is_partially_uptodate(folio, pos, count);
	if (can_read && uptodate && pos == 0 && isize <= pos + count)
		return false;
	return uptodate;

This way we don't introduce extra uptodate state scanning but OTOH you
won't make the folio uptodate unless you read the whole tail part of it in
one go (which again is less probable with larger folios, but your
particular benchmark would benefit the same way).

So overall I'm not strongly against this but I'm kind of reluctant with
this change without a practical case we are optimizing the heuristics for.
Because it isn't an obvious win in all the cases...

								Honza

> @@ -2582,8 +2595,11 @@ static int filemap_update_page(struct kiocb *iocb,
>  		struct address_space *mapping, size_t count,
>  		struct folio *folio, bool need_uptodate)
>  {
> +	bool can_read;
>  	int error;
>  
> +	can_read = !(iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
> +
>  	if (iocb->ki_flags & IOCB_NOWAIT) {
>  		if (!filemap_invalidate_trylock_shared(mapping))
>  			return -EAGAIN;
> @@ -2615,11 +2631,11 @@ static int filemap_update_page(struct kiocb *iocb,
>  
>  	error = 0;
>  	if (filemap_range_uptodate(mapping, iocb->ki_pos, count, folio,
> -				   need_uptodate))
> +				   need_uptodate, can_read))
>  		goto unlock;
>  
>  	error = -EAGAIN;
> -	if (iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ))
> +	if (!can_read)
>  		goto unlock;
>  
>  	error = filemap_read_folio(iocb->ki_filp, mapping->a_ops->read_folio,
> -- 
> 2.25.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
