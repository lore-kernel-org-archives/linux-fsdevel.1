Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795947132;
	b=Q+jOl0qkuHo2MdGJYbU/Bg9amfC/bybKCHet155pb7kesOMjYZ2cAXs7h15PE8PP7ZPq
	 d0qTwLKc5m30iIEXSMvI+qwXzJcpVU5jnHUGa+XO4z47U3zF026uqUHa77c96XzYFU76t
	 OAR5fBbj8ar5izdTOavpznFyvqOPBX8oGCVDmuXIeotUfNQGABoMFenPf6p8QvMYPKlyZ
	 DI23bM/1MMRCI48wGzhZrOImLTTg6eDOPi1kKzkcke03RoURin+w6k++961EWl8ixoaeu
	 C0weHovj3iTTCJ4O0q6gvTkbBt+v88sPObK2MwclbeWa6u6ROXQ8ZLbPhLAwplNmE2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
	b=hfxMcsJVehlZAHorWq2aI0YQSLt2BwQlCPHMbelI/ZSgB35jA4EkMH0RsP1dbcjvxcoW
	 lW0+wQmZ2bSeKfYXvzT81TEldQT21FFMq8/b1NPd+PRDIWU5lioepZwhLk2fmu7MyQwFa
	 Qfho/l0bANtTKkn4yDiujZoqz6nLG3txSInHP005Z6dCI243zx/v11GrLU6UYL7j3b4jG
	 ZMzSZy7nGKwt6JrhwDwflk6bj124f4oUTLX2jaQQWyQNeYQSJ2u33ym5rduTX4FRZ+O3i
	 NwSDZZkQMPwYxvSdYm3njQTrwcKylVz5ePyhZ7WDZWZc6LXb2E4A7mZz7dPH3Q3Q7zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ost049hh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BA2606A336
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 10:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43BA2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ost049hh
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so11250703a12.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 02:12:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795947130; cv=none;
        d=google.com; s=arc-20260327;
        b=YkiiUJJ+ElgHxNxjLtu8M03R54f2Tgj9iW02cYVcs16r0ikIPn7WpvnescmklwUreW
         TBzYGif30Ws4rjMW2w3TaHuSaWIWLUEexeOXviN9K2OhACHR5u5QHZNNrkf0hNHpRjAk
         98U7SuRizn12AaiSI9zDBnuWMltk20RVxi6ld4UiKiIZrnGJcEos9ttWwaXtxPgzwJDc
         9HQjhnhxhyzCZ0URbQnF/tJIEMMmoBbSQtxgLu8q3FpI3zVr8iE0LQR/jUu4ODU98vSJ
         TyY0CE9x6XAEsgxKk499dYUpzCNX98M5YWEV4bXEDB7+gCQaV2kUrHqEni/Tptpc4LBv
         XAaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        fh=smmi6OkAbvLCEGXFrUrPeyfPDRQsMhpBEUEMfgkJ8a0=;
        b=GCB2uc8xkua8KTt8nJSQZkBRRA6brnEzX6goBZdCf6SdbyI/maBPFPhN8FICx1v+w3
         XtOtZ+K/t3FYwY0BC0nOh9ZhBEHfeKzcC9D4/R47QCmDekKGtmf6Hil7mTUTunR6JXU6
         fBbLQOsx/nyzES6mOVY0JlUOQ8EDdrVOcLMbwPr27DKMrXH+CsP29PLa9OXlwmz8UaT9
         D/kF/odwJQUWhKtc0ew2oNvWiiuC53lK+H0E1MNT+x/fVoN09Xirsojt9hHxd75QXhTO
         FzZo6Prqka5BHvikX0OKa2773HTcJ+fbdcG8Gt30ZcMr0FTLrQFqccecS6JNXbdunVij
         EGAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795947130; x=1796551930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=Ost049hh13Y7XUgV0vy3aUjTIBqEWCQNgQ2Dl0Kj5KPCjPMb/KJGSxERdTG05lYb16
         PUCVV6TSnH1kskNR8faj/V2QqZ3dFTsMmyOxqI5gg5AcAwskWWfmDhufqbILI9xhEjf1
         LnSgy24vjUiOto6iNxIui6MTSMtLoJfNwVrrMt1+5s9NvFTSoeC72NVPptYIA9UdmJD2
         7XBQF2HdF3Op8ZpgTKR3hvhniBVMOQmHH4Ees+qLHx4gRVRVR23PWOEOILa5oLfH4Nv7
         ibwMvX+wd+9E4gyRa1dY9ITQppOPxb9b4htFNSvOLxvqpkW/1t1jyeJhDwBQYnUK/Z1t
         4xcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947130; x=1796551930;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=qtY2zYGWlFOKPtaduParFPPbMZI8nu7IGdE1fR5FsF4RymOXu9ayP4MFasmpXk4xug
         +bfJZOMu9T92GHthCtkLdtYQ0llNtHBbz4vt9sPky36du8pC1yRIxMPmZpQwvPr5c1Wl
         m43yuxHjC2+62bg1YTWbH0OVWFT3f8MqKQPhHIBOWARp1UmpKYGc4M98RUd1xxoKX1+T
         TBx169Blxc52RhQBjJ9/LIJNuwV5xqFjN2d27RoeegChXrDAoW/08uZtGYp4c7UcC8Zf
         gT8DGMU3PnikxmD1ouT3bqQOUjjHvewBID9qR46ifi2Wisly0NulBrhvl+cHbYh3OhVd
         bpJA==
X-Forwarded-Encrypted: i=1; AL+hErG6p3akfJniChRMshr2fhrJOfrcSTLmgH3asgJ/ceuImJkNDKiwg5D/AeL633jXnF3Eogj2SgVXzXWoHxIM@vger.kernel.org
X-Gm-Message-State: APuU4Z8QkYhdHicxsObWFzWkT3kdw4kgVmij2oA0catbDF21yQYx5Vwl
	QOTs3WgeDnExlF+q815nX6OjgmAIf1BK6243fqgQand2WW11fdaVhu3WqLOhi+gDEiCeD03vkY/
	KvNqYBW+vpOegBsl8HERPKpGnc3dE24s=
X-Gm-Gg: AZFdTZd8wY5DkKRQfs/xji2K/M4I3333DXMe7ArhY+sm/4ZFKVP9BBc0kfjxNko0j2k
	MGbf1roG97HFc6DJ6BglFCOvcXbM5sHJW+lAhlmxXNlSNWwpfiQQ5uW+bH/B7D2xcClf2Y3J1xZ
	o1Y6L5cLNTSCpN8IXfWL1BOVxvsx6eP/mnroRgSvAGfZFMVHoiCzGDuW15T1/c2zBFIq3AywQ60
	jd8dtK3ppLLaycbPf6aakKt3JtosGganflNBnxTjJSaVjyvF0Snfndxrb74sVE0wzYX887d+vgU
	3YgoQz4GYrpz8FP5b152jkO78E4VqJavIvOj7xLYedENmGumR0ubPHkabR8SLnAsvthvU8OPT9F
	UNkS/gRVZV/uoLXP3fzfWy4TxfnhQOYnBolAnZBUjWAuG46RlDmORue/qtCx1hXJbjQ5wliu7j+
	nexOxKfMQGCeXL+UYn
X-Received: by 2002:a05:6402:1e92:b0:6b5:87b1:ba05 with SMTP id
 4fb4d7f45d1cf-6ba37ed95c8mr20726566a12.39.1795947130192; Sun, 29 Nov 2026
 02:12:10 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 11:11:58 +0100
X-Gm-Features: Aa3M54pBYVC0O8SwhUgrGPIzNG-WkF9MnzZAINXdFdqCd93ragdZFmkN5O2wwNI
Message-ID: <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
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

"vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"

This is not the best description of this change.

A better description would be

"vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"

Which is exactly the behavior change that I asked you to spell out.
You spelled it out in the cover letter, but not here.

The commit message should also mention FS_IOC_FSGETXATTR
but for brevity the subject above is enough.

> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> for some filesystems and read-only for others, to avoid breaking
> existing filesystems.

This sentence is very hard to understand, because it is missing some
important information.
The CASEFOLD flag (and now COMPR) is only read-write via the legacy
SETFLAGS ioctl and read-only via the xflag apis.
Also in your documentation patch, you list them as RO/RW which does not
fully convey this meaning.
Don't forget why you started this patch set - BTIME is also going to be RO
on some fs and RW on others, but in a very different category than those tw=
o.

>
> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> all filesystems.

... in all the uapi flavors.

>
> Also update vfs fileattr_fill_* helpers to convert these two flags as
> well.

That's backwards. It's not the "Also" it's the main dish, as my comment
about the patch subject implies.
There is no "Also" in this patch - it does one thing.

Thanks,
Amir.

>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 8 ++++++++
>  include/linux/fileattr.h | 7 ++++---
>  include/uapi/linux/fs.h  | 2 ++
>  3 files changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 5d3834f4405b..314d779e41d6 100644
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
> index fb158269b4ea..9a8de4190133 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -12,17 +12,18 @@
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FS_XFLAG_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
>  /* Read-only inode flags */
>  #define FS_XFLAG_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
> -        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
> +        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYP=
T | \
> +        FS_XFLAG_COMPR)
>

The addition of FS_XFLAG_CASEFOLD in FS_XFLAG_RDONLY_MASK and not
in FS_XFLAG_COMMON left the code in a very fragile undocumented state which
took me personally a lot of time to figure out.

Let's please document the meaning of these macros better.
I propose something like:

/*
 * FS_COMMON_FL/FS_XFLAG_COMMON are preserved through RMW
 * cycle via either uapi flavor.
 * They may NOT include flags which are read-write via one api flavor and
 * read-only in another (e.g. CASEFOLD, COMPR).
 */
#define FS_XFLAG_COMMON \
...

/*
 * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
 * The respective flags may be read-write via the FS_IOC_SETFLAGS ioctl.
*/
#define FS_XFLAG_RDONLY_MASK \

Thanks,
Amir.
