Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262581;
	b=rXz5WmGWtLy9lpUOF+/po2CP1t2QPedOp6KdEJySd7QCrHtiJTbEDJduHLYm+YDDEIFI
	 g4IQ28cKT03Ql8QeaTZOrBmyelgBszdUIc/kqGLQdG/GIiAIlZ+vdlFO/Whe/0vZdZ7Ph
	 0HcA/rO29qa8UBg1wi5Edl0b0RgQ8tn1Pg2OAAOD0VMnyxV9dKDGu+bXmH1UxFinHi4Ch
	 LxWmq72gHGSfpI1YArszdzlUO5Nrls+t7CNaM+m12bRJDZPbPKKyNsUOp5jFjppnOVdbd
	 bRs9xx+NuW5ehzh/mWayVQ6HSVii6jLpI+1J+9mWQQx5E9594AqiMXYTnHJAbTAD9Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262581;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=8cbrivEJfb59sEYkKoUlpu+pLpll3rr829v5tesHTP8=;
	b=lfv79cnigg16VWEAJ9KO568OhYy7e5/hFu37IGgdQ1HrhjmM7N6x++8oVdPyLB9yVRJt
	 uCxqXYsTwQbVyJul+GklcVuw3ZnuDCimPapSrM2xjEaho9BIjhLbtL40vT0NydIiRufoY
	 8/fda4iNP04kJmJJMcu74JajBevrDyqTrkvkR/j8IDEow1wLUALzexe+wKKFlp1iYJhQQ
	 odeHgqlpJit2JtDZQgTRPMbbfiAwOJLHZsoifTdL+lOMuzizWyg4mMh3hOFVwqgMRSYA4
	 5Iy0ZFHiKYmZztinkftQu2vaMT8MdjPuFTj73AFyGkpspEJ3hjMD7uHHVcUPYX2jPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Zy0cHZbl;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gDiGzBY2;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Zy0cHZbl;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gDiGzBY2;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D8D606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 15:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Zy0cHZbl;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gDiGzBY2;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Zy0cHZbl;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gDiGzBY2
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A114322755;
	Mon, 14 Dec 2026 15:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797262578; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8cbrivEJfb59sEYkKoUlpu+pLpll3rr829v5tesHTP8=;
	b=Zy0cHZblXSGhKTNQocq8UWdxFgLNreUs7vJVatE2ftNpNjYmaUBMeG/w1mOweCV8eG1nYs
	3HEB+ekYrHU7NR10x3br5A7MBv5kQDfF92wUeBzmkUHUL0ax1+GhgO+HM1Rv3SMFW8zLyh
	TrCxAtW8LBFWxrNSugyoe6dzu4NywrA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797262578;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8cbrivEJfb59sEYkKoUlpu+pLpll3rr829v5tesHTP8=;
	b=gDiGzBY2c8a5rGhCfV9miSF58PnHuckGDJorLxxshkRAESu2fo/8tkoY8okT51W8xQxXpT
	ftnKFCzhDZJsIgBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797262578; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8cbrivEJfb59sEYkKoUlpu+pLpll3rr829v5tesHTP8=;
	b=Zy0cHZblXSGhKTNQocq8UWdxFgLNreUs7vJVatE2ftNpNjYmaUBMeG/w1mOweCV8eG1nYs
	3HEB+ekYrHU7NR10x3br5A7MBv5kQDfF92wUeBzmkUHUL0ax1+GhgO+HM1Rv3SMFW8zLyh
	TrCxAtW8LBFWxrNSugyoe6dzu4NywrA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797262578;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8cbrivEJfb59sEYkKoUlpu+pLpll3rr829v5tesHTP8=;
	b=gDiGzBY2c8a5rGhCfV9miSF58PnHuckGDJorLxxshkRAESu2fo/8tkoY8okT51W8xQxXpT
	ftnKFCzhDZJsIgBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6D44313353;
	Mon, 14 Dec 2026 15:36:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fd1dEvIMIGtQfwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 15:36:18 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id F213711E736; Mon, 14 Dec 2026 16:36:13 +0100 (CET)
Date: Mon, 14 Dec 2026 16:36:13 +0100
From: Jan Kara <jack@suse.cz>
To: Jens Axboe <axboe@kernel.dk>
Cc: Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>, 
	Matt Bobrowski <matt@bobrowski.net>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 1/2] inotify: convert read to read_iter
Message-ID: <phta5npniz6ti6bdys6cimq4vmwr2iaog5j2n6h46e7wj2vjpc@i5yw5dva2tc2>
References: <20261207-nowait-fsnotify-v1-0-9dfc0957f143@kernel.dk>
 <20261207-nowait-fsnotify-v1-1-9dfc0957f143@kernel.dk>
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
In-Reply-To: <20261207-nowait-fsnotify-v1-1-9dfc0957f143@kernel.dk>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,bobrowski.net,kernel.org,vger.kernel.org];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Flag: NO
X-Spam-Level: 

On Mon 07-12-26 14:33:54, Jens Axboe wrote:
> inotify reads go through ->read, which can't be told about IOCB_NOWAIT,
> so io_uring has to hand every read of a blocking inotify fd to io-wq.
> Convert it to read_iter, treat IOCB_NOWAIT like O_NONBLOCK, and create
> the file with FMODE_NOWAIT.
> 
> Cc: Jan Kara <jack@suse.cz>
> Cc: Amir Goldstein <amir73il@gmail.com>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Jens Axboe <axboe@kernel.dk>

Looks ok, just one question:

> @@ -696,12 +692,15 @@ static int do_inotify_init(int flags)
>  	if (IS_ERR(group))
>  		return PTR_ERR(group);
>  
> -	ret = anon_inode_getfd("inotify", &inotify_fops, group,
> -				  O_RDONLY | flags);
> -	if (ret < 0)
> +	FD_PREPARE(fdf, O_RDONLY | flags,
> +		   anon_inode_getfile_fmode("inotify", &inotify_fops, group,
> +					    O_RDONLY | flags, FMODE_NOWAIT));
> +	if (fdf->fd < 0) {
>  		fsnotify_destroy_group(group);
> +		return fdf->fd;
> +	}
>  
> -	return ret;
> +	return fd_publish(fdf);

Why do you use FD_PREPARE / fd_publish() scheme instead of simple FD_ADD()?

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
