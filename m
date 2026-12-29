Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570246;
	b=sii0PfssXA+iaPLMjxKEesAhJiQTLqhMa+urqQ4yL2Ohf60MzpcumlvYTnyg+zZBVDsA
	 DzUVQLcBrHyxcMyMOCuuwgfh875Csl9sqrprpcezk+vEMTuMlfTA2BG/vEdHPiGgCP2E8
	 76YmmwDn03GaI8tILo1BOL3M08aEcT2xhtQf0wEWh8grt/vqWQhrObmBx1c1u2ku4JZLN
	 zeMEmG3s/eFCY2Um5V2DLCqfEFZ1SkJ4oCxD25iAIDzCb3iZxvMBaYUXAQ5DwVkLCB4uo
	 Xv0tjnQPeNrlJJSqh1kMEeBQb2126+6gfzUA7BWkADCSWiW0W8UTE552ZSIrZQRxlsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=H5+CoD+F1xrsiea3NtRF1EI5OcT6SXmiJWku0ev/RdE=;
	b=hdwzj7l8U5pqfSnVyHW+VfNbH9d8JsQkdn8vZ8WyHQ6d0HccHKG/DBNmJRVueH527eE4
	 xEpHFX2nWaPrS2HlqQX8UkANXP+UY5c72GHD/4HsSv/FQ6E0Q7uhBTCMTkAYvPPtuZU3M
	 3C0GxFE0YKtQSihh0KAn5kX6YbeZ6uQ+ojMJaUXN7XBrV/f9+O4n+bkcKdB3FT4ezJ2aj
	 iGNx+WmC4lqTdRl0wnd0bhd2jT7GZ7Hk6SY1654k9nURBQgbauhmp1yS9IwJ/oefmo54I
	 /szgKPEr2O5JeTrj2q5vb90rUKtJd/71GDNvfOo6yVfGBgKLb7AXNy5brPZC0jL7A3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=METCxhOb;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6111B606A31F
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 18:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6111B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=METCxhOb
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-6821b81b5fcso4343736d50.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 10:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798570244; x=1799175044; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H5+CoD+F1xrsiea3NtRF1EI5OcT6SXmiJWku0ev/RdE=;
        b=METCxhObvz+nVF2iNV3N1RHCnNmm7yiBpNtW8Zf9S14VNwdZCRC97bIcjHKdg/DIpa
         89qypH/31pW6uVe+oEN+Tsw7qOLZZ1E4JeHaM8UUKCGifCosjnrbz86F2X5wOOIUBgRv
         acXhLxABfm66hTJLOnp6P+zcM4JA4//xCmCtN+BrA4eS4TX0bDV9T1pgHoWWpLGQfmEx
         sFKgd+cKajkoxHrZM53goi6WwGP3/1lC/yYycdIh6LswIXEpoA+x1qPRseJ91YxCCKsI
         ROe11xe34T9e9ZIa7spJC1VxzFNSYZhKOs+wGJNr5IfpJ8kCqi+6PXRaTzLIiZjfjE1j
         3pNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570244; x=1799175044;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H5+CoD+F1xrsiea3NtRF1EI5OcT6SXmiJWku0ev/RdE=;
        b=UPZzCkymm9fLbDeJ35F+cXK4c1Eo6rK/I0FKBmuMszpUabF+JHH/Io5KWldZOBQhDz
         ZQzOVobMb7j6UIImicE0p4AnYNK5dlQQxPIVuMQQ766T4j4gepsPzD/6aG33+sGOAad9
         VfGEKB9Puf6qf/5tGSi+/zj3VOXtOUjI0WH4gW+dURQUZHQEUhdgatJ1r0VEUCN5rF7f
         aNHnYSydqb2yzUaUghTqWoYTBGBv2ip+gym29oGuAQXjdzrenc6UytRSOEh5wXg+QzY1
         bGtnxchWuOe72XQ/LGBGJBhuVzW/QyjWUO5cbBz8jKQ1v2M4yyMysu15F8eclNwfTht9
         eC6w==
X-Forwarded-Encrypted: i=1; AL+hErHVnwscjQGOAG12lpglGNB0i5MDoFTT2jMuDoQUxbvPBzBtrFMxIVJDTmjyRHQEPnkOyE2opNn/bVz4co1t@vger.kernel.org
X-Gm-Message-State: AB4q+uHIp2MRPInYiVlR/zVTK4B455Rg9ElAlFIN0eXNNfQ48WjysAz7
	tVQXHhVTyQXq3AhlGRxixXmMiEp+/EZm4PbuCC4Gk2sC9/EnqKi97SFjlja2RKoIjdvEVG4pyTp
	RRfW8GEQ=
X-Gm-Gg: AZFdTZfzzq8Yv86OKGTEpI2X/RMMwc7sit8RhC6vhbvnOO7TSZo8KkzvS0ePP2KaKG/
	odb9/W+L/l5Hn8WfNCY/iD2fHSnx6khlB/n6j7ry9eOV5eJQQrOXNdqUPYFn6yyh+j/Q3PsDmiV
	+xvR9rBNS2YZwvI062q+H1Wl/mKS1mAYPif3DRKzHBcYacAwysC+lMxmydSwgaC3t3mVeGNVgP6
	858WwOIGdWTZ/ojbPzaknbWt42WXAYZtcG5OdbZ/xoxTlsLM3t77bFpX/lRfwEtRjFmgTPEu6GQ
	ANml1x+iEpyksmSLhdC3sjz/c+BTRkmgPTDx9zFCJDouQ01x5qVaACoqS6Bwm0vldtkmrK6MS7Z
	DJLlmczhxohx65MJp3k6Lwyydh54Qe4Z1ZkKmAGfxC8P+m6IcuGKdpognfPgbp4SjLt3+lWJqiu
	IQ4Ur/APnas1bk0XCPUu8pn55zBflCqqqodj3Vg++8c4tW2GfCz4kuteOdK9nblxJmpYRuIuGjR
	iIzFkuZ0zAKlyzJ7LthujCJpcNnAu2PCUjbb8VCsBKumkLnwcs8yO9SyIRe1sfZ/tv7MU00stec
	IebytxF06HgqeeBqXf6jgAsBIbw38Gx1Jn0bZQjjGMpuVOId/ciZ/kOKGLF8uEII/X2+GLq7OwY
	taWXi/QqHZ+meLrq6jW0s/k3KF0XNxnxOBj7afeN9evTt6VhD15uXlt1rQTV0TJCsuT11+leJCb
	yJwP3MvcOIHuH4KtwXvTdD+7AtRT6UW7vxDMGZRCS4
X-Received: by 2002:a05:690e:1913:b0:682:7e62:8f84 with SMTP id 956f58d0204a3-6827e629960mr682707d50.9.1798570244258;
        Tue, 29 Dec 2026 10:50:44 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:dd81:e679:235c:5c81? ([2600:1700:6476:1430:dd81:e679:235c:5c81])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d9418392sm13637372d50.3.2026.12.29.10.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:50:43 -0800 (PST)
Message-ID: <dfc26c2ddccbce2c7f7bf764e13dc0093fa5ecbc.camel@dubeyko.com>
Subject: Re: [PATCH] hfs: release allocated blocks when writing the cached
 extent fails
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Davy Felipe <davyfelipe34@gmail.com>
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com,
 akpm@linux-foundation.org, 	khoroshilov@ispras.ru,
 linux-fsdevel@vger.kernel.org
Date: Tue, 29 Dec 2026 10:50:42 -0800
In-Reply-To: <20261229135901.763-1-davyfelipe34@gmail.com>
References: <20261229135901.763-1-davyfelipe34@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=mQINBGgaTLYBEADaJc/WqWTeunGetXyyGJ5Za7b23M/ozuDCWCp+yWUa2GqQKH40dxRIR
 zshgOmAue7t9RQJU9lxZ4ZHWbi1Hzz85+0omefEdAKFmxTO6+CYV0g/sapU0wPJws3sC2Pbda9/eJ
 ZcvScAX2n/PlhpTnzJKf3JkHh3nM1ACO3jzSe2/muSQJvqMLG2D71ccekr1RyUh8V+OZdrPtfkDam
 V6GOT6IvyE+d+55fzmo20nJKecvbyvdikWwZvjjCENsG9qOf3TcCJ9DDYwjyYe1To8b+mQM9nHcxp
 jUsUuH074BhISFwt99/htZdSgp4csiGeXr8f9BEotRB6+kjMBHaiJ6B7BIlDmlffyR4f3oR/5hxgy
 dvIxMocqyc03xVyM6tA4ZrshKkwDgZIFEKkx37ec22ZJczNwGywKQW2TGXUTZVbdooiG4tXbRBLxe
 ga/NTZ52ZdEkSxAUGw/l0y0InTtdDIWvfUT+WXtQcEPRBE6HHhoeFehLzWL/o7w5Hog+0hXhNjqte
 fzKpI2fWmYzoIb6ueNmE/8sP9fWXo6Av9m8B5hRvF/hVWfEysr/2LSqN+xjt9NEbg8WNRMLy/Y0MS
 p5fgf9pmGF78waFiBvgZIQNuQnHrM+0BmYOhR0JKoHjt7r5wLyNiKFc8b7xXndyCDYfniO3ljbr0j
 tXWRGxx4to6FwARAQABtCpWaWFjaGVzbGF2IER1YmV5a28gPFNsYXZhLkR1YmV5a29AaWJtLmNvbT
 6JAlQEEwEKAD4WIQRVwwtrZ87KC0La2wQ5XNnC34RAdQUCaBpd7AIbAQUJA8JnAAULCQgHAgYVCgk
 ICwIEFgIDAQIeAQIXgAAKCRA5XNnC34RAdYjFEACiWBEybMt1xjRbEgaZ3UP5i2bSwayDwYDvgWW5
 EbRP7JcqOcZ2vkJwrK3gsqC3FKpjOPh7ecE0I4vrabH1Qobe2N8B2Y396z24mGnkTBbb16Uz3PC93
 nFN1BA0wuOjlr1/oOTy5gBY563vybhnXPfSEUcXRd28jI7z8tRyzXh2tL8ZLdv1u4vQ8E0O7lVJ55
 p9yGxbwgb5vXU4T2irqRKLxRvU80rZIXoEM7zLf5r7RaRxgwjTKdu6rYMUOfoyEQQZTD4Xg9YE/X8
 pZzcbYFs4IlscyK6cXU0pjwr2ssjearOLLDJ7ygvfOiOuCZL+6zHRunLwq2JH/RmwuLVmWWSbgosZ
 D6c5+wu6DxV15y7zZaR3NFPOR5ErpCFUorKzBO1nA4dwOAbNym9OGkhRgLAyxwpea0V0ZlStfp0kf
 VaSZYo7PXd8Bbtyjali0niBjPpEVZdgtVUpBlPr97jBYZ+L5GF3hd6WJFbEYgj+5Af7CUjbX9DHwe
 GQ/tdXWRnJHRzorxzjOS3003ddRnPtQDDN3Z/XzdAZwQAs0RqqXrTeeJrLppFUbAP+HZTyOLVJcAA
 lVQROoq8PbM3ZKIaOygjj6Yw0emJi1D9OsN2UKjoe4W185vamFWX4Ba41jmCPrYJWAWHfAMjjkInI
 Pg7RLGs8FiwxfcpkILP0YbVWHiNAabQmVmlhY2hlc2xhdiBEdWJleWtvIDxzbGF2YUBkdWJleWtvL
 mNvbT6JAlcEEwEKAEECGwEFCQPCZwAFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQRVwwtrZ87KC0
 La2wQ5XNnC34RAdQUCaBpeTwIZAQAKCRA5XNnC34RAdew7D/48vw8dfTLcVjp4j6qUH9rOuXp5A2b
 jCEPeI0oOwRdqkyiGzUfUprHM48owvvye5u1mUZnKp8BWDDsjX4ddmhdloY0+6ecRAG73xlWMFKVK
 4P5XGnHU9A2JOtRhnOWQfPTgFhy69BSYyOeG3e5J+xPyUUBeHajbMVPKnD10NMCx8Ux1D2bv8OWbv
 3DvpUNx9D46UhBmkwIfrQWBkr0OGD2AXFfPqo08c3jcJMOAEc2vBI08Fij9o1gHwP2suFaG0X6jUN
 sy6KPOKg7TVMXtMzxNsKGyFxC1pG7lv+oaEBT6TJSVs/pm71ZrOezQANRzvBeXNUixWienTdAEG8a
 x4uOf3EF5WvYUhDiY8XBJyRv2ZnKJmBxZ3jPStadSuh3Bmo4mNgRVpFXrfb7h8oJC1l1WGdJa9aWi
 xUedku0/nH+nZMTqrtWYkXoLxaMswVM5S4f3pYKd7VlHxtlZiQ95RqQd5uWYcEN6xaSvAO3Cs4Co8
 D6etTHtKPcx1+d0x6BvkBvqNJ5yCiuzPPnKE6E0ss52KKvQt3injPyfe8ffofbW4s2nlEL1s0DoBv
 JslCebuQ6+Orb/Sl6zictIsv3XMq3jGFeZcDg2hXzngOC255+b0Z/To7jINTxYQot8jCOJQOLplxc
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

On Tue, 2026-12-29 at 10:59 -0300, Davy Felipe wrote:
> hfs_extend_file() reserves a clump in the volume bitmap before it
> knows
> where the new extent will be recorded. On the insert_extent path, it
> first writes back the cached extent record. If hfs_ext_write_extent()
> fails there, the function returns without releasing the clump, which
> stays marked as used and belongs to no file. Each further attempt to
> extend the file leaks another clump.
>=20
> Nothing refers to the new clump at this point, so clear its bitmap
> bits
> before bailing out.

Thanks for the patch. The analysis is correct. But there is one more
way to leak the clump in the same function. hfs_add_extent() returns
-EIO if the offset doesn't match the end of any extent in the record.
In this case, both callers go to "out" with the clump still allocated,
because only -ENOSPC is handled. It can happen on a corrupted volume,
where the catalog record reports a physical size that is smaller than
the extents. hfs_add_extent() changes nothing before it returns -EIO
or -ENOSPC, so the clump isn't referenced in this case either.

Could you cover this case too? For example, like this (on top of your
patch):

--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -450,6 +450,8 @@ int hfs_extend_file(struct inode *inode)
                } else if (res =3D=3D -ENOSPC)
                        goto insert_extent;
        }
+       if (res)
+               hfs_clear_vbm_bits(sb, start, len);
 out:
        mutex_unlock(&HFS_I(inode)->extents_lock);
        if (!res) {

Then the commit message should mention both cases, and the
hfs_add_extent() part is older than 9509f17851da, so the Fixes tag
should be 1da177e4c3f4 ("Linux-2.6.12-rc2").

>=20
> Tested on UML with a temporary hack forcing -EIO from the extent
> insert
> path, using two interleaved files to fragment a 20 MB HFS image. Free
> blocks after removing both files, starting from 40305:
>=20
> =C2=A0 without this patch, with the forced error: 39969
> =C2=A0 with this patch, with the forced error:=C2=A0=C2=A0=C2=A0 40297
> =C2=A0 with this patch, without the forced error: 40305 (fsck.hfs reports
> OK)
>=20
> The 8 blocks still missing with the forced error are leaked by a
> separate problem in hfs_file_truncate(), which gives up when writing
> the
> cached extent fails but still lowers alloc_blocks. This patch does
> not
> address it.
>=20
> Fixes: 9509f17851da ("hfs: add error checking for hfs_find_init()")
> Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
> ---
> Hi Slava, hi all,
>=20
> I found this leak while going back over the error handling I changed
> in
> "hfs: handle extent B-tree write errors". The leak predates that
> change (see the Fixes tag);=20
> my patch only lets more errors reach this path.
>=20
> I only tested it with a forced error on UML, on top of mainline, not
> on
> your tree and not with a real failing disk.
>=20
> I plan to look at the hfs_file_truncate() leak next. Any feedback is
> very welcome, and thank you for your time.

Sounds good. Please, also take a look at hfsplus_file_extend(). It
has exactly the same problem: if hfsplus_ext_write_extent_locked() or
hfsplus_add_extent() fails, the allocated blocks are never returned
to the bitmap.

>=20
> Davy
>=20
> =C2=A0fs/hfs/extent.c | 4 +++-
> =C2=A01 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
> index 03f8e974fda9..e39c4832b435 100644
> --- a/fs/hfs/extent.c
> +++ b/fs/hfs/extent.c
> @@ -468,8 +468,10 @@ int hfs_extend_file(struct inode *inode)
> =C2=A0insert_extent:
> =C2=A0	hfs_dbg("insert new extent\n");
> =C2=A0	res =3D hfs_ext_write_extent(inode);
> -	if (res)
> +	if (res) {
> +		hfs_clear_vbm_bits(sb, start, len);
> =C2=A0		goto out;
> +	}

Makes sense to me.

> =C2=A0
> =C2=A0	memset(HFS_I(inode)->cached_extents, 0,
> sizeof(hfs_extent_rec));
> =C2=A0	HFS_I(inode)->cached_extents[0].block =3D cpu_to_be16(start);
>=20
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

I tested the patch in a KASAN/lockdep VM on top of 2c73838e66db
(hfs.git for-next). I used a test-only module parameter that forces
-EIO, either instead of hfs_ext_write_extent() on the insert_extent
path or instead of hfs_add_extent() for the cached record. Two files
are extended in turn by 4 KiB writes on a 20 MB HFS image, the
error is forced 5 times, then both files are deleted. Free blocks,
starting from 40305:

                               no error   ext_write error   add_extent
error
  without the patch            40305      40285             40285
  with the patch               40305      40305             40285
  with the patch + the change  40305      40305             40305

Every forced error leaks one clump (4 blocks) without the patch, and
fsck.hfs reports "Volume bitmap needs minor repair for orphaned
blocks". With your patch, the ext_write case is clean, and fsck.hfs
says that the volume is OK. With the change above, the add_extent case
is clean too. I didn't see the 8 blocks that are missing in your test,
because the forced error is not active any more when the files are
deleted. So, hfs_file_truncate() never sees the error in my test.

I also ran xfstests -g quick on HFS, with and without the patch. So, I
don't see any new failures. KASAN and lockdep reported nothing.

Thanks,
Slava.
