Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717709;
	b=XxQqeo9zi+dcSjn4FCRUYWMwXb1NDrGAHC8qGSy6X4dc/DxZknjm+fRFFK/qfPojP6wT
	 XOBe0BZSg5G9k1KfhofEOJZLIx/aPatZW7amNmXskmY7vmXe73ivwm44kFKzqE+lqs8jS
	 r+2IBdOom1eza0aDmbxDO0o0QCzvSEl9VP/yOHVz92ephr/ktji78M78XDwiXsiXX3K0s
	 Ga8JBaebQ13hlV27j/bfIl865hijxKkrB4RoO6ae5q53Di9xvUF5Pke5/AhIaWT5vt2El
	 4278src0hgE1FIxNTvvhersHZcxxeIorstZyfU4OuttzpL5ioEOjJv81+ssAuLvIOPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bCDHbY3SSfh40cTihXZPA8+Ag1dYM03ipXkaSDpGOl0=;
	b=d56Iwh8Ku4GYAhDw5lk0Z1mJkht/KCEqu9uMsI+MslXMRZDiUPHMnVCe4fDWSkPkKcza
	 IdYLgzfm1Bya465MajUiPnnuoUE6RyWGCNeqNk3nnrdfnf7eD0M0WD/SHOXvNXeTQ+fWS
	 l5nQ1tJ7nttDIM/aarZq9ksXZWF1FdBnkJSLQ3coclGxqZowbEyI6j/++TiEFgxauI9Yr
	 rELYg8Ka/NBvB/hS58/ucpiJHbEH2Vi5LFojb0e7ezMcxMHu31xbMiowbVI3aHaGysa8R
	 4gnJxyWkR2iVvUxOxv6GEWJs9bBslAqvxev1YkESYqf31+1ziKePc55hdJTa+IsJ+PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hb2IbIls;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02156606A332
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 22:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02156606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hb2IbIls
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2894699a12.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 14:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717707; cv=none;
        d=google.com; s=arc-20260327;
        b=Dg2veMkLTBKhHKXv+X4l1SVSEyAHb5B6rTvN5d2CYW4hwAQ8QUaRAD3zyXkMpFS3Ie
         kFlGMdzYoqXuK4n+mgOjR47tenDFaUtCvS6lSV7it+u6mIba24akhpGLGqNr04468vmt
         fv25EouypVSTJZ35xWVnBMbGBdL8RIJsDxhZ7caypjAAYZFSzz2k99sQrYCmML8U1GlC
         nMm7JnZkU0F737xgcLBJFtfT5rzQHwXh8Wd2T77lCtWmd40N5M0FcPRLIUMnpCGkY1ra
         YBiMBRDiUd05XC5R+E8nWV6KzdNBLo0rowNFmp+YJ9qT0LZuWGxxNl0VcE+Nq9YFe1ez
         yp6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bCDHbY3SSfh40cTihXZPA8+Ag1dYM03ipXkaSDpGOl0=;
        fh=iDMOGpNpZKlr26j+kmsSn15xJUlk5dWNjoThVyYQIBc=;
        b=R8eZxyeKBLkEM/IqN9iCbJcBKKi9qHPvETbcirIDZ08HozUVLq9f1v35jHba3j3oYM
         POdLh2drgOWscVxVPHcX8kYCcu7meVOSQ2dcGh6YXFD4+uytnXnfUm+3Jwa28KLkqv3T
         DLUpQsokXzLsoM/4IKpUhzYPA4XtJzNKp9kSjCMwVTzaYkP2BbDkgZgVAJaZiaCJQRx9
         5S2GiQlhGp5sv015Pux0mT3Ttm17KSbdM3+TQ2hbZ78nm7WaO1/GM+adFcBgb4rGNasO
         Y/xMyn8x5W8CtpIss0p14q4ACSmFTLH6IcDTYuYmSh3wLWZQzC0qxHeV7DSJKTnxXT4p
         wwWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717707; x=1798322507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bCDHbY3SSfh40cTihXZPA8+Ag1dYM03ipXkaSDpGOl0=;
        b=Hb2IbIlsNqWiE8L/anRt9YBp2I4Rt9xr4jlwyF0QFvznfU1v2qFxDoYIgYo2Ujx11B
         tK8hE/xFpYBZTXRcsbubproiRYWxENHD4tieQwOPs2lxB95pwQdHo6C3Xn13HgzeTwqI
         pCIAL/duJAdEqrxaqE1+3vGLLpRqUpU4xpu37R5+H7c267yywN+lZagbqacNBvcvaMDe
         bIFIycRh3SLN5aSNIq1BIOuHklVe3xf5RTAzquIbe2JufdUqp5kqXXN5CMc2xFEcFW+i
         6WYKxexQzyyKH+uFsF28MlxOltWmWyeP+rIfGODblTWaLhjZyzXn3oOI5qhFkChu29j+
         wGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717707; x=1798322507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCDHbY3SSfh40cTihXZPA8+Ag1dYM03ipXkaSDpGOl0=;
        b=onWDXX2/smq0VPVaaByL7QcqBsqHEA+ua3Xo09OtAsW90d5e2waRrEkb8FIfL3q1lw
         9sAVPdaQwmjSW5TwA9Bx3GDBqX7GYPnLkyE5E0uegMkiAMLmDyynZAJt0u7oX2heFQjf
         U9Ait9t42QLIylHQZa30RHIY0BDXcPtY8Qc1h9w81vIM59qyZeK0u1wkFr9AVmv5Adz2
         13pHGUiWzihc7R5wyfJ6Iju/n/HDuZzGT9/6QgxdqmFILfG+i7mw4VzENmEzdgoodnIn
         j2i5WPFjO9Ez3UwBw1v7J4a91oUX3iaPNTNzZUaRjZJfJl/vFz8O2FOHWpzTkdNVuzbQ
         bjaQ==
X-Forwarded-Encrypted: i=1; AL+hErErxkcflCpIhWoQIEySVpPGEvPHcTjz27CM0cNxovPPD2L5WbvmcbOk2iNyynjWi5Q0//Bwhgzt7aJcpGLz@vger.kernel.org
X-Gm-Message-State: AB4q+uFllyFyVTqA3coVJD5Ma8Xeu7tTIrPljlirog0xkqMjn8w+xIih
	LFVlsdueFrCmdDQ6CiZFOBIIANEIUBr0PFTafDmWatBMKPhvnTVgObYr2MOodbqAxt7dJvBoJEx
	TfnYYWcfwIQp1blfEpvS1dFjvaKIq3a4=
X-Gm-Gg: AZFdTZclBQAx3KhYnyEB346MwMDBFbYgfJeOKr6EPsGVfGHr3QUaYKj5sljYauqS7Yz
	C9Cz+b3Ciovh0FHHNNP4Y2LB7lEAV87pAg2dBZCQnpfxDXcPf3OpZ1+D6SDBGCjudD7IomLAtLX
	Jp/akBaMsjwvIhFT8/g5M0QLclGxtXvAvGdRa5PYJZPC9r8wsx04ZZ/gCGWVNYHZ8QDyNwiiCkB
	LrC2EYTxxLqVT25Mx+4DiLHg5vIQZWEIVrStzG4p9RASz3gvbihSwRYnPtMVLW0+8kHV6s/rmFW
	dWIj/hJJO5tO3QHcZ2jjZNeFHkCq8v8I48Ob5N2Fd6IwPj1oqufR/9BxuzNAfdUEUQTxuopZ9oN
	Kj+Ji53FTAzmcPwsDq4i9fYvnCCJMbmP4RJr6wEiRPzG6cZ5dvgwFnQfaDU+z/TtVzmJAwLBK1w
	6Xv+s3yIp805KC0J8=
X-Received: by 2002:a05:6402:2341:b0:6ce:6a8c:ff5b with SMTP id
 4fb4d7f45d1cf-6ce6a8cffdfmr1141913a12.12.1797717706980; Sat, 19 Dec 2026
 14:01:46 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io> <20261211-b4-ovl-containerized-sync-v8-9-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-9-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 23:01:34 +0100
X-Gm-Features: Aa3M54rxCd356x2ZHj3AvRHS2bRdbvoJf9lIjPbBPyuCLH2fc5oOi-Fcn1Nfe6g
Message-ID: <CAOQ4uxiZnW0EYW-hh0P+Bqu6E2MKsXyxS6W7PLW_VP2HAaUPOA@mail.gmail.com>
Subject: Re: [PATCH v8 9/9] ovl: warn about a dirty upper inode that is not tracked
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:31=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> If a call to ovl_track_inode() is missing, syncfs() and unmount silently
> skip that inode, and the loss only shows after a crash.
>
> To find such calls, warn when an untracked inode is evicted while its upp=
er
> inode is dirty.  Use pr_warn_once() and not WARN_ON(), since others can
> dirty the upper inode as well.
>
> Avoid the two kinds of false warning that fstests runs into:
>
>  - Decoding a file handle can change the atime of an upper directory, so
>    ignore an upper inode that only has dirty timestamps.
>  - The upper directory can be filled before the mount, so track an inode
>    whose upper inode is already dirty at lookup.  A sync then writes that
>    inode too.
>
> Suggested-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---

Very nice!
Some nits.

>  fs/overlayfs/inode.c     |  2 ++
>  fs/overlayfs/overlayfs.h |  2 ++
>  fs/overlayfs/super.c     |  1 +
>  fs/overlayfs/sync.c      | 40 ++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 45 insertions(+)
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index 6d4ca6f3dd2a2..02cbd4dd82bb5 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -1330,6 +1330,8 @@ struct inode *ovl_get_inode(struct super_block *sb,
>
>         if (inode_state_read_once(inode) & I_NEW)
>                 unlock_new_inode(inode);
> +
> +       ovl_track_if_dirty(inode);
>  out:
>         return inode;
>
> diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
> index 37a810478327b..da35740910a5d 100644
> --- a/fs/overlayfs/overlayfs.h
> +++ b/fs/overlayfs/overlayfs.h
> @@ -911,6 +911,8 @@ void ovl_track_init(struct ovl_fs *ofs);
>  void ovl_track_exit(struct ovl_fs *ofs);
>  void ovl_track_inode(struct inode *inode);
>  void ovl_untrack_unlinked(struct inode *inode);
> +void ovl_track_if_dirty(struct inode *inode);
> +void ovl_check_tracked(struct inode *inode);
>  void ovl_drop_tracked(struct ovl_fs *ofs);
>  long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control=
 *sc);
>  long ovl_free_cached_objects(struct super_block *sb, struct shrink_contr=
ol *sc);
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index b0a508d812b56..7f0d6d20a4d2d 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -249,6 +249,7 @@ static void ovl_destroy_inode(struct inode *inode)
>  {
>         struct ovl_inode *oi =3D OVL_I(inode);
>
> +       ovl_check_tracked(inode);
>         dput(oi->__upperdentry);
>         ovl_stack_put(ovl_lowerstack(oi->oe), ovl_numlower(oi->oe));
>         if (S_ISDIR(inode->i_mode))
> diff --git a/fs/overlayfs/sync.c b/fs/overlayfs/sync.c
> index d204daabc1c72..c34eda3894125 100644
> --- a/fs/overlayfs/sync.c
> +++ b/fs/overlayfs/sync.c
> @@ -164,6 +164,45 @@ void ovl_untrack_unlinked(struct inode *inode)
>                 ovl_untrack_if(inode, ovl_unlinked);
>  }
>
> +/*
> + * Timestamps alone do not count.  A read can change the atime with no c=
all into
> + * overlayfs, as when exportfs reads a directory to decode a file handle=
.

This sounds like everything else except timestamps is counted, but it's not=
.
Only the data changes are counted (and size), so it would be more
accurate to call this ovl_upper_dirty_data() and say so in the comment.
For v9, if you go with the definition of SB_I_SYNCFS_METADATA,
then dirty data is exactly what we need to warn on.

> + */
> +static bool ovl_upper_dirty(struct inode *inode)
> +{
> +       struct inode *upper =3D ovl_inode_upper(inode);
> +
> +       if (!upper || !upper->i_nlink)
> +               return false;
> +
> +       return inode_state_read_once(upper) & (I_DIRTY_DATASYNC | I_DIRTY=
_PAGES);
> +}
> +
> +/*
> + * @inode is new.  Its upper inode can be dirty already, from before the=
 mount
> + * for example.  Track @inode then, or ovl_check_tracked() would take th=
at for a
> + * modification that overlayfs has missed.
> + */
> +void ovl_track_if_dirty(struct inode *inode)
> +{
> +       if (ovl_upper_dirty(inode))
> +               ovl_track_inode(inode);
> +}

When reading the ovl_get_inode() hunk I was missing this explanation.
and the name of the helper doesn't sound like it's only for new inode
and it is only called from this one call site, so..
I think it would be better inlined there.


> +
> +/*
> + * @inode is being evicted.  If it is not tracked and its upper inode is=
 dirty,
> + * a call to ovl_track_inode() may be missing.  This is not a WARN_ON(),=
 because
> + * others can dirty the upper inode as well, like a task that uses the u=
pper
> + * filesystem directly.  fstests looks for this message.
> + */
> +void ovl_check_tracked(struct inode *inode)
> +{
> +       if (ovl_tracks_dirty(OVL_FS(inode->i_sb)) &&
> +           !ovl_test_flag(OVL_TRACKED, inode) && ovl_upper_dirty(inode))
> +               pr_warn_once("upper inode is dirty and not tracked (%pd2)=
\n",
> +                            ovl_i_dentry_upper(inode));
> +}

As I suggested in the test patch, please generalize with:

ovl_warn_tampered("upper inode is dirty and not tracked (%pd2)\n",
                            ovl_i_dentry_upper(inode));

Thanks,
Amir.
