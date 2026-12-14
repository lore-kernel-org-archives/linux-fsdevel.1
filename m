Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263224;
	b=kPlI1NXg6liKHVSvWkbBllMYwUypKUAoH9gKJrYONPg1MLkpZGRsDrYNjuLYgXzAtljn
	 5z9q/KnSkZI8TfECUAreX9/Ev7u14iXR2wVmAvlky5uzCv9dOQgpKnZpU9wfAKjXmBjlh
	 W5HM1DOi8Zl5jrTSiL9Y8wuc3X7JJr2gLiiaJhBpoqV3i0NX0i8orTQkbjQF52C5CN/+P
	 E4xses/N1SaZnwrt6W2dvop64/DJ1089NlsBOH7dADGhL000h0LCNsyaWn47aRgUiKJSE
	 aDFE80eTjnKxKYtIDlxzXkKdt0bT/HFUC6Pe6yn+b8E+lw0wYj0w/5S9jBPv7RNydQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263224;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=BQj8jhnsO+YkeyM9DCH3rDqGMQpcuVeHfxUMUXGS3yQ=;
	b=5WD6gtgOvv4mT/AS1hoii5k7lHMeIaIwHt0tLFOD2xxVlCqTZ+PIQnVXI4I4ylGNtNV9
	 23jT9yaAzGVrwV/aspu8VtQZ5X0dnW4iYAESLIfPSHvZTy9xYIXoH67Gr0vSFO4Ykf0xL
	 FRR7ENzn1CbtATnRk+BuiT6jkhiNvMOZQ10wDPwz2miJuwTTRxoPyznI60zYJ/w3kF/l9
	 XOSrGdAD+PvzRWQ/GcSbbN1kQXoDh1SVIb8wXLqf0Mvwv58Wa4kD8tYCXAmriQ8bUW68I
	 DWOY9yItyGz46VGtTbEOt98XGMbwv6vu8wTqzCtAoJkmzTerSj1TkgM16Sdj7odSJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uNucF0ZL;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uLqR7Ups;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uNucF0ZL;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uLqR7Ups;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A03606A327
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 15:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A03606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uNucF0ZL;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uLqR7Ups;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uNucF0ZL;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uLqR7Ups
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 608E7222D8;
	Mon, 14 Dec 2026 15:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797263221; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BQj8jhnsO+YkeyM9DCH3rDqGMQpcuVeHfxUMUXGS3yQ=;
	b=uNucF0ZLoaLjeMuFNJ8nyUbdfPxG50MFYKDgwdiovVHfMggvfq5diHR0waKxO7KZX+Q8ps
	RSj7ue62lw3asDP19Jk9lDC9pfXQCMv8j+2jviagiYIJyqh22FqF0pwC/QLcXmcTVt2Rr2
	I9jnq/C1ffKr58qYhC5ZUjGJ4UYeAOM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797263221;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BQj8jhnsO+YkeyM9DCH3rDqGMQpcuVeHfxUMUXGS3yQ=;
	b=uLqR7UpsfmbXr4IBwuIyS5P/a9sq7EmeorZa6M5mwbcKmlEs9ufSpoiHUdxDjaf+knZYeh
	cGyl0argbHc8ZmAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797263221; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BQj8jhnsO+YkeyM9DCH3rDqGMQpcuVeHfxUMUXGS3yQ=;
	b=uNucF0ZLoaLjeMuFNJ8nyUbdfPxG50MFYKDgwdiovVHfMggvfq5diHR0waKxO7KZX+Q8ps
	RSj7ue62lw3asDP19Jk9lDC9pfXQCMv8j+2jviagiYIJyqh22FqF0pwC/QLcXmcTVt2Rr2
	I9jnq/C1ffKr58qYhC5ZUjGJ4UYeAOM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797263221;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BQj8jhnsO+YkeyM9DCH3rDqGMQpcuVeHfxUMUXGS3yQ=;
	b=uLqR7UpsfmbXr4IBwuIyS5P/a9sq7EmeorZa6M5mwbcKmlEs9ufSpoiHUdxDjaf+knZYeh
	cGyl0argbHc8ZmAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2C7C413353;
	Mon, 14 Dec 2026 15:47:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yiLfAXUPIGueCwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 15:47:01 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id AA12F11E73F; Mon, 14 Dec 2026 16:47:00 +0100 (CET)
Date: Mon, 14 Dec 2026 16:47:00 +0100
From: Jan Kara <jack@suse.cz>
To: Jens Axboe <axboe@kernel.dk>
Cc: Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>, 
	Matt Bobrowski <matt@bobrowski.net>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 2/2] fanotify: convert read and write to iter based ops
Message-ID: <2ctnbg6okelw4bb4izpixing2zal525dwbc2osvlvq3cvdnhlq@xtrnqiqx7y3t>
References: <20261207-nowait-fsnotify-v1-0-9dfc0957f143@kernel.dk>
 <20261207-nowait-fsnotify-v1-2-9dfc0957f143@kernel.dk>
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
In-Reply-To: <20261207-nowait-fsnotify-v1-2-9dfc0957f143@kernel.dk>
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

On Mon 07-12-26 14:33:55, Jens Axboe wrote:
> fanotify reads and writes go through ->read and ->write, which can't be
> told about IOCB_NOWAIT, so io_uring has to hand them to io-wq for a
> blocking fanotify fd. Convert both to iter based ops, treat IOCB_NOWAIT
> like O_NONBLOCK when waiting for events, and create the file with
> FMODE_NOWAIT.
> 
> The event and info records are copied to the iterator at the same points
> they were copied to user memory before. Reading an event can still open
> the file for the event fd, which may sleep, as it does with O_NONBLOCK.
> 
> Cc: Jan Kara <jack@suse.cz>
> Cc: Amir Goldstein <amir73il@gmail.com>
> Cc: Matt Bobrowski <matt@bobrowski.net>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Jens Axboe <axboe@kernel.dk>

This one looks good to me. I'll take both patches to my tree, I just plan
to fixup the inotify patch to use FD_ADD.

								Honza

> ---
>  fs/notify/fanotify/fanotify_user.c | 141 ++++++++++++++++---------------------
>  1 file changed, 59 insertions(+), 82 deletions(-)
> 
> diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
> index 63c9759fc3b0..d12588b6a09e 100644
> --- a/fs/notify/fanotify/fanotify_user.c
> +++ b/fs/notify/fanotify/fanotify_user.c
> @@ -14,6 +14,7 @@
>  #include <linux/slab.h>
>  #include <linux/types.h>
>  #include <linux/uaccess.h>
> +#include <linux/uio.h>
>  #include <linux/compat.h>
>  #include <linux/sched/signal.h>
>  #include <linux/memcontrol.h>
> @@ -379,14 +380,14 @@ static int create_fd(struct fsnotify_group *group, const struct path *path,
>  	return client_fd;
>  }
>  
> -static int process_access_response_info(const char __user *info,
> +static int process_access_response_info(struct iov_iter *from,
>  					size_t info_len,
>  				struct fanotify_response_info_audit_rule *friar)
>  {
>  	if (info_len != sizeof(*friar))
>  		return -EINVAL;
>  
> -	if (copy_from_user(friar, info, sizeof(*friar)))
> +	if (!copy_from_iter_full(friar, sizeof(*friar), from))
>  		return -EFAULT;
>  
>  	if (friar->hdr.type != FAN_RESPONSE_INFO_AUDIT_RULE)
> @@ -426,7 +427,7 @@ static void finish_permission_event(struct fsnotify_group *group,
>  
>  static int process_access_response(struct fsnotify_group *group,
>  				   struct fanotify_response *response_struct,
> -				   const char __user *info,
> +				   struct iov_iter *info,
>  				   size_t info_len)
>  {
>  	struct fanotify_perm_event *event;
> @@ -436,8 +437,8 @@ static int process_access_response(struct fsnotify_group *group,
>  	int ret = info_len;
>  	struct fanotify_response_info_audit_rule friar;
>  
> -	pr_debug("%s: group=%p fd=%d response=%x errno=%d buf=%p size=%zu\n",
> -		 __func__, group, fd, response, errno, info, info_len);
> +	pr_debug("%s: group=%p fd=%d response=%x errno=%d size=%zu\n",
> +		 __func__, group, fd, response, errno, info_len);
>  	/*
>  	 * make sure the response is valid, if invalid we do nothing and either
>  	 * userspace can send a valid response or we will clean it up after the
> @@ -511,26 +512,26 @@ static int process_access_response(struct fsnotify_group *group,
>  }
>  
>  static size_t copy_mnt_info_to_user(struct fanotify_event *event,
> -				    char __user *buf, int count)
> +				    struct iov_iter *to)
>  {
>  	struct fanotify_event_info_mnt info = { };
>  
>  	info.hdr.info_type = FAN_EVENT_INFO_TYPE_MNT;
>  	info.hdr.len = FANOTIFY_MNT_INFO_LEN;
>  
> -	if (WARN_ON(count < info.hdr.len))
> +	if (WARN_ON(iov_iter_count(to) < info.hdr.len))
>  		return -EFAULT;
>  
>  	info.mnt_id = FANOTIFY_ME(event)->mnt_id;
>  
> -	if (copy_to_user(buf, &info, sizeof(info)))
> +	if (copy_to_iter(&info, sizeof(info), to) != sizeof(info))
>  		return -EFAULT;
>  
>  	return info.hdr.len;
>  }
>  
>  static size_t copy_error_info_to_user(struct fanotify_event *event,
> -				      char __user *buf, int count)
> +				      struct iov_iter *to)
>  {
>  	struct fanotify_event_info_error info = { };
>  	struct fanotify_error_event *fee = FANOTIFY_EE(event);
> @@ -538,13 +539,13 @@ static size_t copy_error_info_to_user(struct fanotify_event *event,
>  	info.hdr.info_type = FAN_EVENT_INFO_TYPE_ERROR;
>  	info.hdr.len = FANOTIFY_ERROR_INFO_LEN;
>  
> -	if (WARN_ON(count < info.hdr.len))
> +	if (WARN_ON(iov_iter_count(to) < info.hdr.len))
>  		return -EFAULT;
>  
>  	info.error = fee->error;
>  	info.error_count = fee->err_count;
>  
> -	if (copy_to_user(buf, &info, sizeof(info)))
> +	if (copy_to_iter(&info, sizeof(info), to) != sizeof(info))
>  		return -EFAULT;
>  
>  	return info.hdr.len;
> @@ -553,7 +554,7 @@ static size_t copy_error_info_to_user(struct fanotify_event *event,
>  static int copy_fid_info_to_user(__kernel_fsid_t *fsid, struct fanotify_fh *fh,
>  				 int info_type, const char *name,
>  				 size_t name_len,
> -				 char __user *buf, size_t count)
> +				 struct iov_iter *to)
>  {
>  	struct fanotify_event_info_fid info = { };
>  	struct file_handle handle = { };
> @@ -563,9 +564,9 @@ static int copy_fid_info_to_user(__kernel_fsid_t *fsid, struct fanotify_fh *fh,
>  	size_t len = info_len;
>  
>  	pr_debug("%s: fh_len=%zu name_len=%zu, info_len=%zu, count=%zu\n",
> -		 __func__, fh_len, name_len, info_len, count);
> +		 __func__, fh_len, name_len, info_len, iov_iter_count(to));
>  
> -	if (WARN_ON_ONCE(len < sizeof(info) || len > count))
> +	if (WARN_ON_ONCE(len < sizeof(info) || len > iov_iter_count(to)))
>  		return -EFAULT;
>  
>  	/*
> @@ -591,10 +592,9 @@ static int copy_fid_info_to_user(__kernel_fsid_t *fsid, struct fanotify_fh *fh,
>  	info.hdr.info_type = info_type;
>  	info.hdr.len = len;
>  	info.fsid = *fsid;
> -	if (copy_to_user(buf, &info, sizeof(info)))
> +	if (copy_to_iter(&info, sizeof(info), to) != sizeof(info))
>  		return -EFAULT;
>  
> -	buf += sizeof(info);
>  	len -= sizeof(info);
>  	if (WARN_ON_ONCE(len < sizeof(handle)))
>  		return -EFAULT;
> @@ -606,10 +606,9 @@ static int copy_fid_info_to_user(__kernel_fsid_t *fsid, struct fanotify_fh *fh,
>  	if (!fh_len)
>  		handle.handle_type = FILEID_INVALID;
>  
> -	if (copy_to_user(buf, &handle, sizeof(handle)))
> +	if (copy_to_iter(&handle, sizeof(handle), to) != sizeof(handle))
>  		return -EFAULT;
>  
> -	buf += sizeof(handle);
>  	len -= sizeof(handle);
>  	if (WARN_ON_ONCE(len < fh_len))
>  		return -EFAULT;
> @@ -623,10 +622,9 @@ static int copy_fid_info_to_user(__kernel_fsid_t *fsid, struct fanotify_fh *fh,
>  		memcpy(bounce, fh_buf, fh_len);
>  		fh_buf = bounce;
>  	}
> -	if (copy_to_user(buf, fh_buf, fh_len))
> +	if (copy_to_iter(fh_buf, fh_len, to) != fh_len)
>  		return -EFAULT;
>  
> -	buf += fh_len;
>  	len -= fh_len;
>  
>  	if (name_len) {
> @@ -635,49 +633,46 @@ static int copy_fid_info_to_user(__kernel_fsid_t *fsid, struct fanotify_fh *fh,
>  		if (WARN_ON_ONCE(len < name_len))
>  			return -EFAULT;
>  
> -		if (copy_to_user(buf, name, name_len))
> +		if (copy_to_iter(name, name_len, to) != name_len)
>  			return -EFAULT;
>  
> -		buf += name_len;
>  		len -= name_len;
>  	}
>  
>  	/* Pad with 0's */
>  	WARN_ON_ONCE(len < 0 || len >= FANOTIFY_EVENT_ALIGN);
> -	if (len > 0 && clear_user(buf, len))
> +	if (len > 0 && iov_iter_zero(len, to) != len)
>  		return -EFAULT;
>  
>  	return info_len;
>  }
>  
> -static int copy_pidfd_info_to_user(int pidfd,
> -				   char __user *buf,
> -				   size_t count)
> +static int copy_pidfd_info_to_user(int pidfd, struct iov_iter *to)
>  {
>  	struct fanotify_event_info_pidfd info = { };
>  	size_t info_len = FANOTIFY_PIDFD_INFO_LEN;
>  
> -	if (WARN_ON_ONCE(info_len > count))
> +	if (WARN_ON_ONCE(info_len > iov_iter_count(to)))
>  		return -EFAULT;
>  
>  	info.hdr.info_type = FAN_EVENT_INFO_TYPE_PIDFD;
>  	info.hdr.len = info_len;
>  	info.pidfd = pidfd;
>  
> -	if (copy_to_user(buf, &info, info_len))
> +	if (copy_to_iter(&info, info_len, to) != info_len)
>  		return -EFAULT;
>  
>  	return info_len;
>  }
>  
>  static size_t copy_range_info_to_user(struct fanotify_event *event,
> -				      char __user *buf, int count)
> +				      struct iov_iter *to)
>  {
>  	struct fanotify_perm_event *pevent = FANOTIFY_PERM(event);
>  	struct fanotify_event_info_range info = { };
>  	size_t info_len = FANOTIFY_RANGE_INFO_LEN;
>  
> -	if (WARN_ON_ONCE(info_len > count))
> +	if (WARN_ON_ONCE(info_len > iov_iter_count(to)))
>  		return -EFAULT;
>  
>  	info.hdr.info_type = FAN_EVENT_INFO_TYPE_RANGE;
> @@ -685,7 +680,7 @@ static size_t copy_range_info_to_user(struct fanotify_event *event,
>  	info.offset = pevent->pos;
>  	info.count = pevent->count;
>  
> -	if (copy_to_user(buf, &info, info_len))
> +	if (copy_to_iter(&info, info_len, to) != info_len)
>  		return -EFAULT;
>  
>  	return info_len;
> @@ -694,7 +689,7 @@ static size_t copy_range_info_to_user(struct fanotify_event *event,
>  static int copy_info_records_to_user(struct fanotify_event *event,
>  				     struct fanotify_info *info,
>  				     unsigned int info_mode, int pidfd,
> -				     char __user *buf, size_t count)
> +				     struct iov_iter *to)
>  {
>  	int ret, total_bytes = 0, info_type = 0;
>  	unsigned int fid_mode = info_mode & FANOTIFY_FID_BITS;
> @@ -718,12 +713,10 @@ static int copy_info_records_to_user(struct fanotify_event *event,
>  					    fanotify_info_dir_fh(info),
>  					    info_type,
>  					    fanotify_info_name(info),
> -					    info->name_len, buf, count);
> +					    info->name_len, to);
>  		if (ret < 0)
>  			return ret;
>  
> -		buf += ret;
> -		count -= ret;
>  		total_bytes += ret;
>  	}
>  
> @@ -734,12 +727,10 @@ static int copy_info_records_to_user(struct fanotify_event *event,
>  					    fanotify_info_dir2_fh(info),
>  					    info_type,
>  					    fanotify_info_name2(info),
> -					    info->name2_len, buf, count);
> +					    info->name2_len, to);
>  		if (ret < 0)
>  			return ret;
>  
> -		buf += ret;
> -		count -= ret;
>  		total_bytes += ret;
>  	}
>  
> @@ -783,50 +774,39 @@ static int copy_info_records_to_user(struct fanotify_event *event,
>  
>  		ret = copy_fid_info_to_user(fanotify_event_fsid(event),
>  					    fanotify_event_object_fh(event),
> -					    info_type, dot, dot_len,
> -					    buf, count);
> +					    info_type, dot, dot_len, to);
>  		if (ret < 0)
>  			return ret;
>  
> -		buf += ret;
> -		count -= ret;
>  		total_bytes += ret;
>  	}
>  
>  	if (pidfd_mode) {
> -		ret = copy_pidfd_info_to_user(pidfd, buf, count);
> +		ret = copy_pidfd_info_to_user(pidfd, to);
>  		if (ret < 0)
>  			return ret;
>  
> -		buf += ret;
> -		count -= ret;
>  		total_bytes += ret;
>  	}
>  
>  	if (fanotify_is_error_event(event->mask)) {
> -		ret = copy_error_info_to_user(event, buf, count);
> +		ret = copy_error_info_to_user(event, to);
>  		if (ret < 0)
>  			return ret;
> -		buf += ret;
> -		count -= ret;
>  		total_bytes += ret;
>  	}
>  
>  	if (fanotify_event_has_access_range(event)) {
> -		ret = copy_range_info_to_user(event, buf, count);
> +		ret = copy_range_info_to_user(event, to);
>  		if (ret < 0)
>  			return ret;
> -		buf += ret;
> -		count -= ret;
>  		total_bytes += ret;
>  	}
>  
>  	if (fanotify_is_mnt_event(event->mask)) {
> -		ret = copy_mnt_info_to_user(event, buf, count);
> +		ret = copy_mnt_info_to_user(event, to);
>  		if (ret < 0)
>  			return ret;
> -		buf += ret;
> -		count -= ret;
>  		total_bytes += ret;
>  	}
>  
> @@ -835,7 +815,7 @@ static int copy_info_records_to_user(struct fanotify_event *event,
>  
>  static ssize_t copy_event_to_user(struct fsnotify_group *group,
>  				  struct fanotify_event *event,
> -				  char __user *buf, size_t count)
> +				  struct iov_iter *to)
>  {
>  	struct fanotify_event_metadata metadata;
>  	const struct path *path = fanotify_event_path(event);
> @@ -923,17 +903,14 @@ static ssize_t copy_event_to_user(struct fsnotify_group *group,
>  	 * Sanity check copy size in case get_one_event() and
>  	 * event_len sizes ever get out of sync.
>  	 */
> -	if (WARN_ON_ONCE(metadata.event_len > count))
> +	if (WARN_ON_ONCE(metadata.event_len > iov_iter_count(to)))
>  		goto out_close_fd;
>  
> -	if (copy_to_user(buf, &metadata, FAN_EVENT_METADATA_LEN))
> +	if (copy_to_iter(&metadata, FAN_EVENT_METADATA_LEN, to) !=
> +	    FAN_EVENT_METADATA_LEN)
>  		goto out_close_fd;
>  
> -	buf += FAN_EVENT_METADATA_LEN;
> -	count -= FAN_EVENT_METADATA_LEN;
> -
> -	ret = copy_info_records_to_user(event, info, info_mode, pidfd,
> -					buf, count);
> +	ret = copy_info_records_to_user(event, info, info_mode, pidfd, to);
>  	if (ret < 0)
>  		goto out_close_fd;
>  
> @@ -977,16 +954,15 @@ static __poll_t fanotify_poll(struct file *file, poll_table *wait)
>  	return ret;
>  }
>  
> -static ssize_t fanotify_read(struct file *file, char __user *buf,
> -			     size_t count, loff_t *pos)
> +static ssize_t fanotify_read(struct kiocb *iocb, struct iov_iter *to)
>  {
> +	struct file *file = iocb->ki_filp;
>  	struct fsnotify_group *group;
>  	struct fanotify_event *event;
> -	char __user *start;
> +	size_t done = 0;
>  	int ret;
>  	DEFINE_WAIT_FUNC(wait, woken_wake_function);
>  
> -	start = buf;
>  	group = file->private_data;
>  
>  	pr_debug("%s: group=%p\n", __func__, group);
> @@ -998,7 +974,7 @@ static ssize_t fanotify_read(struct file *file, char __user *buf,
>  		 * in case there are lots of available events.
>  		 */
>  		cond_resched();
> -		event = get_one_event(group, count);
> +		event = get_one_event(group, iov_iter_count(to));
>  		if (IS_ERR(event)) {
>  			ret = PTR_ERR(event);
>  			break;
> @@ -1006,21 +982,22 @@ static ssize_t fanotify_read(struct file *file, char __user *buf,
>  
>  		if (!event) {
>  			ret = -EAGAIN;
> -			if (file->f_flags & O_NONBLOCK)
> +			if (file->f_flags & O_NONBLOCK ||
> +			    iocb->ki_flags & IOCB_NOWAIT)
>  				break;
>  
>  			ret = -ERESTARTSYS;
>  			if (signal_pending(current))
>  				break;
>  
> -			if (start != buf)
> +			if (done)
>  				break;
>  
>  			wait_woken(&wait, TASK_INTERRUPTIBLE, MAX_SCHEDULE_TIMEOUT);
>  			continue;
>  		}
>  
> -		ret = copy_event_to_user(group, event, buf, count);
> +		ret = copy_event_to_user(group, event, to);
>  
>  		/*
>  		 * Permission events get queued to wait for response.  Other
> @@ -1044,40 +1021,39 @@ static ssize_t fanotify_read(struct file *file, char __user *buf,
>  		}
>  		if (ret < 0)
>  			break;
> -		buf += ret;
> -		count -= ret;
> +		done += ret;
>  	}
>  	remove_wait_queue(&group->notification_waitq, &wait);
>  
> -	if (start != buf && ret != -EFAULT)
> -		ret = buf - start;
> +	if (done && ret != -EFAULT)
> +		ret = done;
>  	return ret;
>  }
>  
> -static ssize_t fanotify_write(struct file *file, const char __user *buf, size_t count, loff_t *pos)
> +static ssize_t fanotify_write(struct kiocb *iocb, struct iov_iter *from)
>  {
>  	struct fanotify_response response;
>  	struct fsnotify_group *group;
> +	size_t count = iov_iter_count(from);
>  	int ret;
> -	const char __user *info_buf = buf + sizeof(struct fanotify_response);
>  	size_t info_len;
>  
>  	if (!IS_ENABLED(CONFIG_FANOTIFY_ACCESS_PERMISSIONS))
>  		return -EINVAL;
>  
> -	group = file->private_data;
> +	group = iocb->ki_filp->private_data;
>  
>  	pr_debug("%s: group=%p count=%zu\n", __func__, group, count);
>  
>  	if (count < sizeof(response))
>  		return -EINVAL;
>  
> -	if (copy_from_user(&response, buf, sizeof(response)))
> +	if (!copy_from_iter_full(&response, sizeof(response), from))
>  		return -EFAULT;
>  
>  	info_len = count - sizeof(response);
>  
> -	ret = process_access_response(group, &response, info_buf, info_len);
> +	ret = process_access_response(group, &response, from, info_len);
>  	if (ret < 0)
>  		count = ret;
>  	else
> @@ -1174,8 +1150,8 @@ static long fanotify_ioctl(struct file *file, unsigned int cmd, unsigned long ar
>  static const struct file_operations fanotify_fops = {
>  	.show_fdinfo	= fanotify_show_fdinfo,
>  	.poll		= fanotify_poll,
> -	.read		= fanotify_read,
> -	.write		= fanotify_write,
> +	.read_iter	= fanotify_read,
> +	.write_iter	= fanotify_write,
>  	.fasync		= NULL,
>  	.release	= fanotify_release,
>  	.unlocked_ioctl	= fanotify_ioctl,
> @@ -1727,7 +1703,8 @@ SYSCALL_DEFINE2(fanotify_init, unsigned int, flags, unsigned int, event_f_flags)
>  
>  	fd = FD_ADD(f_flags,
>  		    anon_inode_getfile_fmode("[fanotify]", &fanotify_fops,
> -					     group, f_flags, FMODE_NONOTIFY));
> +					     group, f_flags,
> +					     FMODE_NONOTIFY | FMODE_NOWAIT));
>  	if (fd >= 0)
>  		retain_and_null_ptr(group);
>  	return fd;
> 
> -- 
> 2.55.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
