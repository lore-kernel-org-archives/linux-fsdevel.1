Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377118;
	b=hr+3Zf354/PqDAMkABZEiCnh6EqN1J2gFUMEzXUKn20KUYHwPOFEOaTaAZjHPPK+ZGoh
	 YMBbkeAzIQYtbgi3d4LfQy6j2Q3l8GOeHVJpfkiXb6ZJOEXBa9eyRWm/Xrnl6s0R/dEE+
	 PgbtnVBThpGcj5iWTx3AnGhDBBubjLJo333hIxU0rhoBLBRPkZGk6kv3lbPKBLUfmDrGW
	 RLZV+xtUJyUp8W4fMCLpPBBhnPXCJHyCUWeJqC/Ttb+nfssa2vnE7F8EYtU9pRm/SgK8p
	 i+Hqt26d4W2dUooBwytR+wjLvnm/+jdhE6M6iIHY6rukJCKZyW4hlHyxqImXCbaZAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=m1edWOCkPeKda3wb9wwi/bS6rkMwg0txGRVV7AwIh9k=;
	b=L585dMGj3RDhO2jSJdohj46LVab+cb48CLsBJHZyA5QMF1kBjzpLEOXYp1TLyd+yCy+U
	 J1rO9O15grn2y0rJcnqtz0B9+OKeGJoHgg0a8ozL1/Za6uMgSuaXWnALgo56Zw4wbw/HF
	 /J+5qnCIOFtE08SVf2S6T/FKuA5Z1iw7dUQfI5peNdr2xZsd3H5pdt7pvUFpM/fmBVdgf
	 W6rhxxLcJfiyonbDZ/RtuG9kTf3cM/G38oDqmh4bdIXEqH+HoFcGMoDLnnUBZ7t8EIMW9
	 VTBMQa0redSv5aFELaI+wIKsJVMuf9wcDQzhXE1P48tJQ/RyPTd0W0efgzitNF32Iuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K4UH5Mpu;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01CD606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 09:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K4UH5Mpu
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so112369266b.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 01:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796377116; x=1796981916; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=m1edWOCkPeKda3wb9wwi/bS6rkMwg0txGRVV7AwIh9k=;
        b=K4UH5MpuniBLTHDIOf44TMUg/coPoThdeZpsD0HypyFN8pMfRZ0tQekQmASZSTUXNC
         VDHv6QhPRELNSr6upt2tiPsP0rBwpp6G38It+E+pSxKQiYp3/eWvctI2o500D6iXsPtu
         qiTNGvgCPCWelDpT+RoiPbfwgLQWt0MjJqhxqJOGSfaH7bYX5JDsAO6kSBEd4jlUPeQs
         MyI0LMrtTLex+uWYrQPBq3N/zCuWABiaIynVCfTQF6CsdKhLBkhG4rXWZ0/HzbeAbzc/
         c6KgaguEn0dvKVFafJhY/7lKfGYQso1Lw4oK7npxdCzVMut+lh7hrMhaFanBYT2fdQUH
         2oHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377116; x=1796981916;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1edWOCkPeKda3wb9wwi/bS6rkMwg0txGRVV7AwIh9k=;
        b=lbArSntd8hoIFxqfBgTSwH1jpX2x0QKw80M89QK5k5ZoqCvVjwWfzkH0vXJ0eqAOei
         maO5rmxRzmLzkIswwKg3b/W3Ik8uR0XqMN+8LIXqIBwsMCMxR1BoMfeJsblZ/kBh1MNj
         GmtGwfqV3LjAsKsfd02HTbfzj5tnZHfsz9M4ADtxCCRxDSrXBdPXx2E6p9QcOr9lTAhx
         gvZpYj7A/mGnCcSBt1S29+T5d3VDyEfnjfm+pQlT8RTsmoJG+sWYMWkPi4xjDSQUPB5v
         LlWV2JfHYqpLAEnmFkepeKJsl9KQpB6j3rKxLrEOvSD2d9wRoRoWAW3NrVCgzu9XR6zL
         A4nw==
X-Forwarded-Encrypted: i=1; AL+hErFtvaGDKHIZsg/8zW0mASdS7SIr8HFEGG2WIC5D/gJ4iWcA1rwBNADIer5Xr3rssW521XclEjQy3qvX8rKw@vger.kernel.org
X-Gm-Message-State: APuU4Z8clUaBlcZ6JKDx+UUw5VRbo251pSZDK+5/i8tBkkR1nD8VgrTW
	XdN0sf4463dwrSIP4jib5NMHR+LJC10dXUMW7KXp2rxdbQ+C/zwHE/DtDKoBsZ5kXVbY
X-Gm-Gg: AZFdTZeBDQuVHBc9OnyMJhhjE7TDyP1+LMDHk0E3vyqROgW+vK8cxMY8QEnFTQpXFR2
	t1pNGSKVhH6RT2YVDvWmxKtSgsDp5eiHuwTLrriBiUvBTl6KZEAhy0zYw5UQRcfZf0C4HWbf6Uw
	kCTpniN6kbV3S+OsMkkQ2X0/2caik3cgO8tpoEnyWLHtnmztWPTFj3aTD2nJk888QdDYuiEC44j
	O6ELzu8l/gasWyXWXsDjVyo8unpbIZtS4blGHAFnuwJT3eopL7u75bvrgXT+sSPVcP/VzOraz30
	KLPC8B2+501TW53Op6Nrwioqgp3kmJRl+Gotns8+x08zMRjO1n2F8tq+WYUg+v9ApkNd6Y1snUw
	KBRQjfyYzEI8p/2eP0e/djGqEpmjwBnhcEIVG7PNFdafRKYVGWcWhbp+2DkbzRC5oyF35JxKUFT
	MJoXpchSVj4AD3tlo732svs+sRN4nHU7pqWzMh8572rb5WCDXQbAOSm7PFaowRfEXaUQTMrcskw
	/enMJ9OTwDEq3eaKlHO7t/IV6AMK1lUw0+JtSewtsfFVWr9vwd6dGBcSE31xuy0V8c+y5tuX+1Y
	XRQcqvUoquvYA7EwiQXnRfD+qPqHO4wxt3mMWmzEPlO7hvGQvIzJgSkkFZwsn7aodg==
X-Received: by 2002:a17:907:d1e:b0:c4c:b545:f29d with SMTP id a640c23a62f3a-c5262525393mr95940966b.36.1796377116086;
        Fri, 04 Dec 2026 01:38:36 -0800 (PST)
Received: from [10.0.0.233] (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b91a1sm94078866b.8.2026.12.04.01.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:38:35 -0800 (PST)
Message-ID: <0592ebcfff28c908d72b8be856d37b46b1a2398d.camel@amutable.com>
Subject: Re: [PATCH] kernfs: refresh the inode before changing attributes
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Greg Kroah-Hartman
	 <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, driver-core@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 10:38:34 +0100
In-Reply-To: <20261203-b4-kernfs-setattr-refresh-v1-1-b66a2529427e@bacik.io>
References: <20261203-b4-kernfs-setattr-refresh-v1-1-b66a2529427e@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-03 at 10:51 -0500, Josef Bacik wrote:
> The owner and mode of a node are kept in the kernfs_node. An inode
> only
> has a copy, which ->permission() and ->getattr() bring up to date.
> kernfs_iop_setattr() does not, so setattr_prepare() can go by old
> values
> and, for one, fail a chmod by the owner of the node with EPERM.
>=20
> Refresh the inode first. notify_change() has looked at the copy as
> well
> by then, so compute the mode for ATTR_KILL_S[UG]ID and check
> ATTR_TOUCH
> again.
>=20
> Fixes: 3ff195b011d7 ("sysfs: Implement sysfs tagged directory
> support.")
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM

Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/kernfs/inode.c | 29 +++++++++++++++++++++++++++++
> =C2=A01 file changed, 29 insertions(+)
>=20
> diff --git a/fs/kernfs/inode.c b/fs/kernfs/inode.c
> index 6630b29d7c078..88d0c0c875184 100644
> --- a/fs/kernfs/inode.c
> +++ b/fs/kernfs/inode.c
> @@ -107,6 +107,31 @@ int kernfs_setattr(struct kernfs_node *kn, const
> struct iattr *iattr)
> =C2=A0	return ret;
> =C2=A0}
> =C2=A0
> +static void kernfs_refresh_inode(struct kernfs_node *kn, struct
> inode *inode);
> +
> +/* Redo what notify_change() decided by the inode as it was cached.
> */
> +static int kernfs_setattr_refresh(struct kernfs_node *kn, struct
> inode *inode,
> +				=C2=A0 struct iattr *iattr)
> +{
> +	unsigned int ia_valid =3D iattr->ia_valid;
> +
> +	kernfs_refresh_inode(kn, inode);
> +
> +	if (ia_valid & (ATTR_KILL_SUID | ATTR_KILL_SGID)) {
> +		iattr->ia_mode =3D inode->i_mode;
> +		if (ia_valid & ATTR_KILL_SUID)
> +			iattr->ia_mode &=3D ~S_ISUID;
> +		if (ia_valid & ATTR_KILL_SGID)
> +			iattr->ia_mode &=3D ~S_ISGID;
> +	}
> +
> +	/* may_setattr() would take kernfs_iattr_rwsem again */
> +	if ((ia_valid & ATTR_TOUCH) &&
> +	=C2=A0=C2=A0=C2=A0 !inode_owner_or_capable(&nop_mnt_idmap, inode))
> +		return generic_permission(&nop_mnt_idmap, inode,
> MAY_WRITE);
> +	return 0;
> +}
> +
> =C2=A0int kernfs_iop_setattr(const struct mnt_idmap *idmap, struct dentry
> *dentry,
> =C2=A0		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct iattr *iattr)
> =C2=A0{
> @@ -120,6 +145,10 @@ int kernfs_iop_setattr(const struct mnt_idmap
> *idmap, struct dentry *dentry,
> =C2=A0
> =C2=A0	root =3D kernfs_root(kn);
> =C2=A0	down_write(&root->kernfs_iattr_rwsem);
> +	error =3D kernfs_setattr_refresh(kn, inode, iattr);
> +	if (error)
> +		goto out;
> +
> =C2=A0	error =3D setattr_prepare(&nop_mnt_idmap, dentry, iattr);
> =C2=A0	if (error)
> =C2=A0		goto out;
> ---
> base-commit: b8e026b973764a52b92c0cdc1d3cf96f2abc1058
> change-id: 20261203-b4-kernfs-setattr-refresh-b66a2529427e
