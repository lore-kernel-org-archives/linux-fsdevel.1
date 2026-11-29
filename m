Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987854;
	b=2gH4vUZvsF9qweYqqCVxeC//9FjcBJ1PQdWflwSnfn0Lz6XCmwHL4WRHkEDtBBQb2aBV
	 6UFgfSNuQXuiM3u46nBg0fFbIqea/6Aq8auSPXPG/pSwGDZ6Pg/iwVRbJO70cKUfB60qr
	 BI7r1USwcwxazpCnCpRwM9ERFt61YIfOC+JXng7BDFk/EMd5Y7kGQQgmwVul5Q2Evun+W
	 bUgDZlq4Jv9Cmi9UnZkoM3XfGvJ+NmfFoBBHczw8vPsfpHpfd/KWMlpIK3+Ti4Uv3ufh9
	 xMqvxNJghJNZoWJ+/QFsKfqh7ZPWvCJh9Shsg7BR0+ZOGuypuqaPHAuSr8NVLgL/low==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
	b=MCKnvX17OBseXqGPd/RZE+5i/9xDYDsmCWDN6WARTZ/4XogWmNYTbDneyJDnQYOCXMeq
	 aO+CSnpehScytzTjM3I+1S1ohLXSsLu//jcDJOho3024Te6DnYEIhAEJF+OFd/BzXJ56h
	 1FCzPzMwgFusEShLGqur9fB1v4i0Tlfur77RZzJWHahR4zvPz/3y/CmnRFk3JUzY9sZLF
	 o8fjjRGZ3ywZwa+rve9WLof/7dQgOY2oBVeqOr14bXdXasThwI+nhuPV2yAI/lXDpfg0T
	 YLi+h1PvdWmltHRn6lyxDheKBZdUNQukFJiVjgONMxwXanWuKhb/nN8MOFMWVgA6org==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RJf/lVVI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800CA606A32F
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJf/lVVI
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so12610771a12.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 13:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987853; cv=none;
        d=google.com; s=arc-20260327;
        b=EE7P7FSjMpJbfqw1AE39R3WDE6ziH0wctVWyfd+B6lKPaBI3klq1H53Pwzi7Ayg0c9
         5viXtbhi2qA+4YyzACBRJHqj4reJ6Lfh5krEnRZYtqYG1EJrlAEqQWgwAXjD4P0s/340
         4jZ5KnrNP93VjQ23kvAZz+JYOeGLlaREV21dOs5sgFJ4/Vfefw1Vd5DROEgIfK26Xxuk
         A/yntxxUD0dvYD67Bu0ppBVg1pcC0GQV/JSd/dxURjDvOQ3TbCIB/qJ52gmZIb4qw2M7
         QC7mbluT1j5tE+sB32Juy70jgYcpiiqp8Yt6oGz51ccYQZfAazssvPIaPDdtopaywmpa
         wz1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        fh=nvKJkzkD/G6DZCiozI4Hi1/oz1mTWTUu4y1s816BzPs=;
        b=nGXpa3UF3QmugnJeYq9RE6PhRbYIfZ5KzhSKPd/QwZE56RcwJ3gOBvwf4gzDNZmECr
         B937sgUIodUfWzgcldMZTfMml6k6JyTWeSmKB7KnLo7qfwVa4YMmloFBP7aAgxkA496L
         vH70r2grwtN/6mVSLUQezKsJteBNssGUHqLWj4yG1JzY7zhSvE/BLlzUdUGHJMkeaqm5
         ODjbZe+PHZtejSyPXUCgenEHTyuiQlf+g70FqgnbxNjqnrhmTVYRk83RBvwhetc/bl+n
         CaexM8V3dWjKFI+yFSU/Y/SrK8qTAI7hf4PxYp6v4m0XmSR8jre/ORZMV6lCIEgniS5g
         P5bQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987853; x=1796592653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=RJf/lVVIaZt1ITw+HOG6xP/4jE7uADa3lXjsIgVCVwpsZI0E38uEeou4Yp2i2cg8BW
         vhd7+1we861aLz+lFM34CCyMW2o7quFGlYJ0aenGl6YVm1va6rLYiqVuk+Mp3nJhAKpV
         MDOdt+f1sDr+duSaAeB+ZRqPqSFfTvIY7P1DOpvdgSK0huJyjO1x+yp4fqnol6XUISAG
         wMobSSfiBmyNh/DpGk6E9xzgl04rg9z/lrZMoc388v+NpQubG2yJiJaiTtnuA2Wf2iLN
         SMbN10MmvM89u4ws6MbkX9yC0R81m8y0pFnM2CbpUC6n3+q6t0x4elZgNxwYbIddlK5s
         q+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987853; x=1796592653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=eLcR9ubC0XWaAu2XVG0Y/IPl7wHDhpfF1hZsbHZeEorhnlIaLUNdSqW87pu2hDx0yE
         dYM6C67h5EQ1hU3tAQ4iFAhagIwD8r7iC3t55rr54FG5r5jh8+1ghCtl9+9aj9ufIqwL
         nt8WBV2aZ5MlJfv6MDkKcEXYDN2io5jyXvrv0KtNydtv5k0ULo+MWr/9niN/r7kuVtJq
         ZIysHh10q1DdC6fhvmLzqWsQfdCfwMF0eMq576MJIa8/AnnUXUwbi+G8Vq0TQtaUwGpd
         vu9pQpviQL4ymvL+RGdRTKrcpgz96lxXqEwTVIp5enTJvnsuAizInRzsEFrm7dLilGCk
         vlVQ==
X-Forwarded-Encrypted: i=1; AL+hErHStdZck5T4p1zwLpwbuca86yrA9Q44oj7YkUxlboqpq2aPBb92rga+MU4Pls8D0xvtS1HP9J55f6W9lIUx@vger.kernel.org
X-Gm-Message-State: APuU4Z//LJ0VmeimL/BnX0+6saM2caJrEwiUMjM3gPuYJGxiLIThtv+x
	Rl1SHHSqh3G7dU6N33KESVLu4J+vHxzo9iJeB6Mmeqf3jH6aAwNQWAAKajSa9RL4OQAocZiBKAM
	1y8smgQKdnW+UvMNXi5VTVNSNW7rRpAU=
X-Gm-Gg: AZFdTZe91X5np4BiFaOJAyBxcTEMEw9fFCdASRZPCZ7Gvq3EhizmWjng0psXZzU12lZ
	OEAFUwHuxsk7hryEvQs+72yv9kxql2ZEQed28PYIakq6dqZUyvNXOghxqdhKdeeeJLzdm7eDEzI
	Q2zFpkVHNCnLlb9+mKCHBbT5v3gR/R0B16dsH2fYE96VVnweP6TxpufHh3HiwhmWfBrbyr+HclU
	E0F/tivLVnxmEI8e8hOF2GP4XD2+25+dJCR4y/AZ7tXrqSqRPsQfe3zlpK+8WBXHOUpqPerSM6h
	P79qQ1a7THtOac0EmEcocT2qTLYJVhqe5iOmkFlIM8aLJIbUozvpb/ojsHUKos/MytHadxkF2CS
	VN+zA4RpDKPVnI5NNQTH737qA54hoVeC91EyYS0PZqQsgY0Z3WLc3zy1Cmo1ZFCYvRcmyfg==
X-Received: by 2002:a05:6402:1ec9:b0:6bb:d5a2:721 with SMTP id
 4fb4d7f45d1cf-6bbd5a20917mr1828612a12.5.1795987852496; Sun, 29 Nov 2026
 13:30:52 -0800 (PST)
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
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com> <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
In-Reply-To: <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 22:30:41 +0100
X-Gm-Features: Aa3M54rtRnrAm8FjaX0AtohOiw4mb6SyNC4NvlgBEcoj1E23NDOyvlu-womVzfc
Message-ID: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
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

On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >
> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
> >
> > This is not the best description of this change.
> >
> > A better description would be
> >
> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
> >
> > Which is exactly the behavior change that I asked you to spell out.
> > You spelled it out in the cover letter, but not here.
>
> Hmm ok yeah now I understand what you mean.
> I should make the commit more about "let userspace know we have these
> too" instead of just a "add missing flags".
>
> > The commit message should also mention FS_IOC_FSGETXATTR
> > but for brevity the subject above is enough.
>
> what about this?
>
> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>
> and the masks patch could become:
>
> "vfs: fileattr: add xflags masks to internal and user API"
>

I see no reason to go there

"fs: advertise COMPR/ENCRYPT xflags in file_getattr()"

is better because it names the actual syscall name.

fs: is more standard practice than vfs: in this code base.

fs: add xflags masks to fileattr API

is just fine as a subject IMO.

> > The commit message should also mention FS_IOC_FSGETXATTR
> (And I'll add this to the description)
>
> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
> >>
> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> >> for some filesystems and read-only for others, to avoid breaking
> >> existing filesystems.
> >
> > This sentence is very hard to understand, because it is missing some
> > important information.
> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
> > SETFLAGS ioctl and read-only via the xflag apis.
> > Also in your documentation patch, you list them as RO/RW which does not
> > fully convey this meaning.
> > Don't forget why you started this patch set - BTIME is also going to be=
 RO
> > on some fs and RW on others, but in a very different category than thos=
e two.
> >
> >>
> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> >> all filesystems.
> >
> > ... in all the uapi flavors.
>
> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
> since casefold can be toggled only with SETFLAGS, but not on all
> filesystems, while saying that ENCRYPT is read-only for all uapi
> flavours doesn't mean that no filesystems supports setting it (well, in
> this case that's true, but in general there could be a filesystem that
> decides to expose a FS-specific ioctl to enable/disable
> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>
> Anyway, I'll change the message to be more easily readable and mention
> these cases.
>

Just try to keep it minimal but also accurate.

The fact that ENCRYPT is settable via another API is very much
non interesting for this context, so just need to find a phrasing that
is not incorrect but also conveys the rules about when it is ok to
put a flag in the common mask.

Thanks,
Amir.
