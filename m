Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566145;
	b=XauGCxTOajMjsb8R0mIIjuYElnfqPJQCG+LQW6QMYvS09Rzl4Cnt9g4tYO00k7bZLdwr
	 tNNxAdaAzrNL+iQojMQ3xGjIwjK5ETi/5eWOyQ8bNUFAVo/9L89gV6qpY00KV1nnxPvUi
	 aV8+QWLnRAeU3Hk9KCydmqlemI4liTJmT+kyTB+3GVQmhCRJslQMjgmDZ1653gY5cYs6y
	 uWChEmGDmPqZ0tQRhS/rv5AANC2b9QWAK+ZytrPMMvvtX3nuLpqZyRDnPk4Juw595u+FT
	 /0qSeUOZ4XktTa8RZFbvhDZwpZpZ1s+Ld1mzW9K99B9zgRvauLB0gwdes0dd6DZAHsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
	b=S9fk9OJwF4oRbG2OLvdDU5lxjDhY49bHrtkMSPHb2n/vx4Mv6v+ghM8U6hWc1XtdnAtl
	 QZQuC9g24nQfd/I7rG9kktlD/4gU5wOua3/CtaXXoWa3IOBYruAgevEbGkbj+/QoDavJX
	 ZeybbSW/JbDJ5MBq6QJ8xqcy1grcR+yUpFI9RA3e2bm56Gmk2UcDNjBcaXe1dQk4M4Drb
	 /tHooPPzKpXNY/4tOUvTL2VcNCdWXDUwa7o+OmrHEzv499oXjb8XjQuFmwqtUbi4Fldcz
	 d5zh/w9iccni1Ajeov2ddj5Rjsj07vACxMDgChQfESt+uEbCuo0nKJZnX4isvfXLO3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9B3606A330
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 14:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3017470a12.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 06:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566143; cv=none;
        d=google.com; s=arc-20260327;
        b=iT1Tah2nkRCpRi7p+sl8/mHk5jto/mGP0HRZLfovwpCqsuBEcFwFbkrTfrNkBF3Kd6
         gcj1KjeW+tSW9yIVrvN/CRCYZQ1OSsa0nbiVe88+jo1xUP+NmaThKzXqLZ/bmXDHxXPS
         gqsKIQnedjOXygxvPmXhb69PQd+7z/cXQ1xUsHExPUi3iCwIQXg5SfPtptnjafDkqOQ6
         RJcvHDVOrbGJ2m0Ru3+ALOup1mVvOnqdxsh9bZ3hUFMeqwmWzIMQzhDXQzd/p9KCuAvh
         b6GcQfwVxENIQHV1WYYv+ICHYKDqkRE3CV1q4yLBnd5Dskxh4qs0/VuN7Hp8VjzGbQq2
         dchg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        fh=rK2IoZgHePBFcdzfdboiXt/zYZo+SgLIDfAs/mnuOR8=;
        b=SVNU6gXEFYaxhs3c7UkVnOxvFtPL+/EAzcmy3Lb0HD9tnBtuyuzQ0GR783JUZr9mE0
         i7njZcovi1R81xQHm/J7tZesUXJ5z6Mkr0x5GCCKd5BwF2miBTYQB4KlHIjt2YGge6pa
         Q1xmWnpKx1ktnncY6kkBYvWa/7Xbhv2lT/+z1u3xv8bkXShdNNSFaBH+EzdvuwtDBYVT
         dNe8aLPJkxleNURlGx0LLFLhgEuJgbMqc/TchbM9aTyM/l/Zdg1Ermf+vcyvzo2aj8Id
         ylkkoP3oFug6CP48gWm1QDI2ZHG0p+x9mmyz+cB7l7Jejr+wmXfm97ByY+85WOETvbsh
         ENew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566143; x=1797170943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=cqd9Ygp+MHM31dgK0mRb5YGO1K7Svi690LHFESA9ouBBhEMiKy7jQU3FGjMEDAvFBq
         KaTELCq2cRTcHRnMPusKZcdmSphMnPGvc7FkHZ9fqUOIxSjsEQFw52WCgnb9RIVrKjNS
         FTRLHP+LBENDPoVCLEFMaGVmcnJRLxQNFLz0N6KhGJV7UfKB9E94ubneyLohsnMWfJPT
         oHn4rVJth2JNxdaH6M5IGoR8+7bPOXJe4XAZHkp94Cpu+56DibyNiaxsg7B4ap18gATT
         ZQMgs29P6R7C/YtiwNlpxSqxhto/wHnsKiVdbCLptVwbbiddA/UhYQIqrhlbWvZWTTsS
         kGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566143; x=1797170943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=wvkXCLzp2rOHNZXk1qGzQi8qOlLATQANhvjs68jHmP/Lvxj4zFewWBbufjnUVFl5j1
         74lDNBFuD1B19ODIEhac6Xwj244MFQ/Yyeupm3jf1nHH6YTbPYlVHYIL6vTdrUoDwC0l
         S+8gEaStqFOBVqR0FuotTCe10W1eWyXC4zPnBssVhgmbBV2QQu5rgilhbOXqBurV8fQS
         AgfVJgDEg/G77WppNxRhv+2SKaFVOXOlMdeKTfAncSV7hyH+Qw4EBhfcyD1mVwsinTI8
         0zs24xH8aBlAnDwcgM4wmdKUFmIx42XJHam7DupJXQXhBegUsz/lkfAaO0XPHRm7X/PX
         na5A==
X-Forwarded-Encrypted: i=1; AL+hErEgpG+j5DI6b4MLZgkpjwTt7hK9+yYbIPRjMICNE/fDwx4p0Mgz/YucKhsjHHzhRcnOGeBo/JuRXnOwUbZU@vger.kernel.org
X-Gm-Message-State: AB4q+uFI36nW8mUzm6F2nqtmlwwymMiBt/oWt5BlucHtmwUMHBD6PX6t
	H6EZQPRwKZbkcR2sWfu9M+g3obOCV0BgjKT5MZ6GsIFzihNLy0M8hnvmsFB1Jgzb+af+bnoSFVN
	x8e53FawzkaI3o2F/BtMc6sJGsJ79yvo=
X-Gm-Gg: AZFdTZdtFfLLZ3etKyuBP9npUcJ61yZHp7q8lMHA0DEZPDJRDpmQp6o3LUF/7EOhh4v
	xqlsuQ30XEHezBGpoQDALrV47Ee1EN77UwnuFH4QY8leUiIZaYOTgQzJiIbpkkmkvLQ8ZecOcH/
	7N0xtEqHDdv7ILRlDl4IkDM1DGszPVBDqh30BkcGCCIRaX21tZm17k9pUxnq6w+JU9yx7BP+t8Y
	ufeRKJLGkAg0nF46TwS/N6gzsi4LaBQwOasLJEq4cUPluZ9FnqK3k1swsAJnrVdBLueZqDQf+Ff
	XT9T0pIrhjY7bCDdyqKKVeSSnCaQGQE/vc6guf0U0A/UlwSedVjXO7XzCxJWCrlC0iZ/8gWPo4k
	/ZSNZs5WJjKve5DuGNuDR9Wovop3qJvbCs8702cITusSIiGvirWtRjmoDEDbyY1DBDEnJZg==
X-Received: by 2002:a05:6402:4441:b0:6bb:1354:220f with SMTP id
 4fb4d7f45d1cf-6bcc2252c8bmr4692805a12.36.1796566143330; Sun, 06 Dec 2026
 06:09:03 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-13-koray.fra@gmail.com>
 <CAOQ4uxjtk4co38fiRQY_7TQ2vJwUgGHA4xsrLtaoQ6Orr0+cgA@mail.gmail.com> <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
In-Reply-To: <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:08:51 +0100
X-Gm-Features: Aa3M54ocJqBJ7cnj9FKqHQ_WaHMapGItpS40Cv5iO58BVwf4nq28l5kv256rrYY
Message-ID: <CAOQ4uxjYcggYvcAsWUFOTfu6dFXSPMgu3NS+ffCwK10x4s040A@mail.gmail.com>
Subject: Re: [PATCH v5 12/12] docs: add fileattr API documentation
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

On Sat, Dec 5, 2026 at 11:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 10:14 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 465 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  3 files changed, 477 insertions(+), 8 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..dc52edee0ecf
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,465 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way to query and modify file attri=
butes and
> >> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> >> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2cons=
t)`) and
> >> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> >> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> >> +
> >> +The "file attributes" that this document refers to are an overlap of =
the ones
> >> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g.=
 immutable
> >> +or append-only). Not to be confused with "Extended attributes", which=
 are
> >> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`=
.
> >> +
> >> +.. note::
> >> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> >> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
> >> +
> >> +Userspace API Summary
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +struct file_attr is versioned by size:
> >> +
> >> +- ``VER0``: The base structure, equivalent to struct fsxattr.
> >> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` =
fields,
> >> +  see :ref:`Masks <masks>` for more details.
> >> +
> >> +.. kernel-doc:: include/uapi/linux/fs.h
> >> +   :identifiers: file_attr
> >> +
> >> +.. _fileattr_flags:
> >> +
> >> +Flag Reference
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +This is the full list of currently implemented ``FS_XFLAG_*`` and ``F=
S_*_FL``
> >> +flags.
> >> +
> >> +.. note::
> >> +   Each ``FLAG`` name in the Flag column corresponds to a ``FS_XFLAG_=
FLAG``
> >> +   and/or ``FS_FLAG_FL`` macro in ``include/uapi/linux/fs.h``.
> >> +
> >> +   The ``Flag`` and ``XFlag`` columns show how each flag can be handl=
ed,
> >> +   respectively, through ``FS_IOC_[GS]ETFLAGS`` and
> >> +   ``FS_IOC_FS[GS]ETXATTR``/``file_[gs]etattr()``:
> >> +
> >> +   - ``RW``: Read-write.
> >> +   - ``RW/M``: Read-write only with :ref:`masks <masks>`.
> >> +   - ``RO``: Read-only.
> >> +   - ``-``: Not supported by that API.
> >> +
> >> +   Filesystem support may still vary.
> >> +
> >> ++-----------------------+-----------+------+-------------------------=
-------------------------+
> >> +| Flag                  | XFlag     | Flag | Description and Constrai=
nts                      |
> >
> > Flag |....| Flag |
> >
> > That's weird. Maybe | Attribute | ....
>
> Ah, yeah, definitely.
>
> > Also I wanted to say last time and forgot - might be good to add a Valu=
e column
> > where fsx_projid and friends are documented (?)
>
> Yeah, I agree, something like
>
>  | Attribute | XFlag    | Flag   | Value Field | Description  and Contrai=
nts |
>  | IMMUTABLE | FS_XFL.. | FS_I.. |             | .....
>  | PROJID    | FS_XFL.. | -      | fsx_projid  | ....
>
> so empty value (or maybe - as the other columns?) for no value field and
> the name of the field if it has one.
>
> Or would it be better just as X if it has a value field and empty (or -)
> of it has none?
>

- is good

> > Either way feel free to add
> >
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> Thanks, btw I forgot to update the live html, now it's updated:
> https://koraynilay.neocities.org/vfs-masks/fileattr

Looks nice!

Thanks,
Amir.
