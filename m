Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795962234;
	b=PIynkZEBF1nWR1RMTRSNN98nXPiDyTODMMYe3EUrfRbS8ZRqRS95O9qEDAzNXk2OgE8Q
	 O0IHxpvJp6TxrSfP0iMbFMR1PBZ1pmXFgdG9knNCQbg1jaqmJ+ZOHf4fd96jDEugE/HDq
	 Pm72oikl/KyxwNEuI9MzWbl3yvJHdL8oy9hg6dg7pN1mBX7iL6Ncc7HEXci+lOY6mBBsc
	 nmIvdDAN21JwvGaBmnDWd5PSlbP+knJKcqrEh3ZOme3hOTL6Vi8qvhixi/9xagb3i/IwX
	 yFW/XU/Kzuf0bxGi2rdLnRrRpbsbe1aq5neP+LY6504BZXYP5EOTi6s2NMX/0/nGVGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6s3b6TEWoMXhTl96/pZvqFSnWvBxKN40lw4R7KNAlSo=;
	b=3Cw8jP29GpshmDFlCCxbv07lVB1buGzRbsCC0MYsoPFa6YCouODrAKqjlEFnCsDqSqCw
	 i5SHCCvL/FgM3FvSs0FOZCQccvuHUMh381ngr637ii0lRiYBzmdNLr53r6dFmLNBNERDq
	 4NDv+OXKpPP0BehzdVxoDc8YbqkRejRsAcbodl0KaS8pGEPL4SWux3zImmXXI1H6ooVzi
	 Ujnu4stGC3xTFgDxUrYd2DmXS+E9HfPDlHf8qUxWDyP/g8rYi81NatLo8zWCAnTZhs7jn
	 4a5NmQuy+Wqkzbssd0lz9kQ7ZcRPzXRnObWGibqDcjbk1u8rBU2DYSW9PdooI0vMIKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EImcBqki;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C490606A327
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 14:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C490606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EImcBqki
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so12285694a12.2
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 06:23:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795962232; cv=none;
        d=google.com; s=arc-20260327;
        b=e+Qyd1+qw0DXVcESnkCAxV6VnZN81yOnnpG8XU/Gqs3otu9dvnOb+FRy2WQ9U4DoZC
         dvBvrzmno/MiuF7OiGQbeY1TeLFmP1OlMRh7ppo01BnY8GSqekirO7YlNY4leeGODcu9
         PAPcKoEYg132qRMqE04KqQyEzJljOTrpggvOEI3U4vPiOYhXjrjNZQC2DtizU1yr86hI
         f994KagAwhZgPjfGYGOcmyHvhzqyz8PUWOmfX26V9hAGMhk59WbLEn41DMWhDSYrt7eD
         pWYsB/l0OYVZv3XyfSqlWy602Mz+qrQtOqajjGRtUbqTIBJPf12D/aaQ+CV4jsWSLz18
         9EYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6s3b6TEWoMXhTl96/pZvqFSnWvBxKN40lw4R7KNAlSo=;
        fh=pW/cqbj6lHSWDtzTh9hN3+2naKk7ZGOOHvhtPv/L0X4=;
        b=Y0wqCcd+bM5C1wYWWB/dvu55eB1wqY+R6bh0hiBUx2ixJZIgM6TnPtSPRG7ZAWR20U
         RoentGvBcAZyg2sdUeVb71HbC5Wm2IVVvstU0gG898DHMeiEAVJnoZvqhzx75DngDV0j
         TvD2IdNn7UEpKVrPsN6HwxjK8OeULB91Kikvic+ZW78PmPVwOxOedcoyh+zjIoa13rbO
         YqBvE7sT8TrhD/69sW0HzeZA0NBJavggHpvMZRetLkz2Ut0Jwe3jSMWlX/g03BOaBvl8
         ir/BooNrjcJ4PnZmpQTyVZl4aHQsshN2YwBvRh9aybd0V9+QV3SJ+3/5ux64hqdEVaMm
         DE0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795962232; x=1796567032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6s3b6TEWoMXhTl96/pZvqFSnWvBxKN40lw4R7KNAlSo=;
        b=EImcBqki4+xMegjWsLhZewlbWv/hP+RuHBncTiOaWMAUdqAr9Nbuo7YWBsMqGdtzTg
         9SBNuX5StKv+eN7MVqhJjDPS8pecEmM7S0jadp0o3ONGqWNV1RJxG8hdmL2HUxNCPa0+
         BL/CJlT17mXY1nFLHDOd4x86Kv7K5Q4VwOQB7N1SMLypHCORN3NT0ZpKDGJMIm+hcXYw
         /LegNSrjFve3WOnSj73fdS95FZGDL9vpXsv/GKOFu/5xePVNXytvfOI48Zq85mfvOQJT
         EQjMJ0hOwkPp6q+qixm38QHFLsjbN/fOIL7cYHlI2p7MWyed0QM2CGUS5JQt3qX0IfjU
         OtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962232; x=1796567032;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6s3b6TEWoMXhTl96/pZvqFSnWvBxKN40lw4R7KNAlSo=;
        b=pc7CfnEN60vCcNppbA6nmihRTsYtMkvw+4wJVg+saTysUl7G5SXwa5XJVmSlVm0sl3
         9u34skjausxVgxU0C0pqBFB8pdN+FGN0HwcAYs/FdePBamUnZthPsUccK3/6sJbQ0NxV
         wyhbmTVkwIbpGv993BLgBi8nu79h/79rSZ32QD5cWidpzjbQb/VxBAVFIKX40zp4L7LI
         YShDyt7tdEtp9wU7JE+vJ/9rfiugvldtlMZB8c34R9YARf/q2plcWt7pY78IOAMgpbhm
         3Iswm1BF/nnepkI5NXP0K2fgaFhkyB3McVrdAE9utB8RzR8ea2s1Kmuh/iRIXCUVVc7N
         HmTA==
X-Forwarded-Encrypted: i=1; AL+hErF4kAzoT4v7dEzNhE4VW+Gr43UQ7chQNuQMQag8fhw2c7drRXMwqQk9+KBbmHo2vUDIZ/yZsB9ORA9EKSGO@vger.kernel.org
X-Gm-Message-State: APuU4Z+jDmgC5OBhkCBJRuae5xfCGO5+wfWjbZZVrUphbk6Zce7jbHc3
	Xjng3iETfn3JTt2dn2XdA2Plgmq3UvGmvi759c+DfHryMQyK/odu3GUMNgAAneHxHgJ/WicXNzK
	/X3KZfoJCASydS27mRq+NmNkDVrnN46w=
X-Gm-Gg: AZFdTZeRveD6bqR5XDNEVRijDCvBTMQohe6t37hDjRwwKknBJx2UcsxfD0Qk0zNQ4MD
	hsuvEzdVIozV5IZgKKCUUxPlqEUANK2FSsMqra8ZCIV0nybX5dvRKzqNpzxK/jbEjmrG2DrOWJA
	MBcwm8vmGGJ9hO36TFI3fuZLoKIESgTghqbwMmwinmUzmwscAPc4MhBv7fGXKeG5rntvQwHACsq
	djZSVSHn5rQ43FmdwIl86MgwTkiYLYf9+ttBCFi9ewS7XA6cCcOda4u7TXAqIeLwe0waa2BMFOy
	VKQZn+AKk7/QVd+EDwGevktkc/3G6DRQTOI1ASs2FaKaxMzg/ZC7WIYvRPVxgHdo1tFdYeg2yKk
	IHLLaYKBGqfCOri9jLJ4EViwCuwQag6S4IfPmyVFI4tgUY9/7GfSHT/x37lF8Mc+mdSbLwA==
X-Received: by 2002:a05:6402:510:b0:6b4:201f:17d6 with SMTP id
 4fb4d7f45d1cf-6ba37e69ce8mr16667622a12.16.1795962231416; Sun, 29 Nov 2026
 06:23:51 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-3-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 15:23:40 +0100
X-Gm-Features: Aa3M54pkqxBpIrjgZXer5TjIcOMqAa5zwxwuPTh0u3wSAj2qGbI3dm0wVay5btI
Message-ID: <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Add read-write and read-only masks to the fileattr API to let
> filesystems advertise their support for specific xflags, like
> statx.stx_attributes_mask, and to let userspace specify only which
> xflags it wants to change without needing a RMW cycle.
>
> The masks have the following semantics:
> - read-write mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace:   specify which xflags it wants to modify
> - read-only mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace:   ignored
>
> And they should be filled according to the following:
> - GET:
>   each filesystem that wants to implement this new API fills the masks
>   according to its supported read-write and read-only xflags,
>   then:
>   * for boolean xflags: it fills fsx_xflags with the current on-disk valu=
e;
>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
>     xflag value in the struct field;
> - SET:
>   userspace fills the rw_mask with the bits of the xflags it wants to
>   change, then:
>   * for boolean xflags: it provides the xflag value as a bit in fa_xflags=
;
>   * for value xflags: it sets the xflag bit to 1 in fa_xflags and then
>     provides the value in the struct field; if the xflag bit is set to 0
>     instead, this informs the kernel to unset/clear that value.
>
> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to struct
> file_attr, both __u64 to match fa_xflags' size, and bump
> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
>
> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks,
> otherwise normal RMW semantics are used.
>
> Add equivalent masks and a has_masks selector to struct file_kattr, set
> according to AT_FILEATTR_MASKS, so we can know when a user of this API
> (userspace or filesystem) supports them.
>
> If AT_FILEATTR_MASKS is not specified:
> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
>   xflags added in or after VER1, so older programs doing RMW don't pass
>   them back on SET;
> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
>   necessary for masks filesystem or do normal RMW for non-masks
>   filesystems.
>
> If AT_FILEATTR_MASKS is specified:
> - on GET: if the filesystem supports masks, they will be filled,
>   otherwise they will be zero, either way return the full struct;
> - on SET: with fa_xflags_rw_mask =3D 0, return early as a no-op after
>   permission and support checks; if it's non-zero, convert the input as
>   necessary for non-masks filesystems or pass the input directly to the
>   filesystem if it supports masks.
>
> To make both non-masks and masks programs interact correctly with both
> non-masks and masks filesystems, add:
> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
>   vice-versa, returning only the converted bitmask;
> - fileattr_set_mask_to_rmw() / fileattr_set_rmw_to_mask(): convert
>   between non-masks read-modify-write API and masks API.
>
> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow userspace
> to set the Project ID using file_[gs]etattr() by leveraging the new
> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
> FS_XFLAG_PROJID, add FS_FILE_ATTR_XFLAGS_MASK (superset of
> FS_XFLAGS_MASK) to support new xflags and use it to validate/clamp both
> the {fa,fsx}_xflags fields and the masks.
>
> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Assisted-by: Gemini:3.8-flash Gemini:4-hydrogen antigravity-cli-1.5
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c             | 346 +++++++++++++++++++++++++++++++++----
>  include/linux/fileattr.h   |  12 ++
>  include/uapi/linux/fcntl.h |   6 +
>  include/uapi/linux/fs.h    |   7 +-
>  4 files changed, 332 insertions(+), 39 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 40d6518f1d8e..5d3834f4405b 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,22 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 flags_to_xflags(u32 flags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_flags(&tmp, flags);
> +       return tmp.fsx_xflags;
> +}
> +
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -95,20 +111,35 @@ int vfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>         if (error)
>                 return error;
>
> -       return inode->i_op->fileattr_get(dentry, fa);
> +       error =3D inode->i_op->fileattr_get(dentry, fa);
> +       if (error)
> +               return error;
> +
> +       if (fa->has_masks) {
> +               fa->fsx_xflags_rw_mask &=3D FS_FILE_ATTR_XFLAGS_MASK;
> +               fa->fsx_xflags_ro_mask &=3D FS_FILE_ATTR_XFLAGS_MASK;
> +       }
> +       fa->fsx_xflags &=3D FS_FILE_ATTR_XFLAGS_MASK;
> +
> +       return 0;
>  }
>  EXPORT_SYMBOL(vfs_fileattr_get);
>
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FS_XFLAGS_MASK;
> -
>         memset(fattr, 0, sizeof(struct file_attr));
> -       fattr->fa_xflags =3D fa->fsx_xflags & mask;
> +       /* Pass the masks to userspace if underlying fs uses them. */
> +       if (fa->has_masks) {
> +               fattr->fa_xflags_rw_mask =3D fa->fsx_xflags_rw_mask;
> +               fattr->fa_xflags_ro_mask =3D fa->fsx_xflags_ro_mask;
> +       }
> +       fattr->fa_xflags =3D fa->fsx_xflags;
>         fattr->fa_extsize =3D fa->fsx_extsize;
>         fattr->fa_nextents =3D fa->fsx_nextents;
>         fattr->fa_projid =3D fa->fsx_projid;
> +       if (fa->fsx_projid)
> +               fattr->fa_xflags |=3D FS_XFLAG_PROJID;
>         fattr->fa_cowextsize =3D fa->fsx_cowextsize;
>  }
>
> @@ -141,15 +172,47 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FS_XFLAGS_MASK;
> +       u64 mask =3D fa->has_masks ? FS_FILE_ATTR_XFLAGS_MASK : FS_XFLAGS=
_MASK;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MASK=
);
> -       fa->fsx_extsize =3D fattr->fa_extsize;
> -       fa->fsx_projid =3D fattr->fa_projid;
> -       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       if (fa->has_masks) {
> +               u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
> +
> +               if (rw_user_mask & ~FS_FILE_ATTR_XFLAGS_MASK)
> +                       return -EINVAL;
> +
> +               /*
> +                * Pass xflags clamped to the rw_mask, so the rest of the=
 code
> +                * can assume that if a flag is not in fsx_xflags, it isn=
't
> +                * being changed.
> +                */
> +               fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask)=
;
> +               fa->fsx_xflags_rw_mask =3D rw_user_mask;
> +
> +               /* As per the comment above, no need to check rw_mask. */
> +               if (fa->fsx_xflags & (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZIN=
HERIT))
> +                       fa->fsx_extsize =3D fattr->fa_extsize;
> +               else
> +                       fa->fsx_extsize =3D 0;
> +
> +               if (fa->fsx_xflags & FS_XFLAG_PROJID)
> +                       fa->fsx_projid =3D fattr->fa_projid;
> +               else
> +                       fa->fsx_projid =3D 0;
> +
> +               if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
> +                       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +               else
> +                       fa->fsx_cowextsize =3D 0;
> +       } else {
> +               fileattr_fill_xflags(fa,
> +                                    fattr->fa_xflags & ~FS_XFLAG_RDONLY_=
MASK);
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +               fa->fsx_projid =3D fattr->fa_projid;
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       }
>
>         return 0;
>  }
> @@ -175,6 +238,178 @@ static int copy_fsxattr_from_user(struct file_kattr=
 *fa,
>         return 0;
>  }
>
> +/*
> + * Convert RMW input format without masks, coming from userspace, to inp=
ut
> + * format with masks, for filesystems that already support masks.
> + */

Sorry I am not fond of this terminology as well
It's not like the new API cannot be used RMW style.
I suggest to stick with plain boring converter names like
fileattr_set_v0_to_v1() similar to FS_XFLAGS_VER[01]_MASK
comment below.

> +static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
> +                                   const struct file_kattr *old_ma)
> +{
> +       u32 changed =3D 0;
> +       u32 new_rw_mask =3D 0;
> +       u32 new_xflags =3D 0;
> +
> +       if (fa->flags_valid) {
> +               /*
> +                * Assume that if the filesystem supports masks it suppor=
ts its
> +                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> +                */
> +               changed =3D fa->flags ^ old_ma->flags;
> +               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> +                       return -EOPNOTSUPP;
> +
> +               changed =3D flags_to_xflags(changed);
> +       } else { /* if (fa->fsx_valid) */
> +               changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> +               changed &=3D FS_XFLAGS_MASK & ~FS_XFLAG_RDONLY_MASK;
> +       }
> +
> +       new_xflags =3D fa->fsx_xflags;
> +
> +       new_rw_mask =3D changed;
> +
> +       if (fa->fsx_valid) {
> +               if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
> +                       new_rw_mask |=3D new_xflags &
> +                               (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT=
);
> +
> +               if (fa->fsx_projid !=3D old_ma->fsx_projid) {
> +                       new_rw_mask |=3D FS_XFLAG_PROJID;
> +                       if (fa->fsx_projid > 0)
> +                               new_xflags |=3D FS_XFLAG_PROJID;
> +               }
> +
> +               if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
> +                   fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> +                       new_rw_mask |=3D FS_XFLAG_COWEXTSIZE;
> +       }
> +
> +       /* Make sure we're only setting the wanted bits. */
> +       new_xflags &=3D new_rw_mask;
> +
> +       /* Mask aware filesystems shouldn't use fa->flags, but just to be=
 sure. */
> +       fa->flags =3D xflags_to_flags(new_xflags);
> +
> +       fa->fsx_xflags =3D new_xflags;
> +       fa->fsx_xflags_rw_mask =3D new_rw_mask;
> +       fa->has_masks =3D true;
> +
> +       fa->fsx_valid =3D true;
> +       fa->flags_valid =3D false;
> +
> +       return 0;
> +}
> +
> +/*
> + * Convert input format with masks, coming from userspace, to RMW input =
format
> + * without masks, for filesystems that don't support masks yet.
> + */
> +static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
> +                                   const struct file_kattr *old_ma)
> +{
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       u32 new_xflags =3D fa->fsx_xflags;
> +       u32 new_flags =3D 0;
> +       u32 tmp_xflag =3D 0;
> +
> +       /*
> +        * Project ID was already supported before masks, but FS_XFLAG_PR=
OJID
> +        * didn't exist, so allow it explicitly.
> +        */
> +       if (rw_user_mask &
> +           ~((FS_XFLAGS_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJID)=
)
> +               return -EOPNOTSUPP;
> +
> +       /* Do RMW. */
> +       new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
> +
> +       /* RMW filesystems expect to not have any globally read-only flag=
. */
> +       new_xflags &=3D ~FS_XFLAG_RDONLY_MASK;
> +
> +       new_flags =3D xflags_to_flags(new_xflags);
> +       new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +
> +       tmp_xflag =3D FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT;
> +       /* User didn't turn on any flag for extsize. */
> +       if (!(fa->fsx_xflags & tmp_xflag)) {
> +               if ((rw_user_mask & tmp_xflag) && !(new_xflags & tmp_xfla=
g)) {
> +                       /*
> +                        * If the user wants to clear one of them and nei=
ther
> +                        * is set after the RMW above, clear fsx_extsize.
> +                        */
> +                       fa->fsx_extsize =3D 0;
> +               } else {
> +                       /*
> +                        * If the user doesn't want to clear either of th=
em OR
> +                        * the other flag is still set after RMW, preserv=
e the
> +                        * old value.
> +                        */
> +                       fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               }
> +       }
> +
> +       tmp_xflag =3D FS_XFLAG_PROJID;
> +       if (!(rw_user_mask & tmp_xflag))
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +       else if (!(fa->fsx_xflags & tmp_xflag))
> +               fa->fsx_projid =3D 0;
> +       /* Strip PROJID now that we've used it, old format doesn't have i=
t. */
> +       new_xflags &=3D ~FS_XFLAG_PROJID;
> +
> +       tmp_xflag =3D FS_XFLAG_COWEXTSIZE;
> +       if (!(rw_user_mask & tmp_xflag))
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       else if (!(new_xflags & tmp_xflag))
> +               fa->fsx_cowextsize =3D 0;
> +
> +       fa->flags =3D new_flags;
> +       fa->fsx_xflags =3D new_xflags;
> +       fa->fsx_xflags_rw_mask =3D 0;
> +       fa->has_masks =3D false;
> +
> +       fa->fsx_valid =3D true;
> +       fa->flags_valid =3D false;
> +
> +       return 0;
> +}
> +
> +/*
> + * Handle converting between RMW and masks formats based on userspace an=
d
> + * filesystem support.
> + * Preserve unchanged bits from old_ma.
> + */
> +static int fileattr_set_convert(struct file_kattr *fa,
> +                               const struct file_kattr *old_ma)
> +{
> +       if (fa->has_masks) {
> +               if (!old_ma->has_masks)
> +                       return fileattr_set_mask_to_rmw(fa, old_ma);
> +
> +               /* Both have masks, pass the request through. */
> +               return 0;

This is where the single has_masks bites twice.

fa->has_masks is supposed to mean "caller specified AT_FILEATTR_MASKS",
but for in-kernel get+modify+set callers (ovl_copy_fileattr(),
ksmbd_vfs_set_compression()) it was set by vfs_fileattr_get() of a fs
that reports masks, so their legacy requests are passed through as
masked requests instead of going through rmw_to_mask().

For ksmbd over ntfs, FS_COMPR_FL is not in the rw mask, so it is
silently ignored instead of failing with -EOPNOTSUPP as ksmbd expects.

old_ma->has_masks is used as "fs accepts masks in set", but it really
means "fs reports masks in get", which is the problem Lauri reported
for ocfs2.

As I wrote in reply to Lauri, these should be three different
properties:
- caller has specified masks (AT_FILEATTR_MASKS =3D> has_masks)
- fs reported masks in get (masks_valid?)
- fs can accept masks in set (accepts_masks?)

That last hint is the one that would help Lauri's case and read-only
btime and it remains vfs internal, not exposed to userspace for now.

Note that, as you have seen for yourself in the FUSE bug that you
fixed, overloading the _valid hints for both directions was a source
of bugs. If the _valid hints were split into hints from the caller and
hints from the filesystem, things might have been less confusing
(but you don't need to change that now).

> +       }
> +
> +       if (old_ma->has_masks)
> +               return fileattr_set_rmw_to_mask(fa, old_ma);
> +
> +       fa->fsx_xflags_rw_mask =3D 0;
> +
> +       /* Initialize missing bits from old_ma. */
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FS_XFLAG_COMMON=
;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr without AT_FILEATTR_=
MASKS */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +
> +       return 0;
> +}
> +
>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -185,17 +420,27 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 rw_user_mask =3D fa->has_masks ?
> +                          fa->fsx_xflags_rw_mask : FS_FILE_ATTR_XFLAGS_M=
ASK;
> +       u32 changed =3D 0;
>         int err;
>
> +       if (fa->has_masks && (rw_user_mask & ~old_ma->fsx_xflags_rw_mask)=
)
> +               return -EOPNOTSUPP;
> +
> +       changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & rw_user_mask;
> +
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));
>         if (err)
>                 return err;
>
> @@ -204,21 +449,21 @@ static int fileattr_set_prepare(struct inode *inode=
,
>          * namespace. Enforce that restriction only if we are trying to c=
hange
>          * the quota ID state. Everything else is allowed in user namespa=
ces.
>          */
> -       if (current_user_ns() !=3D &init_user_ns) {
> -               if (old_ma->fsx_projid !=3D fa->fsx_projid)
> -                       return -EINVAL;
> -               if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
> -                               FS_XFLAG_PROJINHERIT)
> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
> +               /* Caller is not allowed to change the project ID. */
> +               if (current_user_ns() !=3D &init_user_ns)
>                         return -EINVAL;
> -       } else {
>                 /*
>                  * Caller is allowed to change the project ID. If it is b=
eing
>                  * changed, make sure that the new value is valid.
>                  */
> -               if (old_ma->fsx_projid !=3D fa->fsx_projid &&
> -                   !projid_valid(make_kprojid(&init_user_ns, fa->fsx_pro=
jid)))
> +               if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_pro=
jid)))
>                         return -EINVAL;
>         }
> +       if ((changed & FS_XFLAG_PROJINHERIT) &&
> +           current_user_ns() !=3D &init_user_ns)
> +               return -EINVAL;
>
>         /* Check extent size hints. */
>         if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode=
))
> @@ -250,6 +495,13 @@ static int fileattr_set_prepare(struct inode *inode,
>                 fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZIN=
HERIT);
>         if (fa->fsx_cowextsize =3D=3D 0)
>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
> +       /*
> +        * No need for projid here, because
> +        *  (xflags & PROJID) && (rw_user_mask & PROJID) && fsx_projid =
=3D=3D 0
> +        * should give the same result as
> +        * !(xflags & PROJID) && (rw_user_mask & PROJID) && fsx_projid >=
=3D 0.
> +        * but it depends on how each filesystem wants to implement it.
> +        */
>
>         return 0;
>  }
> @@ -283,21 +535,17 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>         if (!inode_owner_or_capable(idmap, inode))
>                 return -EPERM;
>
> +       if (fa->has_masks && !fa->fsx_xflags_rw_mask)
> +               return 0;
> +

I understand the logic behind zero rw_mask means do nothing,
but it looks to me like setting a trap for programs that read from
old fs (zero rw_mask) and set the same fa blob to new fs.

It is a variant of the caution clause in your patch 5 doc.

IMO, AT_FILEATTR_MASKS should treat zero rw_masks as EINVAL.

Alternatively, I hate to change everything again, but maybe we made
a bad choice with AT_FILEATTR_MASKS, because using
FS_XFLAG_HASMASKS may have been better for all the
backup/sync cases?
I leave it up to you if you want to explore this alley.

>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
>         if (err)
>                 goto out;
>
> -       /* initialize missing bits from old_ma */

Is this comment not still relevant in this context after get of old_ma?

> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       err =3D fileattr_set_convert(fa, &old_ma);
> +       if (err)
> +               goto out;
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> @@ -390,7 +638,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -399,7 +648,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
> @@ -424,6 +676,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>                 return error;
>
>         fileattr_to_file_attr(&fa, &fattr);
> +       /*
> +        * Caller doesn't know about masks, so it also doesn't know about
> +        * xflags added in or after VER1.
> +        * Zero out the masks and strip VER1+ xflags.
> +        */

See comment below on FS_XFLAGS_VER0_MASK

> +       if (!(at_flags & AT_FILEATTR_MASKS)) {
> +               fattr.fa_xflags &=3D FS_XFLAGS_MASK;
> +               fattr.fa_xflags_rw_mask =3D 0;
> +               fattr.fa_xflags_ro_mask =3D 0;
> +       }
> +
>         error =3D copy_struct_to_user(ufattr, usize, &fattr,
>                                     sizeof(struct file_attr), NULL);
>
> @@ -443,7 +706,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -452,7 +716,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         error =3D copy_struct_from_user(&fattr, sizeof(struct file_attr),=
 ufattr,
> @@ -460,9 +727,9 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         if (error)
>                 return error;
>
> -       error =3D file_attr_to_fileattr(&fattr, &fa);
> -       if (error)
> -               return error;
> +       if (!(at_flags & AT_FILEATTR_MASKS) &&
> +           (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
> +               return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
>         if (!name && dfd >=3D 0) {
> @@ -479,6 +746,13 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>                         return error;
>         }
>
> +       if (at_flags & AT_FILEATTR_MASKS)
> +               fa.has_masks =3D true;
> +
> +       error =3D file_attr_to_fileattr(&fattr, &fa);
> +       if (error)
> +               return error;
> +
>         error =3D mnt_want_write(filepath.mnt);
>         if (!error) {
>                 error =3D vfs_fileattr_set(mnt_idmap(filepath.mnt),
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 09e32b84e02a..fb158269b4ea 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,11 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_VER1 40
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
> +
>  /* Flags shared betwen flags/xflags */
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
> @@ -35,6 +40,10 @@
>         (FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK | =
\
>          FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
>
> +/* Flags only for fa_ fields */
> +#define FS_FILE_ATTR_XFLAGS_MASK \
> +       (FS_XFLAGS_MASK | FS_XFLAG_PROJID)

I think these two similarly named constants will be confusing
for coders and reviewers and the special-casing of PROJID is
a pain for documentation.

How about FS_XFLAGS_VER[01]_MASK?
Do not define FS_XFLAGS_MASK so each macro
user will need to be converted to use the correct macro.

Using alias FS_XFLAGS_LATEST_MASK could read nicely
in some common helpers, e.g.:

        fa->fsx_xflags &=3D FS_XFLAGS_LATEST_MASK;
        return 0;

explicit VER1 could read nicer in other helpers, e.g.

        u64 mask =3D fa->has_masks ? FS_XFLAGS_VER1_MASK : FS_XFLAGS_VER0_M=
ASK;

Thanks,
Amir.
