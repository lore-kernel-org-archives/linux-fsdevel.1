Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047830;
	b=ssFl8PceZwOPQEbQoZklheWJXy0ZVY0WvmDw+Xz4ZqncB80Ok7GaSv59++buVINoz5YJ
	 jD1QvK3aLtAZIR/3hicGvHJhutE2iNGnjn1foDAMrzwIt/94vjw/A3akhpXjqTFhcpmV1
	 qoxZBS4UFd3WLAvDERflm66VK14ygLH9J6UtXImYSMvBiZ/N0roWXYngRW1/+6nXet5AJ
	 BUyZfYb8K/WXcXxDXnnvZbF8r6H4u4v4BmEmebnSRh3rdgSryceMGMuhXLfHjgNSSl+Lf
	 xd9H+RfXlzZOoQQWuVeOhuupRhbDV48WPSN3BSTvgDsC54+MIqoTo8EhdMxT3GemBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=/UV+OQF5bl6qGUoRDKrt6hQOnPRDL6xgV9CLwhv/ZFU=;
	b=Jo+PqLgSPMb8LQzsw0qCs1xZqbGdZfXCV3xLdswBoSTH9811K7dlwQBlypO1bi8yq1Xa
	 QTN9r2XrGxpyY+wIbdFsZS0Ktif2PrI5PYIBhepXGkebYuAU/zyfGIYXvqMvsaGQWqOaK
	 c2uPQFJSwRDpemPPSR69jyvqqcthBoHJXDfRhhAN6O1b6j9KujCjiDxs1c0pJ8KdPj3tf
	 bpWQknEmkcL5oknpozzlwKSrvhnS6B6J95kC1DPqorqT3v+MwakrdqCkaCUsrWzpGqkz+
	 kC+c4jDsB6MfuEqdDzg+mgl8CCx0T17oTkirWCoB0o/3CuZNxT1LyuSkgKnVnirIQHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayuPNHVi;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7A7606A33C
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 14:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7A7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayuPNHVi
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so91035535e9.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 06:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047828; x=1796652628; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/UV+OQF5bl6qGUoRDKrt6hQOnPRDL6xgV9CLwhv/ZFU=;
        b=ayuPNHViY77iGy+bbqG8xD/QsnQPEsdaYUb1FIu3tcK0uBNubSgW8mPLY0qQ6sPVle
         jIwKsTq21T7uOsrt2D3tYqt+082tfelFVhA/eeEtb5PK4YhO/MZXpNXPdxMrFGzL2jze
         OtrK1V366SY96wlcMfBwFNzcV0+rkk2AM3ThPpmAgSKlLMelqFiG6ETvcdjuIPUA4NEH
         jQCwZgbGPRC6/YoOHtkatELJY+PMReFw6Y75TLDjgLvzRLZcb5DmtLV6t2eV4b6mQy73
         CC+39lXUYgm/WSpojlBDDZd7+XZCafrWvlsyRH2W59jumwG978Rj6q7TAIdZFjz2ri2K
         2b/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047828; x=1796652628;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/UV+OQF5bl6qGUoRDKrt6hQOnPRDL6xgV9CLwhv/ZFU=;
        b=rDZSOAsuG0L+J257gBPTKYqtEEk8BY+Si5TIksR8qYar3npM6cywp2ylsQgUwiJwCd
         ddjOvyU2QFu5PDoNXkm7ZhRgb0TitgN2B+7kAV+Fw3Asr4PcrDqCoNW+9yW5SZgmHQEJ
         ReREdNsjHMympvkY43VGJ0518ENVqyH9O+VsrHFPsPYYLNOgwyLy+6LzlgcQwh+Zz9s/
         1QpiM4FCEXu0tLJ3fRA5BiS+msO454FDhz7CVfLWsLAN23ksv159GqZl6kErAaNS/gkN
         mRQlDpPkdN3NrdW8ADe28JrGDaztQgoiJKp9a0zQczkf9doJfM61ds/cjUYlNmMflaGY
         YzAg==
X-Forwarded-Encrypted: i=1; AL+hErExYMk2+znbjC+GFOK3gTjpi0NPzDnU0mfEUz5BHmIj8FPSnPdkruLxjcqJoMFbvuu7EBpOOwj8Jd2GFwRp@vger.kernel.org
X-Gm-Message-State: APuU4Z9MvMA0EM3tJ+VBBeFlbAcrOvqXQtJcCTALowsYP8iX69wUBMo2
	N1uMvp0EAqahBxCRmoZGbQx+qKRyR4IWkg7Pn1kM2dOtBhKoQW24+App
X-Gm-Gg: AZFdTZdP9Vq8R3xxSjTUViegu3lj4VDBnUKTXga+JIxSagqa0rtOWw1T+BfjpMAU30m
	7CXeQmyu/211yRt0r8NGNUk7tiFYJDrtOT2sLrr5kvvq0QS9mQEEyM5bBAlzUiNL2qvylmFKPzt
	DaiC2BtDBqIx1YXCju4ZESHtA4wckeR7yid05Eu8gHNLdMDUonAyaiZxkMPd5JAj9KwyJ6krRkX
	9LgctUYixkDVI+xUxwGIIH3SzldsK02c0hfzFbZh/Sj36Jwtv19Pouvn2jIbHwA6lIsJjsgaG/l
	4Kl86nWP+QNDfglcm3M391h1Ol5iYSdJmGH2hoE7iMFqeDkBpqgLLhyLYY/HnxXfCSdHtiM5ttH
	dnYVcDU/AusIT2uL1C2ivGbCJGQ/uHnUPlWjW594kNEEVsshqabNTdpibJBRHq8+lSG+SCUSTTw
	NrMSZRtr2ScMeit4P2J+7CE2JT3GusJmZ4sl3R+V5M2S0Eaog1Q/x/QvQgh8ebWvKCg/Z5pYX2i
	SHAoQo/MRCnDNyunVefKWIqqEXNARY1EZmVRCKbK2dyS+qV5rCigD+B12QbC/rj9LGpEq7NuKlK
	d0MhPYFja69j8Ifuz8Q7ckKCsQ==
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr640811685e9.12.1796047827717;
        Mon, 30 Nov 2026 06:10:27 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm64856455f8f.42.2026.11.30.06.10.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:10:27 -0800 (PST)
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
 boundary=40e550140d2796a40bf64b7eaf0271d142da0b3f91106c73716195513c34;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 15:10:22 +0100
Message-Id: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
From: "koraynilay" <koray.fra@gmail.com>
To: "Andrey Albershteyn" <aalbersh@redhat.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
In-Reply-To: <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb>

--40e550140d2796a40bf64b7eaf0271d142da0b3f91106c73716195513c34
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> On 2026-11-29 03:42:33, koraynilay wrote:
>> Add documentation for the fileattr API.
>>=20
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  Documentation/filesystems/fileattr.rst | 530 +++++++++++++++++++++++++
>>  Documentation/filesystems/index.rst    |   1 +
>>  Documentation/filesystems/vfs.rst      |  19 +-
>>  include/uapi/linux/fs.h                |  28 +-
>>  4 files changed, 568 insertions(+), 10 deletions(-)
>>  create mode 100644 Documentation/filesystems/fileattr.rst
>>=20
>> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/file=
systems/fileattr.rst
>> new file mode 100644
>> index 000000000000..9e3515dc4517
>> --- /dev/null
>> +++ b/Documentation/filesystems/fileattr.rst
>> @@ -0,0 +1,530 @@
>> +.. SPDX-License-Identifier: GPL-2.0
>> +
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +Fileattr API
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +Overview
>> +=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +The fileattr API provides a modern way (instead of the older
>> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query an=
d modify inode
>> +flags (like immutable and append-only).
>
> Note, there're man-pages for file_getattr()/file_setattr() merged
> for a next release [1] and [2]. The `struct file_attr` man page is
> already merged in 6.20 [3].

Ah yes thanks, I was indeed modifying those files to add the masks.
(But I'll probably finish those after having the actual code and doc
finished)

> I think it worth referencing these and maybe focus this doc more on
> internals?

Yes, I'll update the doc to reference these.
Should I keep the doc with only stuff that isn't/won't be in the
manpages or have *some* things duplicated?

Thanks,
koraynilay

> 1: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=
=3Df73700438c6cdbe80a28619dbc3f41708e339247
> 2: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=
=3De5a0a8c70331002298f070920e18ee0ffbcdad32
> 3: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=
=3D8afa46e2ada9331c44d91026f1214b8ad4c1cfaf

--40e550140d2796a40bf64b7eaf0271d142da0b3f91106c73716195513c34
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw2DzgAKCRDmj22qf5IG
XPkKAQCcjdasfVEIB4YKnWlcoM315VQODERaJHEjPQkkB8ZEnQD/XtOjeyiq/+XB
6HfbsLKfJybMfcGcOb0wAQEWdqTx+QE=
=98qi
-----END PGP SIGNATURE-----

--40e550140d2796a40bf64b7eaf0271d142da0b3f91106c73716195513c34--
