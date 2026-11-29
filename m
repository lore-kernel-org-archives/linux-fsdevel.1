Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944741;
	b=XNHwK+uxwr5it6l2D2QguV2Y1CgcvvG5WF/jVRmv0lyvaK34nhqZMb9JY3pAPrQeJ/Un
	 rFPfM4ii795ZML6L4gedqKM7xnVGLcIjUBP5DPzrTHCB18GGpI7vY9qsTnwCbL3a/WiIS
	 YAXK0oKfS0VHZnFO8kek6QoKlsT1ZuRB6ToSZX7A91EBpgS6zP/8fh9VNUHZqRc8XyBjz
	 yhylVq1XQ/Ic3bHEGOtbRjddyq6Es2OfQiBAo1Iwu+NHd+nSKVrvFtDRtlrqXL0E56HRX
	 Lm2/qAl1xJqFzqbZgsuGhoL8QQXVGY/ZXCFYnLVGbQwlJQlG1LTepDVdkVobzpuWBSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
	b=c0a0vGvNBt0f14w3WbW0KcAzlZcSE2+KjI1HG9SgRL4a/H3Q2VKuMIuz6PMsA4x/dTTO
	 GrLnYgpw91+DuA/1kyt3ADKzJS4odlnnU/HtFY2rOqW0l86uReom54JakVEOmtHIGb3gv
	 OWWH3HQWHwck6JipqlgYh6nG/V+0x9OjwIq3lYncX6WxV27v5kHpQedXAYppxBjZoSfoh
	 0ONZ3ElDNEEc8IpU16Dj/rgJbEnb14uQIG/0Lt8iVjQ9tEHC8fdbIJJ0wlf+tiNRf5l4E
	 6FfmdtWoZmpSnbl9pOUlGf8xPc+qXnLd8ptw7+ujyTyceuujVQ1BCRIzSNm2jpKwWwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CD2606A327
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CD2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso12491242a12.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 01:32:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944739; cv=none;
        d=google.com; s=arc-20260327;
        b=dx1gn63At9Xo053YuHsl3Y41IuDhR8oN2J8w1E4OIk5MYzLFLHLtIia6bdDXBJZsx9
         ai0gmr++4PjQz0Y6AYTwPdsoc06TuW0JLacP2acprriUl7corSUrV0Sz4Mm7ALSACnPS
         p3ri2Xv9T5kelO2TFY/n1jEy/P75UPhgsHG0H2pOeHLyXT0ug2IqPTGRVwjbQlCxhtqG
         zS5EzMe90OHe7Jk7mj6/vmt2IcFEgcGindkunODB9CtOsMpUoOy423e8FUA41c4MOAc4
         93X5KlmcAC2XSJ2NpkSYSQiQBU8RKxQbFYhk4L4gD8eIXGa5KuIltugzIKrfybqGwiI9
         Y7kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        fh=01Gp/ARpXDvQ/0/E1JN3B2zQdMToa7ERWZJD1hog808=;
        b=BwHrARBQcIqL2PF7LlBY4JhmjBVEDqK9BoR6H4Z6jUVtUYlFajJvilVDO7ESm8Tae3
         yc2X11ev9uSbYlMIf5Zh0PZGNBox9Eeb65tAav4Z9IH5i7+Spc2odM/FqJpdEQdm+cQc
         CfaJkVU2eEhwqWiUpEHG1+Th7GBP39ZBbFVxDBnmttlGiY7AIMW3+HoLit08o+R+vJc3
         G6GMSygRmZsrPpJXjKEbankrZ+QOmAfRCls8n5euWdN+582CUvsCqFE29fPANmYuNTvg
         cPDGP/l5oUlgrHG94yJi6RP2W4BUVJxGToxybi15465DxnYPh2eU8xh51Fl/GnQNLnwZ
         URcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944739; x=1796549539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=0yAfXi16T0ip+wm5cU+rlwO3cHNLBwQR66WcFvCCNQbtePnArYC/ryROh/Mtd/a35o
         5cAy8hhQowvwgmETs85FnSGdtOGk6YJjl3DLBUa6yzBpwKUGG/Zp9oWZ3Y7Ln7SZI0Ni
         goIA+HhxrkbRW7sceC3/zirPbq0l21xQPnk8mGxkMC/NRfq7mINBdMVi29Ss9wjO5pHp
         tlXg1PlRyeuzMj6V/apEvsDrGDIhnPovhfnB10mXRcMfDP81bUIbB5qMU99QyU1KgSHQ
         Q64pirAkhhgJlydpWoT+u7wTgU6ceaKqTcCt1LdlwOp71+vPwSSo2IpDc+4cecATsJAa
         PtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944739; x=1796549539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=2YSuJrRPY+XtTiU39P00t6etwxnM6qT9LwF8Gbg+/RPQejrTC3h0oXmNT9iS5+JLR0
         ouyfw3ufUJ8kP8Z8/oNhtLh6IJZJWcEJI0TyJV0YQ0mkLUTb8s/8bNTDj1Xh4QcWk7rd
         5JXCyD5np59iyJlJtSYrYwNgjys/EfQyksj7c/zzu8cR0zTuMXpl4UCuKakfKph80iHt
         Jm7M/6zoTTjLtqaWb8W9oeJ6E3ni1kfEPjQwRB/zxhSpo8d+dwbkhWKBEw/TbLTNE3uX
         AjRhCUAnK2InUe3pnkHxNsgyMnArn0oPkwv+6Eie2Yeedb3k8sz/2Rd0shmR0KVvcnuR
         PIhg==
X-Forwarded-Encrypted: i=1; AL+hErFSQ8/ZjQoYk/eKuzG25gS7XH1TdZ8If6tQ7/go7Dn4xQb584+F36+sMZnfRp+Ljasv7x66jTuTAhngYnC8@vger.kernel.org
X-Gm-Message-State: APuU4Z9gZ07sovI4DhDbyZHDSBpzzSqgRx9C6p9TzpA8pgOzc26jZwCP
	jMiBveCbzK7U3v7mj+FP8eMYxAmEzAnjjiebUJ0BxMlh9F6It6MuwXS0KOJ8dVvcrqysiGCp9/X
	75DFPbWnsKXB3imokRtUBAX0usfbbu1c=
X-Gm-Gg: AZFdTZeKwAnX5Ym+1sXEDrTyzXx/0Mi1QvlSysFy6WOjp8VVhsCW3j15nQ77p8QNZbe
	eC9GUNfOYtYJ3pFEH3DX90PKp3e/cQFr37hIm7EHWSvq4tT6w1UevEe29wfRZMiGxgcDXeGk5/F
	EXaVQ4KU+i//VUrIDevbtVuJXGAzuM7RAm9NY0TMwATfRIT5coiMIbZmMuyoItuf71RUfYAcdI1
	WtvYxXcIsojpqOjKuKkl7unn4wpk7qO7Oi5onrZNrSOnAABfZVU62okohhfz8EdXiR5PkliQczU
	u0V5h5+ZIZTKpUo/DSu5yZEB4LFZ2ZvvATeTGaKdVG1uLNvP4+id80SW4DHHfT6VlQzYGY00FdZ
	hx4X4stOeLAyh5z2ybJfBSkN7iqQP3ZIl4fmWUftuZTOiKY/UkDCFnp+808Rhjrr+8+GGNA==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr18422681a12.19.1795944739176; Sun, 29 Nov 2026
 01:32:19 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-2-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-2-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:32:07 +0100
X-Gm-Features: Aa3M54qP_LFyaLbWuE0O3zIQY2ZkbusFexbBIXydIUzSLaQcutdYWVb6KlphxuM
Message-ID: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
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
> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
> in the main body of vfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

A note about RVB/S-o-b order.
This is not a rule and not universally followed practice, but for me
S-o-b is signing the entire contact of the commit body and commit
message above the S-o-b which includes the RVB collected by you.

If this was a standalone patch and Christian would be picking it up
to vfs tree based on our RVB, the history records will show
S-o-b: koraynilay
RVB: aalbersh
RVB: amir73il
S-o-b: brauner

But if you posted v4 first and Christian would pick the series later
history records would show

RVB: aalbersh
RVB: amir73il
S-o-b: koraynilay
S-o-b: brauner

I think this is a more accurate representation of the change record.

This is definitely not critical at all, but since you are developing your
developer SKILLs, I thought this was worth mentioning.

And also if it was not clear:
- You never need to post another revision of a patch set if all that
  changed in RVBs. This is something that the maintainers pick up when
  applying the patch set
- Please take care to carry RVBs yourself in following revisions, as
  a sign for reviewers that nothing has changed since their last review
- Please do NOT remove RVB for minor changes!
  This rule requires judgement and common sense and the definition of
  "minor changes" may very well depend on the reviewer, so if unsure
  you can ask, or better yet remove RVB and write in notes after ---
  what changed since vX, so the re-review becomes less of a burden

Thanks,
Amir.

> ---
>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>  1 file changed, 23 insertions(+), 22 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 833e03810b24..40d6518f1d8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
> -       if (!err) {
> -               /* initialize missing bits from old_ma */
> -               if (fa->flags_valid) {
> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG=
_COMMON;
> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
> -                       fa->fsx_projid =3D old_ma.fsx_projid;
> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -               } else {
> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -               }
> -
> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
> -               if (err)
> -                       goto out;
> -               err =3D security_inode_file_setattr(dentry, fa);
> -               if (err)
> -                       goto out;
> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> -               if (err)
> -                       goto out;
> -               fsnotify_xattr(dentry);
> +       if (err)
> +               goto out;
> +
> +       /* initialize missing bits from old_ma */
> +       if (fa->flags_valid) {
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
> +               fa->fsx_projid =3D old_ma.fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> +       } else {
> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>         }
>
> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
> +       if (err)
> +               goto out;
> +       err =3D security_inode_file_setattr(dentry, fa);
> +       if (err)
> +               goto out;
> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> +       if (err)
> +               goto out;
> +       fsnotify_xattr(dentry);
> +
>  out:
>         inode_unlock(inode);
>         return err;
> --
> 2.56.0
>
