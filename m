Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168014;
	b=uOojinM37tHIXAO4o7bzuD1Nho6oK84+kHls2lMdKLcWsbjLRdIK2uLdNhMX3lM3BeTl
	 cxvEotNsHsf0PihIBL+ibHS4IZTX/LqroSe66qoEvtN+bZLXWi9KYF4KPlYLLfplmSGKd
	 SI7e/ynYrfyX3PfiGcoN0AYJ9ukTSePHilhGeIj6IDmuKdv0wiY84xo9svA2d75Y1HtAX
	 jo/+EO1C0QLhc4C2D7M8fRAmgGJKf33BRap5t9RsMjWdnMLcbxxkP/YNMK8TncPyEHoPi
	 jxqMX0McdhnZkVugLW2N4K5NlHJvel7bP4ikFdxid8/zjxGoJWTkESxTwcywC0a2NVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=uFWl76jmFO+/gYANqnugn1zJ64wHbI8lwN8pZ/deCnE=;
	b=d3npLqHUZQCjRi+388u3lKw/ZUxbDHEXJc/LD3MZ1N73Lj07WnPAp6Oc+hzFOgzVMlgN
	 xs/FlcXKwuZGpr9VorWkup1OSSvfICYpVzowmNEpdxnz8ubjKKAN6DwGC5lnJoDFHLLMO
	 z2mh3YaGos1yXmIZGKohgwG/heZrP6FxPp3SnMQNbMjy75mnsN1WOdd1Lp8EolGnnGVuM
	 +NQFRoh368ZrfganmY1kqEJ6qrhh8ZLZGiCZclFDxfUS4SewAeA1HojcW7OUP6OUjxBKM
	 dr8n25MluMGdk/ho82rcNcxyYYFcUodigVVbGuEvO2zyaHDbt+RzZ4xpURl/TBhNbUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HjOPL1Mw;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDD4606A320
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 23:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDD4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HjOPL1Mw
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-677bc4704cbso14510921d50.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 15:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796168013; x=1796772813; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uFWl76jmFO+/gYANqnugn1zJ64wHbI8lwN8pZ/deCnE=;
        b=HjOPL1Mw6HSn80w9K+jl/ebXmWLlhG+qwA/Hfcqh8M23iyZv1cIvclL1ciH8uE/Jzf
         mnnoejDjasFpUO3DuBB3OU2VEQRoAZ4/R7N9WslHKYpuQ+UgS6uKf+CWVkXUTm65CvLs
         22z6l5kmOBhN8Z+nKx33knLH55bESbePDr2gfLwNsGpR9bs6kvW8MpzQ0wYsDqeNyN/R
         BKfCdbeRI2ugnbtY02MY4hpOrAHTgRhfcZL7/TtLibz5n7rEcD4hVkdx9FIDkUey4VRS
         d6slyZtgIzpaSq5ZTDx7/9sZHwdBf7rtKsRiMOQbn+o5E8LxljbA/lFOcB+g7gVyoYH/
         HW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168013; x=1796772813;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uFWl76jmFO+/gYANqnugn1zJ64wHbI8lwN8pZ/deCnE=;
        b=WpJQNzw9LAqTiyWfWWkTxO9Cr7QQmbAHA9NhLAaZBX+rsKA3mHesJ/GrZvhxWDVT/H
         NU2zeZq34FXGUnMvqFWuBg0NQcmfhSVi6S3yePrv0x5ah9DLxcBJQ9p1IciwnuYiCzfg
         3gh4G0NhqsHB9So9QcTW/EbVYzplCoF9HQt21x3lbuJwwLpIEJ1eksKAO2+3znhKPA1J
         mkjQDf7k34UvwjLcR3YzsB7+rAWKw7C9mUsLwyb3mU9rBk2UN8vH57wVGtFq/5k0nnT9
         eayz8dsYKhv/4MhZwvHGyOiAaU109pIxz1W08xu7rHeQ0NJhDvuECPOs55FpHxrpnvHS
         nYGQ==
X-Forwarded-Encrypted: i=1; AL+hErG99WTytRoe30VwdNU1bto9TS5jusy7g5QHDWMzIEZp+uSM1vdMCzfkyxNsQToFYbZvIIYVQDE+BKVGEVHO@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZPGXU/1/LplzQ6+eBngaYQgL2MmdEX/UF8W8LnpUPQW/8m/R+
	6WoCySwqZ0SbWzxgC5/Fj05LfqKZe4vA0vKlp42MUQG7ja5i312h3zhFu7M3W3+Uc11EDzXEnQV
	+oNENzYs=
X-Gm-Gg: AZFdTZdn2efPYKUKIcKWbIvgYcz0RhSoJ4QoGu6uMBZVrhEk/Mf1Zadf5Q5AdjAar10
	DslzpEiIUUrbspxpfQ82C82++hYNVWIHP1Q9j61Ji8OF+NoW6AVmMj4d4/dovUULUkSa1DwaDg/
	jXPIrrAnuF0zgCzXRF/Oem0vjVEZYsepn9WRinblpTzbBX6ejPamZ2UzZJvgBYDNeb3CRB02x56
	wguZWceh6vKUQS2tyhzTNFPuuth5NJe43E6MCRPsnRGLWEIVrPoRtJgMQ+RU+N765VvvvgB9sXt
	RmI74fIAvX6sFqNhD4JK0o4XfvIDFUf1NFgnzTmpSBxgkTCaU4YOy6JcocrvB99bU8noCtjEH9i
	OFzShoMmuCYz/nnA8UyezR3h9x7f99Te1/+WSH9Jx3RLc/YHlgK6n7jufQfbcYRnDx+6JQgjSuu
	4vSZQiiidCfvMZT0iHA81E4EMIXVPJPq2Mx05hiJix5mjmzj94AdTh9vYbFkA+ASvm1dLf+BZQo
	5xjbVWFeHzXHr1LexKQefScmo4sreiJyQ5XWN+SrWlpuyWnh+k+3oLPwPzog3I+XK2qFGUmz/Zw
	jR9/oZfX9vHg/FHUWA0jV3ReHCTlgvFqSE91M7SpHPPAxx3BqQk3F8FwnnULt8VuwU3W5I6BSYC
	912wCbbyMHkJ6/Q+5hTDiLFcRkmO7iL3OyUXOFcxRQfshn3RpH1Q9Kc3NCze3Qd5N6jinqQ==
X-Received: by 2002:a05:690e:450d:20b0:67d:b995:a5af with SMTP id 956f58d0204a3-67df44829aamr9682486d50.116.1796168012747;
        Tue, 01 Dec 2026 15:33:32 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:f726:86c4:c7ef:c27])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df30e4407sm17809246d50.0.2026.12.01.15.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:33:32 -0800 (PST)
Message-ID: <2869f63754ce8c44e7af164a868525f24e087fb6.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfs: validate B-tree record cursor before arithmetic
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Shawn Shao <shawnq1@163.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 15:33:30 -0800
In-Reply-To: <179613469562.187341.11056225505429771913.1796134695.5-1-shawnq1@163.com>
References: <20261130065609.2165939-1-shawnq1@163.com>
		<fcb208044e60bbeb29eb8a6f7eeb137fd83227b.camel@dubeyko.com>
	 <179613469562.187341.11056225505429771913.1796134695.5-1-shawnq1@163.com>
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

On Tue, 2026-12-01 at 14:18 +0000, Shawn Shao wrote:
> Hello Slava,
>=20
> You are right that the v1 check was too late: the loop condition had
> already subtracted the record cursor before validating it. This
> version

I cannot accept the patch with such commit message. Please, send it as
formal patch.

> checks the record count and cursor before the arithmetic in both
> traversal
> directions. It preserves the -1 cursor used when forward traversal
> starts
> before the first record and avoids an unsigned comparison when moving
> backward from that cursor.
>=20
> The cycle image now returns 48 bytes for `.` and `..` on the first
> `getdents64()` call, then returns `-EIO` on the second call. The
> control
> image, which changes only the empty leaf's `next` link to zero,
> returns the
> dot entries and then `-ENOENT` promptly.
>=20
> Tested on Linux 7.4-rc4, commit
> 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046, tree
> 194227446ae61b4971eea1b7bed06856fe3cc477, with gcc 11.4.0 and QEMU
> 6.2.0.
> The x86-64 bzImage build completed. The initramfs, kernel
> configuration,
> updated patch, and console logs are collected here:
> https://gist.github.com/shaos26/06dc92e4840aef9766cd82b8c644fe16
>=20
> Changes in v2:
> - Check the record cursor before arithmetic in both traversal
> directions.
> - Preserve the initial -1 cursor for forward traversal and handle it
> without
> =C2=A0 unsigned arithmetic in the backward path.
> - Widen the negative count before negating it.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Thanks,
> Shawn Shao
>=20
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
> index d56e47bdc517d..92dab12dff40a 100644
> --- a/fs/hfs/bfind.c
> +++ b/fs/hfs/bfind.c
> @@ -185,16 +185,34 @@ int hfs_brec_goto(struct hfs_find_data *fd, int
> cnt)
> =C2=A0	struct hfs_btree *tree;
> =C2=A0	struct hfs_bnode *bnode;
> =C2=A0	int idx, res =3D 0;
> +	u32 move;
> =C2=A0	u16 off, len, keylen;
> =C2=A0
> =C2=A0	bnode =3D fd->bnode;
> =C2=A0	tree =3D bnode->tree;
> =C2=A0
> =C2=A0	if (cnt < 0) {
> -		cnt =3D -cnt;
> -		while (cnt > fd->record) {
> -			cnt -=3D fd->record + 1;
> -			fd->record =3D bnode->num_recs - 1;
> +		move =3D -(s64)cnt;

The move variable is u32 data type. What this -(s64)cnt means?

> +		for (;;) {

I don't like the infinite loop. Please, return back the loop limited by
max value.

> +			if (unlikely(!bnode->num_recs)) {
> +				if (fd->record !=3D -1 && fd->record
> !=3D 0) {
> +					res =3D -EIO;
> +					goto out;
> +				}
> +				res =3D bnode->prev ? -EIO : -ENOENT;
> +				goto out;
> +			}
> +			if (unlikely(fd->record < -1 ||
> +				=C2=A0=C2=A0=C2=A0=C2=A0 fd->record >=3D bnode->num_recs))
> {
> +				res =3D -EIO;
> +				goto out;
> +			}
> +			if (fd->record >=3D 0 && move <=3D (u32)fd-
> >record) {
> +				fd->record -=3D move;
> +				break;
> +			}
> +			if (fd->record >=3D 0)
> +				move -=3D fd->record + 1;

The logic is complicated and not clear. Why do we check the same
variables multiple times and pretty for the same values?

> =C2=A0			idx =3D bnode->prev;
> =C2=A0			if (!idx) {
> =C2=A0				res =3D -ENOENT;
> @@ -207,11 +225,30 @@ int hfs_brec_goto(struct hfs_find_data *fd, int
> cnt)
> =C2=A0				bnode =3D NULL;
> =C2=A0				goto out;
> =C2=A0			}
> +			fd->record =3D bnode->num_recs - 1;
> =C2=A0		}
> -		fd->record -=3D cnt;
> =C2=A0	} else {
> -		while (cnt >=3D bnode->num_recs - fd->record) {
> -			cnt -=3D bnode->num_recs - fd->record;
> +		move =3D cnt;
> +		for (;;) {
> +			if (unlikely(!bnode->num_recs)) {
> +				if (fd->record !=3D -1 && fd->record
> !=3D 0) {
> +					res =3D -EIO;
> +					goto out;
> +				}
> +				res =3D bnode->next ? -EIO : -ENOENT;
> +				goto out;
> +			}
> +			if (unlikely(fd->record < -1 ||
> +				=C2=A0=C2=A0=C2=A0=C2=A0 fd->record >=3D bnode->num_recs
> ||
> +				=C2=A0=C2=A0=C2=A0=C2=A0 (fd->record =3D=3D -1 && !move))) {
> +				res =3D -EIO;
> +				goto out;
> +			}
> +			if (move < bnode->num_recs - fd->record) {
> +				fd->record +=3D move;
> +				break;
> +			}
> +			move -=3D bnode->num_recs - fd->record;

You repeat the same code twice. Please, rework it by introducing some
function.

Thanks,
Slava.

>=20
> =C2=A0			fd->record =3D 0;
> =C2=A0			idx =3D bnode->next;
> =C2=A0			if (!idx) {
> @@ -226,7 +263,6 @@ int hfs_brec_goto(struct hfs_find_data *fd, int
> cnt)
> =C2=A0				goto out;
> =C2=A0			}
> =C2=A0		}
> -		fd->record +=3D cnt;
> =C2=A0	}
> =C2=A0
> =C2=A0	len =3D hfs_brec_lenoff(bnode, fd->record, &off);
