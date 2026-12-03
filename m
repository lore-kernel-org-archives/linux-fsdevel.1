Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335862;
	b=v0vBvlOfE0jDfs6ejsy0rjFEU3S2EwcQvh3luaOcGOc28IOc/0b/+vPckUlUUujdyf9L
	 Tp76SLoZtkBHlLiLvkZyGwdcF3fyPxhSG0qCJZbLHiXAl9/TuhS8orx2y/PklywlWAgjm
	 wQ+O/wKkdbQdtfZrlf74xrHrzHgKfc0unq77QAK4J8Skt6uAPF5dntOFO2d+iDN8MEqPr
	 9EUKdPaKxr2eELLk0Sb6Y90D40uPi4W9evxFRbSynzeDFAI2iDy/Q75YHeswL2iI7RRsE
	 /Fz5htUsGJdI07LwMzjhLBCwMGDUakugU23GyKjeK1lI/a2nNdrkgBHlXCPJ36wn3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=PMREX0Vl3if8rEHO6vxL+kSFa7QGANGy9LfISrRsixQ=;
	b=vj93hTngKMX6ShlscsyqECYFF8OmGs0T2eSA5T/Lpcz0febHTIQtUFxLIJkgfxFnXE+C
	 S5UoX/I8e6QgvF+yAn247Q7ZdOqFfzhIVt5zDdSS+F8Gndxi+E/QHiJKeV56/zG6VRVFe
	 5pEx5FBMPtrwqaKhhqVYyDBitH8YBCMNQtE1rYCsAKe1g0PAVgQJMXH236e7XdlbT9qQ4
	 LrrJyyjoebeJejDUPLdNhc0xwIKSIP4oAM1RneQ5Jgr0uoR5mhUQqCIVivbqlssiZj6+7
	 AmHCRjhkPE3YZQ363vr5j4+CiYZFhJUR2sY5YSaujY1Wqo22svb/7TVY4HGes7JTY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qfS/UZ7i";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04680606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 22:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04680606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfS/UZ7i
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so2395245e9.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 14:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335860; x=1796940660; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PMREX0Vl3if8rEHO6vxL+kSFa7QGANGy9LfISrRsixQ=;
        b=qfS/UZ7i9vFODKc3g0jF/ysZ7CyA7LXzI5eb8h+gVtd6TD03nsL94YezcoZYPDQ9zo
         TWiZgL6LoQYuz6DX0sFPfDMeVDwAIR9XI+QqUef6Va8tx1cIx5SlArAWai/pEV4GH2ql
         e1Oi0pRqEjq8k2mB4qZx6Cjj00YyPdQ/r9yqa4325/9t1hG7mhz6La+cfzf6TE2r4Kgv
         ss9QZGNtOgkPtk2plslO2BNLnOtNYvM9aengne7tZTgUg7peebC1pno2si4livPnnI34
         +ZVhaMVqMRboTcvl10MX7dA6Sq1fV8I6qe2eaB9asVBrRZVhC5MhBmBIfAKTbOJYAM0b
         BQcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335860; x=1796940660;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PMREX0Vl3if8rEHO6vxL+kSFa7QGANGy9LfISrRsixQ=;
        b=uADBZiKrJEqMA6pmea4mjOsy5VHpn7EX7gASvXVxoSn3vFYYLisvjlPXdw4HoFZevE
         IpCCQ6PRRg2bbej23mvG3oFOhAsfxx2pKukv/3aPqIOSRBEvjrY5kjetE5Xy4i8GfooV
         S/K0YT6/0zZmHSk5008z8exBiXtPM+tSoQqDqBFTN2uhy3VptSFkHoOhuJuUQ1JDZKca
         Y0ReTbLOoaIgML0IYT+I772EYMN7vikmbJ1PFXj1h5V5h4HT1mlUygMimfsfdC+Xrvl1
         OqN3DHgkpLfL6HR7oo/9f8+jedacLBc2gcgsE9uIlavkAN+ILtE4tue4vPSSUDBYD518
         9HbA==
X-Forwarded-Encrypted: i=1; AL+hErGnLh4rELuVIi9x+fStQR+i0f51KHSuIECR5CCU53wZolZlRJrF3jr5o4pBDpuR8a2t4V8RqL0HR0l5d0C6@vger.kernel.org
X-Gm-Message-State: APuU4Z9bxtQaFPaesLtyCIhf1l5MDqBptxxbcem40BC2vfgfydW1ClV4
	enDCiM5wkt61dGBQUBarpNFsnjeY3LoZxB7SPPaS7/KLUmhn2GHkMitz
X-Gm-Gg: AZFdTZdXC4tikhxFPFBAI6uWLXzk/Yh/ZUUOcezVyOgfkfe7xSzH0zS2hslCy+FrvrY
	D2i1pyagi2bNm38MLtFcoCFGiHudFlkufSf91Ix/dyxKj6vFLUW4BkSwB6bMzak5u1bBy1+BRy6
	3B8LoUqCOpfPCmpl+cMyqP9ef2KkmIR9cOQoYPhXm3Xm5cmbNUL0By4xoCX8U70xYA38Stnfk7M
	iqeTEB6YMr7hyDhrVJWNILj/fxl9cV2wGeCZ6APiK4zAbewDsqTX+Fd6sztK/TPdhh1C9BDON9Z
	DuO7lvMcKL45jtrz6Iho5yC7EYidDdtwN2mIU3gW0rBaJvp/4RFDNUUy4VdlKf3NhVcuAVQBae1
	MF8VAmk4fkTEEQKtW3/30CE3DM6YefWD6Xn8aayq58TZuF5jf7xBlkD9gNL+fVMP7pClIIUCIUd
	fQgy9/W+NXpG2ct7JqalnrKuD04I5vV1BcVNqZ9vlfED5JDeJg/JBm8Qq1EBSChTGbS7M2RcWwA
	o1+AGY95yWv98JiqWylWScgDUDyCaBJJrNR9ARyMfEfRXGc89e0OfDAZYK05V1VEgta/ggaRbTU
	V58fNp4dtp1gmFDrijSKns/zXA==
X-Received: by 2002:a05:600c:848a:b0:4bb:60ba:49e0 with SMTP id 5b1f17b1804b1-4bbeb8ec624mr217625e9.26.1796335860344;
        Thu, 03 Dec 2026 14:11:00 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6c3452sm704505e9.3.2026.12.03.14.10.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:10:59 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=37a1d43f6af88c190cf7299d4d6f631aff905d04f94c555e1c48cb0c041f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:10:58 +0100
Message-Id: <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in
 ntfs_fileattr_get/set()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com>
In-Reply-To: <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com>

--37a1d43f6af88c190cf7299d4d6f631aff905d04f94c555e1c48cb0c041f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Add support for the new fileattr API with masks in ntfs_fileattr_get()
>> and ntfs_fileattr_set().
>>
>> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
>> helper and use it in place of the previous checks in ntfs_fileattr_set()=
.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++-----------------
>>  include/linux/fileattr.h | 31 +++++++++++++++++
>>  2 files changed, 72 insertions(+), 31 deletions(-)
>>
>> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
>> index ca088e7d636b..44c025c7280a 100644
>> --- a/fs/ntfs/file.c
>> +++ b/fs/ntfs/file.c
>> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file=
 *filp)
>>         return 0;
>>  }
>>
>> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
>> +                       FS_XFLAG_CASEFOLD)
>> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>
> I think you may have misunderstood or missed my comments about introducin=
g those
> in the prep patch, or maybe I missed your answer, so I will repeat it her=
e.
> Include the above and below in the prep patch...

Ah, yeah, completely forgot about that.

> #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
>
>> +
>>  /*
>>   * ntfs_fileattr_get - inode_operations::fileattr_get
>>   * @dentry: dentry to report the flags of
>> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct =
file_kattr *fa)
>>                 xflags |=3D FS_XFLAG_CASEFOLD;
>>
>>         fileattr_fill_xflags(fa, xflags);
>> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
>> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
>> +       fa->has_masks =3D true;
>>         return 0;
>>  }
>>
>> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idma=
p, struct dentry *dentry,
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_=
NODUMP |
>> -                     FS_XFLAG_NOATIME;
>> -       u32 readonly =3D 0;
>> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>> -       unsigned int new_fl =3D 0;
>> -       bool forced_immutable;
>> +       u32 linuxflags =3D ni->linuxflags;
>> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
>> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
>> +       bool forced_immutable =3D false;
>>         int err;
>>
>>         err =3D ntfs_emergency_state(ni->vol);
>>         if (err)
>>                 return err;
>>
>> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>> -               return -EOPNOTSUPP;
>> -
>> -       /* chattr passes the unchanged read-only flags back to us too. *=
/
>> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> -               readonly |=3D FS_XFLAG_COMPR;
>> -       if (NInoEncrypted(ni))
>> -               readonly |=3D FS_XFLAG_ENCRYPT;
>> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT))
>> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO_X=
FLAGS))
>
> If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?

Personally I find it fine lmao, but I can see what you mean.

> Why not has_unsupported_?

I did it with has_unsupported_ originally, but
fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had
to put the ntfs arguments in a new line and I didn't like that for a new
function introduced by us lol.

        if (fileattr_has_unsupported_fsx_masks(fa, NTFS_RW_XFLAGS | NTFS_RO=
_XFLAGS)

is more than 80 chars and

        if (fileattr_has_unsupported_fsx_masks(fa,
                                               NTFS_RW_XFLAGS | NTFS_RO_XFL=
AGS)

is pretty ugly IMO.

(this could also be done, but eh, still not the best:

        if (fileattr_has_unsupported_fsx_masks(fa,
                                               NTFS_RW_XFLAGS |
                                               NTFS_RO_XFLAGS)

)


> Also if you use the fileattr_has_unsupported_fsx_flags() (see below)
> in prep patch,
> this patch becomes:
>
> -        if (fileattr_has_unsupported_fsx_flags(fa, NTFS_XFLAGS)
> +       if (fileattr_has_unsupported_fsx_masks(fa, NTFS_RW_XFLAGS,
> NTFS_RO_XFLAGS))
>
> Do you see what I mean?
>
>>                 return -EOPNOTSUPP;
>> -       allowed |=3D readonly;
>>
>> -       /* Case folding is a read-only, mount-wide property. */
>> -       if (!NVolCaseSensitive(ni->vol))
>> -               allowed |=3D FS_XFLAG_CASEFOLD;
>> -       if (fa->fsx_xflags & ~allowed)
>> -               return -EOPNOTSUPP;
>> -
>> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
>> -       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
>> -               return -EPERM;
>> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
>> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
>> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_imm=
utable)
>> +                       return -EPERM;
>>
>> +               mask_fl |=3D S_IMMUTABLE;
>> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>> +       }
>>         if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>>                 new_fl |=3D S_IMMUTABLE;
>>                 /* Do not persist an immutable bit derived from the moun=
t. */
>>                 if (!forced_immutable ||
>>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
>> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>> +                       new_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>> +       }
>> +
>> +       if (rw_user_mask & FS_XFLAG_APPEND) {
>> +               mask_fl |=3D S_APPEND;
>> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>>         }
>>         if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>>                 new_fl |=3D S_APPEND;
>> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>> +               new_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>>         }
>> +
>> +       if (rw_user_mask & FS_XFLAG_NODUMP)
>> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>>         if (fa->fsx_xflags & FS_XFLAG_NODUMP)
>> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>> +
>> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
>> +               mask_fl |=3D S_NOATIME;
>> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>> +       }
>>         if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>>                 new_fl |=3D S_NOATIME;
>> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>>         }
>>
>>         mutex_lock(&ni->mrec_lock);
>> -       err =3D ntfs_ea_set_linuxflags(vi, linuxflags);
>> +       new_linuxflags |=3D linuxflags & ~mask_linuxflags;
>> +       err =3D ntfs_ea_set_linuxflags(vi, new_linuxflags);
>>         mutex_unlock(&ni->mrec_lock);
>>         if (err)
>>                 return err;
>>
>> -       inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
>> +       inode_set_flags(vi, new_fl, mask_fl);
>>         inode_set_ctime_current(vi);
>>         mark_inode_dirty(vi);
>>         return 0;
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 898511c04f3f..2f9b9fed1600 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -95,6 +95,37 @@ int copy_fsxattr_to_user(const struct file_kattr *fa,=
 struct fsxattr __user *ufa
>>  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>>  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>>
>
> This would be the helper introduced in prep patch:
> (document that it is used from set methods of fs that support setting
> fsx flags but do not support masks)
>
> static inline bool fileattr_has_unsupported_fsx_flags(const struct
> file_kattr *fa,
>                                                       u32 supported)
> {
>         if (fa->fsx_xflags & ~supported)
>                 return true;
>         if (fa->fsx_extsize &&
>             !(supported & (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)))
>                 return true;
>         if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
>                 return true;
>         if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
>                 return true;
>         return false;
> }
>
>> +static inline bool fileattr_has_invalid_fsx_masks(const struct file_kat=
tr *fa,
>> +                                                 const u32 allowed_rw,
>> +                                                 const u32 allowed_ro)
>
> This should be fileattr_has_unsupported_fsx_masks()
> and document it would typically be used as a gate in
> filesystem set methods which support the masks in set.
>
>> +{
>> +       const u32 allowed_all =3D allowed_rw | allowed_ro;
>> +
>> +       if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
>> +               return true;
>> +
>> +       if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) & ~fa->fsx_xflags=
_rw_mask))
>> +               return true;
>> +
>> +       if (fa->fsx_xflags_rw_mask & ~allowed_rw)
>> +               return true;
>> +
>
>         return fileattr_has_unsupported_fsx_flags(fa, allowed_rw | allowe=
d_ro);

Oh, right, I didn't think of having both helpers, that is indeed
cleaner.

> }
>
> Do you see what I mean?

Yes (comment on Patch 5 for the reason).

Thanks,
koraynilay

> Thanks,
> Amir.



--37a1d43f6af88c190cf7299d4d6f631aff905d04f94c555e1c48cb0c041f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHo8gAKCRDmj22qf5IG
XIyrAPwK8lMorb9OLY9ANhsaBxkQdL73hlYnozqQOF2jem6IjgD9E8LtBMkfqB+I
q0RfPnRFzaqmNYvMSi4Y6Ez4zOemsQ0=
=Q5sH
-----END PGP SIGNATURE-----

--37a1d43f6af88c190cf7299d4d6f631aff905d04f94c555e1c48cb0c041f--
