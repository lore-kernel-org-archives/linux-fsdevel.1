Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686600;
	b=WtzkklnT6GGseO50R6MfFMaO+idHdqlYqLJotyQVnttxAnDwyxAGB2Q6FvvzqLWY2Oaz
	 IJM0FiUjOnccqSlv7S8VT48s0zn8gDEkOgA1pjvfe/JPn3v+YABPvzykG6ot5hnnfqPqe
	 /wSz36M5qIN08yt9jeiL7OEnVCYiS1I0lo0KpAAmj12WGq07tStjyV0IPr3LqJpbLkEdM
	 EVJRHgMsr2DVtCXHNTVhGGKSWSk7+R/E/WTcb8fq6+Bux4z1aOflbzCV2qR9pheBXOOQ3
	 FzhPxNBBQwZ/ueCmeOFJIDnJ+h1HN+kf3z0zHSOVbaTefri709L0ZYfs+6ljJhRgmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=FUQS9fXuH1Kleg7gIA8+q8N6C/h3/hEFKWdJ0FZNbgA=;
	b=oyYhTLiFQCs2v4trjytchOdFFW2wZV1TaydnmAndaeCejR4RP7yCZ3fU5EJ3cbeZOrba
	 Dx3SW7DSpZUD32QhCKicthiVk+KGgvSyAck1oE1NxO+iJDdL1ujB9odP47Oi+PUVhZa/I
	 ZilAPDPG/Vrsoxh79wqb2TtUeeCz+nuVNuiIwf5ab9cdEfmg4ovV0jZkFdNyvg7uYyCL5
	 9rXaj6usNLtAZPdt/fnOyMReomZiHMaqxqBG3K7heKOgDHne+ubmO8dIeFvIj5SK5Zgqo
	 GfvlIUAAiEdZAt88MFBhSl/du9lihAz0Gz0Pm8QsO0PoL+uYkGgu+2BSTMqdtgfQp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jyHdQUkr;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C6A606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 23:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jyHdQUkr
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b503e2a87bso2128817b3.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 15:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796686598; x=1797291398; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUQS9fXuH1Kleg7gIA8+q8N6C/h3/hEFKWdJ0FZNbgA=;
        b=jyHdQUkr2RhAfYzPqYmGtZXKQdR9qvFp928xLVAefscXBEAmJDmNRuuTaFQkEOAgKP
         YKWaBClwdbWn79O7YLCOFiznXxmlz6Nj+51o4EDMNOQ1ZiNmTMhFeSbwBSmDCqiiuQLz
         q1V8VLoyyim3ZmZIAzkBLB09RMxDQBguzDgJKTlceKArRcb/ntRUYGGt+8FwvCdFy7oC
         AoJ2DfzPuur/VLQSrfLBc8yNrSSAULXb0uGVB86AGjVNd302ZP6gJrdz+jDddyaDwBK7
         qPHzmIb/7yVd8eGDML3cWD9wXI/29IhxmsHg45foJxg8Hc10/j9qQHYTEm9uKB7AVpJX
         5LJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686598; x=1797291398;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FUQS9fXuH1Kleg7gIA8+q8N6C/h3/hEFKWdJ0FZNbgA=;
        b=L/TbiMPOXWpoafdU5k+n3LREGCuI9pNFyfu/UkEBtIUw80UqFOc3+J5pBtRe19nHUG
         9olpNvW2kGt4JO8UhySxqITpjP0iIOhibJJZ0+GkhScwqP4Ihs1N5sIyIZJsCWbuGROm
         Mfg+DAApUb7FBhyeNRQ2okiO1npceGXXQ3vFhZTPIZrkjKR9ITEZxm74u9xPUdmmOhbO
         R5Ur1Xa1pF7Kwp1KoT19T/Ewou6X2UwqWfwKTofoYAExXCmBqzWeAQNlyzdJcaXBfbNA
         ziiphPpWpcVhlGZJwl0tpR1RJjLfFOjAzEGpFFT4Gkm5RfYZIn4nofVVZ4ToSkDeRHW9
         Kz8g==
X-Forwarded-Encrypted: i=1; AL+hErFJ/Rnc6QOKe7y8oXPXtk1AIuS19CM7kgb2nRgZ887gYF8wDYEBAGbcs97hEO24/PC6QAK1cNHXNRTMQral@vger.kernel.org
X-Gm-Message-State: AB4q+uEStRKOsBmsXefyzzMnIQmGfh4JwFgHPFAFfr3vGrfJ4SPVwWvC
	N/8+K/hbrgFj1RU6mnjc1WebqhCR9BPmENUXkUOfo+2dOznymTcduvvjqftt/fYra4s=
X-Gm-Gg: AZFdTZdP0e3kS8QVLA1RFOAkpY6wQrBcK8hlQoum0HrfC6D52ZcOYxJAFeuKVchAE6I
	nlvofNsJMyNt6Bc1NhfnVPLW1CsjpVOM5LbCLe3VLuO+JK70g9Nrvc3qGbwQ/IDnd5VJfsy25z1
	Vh+JW+CREZFwM3fV+XtjR/aB8LO/9v4/uK6n6LaYDBJh6KRo5CGsGwWK0hPmMNQr8QDeQWqDETK
	Mxo+IFa/KmKZY59jKS3BcfB4ytV0YGTR+Gt3wjxUvHRMnCcDlAfGKrv27dillTh7cMWCbvMZzTg
	N0FttRQsasZ3YoSPB4rK38RpjkI+TV6aat9ICbr0xzTkoSQpckyJhgUd2rXLdGOnQXeJk4ahgur
	mhxPiq77K0Y+HMdWpEQybuhRYwHzE3kZsSY6l5MuGi/gngepCeNh8JSVgk66P24+KQthaIvPfFs
	lek3iWYl6j6TPQUPHEh6ubhe9bOT3Hnu9Aorh9X5A9PL8inUIVgQqJ70OY92jqwu/jb//9/pWwC
	D9Cz/ElwD6JQ7pczLQybyMddWd6QwdhE+aHyExzEPGqlOy/iFj1EQEH6C4PeYvoDOBCbaWEhBbF
	A9WyX9iHfkvso5tVIIoik6z7cxr8vDEaHjilNlukTYupYnSHb+jobDiHfBpf49cbVwYdTYLyxl4
	YgA2KoANpWtXjC3l+cNaJ1hJZ9Gn3kA0WhK/5g6gq5v33sXq3ltBdQCjno+mP/u2XejNT9xv9sd
	ReFYKq8Gut+MIIeB+VUr8=
X-Received: by 2002:a05:690c:fd4:b0:8b4:d8f4:8cba with SMTP id 00721157ae682-8b660e0aa5amr56142467b3.59.1796686598491;
        Mon, 07 Dec 2026 15:36:38 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:f33d:3145:e744:5227? ([2600:1700:6476:1430:f33d:3145:e744:5227])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b721c12f67sm7847437b3.9.2026.12.07.15.36.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:36:37 -0800 (PST)
Message-ID: <3dd1fbdbc94f4a1b41629565295ceec68e616186.camel@dubeyko.com>
Subject: Re: [PATCH v3] hfsplus: validate attribute key name length on every
 read path
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:36:36 -0800
In-Reply-To: <179653694340.214440.16243261264542319861@skku.edu>
References: <179653694340.214440.16243261264542319861@skku.edu>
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

On Sun, 2026-12-06 at 17:06 +0900, Kyuwon Cho wrote:
> Attribute keys carry an outer key length and an embedded Unicode name
> length. hfsplus_attr_bin_cmp_key() trusts the embedded length, so an
> inconsistent key can make it read beyond the key buffer.
>=20
> Validate the lengths in a common helper used by hfs_brec_keylen() and
> hfs_bnode_read_key(). Have hfs_bnode_read_key() derive the offset
> from the
> record index and return -EIO for an invalid key. Propagate that error
> from
> record insertion and parent updates so detected corruption cannot be
> turned
> into a zero-key B-tree update.
>=20
> Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by
> records in attributes tree")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v3:

As far as I can see, v3 breaks the first insert into an empty B-tree on
a healthy volume, and some of the new error paths get the node
reference counts wrong.

> - Make hfs_bnode_read_key() return and propagate -EIO instead of
> =C2=A0 continuing with a zeroed key, as requested by Viacheslav Dubeyko.
> - Pass only the record index and derive the record offset internally;
> =C2=A0 remove the duplicate attribute-tree check from the validator.
> - Add a corrupt split-node first-key test.=C2=A0 The v2 code continued
> with a
> =C2=A0 zeroed key; this version returns -EIO without modifying the key
> buffer.
>=20
> Changes in v2:
> - Move attribute-key validation into a helper used by both
> =C2=A0 hfs_brec_keylen() and hfs_bnode_read_key(), covering insert, paren=
t
> =C2=A0 update, and node-split key copies, as requested by Viacheslav
> Dubeyko.
> - Reject short records before reading the embedded name length,
> return
> =C2=A0 immediately after an oversized outer key, and report the name
> length,
> =C2=A0 key length, node ID, and record index.
> - Rebase on Ozgun Kultekin's v5 key-buffer-size series.
>=20
> v1:
> https://lore.kernel.org/all/179619831256.1663618.16544869010167759924@skk=
u.edu/
> v2:
> https://lore.kernel.org/all/179636379461.1106205.12507366887678809732@skk=
u.edu/
> Review reply:
> https://lore.kernel.org/all/179643157800.1720719.12188333346797756271@skk=
u.edu/
> Base series:
> https://lore.kernel.org/all/20261201094246.80197-1-ozgunkultekin@gmail.co=
m/
>=20
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>=20
> A reproducer is available on request.
>=20
> =C2=A0fs/hfsplus/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 19 ++++++++---
> =C2=A0fs/hfsplus/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 72 ++++++++=
++++++++++++++++++++++++-------
> --
> =C2=A0fs/hfsplus/hfsplus_fs.h |=C2=A0 6 ++--
> =C2=A03 files changed, 75 insertions(+), 22 deletions(-)
>=20
> diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
> index d91714e97b9b..c67a23565167 100644
> --- a/fs/hfsplus/bnode.c
> +++ b/fs/hfsplus/bnode.c
> @@ -71,13 +71,21 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32
> off)
> =C2=A0	return data;
> =C2=A0}
> =C2=A0
> -void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
> -			u32 key_capacity)
> +int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u16 rec,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u32 key_capacity)
> =C2=A0{
> =C2=A0	struct hfs_btree *tree;
> +	u16 off, rec_len;
> =C2=A0	u32 key_len;
> =C2=A0
> =C2=A0	tree =3D node->tree;
> +	rec_len =3D hfs_brec_lenoff(node, rec, &off);
> +	if (hfs_brec_len_invalid(node, rec_len)) {
> +		pr_err("hfsplus: invalid record length in node %u
> record %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 node->this, rec);

The pr_fmt in include/linux/hfs_common.h already adds "hfsplus: ", so
the new messages print "hfsplus: hfsplus: ...", for example:

  hfsplus: hfsplus: invalid record length in node 1 record 1

Please drop the "hfsplus: " prefix from the new messages here and in
hfsplus_attr_key_valid().

> +		return -EIO;
> +	}
> +
> =C2=A0	if (node->type =3D=3D HFS_NODE_LEAF ||
> =C2=A0	=C2=A0=C2=A0=C2=A0 tree->attributes & HFS_TREE_VARIDXKEYS ||
> =C2=A0	=C2=A0=C2=A0=C2=A0 node->tree->cnid =3D=3D HFSPLUS_ATTR_CNID)
> @@ -86,12 +94,15 @@ void hfs_bnode_read_key(struct hfs_bnode *node,
> void *key, u32 off,
> =C2=A0		key_len =3D tree->max_key_len + 2;
> =C2=A0
> =C2=A0	if (key_len > key_capacity || key_len < 1) {
> -		memset(key, 0, key_capacity);
> =C2=A0		pr_err("hfsplus: Invalid key length: %u\n",
> key_len);

We have the same issue here.

> -		return;
> +		return -EIO;
> =C2=A0	}
> +	if (tree->cnid =3D=3D HFSPLUS_ATTR_CNID &&
> +	=C2=A0=C2=A0=C2=A0 !hfsplus_attr_key_valid(node, rec, off, key_len,
> rec_len))
> +		return -EIO;
> =C2=A0
> =C2=A0	hfs_bnode_read(node, key, off, key_len);
> +	return 0;
> =C2=A0}
> =C2=A0
> =C2=A0void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u3=
2
> len)
> diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> index c56ca7a852b1..ead231cb900d 100644
> --- a/fs/hfsplus/brec.c
> +++ b/fs/hfsplus/brec.c
> @@ -18,6 +18,31 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd);
> =C2=A0static int hfs_brec_update_parent(struct hfs_find_data *fd);
> =C2=A0static int hfs_btree_inc_height(struct hfs_btree *);
> =C2=A0
> +bool hfsplus_attr_key_valid(struct hfs_bnode *node, u16 rec, u32
> key_off,
> +			=C2=A0=C2=A0=C2=A0 u16 key_len, u16 rec_len)
> +{
> +	const u16 min_key_len =3D
> +		offsetof(struct hfsplus_attr_key, key_name.unicode);
> +	u16 name_len;
> +
> +	if (rec_len < min_key_len) {
> +		pr_err("hfsplus: attribute record length %u is too
> short for key length %u in node %u record %u\n",

Ditto.

> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 rec_len, key_len, node->this, rec=
);
> +		return false;
> +	}
> +
> +	name_len =3D hfs_bnode_read_u16(node, key_off +
> +			offsetof(struct hfsplus_attr_key,
> key_name.length));
> +	if (name_len > HFSPLUS_ATTR_MAX_STRLEN || key_len > rec_len
> ||
> +	=C2=A0=C2=A0=C2=A0 key_len !=3D min_key_len + 2 * name_len) {
> +		pr_err("hfsplus: invalid attribute name length %u
> for key length %u in node %u record %u\n",

Ditto

> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 name_len, key_len, node->this, re=
c);
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
> =C2=A0/* Get the length and offset of the given record in the given node
> */
> =C2=A0u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off)
> =C2=A0{
> @@ -62,10 +87,12 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16
> rec)
> =C2=A0
> =C2=A0		retval =3D hfs_bnode_read_u16(node, recoff) + 2;
> =C2=A0		if (retval > node->tree->max_key_len + 2) {
> -			pr_err("keylen %d too large\n",
> -				retval);
> -			retval =3D U16_MAX;
> +			pr_err("keylen %d too large\n", retval);
> +			return U16_MAX;
> =C2=A0		}
> +		if (node->tree->cnid =3D=3D HFSPLUS_ATTR_CNID &&
> +		=C2=A0=C2=A0=C2=A0 !hfsplus_attr_key_valid(node, rec, recoff,
> retval, len))
> +			return U16_MAX;
> =C2=A0	}
> =C2=A0	return retval;
> =C2=A0}
> @@ -74,7 +101,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void
> *entry, u32 entry_len)
> =C2=A0{
> =C2=A0	struct hfs_btree *tree;
> =C2=A0	struct hfs_bnode *node, *new_node;
> -	int size, key_len, rec;
> +	int size, key_len, rec, res;
> =C2=A0	int data_off, end_off;
> =C2=A0	int idx_rec_off, data_rec_off, end_rec_off;
> =C2=A0	__be32 cnid;
> @@ -148,9 +175,13 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0	 * at the start of the node and it is not the new node
> =C2=A0	 */
> =C2=A0	if (!rec && new_node !=3D node) {
> -		hfs_bnode_read_key(node, fd->search_key, data_off +
> size,
> -				=C2=A0=C2=A0 fd->key_capacity);
> -		hfs_brec_update_parent(fd);
> +		res =3D hfs_bnode_read_key(node, fd->search_key, 1,
> +					 fd->key_capacity);
> +		if (res)
> +			return res;
> +		res =3D hfs_brec_update_parent(fd);
> +		if (res)
> +			return res;

When the record is inserted into an empty node (the first insert into
an empty tree), the node holds only that record after the insert.
Record 1 does not exist, so hfs_brec_lenoff() returns U16_MAX and
hfs_bnode_read_key() returns -EIO. The old code read meaningless bytes
there too, but it did no harm, because hfs_brec_update_parent() returns
immediately for a node without a parent.

I tested it on a freshly made HFS+ volume (mkfs.hfsplus), on top of
Ozgun's v5 series:

- The first setxattr fails with -EIO, but the attribute is written
  (getfattr shows it). The same happens after removing all attributes,
  when the tree is empty again.
- fsck.hfsplus then reports "Incorrect number of extended attributes
  (It should be 1 instead of 0)", because the record is in the tree but
  setxattr took its error path.
- The first record in the extents overflow tree also hits it. extents.c
  ignores the return value there, but the log shows "invalid record
  length in node 1 record 1".

Without your patch, the same test passes and fsck is clean.

Only a node with a parent needs its parent's key updated, and a non-
root
node cannot be empty before an insert, so something like this should
work:

	if (!rec && new_node !=3D node && node->parent) {

Also, if hfs_bnode_read_key() or hfs_brec_update_parent() fails here
after a split, the early return leaks new_node.

> =C2=A0	}
> =C2=A0
> =C2=A0	if (new_node) {
> @@ -167,8 +198,12 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		entry_len =3D sizeof(cnid);
> =C2=A0
> =C2=A0		/* get index key */
> -		hfs_bnode_read_key(new_node, fd->search_key,
> -				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> +		res =3D hfs_bnode_read_key(new_node, fd->search_key,
> 0,
> +					 fd->key_capacity);
> +		if (res) {
> +			hfs_bnode_put(new_node);
> +			return res;
> +		}
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> =C2=A0
> =C2=A0		hfs_bnode_put(new_node);
> @@ -248,7 +283,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0skip:
> =C2=A0	hfs_bnode_dump(node);
> =C2=A0	if (!fd->record)
> -		hfs_brec_update_parent(fd);
> +		return hfs_brec_update_parent(fd);

This makes hfs_brec_remove() return errors from
hfs_brec_update_parent() that were ignored before. Should we do
something about it?

> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> @@ -467,12 +502,16 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0		}
> =C2=A0		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> =C2=A0		/* create index key and entry */
> -		hfs_bnode_read_key(new_node, fd->search_key,
> -				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> +		res =3D hfs_bnode_read_key(new_node, fd->search_key,
> 0,
> +					 fd->key_capacity);
> +		if (res)
> +			return res;
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> -		hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		res =3D hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		if (res)
> +			return res;
> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		hfs_bnode_put(new_node);
> =C2=A0
> @@ -480,9 +519,10 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			if (new_node =3D=3D node)
> =C2=A0				goto out;
> =C2=A0			/* restore search_key */
> -			hfs_bnode_read_key(node, fd->search_key,
> -					=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF,
> -					=C2=A0=C2=A0 fd->key_capacity);
> +			res =3D hfs_bnode_read_key(node, fd-
> >search_key, 0,
> +						 fd->key_capacity);
> +			if (res)
> +				return res;

This is the "restore search_key" branch. At this point
hfs_bnode_put(fd->bnode) has already run, and the early return skips
"out: fd->bnode =3D node". The caller then calls hfs_find_exit(), which
puts fd->bnode a second time.

The other two new early returns in this function, after
hfs_bnode_read_key() of new_node and after hfs_brec_insert(), return
while holding node and new_node, so these references leak.

Since the goal of v3 is to fail cleanly on a corrupted volume, these
paths need a common exit that puts the nodes it holds and leaves
fd->bnode valid for the caller.

> =C2=A0		}
> =C2=A0		new_node =3D NULL;
> =C2=A0	}
> diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
> index 43062f056f8c..271565e9de37 100644
> --- a/fs/hfsplus/hfsplus_fs.h
> +++ b/fs/hfsplus/hfsplus_fs.h
> @@ -405,8 +405,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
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
> @@ -427,6 +427,8 @@ bool hfs_bnode_need_zeroout(struct hfs_btree
> *tree);
> =C2=A0/* brec.c */
> =C2=A0u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off);
> =C2=A0u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec);
> +bool hfsplus_attr_key_valid(struct hfs_bnode *node, u16 rec, u32
> key_off,
> +			=C2=A0=C2=A0=C2=A0 u16 key_len, u16 rec_len);
> =C2=A0int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32
> entry_len);
> =C2=A0int hfs_brec_remove(struct hfs_find_data *fd);
> =C2=A0

Please also run xfstests on HFS+ before the next version. The xattr
tests would likely have caught the empty-tree failure.

Thanks,
Slava.
