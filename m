Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072687;
	b=k/R55dk5lPOtkTPryF5ws2ghh/U4C6dHDX6laYjI7tGGkVDwVilfKIrGlUUJsoTzIP7w
	 +/1Eb0X/LT/zYxvOdv03uKF8vaT8j+WDy0bNjZr6ge/GTKxHzSs8Hip7xtxtP2HHW2umx
	 R5hT6QdtDV15uJgP0vc1VGYr756qNWl2xoXD1HZxwr4k2uhiNlBiMR7ourCZMUtb5JZqe
	 D3fVj0WI/9p9ham7FJXpy04FVSVJZLeVD9PfSczS4C5kGTP5Hlqeg5ZirqN/r0bJNHGgO
	 ufd0/G2sy4JFS43xV4LAPu89uTyGwucAIMusvV6mXsEQhzi9sLyMwQeoBqFO/FDtUhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
	b=QZ/d9iyJqwdbU0GTHHLjTkCoKAMkXbwsTCsQ6hSqUUUq+99+b+hPtAogSKHf1DUz4j0M
	 vh3uSI52Fhq68DawzcC470DWImBzAGb3x8Tp3zko4HNzSj58uwrKZf50c4PHIFDAP2qJh
	 ViKiX6vZH86MFHF/dMNBOD6JcazhWs7SDjLVR5QPeNOlNg50hQZnKMvD3isapIcWBhtTj
	 l8a5GDecbngdxGm9QcudiAnQB2umaJ0LZn+uSoC86beyX7fvqBzVrrvJLSVlfr3Zj1rgc
	 0y/Iw4HLlCfxpY3t7if67t37sF5majQHz7UiVRBS7UkdqQyKPrjBBKLd60vaRPurkpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D390606A330
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 21:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D390606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b596afb4c5so13050306a12.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 13:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796072685; cv=none;
        d=google.com; s=arc-20260327;
        b=Ol9FuuH9UjItuEIV/OQ9H3mwkZI/ncIWXGBVd1FND5/4BV3GXC0wYxgBAnNOFUEoq+
         vEj240LlTzwEgqR6ork3unlzC2fhOkopfvAg0wt10q05Bqv43ev9CvK3Ky+81+g5lMx2
         XgVJ3TtMGb2SwRBs7YZGzJLIACXrrNLIkFV/5Nn2Gsb82wE4zRlI1aKvBEuMID+lTp56
         q9jp6qExflBphX0qqO9Q5Se0cLUyN1BUeYsG7w75RUeDWKrfqCq0dqvmQL96Y/BVzrWO
         YKUo/xVnhvbeVpiQOKXSKYqY4bPQOnfxLQ8USFMPM9C3ApOSkDckcfQ5WFdq6vB85fq3
         r/Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        fh=ULw5unXRVB5sLzXKcvQSIw/5aF/4p6W3+VJoyQ1BXBk=;
        b=l1xH8Z5YCsZo7t3TrVLUq3UtoaDD19tbv8Ec9mHWLXkEF7Nd3Q91ftwEVO7gZt39KU
         CKF5ehrnbjcpvdrE812F30f5KsJVwclFXMFWeGxrOnhE/FrRz2WXNTcv/yYggNiCMkxk
         f0tQMgQTXUc7MRypBNrSxcRyDg3X8JeONWLzPKG/0rMJ0YrNrRBI13Jx9EW4T/3WS+63
         tLIvfgXvPFzwAceYwFA6uaDEXXXR+Nm+MNwi1abBmqfVJC++esTWUzZe7zzqir336hzf
         AnzLvYkmjQKGysUS2WoQ9iVIVtxc382cpllFCpCD59IF6KtrYQtoDwsiO6fcURRKtHbI
         7wWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796072685; x=1796677485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=O4jrY7yakYszGdUx/W6hxVuUlKfdK+OJQFN+ndvpzBnHGuzuvMf8GrxPGDCl3TOJ4N
         0Mdq3m070WUPt+V+eTl8/KLQDJpTx6AOilTDKerzvUZ0K3+ZpCHW9sVftRsjiA6o4naz
         iLuh58jFe9C/CJT+thVL0YGMTsA6SNHt9lNQGaW8zKKVM04JMiJBTKHa4lPRIGtKuHSE
         RkvcrtBhiv4CLPFW/Z1mH6ttHfT4xu4+S/mHjhzms8EbWcthR2TaNkcU2+oZQVgtMRmg
         yQmeMNVAV80/raPi/XR19ZI3d8tK+AC2kN9N5pBOSdCb30/OeILMcYQl/TMd9DS6u3jm
         +4mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072685; x=1796677485;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=kdP7iE7/Y+1xaLl88Dw+Ac46NAJ+Mz2sKwJv2I3SQk6uMItwmUEK0TLZT3x5H85eEm
         W04X04QqUxyVtx8znTX4HcavrGmtIQXiPmHLF+qxrFXWtI686nWklAa6fpSR1wPR0zk9
         bgPSL/v2iCJWGRpXpfmmRJrmVtZZ2hEP5P6fxq3Sc0YkmcDI1SowdwTsGoU+/F5anfWc
         RonUSIsr68BLzIZ/lXezBL05RtG/aoD1NQnBnRmF05vofgpijZLwAIACgk0OObz7/MkG
         JZ6ZHeb+XkRlygWahlX2mErhJmoCMRWynIHlAHkuA8mc8nZ1oQvivPFxNawotZBY8uJJ
         vcGQ==
X-Forwarded-Encrypted: i=1; AL+hErGgfZMeJQGKB+LnaaGfwCAbGeYFT7aO7ZE6ltfUmQZYQbZZqCgkUF0B8MdnFiwK17xccaE1AqKaD+Vp8Cfe@vger.kernel.org
X-Gm-Message-State: APuU4Z+klXUr+6lydD/TXl7LgyaCTwejvtxH8LpIFBt4GwcXpo3uEvo3
	Wfp633oZixYT7MlkUAQ2SFON6v0pDoZzx90Z9QRGlk3/EDklLHxiiPyl+9L8xtiMCTjomFFbuf+
	VDAR8gATB/QdjahUkYjOXSXC6QcyfA2Y=
X-Gm-Gg: AZFdTZc4TKTH6JeReXlRSVp98XIQ4m3Io9XGNiWJ1oOh6nSV3ZC7AwyxEiY1FnrYaYC
	2zo/orDxUAj5M1b0EjiefMK9bTTwz2TcFJhHpDmQEBJ8Fcmq/cCd/Zw/bj5WeE0f/GmXEdSbo05
	0BTyPYed66GapJXuVy1Kt7/Oc2dQczYd0GMZLDk78lFboUD137mnVlg4r9R2GYN/lpklID1Zni6
	CcYOpehamuWOgIo+4miCjDGEsTb/94ayvebsGpZan+ZfmipQbrCuBy07Acb/SkEPe71xDG4HdhE
	8SzxO+S+9mN4VFRjR7ruAPdntj/Yz37Xx0vAVjcdund7Ssm3oggPNJHGVFU8dcZ/9t49VtR61w/
	l3kqf6zs8nuE6iLAeRHyKDG5BowY6c+u2RQUQmew9LH9P6PXtHbtPZjr8MZhD3NZoGTQoGQ==
X-Received: by 2002:a05:6402:42c7:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6babdfee623mr17967235a12.44.1796072685313; Mon, 30 Nov 2026
 13:04:45 -0800 (PST)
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
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com> <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
In-Reply-To: <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 22:04:33 +0100
X-Gm-Features: Aa3M54oM4FVK_jlgEZpzwsMu3Hf5id-wXwtWl2sRd7yfV_963rQO7N_K2Z5jRbI
Message-ID: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 6:22=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
...
> >> >>>
> >> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK=
, my
> >> >>> concern is that it may break programs, even tho fsx_xflags is alre=
ady
> >> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for exten=
ding
> >> >>> file_get/setattr()")).
> >> >>>
> >> >>
> >> >> I am too concerned that this would break programs.
> >> >
> >> > Hmm, I'll ask the robot a bit about solutions to this, but...
> >> > what about adding an exception for PROJID that it must never be set =
in
> >> > fsx_xflags and only used in rw_mask (so for chattr -p)?
> >> >
> >
> > I don't think this is the answer. Let's see what the bot has to offer.
>
> So the bot said that keeping PROJID outside of FS_FILE_ATTR_XFLAGS_MASK

Don't you mean the other way around?

PROJID is in FS_FILE_ATTR_XFLAGS_MASK and not in
FS_XFLAGS_FSXATTR_MASK?

> is the best solution, and suggested adding
>
> #define FS_XFLAGS_FSXATTR_RW_MASK \
>         ((FS_XFLAGS_FSXATTR_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJ=
ID)
>
> to be used in the code/docs.
> I'm not sure this is the best, but it would simplify reading the code.
>

This is exactly what I was looking for.
PROJID is only singled out in one place (here) when defining the macro
and a comment above the macro explains why.
From this point on the macro describes a trait, which has a very clear
meaning, without mentioning any specific flag.

Good job, bot ;)

> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (and
> so also FS_XFLAGS_FSXATTR_RW)

This reduces readability considerably IMO.
There needs to be a clear separation between the
flag macros and the flag collection macros (traits if you will).

> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> FS_FILE_ATTR_MASK, so it's not too long.

Losing the FS_XFLAGS_ prefix is not good IMO.
I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
to be consistent with the rest of the collection/trait macros.

>
> And at this point, we should consider all _MASKs to be frozen and only
> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> flags.

This is something that we can definitely document as a guideline -
use the latest v1 syscall uapi for new flags, with the exception of
xflags for existing FS_*_FL flags.

However, a filesystem can only report a new flag after it has opted into
masks, so if a new flag requires converting many filesystems,
it may not be realistic to maintain the freeze rule.

Hopefully, the work on the may-share flag came just at the right time
to allow for the ro_mask exception, so observing the guideline for
new read-only flags seems doable.


>
> so:
>
> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>
> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> (MAYSHARE, BTIME, ...).
>

Yes, it sounds like we are converging :)

> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> > FS_XFLAGS_FSXATTR_MASK?
> > Is there more to it than that?
>
> Currently it's set like this, and there shouldn't be anything more to
> it.
>

Nice. Looking forward to v4.
I hope I have some time to rest before, but probably not :)

Thanks,
Amir.
