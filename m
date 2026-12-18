Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612695;
	b=cngCKv0KO7GWwHNn84MMhEFhvNa344+wM3FlvkQxOwwBG5IGIFgprVqRJPSBiaU8YwBh
	 fmJcOBwV2o8YrcdwOZiTUbsw3jV6hIwzxRD0PZ3kvsKJXVxBwhT7jAJk9GxPhdkOpeMJb
	 aAK0pAGHohTN8m7HSUgXYI/gcG84MJOuZRu2+dyWFFi2oL84d2081wSOLL5sezW4SalwV
	 xHZtubuQ9f4mYwurHEpPqfGXDyv0OdJA5ncySGPHxR3eUO8IOB+x/vQdHo+R8xxRRrPGm
	 Ko3Bo5AA9axoLULpkf1bkeSoXlRLkMRsuZxFZ7Clh72j25+Bs/S8eMEJ93ti6NTvqfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612695;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=tpnV4DAiG0Q5mOxBmvkWjBZeNxLyKojl3vYNGK8V958=;
	b=Up2sxpqZnAaivmL6od4w76VNGYkU8eC+a/bek7dapigbHo9ocTRGMM5MBhaJtKpnHWjQ
	 0XEasQFHOLILVNdiqatjWE9iYOD9E42QB9XYO8pkcJ8CKKTtFhMkYpR4y9DhbfOey32vp
	 hSRjZcsad54KhSQxOlIOrm5HeP5GAtBBBV6D5xCW0+fj+UMZ3ZLDDrCXcdzU1mXmDY1wa
	 /3pwqDANjS/7UyCYJx8kml4WdkzFJMofb59KsChFUN0XTshuPZLL4SQSjH2gXPcRLlqwo
	 u94IhHWnA4EYGcSQccjsUgi4X8BxdkFmyoU20qIyzgHlCtg/dFGlW1NcwkzE3vQByrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0mt98LjA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dRp21kR4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0mt98LjA;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dRp21kR4;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA03606A333;
	Fri, 18 Dec 2026 16:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA03606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0mt98LjA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dRp21kR4;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0mt98LjA;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dRp21kR4
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9928121E1B;
	Fri, 18 Dec 2026 16:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797612691; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tpnV4DAiG0Q5mOxBmvkWjBZeNxLyKojl3vYNGK8V958=;
	b=0mt98LjAC6PsvED/780xKFbg8635xOSMOdPS4z+1L251MypZn7dt4iAFHtIyPFOFOyGbKC
	KF7VUl5OZl35NJwYXSJn8AdinaV2Qm+QICXcyi0aEOKMz2dOtM2nwwZ+n4LjBOzFTFgIcM
	LowUS2AJ2BnjeFsdRFBX1ex8yE2vjWw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797612691;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tpnV4DAiG0Q5mOxBmvkWjBZeNxLyKojl3vYNGK8V958=;
	b=dRp21kR40lmcghLgojonZBN0rDgAdObpXWBAcuyXvmphRjw9EefV3rCfjta+HDXp97mvoH
	21vrCB/gHHbcE8AA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797612691; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tpnV4DAiG0Q5mOxBmvkWjBZeNxLyKojl3vYNGK8V958=;
	b=0mt98LjAC6PsvED/780xKFbg8635xOSMOdPS4z+1L251MypZn7dt4iAFHtIyPFOFOyGbKC
	KF7VUl5OZl35NJwYXSJn8AdinaV2Qm+QICXcyi0aEOKMz2dOtM2nwwZ+n4LjBOzFTFgIcM
	LowUS2AJ2BnjeFsdRFBX1ex8yE2vjWw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797612691;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tpnV4DAiG0Q5mOxBmvkWjBZeNxLyKojl3vYNGK8V958=;
	b=dRp21kR40lmcghLgojonZBN0rDgAdObpXWBAcuyXvmphRjw9EefV3rCfjta+HDXp97mvoH
	21vrCB/gHHbcE8AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 62567134F4;
	Fri, 18 Dec 2026 16:51:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mCGTFZNkJWtqDQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:51:31 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id F249E192426; Fri, 18 Dec 2026 17:51:26 +0100 (CET)
Date: Fri, 18 Dec 2026 17:51:26 +0100
From: Jan Kara <jack@suse.cz>
To: Yingjie Wang <flashhhhha@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] writeback: avoid overflow in dirtytime_expire_seconds
 conversion
Message-ID: <fkyncmwt6eqjwz5e7cr43tu3te2l2liiwizcx7s564qjqkjdrr@j22b7dax5reg>
References: <20261218151451.838531-1-flashhhhha@gmail.com>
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
In-Reply-To: <20261218151451.838531-1-flashhhhha@gmail.com>
X-Spam-Flag: NO
X-Spam-Score: -12.80
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Level: 

On Fri 18-12-26 23:14:51, Yingjie Wang wrote:
> vm.dirtytime_expire_seconds is stored in an unsigned int and the sysctl
> accepts 0 to INT_MAX. queue_io(), __writeback_single_inode(),
> wakeup_dirtytime_writeback() and start_dirtytime_writeback() convert it
> with dirtytime_expire_interval * HZ, which is computed in unsigned int
> and wraps before it is widened, also on 64-bit. With HZ=1000 that
> happens above 4294967 seconds (about 49.7 days).
> 
> The result is used both as the age at which dirty timestamps expire and
> as the period of the dirtytime work. 4294968 seconds becomes 704
> jiffies. 536870912 seconds becomes 0, which gets past the check added by
> commit 543467d6fe97 ("writeback: fix 100% CPU usage when
> dirtytime_expire_interval is 0") because the stored value is not zero.
> 
> On x86-64 with HZ=1000, in a 2-CPU QEMU guest, an inode on an ext4
> lazytime,strictatime mount whose atime was updated had its timestamps
> written back 0.8 s later with 4294968 seconds, and the dirtytime work
> ran about once a second. With 30 and 2147484 seconds the inode stayed
> I_DIRTY_TIME for the whole 6 s observation window. With 536870912
> seconds the work ran 735513 times in 5 s and used about 10% of the
> guest's CPU time.

So let me state the problem in a plain terms: If sysadmin sets absurdly
high dirtytime_expire_interval, inodes get written out more frequently than
sysadmin intended.

I'm sorry but I'm not accepting any code complications for such
non-problem. What we could do is set maximum allowed value for
dirtytime_expire_interval so that after conversion to jiffies we cannot
overflow int.

								Honza

> 
> Add dirtytime_expire_jiffies(), which reads the sysctl once, does the
> multiplication in unsigned long and caps the result at MAX_JIFFY_OFFSET,
> and use it at all four sites. The two places that schedule the work now
> test the converted delay, which is zero only when the sysctl is zero,
> instead of reading the sysctl a second time. On 64-bit every value the
> sysctl accepts now converts exactly. On 32-bit, values above
> MAX_JIFFY_OFFSET / HZ seconds (1073741 with HZ=1000, about 12.4 days)
> are capped there.
> 
> Fixes: 1efff914afac ("fs: add dirtytime_expire_seconds sysctl")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
> ---
> Tested on x86-64 (HZ=1000, KASAN) in QEMU on top of 93204efc930b. The
> lazytime check mounts a fresh ext4 image, reads a clean file and watches
> writeback_queue_io and writeback_lazytime for that inode; it waits for
> the run queued by the sysctl handler before creating the loop device, so
> that run is not counted. The rate check counts workqueue_execute_start
> for wakeup_dirtytime_writeback during 5 s after each write. With the
> patch 4294968 also left the inode I_DIRTY_TIME, and 30, 4294968 and
> 536870912 each ran the work once (the handler's immediate run). As
> before the patch, 0 stopped the work and 1 ran it once a second. Also
> built fs/fs-writeback.o for i386 (HZ=1000) and x86-64 with W=1.
> 
> Jan's deferred inode reclaim series [1] changes the
> __writeback_single_inode() line touched here and adds two more
> dirtytime_expire_interval * HZ users. Whichever lands second will need
> a small rebase; I can send a version on top of that series if that is
> easier.
> 
> [1] https://lore.kernel.org/all/20261201105733.18997-1-jack@suse.cz/
> 
>  fs/fs-writeback.c | 27 +++++++++++++++++++++------
>  1 file changed, 21 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 122a02cc446d..bc2fa2573fbf 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -63,6 +63,17 @@ struct wb_writeback_work {
>   */
>  static unsigned int dirtytime_expire_interval = 12 * 60 * 60;
>  
> +/*
> + * The sysctl allows up to INT_MAX seconds. Multiply in unsigned long and
> + * cap the result at MAX_JIFFY_OFFSET so that it stays a valid interval.
> + */
> +static unsigned long dirtytime_expire_jiffies(void)
> +{
> +	unsigned int secs = READ_ONCE(dirtytime_expire_interval);
> +
> +	return min_t(unsigned long, secs, MAX_JIFFY_OFFSET / HZ) * HZ;
> +}
> +
>  static inline struct inode *wb_inode(struct list_head *head)
>  {
>  	return list_entry(head, struct inode, i_io_list);
> @@ -1617,7 +1628,7 @@ static void queue_io(struct bdi_writeback *wb, struct wb_writeback_work *work,
>  	list_splice_init(&wb->b_more_io, &wb->b_io);
>  	moved = move_expired_inodes(&wb->b_dirty, &wb->b_io, dirtied_before);
>  	if (!work->for_sync)
> -		time_expire_jif = jiffies - dirtytime_expire_interval * HZ;
> +		time_expire_jif = jiffies - dirtytime_expire_jiffies();
>  	moved += move_expired_inodes(&wb->b_dirty_time, &wb->b_io,
>  				     time_expire_jif);
>  	if (moved)
> @@ -1834,7 +1845,7 @@ __writeback_single_inode(struct inode *inode, struct writeback_control *wbc)
>  	if ((inode_state_read_once(inode) & I_DIRTY_TIME) &&
>  	    (wbc->sync_mode == WB_SYNC_ALL ||
>  	     time_after(jiffies, inode->dirtied_time_when +
> -			dirtytime_expire_interval * HZ)))
> +			dirtytime_expire_jiffies())))
>  		sync_lazytime(inode);
>  
>  	/*
> @@ -2640,6 +2651,7 @@ static DECLARE_DELAYED_WORK(dirtytime_work, wakeup_dirtytime_writeback);
>  static void wakeup_dirtytime_writeback(struct work_struct *w)
>  {
>  	struct backing_dev_info *bdi;
> +	unsigned long delay;
>  
>  	rcu_read_lock();
>  	list_for_each_entry_rcu(bdi, &bdi_list, bdi_list) {
> @@ -2650,9 +2662,10 @@ static void wakeup_dirtytime_writeback(struct work_struct *w)
>  				wb_wakeup(wb);
>  	}
>  	rcu_read_unlock();
> -	if (dirtytime_expire_interval)
> +	delay = dirtytime_expire_jiffies();
> +	if (delay)
>  		schedule_delayed_work(&dirtytime_work,
> -				      round_jiffies_relative(dirtytime_expire_interval * HZ));
> +				      round_jiffies_relative(delay));
>  }
>  
>  static int dirtytime_interval_handler(const struct ctl_table *table, int write,
> @@ -2683,9 +2696,11 @@ static const struct ctl_table vm_fs_writeback_table[] = {
>  
>  static int __init start_dirtytime_writeback(void)
>  {
> -	if (dirtytime_expire_interval)
> +	unsigned long delay = dirtytime_expire_jiffies();
> +
> +	if (delay)
>  		schedule_delayed_work(&dirtytime_work,
> -				      round_jiffies_relative(dirtytime_expire_interval * HZ));
> +				      round_jiffies_relative(delay));
>  	register_sysctl_init("vm", vm_fs_writeback_table);
>  	return 0;
>  }
> 
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
