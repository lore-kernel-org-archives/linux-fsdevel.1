Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313655;
	b=xvAzWbIxxW4QsixcgJomYaC2CZuEvT3jGewsRP2ikmGpbGxk7kD425idWd64ZqLrJPLp
	 W4uoVb8Ez+9Z7oHpGXp6UduVisloPupW3k0JlvLUO/2zLV9naV+OpOQz4FLbhGcm/R0Zn
	 Kr5d7N5WhH8Pz/kwYIu7U/UZlS/fBO4aIy1Z4Rt7AmclgNCs9SM4Eltf46DumGWrkZbs6
	 PyXmiWsYZsOwJHeXwDawbKKvqVR92TMBkI5FzEKS+WSVf8PgJVSnSs8rvYZR5EAlltkPI
	 PyTM3+VfzMjao70zo4/GcxXafc96wW8hJC/ZZd3Fkk/uaoKR4fbA385BEjnUqVBYpSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tJ3YXUf+9MkB1u419bWNMVoTbE4Bb/Hi3cXvmlDzCwk=;
	b=2/wYNddoQgQ0YYvB8FI+y1B9jaEriXaFUW3Pl/uyX8CKmxV0uvRjDQGAG93zzAj4mPZE
	 /6XGmkm7jmljwtWs+0oMB4LsmTwOuFNNwXlMdNykevZtLO54NNHMQ5nLu04wek25mScCz
	 mNkqUoTNqgPKUsq3O9G1VX7uMbkqU5iuohAxIcEBnayH5taS0o1U9wQ8WZ0fx8/ROUvaB
	 /PiQsqH25yOTaWFrws7YkoYSw8IOrtk4wRXcwl62YVGuOcSyhp9HOKcF60gcbml6Hr8Gq
	 B5GQokndlXZMf2CHuKbGlAli+Hj9jSatO2JKtYRdgPuW+3Qx1NEwK9024pduizMdRPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxuajLSH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D43606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 16:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D43606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxuajLSH
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so199549266b.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 08:00:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313653; cv=none;
        d=google.com; s=arc-20260327;
        b=YeWIC2XTlly9bu0CCtX1f/kmKCMtse3NkBteBVxeQVeUY1DTk9FJOL1XciOFzwkBE6
         V96cIWvjffp0gT2ROMbfNSOU60yzRlBmXJmsCTvy9fAcIy7HA0wk9CSDHOgfmWx5OW0W
         ShoVu2ramHlw3bA3BO+g9L8mZY/QkaDSprEZ1jExsyGt/0M2t2/q1usxYdiJwxgUCReI
         Mg7Ia7Z6+HjP/awM+hTWWf6HxZeU7SXdkaX8i2Q9JT0oGKRdpFcuPYW0R8F5JlVWIlwh
         s5K9CLdynZMZp+oV76hb0kwVetaLGABw1MhPrcJFrDnnUC7eGiYXaIEF49TeGDynW4hY
         KAaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tJ3YXUf+9MkB1u419bWNMVoTbE4Bb/Hi3cXvmlDzCwk=;
        fh=vYaw3AZeMoyJ+TaZIbdaB9SG4Y/2mr2qL8uzA6PE44M=;
        b=PCWHrnLThKuar6YEtXGcDtff6yY1JvX6/zZMIBVq5VhIA21gZreqgpJ6kO10bY54uJ
         BL39UFgPqb//jT+jl2Z+S1UgKoa++5dHCyhVd9RZffHj3B12WB2PGWvFwMgIgp9yUyxK
         /J2hvekS8S0AvRGp6Dlmq1/903UBnjHmz9xLGHVCMrCuwl96AGEvdDNwdnLi/U46UBwl
         v+V5IYLlOmxNaMstuxC0iussa4I7zU14Hcm4pBaJJrA9+vkStaMDiueZ3R3IIgRcb/BK
         nzxvHMVJqoj7YjbCcuIhyQjk42D/+/ht9P1UeZ9RyMNsg4aJgMjvei5CSj+M8dnem8nc
         ruGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313653; x=1796918453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tJ3YXUf+9MkB1u419bWNMVoTbE4Bb/Hi3cXvmlDzCwk=;
        b=YxuajLSHUyNFEMyVGTRB+bagSEb7mt65mC4dqux5864soH17WWA0iegPdLlKjAnkeF
         op5UDNUmwylRYjhXiQWAJlv8uwPND5zXvddA1ouwtI+qa2sAzJRnqMTYWQZX8rXYPcEK
         gPDw9TrNccfAoGkKJC7MI6UAvGfKrcqq+WXPOqeRDDtCU4XCzJFMHGtdrZPOXKjxCyrV
         BSikZmYnAe52aE+JSZCfvWw8H0McKeSuzfj9YsZM8zQPCz0RzykrKrmXO/2TCQtCD+7D
         yj5P3x0/vHA0B4MWdIUSUfwfSsIso5GSj8TtB1HVWjN7sU6zmMy2/2rcNRBh/Y2ryRyw
         J66A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313653; x=1796918453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJ3YXUf+9MkB1u419bWNMVoTbE4Bb/Hi3cXvmlDzCwk=;
        b=tpbPspXueIT3fLmiCFC+BASR2znxSUcOBsrkeLRZojCfEuIlniDC6zrfXmwvbxBjT9
         wroe724pErH5qAHV15uYLHMbwhNo3RLFnITzsJ4Y/gkRepENyMvx5F/q1FWR635oMqzw
         N4RHYatwmNyh+NUXGQeviQlegJhS5bPS7/TGKAT4S1QIAmMi94Z6eJChgsaBlmrnrpTb
         knOkZeShqJk4If3u6yXRt04UTZuWs7WGJpxWuFuXMtQlRHynwNxQ4q/ChC9So2J7dVnd
         41YazMUIWcyBn/0es4vn4uF3TJoNpjyivJX64p3xuqKFpX5ErV85WQYiK8hGNyw+8Fcv
         4S3w==
X-Forwarded-Encrypted: i=1; AL+hErFhCmMYnV9qWOb0YCRrf+coo0CLG3kIQZjI7vlbl9tATHq4Nbdd9Ar+nX03ve3aEGDokPmOOkNEfzEd4xhf@vger.kernel.org
X-Gm-Message-State: APuU4Z+vnh0smxZfrtDW5ixUVT9ezs5B5OAsGc7qRxJ7VxNikLZ43Gg0
	im2UF7Fd6xuvfaYB2kSgn+S6d9TBOnaBFULMgDNgC9+eRSKDIY7ph/cBJpKfgFn1wQdEKguaNpF
	M3oCu8abMnpeSgfMEkAoG95OuVJzw9+E=
X-Gm-Gg: AZFdTZf5NSq+yrFJrBEQ2fiwsDbGtWTwPGo+sxxkURJf4byQKXDBtyB9vsA+gD5TDtl
	IsQRxcyFgXlN25ci97yMKY9o278WUMr+TzBNDAKQUmrLvjIWvkDK8neyw4akfQYRItJUEcqjVuk
	ISsBdvLTvvBAM5CLcWg04VS0vTtTdTPwyqUVoI2uIAq322mHkhwJGlEslN6NA+8/HL6tcT8LvHX
	JPFXAC2Ca2hIzclkPi830YLaxa//ieAnuobrwootqHNH+fjhm5cUCbpmu/iIXmF8Wb/v5D+h+DO
	OxxRiGgEfL4jasUaB7pXpc8eVRnLb2lY10mOCFVOXq4iMj/KVYVhiX9QvoxSNHEVAbcLoQ0Ozf/
	ofVJf534H+wa9q2Irv4rmWFY+MSdzmxcVg5rZt6od9ViKA6tBUMcjgo1FA08XL8VzBl6KlA==
X-Received: by 2002:a17:907:e849:b0:c2e:62af:b6fe with SMTP id
 a640c23a62f3a-c5248fa192fmr212192466b.8.1796313653184; Thu, 03 Dec 2026
 08:00:53 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-3-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-3-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 17:00:41 +0100
X-Gm-Features: Aa3M54r_rdJlHf4DcDOhPDYAJ5XokgLQlmyU6bw4UwwizouDAbTvp3TSvXpCVTI
Message-ID: <CAOQ4uxiXeH55Y8_GVLeAwO0hreyP6Kcnbbyzx8NpB0cYK0Sk-g@mail.gmail.com>
Subject: Re: [PATCH v4 2/7] fs: rename FS_XFLAGS_MASK and shorten other
 internal macro names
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
> Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and add an explanatory comment
> for it so it's clearer which xflags it includes.
>
> Make the internal xflags collection macros' names shorter so the code
> that uses them can be cleaner and more readable.
>
> Don't touch the names of the actual xflags macros as those are exposed
> to userspace so they can't be easily changed.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 14 +++++++-------
>  fs/overlayfs/copy_up.c   |  2 +-
>  fs/overlayfs/inode.c     |  2 +-
>  include/linux/fileattr.h | 19 ++++++++++---------
>  4 files changed, 19 insertions(+), 18 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 0f2975c9b7bc..226ee34fde2d 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         memset(fattr, 0, sizeof(struct file_attr));
>         fattr->fa_xflags =3D fa->fsx_xflags & mask;
> @@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_k=
attr *fa,
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa)
>  {
>         struct fsxattr xfa;
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         memset(&xfa, 0, sizeof(xfa));
>         xfa.fsx_xflags =3D fa->fsx_xflags & mask;
> @@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FS_XFLAGS_MASK;
> +       __u64 mask =3D FSX_FSXATTR_MASK;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MASK=
);
> +       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
>         fa->fsx_extsize =3D fattr->fa_extsize;
>         fa->fsx_projid =3D fattr->fa_projid;
>         fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> @@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr *=
fa,
>                                   struct fsxattr __user *ufa)
>  {
>         struct fsxattr xfa;
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         if (copy_from_user(&xfa, ufa, sizeof(xfa)))
>                 return -EFAULT;
> @@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr *=
fa,
>         if (xfa.fsx_xflags & ~mask)
>                 return -EOPNOTSUPP;
>
> -       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK);
> +       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
>         fa->fsx_extsize =3D xfa.fsx_extsize;
>         fa->fsx_nextents =3D xfa.fsx_nextents;
>         fa->fsx_projid =3D xfa.fsx_projid;
> @@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, s=
truct dentry *dentry,
>
>         /* initialize missing bits from old_ma */
>         if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>                 fa->fsx_extsize =3D old_ma.fsx_extsize;
>                 fa->fsx_nextents =3D old_ma.fsx_nextents;
>                 fa->fsx_projid =3D old_ma.fsx_projid;
> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> index c147ad155b79..20f369863faf 100644
> --- a/fs/overlayfs/copy_up.c
> +++ b/fs/overlayfs/copy_up.c
> @@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, con=
st struct path *old,
>         newfa.flags &=3D ~OVL_COPY_FS_FLAGS_MASK;
>         newfa.flags |=3D (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
>
> -       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
> +       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
>         newfa.fsx_xflags &=3D ~OVL_COPY_FSX_FLAGS_MASK;
>         newfa.fsx_xflags |=3D (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MASK=
);
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index f1c6df39d0ae..92df4f5c071e 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
>  static void ovl_fileattr_prot_flags(struct inode *inode, struct file_kat=
tr *fa)
>  {
>         BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
> -       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
> +       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
>
>         if (inode->i_flags & S_APPEND) {
>                 fa->flags |=3D FS_APPEND_FL;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 09e32b84e02a..c26f70aaa3b8 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -9,31 +9,32 @@
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
>          FS_PROJINHERIT_FL | FS_VERITY_FL)
>
> -#define FS_XFLAG_COMMON \
> +#define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
>          FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
>
>  /* Read-only inode flags */
> -#define FS_XFLAG_RDONLY_MASK \
> +#define FSX_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
>          FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
>
>  /* Flags to indicate valid value of fsx_ fields */
> -#define FS_XFLAG_VALUES_MASK \
> +#define FSX_VALUES_MASK \
>         (FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
>
>  /* Flags for directories */
> -#define FS_XFLAG_DIRONLY_MASK \
> +#define FSX_DIRONLY_MASK \
>         (FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERIT=
)
>
>  /* Misc settable flags */
> -#define FS_XFLAG_MISC_MASK \
> +#define FSX_MISC_MASK \
>         (FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
>
> -#define FS_XFLAGS_MASK \
> -       (FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK | =
\
> -        FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
> +/* xflags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
> +#define FSX_FSXATTR_MASK \
> +       (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
> +        FSX_DIRONLY_MASK | FSX_MISC_MASK)
>

As I wrote in patch 4, I suggest adding the comments for COMMON and RDONLY
macros in this patch.

In any case, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
