Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989321;
	b=XwvQv5XRozDfwKvetXlUmejNmtz6aSDMxwY+Y4qkeN11HShIdZy47BJpZD7ayi0dYOV2
	 jSOmJTaxm2YuaVh3WN4D5yUtiFuE8CznXxFo1RaKQFJAZjcCciOLmzkmVH1yqib3IDVbe
	 wOGaLxVzcN1UImnvfvZHCvcJzGEXUFMsv3oXtX/bHbtBm8l2oHZ7fPxc42d1H2b0LoWbU
	 lVtAA5RNWQu2AvSu3BpDeIp1m/+tB0YEE/n0bJeDD6yBiFaxKHXnOkx9Vf0JVSk5g0Gf2
	 IvGHXIfC7c3kBaRIuKMsqmtOD7kvYX8PepFBLKStZRsh4X8rRF9EP5sAMAEASrzxQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=GjWcfWDnSewTRzk5MRlK+k2JMeETf2SM2R8BlTiBfTE=;
	b=pz1DTFCne9tCq1QXuoJwgW8K5ZlQ6Um/PMnV4vHDiYnT4tUd96LdU7VK11tfrF6lOLNA
	 +0mnjIfiRH/0F9y+LEBpvSK4uHHMvrx2MoH+m/sisykRHg1NynmqWi3A9Ej9T/wM12+Sg
	 6RYpsLMaQXV58eglXXZCuS4EOYNswBgz9LbQS0xyFvoEA2uLKaGAB/1N0nw0r7OKEZt1H
	 54mQNM6Fzpjimn3cCi2f2lON6pZKyTTjnHT+mgHc53sUOKmN069aPkCPnUts5VfPt+q5t
	 Sm8LKabFmYNr7ujIUDG+DkKlhuAD5y65mQ21miiXS4yiV49pAdKiUHLmG5PzCnR1uMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpWVcoY9;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA1D606A32A
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 21:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA1D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpWVcoY9
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a358881793so5141799f8f.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 13:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795989319; x=1796594119; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GjWcfWDnSewTRzk5MRlK+k2JMeETf2SM2R8BlTiBfTE=;
        b=WpWVcoY9o8B2czkCOM0sh6j3I09TTwvuAE5Zytz6HO8JhPW1vSXcU/rCtp+r6rpJ1t
         8WlK+ctD3fpnNpKm0U5fnvRCNf2rz7e+fDLyuehTKJV2NLlF+CjN8KsnJxRYgZEIOxme
         r2yih42BtlJrSuty3lykvk6V47ZyYIRV5LtK+qpsucxk/hM+0bOtvF6iJ98tt2GuzZuB
         3ZHzNUJduTEYgV/yeSNXLvLxel/VN0dne/3rMMhUH85IFq23Zq4VLlbeUX0rHMapgils
         vsRHRymy0ut5lFfVHdU0/3nxwFJme9HL+P9FEr3UcjYfnOd9QY8hILAAza+iHJB2GqUb
         04cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989319; x=1796594119;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GjWcfWDnSewTRzk5MRlK+k2JMeETf2SM2R8BlTiBfTE=;
        b=HNIlVyZRi58e+mwf6wSo20XnqQQV2ZVDF75a74rG94cQZy+Uzgtq6aii9tIeAI2aB6
         /czqhT0U5s0ZplMwGr3NZVJIgjoH+rkQTpHa7DYM/gpay19SLtP2TzrDRJtA06ZT4xVE
         PpgrASu0mX4eUcrgT6A4ZtY9oQC94ljoyayJrENrJ+wQn2bpbjIQTxLzgU3NIryqV9Q9
         Ymb711KAU6Sm0Yjk5FQAU+FsndaPR0BpWdl0BQ1LXT1ztja+FgB1mPp6kc6/5Lcy8u1Z
         5z6bGMOX1XSTAL1bPv3zLWlWt0H5wF7ePbxKZ1KBcbouJDvjp2qz3OMOsgDG8zenxDha
         byXw==
X-Forwarded-Encrypted: i=1; AL+hErFF0OBsT5rrNWJmhwWQnzPL38TmDvCcR47qquDb1zMMjGLUNT7lR8sRkvO3kGdm4hGHcWkuoumUbcBebWtP@vger.kernel.org
X-Gm-Message-State: APuU4Z+3nwhbcen01rGfS2i6jCZoB0Xh6AgM8D1ibLc/oMjlMyxMjtsW
	QRWYFwwhDaZtuivUssdGAO0x/Qd7Ab+xJsSt9VygvxRssrkhf+/Y5bIu
X-Gm-Gg: AZFdTZdOhN3V9hF+fomWyeNzXiYoPfJSGWkkYh019RH60PQtnbsJxi2ONBmfONEubgd
	zaAjk73tLCcwJYsM0vWMixQstngwEwNxfNGRlDrAaQvGjKISA4XH/1l+I2/wFL/o/Gd1Ad62+UO
	lbAb8P5jP1wejoTrpTrA27sd77ivBAb7oOMNVE48Izo2axdXgHxH7rma2IVajT3ttsHfO2/uiIL
	jWndOwZcD5aZOnmwc56Xjw5BDefooFpqp96dADltk33lza51MxS150zQgXTTojZi1iUkypYmY2X
	L2eQH7/VXWL7ij5t1fUfJigkd3TzIA6tq/8cDbpGJm/LPMaE3OBUes3wA/M24S+jS36MfeCqTLX
	SLLalOcX0ar5lvlDYZBTeqNI6RXBk7Dz7R8kWiFbqPBCY4rWjK4COw7URPL3lcbkQROwKrVXtaK
	FyKmcvLR9ln7vhayoNdALkYCSJswWAqAC9lU0PE72A/H4LZRLHF6u/umAJUWhW5ttl0O3As7cN6
	8O/HTZPbzZDvJp+ExZSow4rlYo8ZnM3m/eeE3HaZcEy+5dCNIp0hoLtkqqL7dn/7sSHrjZ7Qt+D
	g/lZ8WfxRFzy9fdSv53F+0ByRg==
X-Received: by 2002:a5d:64c4:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4abb5fa17f2mr64462412f8f.40.1795989319461;
        Sun, 29 Nov 2026 13:55:19 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d55sm60188730f8f.5.2026.11.29.13.55.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:55:18 -0800 (PST)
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
 boundary=55d938c1187735d86cbf36ff5442822b1788f20fb9bab89bb4d96a9af24c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 22:55:17 +0100
Message-Id: <DN812U4PSXRJ.3CIKRGTNDHO15@gmail.com>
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
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com>
 <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
 <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
In-Reply-To: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>

--55d938c1187735d86cbf36ff5442822b1788f20fb9bab89bb4d96a9af24c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 10:30 PM CET, Amir Goldstein wrote:
> On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
>> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
>> >>
>> >
>> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
>> >
>> > This is not the best description of this change.
>> >
>> > A better description would be
>> >
>> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
>> >
>> > Which is exactly the behavior change that I asked you to spell out.
>> > You spelled it out in the cover letter, but not here.
>>
>> Hmm ok yeah now I understand what you mean.
>> I should make the commit more about "let userspace know we have these
>> too" instead of just a "add missing flags".
>>
>> > The commit message should also mention FS_IOC_FSGETXATTR
>> > but for brevity the subject above is enough.
>>
>> what about this?
>>
>> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>>
>> and the masks patch could become:
>>
>> "vfs: fileattr: add xflags masks to internal and user API"
>>
>
> I see no reason to go there
>
> "fs: advertise COMPR/ENCRYPT xflags in file_getattr()"
>
> is better because it names the actual syscall name.

Hmm ok.

> fs: is more standard practice than vfs: in this code base.

Ah, I did see a bunch of commits had only fs: but didn't think it was
most of them, will change it.

> fs: add xflags masks to fileattr API
>
> is just fine as a subject IMO.
>
>> > The commit message should also mention FS_IOC_FSGETXATTR
>> (And I'll add this to the description)
>>
>> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
>> >>
>> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
>> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-writ=
e
>> >> for some filesystems and read-only for others, to avoid breaking
>> >> existing filesystems.
>> >
>> > This sentence is very hard to understand, because it is missing some
>> > important information.
>> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
>> > SETFLAGS ioctl and read-only via the xflag apis.
>> > Also in your documentation patch, you list them as RO/RW which does no=
t
>> > fully convey this meaning.
>> > Don't forget why you started this patch set - BTIME is also going to b=
e RO
>> > on some fs and RW on others, but in a very different category than tho=
se two.
>> >
>> >>
>> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
>> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
>> >> all filesystems.
>> >
>> > ... in all the uapi flavors.
>>
>> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
>> since casefold can be toggled only with SETFLAGS, but not on all
>> filesystems, while saying that ENCRYPT is read-only for all uapi
>> flavours doesn't mean that no filesystems supports setting it (well, in
>> this case that's true, but in general there could be a filesystem that
>> decides to expose a FS-specific ioctl to enable/disable
>> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>>
>> Anyway, I'll change the message to be more easily readable and mention
>> these cases.
>>
>
> Just try to keep it minimal but also accurate.
>
> The fact that ENCRYPT is settable via another API is very much
> non interesting for this context, so just need to find a phrasing that
> is not incorrect but also conveys the rules about when it is ok to
> put a flag in the common mask.

Yes, what I'll say there will probably also depend on the new comments
for the constants in fileattr.h.

Thanks,
koraynilay

> Thanks,
> Amir.

--55d938c1187735d86cbf36ff5442822b1788f20fb9bab89bb4d96a9af24c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawyfRQAKCRDmj22qf5IG
XH5iAP46YExFZZcFyPb92rBl6Y72Y7Y14QPf3eqau18EqGwKdwD+IwLX24o/3OA+
9x1El7f5H4f/LPi7X5Yi9aQxKb7deA8=
=NChg
-----END PGP SIGNATURE-----

--55d938c1187735d86cbf36ff5442822b1788f20fb9bab89bb4d96a9af24c--
