Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864933;
	b=q6RjIDIlZPnwtq8dXrEmsvX5laUAdeEWnHfXt0eRPausVieGeMuoCgL6A88MS42UgO6R
	 43GZ0yhtXfYZfkJAgzwh6wRvUGd99ChEUpH9yYGNPrMx7KjQkeG5qHevwtsiMALBXm5hD
	 raAUiLKOzGwYimzznqaYaiLbeuosI0CQlaUG0FRQoPdlLpaw3OX4r2KQHNn3lfYn9Kpkr
	 dkTTvi4KePclKs8JWCu7WZMlQSmyx7ixYcTxA97L/2F0kQfp8Dnz66UqLdGokVXUnjjR1
	 +SjYrwYmx9HVKBPpjWIQZt1UXlvU8ck+8BGcLQAA7yKOs0GeL3Vf+UqnmMzDHQE6TaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864933;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=Xk+QUJZrJ24+GB/TfY3c2uNlcdOR/gTTqvV7SEKfh4U=;
	b=s47PTrs8lmr6yyhOwavoxKBpwqxFp4DxU0oQW+OTe5coQop/DDempJynULuFMdB2rJ//
	 isAS3Fk22uil+q74s29oMNLG1JCaTwXlkjix7dKIN2HfFc9gPdR6ZuW3HyuyLw9y6jJLw
	 yQ2mzXS5Uxn2hS7fBLEzY/xH2w3TK+InV3tE3JMM57Q9Mxr0m8RnQGss+u5KiTbOyWgGF
	 5eBoo9PpI4b2Q8xVtDxXd4cYz/lHbM+dqIyEIx5Z4hyj8UXFT43FKwSdu7Q65DTBEcp0s
	 /7+tQq2Ut29H/wlBuFN7OCRll3F7CNYWEKaVNHAfjfFow+RZqQPtbqtqTME7jboBo8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FT8DjDVm;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZOrNK4Qx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vI0QEo3K;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="I1gG1fz/";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84D9606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A84D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FT8DjDVm;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZOrNK4Qx;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vI0QEo3K;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=I1gG1fz/
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id ADFDA21EDF;
	Mon, 21 Dec 2026 14:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797864930; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Xk+QUJZrJ24+GB/TfY3c2uNlcdOR/gTTqvV7SEKfh4U=;
	b=FT8DjDVmJ4Y1Cx/zO2bnM8jMQrhyvidAr9v7N1Q1OSNVacbdpOgavRAnzHF0RCuUsixlbG
	7nklUmJEilEjMMfFZpBlItk1PpIn0F8HkOVZho402ZLhADEnJdhy0S7XltHKHG2SDiZ03H
	p7JroPFgC1ymWaljZYAnjneKMSOKw0I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797864930;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Xk+QUJZrJ24+GB/TfY3c2uNlcdOR/gTTqvV7SEKfh4U=;
	b=ZOrNK4Qx6Gb5i9BzpwieAA9IiCVzV7n8Enx3uIZLuDUPa2BzaVo/jaUUxcWJgk4Q3OzFMA
	xFp3KcNjsrQoK/DA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797864929; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Xk+QUJZrJ24+GB/TfY3c2uNlcdOR/gTTqvV7SEKfh4U=;
	b=vI0QEo3KzZqboy9CZH44r43AQr+ZTzrdwS1xMs9uEsQu9Y1OmaHTJiaEpe89oRcx1butCS
	JwPLwPg2As9EGl7AqM5BQuNRVU8K41tOXxNl1ZUCA8maWHJ3Bc1jle/UYcHWJ795UADkKw
	/ums/rP7+7CYImgAuf785Q4FumcSGbE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797864929;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Xk+QUJZrJ24+GB/TfY3c2uNlcdOR/gTTqvV7SEKfh4U=;
	b=I1gG1fz/Hwx0Q3RHfZKFurUzJ7s7k8UoiyoWeVUIoipdhdTJQovSbizbVeOp4+rkfnSvg5
	KdCSughhM2vZe6DA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 667B81339F;
	Mon, 21 Dec 2026 14:55:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id vHZvFuE9KWs/LAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 14:55:29 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id F110C192634; Mon, 21 Dec 2026 15:55:20 +0100 (CET)
Date: Mon, 21 Dec 2026 15:55:20 +0100
From: Jan Kara <jack@suse.cz>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] fserror: add smp_mb() before
 wake_up_var(&sb->s_pending_errors)
Message-ID: <sajm25v5te7puqa5yk6y23pq6xrcqule3ngy3gxrntjrr3teac@xqjbor7au5kp>
References: <179782946959.3834726.14156964067791906311@otcaix.iscas.ac.cn>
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
In-Reply-To: <179782946959.3834726.14156964067791906311@otcaix.iscas.ac.cn>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,iscas.ac.cn:email,imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Flag: NO
X-Spam-Level: 

On Mon 21-12-26 05:04:29, wangyang wrote:
> Insert `smp_mb()` after `refcount_dec_and_test(&sb->s_pending_errors)` and before `wake_up_var(&sb->s_pending_errors)` in `fserror_pending_dec()` (`fs/fserror.c`).
> 
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `fs/fserror.c:39`
> 
> ```c
> 			       refcount_read(&sb->s_pending_errors) < 1);
> }
> 
> static inline void fserror_pending_dec(struct super_block *sb)
> {
> 	if (refcount_dec_and_test(&sb->s_pending_errors))
> 		wake_up_var(&sb->s_pending_errors);
> }
> 
> static inline void fserror_free_event(struct fserror_event *event)
> {
> 	fserror_pending_dec(event->sb);
> 	mempool_free(event, &fserror_events_pool);
> ```
> 
> Analysis:
> Store-Load missed-wakeup defect in `fs/fserror.c:39` (`refcount_dec_and_test()` directly before `wake_up_var()`).
> 
> Verification:
> `herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.
> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

Can you please add here a description why this is need for a mere mortal
rather than having to parse these tool outputs? Something like (at least
AFAIU):

refcount_dec_and_test() provides only a release semantics and thus
waitqueue_active() load from wake_up_var() can get reorderer before the
refcount decrement leading to missed wakeups of waiters on
sb->s_pending_errors.

With the changelog updated feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> diff --git a/fs/fserror.c b/fs/fserror.c
> --- a/fs/fserror.c
> +++ b/fs/fserror.c
> @@ -35,8 +35,10 @@
>  
>  static inline void fserror_pending_dec(struct super_block *sb)
>  {
> -	if (refcount_dec_and_test(&sb->s_pending_errors))
> +	if (refcount_dec_and_test(&sb->s_pending_errors)) {
> +		smp_mb();
>  		wake_up_var(&sb->s_pending_errors);
> +	}
>  }
>  
>  static inline void fserror_free_event(struct fserror_event *event)
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
