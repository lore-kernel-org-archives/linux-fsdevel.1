Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122951;
	b=jXI2tBFQcNqThMb171e43c5+jtciYZQPscF1Uf4IJ9qrE5gCLoJhelS5UDLfoqYwDaRg
	 2cSst2iF0XEfDqPYZF6NRudZ44uU07J2oLVpwvNgduRW6X/9CZcYBGrjNWIcKilW0YdWS
	 mxg1HS/YFmmboJblCu7EHQaeKiZiWndSChrKoPVG763RnOs0QBhGP/ESWE+vJCkkTXBW7
	 oB0Gowqe6aCaM5rR5sHE4h7QayVldGllhhxSQpZ7ez40nR3pc8VGfWvwHT3UUuLZO820p
	 Wo36yqC3+3aZ+AlIlqB/BFhygE1TnNI+T10XyY46EkNIZv+U+FWDhxU89sTtfrBrBzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122951;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=/GDNQi2Cti0r2ULc6ZvmPLxlKan81QoYqgQN8PxGMKM=;
	b=QIJ8OHCq2onjMRu5O6ZWdSKc6vqI1B6qhXhFUVzvXlpjfXcwrqEY8HIW+9LFdhlGOAN1
	 HpVpm7rdoGw3amrM7FddTaOxAUD0LQav0n9w/UUd7FLp9MflABzWprJabPjNa61vgjEg0
	 4/MBvyRGzLY5xbdGnFpbPBrFDchKQ6Q+YxPRLPzgbGw6RkR3u5rrT+Xon8kR+sa8xzDhI
	 TvY8Be/e2im+CwG7EqDValsVG5l1Dp70XXPkcXGNp7VPR5AtpUoiMiBCH32iy2rhJbnSU
	 4qQsqCf+1m/CHu0mZ09faSbLCXKxoH0U2xHW+p2KEZttY5g9BTtXJDCfEZ6OIeqsXug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=Pb9HYR3H;
	arc=none smtp.remote-ip=195.121.94.184
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFFA606A327
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 00:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFFA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=Pb9HYR3H
X-KPN-MessageId: ffa7024e-f68e-11f1-98aa-005056994fde
Received: from smtp.kpnmail.nl (unknown [10.31.155.5])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id ffa7024e-f68e-11f1-98aa-005056994fde;
	Sun, 13 Dec 2026 01:49:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=/GDNQi2Cti0r2ULc6ZvmPLxlKan81QoYqgQN8PxGMKM=;
	b=Pb9HYR3HIKlJVKUCMV93gCSPaKnchCE2u3mMWpt5du+OG2q3tsy2dxkV/kMb5YlyhNBH51FCQel/i
	 WM00gIA3kNJWg+HF6L05p/SlPN12Y8MaPhc85R4l0uxpG5mZnWjJqA/YEUot+VuusER2TuxfwWqNKA
	 bJROcae0l8o63ed2Gn75Tu5eNaCLHSSoy0aFZuuMR3s7AVquiJOtJozOySLrUD5kh/5duCgz9CncIW
	 OulqBm9Ig/LXjaM1D6CsPP60/1zfzKpEYGU2CyyS+9tTWtTnrxvE4XFF+Pu9kHp4xpBC5TZ1nd107W
	 lGeaEHF8asadCrKmgVF2fnBxPj8D0Ew==
X-KPN-MID: 33|dLCl/AW371erF+qTE04Th86Ve/i6rXxWgKA5bsbQyhRhVB6LApwsYEMqz8q73kL
 C1avJp3dlIUxuz/4Pn9zDcJHJX8xsOjuHhPhbg5pa2DE=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|Pa9Njs/Fo59nUwn+HGx4Oh3fIMbfwWwUsen39B3moW/9Vvt+gx4k9jS1DLkzDRk
 zdrYM0m6FLI/wQg571jSdPg==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id ff838ee4-f68e-11f1-a96a-00505699b758;
	Sun, 13 Dec 2026 01:49:05 +0100 (CET)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/9] vfs: revise and expand documentation for
 atomic_open.
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-3-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-3-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 01:48:54 +0100
Message-Id: <179712293434.1594668.6633827129780198392.b4-review@b4>
X-Mailer: b4 0.17-dev

> atomic_open is a complex operation which different filesystems implement
> quite differently.  The available documentation doesn't give clear
> guidance on how it should be implemented.
> 
> nfsd has a particular need to open only regular files, but to get
> precise information about what was found if it wasn't a regular file.
> This is slightly different to the syscall calling needs.  In particular
> it suggests that __O_REGULAR shouldn't always result in -EFTYPE.

But it should at the syscall level, hence the translation added to
path_openat()?

> 
> In any case that does involve creating open state, using
> finish_no_open() is simplest as it reduces the need to check
> __O_REGULAR, O_DIRECTORY, O_NOFOLLOW.
> 
> So refresh the documentation to give guidance on the choice between
> finish_no_open, finish_open, and an error.  Efficiency always wins, but
> when that isn't an issue, prefer finish_no_open().
> 
> Also clarify the required behaviour when __O_REGULAR is given.  This
> should return -EISDIR if a directory is found as nfsd needs this.  If a

Why is this needed? And doesn't do_open() still just returns -EFTYPE for
all non ->atomic_open() filesystems? And it doesn't seem those are
obliging by this either right now.

> symlink is found then __O_REGULAR does NOT apply: O_NOFOLLOW must be
> used to decided if it is safe to not return the looked-up dentry.

Nit: decide.

Also, I can't remember which semantics were agreed on for O_REGULAR

> 
> Assorted improvements thanks to Andreas Gruenbacher <agruenba@redhat.com>
> 
> Reviewed-by: Jeff Layton <jlayton@kernel.org>
> Signed-off-by: NeilBrown <neil@brown.name>
> ---
>  Documentation/filesystems/vfs.rst | 68 +++++++++++++++++++++++++------
>  fs/namei.c                        |  6 ++-
>  2 files changed, 61 insertions(+), 13 deletions(-)
>
> diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
> index 9ab182dbbd73..c1f3ea7aad67 100644
> --- a/Documentation/filesystems/vfs.rst
> +++ b/Documentation/filesystems/vfs.rst
> @@ -600,18 +600,62 @@ otherwise noted.
>  	inode.
>  
>  ``atomic_open``
> -	called on the last component of an open.  Using this optional
> -	method the filesystem can look up, possibly create and open the
> -	file in one atomic operation.  If it wants to leave actual
> -	opening to the caller (e.g. if the file turned out to be a
> -	symlink, device, or just something filesystem won't do atomic
> -	open for), it may signal this by returning finish_no_open(file,
> -	dentry).  This method is only called if the last component is
> -	negative or needs lookup.  Cached positive dentries are still
> -	handled by f_op->open().  If the file was created, FMODE_CREATED
> -	flag should be set in file->f_mode.  In case of O_EXCL the
> -	method must only succeed if the file didn't exist and hence
> -	FMODE_CREATED shall always be set on success.
> +	called on the last component of an open.  This optional method
> +	can look up, create, truncate, and open the file in one atomic
> +	operation.  This is needed if the filesystem content can change
> +	asynchronously and specifically, if a negative dentry is not a
> +	guarantee that the object doesn't exist.  It is also useful if
> +	combinations of revalidate, lookup, create, open, and truncate
> +	can be performed more efficiently than with a sequence of
> +	individual operations.
> +
> +	If the object found is not a file or directory, or if
> +	lookup/create succeeded without establishing any "open" state,
> +	then finish_no_open() should be called to indicate that the
> +	dentry is ready to be handled by normal VFS processing.
> +	FMODE_CREATED should be set in file->f_mode if the object was
> +	created; this will prevent further access permission checks and
> +	handling of O_TRUNC and O_EXCL.
> +
> +	If the lookup/create operation established some open state for a
> +	file or directory, the operation should be completed by calling
> +	finish_open().  Passing NULL as the "open" function to
> +	finish_open() is unlikely to be useful as that assumes that no
> +	open state has been established.

Probably, I don't understand enough about actual filesystem
implementation, but open==NULL just causes the inode->i_fop to be used.
What does that have to do with open state?

> +
> +	atomic_open() may generate errors related to O_DIRECTORY,
> +	__O_REGULAR, O_EXCL, O_NOFOLLOW, but is not required to as the
> +	caller will check those against the resulting dentry and
> +	generate any error needed, possibly closing the file if it was
> +	opened by finish_open().  atomic_open() is encouraged to handle
> +	these flags only when doing so is more efficient than not.
> +
> +	If __O_REGULAR is handled, it should generate -EISDIR if the
> +	name is known to be a directory, and -EFTYPE if it is some other
> +	non-regular file other than a symbolic link.  Handling of
> +	symbolic links should be guided by O_NOFOLLOW, not __O_REGULAR:
> +	-ELOOP can be returned if O_NOFOLLOW is set; otherwise the symlink
> +	should be returned through finish_no_open().

Can be returned? Not must? Is there any good reason to allow O_REGULAR |
O_NOFOLLOW to not return an error when it finds a symlink? This is a
UAPI change as well.

> +
> +	The focus for atomic_open() is to provide the correct dentry and
> +	to set FMODE_CREATED as accurately as possible.  If O_EXCL is
> +	set, FMODE_CREATED should only be set if this operation
> +	certainly created the object.  If O_EXCL is not set,
> +	FMODE_CREATED should be set if it is possible that this operation
> +	created the object.
> +
> +	This method is only called if the last component is negative or
> +	needs lookup.  Cached positive dentries are still handled by
> +	f_op->open().
> +
> +	If the dentry provided is negative (not in-lookup) and O_CREAT
> +	isn't set, then there is no guarantee of exclusive access to the
> +	dentry - another thread might call ->atomic_open() on the same
> +	dentry at the same time.  If needed, a filesystem can ensure this
> +	doesn't happen by returning 0 from ->d_revalidate when that is
> +	called with LOOKUP_OPEN on a negative dentry.  This will ensure
> +	that ->atomic_open() only receives an in-lookup dentry, which
> +	always ensures exclusive access.

Thanks, this is a huge improvement for documenting the ->atomic_open()
contract.

>  
>  ``tmpfile``
>  	called in the end of O_TMPFILE open().  Optional, equivalent to
> diff --git a/fs/namei.c b/fs/namei.c
> index e5279fb50aeb..fb93cdfd4531 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c
> @@ -4944,7 +4944,8 @@ static int do_open(struct nameidata *nd,
>  			return error;
>  	}
>  
> -	if ((open_flag & __O_REGULAR) && !d_is_reg(nd->path.dentry))
> +	if ((open_flag & __O_REGULAR) && !d_is_reg(nd->path.dentry)
> +	    && !d_is_symlink(nd->path.dentry))
>  		return -EFTYPE;
>  
>  	if ((nd->flags & LOOKUP_DIRECTORY) && !d_can_lookup(nd->path.dentry))
> @@ -5145,6 +5146,9 @@ static struct file *path_openat(struct nameidata *nd,
>  		error = -EINVAL;
>  	}
>  	fput_close(file);
> +	if (error == -EISDIR &&
> +	    (op->open_flag & __O_REGULAR))
> +		error = -EFTYPE;
>  	if (error == -EOPENSTALE) {
>  		if (flags & LOOKUP_RCU)
>  			error = -ECHILD;

Thanks,
Jori.

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
