Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285408;
	b=Ork0cKyAMiJjotIePIje3HT9cPi+nt1EWZPkWM+XcR3j79Afmj3k3thuulWWtpUjZCKF
	 w9sA6SYdbvWgZ9RhBtadjaJXtEzI+viTPIprQtmvAmpge3YHBOfT1qz5mAJj28JAm64Gh
	 TgNB59H8ZUrDoHvkq+e6pEKyJ79FQiQUfF+KOy/EYmx/zg0xxJuEItRxrBiTdmcB5kqFI
	 edK/j+DmLxKHtEM835kR9OK+m4pWeOH73eQBNw87jUcWpP+Le6Yqw4ck9r6ZKfHbzxEjZ
	 kVtyldIBrtB/gxe0amBFLJEMPyiFg5mJR0ERWyeB7vywzaywqZicnIOtPcUqhuQ79JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8W2nAPp5/CZVL+wnncr9E8jN6N5ddq/XLVS8Vle7pcM=;
	b=arEecY56HDqPnKWEQc+GhJ/EawJJv+twX4AVGJ1XX+tskhLJIJcY34a5pB4vLdsO3044
	 4SskG8KhNxO1nBv9aWp5SPKCwaqg85ZNzTeOuUOaCPN7rRYpu/8t1PHv8Kkoc0LAVtVsI
	 KaKgaf/h8JNX/zrHIzBngcfyoaHI2W5gn0jVByCJa7U7QOLzKWJifgh0SfUcTnEkLxIEE
	 712DQgFQZo9b+OEOjJ5L81ydF/xtz8oanrtsOKcTssCwNEwiTa1srqukHJxv24mZjfrwP
	 eZDrPmTuyHjHqalXSggufy8HMG3ScjEYCZyBxmYH4XQ3LjwLA58Ctg7EwSk7R4XYXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DRfQ9YZX;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977A3606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 21:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 977A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DRfQ9YZX
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67dabd38cdfso150551d50.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 13:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797285401; x=1797890201; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8W2nAPp5/CZVL+wnncr9E8jN6N5ddq/XLVS8Vle7pcM=;
        b=DRfQ9YZXjmE0BqaBsoKYMll/4Lc5H5e7OeP2y7URLHGGx12ZC3UgMnfbLPZd0O7mxu
         8+rvmNrC9MnJQPy3L5g2zeBInNrBubWgclgjXq7J8gjZAjSWcCBryN3xnx9x03ZwzD+f
         HsiH5K8QX227XONUZa8nBV6X6yVJpv8MBv2TWQqMPWhgunH4mh6gzQYW9+/78ZzrBiJx
         ZrGXImRYimaRkWaS1G2CMlA/ztvonjcHUdIKS7mFINtkn5b/vL0R8xBFrOGTaRFhNcxt
         4q9OuSNBOEuyD4huUSa7ky6QdSfCOQ+UrLqlTcnAOGUja3z+y0slXUEzpeatzNWtVJMM
         v50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285401; x=1797890201;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8W2nAPp5/CZVL+wnncr9E8jN6N5ddq/XLVS8Vle7pcM=;
        b=CxTQtYPrO/nsJWUv79v2sbw5AynXBL6jLdzIrf+c6Ll5Voj8piCX0sRFlSYqUf8GlF
         3ss3JJtSaClZXiOsN7ncDuS1oRnOv/rU/qCV8ZRehIcQWXE7lTKaly/V6RT6UO0YwxMX
         5Dc6ewHqMd1pyOtvXcemCgspJJNheSdu2MhhH1tokotTyfK761Gr1HBgJ2+7mptslxXx
         sZPzCugvLvT7bkHq4TXYccGx0pPYyLciOC3OtBTbQOc0epRcpDISrTBTBuQH3HsDoFd+
         27OC53z0gm7UmBUvSHRm0RVkkubjfai4JW8pSXlp0Io9h0R9eK03GUi8wyJgG1s+bGRS
         IUlw==
X-Gm-Message-State: AB4q+uEzvZYbO5HBDxaDMfscWubp3xlGhijl6OMJp7lrH8P7VJ+K/o9c
	qGGyjcXLINenB9oYpT3bOrnEwyZUWSlzzhVS6M2mzwSAfCZajGnvj9SJS3imkNh488I=
X-Gm-Gg: AZFdTZfGpHNjy+xcCSH1VqTQx3jL1ejpfEX/3YsGxicq67C2uC+QQCYpy2JoYeDOxtJ
	3QG3XDOAPLHKDEdO6tMnJBJCPudOzJbfYcI7rnNgwXnxq9oqkKKj78heXPqk0KLlcpGmlFRNXKu
	ky+o1BdPMYtKVJSLibmloGcO9GomMYYkVsTQQcUNJVHfXTBHJ9TX43aUn0qDwJ1bvVoF+z5Npku
	BelXUzWQ/TbGKnsjW31354ENsJ/Jj5eG0z6s6Hc3+R9NzWPMAacNQwIIc5I+wprPOpJkR+cpjSs
	22sLCzB/R2Fe6D17xD2V0ezdEUsLuC8Otp57VOee3+Ldse2DoLThyJ5biDZ+epKCUEM4oZEYHld
	4CjrpoVvgC6Ioyv6iwH2KD/4rvb5GpLZ1hJzYYiHfIw77acot+r9IG4yMRCD0qLHTRAdnONSeWC
	3C9DQK9LiCuxlcZ0lPHCZ/7vzf6nrxRvNOIMjdbk/ObY47KoKP2HPXnC/VmpDIc1a/sMwUGILi2
	NHZqrzIHZYxfoDzj082YW3kmUTBhXh6UtAJc1sZUrgjxaSGlnuu1lzwsKtm77lBZqwEmj6WZIlq
	x8eUSgztZKO4XZiVkv0MeNMEDMlQjAT7xKG5QvbELXzNXsm/8wsXGW0ZUeugZONK+PCTigJ6o7K
	c6h10T9iF1nsAB9dCO/tJ52FiJPncE1Y0aJr2EcJtQ6JR7bHeIveOAqABK6uJOj4QoQf/qu6Dlb
	eNfaG4hRIrcuNt3pNi2ZI=
X-Received: by 2002:a05:690e:400a:b0:67b:fe86:5d5e with SMTP id 956f58d0204a3-68094422c63mr68557d50.89.1797285401591;
        Mon, 14 Dec 2026 13:56:41 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bfed:7aa0:59e3:d6a4? ([2600:1700:6476:1430:bfed:7aa0:59e3:d6a4])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680942e323asm65898d50.13.2026.12.14.13.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:56:41 -0800 (PST)
Message-ID: <672d3c8125903c01314cae2a1b7514a5938d1e5e.camel@dubeyko.com>
Subject: Re: [PATCH v6 0/4] hfs/hfsplus: pass the key buffer size to
 hfs_bnode_read_key()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ozgun Kultekin <ozgunkultekin@gmail.com>, glaubitz@physik.fu-berlin.de, 
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org, yangguikun19@qq.com,
 stable@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 kovalev@altlinux.org, brauner@kernel.org, 	cengiz.can@canonical.com
Date: Mon, 14 Dec 2026 13:56:39 -0800
In-Reply-To: <20261212104137.78568-1-ozgunkultekin@gmail.com>
References: <20261127045416.1160-1-ozgunkultekin@gmail.com>
	 <20261212104137.78568-1-ozgunkultekin@gmail.com>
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

On Sat, 2026-12-12 at 13:41 +0300, Ozgun Kultekin wrote:
> Changes in v6, following Viacheslav's review of v5:
>=20
> - 4/4 makes hfs_bnode_read_key() return -EINVAL on an invalid length
> =C2=A0 instead of zeroing the key and returning void. Every caller checks
> the
> =C2=A0 result and hfs_brec_insert(), hfs_brec_remove(), and
> =C2=A0 hfs_brec_update_parent() propagate it. The extents insertion path
> no
> =C2=A0 longer discards the error either.
>=20
> - The ineffective key_len < 1 check is removed. key_len includes the
> =C2=A0 two-byte key_len field and is at least 2. Short keys are valid in
> =C2=A0 index nodes, so this common helper cannot impose a catalog-key
> =C2=A0 minimum.
>=20
> - The original comments in struct hfs_find_data are restored and
> =C2=A0 key_capacity has no comment, as requested.
>=20
> The code in the first three patches is unchanged from v5. Their old
> per-patch revision notes are omitted from this series.

I needed exactly the rework of the first three patches to accept the
path series from Kyuwon Cho. So, I am rejecting the v6 of the patchset
completely.

OK. I am going to rework the v5 of the patch series on my own if you
cannot do it.

Thanks,
Slava. =20

>=20
> Ozgun Kultekin (4):
> =C2=A0 hfsplus: pass the key buffer size to hfs_bnode_read_key()
> =C2=A0 hfs: pass the key buffer size to hfs_bnode_read_key()
> =C2=A0 hfs/hfsplus: name the node descriptor size and the first record
> offset
> =C2=A0 hfsplus: stop after rejecting an invalid B-tree key
>=20
> =C2=A0fs/hfs/bfind.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 | 15 ++++++-
> =C2=A0fs/hfs/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 9 ++--
> =C2=A0fs/hfs/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | 49 +++++++++++++--------
> =C2=A0fs/hfs/btree.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 9 ++--
> =C2=A0fs/hfs/btree.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 4 +-
> =C2=A0fs/hfsplus/bfind.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
| 11 ++++-
> =C2=A0fs/hfsplus/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
| 11 ++---
> =C2=A0fs/hfsplus/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 89 ++++++++++++++++++++++++++----------
> --
> =C2=A0fs/hfsplus/btree.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 9 ++--
> =C2=A0fs/hfsplus/extents.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 6 =
++-
> =C2=A0fs/hfsplus/hfsplus_fs.h=C2=A0=C2=A0=C2=A0 | 12 ++---
> =C2=A0fs/hfsplus/xattr.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 8 ++--
> =C2=A0include/linux/hfs_common.h |=C2=A0 6 +++
> =C2=A013 files changed, 158 insertions(+), 80 deletions(-)
>=20
>=20
> base-commit: d536283b12c4597f8fc8cc65a034edb8753a9880
