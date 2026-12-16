Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433018;
	b=PARjDQElift2M5cqej3f4u4W3rExRGnbBd8kH5CSALIJ4lpXvaUaMx1WYqoweDfKRuZd
	 2LJ6X1gcatC7aQbhEXDl1+HsFDqZ0yWq+fvNXivWBs7LKN0tyU9T5z0WSPFX8iGCyU6L+
	 iuBO/8lCU8VNnefVKaQ5F5zEAk/s8mRUqlNbn6cS48JNNbseM8rizVqUdRsKUrOffD9H1
	 sMEAtWwUhkLLEAcC31/HakE3+rrDPgyq7++s5IL0hWD9Mf7CgX6i8N6FvbYrg0/MdTX/C
	 dX4A/6xv87XzDjTl2A9/KhMQXTiNZAPZOuaQNHMqOimGeJ8WTSLg7W0egnWhvsH1rOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433018;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=rPBRR9Mb77hrtLg65BXO9ClbLhMwLPZxcawG8ew5KXQ=;
	b=lOviLvlp62X3HVDsRUrsnu2sbR6xIg8DPa8lgSQoBLwGtYCWVr9T/5WSkbrOnoB+O2mw
	 q0lfjCUsazxltaLArz8u0fIYoOyUwtn8bhS8DvIzlNpU58E5H6VWYBYLk+66UvP0izcMO
	 azpblC2pkM/GFY3HNHrxQeuHSlyUmcgeYOrcqsQvsPXbKrug28y8/qKOLl6i16rEvugpx
	 Vc5zU+3CADNwhEAGhRXwt8zrtglCx2ZMp+kvGB1RYmB4SsDjpCISA/Gyxg/ncO6A3LwVb
	 e7Uoiajq4ts1COW/MREpDg1jYvZS5UikuitEEgGIGNh7q4pXbeO3pKr2KYX4eIFodiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rY6aDI3c;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gCi0ydkj;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qAtymnvR;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h9PElSDF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA99F606A32E;
	Wed, 16 Dec 2026 14:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA99F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rY6aDI3c;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gCi0ydkj;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qAtymnvR;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h9PElSDF
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1A7C32217C;
	Wed, 16 Dec 2026 14:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797433015; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rPBRR9Mb77hrtLg65BXO9ClbLhMwLPZxcawG8ew5KXQ=;
	b=rY6aDI3caaodNRmtGvjA5XhweLAnIG7DZk6CDEVXW8jh5c1IOHzNbqGU7wrWndLwgOyFP+
	e4rFmg4Ckve1/gFiCSnydFaS1rxWcAVzV2o4LpfS7uc5GTjlXTCBbNGZQe99F7jwnvQYKB
	cItqFeLM9+y+rRIxOxyEuh7dG+IVFtY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797433015;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rPBRR9Mb77hrtLg65BXO9ClbLhMwLPZxcawG8ew5KXQ=;
	b=gCi0ydkjDOkZNxJH1I4wEvx5f1dGifRjaeo285IQbb77uFf+ez3bwVpRnApftI5k6csyU0
	s3IG70qFUHkaiXDQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=qAtymnvR;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=h9PElSDF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797433014; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rPBRR9Mb77hrtLg65BXO9ClbLhMwLPZxcawG8ew5KXQ=;
	b=qAtymnvReiv7N64Cz2JOlxpR7HMZ7BzwHcwoC63Bt558CMauxbzkBFO+Q0nt7JwDanqRG0
	bgdhSnULbenmuZoTi3cysrrZsJgvwARf0SJZMjl7WdVnGrSmZ/6TK4PbDWVan2XnpEf52/
	TbcGjkQFE7tvnkv1WhK00ku1GEVIk1w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797433014;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rPBRR9Mb77hrtLg65BXO9ClbLhMwLPZxcawG8ew5KXQ=;
	b=h9PElSDFPwP2gHva+8Pfn9+IrRG1YmEDZvyHVO/HnvKrKyIDKfo5m+iLdRADfBmQPb2ztK
	rCCke67I0rSak1Bw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DD66C1350B;
	Wed, 16 Dec 2026 14:56:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZqOMM7WmImuwQQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 14:56:53 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 8BF5313D9BA; Wed, 16 Dec 2026 15:56:53 +0100 (CET)
Date: Wed, 16 Dec 2026 15:56:53 +0100
From: Jan Kara <jack@suse.cz>
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
Subject: Re: [PATCH] buffer: use READ_ONCE()/WRITE_ONCE() for concurrent
 bh->b_mmb accesses
Message-ID: <ztgtl6dvmohqd2fszrigg3xulma4znuqk3qaxntnzukt6awhnv@z3s532uezs6x>
References: <20261214183131.1314-1-kerem300yt@gmail.com>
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
In-Reply-To: <20261214183131.1314-1-kerem300yt@gmail.com>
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
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[fcf9c67a6e09a80570cc];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,syzkaller.appspot.com:url,appspotmail.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 1A7C32217C
X-Spam-Flag: NO

On Mon 14-12-26 21:31:31, Kerem KIRMACI wrote:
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
> mmb_sync(), and READ_ONCE() for the lockless/racy reads in
> mmb_mark_buffer_dirty() and remove_assoc_queue().
> 
> Reported-by: syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=fcf9c67a6e09a80570cc
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>

This is really only about silencing these bogus warnings from KCSAN.
Sometimes I wish KCSAN was more clever because the amount of noise it
causes is annoying.

> diff --git a/fs/buffer.c b/fs/buffer.c
> index 5b8d488a2..4eb232c08 100644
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
> +	while (READ_ONCE(bh->b_mmb)) {

This should be just data_race(). We never use the value second time...

...
> @@ -632,7 +632,7 @@ void mmb_mark_buffer_dirty(struct buffer_head *bh,
>  	struct inode *inode = mmb->mapping->host;
>  
>  	mark_buffer_dirty(bh);
> -	if (!bh->b_mmb) {
> +	if (!READ_ONCE(bh->b_mmb)) {
>  		spin_lock(&mmb->lock);
>  		/*
>  		 * For a corrupted filesystem with multiply claimed blocks this

This one should be data_race() as well.

Otherwise the patch looks good.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
