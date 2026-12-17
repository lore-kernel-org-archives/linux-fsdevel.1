Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523585;
	b=FfSXGYs4dcMayWNcC6N2kVzk10X/c6pm4kk/C0moq/wfBzgZAIMZGn1W1IBbI4CuSoWh
	 SqIWCL5akRkTUIxBpWpXCw9rBvZYGrrBxWnkb5FMATFhR5UrYfCdhI7kwH3Ml7CQq8bNx
	 8o0VVgYlyu3j2e9+GtNPhPqTj3HXZ0Pyhn0PxzTfITo3l7xIJwYq7TD1xMHFuw6OfiEzL
	 aizbAxNQFH5OtfZmi0JkLDUw6n0uoSWeioto4iEY4xYUgs/90mxl9lXnJi9LLpN9qaP+k
	 jUSXMcFE3zQWzesYPVZfcwEDgdiDBFKwm7gmJFBRDaZ5ao9vTGgGhYisXR/3ityxVgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523585;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=1QbJMcihOwbI8EMOQhVemT5OvPvzD8VNDBEU9SUe8NA=;
	b=Rl6O/FYd2GUJEj6bitdTt252ly6qPxy8sZSHqgzetnTqN0OC8gku7WwDqJqqKdHV5H3x
	 I6MB8HB2yNLhKGFgOwLUFd/WhxPmGxSY4GFhodPYN1QWnkeM1Hvw+imCUds64LDUFKAjF
	 xHYVVM/taoHqk5VuDpgS7y+KpmsSW9f2h/OK7yVBMadKv7rHUfFORa2XLeOwdm4hlj+BQ
	 85tJB0xEXbW5wsDan58ro0m8zJzSJ2GaYjtzT6T2vtE8ieEYGwwhBDkFjdUBfzIAtFk3B
	 5feM5vXEyFzNTMgj8K9saTorElJYdcQEBtX/aD1ID90wStSV1VFFQmewLDbFDK1WLwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vThlHOh1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=23JvPxnm;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=EKh2JSb3;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HCoIZB9C;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E986B606C246;
	Thu, 17 Dec 2026 16:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E986B606C246
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vThlHOh1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=23JvPxnm;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=EKh2JSb3;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HCoIZB9C
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1E18A22336;
	Thu, 17 Dec 2026 16:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797523582; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1QbJMcihOwbI8EMOQhVemT5OvPvzD8VNDBEU9SUe8NA=;
	b=vThlHOh1MC4bB3H9Ve/1X33hJuOfHvLivv9FarAS1QUTQJJkrsjCdva6MYJ6/5+AzJO57G
	DOhxsUXDevNj9kd2HYF0gnaHyNUrMxTFmFQSJJqwXGHV/G5+jaVVOtEeFAHUcFu8LgH5nH
	d7FaMqNObXKxKo7VMI0BfMC9GVbG7pQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797523582;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1QbJMcihOwbI8EMOQhVemT5OvPvzD8VNDBEU9SUe8NA=;
	b=23JvPxnmI1cccO4vdJDyHO7qX3bhkcENKrUEn0IXeXjzSGuA/r0ZVu5uB3BUDQemqrHo3W
	EAHVVzT4M2vwYaCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797523581; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1QbJMcihOwbI8EMOQhVemT5OvPvzD8VNDBEU9SUe8NA=;
	b=EKh2JSb3Vep173+z2Ma6qQ8HJeEN6TEOpa4OTHMGPKj+fm9bwegW8neVGt6vueT2ouG+fm
	Ull8d0D3frgqgxClXS5Qtsuf8fb4QHw683/0MpKAobp37des0BU1FTS1bQz4GYwytPgoiH
	DH1dIVnH7guPb/K6a0LvDZhCCCP1AXs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797523581;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1QbJMcihOwbI8EMOQhVemT5OvPvzD8VNDBEU9SUe8NA=;
	b=HCoIZB9CEif90aOxj/94M2SNiH0P+svFCCHttmpzXmMXKfQi69BzSlzIS+929Kz+cYON2/
	8HDHCLRysIJKJXAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E0B6A13408;
	Thu, 17 Dec 2026 16:06:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id dVYrNHwIJGuffgAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 16:06:20 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7DD84190998; Thu, 17 Dec 2026 17:06:20 +0100 (CET)
Date: Thu, 17 Dec 2026 17:06:20 +0100
From: Jan Kara <jack@suse.cz>
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] buffer: annotate concurrent bh->b_mmb accesses for
 KCSAN
Message-ID: <nvrn7h474dxfubpapw2ukvyybb7tyr3loevsfiehwerraxbyyl@lez6aypiulu5>
References: <20261217085119.317654-1-kerem300yt@gmail.com>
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
In-Reply-To: <20261217085119.317654-1-kerem300yt@gmail.com>
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[fcf9c67a6e09a80570cc];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[appspotmail.com:email,suse.cz:email,syzkaller.appspot.com:url,suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30
X-Spam-Flag: NO
X-Spam-Level: 

On Thu 17-12-26 11:51:19, Kerem KIRMACI wrote:
> Syzbot reported a KCSAN data race on bh->b_mmb between mmb_sync()
> (calling __remove_assoc_queue()) and mmb_mark_buffer_dirty():
> 
>   BUG: KCSAN: data-race in mmb_mark_buffer_dirty / mmb_sync
> 
>   write to 0xffff888105e1c350 of 8 bytes by task 3644 on cpu 0:
>    __remove_assoc_queue fs/buffer.c:473 [inline]
>    mmb_sync+0x14d/0x5f0 fs/buffer.c:544
>    fat_file_fsync+0xa0/0x100 fs/fat/file.c:197
> 
>   read to 0xffff888105e1c350 of 8 bytes by task 3643 on cpu 1:
>    mmb_mark_buffer_dirty+0x2d/0x140 fs/buffer.c:625
>    fat12_ent_put+0x118/0x180 fs/fat/fatent.c:173
> 
>   value changed: 0xffff8881181c8f18 -> 0x0000000000000000
> 
> A similar race also occurs between mmb_mark_buffer_dirty()'s lockless
> check of bh->b_mmb and a concurrent cmpxchg(&bh->b_mmb, NULL, mmb) from
> another task calling mmb_mark_buffer_dirty().
> 
> While remove_assoc_queue() and mark_buffer_write_io_error() already use
> READ_ONCE(bh->b_mmb) when reading bh->b_mmb locklessly, plain reads
> remain in mmb_mark_buffer_dirty() and remove_assoc_queue(), and plain
> writes remain in __remove_assoc_queue() and mmb_sync().
> 
> Use WRITE_ONCE() when updating bh->b_mmb in __remove_assoc_queue() and
> mmb_sync(), READ_ONCE() for the recheck in remove_assoc_queue(), and
> data_race() for the lockless boolean checks in remove_assoc_queue() and
> mmb_mark_buffer_dirty() whose values are not used again.
> 
> Reported-by: syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=fcf9c67a6e09a80570cc
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Changes in v2:
> - Use data_race() instead of READ_ONCE() for the lockless boolean checks
>   in remove_assoc_queue() and mmb_mark_buffer_dirty(), as suggested by
>   Jan Kara.
> - Add a brief comment explaining the data_race() check in
>   mmb_mark_buffer_dirty().
> v1: https://lore.kernel.org/all/20261214183131.1314-1-kerem300yt@gmail.com/
> 
> Reproduced locally on linux-next (b9e6e5246) in QEMU/KVM (-smp 4) with
> CONFIG_KCSAN=y using the syzbot C reproducer (3 rounds x 5s):
> - Before fix: 24x KCSAN data-race in mmb_mark_buffer_dirty / mmb_sync
>   and 1x in mmb_mark_buffer_dirty / mmb_mark_buffer_dirty.
> - After v2:   0 mmb_* / remove_assoc_queue KCSAN data-race reports across
>   all 3 rounds.
> 
>  fs/buffer.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/buffer.c b/fs/buffer.c
> index 5b8d488a2..d5555e6cc 100644
> --- a/fs/buffer.c
> +++ b/fs/buffer.c
> @@ -469,7 +469,7 @@ static void __remove_assoc_queue(struct mapping_metadata_bhs *mmb,
>  	lockdep_assert_held(&mmb->lock);
>  	list_del_init(&bh->b_assoc_buffers);
>  	WARN_ON(!bh->b_mmb);
> -	bh->b_mmb = NULL;
> +	WRITE_ONCE(bh->b_mmb, NULL);
>  }
>  
>  static void remove_assoc_queue(struct buffer_head *bh)
> @@ -484,12 +484,12 @@ static void remove_assoc_queue(struct buffer_head *bh)
>  	 * opportunistically acquire the lock and then recheck the bh
>  	 * didn't move under us.
>  	 */
> -	while (bh->b_mmb) {
> +	while (data_race(bh->b_mmb)) {
>  		rcu_read_lock();
>  		mmb = READ_ONCE(bh->b_mmb);
>  		if (mmb) {
>  			spin_lock(&mmb->lock);
> -			if (bh->b_mmb == mmb)
> +			if (READ_ONCE(bh->b_mmb) == mmb)
>  				__remove_assoc_queue(mmb, bh);
>  			spin_unlock(&mmb->lock);
>  		}
> @@ -546,7 +546,7 @@ int mmb_sync(struct mapping_metadata_bhs *mmb)
>  		smp_mb();
>  		if (buffer_dirty(bh) || buffer_locked(bh)) {
>  			list_add(&bh->b_assoc_buffers, &tmp);
> -			bh->b_mmb = mmb;
> +			WRITE_ONCE(bh->b_mmb, mmb);
>  			if (buffer_dirty(bh)) {
>  				get_bh(bh);
>  				spin_unlock(&mmb->lock);
> @@ -584,7 +584,7 @@ int mmb_sync(struct mapping_metadata_bhs *mmb)
>  		smp_mb();
>  		if (buffer_dirty(bh)) {
>  			list_add(&bh->b_assoc_buffers, &mmb->list);
> -			bh->b_mmb = mmb;
> +			WRITE_ONCE(bh->b_mmb, mmb);
>  		}
>  		spin_unlock(&mmb->lock);
>  		wait_on_buffer(bh);
> @@ -632,7 +632,8 @@ void mmb_mark_buffer_dirty(struct buffer_head *bh,
>  	struct inode *inode = mmb->mapping->host;
>  
>  	mark_buffer_dirty(bh);
> -	if (!bh->b_mmb) {
> +	/* Lockless check; races are resolved under mmb->lock via cmpxchg(). */
> +	if (!data_race(bh->b_mmb)) {
>  		spin_lock(&mmb->lock);
>  		/*
>  		 * For a corrupted filesystem with multiply claimed blocks this
> -- 
> 2.53.0.windows.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
