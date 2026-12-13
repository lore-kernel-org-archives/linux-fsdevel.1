Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122949;
	b=mKGgUVSjktQEwK5aEfp2Q5r0KuVRHvqM7m6M7G14RVvh+TF87lSMic/hzg4aTf2779/U
	 /O/7PVp6wKnXNr+Ti/2emnhh8a9RPcPX5q+l6RrcXHkGntVEK3JKZtsnmYPbLhqv0gwQO
	 PIub2wUaadS7oY+n5f5x5R8hHFkhB254CeFez3fAeAvAzGyfFNqbFyKaECtnDI2fED+Ka
	 CVrH7U3rdydJKGbzIgVuwbKUkP/FhYLGz5sfLtkyeRtTZ2z+5BLFMntRa+GphBxYSAjF0
	 P0qJMY87pw+O15/dUXsLEAP+IHnKkC8WQqHuYwIYbrh+iz6mJDND9Vj2mhJOoxnxyEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122949;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=xYtjm2IRVn7q3dYITv1vyG6fl25EaOBmr5sTED2BLlA=;
	b=QfUwvi6RzoSjjmRwjA5jQuseAjOS24VC05hh8tE9l9bo7zl4RvndSbKegYMJhRDS1cJH
	 vwnckUisuifQEgLdiRQZYaPG47sPd/5GN1nQeC30FeLyGPL4SIESvn+tQRztXdVkf9WO1
	 qlwNOO4AsMKh9hQLq1DvMhpSokosSbJTo2XZ2PJuY+7JnDkb7Wl5aQAl0I7apReJHhMC8
	 UmrtfRcw95OpWOmV1bOmSaZbK+9tmLECzurSIpDdAqVm9rMJ54IeOiwpR19TZ0lGceb1q
	 EAaTpTDpTcS5OivFC5xHpOI3Qre31CkOq/np4NMBcYXtM1daJjzQD6gMao45GIX6HlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=IRYbMqzF;
	arc=none smtp.remote-ip=195.121.94.183
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634AB606A31A
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 00:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=IRYbMqzF
X-KPN-MessageId: febe26ca-f68e-11f1-8e60-005056992ed3
Received: from smtp.kpnmail.nl (unknown [10.31.155.5])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id febe26ca-f68e-11f1-8e60-005056992ed3;
	Sun, 13 Dec 2026 01:49:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=xYtjm2IRVn7q3dYITv1vyG6fl25EaOBmr5sTED2BLlA=;
	b=IRYbMqzFa64vman6TqjnoYI5h7AJtY8y+O9VHEWGOUTrPJEae3RUAI7vg9Mfeim8pe43KHNi1ZlQ9
	 73TXVvZYltU2VUdyJvNFi+/dUclH39hQUB0E8EAcHUHaSlQ90ev96vpuvaPf6I/fsSpf/b1s0SLk6s
	 ioY3GQi7nTIn1DRwszeA4kgRSGGbZi7Mo8CqdH+IYvlYKAxwQrY4foDTgHhtgGAtVPouToCeufWSUa
	 d/IDxPvsMaArWlPbgPs8w4RP8XL9KD8BSWHenyovoGuDEg9172pMBaaGDMxJ2jk2y8riLB0clPNjRS
	 HB3VbDDLMEbtcI4QpWD0s/1LvsU347Q==
X-KPN-MID: 33|nZ/tT1fsOBOUXW85oJfWmwUtaei3zs6/RDebiDG9OhEIvSOrYSARQjIs4qAu3Ag
 KJdKpcJ1IC3F1znenpgD2HbruTiCSvdMmkLaAMmgAmcc=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|26IybT2Lc0CfPY/Gf2d5PIAbBHeElzITitLHcJK6h/R1WnwfHTICGFRGoJEZ3Ax
 1JJzxcGBbUEm52tDOx0PQzA==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id f971a109-f68e-11f1-a96a-00505699b758;
	Sun, 13 Dec 2026 01:49:04 +0100 (CET)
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
Subject: Re: [PATCH v3 1/9] vfs: introduce d_is_negative_acquire()
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-2-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-2-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 01:48:54 +0100
Message-Id: <179712293433.1594668.282310485776745229.b4-review@b4>
X-Mailer: b4 0.17-dev

> As discussed in
> Commit: 2fa6b1e01a9b ("fs/namei.c: fix missing barriers when checking positivity")
> d_is_negative() is only safe when the dentry is locked against change,
> either by d_lock or parent's i_rwsem.  When not locked an acquire
> barrier is needed.
> 
> A recent change introduced a new use of d_is_negative() is a non-locked
> situation.

Could you also reference that commit here? I know it is the one in the
Fixes tag, but just for completeness.

> 
> To make it easier to get this sort of thing right, introduce
> d_is_negative_acquire(), document when it should be used and when
> d_is_negative() should be avoided, and use d_is_negative_acquire() where
> appropriate.
> 
> Fixes: 98b6cf102b35 ("namei: test for a negative dentry the way traverse_mounts() does")
> Signed-off-by: NeilBrown <neil@brown.name>
> ---
>  fs/dcache.c            |  1 +
>  fs/namei.c             |  8 ++++----
>  fs/overlayfs/namei.c   |  2 +-
>  include/linux/dcache.h | 34 ++++++++++++++++++++++++++++++++++
>  4 files changed, 40 insertions(+), 5 deletions(-)
>
> diff --git a/fs/dcache.c b/fs/dcache.c
> index 411c5eee2dda..a1dcffe8f625 100644
> --- a/fs/dcache.c
> +++ b/fs/dcache.c
> @@ -427,6 +427,7 @@ static inline void __d_set_inode_and_type(struct dentry *dentry,
>  	flags = READ_ONCE(dentry->d_flags);
>  	flags &= ~DCACHE_ENTRY_TYPE;
>  	flags |= type_flags;
> +	/* release matches acquire in d_is_negative_acquire() */
>  	smp_store_release(&dentry->d_flags, flags);
>  }
>  
> diff --git a/fs/namei.c b/fs/namei.c
> index 895dfe2a9ef8..e5279fb50aeb 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c
> @@ -3341,7 +3341,7 @@ struct dentry *lookup_one_positive_killable(const struct mnt_idmap *idmap,
>  	ret = lookup_dcache(name, base, 0);
>  	if (!ret)
>  		ret = lookup_slow_killable(name, base, 0);
> -	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
> +	if (!IS_ERR(ret) && d_is_negative_acquire(ret)) {
>  		dput(ret);
>  		ret = ERR_PTR(-ENOENT);
>  	}
> @@ -3376,7 +3376,7 @@ struct dentry *lookup_one_positive_unlocked(const struct mnt_idmap *idmap,
>  {
>  	struct dentry *ret = lookup_one_unlocked(idmap, name, base);
>  
> -	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
> +	if (!IS_ERR(ret) && d_is_negative_acquire(ret)) {
>  		dput(ret);
>  		ret = ERR_PTR(-ENOENT);
>  	}
> @@ -3436,7 +3436,7 @@ struct dentry *lookup_noperm_positive_unlocked(struct qstr *name,
>  	struct dentry *ret;
>  
>  	ret = lookup_noperm_unlocked(name, base);
> -	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
> +	if (!IS_ERR(ret) && d_is_negative_acquire(ret)) {
>  		dput(ret);
>  		ret = ERR_PTR(-ENOENT);
>  	}
> @@ -4842,7 +4842,7 @@ static struct dentry *lookup_fast_for_open(struct nameidata *nd, int open_flag)
>  		return dentry;
>  
>  	if (open_flag & O_CREAT) {
> -		if (d_is_negative(dentry)) {
> +		if (d_is_negative_acquire(dentry)) {
>  			if (!(nd->flags & LOOKUP_RCU))
>  				dput(dentry);
>  			dentry = NULL;
> diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
> index ddf60254888a..8fa8c168dd50 100644
> --- a/fs/overlayfs/namei.c
> +++ b/fs/overlayfs/namei.c
> @@ -216,7 +216,7 @@ static struct dentry *ovl_lookup_positive_unlocked(struct ovl_lookup_data *d,
>  	struct dentry *ret = lookup_one_unlocked(mnt_idmap(d->layer->mnt),
>  						 &QSTR_LEN(name, len), base);
>  
> -	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
> +	if (!IS_ERR(ret) && d_is_negative_acquire(ret)) {
>  		if (drop_negative && ret->d_lockref.count == 1) {
>  			spin_lock(&ret->d_lock);
>  			/* Recheck condition under lock */
> diff --git a/include/linux/dcache.h b/include/linux/dcache.h
> index d08110b3b664..6a5e25f98ef2 100644
> --- a/include/linux/dcache.h
> +++ b/include/linux/dcache.h
> @@ -499,6 +499,16 @@ static inline bool d_is_file(const struct dentry *dentry)
>  	return d_is_reg(dentry) || d_is_special(dentry);
>  }
>  
> +/**
> + * d_is_negative - test if a dentry is negative
> + * @dentry: the dentry to test
> + *
> + * This should only be used if the dentry is locked against
> + * change, either by ->d_lock or by parent's ->i_rwsem.
> + * Outside this context use d_really_is_negative() if the sole
> + * purpose is to determine if it is safe to dereference the inode,
> + * or use d_is_negative_acquire() if the context is more general.

But should d_is_negative_acquire() not only be used by a filesystems to
examine their own dentries? I am no expert on all the complications
introduced by the overlayfs stuff, but maybe because of that reason I
can say that even with this commint (which is an improvement!) I am
still not completely sure what to use when.

I understand the point you're trying to make is that

    dentry->d_inode == NULL;

is enough when "the sole purpose is to determine if it is safe to
dereference the inode," but then when I read the comment above
d_really_is_negative() I am left more confused.

We could introduce a d_inode_exists() that does the same or improve
the comment of d_really_is_negative(), perhaps?

> + */
>  static inline bool d_is_negative(const struct dentry *dentry)
>  {
>  	// TODO: check d_is_whiteout(dentry) also.
> @@ -510,6 +520,30 @@ static inline bool d_flags_negative(unsigned flags)
>  	return (flags & DCACHE_ENTRY_TYPE) == DCACHE_MISS_TYPE;
>  }
>  
> +/**
> + * d_is_negative_acquire - test if a dentry is negative, with barrier
> + * @dentry: the dentry to test
> + *
> + * This should be used if the dentry is NOT locked against
> + * change, either by ->d_lock or by parent's ->i_rwsem.
> + * In a locked context it is preferred to use d_is_negative().
> + */
> +static inline bool d_is_negative_acquire(const struct dentry *dentry)
> +{
> +	/* acquire matches release in __d_set_inode_and_type() */
> +	return d_flags_negative(smp_load_acquire(&dentry->d_flags));
> +}
> +
> +/**
> + * d_is_positive - test if a dentry is positive
> + * @dentry: the dentry to test
> + *
> + * This should only be used if the dentry is locked against
> + * change, either by ->d_lock or by parent's ->i_rwsem.
> + * Outside this context use d_really_is_positive() if the sole
> + * purpose is to determine if it is safe to dereference the inode,
> + * or use !d_is_negative_acquire() if the context is more general.
> + */
>  static inline bool d_is_positive(const struct dentry *dentry)
>  {
>  	return !d_is_negative(dentry);

Thanks,
Jori.

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
