Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990957;
	b=kFnY4YO47sH9Vs05+7Ua9eXjKkopKc+9/L0OLj9dPiwH78ovYX9gn5APxngKK7O+5oAs
	 Fl0ArnwNhvAeSCfRoq0WHcI6NxXGkLMPNb10n5rdP0Dj7eeTLlsJtaoQS9t8CaW6+PSQK
	 f0ZWrA5joKmlfY2LPzEGXD4cbH7/tR6dx6RjQ44qQLNSrnzen4POT8E7OLlnazr+ngj7D
	 uyeQh/7kkY+ARwkD51wEh9pzH3dB3tvzplf3BGdF96yRdvGYTm5ZzmW2awkkc+trUwNB0
	 PEbQELgEHKuGA1bX/lEUcZZOdGzcCKjlc2taK486QO3TqfwDMzwb96I3mB8SPieQE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
	b=v1X8wz6HULVEqLNRwPUEzYvq9dOME5s2tAqfKejjS+BUIa0a+wTohsHCIBd0J6ado7l1
	 /X5N1G8uEtyGQaZ4+5arAcBZe0voC/5zbMnUBpYfi1r3jtZr/wnhyZkT2pZL7PhsWSICZ
	 07G9qWpROXl/F1MZqPW0/f0JMDm+0uvBEGNd0jmd9rVeRx9bcoDSITH5pJ18PPDoMdO7D
	 rC7zgX23pcT8S0qR3Part69cmIQXpENF7rD6ite27HePCK1dacJQF/XOBNisNN+pcAE2l
	 rLEasjCpOzNdFGdKO0oPuDdNd+QpvEjy70DhSz/cysvBzHoHI6Lft/ljmNmrAcEpLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F5E606A32D
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 22:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491971ac844so8539045f8f.2
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 14:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990955; x=1796595755; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=s0HoyBHaorChJt8CZI3dS/c5vN26l0neITWJhWonFIKutLYeMpxvHGhW3Oe9ltfOo1
         Iw7a6N46Fv0iZrQk6Q/mP2CXY7TlKyWlH8QV4aDjSAEBqUJtXZwJX0UFB6PCHbG6yLbf
         qEtTCMG7n2whGWvvvTQWkrv/z75Ry2VT3y86BDGQG01fGayJ8F8JX3Li2vOm5JPzR0km
         nfscz5t+yNpiej3OSxyFuAEvHXDtj9Bh+Yb2bi5+2XI/4nJK7JkAjDme9vkFxAClkDzk
         XEo4L2KsipDMXkyVYNfhU0PfJ162LnrDCXCUSz+pvD1Aigg/SSDV/0uQmAeFqm6YO2yi
         jY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990955; x=1796595755;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=JeIm1zm/UTncdZtL3fV7Bd99R/fC6E04qOuarVyRIEYuTpNJjkDlwSuwBImhpJvgwJ
         WrMrTk8af9ypnZSyD9WAhPtlNjv2hkmqM7oWqXvSgnI09FOzjAajDOA/GTb8wPIzOdVG
         wdWGNRyz7lEhMMs/MeMpfej5eK+YKclBiGyyR1H+YNhJq327zxDbnNzCeXJHG60exe5C
         XRiiSI03SiR98kmELE/iY84HhU3byqF4EZTvw555d/0HyAd5/4w1Kkhtum/9X6enZ0d/
         TPgSDxvbqvOFUvM6b+yf40bQPW5OG6+y3o/nWiZSKzwKgqalz09dV/zixj76uenL6uov
         Mo2w==
X-Forwarded-Encrypted: i=1; AL+hErFOD8Cix1sIqVKTrWyeP2ZxDFaLNcbKpgS5i0gEaReVw5Mt3pAEp38/gE50YUd4FHJc/OyH1VXAtEDeB7T/@vger.kernel.org
X-Gm-Message-State: APuU4Z9r8A/SwXqEDvthXY35rlO2EURW1amNp2E9PLmkAlJKd83Qt16M
	UWIczXDsIHtUm0oi23BJka9MmjH9WV7hLo5eOOzw89D5a14SAxWqHiiM
X-Gm-Gg: AZFdTZcqWhMlFnmvmqlwnN9Oa/v04t0Qo3Lfs7SdbClvtJc6Li+vQtdhz3a6dvIEtrw
	cj1tKVph7Yf/XqyrPcnQ1mV4NY6LdKqslfD0y3Lyxf6cN+0IrJPRhGdqZg05kD+/nRG0Lk8ksz4
	CvqQq60NMwOd6c1HFivkM9F4Wczz86GlhklWwy4Bj2cnMNfOrQ438P/s+W1YYfyFQNpTGoHnVi6
	y1peoyrWyUDSLeJXQJYNpEgdgZzxOE3W/PVYX/S71oEbAWY85YL7yzHW2nYnmOzlai1ggd7eUe9
	ISYFZ+uLOIRRenyGXb3r/VLYMHxtfXc7da6T4rVjR0JQ/+aPREubWJGlcu+n/XoYoiBEL+5lA9l
	eMpJA5DRM3VeCGK2N6lqIf8kNXyp59wh5Ah+hoOr6/Xng2fZ0JjXMdYtOmNMhTkr6j4b2EUR0Fz
	p5n35EPnrcx1Qc9gruHiq1yJhH7oCPa2S1/LtfNw8dqAyrjxYByTGUPI0YNuazobujG86Urf7D8
	D0gcbmargqnqMV+zhQJwd+F+pfVSBeLgEFQlMPWkNfRpLeVzmJao0EejHpP6bkzMFGlvwkymLLU
	sCfDwyBA6vkMmOtwvScdfbY9FE2oJdk4RbFlWF09wcVsYjI=
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr66472767f8f.6.1795990955122;
        Sun, 29 Nov 2026 14:22:35 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm59213157f8f.30.2026.11.29.14.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:22:34 -0800 (PST)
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
 boundary=3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 23:22:30 +0100
Message-Id: <DN81NODDHO4S.UOA1QW8CH6AQ@gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
In-Reply-To: <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8


> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 9a8de4190133..a5cbec020f16 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -64,7 +64,8 @@ struct file_kattr {
>  	/* selectors: */
>  	bool	flags_valid:1;
>  	bool	fsx_valid:1;
> -	bool	has_masks:1;
> +	bool	has_masks:1;	/* struct has valid masks (get, only out) */
My bad, this comment should be only /* struct has valid masks */, since
it should be true when the struct has masks, not only on get.
> +	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for in-kernel =
calls (set, only in) */
>  };
> =20
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa);



--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawylpgAKCRDmj22qf5IG
XJ7BAQDo/S+5K5L/ZtrxHQzfeFPlYRREfbbpOAYiHHjqKRmPtAEA+BHoa2iu4SYD
GQj9TCbhCh8CeNW24x8sbsE+At/d6QI=
=byti
-----END PGP SIGNATURE-----

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f--
