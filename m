Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883214;
	b=r0q83grLTaaZy4vr7UWJ/0NuPaJy+9YFBrTKoRWbisB5/DkGxUhNztuZjk25Ni9uX1n8
	 begXXcinhtaYqYaJYUrGhOCHLD8ODpnH9Dpg+m+PYpXY2yNZbFjXmd2RPeNPxtn1AClSr
	 Z0t3IW5mC8x92AVRsHsrnOzON686ZiomtoSJcqhFL1RRKuhcaWChAXOzzq7rGbAn4FwHw
	 Ro493N7Llz9m1xVkNQzIJBkHwJuIwZJM26jRAoeKRd4vMY0vZp7+qbzUllpJ5SDJ+grbG
	 xBPx5rdOfyhJJjRc07gtaJy8TXXfVbbpsYYvyBwwlxDELaX213iTiXenlJ+WQ28bqew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=PtuyMwuCOr9CtiTHrh62s0gLp3VG3pl5GPwNdTBj3RM=;
	b=aGhNEJJm0jPhqRYme2hxv7zQ8QUMepmAZmDOhfxVctBQWR3widTo8P2gmgVJvHI4hNHa
	 RLvAXbzmqzbX+QAjqc+qOZrYSCxucoMJuipv8CnndFkln3HYHac+KtVxAzzluMiDpZ4Xy
	 tX/6l0RqeOOQQPIybAIkBqyvqXcOYHEKVczPLFlM7Yg9BKD58NrO4aILgCw21W20z1RZH
	 rpJ2GV/ifhgY2EDgMbkcrpJpJGmO2gFu62iZmVTrtkXB4XpqgAlcJuFXiUVB6NvYHjWDP
	 cR1UFcDaZUI9h8Gdt1Y1ajSqolp27XMacbwEkGAhAinh3oeweyXvFr3pGTjNEv1HHwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i366mNdo;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EF8606A333
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 20:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40EF8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i366mNdo
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b5f67966adso728767b3.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 12:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797883212; x=1798488012; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PtuyMwuCOr9CtiTHrh62s0gLp3VG3pl5GPwNdTBj3RM=;
        b=i366mNdoyjCH2ldGctkQIjLYeHx4EGBpZRNY8cVJvBDbC3kIvA9O8hqzAuWGryYtUF
         Tpd0rmr06VPctn4xN88Xd569TMYtwEuaAvz8GV68jvrxFYfH4UDrRcZhpOtnUK5AXD3q
         QR9yYCHDgP2OAfXatxyumAO6itvRLlFMIRVFttkhSLDU54p9bq/64PSICXfOGAcoHCzv
         TAmJgxBZHXo7O/CIKnCn60TwkFErmmHXO17uipz8Gv+247nY63o0I8uDZsVJYGL3Vk6e
         1VhT25OI1LvGFHTM5Kxrb18C8X/DhXzyPK3Tt8o5lrvWj0+8OwWhr+8Jj/DpnrKTGTpf
         H9AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883212; x=1798488012;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PtuyMwuCOr9CtiTHrh62s0gLp3VG3pl5GPwNdTBj3RM=;
        b=taDoEunjoTQTj9JfHFA9V1PFvG9+TS0I7gq2DOnxScago4LCMvGBu/lHePPwFK6SsD
         xOWl8jmOcX7uG6tng2ZvhcgTPZQ5ju8fNd6bilaJbKn0IDD1mJoY+i14Cr5DvaM2D5zN
         K+dnNPdF7ROU2k/RNbtLgaOPO+QImWCZ74xbl1O0wuVwsi9bVMv/km68QsPnwUM/riDC
         og+mrjRP7WBkgn7tSeZNUA4v4EjoK1ZpVDVJSaB7VrLuohxaV4OGC/KWVztxxOITvvAE
         5LRpAQ8zyxDn4Dd/RXu3HMOTM2JJSweVWmRElj0owEHELAfGjHj5MZ+xyJ/tKeIh3S2J
         7pqA==
X-Gm-Message-State: AB4q+uGTIs1FC6dmQbtLlQy5rQr+j/5ge0yo4JjNEdxWjYeOsmRLSMD9
	7uOO01EgDvIOnR6RfEbxMwd2/p9YC7aD5StKxLn7DN+KhIQ8KQYjVpn/JMjhOPBlMhU=
X-Gm-Gg: AZFdTZdUlu5sNV7IVI6XDsaweMYzcyUuAGiTYANs94SEmhntwjmwp2iT61ijXu22aqT
	lf1akk0mXqszAcNPbaJZzUgo77SiNyvVTgFaSe2S+JuyZ9TIirV/+eTETBZYNjmIC0G1F7hdh71
	po3kCbsdu1IJnqpnxH+YZnrGVn0TFuEIxXLk1XyX+J1CM6VDeS/6ZSoGTpZgL11fXMICfgVovKL
	WwrhkHVx7A00kY+n1iYAsj6vofHElUzTD9iq0ql4qSs5CFsigOMkl9q+37MDZix1FI3qK70cV3t
	XhTOvEa/ZXJ0lTSfGFgFCaeNdsigQ4gvKQYb+ylT3/CaE00fnN8JnVlY1y9SLyjJfAp3ICd8pV6
	JKhG1Zxbvm3W+HrtYq++wZz7by1lmcbZSglhPqZroVwtCMdM1wQhTmNhh2bV4ZZam0y0307cuGC
	vJA9NKtGGHZ40hP6Du9CKwPCR0cLCtROgEfKkaJZGh576U/2ZoXNMXDweTvqXjmDu+FQSE/dVr+
	J3yWhyqkO6iNepD2Um314o49MYMTo9oImC9qhLZKDOm8ipInYZzmVYUH62uw6K6Nqddi5iLhtd2
	zns0rX7mH/ZNrjznIclPIJ1DXVMbmrHw74YJSBLAwewa5bXk+flOWznlUXwWB4RpZy++E6iEgff
	2DU7aF3dbTt5ZlzhRk77Rcg2S8ewTyS9Rb9PXMn3RT2ZTn0x+uZ4qGjScXFd6MZg9UIr9UfjcSp
	ww8xSxXim2M5Z7eFMEa5E3aa1TjWbUylQbjaOsRAyU
X-Received: by 2002:a05:690c:d8f:b0:8b4:dfc2:bea3 with SMTP id 00721157ae682-8b8e33d7865mr34488377b3.50.1797883211831;
        Mon, 21 Dec 2026 12:00:11 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:e99b:805b:5723:19ae? ([2600:1700:6476:1430:e99b:805b:5723:19ae])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed63b0sm37894757b3.31.2026.12.21.12.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:00:11 -0800 (PST)
Message-ID: <40076d0f148af560676e6b76399de787ad9bb34b.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfs: check parent lookup and __hfs_brec_find() after
 split
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>, 
	glaubitz@physik.fu-berlin.de, frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org
Date: Mon, 21 Dec 2026 12:00:10 -0800
In-Reply-To: <20261220184803.41099-1-davemadmaxxx@gmail.com>
References: <20261220184803.41099-1-davemadmaxxx@gmail.com>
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

On Sun, 2026-12-20 at 18:48 +0000, David Maximiliano Hermitte wrote:
> After a B-tree node split, both hfs_brec_insert() and
> hfs_brec_update_parent() look up the parent node with
> hfs_bnode_find(tree, new_node->parent) without checking IS_ERR(), and
> then ignore the return value of __hfs_brec_find().
>=20
> new_node->parent was recorded when hfs_brec_find() descended through
> the parent node, or is the new root created by
> hfs_btree_inc_height().
> Because hfs_release_folio() frees unreferenced B-tree nodes, reading
> the parent node again can fail with -ENOMEM, or with -EIO on an I/O
> error or a node that fails validation in hfs_bnode_find(). Without an
> IS_ERR() check, the error pointer is dereferenced in
> __hfs_brec_find()
> and hfs_bnode_put().
>=20
> In addition, if the parent node contains a record with an invalid
> key,
> __hfs_brec_find() returns -EINVAL before updating fd->record, leaving
> fd->record at the previous child search position and inserting the
> new
> index record at the wrong position in the parent.
>=20
> Check IS_ERR() on the parent lookup and check __hfs_brec_find() for
> errors other than -ENOENT (the normal case when there is no exact
> match) in both hfs_brec_insert() and hfs_brec_update_parent(),
> releasing new_node (and the parent bnode in
> hfs_brec_update_parent()),
> keeping fd->bnode valid for callers passing it to hfs_find_exit(),
> and
> propagating the error code.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> ---
> Changes in v2:
> - Rebased onto the current hfs tree (vdubeyko/hfs for-next,
> 2c73838e66db).
> - Dropped the hfsplus patch (already fixed by Kyuwon Cho's commit
> =C2=A0 9e654f83bfa3).
> - Checked __hfs_brec_find() return value (res && res !=3D -ENOENT) in
> both
> =C2=A0 hfs_brec_insert() and hfs_brec_update_parent().
> - Updated the commit message to accurately describe new_node->parent
> =C2=A0 origin and node eviction via hfs_release_folio().
> - Added Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2") tag.
> - Kept fd->bnode valid on parent lookup failure in hfs_brec_insert()
> by
> =C2=A0 storing the lookup result in a local parent pointer before
> releasing
> =C2=A0 fd->bnode.
>=20
> =C2=A0fs/hfs/brec.c | 31 +++++++++++++++++++++++++++----
> =C2=A01 file changed, 27 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> index b8d6820..8ef270f 100644
> --- a/fs/hfs/brec.c
> +++ b/fs/hfs/brec.c
> @@ -150,6 +150,8 @@ skip:
> =C2=A0	}
> =C2=A0
> =C2=A0	if (new_node) {
> +		struct hfs_bnode *parent;
> +
> =C2=A0		/* get index key */
> =C2=A0		res =3D hfs_bnode_read_key(new_node, fd->search_key,
> =C2=A0					 HFS_BNODE_FIRST_REC_OFF,
> @@ -159,19 +161,28 @@ skip:
> =C2=A0			return res;
> =C2=A0		}
> =C2=A0
> -		hfs_bnode_put(fd->bnode);
> =C2=A0		if (!new_node->parent) {
> =C2=A0			hfs_btree_inc_height(tree);
> =C2=A0			new_node->parent =3D tree->root;
> =C2=A0		}
> -		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> +		parent =3D hfs_bnode_find(tree, new_node->parent);
> +		if (IS_ERR(parent)) {
> +			hfs_bnode_put(new_node);
> +			return PTR_ERR(parent);
> +		}
> +		hfs_bnode_put(fd->bnode);
> +		fd->bnode =3D parent;
> =C2=A0
> =C2=A0		/* create index data entry */
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0		entry =3D &cnid;
> =C2=A0		entry_len =3D sizeof(cnid);
> =C2=A0
> -		__hfs_brec_find(fd->bnode, fd);
> +		res =3D __hfs_brec_find(fd->bnode, fd);
> +		if (res && res !=3D -ENOENT) {
> +			hfs_bnode_put(new_node);
> +			return res;
> +		}
> =C2=A0
> =C2=A0		hfs_bnode_put(new_node);
> =C2=A0		new_node =3D NULL;
> @@ -482,9 +493,21 @@ skip:
> =C2=A0			new_node->parent =3D tree->root;
> =C2=A0		}
> =C2=A0		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> +		if (IS_ERR(fd->bnode)) {
> +			res =3D PTR_ERR(fd->bnode);
> +			hfs_bnode_put(new_node);
> +			fd->bnode =3D node;
> +			return res;
> +		}
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0
> -		__hfs_brec_find(fd->bnode, fd);
> +		res =3D __hfs_brec_find(fd->bnode, fd);
> +		if (res && res !=3D -ENOENT) {
> +			hfs_bnode_put(fd->bnode);
> +			hfs_bnode_put(new_node);
> +			fd->bnode =3D node;
> +			return res;
> +		}
> =C2=A0		hfs_brec_insert(fd, &cnid, sizeof(cnid));
> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		hfs_bnode_put(new_node);

Looks good.

Two things remain that this patch doesn't cover, and that could go into
a follow-up patch:

- hfs_brec_insert() still ignores the result of
  hfs_brec_update_parent() in both places where it calls it,
  so the errors returned there don't reach the caller yet.
  HFS+ checks it.
- At the start of hfs_brec_update_parent(), the result of
  __hfs_brec_find() is still ignored, and the parent node isn't
  put when fd->record < 0.

xfstests -g quick on HFS shows no new failures: the same 11 tests
failed as in the baseline, and there are no new KASAN or lockdep
reports.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
