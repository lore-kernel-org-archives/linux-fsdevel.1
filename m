Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156540;
	b=FlIfOWaXjc3wMFpQL2VicAAwwhh522RYB5SMh2ktXk/cdOCfA6XkSyBzQ2WFK6uTLzI1
	 b7z3F0nOOSfgELE/oGj+JxWt66FU0eiJZPmZbfFx+59oD5QZb2bEDS6GGGYhQf2eJ533Z
	 kbWTTujjSb2ZaKOwbU4ZvREZCwkfSosXb4pzlKwGnmOtSiLVOBt2tya+zb9b2ydi0ZmwB
	 OmkuMUAxuMbg8km5Gk7jJArSWbJ8MqsFt01gLuV9Vv2okP+sy+nZY07YacMfLcWNiVOnE
	 LcdqU3INl0KnvVIed29ee5M4Ch8DzH4qlE+eWWOqUL4mHRMhYuKj70v/ISC/WplurDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
	b=WKCIeuNwThXAcSQybbOtl3vw7rhVz07IBfMNmPb15sMEu3oqM8twhfACq1ySIrRCY6Xi
	 ERlT6y4tyo8HgYuKluQLjvd7jP3ZM+CKQfA7xuJW7uUK9rIslX9bgu/WaBE6gmSTvebKy
	 J8p9TwJ79KUpWse+Y73KbdLR1vatb9RDDwkzehfkqm2OyhtIaW2y6d1A/r3PNptF3MX2R
	 WlCAtLgFWQ4tJs3EOi7IopGDr3Z7kcs5QGVQd30Ptm9byJ8/wI832APUw0sdxHyrMyRLi
	 8dbtcM8stf0x4xEQE7V/EdwX2wDDA4ZoYohUft4cA007Me3jJV2CVgcR8ZMlgR73e1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168FC606A32E
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168FC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so8429419a12.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 12:22:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156538; cv=none;
        d=google.com; s=arc-20260327;
        b=Z8aAp1zVbown0rn0mpkb5BRKwgo8UvEP+iRhNStx97z4IMDkxQ13Uew++AVKNaTYRK
         1JYqGL1lsZQBCFizxGs+A51JDI3z/GIYoWIlrml1n13SyiIGMOukwNfE73xo2x4lbBhA
         VBrS8iPfxwAW2FxNgZ+vj3huoxhPwE4vmd3tJyGmS6pT8DB5x+KWbFon4id1By82Yj7R
         FouDY2UVPtKgpnc5ntbCiHw5aHHAOVoyfq/+UQcnLftJG+p2vBX/rob2cudVxzxEmSE0
         sNMC5ss8K8COf36lHu6xM/lLeo9F78YEniH8JayrDNN/cPrNFcKEYGUguaSQTJXZaQkr
         m00g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        fh=1SnkVwcw15FctkJjrTzhWeG3TcWElT4cVA2Rr5A3/LE=;
        b=dfwZ6t/Bzo98YQJG4umV9bp2ofolqsdIMF9sFrGe5+g/B2gCVnvGgzGvLcsq98MtN6
         jScvJ8NgiClkRJZJzxyITrVr9AKdqCrjQB9SJhsm422kKtX9XMtelOOALg+fTaMdpIYE
         ido9zGhm4/0V9WZsdUiW5N74dlPGj3CqifGbZOWZ3j8S3rLfCUo1RHzH//DvEfi7n+kd
         3ydGhGpUIor6lHgdsNvK//ZxWWOzp8ZXyBtva208H6MAFPYEf0Lpz5XhpsoC3q2t3g8I
         xLHgVzqYfRcAMGEqWORvQz2ZRO0N6wY9KZQmpqdX0o97bl0keDWGALlcSAh+qeJ/bs81
         Y74w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=feHDS44AVqM+7+7glFDNRYVkJZJEpQ73h974LPrnr8enG9HGjhV/x07yKGnPuEseJn
         e649jAeQUK76JSzbVe3PWOIEELOBA/PO3PFyKL1/YIMQszFojiZiR/AOBFE5pHe1y+ti
         rViCdYRdfaDFgFGK2wnZ1VoG7SsY4Cyto8IltsmChh56nwaH3flQ4N2D5xbLDcRPDMxw
         67POoQVFdq1AeCLGb/+os/KCK9Ebh+gw+TlGPKBduWISsvb2Nn+VlR2YrOgejkxSSYow
         xdWAs6IGbc9m79h4R37r3V/rqmqQhp043LkLleT4DJDrLe2oXsgUTPsG/M7KBX5/+QCr
         3dgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156538; x=1796761338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=zs6/4pMlgXmzjZ41AiQpUrqZsMJeq8GR3j0dTu04lg5qH4Aiuz6VqsuxaG0NRuemtj
         vPiGgz9+HTmqlxaH8Vkd3HSx5rlo9Kcjw7aHRf2/erXqp2Z9tcS9O52bYkAxAuh5Md45
         DofAVfPxZqc6TnJOxHe73Upy0wL8k3cto7/IpaTL95H3xFm9hjVrudGyzZK3MRYBHef3
         1vdeGoy+KkoGVheMsBadlyXo+lzOUGGCRowZcs9D1SdPBAdcy1QXlk/ijxLayX/GIKQi
         onUYEWtdbd0IKbTFPZ6Rne/uEnnL5sH8hFvhCe+0ZSsc7VIiNyE4AhpZH+Ua5FS1z6a4
         OWzg==
X-Forwarded-Encrypted: i=1; AL+hErEPAIul2gK5/6lqn6C+EuyVN4JmgZ7aRGc8gVP9X24gKgSfQ2m6M2xZBBiGZ79HJJHTpAg5oPAK2Xe4Y5hx@vger.kernel.org
X-Gm-Message-State: APuU4Z/6A7OpYH9RJTZbeHayvEyzSVSS9dtTRDdQeF+jL2cV8+gSO5+U
	PGLkO5WvpW5PwTJoySgkUpgs5cSI61RHQpDqWGhJfP1Rpb8jVG8Uyis8k+Z3K0BK9xuh9yMKjYN
	mFOBvi3DIElRTkomby+IUudoRwOAu4ww=
X-Gm-Gg: AZFdTZcQxwturKXyOb25BNz+g/4N3xT1khKdlLzArmlit1Qq8CZvxLHmI6v6mx7rQYs
	DeRXXoNP2xQZEaGMSkMJfkUvcNZSFpw74OB000foxYthQ6elFr3qopYjbcQ4EjUnqrJ/3vrZmjz
	yLcfXB9YNUq6G3AE8TS8RIxC5Fqa5H4qwruay4X6l/FqoFKr/0Vw0HYX1tKhlJR16NuntgU+jME
	fauTmHaGpLsdxTZtjrF0dZd5bQQso35pl3seRIYPHlZ72CrvqUXrc35mz7gIfe9y0fkkCYX5BGw
	prnmtzf2ZHKhX8EpgXauiW8VNoatjlKYZG8SGkZMOFo+yrOLTYHyBI8a7xJVBwNvaRO1hcb3rdz
	9d97l0lATKUEx5PJipabUTM9lLS1ZksRGb9rjlU2mdkj1GTPDxcUn1G6Ps1GbCfXTJQ2+7Q==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr26435670a12.40.1796156538030; Tue, 01 Dec 2026
 12:22:18 -0800 (PST)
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
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com> <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com> <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
In-Reply-To: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 21:22:05 +0100
X-Gm-Features: Aa3M54oj-d3LyFAUqnwRz3v0K6CKB5ViQpEOtQPfU_NHy0JGK6AEFsEDF3p4gq4
Message-ID: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>
> > ...
> >
> >> > This is exactly what I was looking for.
> >> > PROJID is only singled out in one place (here) when defining the mac=
ro
> >> > and a comment above the macro explains why.
> >> > From this point on the macro describes a trait, which has a very cle=
ar
> >> > meaning, without mentioning any specific flag.
> >> >
> >> > Good job, bot ;)
> >>
> >> Yes, though, when trying to change the current code to use it, I'm not
> >> liking the name too much, since it seems like it's a subset of
> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
> >>
> >
> > IDK, you can try _[GS]ET_MASK
> > it's a more accurate description.
>
> (definition reminder:)
>
> /*
>  * Writable xflags used to check and convert from masked request to unmas=
ked
>  * request.
>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>  * filesystems that support fsx_projid don't know about it (because
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>  */

If they don't know about it why don't we strip it?
This comment does not explain this at all.

Let me try:
/*
 * xflags that can be changed on a filesystem that does not support masks.
 * The VFS converts a masked request to an FS_IOC_FSSETXATTR style request
 * for such a filesystem, so these are the writable xflags of that interfac=
e.
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the project
 * ID via fsx_projid.  A masked request selects a project ID change with
 * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
 */
> #define FSX_FSXATTR_SET_MASK \
>         ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>
> Which of these do you think is better?
>
> FSX_FSXATTR_SET_MASK
> FSX_SET_MASK
> FSX_UNMASK_CONV_MASK
> FSX_UNMASKED_SET_MASK
> FSX_CONVERT_SET_MASK
> FSX_COMPAT_SET_MASK

FSX_FSXATTR_SET_MASK is ok.
None of the other names make much sense to me.

You could consider FSX_FSXATTR_MODIFIABLE
named after FS_FL_USER_MODIFIABLE.

I don't think it is better than _SET_MASK, but I could live with either.

Thanks,
Amir.
