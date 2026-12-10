Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940621;
	b=Zae/72YoSzzU1VRaosXvGEAvPeouFj1h/RARPKjJX12AUOh7AHLbDXpth1tejS5Jkanw
	 6IZdRp7Tww4o17MeHK7ysC3je9DIdvijLzCem2UJx1eDbWfGUZggrAdGcbfgSOmjHM4N8
	 E8jIHOBy1IynGxXrNzR8Lco8lVNqF2bE/O46r3Vnkd5h/kstxAY6gQgzBmRnO3bW4FpAv
	 w11rRW27027L3JkFuUAcQyFTV5IvrpWQtG7hkaSizK0hHVb+da50ZERnJW0Q9+kOMsZIp
	 wuwi5IBCBPQb6uoM4HENPdU4CkordYUgNzdGiGn9lkw0DXoGQVL1N/ITgwC6LoJl1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=KdWo5YzTkRhN9ZtEm6+E62M0XRGZid6LMxS7JKU5c8I=;
	b=Bu6FymX7c9xTqGVUR/pweJdz+mcmMHqjV9xFgvvfYdAOytHFNCzyaiR8t6ljzNllHYbZ
	 L7kCNr21dfieM5kXSRvG+7c5AD/KOp6on5DBj3KIKtYVC3QYcQkwRO7lqVj//irNE7Guf
	 4XrQQpcpvMrhPmZyNacd0At2+B5DjZahWMThsCCBau8Q+qyecAw2xzSc3ztw/x/gLwNOy
	 VNms2cyyRljMWos3gA9I9ey3FNr/hdjPKR2gukBthprKa2v8f/BRW9nvgtOfYiujppXi/
	 ADbpbac1GIivgq642UygaII8VrNIL4NoDszA3+b39qyDBD7ZWxXosTmSueGkw2yThWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G3BBF8BP;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D1F606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 22:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G3BBF8BP
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b32daac9d7so313707b3.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796940620; x=1797545420; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdWo5YzTkRhN9ZtEm6+E62M0XRGZid6LMxS7JKU5c8I=;
        b=G3BBF8BPjv34MXEc5daKhQqVKg3YU1PUOVd0ay5XLvUvswl7hGMkjreQQ9LScAU3sh
         WdJFdY1lnTbGWS3ZYvVcHSm19Er/v7XKyck+FvrSrPMq/bg3ajAhWxtSiqA/vSmmpqcM
         PRcgElrgZz8Irozxf76vk4nW38Q58ztXYzwAon+v9maTT0f6u1AhVVHNDuGnHKxSZ5KC
         dZfYXw8JwCg2muaoeB9hByDKF5eia66KfPgBlxau6oj1JkNERqXDwfsbqaOhwCBMN9Wg
         vMI4yDSyxngtQLq98/37WsSGgAWxvvgp5mID5JeXuoR5NQGiasqtrhv4yfjB/2AQmeEN
         aQJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796940620; x=1797545420;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KdWo5YzTkRhN9ZtEm6+E62M0XRGZid6LMxS7JKU5c8I=;
        b=VXBXCmxzerd5II+F8CIjRM12tW359ADrB+Q1bM6ziCauYM+EvbqB48iG+MQVuDdPcz
         S6pRu+AQ2XsDGabFRir2hzHB9x6ZsLZ54ahyJf0KOHxzruhExMkHeLRC+dO4V6NnQltT
         RlwDq8jCamIJNw8GN5iz22oopc8BXlmB8yPG/zoHBzCDpRlBaHc4psBSPN3rRwCtQPDW
         hS3rrw810dwWF64aMo0d2ZcDB1IvFCTw5FOQdO7veLCyz9jCnPyCoDgdUFtqcInbM0Xo
         4lqECK9hijdhtWns7nX3OfFDfdhzgOpbizan8HNekYNfemL4wzr0sWX06YLy6hT3PDl+
         hLKw==
X-Forwarded-Encrypted: i=1; AL+hErF6kHXf8V+q+eETwyaIC6HbggV7IwYck5sAfxQWvE7Z+FLshiW6qeKYe4KrwNZAJCR3dD1I/H5ZwXZhL+S8@vger.kernel.org
X-Gm-Message-State: APuU4Z9z0hyyl+ee1p2Zcj48zOJ1ohPBAAii7WjD30I6oFPckmBAXSKW
	rhC6/i5DWX4MqUIIhILJQog2CZPazHvXCvU5vunNunYBiCCNXek7mFjbRLMLhHqXsPs=
X-Gm-Gg: AZFdTZfRylxm6LQX+x3xC75m7pkiYlHjlWgj9SqYLkCNxJ48BpSZDflGy/MxU2KPoDc
	3P+8TraTM/ealbS4faDjmqNrfULOAofQvoTB4g9rNHnOPs7wyvd1hzUHSAjajoPBdPmFKUzIZ1s
	9/V/B7NbYtmGGG2uiDLI2LFBQpS/8dzmS1QV9Tih/jiBAcpUOf8cW0CUXxZwH+w+AY5gXf5Za3h
	WafWwD0cp3rYozn151rTxvt35YJEtiyQh0nUUv5cSwmmPYMR2wEHivpapZFWlgQsLg6T7K7pZnV
	NsqZkZ0UwtaApCgP5jTUJH0AevNiE2K5Qy1NxquGYglP2iLj492MNQNlWKY4Nw9CIdv8yKH0xeD
	SJhCXWPpgsaIXebFMxsFwTt10FNFYOqwvUS6M4+T4I5bZBHJeR69vlAM8DT+koXpLf/g/SkolMj
	IIE8UtIBgaV2LbmCrzK6IDWw79Gk0LxbwF5wEdtbJ5kmdalj8GGI4wusQILdMg8yVMz/lYlhxiG
	tiu0No1GgbcPu1uoVoOu8gJm2VJMIbIV1LTF8gYv844dtsOugEDCRKw4agn3SRUCtmIf0+FpnTF
	l4cBleU1fHzoKehK0P2wdL7G0pAKrXjzH+R4xfmly+OrwvUC6XIYDyDwyr8m4Xc5UrzEhgQE1kO
	UrVXAH78EvVlhuTH5k/Z0INSzXfAc70WslGveAoID0d//IEsbQYgNiHmuCivQkCAgVpdrbgYtu4
	EOxzSfIuw6ZJTCXtCVcN3F
X-Received: by 2002:a05:690c:d94:b0:8b3:4729:aa00 with SMTP id 00721157ae682-8b7608ba181mr1165857b3.18.1796940619586;
        Thu, 10 Dec 2026 14:10:19 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:83bb:3d9c:7968:6970? ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb683bcsm1978207b3.7.2026.12.10.14.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:10:18 -0800 (PST)
Message-ID: <7f6a326a84a3199aeaa912788e45007ad106480f.camel@dubeyko.com>
Subject: Re: [PATCH v5 1/2] hfsplus: check the parent lookup after a node
 split
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 14:10:17 -0800
In-Reply-To: <a349245bf886fed7e587c5117ce3b390b683560a.1796890047.git.kyuwon.cho@skku.edu>
References: <cover.1796890047.git.kyuwon.cho@skku.edu>
	 <a349245bf886fed7e587c5117ce3b390b683560a.1796890047.git.kyuwon.cho@skku.edu>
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

On Thu, 2026-12-10 at 17:08 +0900, Kyuwon Cho wrote:
> hfs_brec_insert() and hfs_brec_update_parent() look up the parent of
> a
> newly split node with hfs_bnode_find() and pass the result to
> __hfs_brec_find() without checking it for an error pointer.
>=20
> Return the error instead, and leave fd->bnode on a node the caller
> holds: hfs_brec_insert() puts the old node only after the lookup
> succeeded, and hfs_brec_update_parent() resets fd->bnode to the node
> it
> holds, as on its other exits.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> =C2=A0fs/hfsplus/brec.c | 17 +++++++++++++++--
> =C2=A01 file changed, 15 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> index c56ca7a852b1..a6d890a6399e 100644
> --- a/fs/hfsplus/brec.c
> +++ b/fs/hfsplus/brec.c
> @@ -154,12 +154,19 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (new_node) {
> -		hfs_bnode_put(fd->bnode);
> +		struct hfs_bnode *parent;
> +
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
> @@ -466,6 +473,12 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			new_node->parent =3D tree->root;
> =C2=A0		}
> =C2=A0		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> +		if (IS_ERR(fd->bnode)) {
> +			res =3D PTR_ERR(fd->bnode);
> +			hfs_bnode_put(new_node);
> +			fd->bnode =3D node;
> +			return res;
> +		}
> =C2=A0		/* create index key and entry */
> =C2=A0		hfs_bnode_read_key(new_node, fd->search_key,
> =C2=A0				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);

Looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
