Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684845;
	b=XrGxqiK0KNSnbkjjQVIUFBpkWp5Y2jiBP3dU+AqWeKUeebZa6DAyIGvtyqU5XkSknguD
	 70T9ErcziibXrlLngcxm+xWw/bpIOP5ybQ6E7Kv5T4et2P9xZOyLSsxBzGjHiECU6pmey
	 6Efy0kPrYUR2OKawyO/3+2iczH6sMEaGWLPktHz+nO4ZCH0XEpdRgGkgLDEfYxsdmZRHq
	 MOfKCQIvHIiAYYZtOah+7fxv/TBYhq7zt7TG+W9bQfFVNc81265s3zdfzWH/byoVWuJtn
	 fYnn4Zu/CWHyVix2a5Cj3Mur+6PC3crWdjNBqQ6XHdx6t8qliV/90aGWg3IXq+eSmfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=1mq1TbjP07DG5d74jfuSVqrNuUJ9T1qsTocgDKYDKp8=;
	b=zCy/VpR/dWiuhdfu3RExBIiqztCdrGcS8jRrZteceeoBGDAF0be/Fj4NlBFHgmEkJ6Bw
	 Ohy6PEnurzwAmIrxvNQqFlLJy3aBNPo2S0mO4Ldp/AHM0RQ3TadZzXCfe/hJMo8xZRxoJ
	 oO4wyvU3cBLZd5o8yrssEcXRY9QA8/OtcFENjhruH6l9zZOx3wb+ujzE+uSM1DFUs9KAr
	 MSA4ZgQgt2PcsenIpC2OWCl06cm16wQSIPDgotGC+x/2kf/pKh1hOqE9z5fcbpHnMgEjn
	 IfSY+k3jOqoas58/0+2nJM1tWQMbENJpLBvltUeUKLT7CtThRQbRUKqtTphEfyyVHMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WJwVUSMS;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1938606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 23:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1938606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WJwVUSMS
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4c2da74c0so21728497b3.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 15:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796684844; x=1797289644; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1mq1TbjP07DG5d74jfuSVqrNuUJ9T1qsTocgDKYDKp8=;
        b=WJwVUSMSGD6wKfxLOPEaWzbvYgyiu3HnQeKdvRZwHyK1VzUfjZrBjoSKbEDcutFHW0
         0T1Kr+yaIz+++mQ6FwDj1WD1s8sLyEATBd0v/Q24KAEM7ctxacVygaM92NQDz4sPZIhe
         GfIceOY57xJvW6oZj5jrCG+TcC0rz94C3ozGU3mlh8p4gdX9NT0yRmkjqRzANMlzZmUM
         Qu/4P5PiFEeXfV2Ofm12hI9BLAeAP3RjVIZTDLkHA1vQT2GFmxo5baNdWiz+e8MWk8+j
         Typ5yrVYnTIFFbtBmiYw0HKFk/tGerPg7IALOcVTHc36+UkczQKIKD0sb5sQxem78jd+
         bbEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684844; x=1797289644;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1mq1TbjP07DG5d74jfuSVqrNuUJ9T1qsTocgDKYDKp8=;
        b=NCZaQ9UT/tmAGvk0xSqZn/6vLUTPf0c7wWtbmSFyN2MzNwQiyn3fakLToPJuSUC2zk
         Zwga4xr5Rm4selob83zDXFmwSVF2AG5ZeCfUwRsauzwidB4MrDWHOHZ3xXoDmXvdzhd3
         C39wLY7JqYEMTbh3Nspz1o85MSw3iy3G4a6V+/pnG2ROCgtxljbZpJQtH5e2EQLBhD6L
         lOYva6lDjiMD0t/6Y21sFd7uPPvq4Kh0OuNr9/JJbTJDbZ7SwocYj3mIoM9G31JVjHw9
         eWlZcM8t52ybY6WRu/swtmW6WWT4Ta+lwgg8jCGAcXw5/2PbQv/FAYMozQH65Fl4Ydzc
         hphQ==
X-Gm-Message-State: AB4q+uGOAvDjYuHSS1ztvYv9wQepdbUE4zc3bZgCS8sB5vdfWlkFrv+/
	ckSDSV9lllzJvJls1JDsvzYdYEuJib2nDWrNN/lcHIed/+iWWTiekqgm9jAvOr67HY8=
X-Gm-Gg: AZFdTZdJTiXNP1Nbb/M+51+hF88ZsJWGW/cejtKUBLJ+sh+jIr4iLnRbrPoMWvUUhxK
	DlXPatdCcA9gCOyuOEtQPibSuNLatzcGYZBvXdyJRiGz982a/sbWsInSVlROECfUDYIjS2hbMeI
	LEUWBHHvureMy6IGouQO4rVDEA/ZJ2HJcs4ZPUZGr99DZPV4wGV2/XNoMsVXpmByX7qA6TVLECn
	Ho+ZUdS+9U3nMgLzQZdBXwV9Nk0b4pLhcLgDgn99We13ILd4yruPQjV0XwOvpHNPIUP/ztDHJya
	z9TKQ6i01BqZVMS1lp6+hi9V/RSnil6FGMPAB9LMkFzDPVGnItPin/UjKmthMKj6UfYPLGWqAzB
	Vb6jqOXuR5Xtjx3bmFkLdbXe8LwSmoRocVbLMHX1eh94dYfSvskHPFf2Mz9ri1Pu8Zsp4r/y5aq
	4I00pjPAvhhwZd8/H0pcO0WGsvXIWGOEVRj2+L5j/ygamE5bz+Jgcnf95o3hoau6Yd+zt7G3nd9
	UCMPzP2BVSGHoH0SVrLA9tJ3CZbdxRbo61KOIzNXKz3Qppr0mMchhwuOqyCmGRCxHEkny8r5Yf6
	snaYH+8E+hdEmAxBsTK7Wi8It6irBFnE4j1jV0RbD6B0T4ylJE5f7Kz1EBq0Y2mRSL0SrqxjIwo
	/+FfPIcU7aI2rCK3wNXmJlzqj9yaSs8oGjv/2JWPic3MueYH6P3UJHoVjsK3MjO/shjCDgtlUNJ
	XzfLC2ftWdRUgcLVhVt+w=
X-Received: by 2002:a05:690c:45c9:b0:8b4:c71b:e4f5 with SMTP id 00721157ae682-8b659dad9b1mr40745567b3.6.1796684843872;
        Mon, 07 Dec 2026 15:07:23 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:f33d:3145:e744:5227? ([2600:1700:6476:1430:f33d:3145:e744:5227])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d57031sm53016627b3.18.2026.12.07.15.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:07:23 -0800 (PST)
Message-ID: <b30e5df3ff0af8b590d622dfc5ea27ea3a4b6e74.camel@dubeyko.com>
Subject: Re: [PATCH v3] hfs: clamp catalog key name lengths during comparison
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Mon, 07 Dec 2026 15:07:21 -0800
In-Reply-To: <179653694340.214440.12479717968527317326@skku.edu>
References: <179653694340.214440.12479717968527317326@skku.edu>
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

On Sun, 2026-12-06 at 17:05 +0900, Kyuwon Cho wrote:
> The catalog key comparison trusts the embedded Pascal string lengths.
> A corrupt length can make hfs_strcmp() read beyond the fixed-size
> name
> arrays, including on paths that copy keys through
> hfs_bnode_read_key()
> without calling hfs_brec_keylen().
>=20
> Clamp both operands at the format's HFS_NAMELEN limit at the
> comparison
> boundary. Report the catalog corruption and recommend fsck.hfs when a
> length exceeds that limit. This preserves valid fixed-size catalog
> index
> keys, whose outer key length does not describe the embedded name
> length
> exactly.
>=20
> The malformed-volume reproducer reports:
>=20
> =C2=A0 BUG: KASAN: slab-out-of-bounds in hfs_strcmp (fs/hfs/string.c:87)
> =C2=A0 Read of size 1 at addr ff11000011bd1ace by task test/115
> =C2=A0 hfs_strcmp (fs/hfs/string.c:87)
> =C2=A0 __hfs_brec_find (fs/hfs/bfind.c:78)
> =C2=A0 hfs_brec_find (fs/hfs/bfind.c:147)
> =C2=A0 hfs_readdir (fs/hfs/dir.c:103)
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v3:
> - Report overlong catalog keys with a ratelimited corruption message
> and
> =C2=A0 recommend fsck.hfs, as suggested by Viacheslav Dubeyko.
> - Include the decoded KASAN trace and add Cc: stable@vger.kernel.org.
>=20
> Changes in v2:
> - Replace the record-size equality check with Viacheslav Dubeyko's
> =C2=A0 suggested comparison-boundary fix.
> - Clamp both embedded name lengths to HFS_NAMELEN, covering keys read
> =C2=A0 through hfs_bnode_read_key() while preserving fixed-size index
> keys.
>=20
> Before (decoded with scripts/decode_stacktrace.sh; unreliable frames
> removed):
>=20
> BUG: KASAN: slab-out-of-bounds in hfs_strcmp (fs/hfs/string.c:87)
> Read of size 1 in hfs_strcmp
> hfs_strcmp (fs/hfs/string.c:87)
> __hfs_brec_find (fs/hfs/bfind.c:78)
> hfs_brec_find (fs/hfs/bfind.c:147)
> hfs_readdir (fs/hfs/dir.c:103)
> iterate_dir (fs/readdir.c:114)
> __x64_sys_getdents64 (fs/readdir.c:404 fs/readdir.c:389)
> do_syscall_64 (arch/x86/entry/syscall_64.c:61
> arch/x86/entry/syscall_64.c:89)
> entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>=20
> After (the v2 fix, retained here): no sanitizer trace was emitted and
> the
> same reproducer completed cleanly.=C2=A0 The new corruption diagnostic wa=
s
> also
> observed.
>=20
> v1:
> https://lore.kernel.org/all/179619831256.1663618.8521911735854986516@skku=
.edu/
> v2:
> https://lore.kernel.org/all/179636379461.1106205.15423253231491526241@skk=
u.edu/
> Review reply:
> https://lore.kernel.org/all/179643157798.1720718.7241695804078445905@skku=
.edu/
>=20
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>=20
> A reproducer is available on request.
>=20
> =C2=A0fs/hfs/catalog.c | 11 +++++++++--
> =C2=A01 file changed, 9 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
> index 76924783b136..5235189566bf 100644
> --- a/fs/hfs/catalog.c
> +++ b/fs/hfs/catalog.c
> @@ -171,6 +171,7 @@ int hfs_cat_create(u32 cnid, struct inode *dir,
> const struct qstr *str, struct i
> =C2=A0int hfs_cat_keycmp(const btree_key *key1, const btree_key *key2)
> =C2=A0{
> =C2=A0	__be32 k1p, k2p;
> +	unsigned int len1, len2;
> =C2=A0
> =C2=A0	k1p =3D key1->cat.ParID;
> =C2=A0	k2p =3D key2->cat.ParID;
> @@ -178,8 +179,14 @@ int hfs_cat_keycmp(const btree_key *key1, const
> btree_key *key2)
> =C2=A0	if (k1p !=3D k2p)
> =C2=A0		return be32_to_cpu(k1p) < be32_to_cpu(k2p) ? -1 : 1;
> =C2=A0
> -	return hfs_strcmp(key1->cat.CName.name, key1->cat.CName.len,
> -			=C2=A0 key2->cat.CName.name, key2-
> >cat.CName.len);
> +	if (key1->cat.CName.len > HFS_NAMELEN ||
> +	=C2=A0=C2=A0=C2=A0 key2->cat.CName.len > HFS_NAMELEN)
> +		pr_err_ratelimited("corrupted catalog key, run
> fsck.hfs\n");
> +
> +	len1 =3D min_t(unsigned int, key1->cat.CName.len,
> HFS_NAMELEN);
> +	len2 =3D min_t(unsigned int, key2->cat.CName.len,
> HFS_NAMELEN);
> +	return hfs_strcmp(key1->cat.CName.name, len1,
> +			=C2=A0 key2->cat.CName.name, len2);
> =C2=A0}
> =C2=A0
> =C2=A0static int hfs_cat_validate_found_cnid(struct hfs_find_data *fd, u3=
2
> cnid)

Looks good. Thanks a lot for the fix.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
