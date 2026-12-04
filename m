Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423686;
	b=EpfV/V+X9dxtUknyA93Whx5AMhZRfZU0oBG/Fu141LfvsmyPyzNovgQhsxnZFEW98aEh
	 bMB2sLx7L28AvACq4WURD472zqeOxOHxwuhtzJhwYV7F3TI//7zVMvUhMsorL7Z7XH0gm
	 zJEDuuPKAl49qTr3KpOxkwzMJS8kMosh7PvopfcIji8j8FnPfFqpEvp5d5ONPO5miriAk
	 yec8X1Vt1HhTFpu3cdZx2a/m2EfRJ108NGHNKxOMQr6W9dYuOplTmJCwo7DP95HzvoBjr
	 /2ETAgyuVvXPBZUrHt6d6ugyCHvqLGGSAwcdVC589oz0PI/8yGsSkREWcbJZQaopAKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=HcQSu75Aa3iXYSanJ0WNEsqeRopITwhMEu2a1CGiHzc=;
	b=eHxufwbIALHtKNjy2zNrkI56q+oyS/oZqdqf7vxEnThFM5PGK+7ejMl8ZWMccrvpEjuP
	 Qmd40kf94f8xT+5VKdOVlWIwu623do6wFQSHMw5Jf0x7P8yTsafXUw7jFQvejIEuyG5FX
	 yRHQ4OqgVECjABOSc55TIOP6ISVABhNoTa8pFDyYStvye947V1vGK21YIChQquF2gM9tV
	 BizEnFh+3XOSydU8TfaQXeVT4DcsGUnuM4uJh406Hr3jyLIpGa33BzPrqSBXUtF5Eumxm
	 R3nq7YCQXk4IJXWQgl+gSbHerhtpCIurK0ixXHuoY2RjXsPjN/p9JjLuZPkkJpHJPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sj87dEwh;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5703A606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 22:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5703A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sj87dEwh
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4fb5d96b3so22305827b3.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 14:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796423684; x=1797028484; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcQSu75Aa3iXYSanJ0WNEsqeRopITwhMEu2a1CGiHzc=;
        b=sj87dEwhGfEMRShRFJHg0MLX+8o6ZueAxoBhqj2F8XMHb+hIcmNEUO0mdZScp89gUb
         1dn02H5DdxKAu3gww9SMljHJcf+XalMG3b7jc+mnJZtszryfjgvbRSjSTdE49sf+4p+v
         QUCkRZD0xagI95VHgQFAi2kwLKDbyoW60ELheGe93OI2miLIEWG9qf20pHITyyEHN692
         OokVNRkO90GwGTSnsznuSKAQJlrTF+3WA3XjH28kKOP8AofVaqbFf0oFIaigwa9TkT5n
         /2tLFzhl14IQhi1jpLr+bEFAOTuFZ1UsgZk4GbWosMoonRXVbb6a1oJXY9SnFknGbGIC
         cuPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423684; x=1797028484;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HcQSu75Aa3iXYSanJ0WNEsqeRopITwhMEu2a1CGiHzc=;
        b=x02mQdtdKOuIOurBJ1EtenwnFonjsF6CJ7fBrceYP3LqD4tpvE+LQMYMNIy2vl1rHL
         mrWLkEuDuA9RNEWCo768AEw2skI92UedCuUywQkKbc+St+I1v0koJpuVwohbZM5oJw9T
         pRFfr0bTvSvFU7UwLbOxbabeok9Exfgw8Ie9kLhyn7l34rCxhAByxeixK1E4gZid0EG1
         3cW6l1hqXA+tFjJWqV4BfbzLFEkDdinZDaxwXy7ZUy+4ceFy/UP5xeRURto3UMAVfAlX
         ENcBTlGXLdM24su6QAIFB+R5xc9mj2AgfKN9pBwqp+qItRli+NMdxiCbYW3ojpXTXFwT
         W3jQ==
X-Gm-Message-State: AB4q+uGce0hU7Xrb+BYr+7VAZSnd+t3c9r60tEOjU+Kgvao/k3Kh3MxR
	FINp3NciWJ/hdJXynLkHzSRrmYvby0HvUjqz8cDBbTuSNbvwkttpdajm7XELaYrPQUI=
X-Gm-Gg: AZFdTZdgvCAmmhbYcXKxPUVmGClaTxXbz8KDR91dfXErIWjwEbm1sRvOe9au2K7Vxwq
	xEySXyY2Wi8UP1gWIpTZXlKK/2ib5KxyWIKFHgoCRuQVx7jk80SVIeOaYzWuhgbnpGnwLwtlVJQ
	/oPm6LCvlPhEU2KcVW3+dGFcAPjWDbmzgGekhUEYj9GMaEKR/i9AHkJPfSsSUwJmVxw/iNExRr/
	FZRrjlwhcc5I9xtMxbl80d6d913hvoxHeTo7oOfYIUXbjq8UPJqLEM6sqEwQqGdKOmcsMeEtpDd
	lk7+sC+TeLkxhBHRKJYa+o/viUD7Aai2UJmx/Yq4kc+LIqs31deQaNnqIrYL7/KheKuo4evbHlQ
	r5hdQLxkxtC3b+uIGFcYkN/tCMntz0nYtiH7KkW72hr4KDv0vBn8ZLW+wS3eKgCj3Mwkn+2xpH1
	CEs5zBVpjYtXu6oN3LhqEcO/r8AA85FZsuanFOumf68hlK5OybW7/kkY/PpYSiouao3W/RxjXy5
	5TKpSgHvEMJYxV82fu9LrsmWzH51kd1bbxemtG5eap86WhVaOGilVxpuhp1nODOF7rKP35ULmeZ
	FnjYcnwoUKRtEAAE2ho+vKRKTpG7EM6K9VawgjJItdmjeLmhTIYRDTYmdPR3HvkUa9VI8l7EC3Z
	4K+yO1z2CMcYaw3582xMWKKp03s2npHVNC5xybvlvAPgfsu15JzaENCPYof+CUG7+b2s9CahzWW
	4oozPnt3oaP9014HNKoCI=
X-Received: by 2002:a05:690c:f83:b0:8b0:a30a:7f31 with SMTP id 00721157ae682-8b660dd867bmr19263467b3.29.1796423684296;
        Fri, 04 Dec 2026 14:34:44 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:d9f4:eaa9:479c:5d66? ([2600:1700:6476:1430:d9f4:eaa9:479c:5d66])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm15571987b3.0.2026.12.04.14.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:34:43 -0800 (PST)
Message-ID: <3e4cc0d3b1a8bf9288fc1ec8218ac67ce69c1f64.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfs: clamp catalog key name lengths during comparison
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 14:34:42 -0800
In-Reply-To: <179636379461.1106205.15423253231491526241@skku.edu>
References: <179636379461.1106205.15423253231491526241@skku.edu>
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

On Fri, 2026-12-04 at 15:35 +0900, Kyuwon Cho wrote:
> The catalog key comparison trusts the embedded Pascal string lengths.
> A corrupt length can make hfs_strcmp() read beyond the fixed-size
> name
> arrays, including on paths that copy keys through
> hfs_bnode_read_key()
> without calling hfs_brec_keylen().
>=20
> Clamp both operands at the format's HFS_NAMELEN limit at the
> comparison
> boundary. This also preserves valid fixed-size catalog index keys,
> whose
> outer key length does not describe the embedded name length exactly.

Thanks a lot for the quick v2.

Could you please confirm that the reproducer doesn't trigger the KASAN
report anymore with v2 applied?

Also, I think the KASAN trace from v1 is worth keeping in the commit
message, because it helps people searching for the same crash to find
the fix.

The bug goes back to the initial import (Fixes: 1da177e4c3f4), and the
fix is small and self-contained, so a Cc: stable@vger.kernel.org makes
sense.

>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Replace the record-size equality check with Viacheslav Dubeyko's
> =C2=A0 suggested comparison-boundary fix.
> - Clamp both embedded name lengths to HFS_NAMELEN, covering keys read
> =C2=A0 through hfs_bnode_read_key() while preserving fixed-size index
> keys.
>=20
> v1:
> https://lore.kernel.org/all/179619831256.1663618.8521911735854986516@skku=
.edu/
>=20
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>=20
> Tested with a multi-leaf catalog created by hformat; mounting,
> listing,
> and looking up files continue to work.
>=20
> The reproducer is attached to my reply in the v1 thread.
>=20
> =C2=A0fs/hfs/catalog.c | 7 +++++--
> =C2=A01 file changed, 5 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
> index 76924783b136..ef9787d92f5d 100644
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
> @@ -178,8 +179,10 @@ int hfs_cat_keycmp(const btree_key *key1, const
> btree_key *key2)
> =C2=A0	if (k1p !=3D k2p)
> =C2=A0		return be32_to_cpu(k1p) < be32_to_cpu(k2p) ? -1 : 1;
> =C2=A0
> -	return hfs_strcmp(key1->cat.CName.name, key1->cat.CName.len,
> -			=C2=A0 key2->cat.CName.name, key2-
> >cat.CName.len);
> +	len1 =3D min_t(unsigned int, key1->cat.CName.len,
> HFS_NAMELEN);
> +	len2 =3D min_t(unsigned int, key2->cat.CName.len,
> HFS_NAMELEN);

min_t(unsigned int, ...) is fine; plain min() would also work with
today's type checks.

I am guessing... We know here that Catalog file record is corrupted.
Should we inform about corruption and recommend to run FSCK tool?

Thanks,
Slava.

> +	return hfs_strcmp(key1->cat.CName.name, len1,
> +			=C2=A0 key2->cat.CName.name, len2);
> =C2=A0}
> =C2=A0
> =C2=A0static int hfs_cat_validate_found_cnid(struct hfs_find_data *fd, u3=
2
> cnid)
