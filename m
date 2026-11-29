Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920461;
	b=LFdNoRCFUyDCbSDLAAa0DXM/2oEySGJt5VAKYsSPj2oZmXYdzL0dKUT4KM7RnFxEGiGS
	 YEWAT70wVLNM+L20Gy9/g9SbwNVNS1ZRIpzloa3I1t2/zggIRARi2rq7BxJhKGxWytfhe
	 SQqf4Ssw7TNnroq96VIPHs+MFGImjfyQOvEQwYGPzFr+j570z0Yxae/5G8K4Tqq4h/znG
	 dYLkeUfvksDQ7movH30I1PpxXkW2LrN7T32joDEQq/j/l7HXLTc1kPsxTNUAdjBP0Z/pN
	 rhH70tfUIm9SjE5mk4JWjZPZcwz+zp+pcJPgAYQd8HdQ9MS3JhFt5R8IxxdEz6ZGUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
	b=E24ZOLDYnF4cduS/+UyjJKUGtyfRnN4qFB/R/BlCSIHChRUa3p5zraEp795j0OhKHRsI
	 P4DNqs29cB+xSlDlAYvY+ObPcAvDuCjCmHFPkCBHJdH2ATMhtzRsreZ8t8FTJKW3Equij
	 fF+Eo/c6zCI6VebMDgozZFb2zi9xRUEmWvnzbOuSGPgExDRU0bi0lMXYeQv5N72WQ8cf1
	 sps0tv5nVVvAiiBFcZTUF9hThLzskQ8hHKpZINjYRsfNe+F+rldOfbfhPMZn/3jTPmdho
	 3ClKt1dKBvCXyR8JL1NZbqTiXjMq4Jo/l2aJETAE7pxo9Uiw/uq2Dp6uVrdwR9pM3qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="td3/sl7A";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4DB606A326
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 02:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D4DB606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td3/sl7A
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so8443145f8f.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 18:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920459; x=1796525259; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=td3/sl7A+WXuvoEEo3h2Z9rc6FUdbuWy0Ivlw2vEzRaO7nupoRNHidLn23X0Jx/IyX
         dAyrka2FGwvYNYJQLyzdeL9/vUr6f98tPF8fsCcwR7iuJoFfJHldLROzB94/CDglD1Wa
         MSx6XCK2UHna/xJVwHUG/YbJY9qKXJXiIX+qBzc+gPkrSBxvt/cjPpijFYK1sFXB7KqP
         5GKNjtsIi2XpeqXNWZyukNIscIVYzxQHgDZ8k/Gag/BFS4bk9HX3glHC0fu+MC9JZ171
         jm9crWQfiRn+ults2Jo8ZWSUhdaQ/91LFzm9iEIEZnhmaPz9eRUmzoX3OgiIxDQao6Tj
         Bocw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920459; x=1796525259;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=XA28jalG8d3ndlAe9qugnIWa39DdJgvboS/3H5qRIoU86pgFLlW4Cty/22Si+bxJFb
         97OguZSK+Sr9TBJLBw1UJfVsHylM2st8uelcEqmHv5ggFK2me69LIrdqsyXi4crZFRI6
         ZLxNLRqJhds1ffH3Fi63rN9HpeEjMfTf+YnQ9xzMb14Ilpf+BuANtW2+bebAcfRkFOhd
         DhGU9ihzvpdVcQJ8s2YF8bORrfu87q13IEaJdnCymueQ1ygd9qeUaOGFSnZ1r0NuJkOw
         IlmG3Gze8mw2MDuhqL0RFR7LP7bWavw/wMGZx6/VMhVGdQmo+oOwjkUEutnzOEXoWa0d
         ThBQ==
X-Forwarded-Encrypted: i=1; AL+hErGa97szk8WJ9pAAkgKKjZVQvcD9Sz14tGkBNIhJ+IPE4NXcL2DDSQjRejWIlGRqU9tpCNXRoN1QXbnvdoVL@vger.kernel.org
X-Gm-Message-State: APuU4Z8ltxZeyUyh43SEhY+2FJNmweOhcOlcf9iqnxttHIi9C0Lmmwoo
	Pi+5jTI8/PrpG1YCO72Tx7FdwrwkDEckT/+QHEr0+75N5NlRXtx7s07b
X-Gm-Gg: AZFdTZcCjTVHLlvOo3u3upY6uCyNJjmvgSsd/J00BqlgAiNIs3TQteAvL+w/TfYYzBY
	oLU+EDmOtlwdtg1e1paYxusG0gQjvcmj2KvbBq2Bv1xEMoY7tfhDgBJ4CzGMKUuvB1MXZzJfhba
	kSML4spUTd7DQ/ifXXJVsnuP9DjJeJMU6lCBmlJ3+dAeAlAfAnC+L9yl/+mSnaIUhYqgPGSMsDj
	NfYI16gzNyOgGdytblngkW3TeHxP3Vp5WE8ieVVZdpKAdgEhXjdjmkUjdnrZ0YDhLvZ9fNh1lRQ
	HxH0r+f/fVOV4YqTo6NMaecBhCctFw0IZg7Og7BmOa24kUga1LAePWWWjdYFYfliNh0oIsvUaMS
	qR2+qBJqB9KDI9cMSAJloneMM2hsYc09kIUnCdpSBg36z5Qd+O2jcdj9RY4lgmDlUYEICB5bfI5
	uoFeyoQLafJVwowoBJX9XUQBidkLsP8BazvoFFzZSpt67dwcuWILM6py9mkaXONZGfGbGcDA0K9
	VdQSx/fmDQVneL8Ly+Ii4YQJRj8DWahj7yDrcjPHeEthdeC2ra8zyfrnA5cIKoXn6HrBSp5bobB
	14eUODDExyhKNbZ7JsCyVECWG2d6b5pou3X2/TxO6h9uqfs/czaPS1HcZtsPN+QHtBjH3nLQ8YP
	S7vs=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id ffacd0b85a97d-4afe519cf4fmr48254184f8f.34.1795920459360;
        Sat, 28 Nov 2026 18:47:39 -0800 (PST)
Received: from localhost (93-38-122-106.ip70.fastwebnet.it. [93.38.122.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm64385658f8f.14.2026.11.28.18.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 18:47:38 -0800 (PST)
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
 boundary=2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 03:47:30 +0100
Message-Id: <DN7CO169EDVY.1EYSF07L5VNGK@gmail.com>
Subject: Re: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Eric Biggers" <ebiggers@kernel.org>, "Theodore Y
 . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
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
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

...
> [4]: https://koraynilay.neocities.org/linuxdocs/fileattr

And of course I had to forget something.

https://koraynilay.neocities.org/vfs-masks/fileattr
				 ^^^^^^^^^ correct link for [4].

> [5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
...

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawuSQgAKCRDmj22qf5IG
XGkRAPsEQIKTw9jQMSOJEVyq+lWPDBymiyIaGRxCy4XCrSCNhAEA6qucYhcj65pp
AV+gigiVTqiLvrc72bQitX3xl08o9AQ=
=/3QR
-----END PGP SIGNATURE-----

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44--
