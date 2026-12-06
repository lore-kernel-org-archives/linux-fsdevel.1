Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564964;
	b=YHt6NJ3FzWZ/iyC6494AqI5KbDw/6F9f8b3y8Mq6yhtVZEBWimxwsrQEDOy8/reh4KkT
	 X6rP3Of86p/ZJrh9HmkBHFYk8kLJWmCG9akxWXAqw+BxqUZAiv01LzZZ1D2JaMGAE8e/z
	 JEvkTBnomhEudkw8XnAtUND7V/sHjD+1Ps5seXP+F4/ciusm4ReAL0WGbPswRWiMPGods
	 AvqRP702FbOHY91GD4xikZtSFAwjGofdUdfdi6AO4mT8z/LS+lxZ94qsmKQmh5MZe9iBr
	 FT7yQ2MRKf/Cmj7WLqp1C10P+TmTQKe+/3amuVeOhSPCAqarJk2LMhj6/gIdO7RDwVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
	b=An44ntYXmlYycoWQ3ajPyq77NjtmQoIsABvMXjStYWExBUl558rZ2mikibmRTKm4TY9x
	 F1tD+ay+GxrOZzRrktiAqgSM25y7LTE3oSauD7iTEFEnpeEKiXQgaYTp3tNeciZ0vmRzP
	 MebFh1JQ9Kt9W8HCrR0j4slPWeWLkmqlYCaU3/BZfXu3HV5UKbldla9Zl2DBwp1e2eLs6
	 INNHQ8M9nB7ZlA0pYFdRMDw0F2chehlSxgMrBVHl03l2rIvdl+lNZ48P6ZAT28I77gGqI
	 ls1XEh/W8ubdpEJiKfpmgbxXAsXWeuN9c9xhfIcYJqAOo6Fgsh9UmKO7caWFu69fHqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD7C606A684
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 13:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD7C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso3067846a12.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 05:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564963; cv=none;
        d=google.com; s=arc-20260327;
        b=dCUL4CfNSf4lxA6HdOzHzxtRIzY1yIDAU+y7zuORmg8I9YTuQIFTETVONnUI9GXmOJ
         /h5+RrqLqmfAzGhw5+LlOJGOXKEbiMn+bEDMw6Y2I4JuNYqw7z0/P0CRbpnigtA8UINT
         GWTfoxG1wACC0y19djQHyqUm83Uu7fIWpWZVs8zi+l6/VEeA9lUDgWfzDVamH9aaq2KS
         pnxD9aJ9sgQDRkB3q2ht4phRaxSCKam2OlSW3wtGAoLqmUZxj8nuAZZtWNuSIEMTrJHZ
         JJaeSkKKdOPW2OXMt5rj39f76XptHxQuIvkr1mu0Qqlu7hgRwFyY/c0CJQ7pl4ADi5ad
         /emQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        fh=1I3I/zprws18Mrt13OuD1zWbIrrnrOPBcpWa9cNzuJg=;
        b=WoPCMxSMnws6+RQNdr2Z4LGWV6XjMAITONA1e1c/ZuQHuF+o6f2HSdh5ZQLhbZfdY+
         jE2PnhtIkNIgPFNJz0mp4GzM8GSamvXtOy6wUCWimB2oOHz2KSs8o2TVHOuRtoq+qOIB
         LYVZVdC5DPXS+5GMczQtrafpoZpGLsjcOUwVREGnbsd6KNMgJm8zoyos2OmC3ZLeR0rS
         45SNlmWQ20PGhPJptufPupnogsVQY8S8AyKKvydeiMSoJR9lCWPtS0X/r3bbRMlHYzKU
         W6ouSarE2dFP4tqyIcXKg12C6EKPqONEyYqFLIc7Yxs2+OpmwZp2oMn+m7TVtk9KG+Yq
         Wosg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564963; x=1797169763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=vYs5olmtiCLM6dHUfIB36mvEv70YpOTTylxUPTGFfCEhS0T5dtuI040xv+qUPuKsWX
         eHv6tAb9f7pbjr3HUHJi7D7AbLn9KZdVU+qcd8AJw7uRbdCqVzhZdb+6LnQRsLvlXkWi
         wkj1eNROFCvbg36Pt6HTDF0DAZbb/HKkT1ocax9ll3m/HH3Efwlc/rCVx+FB5BBQAmam
         gZkJPeAoELVkEPzujLUyE+/sOwyWy26HwNKDFta4cvTMKkVIJko/DyYsTL7+YztOMR/O
         IaiJheyo2OADA81ok/SGLLTPBNmSBEK1wodDxPy4qAXFOQRBevTGz/bYOZOTjAmEf344
         4bfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564963; x=1797169763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=hmou7hnuUmNT49ioQ1jAeI6qfpUXZ0hPlp+tMgdmQXuGCcX5FxC7ZxK0JDajSLNvqo
         W/nh2QHV8OF+oWIuqk+yj+wheQeYojS5KOM/WLIBfcd/MuReT0xJ6aIa1cZo617wgoHu
         ufG98yuFmx9BaPdlqWenekRHQ8PJszh+y2hDuL1u9+qwLKQU9V/hGEW+iDJwthD07SY0
         ACNclvXGW+IrGAtJTGDMXggQQC0qSoFmNKekKjwKmLjmnc4//UGiGsqJXjpymhjsocgy
         l+COs/ZN9XQewgJMCWNEhNNK8Y2sWMX8H7aVrFK6uYu1UqiIESKHnqbx0PwFBj0xNQGp
         hY7Q==
X-Forwarded-Encrypted: i=1; AL+hErH4ISW3PgGJkM4510zv8uINXEXH4b++L0P/hIQ8xdicgxBhMzp0wuCmlfQiZgv0qxtPy00K8C1VnhJSxW+A@vger.kernel.org
X-Gm-Message-State: AB4q+uFwjkWGZ+29e5wr1mf3Rlbr5z20eGJMI7sECsHEL/sZV0yA4hwJ
	EBQ/K5+PjI6nIbY8aDXQu12RMSWUGZVSx28ZOIVh5TySvYrauh19UGt9MAedXWkLeNO45rO5mZy
	czEKf1a/Be4KZexgMCkitOIxTgbDaD3s=
X-Gm-Gg: AZFdTZdT/uYUObzKPPtIq+OyHJixeLUY5uQJ8togQHOLc/f/6j0UpndaxvKx9BLNkrZ
	C/G9WBfyhnHFe3bsF08jZs8Q5TpcMYFgo9RMR7adwVNA7YAFiR6Qx0Gox+bivE5HTgFO9MrnedF
	2XDTjmLwapB+nGkXba0HafHI+IKh7WvWLy+b1vd/WMdj0IX06vOZfyCiCTfq5XFBl+qdtVF8O/m
	KbkM96HqPygLVSYZGa+l1ifEYKaQTC+WedsO9+aBf4oR+ogRvQYGdLC4riq+Z4ywVz0k6zJsmiT
	fJ4RpmwvWHBm5iBtG5nUvZqGWBpix1p/f1ZM14I6fEOTGihsFsT2FuhTHgh68sSzQxfFyslm8jW
	XIggBor9hyzMuveS2maJY+cs1WRRP/TEAvA9u/e6jD8kpSYu6VvGiojMU6Bi03NCyucEKJw==
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id
 4fb4d7f45d1cf-6bcc213d29cmr4018351a12.45.1796564962476; Sun, 06 Dec 2026
 05:49:22 -0800 (PST)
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
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com> <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
In-Reply-To: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:49:11 +0100
X-Gm-Features: Aa3M54qMlH8pqH6-oHOCiKCbgX1uavBt0p1aeDPUmP8tja-Onm1r8TVzZiFHLJo
Message-ID: <CAOQ4uxhjiQxtWAbUUs5M+rJRiucczPaZAn-8j5V8AhhCbw97ag@mail.gmail.com>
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

On Sun, Dec 6, 2026 at 12:39=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Move old flags preservation from vfs_fileattr_set() to a dedicated
> >> helper in preparation for the addition of masks to the fileattr API.
> >
> > This is a combination of two very random unrelated things so no.
> Fair.
> > Please move the move of flags to the definition of VER1 unless
> > you have a good reason otherwise.
> Yeah, I did it like this because the robot suggested it and I thought it
> was a fine since it's a preparatory patch.
> (Moved the SIZE changes to the uapi patch now)
>
> >
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c           | 26 +++++++++++++++++---------
> >>  include/linux/fileattr.h |  4 ++++
> >>  include/uapi/linux/fs.h  |  3 ---
> >>  3 files changed, 21 insertions(+), 12 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index cc1621d3b710..77e2f1bc22ad 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kat=
tr *fa,
> >>         return 0;
> >>  }
> >>
> >> +static void fileattr_set_preserve(struct file_kattr *fa,
> >> +                                 const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +}
> >> +
> >
> >
> > Excellent way to make the code more readable and break into
> Nice.
> > understandable pieces but this non trivial helpers needs a comment to
> > explain what it does, similar to the not trivial comment that you added
> > above FSX_COMMON.
> Ah yeah, makes sense.

And for just the factor out of preserve (with matching subject), feel
free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
