Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526199;
	b=Wy9lTxek++Q0EZk3YJN761kbRTo0O5pdpty6AX0G7sacaDA/l+qznA+Qs+krmYFJgolH
	 tt9++Lg+m6isIPMWUotaRoFfIvl7Kxt5AKXErTSTeMtuaZCIDrt1L4fYdW9CcAvUXrDjA
	 OGbHzvMOEhVkNkstyxJ8SaQ4PlUveWitnKfSpajdYhKuhPf+vTn91A4I7fc5ZPy/YCWyB
	 YUc8jue3+mhQyOwjc38nfo/FPVvYBz18kdFBREA9IaqxMDhmOlWHlZCAg26dad2bUAjig
	 /qjgkEIMaQGP4Cwrv1DToK9CTssryaivee2dMOakaSDSlwL6gTZ3aiEQpAsKjGyzhnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526199;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=Q2RyPpeS+a+9gtzH0sLggfVNF++h9gvKYe0ECkEvVHc=;
	b=bDXpgxx30guhrHk2ru4VsAzyF8nOFPjmvlUTkc80NCq3U+Wsftv5OfM3O9HrCNxf9drm
	 d9XwWVIUunkpqziKRnZQYMMMqKPYjRtbbxJ/RfRMNmrXKF1etLYMJrauJADMffSgTvJsW
	 bUStn6VhRfGoxkFLtR+RYtvADKck1JBAlg25c/jGaHOEHnjLFgPKY0MHqNgJwVEb49NmL
	 PJzORIjHBiV/tKRKBX22Nx9aaHsE4zj//tkCpPfnfnlLRyZYb6z6WVXWCmVbAbkUMi1h0
	 +es7uS3thqeq/JxvL0RTwSAxtRBRI5OlHh1O+MIKV0gq1VJ5C89QIDRTasTCkb51S+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cpEJB8Y9;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ym8+61ND;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cpEJB8Y9;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ym8+61ND;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE60606A31D;
	Thu, 17 Dec 2026 16:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cpEJB8Y9;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ym8+61ND;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cpEJB8Y9;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ym8+61ND
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5C06B22470;
	Thu, 17 Dec 2026 16:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797526194; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Q2RyPpeS+a+9gtzH0sLggfVNF++h9gvKYe0ECkEvVHc=;
	b=cpEJB8Y9DjjjkKBvVUkbGavTyGd6QPcLN5eBYCJP6EssZTp59/WRRDGH6t73hniXnZPvVg
	BrvtDhzzR+Ley5dkNV1sbXqZYZe1ALFdSYqCJivTk8Zlhu2S5lfVafrDIUEvPv8RjlgbUh
	U28GYGzoRW+9LaOw+KGLWoGvYchbRhw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797526194;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Q2RyPpeS+a+9gtzH0sLggfVNF++h9gvKYe0ECkEvVHc=;
	b=ym8+61ND4mkT2RC0IUcBzyCRQshs45YtiKC9W7XoC+cchU7rY1ljjKoFbfZPO+CXIxPEZH
	v9nhtx+/FPTF5zCg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=cpEJB8Y9;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=ym8+61ND
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797526194; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Q2RyPpeS+a+9gtzH0sLggfVNF++h9gvKYe0ECkEvVHc=;
	b=cpEJB8Y9DjjjkKBvVUkbGavTyGd6QPcLN5eBYCJP6EssZTp59/WRRDGH6t73hniXnZPvVg
	BrvtDhzzR+Ley5dkNV1sbXqZYZe1ALFdSYqCJivTk8Zlhu2S5lfVafrDIUEvPv8RjlgbUh
	U28GYGzoRW+9LaOw+KGLWoGvYchbRhw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797526194;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Q2RyPpeS+a+9gtzH0sLggfVNF++h9gvKYe0ECkEvVHc=;
	b=ym8+61ND4mkT2RC0IUcBzyCRQshs45YtiKC9W7XoC+cchU7rY1ljjKoFbfZPO+CXIxPEZH
	v9nhtx+/FPTF5zCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 18FAA1348F;
	Thu, 17 Dec 2026 16:49:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lKLAOrESJGtQKwAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 16:49:54 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9EA3C1909AE; Thu, 17 Dec 2026 17:49:53 +0100 (CET)
Date: Thu, 17 Dec 2026 17:49:53 +0100
From: Jan Kara <jack@suse.cz>
To: Matteo Croce <technoboy85@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>, Jan Kara <jack@suse.cz>, 
	Paul Eggert <eggert@cs.ucla.edu>, Jens Axboe <axboe@kernel.dk>, Benjamin LaHaise <bcrl@kvack.org>, 
	linux-aio@kvack.org, io-uring@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
Message-ID: <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
References: <20261216165236.49641-1-technoboy85@gmail.com>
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
In-Reply-To: <20261216165236.49641-1-technoboy85@gmail.com>
X-Rspamd-Queue-Id: 5C06B22470
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_TO(0.00)[gmail.com];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,kernel.org,zeniv.linux.org.uk,gmail.com,suse.cz,cs.ucla.edu,kernel.dk,kvack.org];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,gnu.org:url]
X-Spam-Level: 
X-Spam-Score: -13.01

On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> rw_verify_area() fails with -EINVAL any read or write where
> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> Such a request should not fail: a read should return the bytes that
> are there up to the maximum offset, or 0 at end of file, and a write
> should write what fits and return a short count.
> 
> This breaks ordinary programs that read a file up to an end at or near
> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> the last block, where it should get a short read, and cat fails where
> it should get end of file:
> 
>   $ truncate -s $((2**63 - 1)) hugefile
>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
>   dd: error reading 'hugefile': Invalid argument
>   1+0 records in
>   1+0 records out
>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> 
>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
>   cat: -: Invalid argument

Err, guys, is there a *real* usecase for this? It's hard to imagine some
application just for fun accesses a file close to 2^64 boundary, has larger
length and expects things to work... I understand that theoretically things
should be working like what you write but IMHO it complicates the code for
no practical benefit and only opens avenue for bugs where the shortening
will surprise some other code in the kernel.

								Honza
> 
> The same happens on a 100-byte file:
> 
>   preadv2(fd, 200 bytes, pos = LLONG_MAX - 50) = -1 EINVAL
>   preadv2(fd,  50 bytes, pos = LLONG_MAX - 50) = 0
> 
> With a large count, the range crosses LLONG_MAX even far from it:
> splice() of a 20 MB file with a count of 0x7FFFFFFFFF000000 fails once
> the position reaches 16 MB. sendfile(), aio and io_uring fail in the
> same way as read() and splice().
> 
> Files with FOP_UNSIGNED_OFFSET, such as /dev/mem and /proc/pid/mem,
> have the same problem at U64_MAX, their maximum offset: a read or
> write that starts below U64_MAX but would end past it fails with
> -EOVERFLOW.
> 
> Add rw_clamp_count(), which shortens the count so that the range ends
> at the maximum offset, LLONG_MAX or U64_MAX for files with
> FOP_UNSIGNED_OFFSET, and call it before rw_verify_area() in the read
> and write paths of the VFS, splice, aio and io_uring. Where the I/O is
> described by an iov_iter, truncate the iterator. This is what
> filemap_read() already does for s_maxbytes. In io_uring, also save the
> iterator state again after truncating it, so that the short read retry
> loop does not restore the full length.
> 
> A read that starts at the maximum offset returns 0. A write that starts
> there cannot transfer anything and still fails in rw_verify_area(), as
> do negative positions on files without FOP_UNSIGNED_OFFSET and counts
> above SSIZE_MAX. For files with FOP_UNSIGNED_OFFSET, the file's own
> read and write methods still decide how much of the shortened range
> they can actually transfer.
> 
> rw_verify_area() keeps its check, so callers that are not converted
> behave as before. copy_file_range() already clamps the range in
> generic_copy_file_checks() and is not changed.
> 
> Reported-by: Ding Feng <dingf3ng@gmail.com>
> Closes: https://lore.kernel.org/linux-fsdevel/20261120051457.47753-1-dingf3ng@gmail.com/
> Suggested-by: Paul Eggert <eggert@cs.ucla.edu>
> Link: https://lists.gnu.org/archive/html/coreutils/2025-12/msg00097.html
> Link: https://lore.kernel.org/linux-fsdevel/20251219125250.65245-1-teknoraver@meta.com/
> Tested-by: Ding Feng <dingf3ng@gmail.com>
> Signed-off-by: Matteo Croce <technoboy85@gmail.com>
> ---
> v3: rebase against vfs/vfs.all
> 
> v2:
> - Also shorten I/O on files with FOP_UNSIGNED_OFFSET, so that the range
>   ends at U64_MAX (Paul Eggert).
> - Fix readv() and writev() returning the requested length instead of 0
>   when the count is shortened to zero.
> - Commit message: fix the cat reproducer, add the splice() case.
> 
> v1: https://lore.kernel.org/linux-fsdevel/20261120184225.257554-1-technoboy85@gmail.com/
> 
>  fs/aio.c           |  4 ++++
>  fs/read_write.c    | 26 ++++++++++++++++++++++++--
>  fs/splice.c        |  3 +++
>  include/linux/fs.h | 45 +++++++++++++++++++++++++++++++++++++++++++++
>  io_uring/rw.c      | 16 ++++++++++++++++
>  5 files changed, 92 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/aio.c b/fs/aio.c
> index 90de03393c0d..43955e3799f8 100644
> --- a/fs/aio.c
> +++ b/fs/aio.c
> @@ -1666,6 +1666,8 @@ static int aio_read(struct kiocb *req, const struct iocb *iocb,
>  	ret = aio_setup_rw(ITER_DEST, iocb, &iovec, vectored, compat, &iter);
>  	if (ret < 0)
>  		return ret;
> +	iov_iter_truncate(&iter, rw_clamp_count(READ, file, &req->ki_pos,
> +						iov_iter_count(&iter)));
>  	ret = rw_verify_area(READ, file, &req->ki_pos, iov_iter_count(&iter));
>  	if (!ret)
>  		aio_rw_done(req, file->f_op->read_iter(req, &iter));
> @@ -1694,6 +1696,8 @@ static int aio_write(struct kiocb *req, const struct iocb *iocb,
>  	ret = aio_setup_rw(ITER_SOURCE, iocb, &iovec, vectored, compat, &iter);
>  	if (ret < 0)
>  		return ret;
> +	iov_iter_truncate(&iter, rw_clamp_count(WRITE, file, &req->ki_pos,
> +						iov_iter_count(&iter)));
>  	ret = rw_verify_area(WRITE, file, &req->ki_pos, iov_iter_count(&iter));
>  	if (!ret) {
>  		if (S_ISREG(file_inode(file)->i_mode))
> diff --git a/fs/read_write.c b/fs/read_write.c
> index d981e6bc6ee4..e14bf733774d 100644
> --- a/fs/read_write.c
> +++ b/fs/read_write.c
> @@ -529,6 +529,7 @@ ssize_t kernel_read(struct file *file, void *buf, size_t count, loff_t *pos)
>  {
>  	ssize_t ret;
>  
> +	count = rw_clamp_count(READ, file, pos, count);
>  	ret = rw_verify_area(READ, file, pos, count);
>  	if (ret)
>  		return ret;
> @@ -547,6 +548,7 @@ ssize_t vfs_read(struct file *file, char __user *buf, size_t count, loff_t *pos)
>  	if (unlikely(!access_ok(buf, count)))
>  		return -EFAULT;
>  
> +	count = rw_clamp_count(READ, file, pos, count);
>  	ret = rw_verify_area(READ, file, pos, count);
>  	if (ret)
>  		return ret;
> @@ -638,6 +640,7 @@ ssize_t kernel_write(struct file *file, const void *buf, size_t count,
>  {
>  	ssize_t ret;
>  
> +	count = rw_clamp_count(WRITE, file, pos, count);
>  	ret = rw_verify_area(WRITE, file, pos, count);
>  	if (ret)
>  		return ret;
> @@ -660,6 +663,7 @@ ssize_t vfs_write(struct file *file, const char __user *buf, size_t count, loff_
>  	if (unlikely(!access_ok(buf, count)))
>  		return -EFAULT;
>  
> +	count = rw_clamp_count(WRITE, file, pos, count);
>  	ret = rw_verify_area(WRITE, file, pos, count);
>  	if (ret)
>  		return ret;
> @@ -917,6 +921,8 @@ ssize_t vfs_iocb_iter_read(struct file *file, struct kiocb *iocb,
>  	if (!(file->f_mode & FMODE_CAN_READ))
>  		return -EINVAL;
>  
> +	iov_iter_truncate(iter, rw_clamp_count(READ, file, &iocb->ki_pos,
> +					       iov_iter_count(iter)));
>  	tot_len = iov_iter_count(iter);
>  	if (!tot_len)
>  		goto out;
> @@ -945,6 +951,8 @@ ssize_t vfs_iter_read(struct file *file, struct iov_iter *iter, loff_t *ppos,
>  	if (!(file->f_mode & FMODE_CAN_READ))
>  		return -EINVAL;
>  
> +	iov_iter_truncate(iter, rw_clamp_count(READ, file, ppos,
> +					       iov_iter_count(iter)));
>  	tot_len = iov_iter_count(iter);
>  	if (!tot_len)
>  		goto out;
> @@ -977,6 +985,8 @@ ssize_t vfs_iocb_iter_write(struct file *file, struct kiocb *iocb,
>  	if (!(file->f_mode & FMODE_CAN_WRITE))
>  		return -EINVAL;
>  
> +	iov_iter_truncate(iter, rw_clamp_count(WRITE, file, &iocb->ki_pos,
> +					       iov_iter_count(iter)));
>  	tot_len = iov_iter_count(iter);
>  	if (!tot_len)
>  		return 0;
> @@ -1005,6 +1015,8 @@ ssize_t vfs_iter_write(struct file *file, struct iov_iter *iter, loff_t *ppos,
>  	if (!file->f_op->write_iter)
>  		return -EINVAL;
>  
> +	iov_iter_truncate(iter, rw_clamp_count(WRITE, file, ppos,
> +					       iov_iter_count(iter)));
>  	tot_len = iov_iter_count(iter);
>  	if (!tot_len)
>  		return 0;
> @@ -1042,9 +1054,13 @@ static ssize_t vfs_readv(struct file *file, const struct iovec __user *vec,
>  	if (ret < 0)
>  		return ret;
>  
> +	iov_iter_truncate(&iter, rw_clamp_count(READ, file, pos,
> +						iov_iter_count(&iter)));
>  	tot_len = iov_iter_count(&iter);
> -	if (!tot_len)
> +	if (!tot_len) {
> +		ret = 0;
>  		goto out;
> +	}
>  
>  	ret = rw_verify_area(READ, file, pos, tot_len);
>  	if (ret < 0)
> @@ -1080,9 +1096,13 @@ static ssize_t vfs_writev(struct file *file, const struct iovec __user *vec,
>  	if (ret < 0)
>  		return ret;
>  
> +	iov_iter_truncate(&iter, rw_clamp_count(WRITE, file, pos,
> +						iov_iter_count(&iter)));
>  	tot_len = iov_iter_count(&iter);
> -	if (!tot_len)
> +	if (!tot_len) {
> +		ret = 0;
>  		goto out;
> +	}
>  
>  	ret = rw_verify_area(WRITE, file, pos, tot_len);
>  	if (ret < 0)
> @@ -1361,6 +1381,7 @@ static ssize_t do_sendfile(int out_fd, int in_fd, loff_t *ppos,
>  		if (!(fd_file(in)->f_mode & FMODE_PREAD))
>  			return -ESPIPE;
>  	}
> +	count = rw_clamp_count(READ, fd_file(in), &pos, count);
>  	retval = rw_verify_area(READ, fd_file(in), &pos, count);
>  	if (retval < 0)
>  		return retval;
> @@ -1403,6 +1424,7 @@ static ssize_t do_sendfile(int out_fd, int in_fd, loff_t *ppos,
>  #endif
>  	opipe = get_pipe_info(fd_file(out), true);
>  	if (!opipe) {
> +		count = rw_clamp_count(WRITE, fd_file(out), &out_pos, count);
>  		retval = rw_verify_area(WRITE, fd_file(out), &out_pos, count);
>  		if (retval < 0)
>  			return retval;
> diff --git a/fs/splice.c b/fs/splice.c
> index 0246cb55afb5..6a2c494b8961 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c
> @@ -929,6 +929,7 @@ ssize_t vfs_splice_read(struct file *in, loff_t *ppos,
>  {
>  	ssize_t ret;
>  
> +	len = rw_clamp_count(READ, in, ppos, len);
>  	ret = rw_verify_area(READ, in, ppos, len);
>  	if (unlikely(ret < 0))
>  		return ret;
> @@ -1302,6 +1303,7 @@ ssize_t do_splice(struct file *in, loff_t *off_in, struct file *out,
>  		if (unlikely(out->f_flags & O_APPEND))
>  			return -EINVAL;
>  
> +		len = rw_clamp_count(WRITE, out, &offset, len);
>  		ret = rw_verify_area(WRITE, out, &offset, len);
>  		if (unlikely(ret < 0))
>  			return ret;
> @@ -1328,6 +1330,7 @@ ssize_t do_splice(struct file *in, loff_t *off_in, struct file *out,
>  			offset = in->f_pos;
>  		}
>  
> +		len = rw_clamp_count(READ, in, &offset, len);
>  		ret = rw_verify_area(READ, in, &offset, len);
>  		if (unlikely(ret < 0))
>  			return ret;
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 0b638cb096e5..4015a21e915c 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -3243,6 +3243,51 @@ extern loff_t fixed_size_llseek(struct file *file, loff_t offset,
>  extern loff_t no_seek_end_llseek_size(struct file *, loff_t, int, loff_t);
>  extern loff_t no_seek_end_llseek(struct file *, loff_t, int);
>  int rw_verify_area(int, struct file *, const loff_t *, size_t);
> +
> +/**
> + * rw_clamp_count - shorten an I/O so it does not extend past the maximum offset
> + * @read_write:	READ or WRITE
> + * @file:	file the I/O is done on
> + * @ppos:	file position of the I/O, or NULL for stream files
> + * @count:	number of bytes requested
> + *
> + * A read or write that starts at a valid file position but would end past
> + * the maximum file offset should transfer the bytes up to that offset and
> + * return a short count, rather than fail.  rw_verify_area() rejects such a
> + * range, so callers clamp @count with this helper before verifying it.
> + *
> + * The maximum offset is LLONG_MAX, or U64_MAX for files with
> + * FOP_UNSIGNED_OFFSET, whose positions are unsigned.
> + *
> + * Out-of-range positions and counts are left alone so that
> + * rw_verify_area() still rejects them.  So is a write starting at the
> + * maximum offset, which cannot transfer anything.  A read starting there
> + * is clamped to zero bytes and reports end of file.
> + *
> + * Return: the possibly shortened count.
> + */
> +static inline size_t rw_clamp_count(int read_write, struct file *file,
> +				    const loff_t *ppos, size_t count)
> +{
> +	u64 pos, max = LLONG_MAX;
> +
> +	if (!ppos || unlikely((ssize_t)count < 0))
> +		return count;
> +
> +	pos = *ppos;
> +	if (unlikely(file->f_op->fop_flags & FOP_UNSIGNED_OFFSET))
> +		max = U64_MAX;
> +	else if (unlikely(*ppos < 0))
> +		return count;
> +
> +	if (likely(count <= max - pos))
> +		return count;
> +	if (read_write == WRITE && pos == max)
> +		return count;
> +
> +	return max - pos;
> +}
> +
>  extern int generic_file_open(struct inode * inode, struct file * filp);
>  extern int nonseekable_open(struct inode * inode, struct file * filp);
>  extern int stream_open(struct inode * inode, struct file * filp);
> diff --git a/io_uring/rw.c b/io_uring/rw.c
> index fc6de4e25ceb..f3a3c31e3686 100644
> --- a/io_uring/rw.c
> +++ b/io_uring/rw.c
> @@ -905,6 +905,7 @@ static int __io_read(struct io_kiocb *req, struct io_br_sel *sel,
>  	struct io_async_rw *io = req->async_data;
>  	struct kiocb *kiocb = &rw->kiocb;
>  	ssize_t ret;
> +	size_t count;
>  	loff_t *ppos;
>  
>  	if (req->flags & REQ_F_IMPORT_BUFFER) {
> @@ -933,6 +934,13 @@ static int __io_read(struct io_kiocb *req, struct io_br_sel *sel,
>  
>  	ppos = io_kiocb_update_pos(req);
>  
> +	count = rw_clamp_count(READ, req->file, ppos, req->cqe.res);
> +	if (unlikely(count != req->cqe.res)) {
> +		iov_iter_truncate(&io->iter, count);
> +		iov_iter_save_state(&io->iter, &io->iter_state);
> +		req->cqe.res = count;
> +	}
> +
>  	ret = rw_verify_area(READ, req->file, ppos, req->cqe.res);
>  	if (unlikely(ret))
>  		return ret;
> @@ -1114,6 +1122,7 @@ int io_write(struct io_kiocb *req, unsigned int issue_flags)
>  	struct io_async_rw *io = req->async_data;
>  	struct kiocb *kiocb = &rw->kiocb;
>  	ssize_t ret, ret2;
> +	size_t count;
>  	loff_t *ppos;
>  
>  	if (req->flags & REQ_F_IMPORT_BUFFER) {
> @@ -1146,6 +1155,13 @@ int io_write(struct io_kiocb *req, unsigned int issue_flags)
>  
>  	ppos = io_kiocb_update_pos(req);
>  
> +	count = rw_clamp_count(WRITE, req->file, ppos, req->cqe.res);
> +	if (unlikely(count != req->cqe.res)) {
> +		iov_iter_truncate(&io->iter, count);
> +		iov_iter_save_state(&io->iter, &io->iter_state);
> +		req->cqe.res = count;
> +	}
> +
>  	ret = rw_verify_area(WRITE, req->file, ppos, req->cqe.res);
>  	if (unlikely(ret))
>  		return ret;
> 
> base-commit: 534b41ecc78558cd4c5bd32b4f92f8ba20666eae
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
