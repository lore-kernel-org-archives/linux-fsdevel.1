Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029476;
	b=BBqx9Nwbc68TLxbKNOTVRKchHbv1CPXDHhPTERGmcp1lwCGrlCzJ9l3hOCHjTc2b/JpM
	 rVDK42nr1X0Tt2FS3oBMCqNR3559Eu5yxM7Fd5ICZDtB3nPVoz0WccaVS94nQZc7DSOZ7
	 RweFnZ1qXnRz1Gcqe9Tv6u0OB2X8La3V/CnwvR3QhK7J+Z2vfOYun5XV3YKmKpaKXvuoE
	 NG08Dw0e7DKRI2Pm3c5hQbZFxSXAYT45cP8Ge1fYNYWsX96dRScKQnOgAH5REhj2vHDyO
	 Q8AwiuEHbmE6/ZvEmS3P/u2vT1KrSKzIjzcfI9WBm1lpoD9CjOOYK28psG9QM2rDUyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029476;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=S36mPgPtC1DP4bx8uhsYY3r28myO5PmYBhckKZGbY+Y=;
	b=VKLYmEUENa5PDt+x48lDAmJI1zA0yuogWk03l3huh/pAPAnpuv73r1q6Tx8wgwRzw8gA
	 sgextFAEwANDtqtN7WtBlGbFE+iLOrJMakk9Ta+MnuFyLC74CipxuVt9DArG2KRw00YVV
	 L32MD1zHQ6P6DGQwb0GfPiomWx4mi/yXwnH2YioywLAQvnPdipXEZEDV65GkFq2YDlJBg
	 LYhAilZmO0AJ8UyJxnNsKGLyjuqrelguOKtb6aMjLA7ENSAPxa14Uusy1kDcWoUJ2Dyx7
	 23+5jqWq+InKCvaS/tkJa9DiU0FGu6k3dsmcLr2Ef65pdgWxhgiU0K6KvTtAgyoGsvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0v7y7bqD;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=USPuwJUm;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0v7y7bqD;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=USPuwJUm;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237E3606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 22:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0v7y7bqD;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=USPuwJUm;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0v7y7bqD;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=USPuwJUm
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3381E1FB3B;
	Fri, 11 Dec 2026 22:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797029474; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S36mPgPtC1DP4bx8uhsYY3r28myO5PmYBhckKZGbY+Y=;
	b=0v7y7bqDExC4yNfxHJml1CusVR7u1DTeBt6VeQcoZpBUQrYUaO3HSuU4LL6hYUIvGZm9F4
	7zJxW2+J5Zq6p/9QQZCwPW9bI00WS+mHs2DJLsE5F4nqZ9djcfRFxgvYga6ELP6G3PEYmU
	FN0cEYGeR+4IhQj2fZMhBYYWSmsKe54=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797029474;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S36mPgPtC1DP4bx8uhsYY3r28myO5PmYBhckKZGbY+Y=;
	b=USPuwJUmhmH2voRo35MSF67rJFw2o8+M3Jak2g7Naw1NWgJEiE5uaHQGKbQFy8S5Z1HMmE
	2MgwmGZ2ZBQNdsCA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797029474; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S36mPgPtC1DP4bx8uhsYY3r28myO5PmYBhckKZGbY+Y=;
	b=0v7y7bqDExC4yNfxHJml1CusVR7u1DTeBt6VeQcoZpBUQrYUaO3HSuU4LL6hYUIvGZm9F4
	7zJxW2+J5Zq6p/9QQZCwPW9bI00WS+mHs2DJLsE5F4nqZ9djcfRFxgvYga6ELP6G3PEYmU
	FN0cEYGeR+4IhQj2fZMhBYYWSmsKe54=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797029474;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S36mPgPtC1DP4bx8uhsYY3r28myO5PmYBhckKZGbY+Y=;
	b=USPuwJUmhmH2voRo35MSF67rJFw2o8+M3Jak2g7Naw1NWgJEiE5uaHQGKbQFy8S5Z1HMmE
	2MgwmGZ2ZBQNdsCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0B0F413316;
	Fri, 11 Dec 2026 22:51:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id JozfNWF+HGsDRwAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 11 Dec 2026 22:51:14 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id A2FC9CA45B; Fri, 11 Dec 2026 23:51:13 +0100 (CET)
Date: Fri, 11 Dec 2026 23:51:13 +0100
From: Jan Kara <jack@suse.cz>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] fs: change wakeup_flusher_threads_bdi() to a static
 function
Message-ID: <o5uc7bzc6qlbjzmexv3tqxlqls3mp2d4sonkugisnpmu3xhxn6@rqpyi27oefsx>
References: <20261208072212.370891-1-dlemoal@kernel.org>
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
In-Reply-To: <20261208072212.370891-1-dlemoal@kernel.org>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Flag: NO
X-Spam-Level: 

On Tue 08-12-26 16:22:12, Damien Le Moal wrote:
> wakeup_flusher_threads_bdi() is called only from fs/fs-writeback.c where
> this function is defined. So there is no need to declare it in
> include/linux/writeback.h. Change this function to be static.
> No functional changes.
> 
> Signed-off-by: Damien Le Moal <dlemoal@kernel.org>

Sure. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/fs-writeback.c         | 4 ++--
>  include/linux/writeback.h | 2 --
>  2 files changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index c96b1da40679..b5898958fe38 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -2629,8 +2629,8 @@ static void __wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
>  		wb_start_writeback(wb, reason);
>  }
>  
> -void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
> -				enum wb_reason reason)
> +static void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
> +				       enum wb_reason reason)
>  {
>  	rcu_read_lock();
>  	__wakeup_flusher_threads_bdi(bdi, reason);
> diff --git a/include/linux/writeback.h b/include/linux/writeback.h
> index b749a9a5a5ee..da10554708bd 100644
> --- a/include/linux/writeback.h
> +++ b/include/linux/writeback.h
> @@ -184,8 +184,6 @@ void writeback_inodes_sb_nr(struct super_block *, unsigned long nr,
>  void try_to_writeback_inodes_sb(struct super_block *sb, enum wb_reason reason);
>  void sync_inodes_sb(struct super_block *);
>  void wakeup_flusher_threads(enum wb_reason reason);
> -void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
> -				enum wb_reason reason);
>  void inode_wait_for_writeback(struct inode *inode);
>  void inode_io_list_del(struct inode *inode);
>  
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
