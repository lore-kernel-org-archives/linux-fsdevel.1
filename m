Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345530;
	b=yhf2+P646rC1xPy2i9ebWwW5iz5CA+cqOIn3FvFGjelJLdaimPTAkb0owUmTJcdAe4Xf
	 0K2tfZE8kDOtg9YoCGbaYnVFlE41+2my77HvpRu0doYog8Lxho4ifrAL/L3iZhHLZn+/v
	 05jsvMEKzjSO9N7QDZJec4KtOAIygQshpCaJYPb8QCJTKh3OdlEpRYvw04+k/u5GPJd67
	 R8PcxRfGy+b61FVJjKCegzYeK8Fo49d95daTZKAfE6TD65v+6uyYLlsXAgDJOuQQHuktm
	 SX1zqqNvMuDZPX0SdiTq9zyQTEG/9wnUzXo9OUi9tS5K/5o6Cj/iLMdygg+9gIsWfEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:
	 References:In-Reply-To;
	bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
	b=ha/fj1WEpGsRxc65uVaUVuNnYQ/p8dOalZxfGlaDFdZ3xq/TuAL7V0qYYLkY7HkwrzEL
	 yngs565nE8/IwrtHS20MY/y1qzZeYBCQvqlscoym+iIXv1bDQimRXbW4WS7V1ydJHC2Ag
	 6XiF6+POtKdWwUGR8xfdn3WKmHsMbtn3rUaVH5Vq/9lPNNVCBOwAKx3y5NjcoJm0LTtNX
	 aGVEodSq3FgN9aG8CmzeqWuhQaXGcReFQ/zOgvFaUqSAmb3Cpvbc4feIgMqQKbLv1Wopr
	 ZvL/3dt2FfI+QrjdLaMXQG12HDL0F56AV1uil13NS/sRnNiUqLmEv5lC/Z3Yop3tF5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4aim3WR;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DCE606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 00:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DCE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4aim3WR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so3068425e9.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 16:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345528; x=1796950328; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=u4aim3WROmAOyuIr754992DZ1jST75kWxrWPTFFIRnZh3ilKFSQnOFkglgyrnXnk8f
         L5pu03jJGAp7Kyh1cIdocFvz7ZvjX3G64542FbI77xb920u45FyuVjvqEv2u+6+He6WX
         x8BluRnLH7iL8ElMqZSjqY21Ax2mh8xIbj7sgXjPRDUEVQzz68htgTknBPHw4tgW033B
         d3Shhf/HCraXEMMAIlNX62dCMlaQi2g2QY2AONyy2Q9D248vGZP7pWhduqDstFlNzBSE
         Ea48vscwr0tcnhvLEMmRuRH2axYQowACBaSs/CBqBevBfzhfgxF+ixAa6LMbAuypf1x4
         1ZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345528; x=1796950328;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=2V7JQn6+bQpoKeWtYKB+qbO1hvJVo7i8pbtD9tB+jmYUrSaT4ONOrYxO+yUIeRBhkZ
         llkkJnB9I5OmMcI/LYI25JAiqWINXa7akPDnEjaNf/4sxXQmGiHGfg6NuS7OTS9aA1Ap
         Pg5yUxXpJN8h6mm5xXRA3yWaKro7pHJtXOgDnuICywfnZGd8Peyh9E+0uxAewLuXx83x
         x6ss7WGm+LlyeATknHaCn/Y0MTDYWU51LnJPHlOgyFsmD3xg1AFS5bUS3qXQ3LhwBKss
         jZKGjEewPv22gtkXFrXSQMmakKisdbV0fUGVcOcIy6B7rr76XHBr8RDeIZ5idnBfXCI4
         9DLw==
X-Forwarded-Encrypted: i=1; AL+hErEM/pSE9NgHuv33ZUEi7vnCHoxeOpMmtKnYjNI2aqTdzd20oAFIpSSCt8VlARP15Z3njDt+Z0qHroObMr2M@vger.kernel.org
X-Gm-Message-State: APuU4Z89s00//Gw7pEr9mKwbwuVcAwU5Io0JA2WkCfx7KBjvnncHeDgb
	cVswmE/HfCeP35BPQxlq17I/j7Nt1AYnrkQVI2h2/zDFRYww1pDyAjy7
X-Gm-Gg: AZFdTZdex5hFtJJ27jzBh0pkdB/mU78PNUiH5819u/Gx4jD3JvX2hC16Mt8T8RVjVOt
	xqL4Su7NbEAO7yQmapIL4TBuZC2wnYMHdDoD8/ATsjsQbXdOsrNJKW8wRHfNcKm0hhefir11VmO
	xWhuv5hxzNgnekGBeKor6037sTwaN+C13Ih4xb3cocqpotJTVF91WyMu5iNmnM7BAzuzhLyzB52
	vlrCaxfaKa00GBOzIyPke7VDIF2fFTVdjsuElxS9LqiEHb+SaG6LZL0dgr/9SlEbhT+UHKh9PEL
	H6MjRZzEXBJjrolq3VLMoewbMNfvHieL+okjX3JO6OoFPHAIjJJpkfdUhZJRJtWCMZlo8uMWyQM
	mTkzKFQQMK6VKykSE7TxkE0teQT0nOmB3ITJLzw+WHUFx8FMsR4kBIRlEd2/LYW7NlTF3bk+LcO
	gHzwZMh64oDwwqULD95FAiJ1ikXA5VH8fpRJelHZ6NneU8JYLtomsT5iERwYASnT+KSC8281zfg
	jNPgt2VoTS6/msXybzoWFazSMjewgnRxYlwV/7ySSRnfe9Sf8aMeN/9v63fuj6YFJ4hozANsRx1
	FeiolEOzm1FvMPdZ3ZOvScdWoQ==
X-Received: by 2002:a05:600c:1d15:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bbeb8cf94cmr5843575e9.31.1796345528400;
        Thu, 03 Dec 2026 16:52:08 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm28793635e9.1.2026.12.03.16.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:52:07 -0800 (PST)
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
 boundary=717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 01:52:03 +0100
Message-Id: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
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
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
 <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>
In-Reply-To: <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
>> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com>=
 wrote:
...
>>
>> We are talking past each other.
>>
>> I didn't mean to remove any INFORMATION that you included in your
>> docs, I just proposed a compact format for the same exact
>> information that was in two bloated tables inside one compat
>> table, so I ask again: what information is missing in the table
>> format that I proposed?
>>
>>> >  | ``NOCOMP``       |   -   | RW  |  ....
>>
>> is a non converted old flag entry
>>
>>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>>
>> is a readonly converted flag
>>
>>> >   | ``BTIME``          | MRW | -  | Birth time.
>>
>> a masks only flag
>>
>> What information does it not describe that you want another table or mor=
e
>> columns to describe?
>
> Ah, I'm sorry, yeah I understand now, that makes sense.
> Basically it's "concept" "xflag support" "flag support" and if someone
> wants to see the actual macros they can just grep the concept string and
> find both, right?

Updated: https://koraynilay.neocities.org/vfs-masks/fileattr

What do you think?

Thanks,
koraynilay

>> Thanks,
>> Amir.



--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxIOswAKCRDmj22qf5IG
XBCIAQD5mbQZY3sAxv055Q7JBxvGGg6q+pZAyxbg37Rn1CQ6ewEAqyesgk/WcS8y
g+vBpo3ZWJqVI5WH3CGhroLJScoTqgk=
=bNwK
-----END PGP SIGNATURE-----

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff--
