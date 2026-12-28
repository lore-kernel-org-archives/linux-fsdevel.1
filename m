Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495892;
	b=cs1sfLcmczdrD9i3eiaI1QWzlxTRRrVwv6rOwFDRaZLkD7/UHBWbfst/ZUfk/33PJYJ1
	 VMjYER9XgYwBlezDxH0THBxD7WPUc9L0da3sUpsL6TIg/IU2UacmmXrrOmmd+7AT6hKIX
	 kQ2zIowQe2eNychROOuOokv8rbPX8+l65fbJtF83Ylo0ZiMIycmDlr/jq/hm/QrBU85WY
	 JJBRQ/AGOPXUlaMxqqMFHeVigBJFnhU/oPakFJuFPUPhgbMbQX8EDk+nPsHXVHq0ezm0/
	 RpamJelyGR9iInX0WZHAHcyEypK/T4FwVnqLT3kDorVBEw/pENXEOUYDGsiGaHBQU0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ebySRKIGzQbcW0efhRJz3IkcdKOy8AI/+RyVZj65ypo=;
	b=W9Y7QzvYZa+3BzGZWx6YCoa+RqXsayWQxo+71Bjna6iyLCJjkpUI4ghgH/mjOYLJz9LH
	 yDyw3QywxVqz+l04W4XUGo/sb+Szx+sxsc8iSjsQPRnX5DtliHd7LV+8cjY7Vln2Am+KW
	 bij5T0f5VXb+roq2ZSqfiqpwOFtgvDO1kZtyWnm9Lgh/XotOx+46r5cujw1k9t6YUlWWf
	 f+hWkg8WOhBQXFpohdljz3LSkctF9+mSq/JoQvgV9zLBBTaRZFs1xQPkHNEczRTEy/CRD
	 /UtLUg0bWCmxVHBGklnX2eG+7DBjzmpGqfldQTwhYehITZKP6DrYSuIwM0u1SSveMiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s+5lwVUX;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10C1606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 22:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s+5lwVUX
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-68253fd60b0so1257485d50.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 14:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798495891; x=1799100691; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ebySRKIGzQbcW0efhRJz3IkcdKOy8AI/+RyVZj65ypo=;
        b=s+5lwVUXOnT2KnHbHXftevhfF5i2JfDyfFQVVPEOT3kFOcdfj5RaQxki9SpCf1zAlS
         8wMI63zDo6vgSm5tY5WWzCTDcrSepEH32AJJSPbjGvo+8VaIC60Ve5fNzHSoacHwLhJp
         ahCsWUuJPksNPcGBNX1den+RsmscohUst9q22lEhbYa6exp25Ov5RhIW9tEaPVZPEfZf
         oGWVOz+79e+55iTzRNSopcj+U5lSfrxXlVTO8E+2/Oe0huKkktUxpmyjuGLU/vSD2iPA
         qut2c++v8h8nPxvPguKYt0XZZ1jCY+ccaPV0ML3eVf3AshVd/JtdME/Agrd/tCpHdNdR
         3HiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495891; x=1799100691;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ebySRKIGzQbcW0efhRJz3IkcdKOy8AI/+RyVZj65ypo=;
        b=rpn2EdUgkGPQW6HVY7dUw5+z/C80HisNRgbXEmDhfqCPA67OB1jBc6VT87zboU1hDg
         vzky1ED9KaCsfEEylX/3INpdm4i1H5Qr4l0OfmbB6yZkgsOtOnLER67E4CK7F2LJiBQq
         ZkWE658U6tIKpe+CW+hTvhFFwV4EmZMWTcFiXhE0Fi7F+JGA4riONGlQEJtxJujCkJsx
         lip/DXC4tAdj8l/PMZxTJqIN3mBUHHd9XCzS+m8pf4d2TsC1ulS7IeVIHtMYtqyBYRb9
         HXuIaOlnqbq7tP1wuPNcrEch1H0w5wMjl4KkWwqpVwzQ+Ag26gANCtfhmRjzBpKHp/Rb
         gkPA==
X-Forwarded-Encrypted: i=1; AL+hErEtcr1Y46OVMFV45+Ye2mXiN4Qqeiit0EYMSfDK9ue0slDOtBu+IYYYw69NkgDx1AcoWz0WmVhU/xnRjmXF@vger.kernel.org
X-Gm-Message-State: AB4q+uH4uPqDFxAqDf1LHfb0+mfpjy4tdEEGuLJDwBGjtLzTmNqmDZyN
	0Y83uWVHlNlVFg7cN/Atp9H5hrwuv3OIolmM9GFOIXwu8tKm5KUexao+sIHVkPzqmpeJ+x4CDfT
	XAc9v
X-Gm-Gg: AZFdTZdkFN0WGSgwQWTsshJHc0Xw0vUFW3S5LwX0RrWFjFUyE8yaJ8G92vDopp1YJ1D
	5HxUGrznsdXxrP6uYFw9jp/Yk3MnAfSqNJlYF2rBB3q45Q4Qn8QF4tnUxXNuJxfoBQPJIiuJE+B
	ykruh7vPW9xjrtqDckSUZ+moWP3EeAL5VEsKp/CLk0jJ0FyCai+DHg35Vlhjue1krtMXh9oIQq8
	+MPHqktChjZDlICuAHrcIQktmMkQvzIpirLSTDtlZ0kaC5srXeAmNFPnBn0bPt9DSzgQXUdzrZ3
	vw6xU8jJjeQd0hiYyw8WxBaXWx4J2a7WYnhMI3wtxva09NJ7mdlPU0y3BjBHiXftzaCB16Q+4ac
	Ao75lUjCZ9cZYB3MbSKMJGX3+5ZExyozcTpdKLoMRLZ77lES9RILKZgO7cXhutiTQOzPMmzWN+5
	4AmwjrJVXjMcR2I2Tvhf8wF4IM9b8u1ukbwtMzDWUVFLChLNQNofBjm8UF9p2Z+VF5iL4p3wIeo
	gVh3i+mnUDhu9M7Z7Hbgr2zxS5+aiowxzeOSY9jaOLOtdKAvLfs8IQIVnXzQio1/s13MM1y+aDN
	ITgilOM0jbvYq3MBLivNvJXyHA2BRAiULyPoUmSUrl8OlqhGO5zRU6RJQP3xK5tTHHV4BhOna3H
	EbsisH7km2KE7s6/vCLNaCAz4maQcCPJ7XwP86svle4W+4v549sKoium1BPjyKXHT4rqQIGyH8G
	JOn/qHjGn+Yx2t+mrUthTCbEj2AHXg895glyh60k+C
X-Received: by 2002:a05:690e:4784:10b0:67c:1b09:b8a3 with SMTP id 956f58d0204a3-6820eb06579mr4343410d50.28.1798495890864;
        Mon, 28 Dec 2026 14:11:30 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:7dd1:a88f:852b:30dc? ([2600:1700:6476:1430:7dd1:a88f:852b:30dc])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681de0b55aasm12600423d50.1.2026.12.28.14.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:11:30 -0800 (PST)
Message-ID: <d7e39868a5fa60b58e48eb06cc35a2caacf3a05a.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfsplus: fix 32-bit integer overflow in statfs()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Rui Yu <ruiyu2020@icloud.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, Mikael Heino
	 <mikael@tuxera.com>, Anton Altaparmakov <anton@tuxera.com>
Date: Mon, 28 Dec 2026 14:11:28 -0800
In-Reply-To: <20261225215738.3144-1-ruiyu2020@icloud.com>
References: <20261225215738.3144-1-ruiyu2020@icloud.com>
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

On Fri, 2026-12-25 at 22:57 +0100, Rui Yu wrote:
> From: Mikael Heino <mikael@tuxera.com>
>=20
> Very large volumes (20TB) would cause an integer overflow in statfs()
> and display incorrect block counts.
>=20
> Statfs structure's f_blocks, f_bfree and f_bavail are stored as a
> u64,
> but the promotion to 64-bit happens after the shift has been done.
> Fix this issue by promoting the value before shifting.
>=20
> The problem can be reproduced by creating a 20TB volume for HFS+,
> mounting and running statfs() on the mounted volume.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: c6d5f5fa658f ("hfsplus: lift the 2TB size limit")
> Cc: stable@vger.kernel.org
> Reviewed-by: Anton Altaparmakov <anton@tuxera.com>
> Signed-off-by: Mikael Heino <mikael@tuxera.com>
> [Rui: add Fixes tags. On a 26 TB volume with 8 KiB allocation blocks,
> =C2=A0f_blocks is 2052765680 instead of 6347732976, so df shows a size of
> =C2=A07.7T and a negative "Used". Cause found and fix tested with the hel=
p
> =C2=A0of an AI assistant, Claude Code (claude-opus-5-6).]
> Signed-off-by: Rui Yu <ruiyu2020@icloud.com>
> ---
>=20
> Notes:
> =C2=A0=C2=A0=C2=A0 v2: Resend of Mikael's patch, code unchanged. v1 went =
to Andrew
> Morton and
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 stable@, not to the HFS+ maint=
ainers, and I found no reply to
> it.
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Added Fixes tags, dropped the =
Cc: linux-fsdevel tag, rebased
> on
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hfs.git for-next.
> =C2=A0=C2=A0=C2=A0 v1:
> https://lore.kernel.org/all/20250228094133.4755-1-mikael@tuxera.com/
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 I see this on two 26 TB disks formatted by macOS, on 7=
.4. Only
> the
> =C2=A0=C2=A0=C2=A0 reported numbers are wrong: hfsplus_get_block() alread=
y widens
> the block
> =C2=A0=C2=A0=C2=A0 number before shifting.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 Tested in QEMU on for-next (2c73838e66db) with and wit=
hout the
> patch, on
> =C2=A0=C2=A0=C2=A0 sparse images with 8 KiB allocation blocks. f_blocks, =
in 4 KiB
> units:
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 volume=C2=A0=C2=A0 correct=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 without=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 with
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 8 TB=C2=A0=C2=A0=C2=A0 1953125000=C2=
=A0=C2=A0 1953125000=C2=A0=C2=A0 1953125000
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 20 TB=C2=A0=C2=A0=C2=A0 4882812500=C2=A0=
=C2=A0=C2=A0 587845204=C2=A0=C2=A0 4882812500
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 26 TB=C2=A0=C2=A0=C2=A0 6347732976=C2=A0=
=C2=A0 2052765680=C2=A0=C2=A0 6347732976
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 f_bfree is wrong in the same way when more than 16 TiB=
 is free
> (20 TB
> =C2=A0=C2=A0=C2=A0 image, nearly empty) and correct with the patch. On th=
e 26 TB
> images,
> =C2=A0=C2=A0=C2=A0 also wrote a file starting below and one starting abov=
e the 16
> TiB mark:
> =C2=A0=C2=A0=C2=A0 the data read back identical after a remount, and sat =
at the
> expected
> =C2=A0=C2=A0=C2=A0 offset in the image. No new warnings with W=3D1; check=
patch is
> clean.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 The tests were written and run by the AI assistant (Cl=
aude Code),
> after I
> =C2=A0=C2=A0=C2=A0 asked it why df still showed the wrong size.
>=20
> =C2=A0fs/hfsplus/super.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
> index 61d518559..1d34080d7 100644
> --- a/fs/hfsplus/super.c
> +++ b/fs/hfsplus/super.c
> @@ -439,8 +439,8 @@ static int hfsplus_statfs(struct dentry *dentry,
> struct kstatfs *buf)
> =C2=A0
> =C2=A0	buf->f_type =3D HFSPLUS_SUPER_MAGIC;
> =C2=A0	buf->f_bsize =3D sb->s_blocksize;
> -	buf->f_blocks =3D sbi->total_blocks << sbi->fs_shift;
> -	buf->f_bfree =3D sbi->free_blocks << sbi->fs_shift;
> +	buf->f_blocks =3D (u64)sbi->total_blocks << sbi->fs_shift;
> +	buf->f_bfree =3D (u64)sbi->free_blocks << sbi->fs_shift;

Makes sense.

> =C2=A0	buf->f_bavail =3D buf->f_bfree;
> =C2=A0	buf->f_files =3D 0xFFFFFFFF;
> =C2=A0	buf->f_ffree =3D 0xFFFFFFFF - sbi->next_cnid;
>=20
> base-commit: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83

I tested the patch in a KASAN/lockdep VM on top of 2c73838e66db.
f_blocks in 4 KiB units, expected values are from the volume header:

  volume    alloc block   expected     without      with
   8 TiB    8 KiB         2147483648   2147483648   2147483648
  20 TiB    8 KiB         5368709120   1073741824   5368709120
  26 TiB    8 KiB         6979321856   2684354560   6979321856
  26 TiB    64 KiB        6979321856   2684354560   6979321856

f_bfree and f_bavail are wrong in the same way without the patch and
match the volume header with it. df shows 4.0T and 10T without the
patch, and 20T and 26T with it.

I also ran xfstests -g quick on HFS+ with the patch:

  650 tests: 160 run, 490 not run (features that HFS+ doesn't support)
  Failed 7 of 650 tests:
    generic/091 generic/193 generic/263 generic/294
    generic/634 generic/740 generic/760

These are the same 7 failures as on 2c73838e66db without the patch, so
there are no new failures. KASAN and lockdep reported nothing during
the run.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
