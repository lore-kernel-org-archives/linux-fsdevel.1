Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464928;
	b=dSN9f6djPJ4LGzjDWwThjra4h30rJWWaII8x5YtcKy+CPjM5O67jBVCYPvMZ7Zl4GyHE
	 7eb9vxxh/sDi49+xoref2lw0LQcCcFIWcydSEcWKmA0CllOkxwoJs8sia/9dPbKQsgx7+
	 b2aeSwN12fHWO10VQ+x54qIe6R68nUh1NpRRKtVc2Vk/AsZ/FNMjFL26S1Y0gzq3eVPJh
	 9uqQqif8Fjig+ZFcwNaS14XbGvFRjZ/TnyC8wJV4V0xgqx8YLcvvAp6ZJna9LDrZlCtUp
	 OpQU1LZergBjfpdPbssUvdoOp2lyOupHPN1aj1OfSH4p7tuFCIQ/EXAYHCIzZOA7Uyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ASHKJsuThJpfZzB9MJ+pmqkp4otQ+48TnePliw4g25g=;
	b=fN1tKEcg788byqaEFAIejwnJtT+MxU3+z1wC8fknRt1t4TfHrgeLKxCeY8LREbrnL8U+
	 qKqXg/GRhYRBVd7UCH3f+VgRRgfouHr5XR0zCty30FiKneQGmLs2G9rMn00UwbegINuX4
	 nqrDmH2aouSeY+Dx1jbe4eDRYXwnO37sreE1olFwXQChV9mOeaWzSRzXOaSUek+HfMURf
	 7lRpM/RgHFvIZrvV63ac0vYZg7QvGBsWBGl0e+B/v5/5Vf3+B6NOQxC1oNSJNcPk2DkJp
	 MLv9TITQV+sEy+biotVKbNG7d6Gmnv+QfsaLSI92R/NhDg19dyL2XUsB1shNfhR/WqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qs1c8H0x;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF61606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 23:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qs1c8H0x
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4e04eda5aso1014277b3.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797464927; x=1798069727; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ASHKJsuThJpfZzB9MJ+pmqkp4otQ+48TnePliw4g25g=;
        b=Qs1c8H0xNmbzVc7RloZM2qMH3334cTsqkNh/bhs3mFz9Rqbk7zwnmrdOOl43WLJAUA
         zYHOqWfohB+epTUtR6Zx5y2RAyiRcnOe4ycgUMlcgZvfYC+H+SQEoOQtMPsTq+iOqqiG
         GCIT3O4exabQVhItABuhSSkQ36c0Q8qYx7LvvG0OAMHIu7XjvHwC1rG0KERRwcl/mYE5
         lmkN1/4rCfiIh07HB6d5Ggu1DhZIOosOXJFUkEjmdUNJubg6mHHnILGisCd89qjZcNAY
         +mEXWl4wWkRN5Pr3SwYym/Ih/CzetpkJ5BXNd6nvec9GC6UT7mSWsB3tAXpnep+gQ9X6
         nIoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464927; x=1798069727;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ASHKJsuThJpfZzB9MJ+pmqkp4otQ+48TnePliw4g25g=;
        b=ry2ZKnUoOyhESgjoMy601AiPeKBMd+T2fFVEHqJsjbhXrVermlO4tkAORqd8d08n0s
         G/DMABuSXCMC/WV5eTiKxAI0a5PtwFFcmKLBbl71qCBiJfpgdCziBQ1TDeTkSUuwD6wh
         shzkHUnViWQOpehJ4HpmoTHdWagDfpB0+MNBzt2pNOCcxzvAPY15LQpmycdu/tA+Zc8v
         0uDUProb3OPKQYbEHfJ0kDRMyeiOUnyAkLyR/ulPvzWWflrbO78+opcO7fPqiMc4QfG9
         49DQQN+WAIoqR0fjf0oCcAX4dNqwgFSPXTNPgZ0ZOmLzOKTem6Btw40+pYGvR4+gjuvN
         i8+A==
X-Forwarded-Encrypted: i=1; AL+hErE/hQfSgcymdBnV9o5tAH2ojkBO93OLQAUvPBfARfG8G/UKtJMCykfAnUn46SRff0xzyGQc/vT7R0L2kqRC@vger.kernel.org
X-Gm-Message-State: AB4q+uHxmbvCqXt/hUAuBTbhBrkkkdo29340e4rcYww+atuZIfrgFumO
	zBea2/GSVNF8TLIFMa0Qpi70bR5+gs/YNm3DPYdFPzp6tinBrCFcWBoIg+6q2aMt3gk=
X-Gm-Gg: AZFdTZdDqulLOoaSwZfB3dswiBYCP+P21m4bHWxxD4pc5rpOvWdYepoVUMIBzZZs/wy
	t1QtqlB6fqdcnlTv0PjjD9HpYPoCS5pZSDoC591EcxKTZSpF/h9RvCVf/uN5jX2L1R54cOQsb3w
	T4qS55YXIDCYEghl/0RVOF4/OFa7O303k3S+KPp9mfezKWM6SGJFapPVfKHWjMSiZUU09LIQLCO
	mJd7XHf8It9xMc+Kwf77peoTLsifUB57eixMttvwiaqtNtfjL2vY3o1j6wuGM/cCr20VbUGV7KB
	c/uEHdahUS8oHm8pURMX0j3j71IA2SvjhlH1mi5odsfB/3TFlGI1+pETwmtF2ZrH6fXk04nHfO5
	THS22hyOth3YSC8Mpr2/twEUA2Of+Z6qkNvpoj+plsMPErZaSnTkg4EbZR7BCr7QaEPJ4zX/5JI
	FsDgtGPhQXRAiQ3jHYL2u3wOYPZABHyGzgyrblx1lhJuCf9uaTmHDrNoRZQ0ia5FnjGSt9kZv3H
	QLZGWupoiYSCOh0Trvmc1HH8Ye2xV6zXmyJeoyYeY0g4JbMjPJwBwf+LsULkH00e57qIOE5fvtw
	5RWjvhbA78l7oB36knFjiQimpvI7JTDOkA7pHSqZUA/n+Mw1d6E16WeaIHQeeM8+8Ci+/Dsxgdw
	hC0AzzigrqAovoHdILr/ShCDIUDp4ZWGA5m40nCRhKRrQuzJr/YJPCYohKiuNksSMCrsplB16i4
	2cWq0IMF0gNS1Xgcquwghvsbi5/NiUhQCnLLEIKWmk
X-Received: by 2002:a05:690e:4506:10b0:680:a9ae:b53b with SMTP id 956f58d0204a3-680bd3777afmr56512d50.12.1797464926889;
        Wed, 16 Dec 2026 15:48:46 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bb6a:76a6:480f:5b93? ([2600:1700:6476:1430:bb6a:76a6:480f:5b93])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095381fecsm2577925d50.12.2026.12.16.15.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:48:46 -0800 (PST)
Message-ID: <c031d8db2888a85b08e6f386c4d2f86aa63d882f.camel@dubeyko.com>
Subject: Re: [PATCH 0/2] hfs/hfsplus: update the index key after inserting
 the smallest key
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Sergei Antonov <saproj@gmail.com>, Hin-Tak Leung
	 <htl10@users.sourceforge.net>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 15:48:45 -0800
In-Reply-To: <cover.1797302738.git.kyuwon.cho@skku.edu>
References: <cover.1797302738.git.kyuwon.cho@skku.edu>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-15 at 19:48 +0900, Kyuwon Cho wrote:
> On a mounted HFS+ or HFS volume, a record whose key sorts before
> every
> key of a multi-level B-tree is inserted at the start of the first
> leaf
> without updating the index key above it. hfs_brec_find() gives up at
> the root when the key sorts before its first key, hfs_brec_insert()
> falls back to tree->leaf_head, and the parent of that leaf is unknown
> until a lookup descends to it, so hfs_brec_update_parent() does
> nothing. The new record cannot be found afterwards.
>=20
> This happens on a valid volume made by mkfs.hfsplus (or mkfs.hfs) and
> filled with ordinary writes: after mount, a file with a smaller
> CNID than every file in a multi-level extents overflow tree gets its
> first overflow extent record. Its next extension fails with -ENOENT,
> reading it after a remount fails with -EIO, and fsck reports
> "Invalid index key". In the HFS+ attributes tree, the first xattrs of
> such a file are lost the same way (fsck: "Keys out of order"). The
> same inserts work when a lookup has gone through the first leaf
> before.
>=20
> Both patches make hfs_brec_find() descend through the first record of
> an index node in that case, so it returns the first leaf with its
> parent chain set, as it already does for a one-level tree, and the
> existing update in hfs_brec_insert() fixes the index key. Commits
> 98cf21c61a7f and b4cc0efea4f0 ("fix B-tree corruption after insertion
> at position 0") fixed the key passed to that update, which still
> needs
> the parent to be known. Patch 1 is HFS+, patch 2 the same change in
> HFS; they do not depend on each other.
>=20
> The series is based on the hfs tree's for-next (6ff40fdfc7e4) and
> applies to mainline as well. It does not depend on my pending series
> "hfsplus: validate attribute key name length on every read path" (v7)
> and does not conflict with it.
>=20
> Testing with KASAN and lockdep:
> - The extents case on HFS+ and HFS and the attributes case on HFS+:
> =C2=A0 without the series, the writes fail and fsck reports the errors
> =C2=A0 above; with it, the writes succeed, the file and its xattrs read
> =C2=A0 back after a remount, and fsck is clean. With a lookup through the
> =C2=A0 first leaf before the inserts, both are clean.
> - xfstests -g quick on HFS+: the same failures with and without the
> =C2=A0 series. On HFS the failures vary between runs of the same kernel,
> =C2=A0 since the test device carries over from test to test; no test
> =C2=A0 failed in every run with the series and in no run without it. No
> =C2=A0 KASAN or lockdep reports on either.
> - On top of the v7 series above, its tests still pass, with two
> =C2=A0 visible changes. When the first key of the first extents leaf is
> =C2=A0 corrupted, the lookup now reaches that leaf, so the write fails
> =C2=A0 with -EINVAL from __hfs_brec_find() instead of -EIO from the
> =C2=A0 insert. When hfs_bnode_read_key() fails in the middle of an insert
> =C2=A0 (injected), the retry finds the record that was inserted and no
> =C2=A0 longer adds a duplicate, but the failed index key update is not
> =C2=A0 redone and a later write still fails with -EIO.
>=20
> A reproducer is available on request.
>=20
> Kyuwon Cho (2):
> =C2=A0 hfsplus: descend to the first leaf for a key before every index ke=
y
> =C2=A0 hfs: descend to the first leaf for a key before every index key
>=20
> =C2=A0fs/hfs/bfind.c=C2=A0=C2=A0=C2=A0=C2=A0 | 9 ++++++++-
> =C2=A0fs/hfsplus/bfind.c | 9 ++++++++-
> =C2=A02 files changed, 16 insertions(+), 2 deletions(-)
>=20
>=20
> base-commit: 6ff40fdfc7e4ccc6ba7f64d76591ca2c288e49d8

Could you please explain for every patch the simple use-case
(reproduction path) that can show what is going wrong? I am trying to
follow to the long explanation but I still don't see the issue. If you
can simply explain how the issue can be reproduced by a simple command
sequence, then it will be much more clear.

Thanks,
Slava.
