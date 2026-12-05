Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508925;
	b=t43nWrQqITs9IvM+UOHu1QIIuTavLXljpgUPPwCkQZXxorfZHpKeLmlY/4yTcW7R0z9D
	 MJt/C8t5W18RUFfZr4OSfAHGFEHKRqD/9vOxQXbxf5WvSI1XJdPK69j7fwaYSOUKUK9Y7
	 cvmH3YodE7/TMWrSlv5OUZ+ihMzUNlsKW9u8r+VrlexxTc0q8RoxiSxmywhgg1XLeHitx
	 TA6WJ9w+ixt5y/ajnXGJWSSOupxkz+Cmr56PiqzUYkwtCq4V9rmzL25OO4Oqd72wj+1Cf
	 CidBh7oN02k0KokoNW2QqMnqLC2QAIV1ZWafNVMmLhZt6E/gYcKtAjDsezvC1HiSfkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
	b=SqDlEoB2q33XuFWT2bJWzz5M9ZMmN1VC3hVIjnuXJXf1cpbHZ8ccUoMPeBmLCsZm7rH4
	 kzbF0bl42PDx5xqtxFh6Nr8GPlTaXDTsfqdM9aaV5mIT+gToswjq86MgGikKIzEhd07bA
	 qcZNkej1+ClEtN85N6LcSkDb7UV9LSCzVFt8ZRSRNXCmmF2PVKWwwRf5aH4vIPXGUDKjA
	 UecSL+7+1R8dTjh3fFjeTcku1ZqH29qguV0JHX0sHyLFy8+BD4+RjgsCbSfiIb4CSitAy
	 y8F8sRFdoHq9C+OeFpQ4o46LoYChzD3LXhRAimPKer3vu21lSKjFJxzNnFbZfbimGeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E887E606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 22:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E887E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3049908a12.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 14:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508923; cv=none;
        d=google.com; s=arc-20260327;
        b=Utuechr8q0O17ziQUY/0goA5B1CpKUipIpNbQ5pNdepRxqkhgQPq8XSXWyfBmthp30
         /rwf1q2GSCpQQkogq4fLvhH/soEJiI3C3ONykk8zXIWbugZz4yu+KkIxUP6SOxVAWuHO
         EeynOsaki6O8WSZ7RsyAM5zTQagMvkj7KM1N9v6eCV03lDT07XC3s0JeGwYBHaz2C2Sg
         CX/vXE4ICY+P6s2Qz1sRjKlk1si7JoUgX98tTfN6m9Ub4XDHdCcRLtQVpYwV/TU5A7Vf
         xKsdgkeBpPoQ3ggWQaZIz0dEArmCP0hc8YS6pQOXdAblEVh7KrwNmbwkXTGITFCBkL3s
         Splw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        fh=V4aRVT6V16EmsC1X1CmRWttEz6CveBqqdwyfp+6VnS4=;
        b=B1x+rNkJtifouYW0q0U4B7lAEdgbVS5zM0qHnna/JW/rVcGCjrF4nHgFvnYJajaB2w
         E+naRNVyonFDCwd7bSHYFxJiS2C5R2JRG2PcjtJYXx024ns7nMxTVJ9BkCZ7V3rfCGjx
         OvRuCEYlrhGUdf84YiFFWyJplsAuyhmK9N2PF9HOP1KOsRkdB+ugRAMdkk958O8JGdz9
         OD2tT6Q3Dqo7ZlmsWUV21uoRR6JNMpV0N20rIUI7BOK7VBZe6RZtCLiOEonSVnBreMdS
         Jd4W4hniXFrho4lwNT1E7Zlo9l9BkE+0o5lGV02tlpAkq8dCqslovKmrZmU9TIPvpWuA
         dJcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508923; x=1797113723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=nXivDgd3Vm7cyhMY0g/kwqEhYT4D0zdsM8UgK+9l/pBrhV0YVWOVJJBiFDhPAh+2MI
         L/KCoihm/WEjYkWT4w0IjCriLZMgytTUImIO1xDngE89BFa+RU8Ei5oWqQ/3K+y7eAbo
         6Gvi3N1/SjViJ7l/hmLo41OzJzpQfmj3/kelQqnHMSf1lVbtZYq+zXGXLBWIMfTtMBvY
         Qutx+nUI95Y4aVkrUwGUef90rOKoi+1PRYEtJoVygdtJI7Z8ZABrYQggQHkYjPCo+42o
         8qxNVS6j97a+4j1oYTTdwGODot2e2pjtyeAqxnwTwigqY4VI4PBQ7m1hLeGA7dPhzGic
         KdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508923; x=1797113723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=uukYxMPitjfdck+U4D9kcwD1/gEE7h1GFLRWUNYc08CiN0zCUg67dgEiYV1bQ/frU6
         dkeER3HophS6PgCYJylmDCgDZKw32pP5GyCXIjgoIDc1UECSS9Cfqb/Iz4aqt/tTZ+dE
         ismmxWHEXG4pujgba/WRMHJtG2zfhFGeZZRQDmfOM72Bq2rYbc8fbmwm01DB6wc0Bquu
         ccJyDUZQWGctlGuW94NqmU6vus9fJPfkI5/DF8DbrNmV2nUaVvZXSKmiznrlhd8As8W5
         ZtvKLtGjg5rmqSVuugkuNFxtKC2Xg3aybnq0yMe+EtBnRbU2V6ZRF12HVL+vNpI4+5oO
         zc2w==
X-Forwarded-Encrypted: i=1; AL+hErE839Kg3N0/vcw/IIPt4CFFHqW1DRfxath4uqcPBUCU6j1h6KXEPyF4ERrt19ZXaUmSyZ5G4XUjtbZvtWC2@vger.kernel.org
X-Gm-Message-State: AB4q+uE2P2e3z7m6b8UbCC42zY36HDUIVEcAhlOQzZcO2DQfTVQqLZyE
	lBYL+gzgyNVB5giAYGIQnoJ75pfHyaq98wh8Jd/ih12qJdUvPiGYQCDgn6fJAFxOCQuGfI9jch3
	S6CZqkr1soOIKbZXdG9MGOaJTE0ruP6E=
X-Gm-Gg: AZFdTZfggOd1ej04aUplloe3+YPyhFPk56zxZYq074hXOnVi+wT/eellLU/hfIuDOUs
	5Sq9TDFYgRmDYOROQEvFwSa5c6HNUgp9L1ZqQpVRb6XQp+ude5/YcgqP6Sia+DLImwWOgieAd05
	crwd8S4Ujg4Qk8KI2exuLUS0RtlW/mOAtF29XoXxyT0yVSQVJ+u1nPOhn572xx7uQVSRoG4gVHY
	Y2CEJup6qTpazo0IvwsbHMUjUJ4GXtyP/np771+Yt0U6vvZf3J3tNKXkebTS/SCWSjeBta/ipTv
	PCb2orBc8w+Y/7s29REDLpk7miPzaneWBI2vSayij0ztZg37ltGJpa1+VRkTimgVLXmLNw90TAM
	GMQ8mDHdKKFTnsdoCGunGE+tdbN4dTRWKiCObIxD26cRFV9RDLIgv9NCtzCIXXVz6yla6JA==
X-Received: by 2002:a05:6402:1952:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bcc125e79dmr3573997a12.33.1796508923162; Sat, 05 Dec 2026
 14:15:23 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:15:12 +0100
X-Gm-Features: Aa3M54polua73kDQsENCUFsmLgu8k9-cM1zwNi3a8stLrEqnvxJKQ1_-UgkUgwI
Message-ID: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Move old flags preservation from vfs_fileattr_set() to a dedicated
> helper in preparation for the addition of masks to the fileattr API.

This is a combination of two very random unrelated things so no.

Please move the move of flags to the definition of VER1 unless
you have a good reason otherwise.


>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 26 +++++++++++++++++---------
>  include/linux/fileattr.h |  4 ++++
>  include/uapi/linux/fs.h  |  3 ---
>  3 files changed, 21 insertions(+), 12 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index cc1621d3b710..77e2f1bc22ad 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>         return 0;
>  }
>
> +static void fileattr_set_preserve(struct file_kattr *fa,
> +                                 const struct file_kattr *old_ma)
> +{
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +}
> +


Excellent way to make the code more readable and break into
understandable pieces but this non trivial helpers needs a comment to
explain what it does, similar to the not trivial comment that you added
above FSX_COMMON.

Thanks,
Amir.

>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 goto out;
>
>         /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       fileattr_set_preserve(fa, &old_ma);
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 79371aa93a61..d9e89e171f3e 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,10 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> +
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..f77e2b929f6d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -240,9 +240,6 @@ struct file_attr {
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> --
> 2.56.1.dirty
>
