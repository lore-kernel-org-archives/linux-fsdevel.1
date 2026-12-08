Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759647;
	b=GIBJ9oUObhSZt3zbtUJZEGAWGRtLdm+k7FRl4DQ/WBKwyBWtuF5zYnQC8ySCYcN/8cTR
	 uE3eIpyzniZWPMa1CdPt+o51k+Ep9vS+OBVTbVXNsYZqmMkWoPLLDwif+CiXE9uH0YFG5
	 vfHmvfuLkUU8TrEN9OZYsDU3aTXtLPvyuYOhGVJn+DjmU6l+DCbQVTfpDVqlNFiLxUpEh
	 oliF/EVsMg2oh3kzFZINBbPX89WJCxccKMV9fpjDWQQDJpHalXg/PGu+Dse1x8j5mxf3l
	 aXva//aAxj6itw3VBqx1Nn38Y3Bmi9xPtstUvrros2s4RT1CLu/Bu0Z0y8Yr02Uy0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
	b=wMclmh2l9LKlAEQ/5kD0CkvX9GfZECgmqy9JF96m6PYdrpNmSjdeOwYEwv2za3RM+7B4
	 qdq+WiMBEKCMY7sITv5RCkaA7XZRBenO3+zU7NJk8P/GaVVUviWKV2tqGVaijnU9gCKh4
	 XnC8ykm4KJii2avefJnXlld7B08NcLWPpz5jwC483Q2fu1vDVnD9OZXETnkNfCjqfeDnS
	 dy6hreOYwMBfb3YhyB6H+FYludHvRq46GBFt5ESwFMW0eFPpntrqFOwJX4RwVwmlMoo1z
	 naHZMjSUI7RoWhmn+TwrgbcfSwsEHe9Un0ohTaFicPU5pSRWDY2iSQ6UhdggNEX4YtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8CC606A330
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F8CC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb61185057so723495e9.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759646; x=1797364446; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=IaPRil0Ng/YAEvyYllfqek+eCSU70MLzzjPX9fyX556RVRKCQjVmtoYrYDyVEyHjsn
         BVZ4qtryL8xpJn9sGc0EFIwvk5WuGiT0IqeE/+e/bI2IHBDpt9jmDEiRIMa6SFYX4Wql
         Hst6kn/hgouOVo4mPXunW1lLMUC8a+dw/ZeU/UfurHZJpSgWvbesLhlLlV5WfDSgbZpt
         H784DmMvRIPGKJNmeSfqaNec2LFMgpfq987mJLg4JdWyq9W2XdokmkBjFeAZIEkKQ3pm
         CsvR9sWgvW+Q6OZSTZkdYE/pGVyJ2Y4chDu6IVAQHbB87J5+r7Wyj82Cq1pPoO0jm4xV
         fPYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759646; x=1797364446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=U6OLoZsgzLjFF4dE09sHsXQSLT2DxiLaisckoh5mm7ude7t49FIUI4ztLkkJVtwxdI
         fMM8ve1cg5ITEx4/yuyHxwlmoC6uKhMOBbwwJiNp6onzKZvwUWSgHzKwqk9pgeaKnbzX
         52oe7HXQbII+zI+LBy1rn9nN22b2YZrRkJL4jFBTxpMbWkrmaozjWHhHKH/OWK59Ghtn
         5D/lPSEb4FwsuiQzZtXxks7tajbUeeN8TPXRnwNMvUpDn5DMVAcUsKJXlzCE+WhGmvKT
         oULLJI8RcrMvbjnybn9ssynEY502XxjwBSIT9CWCNlKY2vFXr3rRqMYxjDZhAOqKxh8d
         rFlg==
X-Forwarded-Encrypted: i=1; AL+hErFbq67Etu/r81HI19EOnU9dD9REEKYqcn8SA6nLkcCdDqaQ3UbepQ0yhGNxTLBV45PJ7zovC1rkKnhzeHuh@vger.kernel.org
X-Gm-Message-State: APuU4Z86w96m2sS6eesxKFbFAEQSGBvM5rSeEZ+W7KzSRoupzA3ByaJZ
	ScpkJesd/V8hAbqM8Ew+9NL5BmcleN+ngN5/AFjnPT+1OWuH1M/nX0wQ
X-Gm-Gg: AZFdTZcleVzs3clXP+lzUtEJki0u/pWhAhPlLCxnmBcH4M79ju/J9d3TSQCdMOs3ISc
	vQWbP8ELQj4a4nEjQk+ABlAwE3uudUiwu5Ov8LUT5HzQoQGK5jgKO3/g47SdwkirloSOl7ZMLJj
	3qKRjDHrvuwb2LnPWiuwJpyehIyAoWpbhFY7Fki7sY0srT2jCxJMHc/HqMdzGoOaFmEBx9eWXQJ
	LwsBWPqPeSuPlkZo882hY76YYV1wXbC0/T441g/iUHCjI5SEHWuvhbuXd//E/I0K6up/zzRJPgh
	8VLj5P3/YlPy3w71Th9Qmb5eyiOmyIdTDe3vmkZ1e6m2uJk1JawROBYXj4ViO5sqvGeBcw/auCE
	/Qr3gYTZcXnHVnqlUTZ2SmBFDIHVsl70KeYZS5cU23Ts+dSJnR6atqrZoqk3bS0BGElwyuv0H59
	nn6YU+6ZtxC0IpfApqS/0LVi6mV0c5qlvykN8pBm+vYNedJS74fH7VBX4XLlp5TPhxE4gUY0Mrg
	R9EO01lyoUfv/7v13Yny4vYhaSsMnC7LxEnMNUjBoUzOBBSbw5U4WqtZKzWYajjDswjJXp7/nCb
	cQXxhQGa+LCH+RGTXc9T6zlrHw==
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr7053525e9.2.1796759645540;
        Tue, 08 Dec 2026 11:54:05 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm870728f8f.19.2026.12.08.11.54.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:54:04 -0800 (PST)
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
 boundary=2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 08 Dec 2026 20:54:01 +0100
Message-Id: <DNFM4W2RM276.UN05XYTP6XMG@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Theodore Y .
 Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J
 . Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>, "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 10:30 PM CET, Eric Biggers wrote:
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?  To
> check whether a file is encrypted we already have FS_IOC_GETFLAGS,
> statx(), and FS_IOC_GET_ENCRYPTION_POLICY_EX.
>
> Also, the proposed documentation for FS_XFLAG_ENCRYPT also says it is
> for fscrypt,

Yes, sorry, I missed that detail in the flag table, I'll fix it in v8.

Thanks,
koraynilay

> yet this patchset makes ntfs return it for NTFS encrypted
> files (which are unrelated to fscrypt).  If it is intended to have a
> filesystem-specific meaning then the documentation should say so.


> - Eric



--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxhgWQAKCRDmj22qf5IG
XObXAQC1EML+WkIwRSIwpunYTDXuZGtP61IEuCtVSlgtWrUdRAEAr0ykZyqSbM9m
yXV2fYhSqXGPCMdejOai0l1IFTTvzw0=
=WXzj
-----END PGP SIGNATURE-----

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1--
