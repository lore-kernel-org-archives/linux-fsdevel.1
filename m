Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157198;
	b=WRYs0BG2n984BYyEocI8N2wGth8UApkAKWFnI5J3bemP/epoqAw/bua7+CyZT+xQW4et
	 pacv3XCj5QIu65nP0hx63cmheP5wK9/Xr4LxBtjdUa3xDnHbJKHICG2ZLN+9w0YnP4Ocb
	 1JFL0MAYzwpQ/mwYkvuX7hXZjnYzG7FUzjELDI00VnBt9vsYKKPVsMRgjfoYnRezqchuh
	 2OQXMPg9nnAnAt8HPUa0Y/i335n8T1YhzTvYEW6k3Bd8TV85FUXc8fmCx3nbxvRkA5rqr
	 XgnD/sqoEyQ//jUL2zUJbLnD65e22+PJ/gyZq9ILWjO+VQLaBFpVKcuG6uLbIHVX5Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157198;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yqxP0fm2v9gyOhH0TNTDoTvex05kIHs11OTF5buEPgs=;
	b=rJ9B79KCT1cmxThBcIXRnaFRks85+SFyeGAWi4PRb6lW7fDOpdfQfJqgawi+fBrtmF2R
	 Szn9T2gTrer9iqJFPtDsANwJebcBts6ydpn6vpoRrSUveezXtVh8+B7D5C3b//ma9Lg03
	 NSLuPQmsS+DFnSuzZFgHnGaxBTrz4Qpu9H+azhRnm9e6iELz8b7gePzkiZfOTren9ZTwh
	 gR9q50HjHhd+uHKPemR/J/jkFoImcCcgBmHDypbJp4z8Y+EdUepGG/C1pVuTDXYMYCMha
	 RiiKx+mqnROyWSzgGQfza0Hw07km8EgqmlbTRPaKJsToD3BLmV3Och4Yh4sEouXak8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=OCF2vsdF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TSg72v1r;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BBA606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 00:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=OCF2vsdF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TSg72v1r
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 296277A010E
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 19:06:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 24 Dec 2026 19:06:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1798157195;
	 x=1798243595; bh=yqxP0fm2v9gyOhH0TNTDoTvex05kIHs11OTF5buEPgs=; b=
	OCF2vsdFVGdnDX3iXy1Dcy0Z2evPm7X0zLF8LPhlR8ouIpqBqotBlTRJzukffJ0a
	Lnj8/AYOz1ZjQNpgOBF77iS7Oiic8QmhDhExZgwulExAGtn7Pwjdp4HCoBv9REe6
	+EqfsGmwEjfiSkkGsJWPwV0hZkg70qkyTJh6tf5ZRmx5gY2e1PtDoJlZ7xi5viLG
	hQPkhgyybPfMB/NbkozcATm5UywYbCQTlczSpkRVwarY3+SBBavtHoXCivmSEkYC
	B+FqIVqtiTCkXWbVgYcWGJ4ncLAoHm639KXu5eyv/Km4WeMmwgKWZZt6HdsCsa0Q
	fErmS6RHjy6d9UgIz3fQ2A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798157195; x=
	1798243595; bh=yqxP0fm2v9gyOhH0TNTDoTvex05kIHs11OTF5buEPgs=; b=T
	Sg72v1r04/prdYdPGW2XKy0tYlIU5BJ1FN9qskNaByWaYjySuv+PZ0ADWZytWpNC
	d/+QtFZwcMRCrWKF07yOFaUdf50IGHjQ4eq80dXcOTOv2J4tcYivZyTqJi1n01W4
	qZSQA/rUbowAsWaBhManygSiFvZuEEW7Z5arRVePYqL3hhiPglEupnUHIlohYoGH
	vsWoNCeramuIrIa/26lD3Mv1O9Xqv9dEp3OPKDPPWyG+sntXyjdhxPjSzyz9uGiA
	CFGAlU1qf+xZJFQp4KMQBQElErDi+qGoSfYEoSIXLhvMHJutMnScz5llVToRUQGA
	kt8jlKf8HAQBNAMLAMv9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798157195; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:l+WaYHxbSuh0Z0W5BqcPvHdJQnujSg030hNTMaTDR70eOre
	ZLDtjdnFXe3IIVD0o+W2jlvgkkm6aC2iAFx+0efcA6iXhBqhw7yEJAlKs8JaKr9V
	nTSFKv7N6XddSfpRi1afJSqfK8ur61f4W/y3gEtZhkN4OpJ2z5roPYl+ttt09W7T
	SAt5rWMjsxvMmkNUvWdP2D3msjm55QRv/gUK+0Dw5ZfH3YW2Sp6CjSj7jHWrSiyu
	BUJkYb5kTtI4v0ljjQXWTGWQJwX7Pnx3v3k37FW7r61Zf58JezNzPwTiYtxvyBoq
	Hlc+ZG/aRmd/CxrEwFRAL3SmeHZtFByfLd3FHHQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:i+B/d9lz5FyxQq7XiY2nCDqFs+vw2yuM/CsAUc88T88=:maAEk4GGgn0JXob62P/oBjFq5G+rfSJz9Ty9o41XwQ0=;
X-ME-Sender: <xms:irMta9oGeYkXl1JYy8IiOmcF3ulRGIMBsIiuWNi8G5dhwXBqrAJLtg>
    <xme:irMta482lYVdpcIYczj_uZuUPy1B_sx4_hW6s8gynaF7Nu7L63LGQeLuetkpaJv5F
    e4YWbC73KsgYwh2ayRs2vucvzTijxrTRlmumeW9FmUgJBRJs8-K4KQ>
X-ME-Received: <xmr:irMtaxeE1qPH7tizUTPmssIiZO2RHQGKX5E-8WpyN2AJunf5ijhT9qXRvMUble9DL2BgBntQooAdxF-SzqG2UMJqjWYFYIZabbYOFKNHJzTcftzAcQ>
X-ME-Proxy-Cause: dmFkZTFo+iU62ShjFsVZRryvLCzrRaymgHZcFoAZOVhRUYXQZiseInnkYRGiCz8eaik/8K
    B9OJeJx/hlZZ1Pcra+NH8AY/h2YGQn6DQSJk3nBM7wo/DhGLhBCIrSwAqOuIpKEOwV/Iei
    COBypT//PL/UD1/ITwboMEpQwauvhQ11yQhYElAVp4CLIT6PhUvZYHhjS6+04yKykF0fcX
    lcYD05kPNElv8CvTBe3HANVvx9yfyP/Mhj0XQTgLyR/NdmKr4AYwWPD6zYOPDwjD3FcfEt
    fPht9StHeZFNVrFIWsQy8gvsy8IGs/SNKQNS74zv8PsMH3VhNimW1mO70H6nkfk+zuV2CR
    Hobk1p9Cp3Nh0duUOSwa8pxxKKzcqw+04WcAc7DBoewu2MGvVO3tNvHT2z4ofclYI2oZ7H
    Zhgk92WklVu58Chxx4tSEuhcFlZxJg0GIYIiqc3jXt2XHgjyPkfqaBJsS6vD45X0/xDUs6
    ZstJnBiN5PO5gCImuhnQF/01GM3CRix7OIOOaJKZhZS5xuVcEXxkt/cdRNMcNqx4xEtRn3
    80xjYMGXKvVWcGrEdDd3WAPl2G1VwZbbdkiqmawnW7L456Tf+CAFBm8d2XJHZMbN7E1h5b
    LpoxQYm3f71po2iKn/16cCrjFZubMxSb6losVa+jOY0H6ZhLaQRp0rJRNzTg
X-ME-Proxy: <xmx:irMta6IGZ8MDXbYEefZMJr9cLchjFRywamfCK8KnjmuWUFssYlgoCw>
    <xmx:irMta5jVM2o6-xr-XsnUcia3D_jQd7tI_RFlzBffLohbIJklbFTxbQ>
    <xmx:irMtawSG5oCGHB19GbNnhIo6tPM6InLMET6GbXh64ZRICafr6U1TEA>
    <xmx:irMta7WDgu2avRslyn-UDJp86p6-Wk88UrFhiVgWkNjpZa-wpn4BgQ>
    <xmx:i7Mta_srvbVlsYI40-am36Teq8V6ww8FSBNBTaQCE7Uc8Y4Ji06Vaail>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 19:06:33 -0500 (EST)
Message-ID: <65af647a-3689-4d60-aedf-775b1e96e699@bsbernd.com>
Date: Fri, 25 Dec 2026 01:06:32 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] fuse: take i_rwsem in buffered reads to exclude
 truncate
To: Daniel Rubinstein <drrubins@amazon.com>,
 Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 Jimmy Zuber <jamz@amazon.com>, Joanne Koong <joannelkoong@gmail.com>
References: <20261223161858.38661-1-drrubins@amazon.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261223161858.38661-1-drrubins@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/23/26 17:18, Daniel Rubinstein wrote:
> This change causes buffered reads to take i_rwsem, a per-inode lock that
> is held during a truncate.
> 
> Today, buffered reads do not take i_rwsem, so a read can run while a
> truncate is in progress. If the truncate decreases the file size
> ("truncate down"), the server may shorten the file before it answers the
> read, while the kernel is still waiting for the truncate's reply. The
> read can then return zeroes past the new end of the file.
> 
> This happens because a read returns data up to i_size (the kernel's copy
> of the file size). A truncate() or ftruncate() call sends the server a
> FUSE_SETATTR request with the new size, and the kernel updates i_size
> only after the server replies to it. So if the read gets the reply to
> its FUSE_READ request and looks at i_size before the truncating thread
> has updated it, i_size is still the pre-truncate size, and the read is
> padded with zeroes up to that size. This can happen even if the server
> sends the FUSE_SETATTR reply first.
> 
> The zeroes come from the kernel. It copies the FUSE_READ reply into
> pages in the page cache. When the reply is short (fewer bytes than the
> read asked for), it fills the rest of those pages with zeroes.
> 
> Normally a short reply also lowers i_size, because it shows that the
> file ends at an earlier offset. That does not happen here, because the
> truncating thread sets the FUSE_I_SIZE_UNSTABLE flag before it sends the
> FUSE_SETATTR, and clears it only after it has processed the reply. While
> the flag is set, a short reply does not lower i_size.
> 
> This change fixes this race between a read and a truncate down. A
> truncate that increases the file size ("truncate up") does not have this
> problem.
> 
> With this change, reads take i_rwsem as a shared lock, so they can still
> run in parallel with each other. Truncates take it as an exclusive lock,
> so a read and a truncate of the same file no longer run at the same
> time.
> 
> A read now also waits while another operation on the same file holds
> i_rwsem exclusively, such as a write, fsync, fallocate or another
> setattr, and those operations wait for reads in progress. A read with
> IOCB_NOWAIT set does not wait: it returns -EAGAIN if it cannot take
> i_rwsem at once.
> 
> With FUSE_ATOMIC_O_TRUNC, an open with O_TRUNC truncates the file in
> its FUSE_OPEN. A read racing that open can also return zeroes when the
> short reply cannot lower i_size, for example with writeback_cache or
> when the attributes were updated after the FUSE_READ was sent.
> fuse_open() held i_rwsem across such an open only with writeback_cache
> or virtiofs DAX. It now always does.
> 
> Reads take i_rwsem in fuse_cache_read_iter() and fuse_splice_read(), so
> an O_DIRECT read on a file opened without FOPEN_DIRECT_IO now reaches
> fuse_do_direct_io() holding i_rwsem shared, and cannot take it
> exclusively. Where fuse_do_direct_io() used to take i_rwsem and call
> fuse_sync_writes() when filemap_range_has_writeback() is true for a
> read's range, it now calls filemap_fdatawait_range_keep_errors() on that
> range instead.
> 
> This change does not cover reads through mmap() (page faults), which do
> not take i_rwsem. It also does not cover an O_CREAT|O_TRUNC open sent
> as FUSE_CREATE, when the server truncates an existing file while
> handling it.
> 
> This patch was drafted with an AI coding assistant.

Hmm, yeah, I see this from the hard to read commit message ;) 

How Also AI generated, but after pointing out that I cannot read it
and want to see the races and with a dozen rules in place

fuse: take i_rwsem in cached reads to exclude truncate

A read() racing with a truncate that shrinks the file can return zeroes
past the new end of the file. Example with a file of 8192 bytes:

CPU0                                CPU1
ftruncate(6000)
  set FUSE_I_SIZE_UNSTABLE
  send FUSE_SETATTR
    server shortens the file
                                    read(0, 8192)
                                      FUSE_READ returns 6000 bytes
                                      zero-fill 6000-8191
                                      FUSE_I_SIZE_UNSTABLE is set:
                                        i_size stays 8192
                                      return 8192 bytes
  i_size = 6000

An open with O_TRUNC has the same race if FUSE_OPEN truncates the file:

CPU0                                CPU1
                                    read(0, 8192)
                                      send FUSE_READ
stat()
  update fi->attr_version
open(O_TRUNC)
  send FUSE_OPEN
    server truncates the file
                                      FUSE_READ returns 0 bytes
                                      zero-fill 0-8191
                                      fi->attr_version is newer:
                                        i_size stays 8192
                                      return 8192 bytes
  i_size = 0

Take i_rwsem shared in fuse_cache_read_iter() and fuse_splice_read(),
and always hold it exclusively in fuse_open() for such an open.

fuse_do_direct_io() can now be called with i_rwsem held shared, and
taking it exclusively for a read would deadlock. Wait for writeback of
the read range instead.

mmap() page faults and O_CREAT|O_TRUNC opens sent as FUSE_CREATE are
not fixed.


> 
> Fixes: 06a7c3c27814 ("fuse: hotfix truncate_pagecache() issue")
> Fixes: 6ff958edbf39 ("fuse: add atomic open+truncate support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daniel Rubinstein <drrubins@amazon.com>
> ---
> I tested this on User Mode Linux with lockdep enabled. lockdep reported
> no warnings. For each test I used a minimal single-threaded FUSE server
> that keeps the file in memory.
> 
> To reproduce the race, I ran truncate downs on a file, and in parallel
> read the end of that same file. The server for this test applied each
> truncate at once but held its FUSE_SETATTR reply until just before the
> next read's reply (at most 200 ms). Without this change, about 1 in 6
> reads returned unexpected zeroes at the end of the file. After I applied
> this change, no read returned zeroes.
> 
> For performance, I used a kernel built without lockdep and a server that
> answered every request as soon as it arrived (no waiting for the
> FUSE_SETATTR reply). With one thread calling ftruncate() to the file's
> current size in a loop and another thread reading random chunks of the
> same file in a loop, we went from around 6,000 to 2,000 reads per
> second. Without concurrent truncates, the same read workload showed no
> measurable performance change.
> 
> I also tried a fix without a lock: when a short FUSE_READ reply cannot
> lower i_size, send the read again. That also fixed reads through mmap(),
> and only a read that got such a reply had to wait. But it needs a limit
> on the retries, and a truncate that took longer than the limit still
> returned zeroes. It also needs a change in fs/iomap. I can post it if
> you prefer that direction.

It could actually retry the read once for FUSE_I_SIZE_UNSTABLE or
read end > i_size? I don't think we can do anything about splice, 
so that would stay as it is. fuse_open would need to set
FUSE_I_SIZE_UNSTABLE.

I think where the patch could introduce a perf regressions is 
O_SYNC/O_DSYNC, and reads in parallel to writes. I.e. paged
reads would always wait for a competing write. Problem if someone
runs a database on fuse?

Feeding the problem to AI, it suggested a truncate semaphore
in struct fuse_inode, with some deadlock handling needed.
I don't have a strong opinion about it.


What do you think? I don't have a strong onion in either, I just don't
like locks when they can be avoided and it does not increase complexity
too much.





> 
> mapping->invalidate_lock is not enough here, because readahead can drop
> it before the server answers the FUSE_READ.
> 
>  fs/fuse/file.c | 59 +++++++++++++++++++++++++++++++++++---------------
>  1 file changed, 42 insertions(+), 17 deletions(-)
> 
> diff --git a/fs/fuse/file.c b/fs/fuse/file.c
> index f20982e2aa..a74b57fd2b 100644
> --- a/fs/fuse/file.c
> +++ b/fs/fuse/file.c
> @@ -273,7 +273,8 @@ static int fuse_open(struct inode *inode, struct file *file)
>  	if (err)
>  		return err;
>  
> -	if (is_wb_truncate || vdax_truncate)
> +	/* Exclude cached reads and writes until atomic O_TRUNC sets i_size */

I don't understand what it wants to tell me.

/* A read racing with open(, O_TRUNC) could return zeroes past EOF */

?


Thanks,
Bernd

> +	if (is_truncate)
>  		inode_lock(inode);
>  
>  	if (vdax_truncate) {
> @@ -307,7 +308,7 @@ static int fuse_open(struct inode *inode, struct file *file)
>  out_unlock:
>  	if (vdax_truncate)
>  		filemap_invalidate_unlock(inode->i_mapping);
> -	if (is_wb_truncate || vdax_truncate)
> +	if (is_truncate)
>  		inode_unlock(inode);
>  
>  	return err;
> @@ -1181,6 +1182,15 @@ static ssize_t fuse_cache_read_iter(struct kiocb *iocb, struct iov_iter *to)
>  {
>  	struct inode *inode = iocb->ki_filp->f_mapping->host;
>  	struct fuse_conn *fc = get_fuse_conn(inode);
> +	ssize_t res;
> +
> +	/* Exclude truncate while the cached read uses i_size */
> +	if (iocb->ki_flags & IOCB_NOWAIT) {
> +		if (!inode_trylock_shared(inode))
> +			return -EAGAIN;
> +	} else if (inode_lock_shared_killable(inode)) {
> +		return -EINTR;
> +	}
>  
>  	/*
>  	 * In auto invalidate mode, always update attributes on read.
> @@ -1189,13 +1199,15 @@ static ssize_t fuse_cache_read_iter(struct kiocb *iocb, struct iov_iter *to)
>  	 */
>  	if (fc->auto_inval_data ||
>  	    (iocb->ki_pos + iov_iter_count(to) > i_size_read(inode))) {
> -		int err;
> -		err = fuse_update_attributes(inode, iocb->ki_filp, STATX_SIZE);
> -		if (err)
> -			return err;
> +		res = fuse_update_attributes(inode, iocb->ki_filp, STATX_SIZE);
> +		if (res)
> +			goto out;
>  	}
>  
> -	return generic_file_read_iter(iocb, to);
> +	res = generic_file_read_iter(iocb, to);
> +out:
> +	inode_unlock_shared(inode);
> +	return res;
>  }
>  
>  static void fuse_write_args_fill(struct fuse_io_args *ia, struct fuse_file *ff,
> @@ -1756,11 +1768,15 @@ ssize_t fuse_do_direct_io(struct fuse_io_priv *io, struct iov_iter *iter,
>  		}
>  	}
>  	if (!cuse && filemap_range_has_writeback(mapping, pos, (pos + count - 1))) {
> -		if (!write)
> -			inode_lock(inode);
> -		fuse_sync_writes(inode);
> -		if (!write)
> -			inode_unlock(inode);
> +		/*
> +		 * A read may hold i_rwsem shared: wait for the range only,
> +		 * errors stay for fsync
> +		 */
> +		if (write)
> +			fuse_sync_writes(inode);
> +		else
> +			filemap_fdatawait_range_keep_errors(mapping, pos,
> +							    pos + count - 1);
>  	}
>  
>  	if (fopen_direct_io && write) {
> @@ -1943,6 +1959,8 @@ static ssize_t fuse_splice_read(struct file *in, loff_t *ppos,
>  				unsigned int flags)
>  {
>  	struct fuse_file *ff = in->private_data;
> +	struct inode *inode = file_inode(in);
> +	ssize_t res;
>  
>  	/* FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH */
>  
> @@ -1950,8 +1968,14 @@ static ssize_t fuse_splice_read(struct file *in, loff_t *ppos,
>  		return copy_splice_read(in, ppos, pipe, len, flags);
>  	else if (fuse_is_passthrough(ff))
>  		return fuse_passthrough_splice_read(in, ppos, pipe, len, flags);
> -	else
> -		return filemap_splice_read(in, ppos, pipe, len, flags);
> +
> +	/* Exclude truncate while filemap_splice_read() uses i_size */
> +	if (inode_lock_shared_killable(inode))
> +		return -EINTR;
> +	res = filemap_splice_read(in, ppos, pipe, len, flags);
> +	inode_unlock_shared(inode);
> +
> +	return res;
>  }
>  
>  static ssize_t fuse_splice_write(struct pipe_inode_info *pipe, struct file *out,
> @@ -2919,9 +2943,10 @@ __fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter, bool exclusive)
>  
>  /*
>   * Writes only get here through generic_file_direct_write(), which is always
> - * invoked with the inode lock held exclusively.  Reads also get here from
> - * generic_file_read_iter() without any inode lock, but @exclusive is not
> - * looked at in that case.
> + * invoked with the inode lock held exclusively.  O_DIRECT reads get here
> + * from generic_file_read_iter() while its caller holds the lock shared; an
> + * asynchronous read may complete after the lock is dropped.  @exclusive is
> + * ignored for reads.
>   */
>  static ssize_t fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
>  {
> 
> base-commit: 485cabb01826ac645a668ca4b652a527142bd063



