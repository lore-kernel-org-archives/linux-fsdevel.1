Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684336;
	b=G5e/KfyiQWDv4ef9l7zcftMrWYd3EIPVhAiHsvp97o+bPF6NLRMUJwGBOdiTZI23fMaM
	 Vvyfo9ifVhEbY5xLYvbeq38WWtAcRMVOaQ9JoaxWzYFRmkPedDsdbef9FYkPlHuwQHgrS
	 wKU7jk9gW6tYdrHITdQk6OwvwQN32zfsJ95992TLy6FVYewmNlgNlyY1+zIy6F9jLbEvh
	 WUeMQKkxKuKMU/p0j4HFRSKllU8veMCi1u/hPpcdE8ZK64d600FhozHGdToOlG4qUpp4E
	 iCc1FvNi68i0vmtZlvN7KI9Le0lAKY4awiA5MlkdpCYC5hx/EpOUGoI3t5zx38EZ30A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
	b=wl85qVeM2sYsJZ2GcfAONr+ysn2v/aPcLAFcm6Zqn2NTky5MN5UdpWKKqSu2ffIdaJJc
	 +nDiFFZnBedFiYF9Ge96WLE5pGj4EdNWGXc262mVMsQHm5PblKnx2YT2Ohqeo39JVURF0
	 z2VRI4Bjlun711mWzZ1XVSHkl75UNqj01bkjyIdNa0iwsvlTtQxa2esXG2+cpxlhNGx6E
	 9QYExhmRFKZ7h2liiI3uF4cCaI5wCGqukhvKP8kWlcP38sLLbj7Z9zvCAZVgf0vkFCh0/
	 Ysi819DmZG8D7cxzaCq2llK+AoxI4gbimroOXJH5g+DkKqQX18LM5pvSvEcLwkqu++Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6374E606A333
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 22:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6374E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso4230699a12.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 14:58:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684335; cv=none;
        d=google.com; s=arc-20260327;
        b=pWYFVY0cqG0HxNOtuzGLo+41q2CMHHi5fyfAfWvgqhvIDW1AhgF2to5dgNMYAMMISE
         FzydpC6e85EqyX5GVbZ748Mscf9szG+K1mpD3ETedRfjeBCle3BAsW4pD0SzclElfedR
         d12m2OZrU0CuV8Fk3LecBwrhMbfqGoEOHHw2mJv3m/Z2f11hyQhU+RWsiyB/meARYL9G
         3jdeGUlKqoJeRhGGYaNpoWMgR8Z4U8f0ZKK0jCFCHMwAnjkurS7mPVWBe1DebBPP3LNk
         q91iVULcOzAEzKUtMsi6byzLNOaV/jKgn8vM9TUEDSMAhfGfCpnhw844ZubSniadtr7w
         pW0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        fh=s2jE74xjPzkR9mBWe4R4JMTSCCXPgYX5MGV5oc1tSiQ=;
        b=FhiT5SU4qbNFORKPUw+Xcx4ial6fNOqlx7vK7M/oBaWQe2/BUYjFBeQbR+TxjfOZBB
         VxhdZRMhlf8Yr68EQe+81/tAdioZBMrXgcU7C36VpBq2dMAiAUEOVBbIFoXQ0nnATOrY
         1zHbYW+KK+ubGrE353ptynmCYyTi/AglAziMgxQQr+67zMwY6fCRqxogxtjIb5A8YU/Y
         pPRqFBPo79MVILXJiPp01cXYUvz7AHvMG7fCkTh//pxK+EnQ4guPPr9l++oV4KKWJX90
         APFMfObzdM2pEi0SVImid1gr2q65eVqawGOlwc/2tsmdOgDmj3F3+NZn7fx/1MQVowjG
         GWTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684335; x=1797289135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=UBVHVJvQkTDbNLTW6ciKWSB9VmKcLSxwRV3dKaJIzqT3FqKGKVdYDa+IcLyunE+dA1
         DxPT1Y6LKVK5hPLNcj0RsggL+oUmoYnsYNJXS/Q4+fNFiTCrmz2qwYGwuysL2+T9D1jD
         DLONLla/YXVJGVeN5qkO/NjwqeHwHkYEeRp8hY/+9Nvw+s0o538ZsdslGFNB+mrw4nlK
         ZpQW/HI/+eu4xKT5G4/cmmz+Acd7DGCM5ASdOlp2eNVkYB3+6tRe33UICNr7shHWUOne
         TcSNXAWI15ieM9KNNdzWptAIkkl9/b+wvbQkTWMbBLbTPBjgajZ38kXwJbVfGrOU6v5I
         14Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684335; x=1797289135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=AoZJx6QvSA+mlda1AiqJ6GEtFXXBHieC+LD4QLUWUG6hC50179Lwbu1uesxW6FjA+/
         ujgs5VDeTOrE7FY8LKi0gmO7YfVkKA8h4OSZ4ibZs+/SgN1QLEMqpkMOBPRbUuGZ2QSl
         W6CTRfmBisjPLcl7TadDlW7AI4roktmi1G9YuWhDFS3JoE282f04BIWukM8PhIiXWt4/
         JCjCIDUYRrWBi4chD5+NR3gFTlhY8Eco1kA/q6eKBJsFh51bGPAlYjB70NPVaydNBoj0
         +eRjwV+aO7sYXVTLWs+hpQvCMXRDHF+8KFlj+ExLzt9GLsOYD0kddXzvO+32BrQNg1K9
         yg3w==
X-Forwarded-Encrypted: i=1; AL+hErGvKqJGMxtrqGnaSYKeRnveZ0E6MICasFoV+oVNoNOyBwDirHH9L+Qtxpx9PB3c7UrVepox+Ip+wktZMxMN@vger.kernel.org
X-Gm-Message-State: AB4q+uFHoIx8xoS+O4OH/R5PmKm01jFgod6w1NnT1QQLKuZqs85B6OiH
	xrlz5VGfSKsESIph+FRb3NP6W2UeHdhO8IoHO1KC4CA20fGGwqpXGO83auut+HbbC9DWy5z3dZd
	sVDCpeCNfZl42ztcUByxMoMLSckMdQC8=
X-Gm-Gg: AZFdTZdRfh6xdB70+a99gEPNQPnNB3FHEj7Ct4iVJHzUIdnDbUKTiAbwalNY3M1/Dx/
	p1pD/7HE2oN/jvye2KuMNyr1Nr0zrbx5gtsYbfW8CS2HdVS3sPjMWZgEanYToWxM0op7B/gTXcT
	5aIqgKJrDznS08FdDCFRvNCu/m3o5wxNofKo0tyCYHot+ts8An18ERyEiTOrup4aQWY/s9Ez+NN
	4J9OE5WEGOud8aO0ThJOV7eq9rrgadc5fXhM8uRFVhRrrZBkqula56lY/mIVCo8jl8Nlw0irj2h
	pozFP0IIefTq/66NPn7Sso04ABZmuzMuTpDVdylW+6IlLHfqEFiQEZanmQAqP3m55Xx37yxgzSx
	jF3UMmkLTaSKJEIcrVucvAT5YwrIV0miiIImnXJqy17Iaq7bD5Lmt+J/z+MbHi3qhdJ1ibQ==
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr6830383a12.38.1796684334319; Mon, 07 Dec 2026
 14:58:54 -0800 (PST)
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
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 23:58:42 +0100
X-Gm-Features: Aa3M54oANVqKwkJCPLy1rTUUK1Zn1a76EnfhQKuevBh3L_Rik8WHgOTuqjOSVwQ
Message-ID: <CAOQ4uxhUFZXKFn+OY6m__D9_dMxpW3Wn25Zh3Anp_4673ar0fw@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: Eric Biggers <ebiggers@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, "Theodore Y . Ts'o" <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Andrey Albershteyn <aalbersh@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> > _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?

It is not really "another" way, it's more like a different API revision.

We created the fileattr vfs api and later the syscalls for standardization =
of
features that different file systems used in various different ways.
This is one more step in that journey and it came from a need that
could not be catered with the existing API.

Thanks,
Amir.
