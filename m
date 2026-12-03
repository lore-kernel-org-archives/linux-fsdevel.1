Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316970;
	b=aW04hTuAHqNOkp0xE7o1ym3EFZK/aKF7vsd3yBOyzpHF8w5kqddsCSRWDp3I6Fb7OPpj
	 D5vItwODWC5UW8R+zf0tja2twYV+WyQ8+MPBwy7IY8COIUjuxnNhmt3/PUkxYmuw51zvT
	 KNQ8ZaWgGVaDZBIGcV06UWraCUyJZs+7Kl784GVin0zi9HfxiqwaPck1o+lhoLmihlxg8
	 QjnA1qJZhr2wo0EHSICvxQGRY1dDWfWw/A1lpxwuezT4K4W8RG4j+MElxd1BGU7HK40rL
	 o2p+P1yCN5jMcB8S/8B6LAcokz814oqZTAOvf4Dd5CalZxC+WuHNb3gV68dEk6c9LaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
	b=oPEYTnuACN0uXMCUqw69XT0R7LTesFU/KaPILk9BZ4HPiPnrekMsQ1qPq8sJ/XK3+LIe
	 WefK8hM6syaHiikPsSw8EU89Lebr/AVv5cOvdfBaRWh612UBaorDqY5mBL2vBF0lmINF7
	 4bassmw8HvS2iM51HHrpSXHheCRl+J//5im4thCFJIPJbaQRy6omGSSFGRRIIImUV9qg9
	 dgZjmrM152pJoHmo03eB5rbKfMiCI46QKHGzvLC3YxADMSh4uvubPRNQSHQ1SZa/S5jGk
	 5BrPohzMj85qsmtGzbXQfawKu9B58pMs5HNw9nXE7AjVVqKJECHPf175M45oGyVPlaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjy18xyv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D980606A691
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 16:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D980606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjy18xyv
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c515369b627so12017166b.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 08:56:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796316968; cv=none;
        d=google.com; s=arc-20260327;
        b=NpeUE4WhP4u/Y5rGlnwxWqWk6aBCjJYqPoHV769n/Rir2c935mjdtBwTiyj9nVXien
         sQGNSyqRdtfXuZicK4GcZS2n07MutEpE8AWSGGLsxW90UzoyUlU3KD7Bf7etRy0BPnf+
         /xsn+AZd1V16pzdZjjOXEXVqLmBlToJpHmblB0Ile1gZeFOQ7eTxHjc1cKfiAeJgXWd0
         ao09qx+vZ5h3Qbef9VVcUkLo7nBk5KAkLmp0jCJaB+i5YMJfjOyMR7EDMWmk9zts/ngf
         8Q8+n9jRC5akYZ8Tj+mUiIzmC/ni7FNKZGjy/tfpiUF095jIHBoWnuRpVfLudX9fqjZc
         +gvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
        fh=o30aq9MQ1airrO03Zd39ay3wtnwrvGnwOymtqmqOK+M=;
        b=UVmjqGsCnM7mA6DSk92vtyV1Yboapifj6W/WkYm0JnFDByMlY/g0Z0CAP56oYRjNs/
         n1SmPYnLf4dmdtRL5OVLMSekvlOEDZO2d/PzxvwLtbqBJ0z+4/P+eSuAe2xQy/pF4XpC
         +nXZCrs1+iiruSztSz8ffSe2UwxCOlCXtBQsTKQpaw0z9MWHYdTDFXr65VowSDJsfV6w
         i2QKcQcjIFd/gooURp6ghxjSnNY8M+WAskjO6eUYdVZ3f7rBgy89WznzUlnxFp+A2iUX
         wx5rfJShWpKUaFc5fgf+wV2a2M9Xkc3LtsAa6LdF8yBOpbxqoQV9B2yKqvMQCwmkrQrv
         HtgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316968; x=1796921768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
        b=tjy18xyvxyPmT7xyCDl0Mg72ofGQMBe6qYCNDl+j3pmlFo/zqBAwRfT0wsJ8mnSH9M
         P86pJpgBTc2hG/XPZKSSVy9Fb0zUKdsBxQourFrd5x7m+VVSbTMxWb9uw4pT1HyS5Iie
         6rIYMhS+nj3zDzVAjqJBBSoMB7FFmYHl+7wseq5seD/ryWXLHP3O0LvmZOgi1nyW+xeQ
         pC+tJBkBPC1B+yB+bsZhSXCEynMju9YDhRseg99lHEF0+E9W13xIvSt0tFzirUBBjVYK
         nEZ6yt2JlKcLWLAznP6GvmQLSM+x5NlcVTnozyCnGENsNGP2P9357zN72zFCPDfw6cvz
         Fy0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316968; x=1796921768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
        b=ba98TVKWDe5sZmlYPq4g0C3LJg9eR6I91bVNTY6vJc8pvJUnRzi+rE8FdHie21FUc3
         u5o8DUd9sUPeZZc5o8ckOsJ5tkin/7NJ8jvGxoxKDYwHpvY/+unKLlOiCcLRnSb7hlMy
         5q9236cTBXBkx81uraUn3+aSnJSCBvpb8Kowk5H7F2pbYKjZwu786cvOtXC0fTzdNpZK
         uptsCul7LU82cv3yfB1LktzRd1yRx2O+N5aV62X0zt6lNr1MIgurCxXeNpuNE7gSb4Dl
         PGHUtNLgJ/JFY9Ow4ndXdTxZA16Wm0RdLVYPQT8m1buxgo85gMB8x4E2tViP+57F9Ppt
         ofaw==
X-Forwarded-Encrypted: i=1; AL+hErHU+6Zl9IcjAAO95Pllx/JUYv6+KdVrTtNFmSCsuj+0JVC7lSheM0324X467rjO24s+xNQzj5r57E+m5L12@vger.kernel.org
X-Gm-Message-State: APuU4Z9rwyqVL7kDqBexys6G2JXSzybl2O1fWeKiWAB98HLH7DotVKFo
	Am02cYSEGgFHazWwMWOcD+xuNNYO9gTMxWCZVQQOD7kaGLSv8/1dPVtF6olxiaZW20j15kpnMoB
	SchWzaqdPKk4DEihSDPumZHHxGtgbl3Y=
X-Gm-Gg: AZFdTZcijhoUrz2s5LO749pUuMeravW73JM38kdDizE8V2GB3KsXEaAC9wD7A6IPEq6
	ozdRRKHDZru1I/wXUN3DQwsZybv1xMU3/9DGuLgd0CIYLLPFHWOUCLH1MDTuFAUa22G1naxJrIc
	lLe55GxXL1qJYCx63cudc9SWcDNFfNgoaYiusT5WzmOBcBGgjk4aPlA7lCiagkHxLeZFtFgBHIF
	u7+lM9siZBI/OtfiiGm7asvtsggXsduTlei3Csmnr1AAH5ognYZy1Y0BQSUZ1GgXSgTGeePiME8
	BAAvi1UYG5nxisfeA7IpdnwXb4MDDc+s4Y9Y/0+Zz715H9oIrsJZmLGRGhRHJ0/yFiYyMWFtWD9
	2FAL7j+SDE9cmZbhuy2nXjU70oS9to5FKY1gKEdGZgNb12QrRVHwSBUVb0snW9QA9zXcOGw==
X-Received: by 2002:a17:906:c144:b0:c51:fc9f:7073 with SMTP id
 a640c23a62f3a-c51fc9f887bmr1185096066b.11.1796316967587; Thu, 03 Dec 2026
 08:56:07 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-7-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 17:55:55 +0100
X-Gm-Features: Aa3M54pcr6arMj81EPbPomwtouEPlDiy1BDxA5znfyjngCePxLQfI36jwUcuaag
Message-ID: <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> and ntfs_fileattr_set().
>
> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> helper and use it in place of the previous checks in ntfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++-----------------
>  include/linux/fileattr.h | 31 +++++++++++++++++
>  2 files changed, 72 insertions(+), 31 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index ca088e7d636b..44c025c7280a 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file =
*filp)
>         return 0;
>  }
>
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)

I think you may have misunderstood or missed my comments about introducing =
those
in the prep patch, or maybe I missed your answer, so I will repeat it here.
Include the above and below in the prep patch...

#define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)

> +
>  /*
>   * ntfs_fileattr_get - inode_operations::fileattr_get
>   * @dentry: dentry to report the flags of
> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>                 xflags |=3D FS_XFLAG_CASEFOLD;
>
>         fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> -                     FS_XFLAG_NOATIME;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> -       bool forced_immutable;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> +       bool forced_immutable =3D false;
>         int err;
>
>         err =3D ntfs_emergency_state(ni->vol);
>         if (err)
>                 return err;
>
> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> -               return -EOPNOTSUPP;
> -
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_XFLAG_COMPR;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_XFLAG_ENCRYPT;
> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO_XF=
LAGS))

If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
Why not has_unsupported_?

Also if you use the fileattr_has_unsupported_fsx_flags() (see below)
in prep patch,
this patch becomes:

-        if (fileattr_has_unsupported_fsx_flags(fa, NTFS_XFLAGS)
+       if (fileattr_has_unsupported_fsx_masks(fa, NTFS_RW_XFLAGS,
NTFS_RO_XFLAGS))

Do you see what I mean?

>                 return -EOPNOTSUPP;
> -       allowed |=3D readonly;
>
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_XFLAG_CASEFOLD;
> -       if (fa->fsx_xflags & ~allowed)
> -               return -EOPNOTSUPP;
> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> -               return -EPERM;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
>
> +               mask_fl |=3D S_IMMUTABLE;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +                       new_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
> +
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
>         if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> +
> +       if (rw_user_mask & FS_XFLAG_NODUMP)
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>         if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
>
>         mutex_lock(&ni->mrec_lock);
> -       err =3D ntfs_ea_set_linuxflags(vi, linuxflags);
> +       new_linuxflags |=3D linuxflags & ~mask_linuxflags;
> +       err =3D ntfs_ea_set_linuxflags(vi, new_linuxflags);
>         mutex_unlock(&ni->mrec_lock);
>         if (err)
>                 return err;
>
> -       inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
> +       inode_set_flags(vi, new_fl, mask_fl);
>         inode_set_ctime_current(vi);
>         mark_inode_dirty(vi);
>         return 0;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 898511c04f3f..2f9b9fed1600 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -95,6 +95,37 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, =
struct fsxattr __user *ufa
>  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>

This would be the helper introduced in prep patch:
(document that it is used from set methods of fs that support setting
fsx flags but do not support masks)

static inline bool fileattr_has_unsupported_fsx_flags(const struct
file_kattr *fa,
                                                      u32 supported)
{
        if (fa->fsx_xflags & ~supported)
                return true;
        if (fa->fsx_extsize &&
            !(supported & (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)))
                return true;
        if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
                return true;
        if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
                return true;
        return false;
}

> +static inline bool fileattr_has_invalid_fsx_masks(const struct file_katt=
r *fa,
> +                                                 const u32 allowed_rw,
> +                                                 const u32 allowed_ro)

This should be fileattr_has_unsupported_fsx_masks()
and document it would typically be used as a gate in
filesystem set methods which support the masks in set.

> +{
> +       const u32 allowed_all =3D allowed_rw | allowed_ro;
> +
> +       if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
> +               return true;
> +
> +       if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) & ~fa->fsx_xflags_=
rw_mask))
> +               return true;
> +
> +       if (fa->fsx_xflags_rw_mask & ~allowed_rw)
> +               return true;
> +

        return fileattr_has_unsupported_fsx_flags(fa, allowed_rw | allowed_=
ro);
}

Do you see what I mean?

Thanks,
Amir.
