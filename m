Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295500;
	b=Bgn3HalFWfLt4LH+TidgwQ37Um0pnAg8ASuXl2EsQfLhvGFABf5bcUXfBmh0iaPSdm7C
	 bgx51ryIiUtdPrV00huddPwVLev6gEZ7FDV2fTWHmHN8UQsLxbmVQw7KMtiJXVNrkQiA6
	 RlJFuvCVwPcbxiyDQEsLapFATPyZACYH1JZ4a4Inv28CI77lEMCvonM7s+S2zN2rq7xjV
	 2uVicWILRjXv4+Boge/0mX2HFo6U1ksqAhjr7tQgsLZMYvU7VSILFF1GhIx92JtonAlRz
	 0LZJxiB+awo50S3FfM4doj5ySY5s1nnSIZ3Eiz+gHJGojpycZvgE8vwldNsepqM6u8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=JmQlfq21uBbz4iDG/5FJxhU6fpmdXCZScPi4LqzjZKU=;
	b=hJpYTPdmUtsNyEqaupdvjoi/SZZQ99tlhE0klaENfZWXNUysQqMgvd4eQnU01Y0z/Ylz
	 UtNV4PnD9PzP/ArkfMWpRUnbwQQpNPi2UjamwnUKitgEVrwvyFmxZh4H6D3dFlj7UWX7e
	 U4qUi17L7c4leafS5gX1kcCG10cqgdP/8xHUcKXAP/J9mD4vEGIm9o/Z6FFhkw2PAj04H
	 /e2Q2xXLERQ+eyCkzFOTpUHAYs2dVjMTAfMEjUv0J7pISRUc1zL21lf3ZDghoXlc0V9Rb
	 uHUQOTdcY64XDWrwLxH+JDTZ0lLeVZsgeMkkpNSRbGw7WHO5ZZszNEfeZyy9gHRkdEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tl4A2Yfr;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8881F606A31F
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8881F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tl4A2Yfr
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db23d8892so255576d50.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 16:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797295498; x=1797900298; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmQlfq21uBbz4iDG/5FJxhU6fpmdXCZScPi4LqzjZKU=;
        b=Tl4A2YfrPFprcsDWKfgkt9QUABOON2acZD+zsPuymPXasdL59+T+gZ66vySAhVEHhn
         Jp7eCrlJgzuaXdW7Qk08CACV08cBWShS4MKrmlAkhJMRdqU9qXrDo2p6sAOd2s3HocVw
         u4pag/IL3nt1i++sPvKKuUFp4eUhU1w2sjw9h1yvZSJ9GDqmk9pQtFpcLplk6x5veXei
         PbnLPrZnPPdnJxWzfsT0A64OP5OeubqJSesk9D4MGjwAKXClV09au4zylBoLPI61v8u0
         EkW8axFSIl1W73E58s/sO8d9sWzZh1uQvXOpwxLEvPEkFN8/nK3qEC+YKtfOqf4UDO55
         2hhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295498; x=1797900298;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JmQlfq21uBbz4iDG/5FJxhU6fpmdXCZScPi4LqzjZKU=;
        b=C9FSIkVK6HGcBbuHUXbu18uYggNKuW63jJg3jKX83AmWFHsPyFIi+zyu6L5/raIH19
         kf24AeibELuKBrLlu9yDJ0CEyfq3KZJtDefshrEGOn0gmavgoU3khCVKjUwUAf8vSEOO
         qGDuPzDUoL9Fl+raxrvT1Z8q9ymzc7UtMQPmvIdHnypiw41YmUzGfBJARQjWu/IuMC99
         9bp/7oythSiFmNTc3PGw9Cb7n/kR47bnS3n92qmHMgcI0IvWjmvtgFbxfNB80c6d0yPe
         fxqYdVGKexQimVxCLdqX9E3EL4Jss1v7ljqfXSs5OeBVxlGQ6MefqK0/hf8oPpIBVe/B
         KoFQ==
X-Forwarded-Encrypted: i=1; AL+hErHGnJwdQssPdgobbq7As0THBYJ823e3oxx3qG0s0AuzVJgvCJtjc1uQYz01KFpoTCZ3N7yMlm4NRQQldXtv@vger.kernel.org
X-Gm-Message-State: APuU4Z/oAOqI64+WusC9KBD1aOJS3h9sZC3gX9iG153CLPtc1r03qF2d
	pro96okabUlceetvvycQkPJj5rad7GMI0+QvXwQQGbBHQukHnaTOwHmn7e8XvK5Dyqk=
X-Gm-Gg: AZFdTZck3NPSqP6UlkNkD+gKbQ+BbOtLs3KHM5DTqtEKRb2t/uvlMaWTbeRD4bH0TOa
	aMqTQ/8iA2nbbTmXYdjnWm8Z1cDlPghnVgMSldmDgYEljvNYCtNmwuRDb1zEe2NeQFmpaeuQwg+
	71KarXKJbIXVmEv73uP1y4dRKBEdBqClwrkeT8FqYzqMJFyN1peLRaLMz/EBUntGrnDOKzKqnrD
	+eT4OU7fy9dQz2NRGUr9FMe5qz3uaBBaEdae1rqqjv40oz1jj8aFo+PsUzlIen7k+7bPPWnLrEJ
	qPuZVDhtugEfDBJhkf9BJMYimxjIaY/waJcSn8OMWICxLbjD64l1T56rn+ay9PhPiMI0Radj6LV
	dzq/NbGrFNkPdb11TJjlv3M5mGrLuQyNML6XP8Ewhrx44w600Y8krdDi3qoyqbKATeS5KhYepR3
	Xp6l/ddBtqJfJ6Zgw7NjcbOs0nTTPUdzEOuB/0OAYam7IVo9/T0diUebnD7PsaXJts2j0QTLMYY
	NMF5MZM7XMmT6xJUyjtVN2Lof3MQ0aIRBeXN2WIAefiObR2y42D06cuyiyxMxq2Qc3jU/rlXHif
	ZnWYTbUVLB0R6L644WY2Sadux/Lv2B58ihQjwTi2il02oYU6ossb7lfyUVyGpmj7xGUN165XRjV
	FHfQPIardv///7s4xCS0m5EfxiA9acaxT2K/xfHPCdQMDOblcSfOAjeDaeUVJAOkjlvmtsFq8yf
	hZpmb3CXEZ2Yjsb4OiIoI=
X-Received: by 2002:a05:690e:dcd:b0:67d:e4c3:d850 with SMTP id 956f58d0204a3-68093d4b7bamr249540d50.80.1797295498114;
        Mon, 14 Dec 2026 16:44:58 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bfed:7aa0:59e3:d6a4? ([2600:1700:6476:1430:bfed:7aa0:59e3:d6a4])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361c96sm133539d50.7.2026.12.14.16.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:44:57 -0800 (PST)
Message-ID: <b734a5156521d43b6c81ebb84431e5e9240892ad.camel@dubeyko.com>
Subject: Re: [PATCH v6 2/2] hfsplus: validate attribute key name length on
 every read path
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 16:44:55 -0800
In-Reply-To: <7b2480dbb5d856ca8e66420d4ab2c252da8cc501.1796980840.git.kyuwon.cho@skku.edu>
References: <cover.1796980840.git.kyuwon.cho@skku.edu>
	 <7b2480dbb5d856ca8e66420d4ab2c252da8cc501.1796980840.git.kyuwon.cho@skku.edu>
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

On Sat, 2026-12-12 at 06:12 +0900, Kyuwon Cho wrote:
> Attribute keys carry an outer key length and an embedded Unicode name
> length. hfsplus_attr_bin_cmp_key() trusts the embedded length, so an
> inconsistent key can make it read beyond the key buffer.
>=20
> Have hfs_brec_keylen() check a key by the tree it belongs to: an
> attribute key must fit in its record and have exactly the size its
> name
> length gives; catalog and extents keys get the same checks in
> hfs_brec_keylen() as before. Build hfs_bnode_read_key() on
> hfs_brec_keylen(), pass it the record index and make it return -EIO
> for
> an invalid key. Return that error from hfs_brec_insert() and
> hfs_brec_update_parent(), releasing the nodes they hold, so that an
> invalid key is not turned into a B-tree update with a zeroed key.
>=20
> This makes hfs_bnode_read_key() stricter for catalog and extents keys
> too: the record must lie within the node and its key must pass the
> checks of hfs_brec_keylen(), and a key that fails them is an error
> instead of a zeroed key. The largest key it accepts does not change,
> since every caller's key buffer holds exactly the largest key of the
> tree.
>=20
> Name the values these checks use: HFSPLUS_KEY_LEN_SIZE for the
> key_len
> field, which key_len does not count, hfs_btree_key_capacity() for the
> largest key of a tree, which hfs_find_init() now also uses for the
> key
> buffer size, and HFS_BNODE_FIRST_REC for the first record of a node.
>=20
> hfs_brec_insert() reads the old first key of a node only to find the
> node's entry in its parent. Do that only for a node that has a
> parent:
> the root has no parent entry, and after the first insert into an
> empty
> tree there is no old first key to read.
>=20
> Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by
> records in attributes tree")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> =C2=A0fs/hfsplus/bfind.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0=C2=A0 9 +-
> =C2=A0fs/hfsplus/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 30 +++---
> =C2=A0fs/hfsplus/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 181 ++++++++++++++++++++++++++---------
> --
> =C2=A0fs/hfsplus/hfsplus_fs.h=C2=A0=C2=A0=C2=A0 |=C2=A0 13 ++-
> =C2=A0include/linux/hfs_common.h |=C2=A0=C2=A0 3 +
> =C2=A05 files changed, 159 insertions(+), 77 deletions(-)
>=20
> diff --git a/fs/hfsplus/bfind.c b/fs/hfsplus/bfind.c
> index 657f22df1adf..4b5ca6d28a4b 100644
> --- a/fs/hfsplus/bfind.c
> +++ b/fs/hfsplus/bfind.c
> @@ -14,18 +14,13 @@
> =C2=A0
> =C2=A0int hfs_find_init(struct hfs_btree *tree, struct hfs_find_data *fd)
> =C2=A0{
> -	const size_t key_len_size =3D sizeof_field(hfsplus_btree_key,
> key_len);
> =C2=A0	void *ptr;
> =C2=A0
> =C2=A0	fd->tree =3D tree;
> =C2=A0	fd->bnode =3D NULL;
> =C2=A0	hfs_find_result_init(fd);
> -	/*
> -	 * max_key_len does not count the key_len field at the start
> of
> -	 * every key, so each key buffer needs max_key_len +
> key_len_size
> -	 * bytes. search_key and key share one allocation of two
> buffers.
> -	 */
> -	fd->key_capacity =3D tree->max_key_len + key_len_size;
> +	/* search_key and key share one allocation of two buffers */
> +	fd->key_capacity =3D hfs_btree_key_capacity(tree);
> =C2=A0	ptr =3D kzalloc(fd->key_capacity * 2, GFP_KERNEL);
> =C2=A0	if (!ptr)
> =C2=A0		return -ENOMEM;
> diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
> index d91714e97b9b..21e0a5720410 100644
> --- a/fs/hfsplus/bnode.c
> +++ b/fs/hfsplus/bnode.c
> @@ -71,27 +71,25 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32
> off)
> =C2=A0	return data;
> =C2=A0}
> =C2=A0
> -void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
> -			u32 key_capacity)
> +int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u16 rec,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u32 key_capacity)
> =C2=A0{
> -	struct hfs_btree *tree;
> -	u32 key_len;
> +	u16 key_len, off;
> =C2=A0
> -	tree =3D node->tree;
> -	if (node->type =3D=3D HFS_NODE_LEAF ||
> -	=C2=A0=C2=A0=C2=A0 tree->attributes & HFS_TREE_VARIDXKEYS ||
> -	=C2=A0=C2=A0=C2=A0 node->tree->cnid =3D=3D HFSPLUS_ATTR_CNID)
> -		key_len =3D hfs_bnode_read_u16(node, off) + 2;
> -	else
> -		key_len =3D tree->max_key_len + 2;
> -
> -	if (key_len > key_capacity || key_len < 1) {
> -		memset(key, 0, key_capacity);
> -		pr_err("hfsplus: Invalid key length: %u\n",
> key_len);
> -		return;
> +	key_len =3D hfs_brec_keylen(node, rec);
> +	if (hfs_brec_len_invalid(node, key_len)) {
> +		pr_err("invalid key in node %u record %u\n", node-
> >this, rec);
> +		return -EIO;
> +	}
> +	if (key_len > key_capacity) {
> +		pr_err("key length %u exceeds key buffer size %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 key_len, key_capacity);
> +		return -EIO;
> =C2=A0	}
> =C2=A0
> +	hfs_brec_lenoff(node, rec, &off);
> =C2=A0	hfs_bnode_read(node, key, off, key_len);
> +	return 0;
> =C2=A0}
> =C2=A0
> =C2=A0void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u3=
2
> len)
> diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> index 6663a6a79954..d010d4c90831 100644
> --- a/fs/hfsplus/brec.c
> +++ b/fs/hfsplus/brec.c
> @@ -18,6 +18,65 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd);
> =C2=A0static int hfs_brec_update_parent(struct hfs_find_data *fd);
> =C2=A0static int hfs_btree_inc_height(struct hfs_btree *);
> =C2=A0
> +/*
> + * Size of an attribute key, including its key_len field, whose name
> is
> + * name_len characters long
> + */
> +static u16 hfsplus_attr_key_size(u16 name_len)
> +{
> +	return offsetof(struct hfsplus_attr_key, key_name.unicode) +
> +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 name_len * sizeof(hfsplus_unichr);
> +}
> +
> +static u16 hfsplus_attr_keylen(struct hfs_bnode *node, u16 rec, u16
> off,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u16 rec_len)
> +{
> +	u16 key_len, name_len;
> +
> +	if (rec_len < hfsplus_attr_key_size(0)) {
> +		pr_err("attribute record length %u too short in node
> %u record %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 rec_len, node->this, rec);
> +		return U16_MAX;
> +	}
> +
> +	key_len =3D hfs_bnode_read_u16(node, off) +
> HFSPLUS_KEY_LEN_SIZE;
> +	if (key_len > rec_len) {
> +		pr_err("attribute key length %u exceeds record
> length %u in node %u record %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 key_len, rec_len, node->this, rec=
);
> +		return U16_MAX;
> +	}
> +
> +	name_len =3D hfs_bnode_read_u16(node, off +
> +			offsetof(struct hfsplus_attr_key,
> key_name.length));
> +	if (name_len > HFSPLUS_ATTR_MAX_STRLEN ||
> +	=C2=A0=C2=A0=C2=A0 key_len !=3D hfsplus_attr_key_size(name_len)) {
> +		pr_err("attribute name length %u does not match key
> length %u in node %u record %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 name_len, key_len, node->this, re=
c);
> +		return U16_MAX;
> +	}
> +
> +	return key_len;
> +}
> +
> +/* Catalog and extents keys */
> +static u16 hfs_brec_default_keylen(struct hfs_bnode *node, u16 off)
> +{
> +	struct hfs_btree *tree =3D node->tree;
> +	u16 key_len;
> +
> +	if (node->type =3D=3D HFS_NODE_INDEX &&
> +	=C2=A0=C2=A0=C2=A0 !(tree->attributes & HFS_TREE_VARIDXKEYS))
> +		return hfs_btree_key_capacity(tree);
> +
> +	key_len =3D hfs_bnode_read_u16(node, off) +
> HFSPLUS_KEY_LEN_SIZE;
> +	if (key_len > hfs_btree_key_capacity(tree)) {
> +		pr_err("keylen %d too large\n", key_len);
> +		return U16_MAX;
> +	}
> +
> +	return key_len;
> +}

This one only checks the upper bound. A catalog or extents key whose
key_len field is 0 passes as a 2-byte key. I made an image with key_len
0 in record 0 of the leftmost extents leaf and then made a file grow an
extent record that sorts before it. hfs_bnode_read_key() accepted the
key without any message, and the insert went on with it.

Both trees have a smallest valid key: an extents key always has the
size of struct hfsplus_ext_key, and a catalog key holds at least the
parent CNID and the name length. Could you check the lower bound here
too? Something like this:

        switch (tree->cnid) {
        case HFSPLUS_EXT_CNID:
                min_len =3D HFSPLUS_EXT_KEYLEN;
                break;
        case HFSPLUS_CAT_CNID:
                min_len =3D offsetof(struct hfsplus_cat_key,
name.unicode);
                break;
        ...
        }

        key_len =3D hfs_bnode_read_u16(node, off) + HFSPLUS_KEY_LEN_SIZE;
        if (key_len < min_len || key_len >
hfs_btree_key_capacity(tree)) {

That would also be the proper replacement for the old "key_len < 1"
check, which could never be true.

> +
> =C2=A0/* Get the length and offset of the given record in the given node
> */
> =C2=A0u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off)
> =C2=A0{
> @@ -44,30 +103,21 @@ u16 hfs_brec_lenoff(struct hfs_bnode *node, u16
> rec, u16 *off)
> =C2=A0/* Get the length of the key from a keyed record */
> =C2=A0u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec)
> =C2=A0{
> -	u16 retval, recoff, len;
> +	u16 len, off;
> =C2=A0
> =C2=A0	if (node->type !=3D HFS_NODE_INDEX && node->type !=3D
> HFS_NODE_LEAF)
> =C2=A0		return 0;
> -	if (hfs_brec_record_invalid(node, rec))
> +
> +	len =3D hfs_brec_lenoff(node, rec, &off);
> +	if (hfs_brec_len_invalid(node, len))
> =C2=A0		return U16_MAX;
> =C2=A0
> -	if ((node->type =3D=3D HFS_NODE_INDEX) &&
> -	=C2=A0=C2=A0 !(node->tree->attributes & HFS_TREE_VARIDXKEYS) &&
> -	=C2=A0=C2=A0 (node->tree->cnid !=3D HFSPLUS_ATTR_CNID)) {
> -		retval =3D node->tree->max_key_len + 2;
> -	} else {
> -		len =3D hfs_brec_lenoff(node, rec, &recoff);
> -		if (hfs_brec_len_invalid(node, len))
> -			return len;
> -
> -		retval =3D hfs_bnode_read_u16(node, recoff) + 2;
> -		if (retval > node->tree->max_key_len + 2) {
> -			pr_err("keylen %d too large\n",
> -				retval);
> -			retval =3D U16_MAX;
> -		}
> +	switch (node->tree->cnid) {
> +	case HFSPLUS_ATTR_CNID:
> +		return hfsplus_attr_keylen(node, rec, off, len);
> +	default:
> +		return hfs_brec_default_keylen(node, off);
> =C2=A0	}
> -	return retval;
> =C2=A0}
> =C2=A0
> =C2=A0int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32
> entry_len)
> @@ -146,12 +196,18 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0
> =C2=A0	/*
> =C2=A0	 * update parent key if we inserted a key
> -	 * at the start of the node and it is not the new node
> +	 * at the start of the node and it is not the new node;
> +	 * the parent still holds the old first key, which the
> +	 * insert has moved to the next record
> =C2=A0	 */
> -	if (!rec && new_node !=3D node) {
> -		hfs_bnode_read_key(node, fd->search_key, data_off +
> size,
> -				=C2=A0=C2=A0 fd->key_capacity);
> -		hfs_brec_update_parent(fd);
> +	if (!rec && new_node !=3D node && node->parent) {
> +		res =3D hfs_bnode_read_key(node, fd->search_key, rec +
> 1,
> +					 fd->key_capacity);
> +		if (res)
> +			goto out_put_new;
> +		res =3D hfs_brec_update_parent(fd);
> +		if (res)
> +			goto out_put_new;
> =C2=A0	}
> =C2=A0
> =C2=A0	if (new_node) {
> @@ -163,8 +219,8 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		}
> =C2=A0		parent =3D hfs_bnode_find(tree, new_node->parent);
> =C2=A0		if (IS_ERR(parent)) {
> -			hfs_bnode_put(new_node);
> -			return PTR_ERR(parent);
> +			res =3D PTR_ERR(parent);
> +			goto out_put_new;
> =C2=A0		}
> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		fd->bnode =3D parent;
> @@ -175,13 +231,13 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		entry_len =3D sizeof(cnid);
> =C2=A0
> =C2=A0		/* get index key */
> -		hfs_bnode_read_key(new_node, fd->search_key,
> -				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> +		res =3D hfs_bnode_read_key(new_node, fd->search_key,
> +					 HFS_BNODE_FIRST_REC, fd-
> >key_capacity);
> +		if (res)
> +			goto out_put_new;
> =C2=A0		res =3D __hfs_brec_find(fd->bnode, fd,
> hfs_find_rec_by_key);
> -		if (res && res !=3D -ENOENT) {
> -			hfs_bnode_put(new_node);
> -			return res;
> -		}
> +		if (res && res !=3D -ENOENT)
> +			goto out_put_new;
> =C2=A0
> =C2=A0		hfs_bnode_put(new_node);
> =C2=A0		new_node =3D NULL;
> @@ -198,6 +254,10 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0	}
> =C2=A0
> =C2=A0	return 0;
> +
> +out_put_new:
> +	hfs_bnode_put(new_node);
> +	return res;
> =C2=A0}
> =C2=A0
> =C2=A0int hfs_brec_remove(struct hfs_find_data *fd)
> @@ -409,13 +469,17 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0
> =C2=A0again:
> =C2=A0	parent =3D hfs_bnode_find(tree, node->parent);
> -	if (IS_ERR(parent))
> -		return PTR_ERR(parent);
> +	if (IS_ERR(parent)) {
> +		res =3D PTR_ERR(parent);
> +		goto out_err;
> +	}
> =C2=A0	res =3D __hfs_brec_find(parent, fd, hfs_find_rec_by_key);
> =C2=A0	if (res && res !=3D -ENOENT)
> -		return res;
> -	if (fd->record < 0)
> -		return -ENOENT;
> +		goto out_put_parent;
> +	if (fd->record < 0) {
> +		res =3D -ENOENT;
> +		goto out_put_parent;
> +	}
> =C2=A0	hfs_bnode_dump(parent);
> =C2=A0	rec =3D fd->record;
> =C2=A0
> @@ -441,8 +505,10 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			hfs_dbg("splitting index node\n");
> =C2=A0			fd->bnode =3D parent;
> =C2=A0			new_node =3D hfs_bnode_split(fd);
> -			if (IS_ERR(new_node))
> -				return PTR_ERR(new_node);
> +			if (IS_ERR(new_node)) {
> +				res =3D PTR_ERR(new_node);
> +				goto out_put_parent;
> +			}
> =C2=A0			parent =3D fd->bnode;
> =C2=A0			rec =3D fd->record;
> =C2=A0			rec_off =3D tree->node_size - (rec + 2) * 2;
> @@ -481,22 +547,21 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0		if (IS_ERR(fd->bnode)) {
> =C2=A0			res =3D PTR_ERR(fd->bnode);
> =C2=A0			hfs_bnode_put(new_node);
> -			fd->bnode =3D node;
> -			return res;
> +			goto out_err;
> =C2=A0		}
> =C2=A0		/* create index key and entry */
> -		hfs_bnode_read_key(new_node, fd->search_key,
> -				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> +		res =3D hfs_bnode_read_key(new_node, fd->search_key,
> +					 HFS_BNODE_FIRST_REC, fd-
> >key_capacity);
> +		if (res)
> +			goto out_put_new;
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0
> =C2=A0		res =3D __hfs_brec_find(fd->bnode, fd,
> hfs_find_rec_by_key);
> -		if (res && res !=3D -ENOENT) {
> -			hfs_bnode_put(fd->bnode);
> -			hfs_bnode_put(new_node);
> -			fd->bnode =3D node;
> -			return res;
> -		}
> -		hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		if (res && res !=3D -ENOENT)
> +			goto out_put_new;
> +		res =3D hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		if (res)
> +			goto out_put_new;

hfs_brec_insert() now returns these errors to its callers. But one of
them, __hfsplus_ext_write_extent(), still ignores the return value:

        hfs_brec_insert(fd, hip->cached_extents,
                        sizeof(hfsplus_extent_rec));
        hip->extent_state &=3D ~(HFSPLUS_EXT_DIRTY | HFSPLUS_EXT_NEW);

So when the insert of an extent record fails, the error never reaches
the writer. The extent record is marked as written although it isn't
in the tree. In the test above, every following write to the file
failed with ENOENT instead of the EIO from the insert. HFS checks this
return value in __hfs_ext_write_extent(). Could you add the same check
for HFS+, either in this patch or as a separate patch in this series?

Thanks,
Slava.

> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		hfs_bnode_put(new_node);
> =C2=A0
> @@ -504,9 +569,11 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			if (new_node =3D=3D node)
> =C2=A0				goto out;
> =C2=A0			/* restore search_key */
> -			hfs_bnode_read_key(node, fd->search_key,
> -					=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF,
> -					=C2=A0=C2=A0 fd->key_capacity);
> +			res =3D hfs_bnode_read_key(node, fd-
> >search_key,
> +					=09
> HFS_BNODE_FIRST_REC,
> +						 fd->key_capacity);
> +			if (res)
> +				goto out_err;
> =C2=A0		}
> =C2=A0		new_node =3D NULL;
> =C2=A0	}
> @@ -516,6 +583,16 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0out:
> =C2=A0	fd->bnode =3D node;
> =C2=A0	return 0;
> +
> +out_put_new:
> +	hfs_bnode_put(fd->bnode);
> +	hfs_bnode_put(new_node);
> +	goto out_err;
> +out_put_parent:
> +	hfs_bnode_put(parent);
> +out_err:
> +	fd->bnode =3D node;
> +	return res;
> =C2=A0}
> =C2=A0
> =C2=A0static int hfs_btree_inc_height(struct hfs_btree *tree)
> diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
> index 43062f056f8c..b732c851b3e2 100644
> --- a/fs/hfsplus/hfsplus_fs.h
> +++ b/fs/hfsplus/hfsplus_fs.h
> @@ -65,6 +65,15 @@ struct hfs_btree {
> =C2=A0	int node_hash_cnt;
> =C2=A0};
> =C2=A0
> +/* Size of the key_len field; key_len does not count it */
> +#define HFSPLUS_KEY_LEN_SIZE	sizeof_field(hfsplus_btree_key,
> key_len)
> +
> +/* Size of the largest key in @tree, including its key_len field */
> +static inline u32 hfs_btree_key_capacity(const struct hfs_btree
> *tree)
> +{
> +	return tree->max_key_len + HFSPLUS_KEY_LEN_SIZE;
> +}
> +
> =C2=A0struct page;
> =C2=A0
> =C2=A0/* An HFS+ BTree node in memory */
> @@ -405,8 +414,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
> =C2=A0void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32
> len);
> =C2=A0u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
> =C2=A0u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
> -void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
> -			u32 key_capacity);
> +int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u16 rec,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u32 key_capacity);
> =C2=A0void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u3=
2
> len);
> =C2=A0void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data)=
;
> =C2=A0void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len);
> diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
> index 10324627f937..1a62ee627857 100644
> --- a/include/linux/hfs_common.h
> +++ b/include/linux/hfs_common.h
> @@ -498,6 +498,9 @@ struct hfs_bnode_desc {
> =C2=A0/* Size of the node descriptor at the start of every node */
> =C2=A0#define HFS_BNODE_DESC_SIZE	sizeof(struct hfs_bnode_desc)
> =C2=A0
> +/* Index of the first record in a node */
> +#define HFS_BNODE_FIRST_REC	0
> +
> =C2=A0/* Offset of record 0, which follows the node descriptor */
> =C2=A0#define HFS_BNODE_FIRST_REC_OFF	HFS_BNODE_DESC_SIZE
> =C2=A0
