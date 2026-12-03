Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313576;
	b=r4nNV1P03bhR4HU5a3+RrVxgaV5uy643e/WM0seki17mZs5kSeJWoSurPkQYdtzZhVmq
	 4SgW0rGKvXYarcVCFjC+irGFMolgwKmAUJv+FF1xa4ga3IyW8tzWnnkTjF55burtZPJ+e
	 eaK1ZpQoGmIB8ffd7k1csZNADmtnIrOCz5f8hhhmLrJ7+/xxf5eQ/JgpanTFFcZjUXu3M
	 A+mebdLeerfbMxx48af25E3ah4MgMstLrLThavBJ8fAy2zaqH18XsgaEphDL4DAlz+Qsl
	 jwxT4u0ZzMLWSxiJ4vOU11qJnFfwvg1faxYr70avdc/62c2h7kZ9+uplAtmbiI3iqcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
	b=PgG/O7Ljbtup4yh1ku/uy6EeVaTrPVj1nWsO96f77KP78e0Xu8pZDxJv/rmuq80+1hF2
	 S9fq8aK9WyfAlBmjfyz5sSIX+1rrIFyd1oH2YawbQxoAeGRdvLi1qw5I98tNlQRziP4+n
	 Bhz7TY7LqNJtQlIUjT7qvTrfUrBOcvuRjHNzEKW4CD7/eZND8OW0WGDDHOB2Lv6R9fvLJ
	 XAfLEY9j/G1XlykQcEJHeoXa7xZxkHi2u80h5r0Wgsw5qHBoeHndumyiMoGAxQOFgJwwB
	 FOCuIJM/jO+TjhnnXtw/yk5slFFVgBCoFv7+4YxrbzD4wFlcDDZU5LdFvZpWz5ECL3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580AD606A690
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580AD606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso294666b.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 07:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313575; cv=none;
        d=google.com; s=arc-20260327;
        b=l8zvT9nZ0YGD9KV8vgi8aZiOyvL27B43VQO279eN+mmNypfoN4wNodS200r2nI+1dj
         QPBzZ7H3s1VeNyhuCzyyZXRSx5XHm35VPkx5Ji75WjnoCAX9RJ3gP2NaxjSHbLlwVsDF
         qE5l7HFKmK1D5ty26GEKqn55jROO35nHy1fpaT4schW25Tt7juUbuPvvJtSZAQZioVjm
         rh3/GHO53py9E8agd/0XmlP+rzyQFv7j4v7ZnBNLOqvV55VqsuoYWF6Fz9KxJ54+A5Lc
         y+z4sreAfoImAja/l0lpTUxLig8iJOVsR8WMGKPsG0pPrrGlO67zXLctbbexGEMSncGG
         gzYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        fh=DLUpEEnQUuFcB/s7Z6Vu03BaT6jtCEZNH2xdjExyDBI=;
        b=AIoVpiowV5JYmJAdzV8e89shi38Zp+X6A1s6Wc4HNCYwaqtfGsGRsmPJ8kMXPjZNbl
         GpWPeqsklLlpf0DbhBeZa7JUYYSMkASqti7APJyaF132y7RRkC0YrhQ6dSQ2sMbDH3O0
         6LM/sWgoilwD8nltP0AyeVPE8atpuypyysMwhzFUIWSjKURIUc5HpdIgtFI/X+3yov4d
         tgSw3yIKDN971KRET5G410XTJdEs/VZL2felmmLtYRfs0hz5yu22u9Z7Y8KHtEQZo3/J
         97t7EPtvLPu0JcJi0YmcJP9KRfZfABt/FsaARYsXAaqw+NaxloGTMFWKNu4FOzuCEyTx
         RAkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313575; x=1796918375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=M+Nfe4pEQ7Xb51XPsjCUcMZnmQLHwr1FrAopl7VlLr8035K3ISf18f1t2RdylVIb6Y
         JaFGMXEkz58LfiFjkXqA3Lb0t/wfj0IhHEFx7xfi2cvyOnwBdOmDQUsdpaMHEx2lu06m
         uHaR3OIvYo5Wdqb3K1FVUi4vGINuXHZGx63Z5ZSxhFpe7tvxPdE4whSXovUBrNyQ4IzA
         9c48DiQ1ltc6WicLiR1MdzUk5o1yzHshvqdyezDNWnrmZ/yQWhnHVx/vmenu86+9ntPN
         i4OLjIDtjm/tMPnYugyIYPRwSBGncJsk12DTr6DTN2A/BYFgYOCG//WNgbLWI9U2Bhz6
         sxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313575; x=1796918375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=MLjT/6GN4LPM1HsVPEjwBQ3nxlFuIVkqbcQUz0O4bsvSWigonyoBat/fBUy3FBIeXe
         EUtos8w4aCAE2YRTLnYgn46fx9JuPC49lII/mqDbLHHZu+cZS5hOBypT7Ze3cIHMFf8P
         jeHoQbrcDDsbX1W4xc0gYvBkftM42NyKvNApT7yxVp52iab1VsnP/cWahtH7fnXs3arI
         z03v0gnHGZQ3Xci2bHcyqlUXzFC3nN3BGeTN1LGVxHXFtVN4t8BfHDvPAPgySi26MI+x
         SPo4IOJTdS1R49y7c417vboJM45f9n6ALK0S9Elk0/1Q3X547gsZ64+bLR9pWvfm7nqc
         TFTA==
X-Forwarded-Encrypted: i=1; AL+hErEqyJ8cYAnKvHmrYG8M2U6Cew3cSrFQVNBgWc0As8CsYfmoMoNNclTsgJJPAlSTA40XKSoaOs/wu0rmLGq3@vger.kernel.org
X-Gm-Message-State: APuU4Z8776c3T0rkoj3oV+X5bb6GBTvgc2nF5Sdi2IWC7WqaC3G3d4pi
	M79E2lbMLju1RLAiOl3fiQt7I9z74vMKamYrqfdknPX66sPcHUj/KzkUEHpapJoWlHs8C6ERn+L
	McRMgmgoML6bjW4jRafD61DRsP0bWArQ=
X-Gm-Gg: AZFdTZexpn4oQmvrghhnsyVAiZIzYRSiT73W1UDUZk23oCFkcPnd93h+pLL+Ysnk4kD
	yBYccG+L3OXU/tfxGhjifQ8dFAKkL539vJwJj7kM4D/F04J/mY1+oVWoaGruyuII+kxoFx042C5
	lAxKxsG1e+4kjFM1uL5QKiwSDF95F4lY+cWAo50eB0jxpiik1kIuyT2hEXwWz3aa3UaJpP05D18
	fkTP7eC6sbF5KuzegvUloR0NQo+0xHtdjgl4TQ3byX9x7VsguryQ1pzb1HjQmaVeabSxuzbItt/
	rtOef6XCompwq2Dc8rRp1KGMwGjwqw5Rz89ywhau4vYHRVzIeCINptmsSQQYAXU7uuNNiaSa4p+
	0rW2tcJP5COUjVz/9kdp8xNoR3gTpKai0j2hO0eaAP4yURGi4ylODGg2fEnhzMisCn86dsQ==
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2816276966b.9.1796313574544; Thu, 03 Dec 2026
 07:59:34 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-5-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:59:23 +0100
X-Gm-Features: Aa3M54rFhYPTNl5dUXcJuvF5kiXBk057U0n_xXrge0mxmYPmA0lwYxkoji4PlDM
Message-ID: <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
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
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading fs/ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           |  8 ++++++++
>  include/linux/fileattr.h | 18 +++++++++++++-----
>  include/uapi/linux/fs.h  |  2 ++
>  3 files changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 3b3e84226f71..5e8979e2bb44 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4db19556981a..898511c04f3f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -8,21 +8,29 @@
>  #define FILE_ATTR_SIZE_VER1 40
>  #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD, COMPR).
> + */

This comment ...

>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
> -/* Read-only inode flags */
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */

... and this one are very nice explanatory comments

THIS patch does not change their meaning it only follows it
for adding the respective flags.

Would you consider adding those comments in patch 2 which
changes the macro names and adds an explanatory comment to
FS_XFLAGS_MASK?

In either case, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
