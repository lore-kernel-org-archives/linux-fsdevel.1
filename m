Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156781;
	b=hS7OLpyHPXMwiXajH7/R+0azLJQkqQibVWdVn+jp2jG/TpCEv+05sn+9bqdwXtGHG6k2
	 HINZko3AuCJz3+dltC2ASGex2HQIaut3mvg9GFDxkOyfdSxX6cxMxdNOXMlcd17ZsdntS
	 7HU0HHIAIizqnZxQC3nwmpFtBbnJVm3BYnigrRvovr6PyCt1enIn4FZvQXjMY4efbs6/D
	 lZOxv/GGo90Js0cD6pI8PlN/vyogpqC60vbYpCyCoYO4sgiK6xXcUHo3T9SAtT1kTgfiA
	 TIvGBg0780J+K/Ioe3FyWNawaCPR74AovlpfG7BoHXY63wyrTduYcY0DJmV1vFzO1IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3L7F6jMK4CYrm0nwYSRXaPP5luq1BaN0itodmKkfty4=;
	b=C9cM959mm02Rn+MUOTwwN21/k6vIf1Ilt26hPBIt61bbDzaystasJin4Y5xNWEfWgPK2
	 0crJV1YTolpJ0zt5AV44eDbyhBzSYQCLjtL6xk5siBpbg3QPfUb6Zc6A/vYKyaV+MmcgK
	 PFhMIQ7MuShh0+K7WuqjTt4Y7GztISZwCqt7O6eIkmMmUU7ajyxmbDmmzj8TCSvc5+Gm/
	 5TDsl5qV+LyzygXaAeNNUOeAjgVDPoei/rC88tWyMku+gc1+4WDmwD3KkWZGQwUsJVjWK
	 7sgRyj4igyP4ZuX1SQsUMjLCDoCevL8/lg8mHjTh+lXqNjiIWea1XXgtWWB1nE1H+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WV6tRwuY;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38F7606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 23:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WV6tRwuY
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68081eb31cfso2473822d50.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 15:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798156778; x=1798761578; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3L7F6jMK4CYrm0nwYSRXaPP5luq1BaN0itodmKkfty4=;
        b=WV6tRwuYlpaJi0XOlR09FgEG4IpEXVqoc9R+babU5n8TkBbCP/C3aG6OO18k+nppu/
         2g3x7Ftl7Suf6GoBD3G9FbRKqC0OSL1NINquG2QCvt2aM/uWH9rF8TPf2I0zbPjLH+bQ
         uNWvmL/srwx+71Fux6sJSjBtxY1pd8NltUxxSPY03Xs+c5KI/nrNeUo06GiZ3u5hgvgf
         2apIxDQYRa0qadpNXgYXF4Hj863mtL8qq22pfi5apbSYdUsl2H+LZr7nHsnaEGZUFDCV
         Btd4s7OMTheTm3sWyXyhBkzBVwxr/qOlH/nwQVgISUYlBKPNIou7TUJJ/WF8bnZc7JUk
         rkYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156778; x=1798761578;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3L7F6jMK4CYrm0nwYSRXaPP5luq1BaN0itodmKkfty4=;
        b=ErqcM91TprNY2sJ5Nt/0J98S+FbNP42qMjfBitHTPI93915NutqQ0dcCGG1cvE2ppz
         C2CkEbLA8L3xDgYxt1l0UPcFUQRnhKP7C9fLuKq1vj+MDZHX/FqeBhRXSYfukwmoyqKW
         9ZrHS5XysiUSxmOpaP2hdrPkSa6yycCSBgi29mvEb3gJ+zhJEep01oYT537nHoxEmYRf
         pfsvdZIRUqthwcgnlG5xAj7vrSjr04d9Kw/00aF80bXN++7vhWONlNT90BRekS9x3G9u
         BRcLOaVNgshnnJBtcwgSbnFKPxjO4rrhdeKEXDNMHD52UvfqkAiHpPciF2NOxPkqmYFW
         hLbA==
X-Forwarded-Encrypted: i=1; AL+hErF5fHfp3YhS/f4NH+42rcb5ZH8YT/J5aBQeVTchyHI8mgcQUBywgb70fltjeGoOAVfLdiXZSIe/BUGvBWA0@vger.kernel.org
X-Gm-Message-State: AB4q+uECJOaUrb3qk+qW/GhMQVGI52wpFz+hfIrns7Wf/jJhc9XlVguy
	kYiiWY2eG8Qm2GS3hfee+RCJ+ijz/CEf2t8gnv9UrEFZmVi0BrgB+N/si+O/vYOzSaY=
X-Gm-Gg: AZFdTZfksQ7k7T/mD7m+8ypL35uWdmY8PaNm8j7t1Yvc9oIQX37obPExslPLQ7FuRBm
	no3n/H2DV76txkNzd+t0tNd4+95unHiIsJ+THpdbmwTtjNFvn9EV8wod0jGbBKPkjnkVaHFN/Es
	D3T5WrN/spWdlxtB3b+hTiT7EpV+zlog1ENKoYY3u2E2CD2rLpXh9IveRVYw+Ja3iSjnQrfrnOi
	BTa5O7RuoyVnUlqGu1creQO0IAifPNOYsBrzr3FqZ4XXu8z9gXy15/OdpfLUBbfps+YIAkhZOZy
	EOQ7NVEo/ABIYvTE+YZFayMby2hEMKzmEoh6UudDkCdiCtr6Mdu9owYOs/sV+spoOlySGeWR1u+
	C9x7FQsOjCxSahky1G/e2hy1N4QlM3TAqNx39mSBnxyrLxaZ1mkN195fqa7wivtepOgHTuwer7/
	9jOBfoJE977mLZByHv0Kr5P32wmoOUO9q2GKdDfYJ6qIciqAUaxeUfV38NKRoCsV1KaYJMYg+ja
	J7fSgmIAC2jXRoaWCjvreszMmaMvjaQyCxeHQUq4YYnigrtH+nT1WrZy4qHYI7a/nJFGMTkRImJ
	qHXk+vSW1CCMu2B4Xdtm41l3lB3+26iWzXtHTXphA115YuBQCElKajegWUd0CdEG6DgUaVGar02
	bEysS5RcVtgO1v+PpHUdPfi1VJIF93Bqe3Gqqe/sW3XgRa7mI6j/6xZ1Lh2MGc2yPtEp8EfX9Fn
	8Vo9bZVuRhIW5N8tzsBlqrHxyjokkzuOCsbQMIAJn5
X-Received: by 2002:a05:690e:138e:b0:682:b53:6acf with SMTP id 956f58d0204a3-682265bbf3dmr1630197d50.57.1798156778448;
        Thu, 24 Dec 2026 15:59:38 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:95d9:7534:f9c0:a9e0? ([2600:1700:6476:1430:95d9:7534:f9c0:a9e0])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a5551sm7657176d50.6.2026.12.24.15.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:59:37 -0800 (PST)
Message-ID: <0ff1c5ada3897be332052d5ecbc1a973bec185b1.camel@dubeyko.com>
Subject: Re: [PATCH v4] hfs: avoid reusing occupied CNIDs after deletion
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 24 Dec 2026 15:59:35 -0800
In-Reply-To: <20261224184921.772709-1-hengyul@cs.unc.edu>
References: <20261224184921.772709-1-hengyul@cs.unc.edu>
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

On Thu, 2026-12-24 at 13:49 -0500, Hengyu Liang wrote:
> Commit a06ec283e125 ("hfs: add logic of correcting a next unused
> CNID")
> made hfs_correct_next_unused_CNID() lower the next CNID after the
> newest file or directory is deleted. It takes the CNID of the last
> file or directory record in the catalog as the largest CNID in use.
>=20
> However, catalog records are sorted by parent ID and name, not by
> CNID. The last record may not have the largest CNID, so the next CNID
> can be one that is still in use. As of now, creating a file after
> deleting the newest one can fail with EEXIST.
> Commit 6592287869bf ("hfs: fix incorrect inode ID assignment in
> hfs_new_inode()") exposed this issue.
>=20
> The issue can be reproduced on a freshly formatted HFS volume with:
>=20
> =C2=A0=C2=A0=C2=A0 mkdir z
> =C2=A0=C2=A0=C2=A0 touch a b
> =C2=A0=C2=A0=C2=A0 rm b
> =C2=A0=C2=A0=C2=A0 touch c
>=20
> Without this change, the result is:
>=20
> =C2=A0=C2=A0=C2=A0 touch: cannot touch 'c': File exists
>=20
> With it, c is created.
>=20
> For each catalog node, keep in memory the largest CNID of the records
> in and below this node. The value of the root node is then the
> largest
> CNID in use. Adding a record raises the values of the nodes above it
> if needed. Removing a record can make these values invalid. An
> invalid
> value is computed again when it is needed.
>=20
> So the order of the records does not matter. No CNID in use is larger
> than the value of the root node, so this value + 1 is free.
>=20
> Fixes: a06ec283e125 ("hfs: add logic of correcting a next unused
> CNID")
> Cc: stable@vger.kernel.org
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
> ---
> Changes in v4, from Viacheslav's review of v3:
> - Add struct hfs_btree_level, and an array levels[] of it in struct
> =C2=A0 hfs_find_data. hfs_brec_find() saves the path from the root node t=
o
> =C2=A0 the leaf node in levels[]. hfs_btree_max_cnid() uses levels[] for
> its
> =C2=A0 own walk, so the uncomputed argument is removed.
> - hfs_brec_update_max_cnid() takes the parents of the leaf node from
> =C2=A0 levels[] and not from node->parent, so hfs_btree_drop_max_cnid() i=
s
> =C2=A0 removed.
> - hfs_brec_update_max_cnid() returns an error now. If max_cnid of the
> =C2=A0 leaf node cannot be computed, only the nodes of this path are set
> to
> =C2=A0 HFS_INVALID_CNID. hfs_brec_insert() returns this error.
> =C2=A0 hfs_brec_remove() ignores it, because the record is already
> removed.

I am afraid that returning this error from hfs_brec_insert() is not a
good idea. Please, see my comment in hfs_brec_insert().

> - hfs_brec_calc_max_cnid() uses switch (node->type), with one
> function
> =C2=A0 for leaf nodes and one for index nodes. Other node types are an
> =C2=A0 error.
> - The length of leaf records is checked as in
> =C2=A0 hfs_cat_validate_found_cnid(). Thread records are skipped. Other
> =C2=A0 record types are an error.
> - hfs_btree_max_cnid() returns the value, or HFS_INVALID_CNID on
> error.
> - Smaller changes: check the pointers in hfs_bnode_is_catalog_leaf(),
> =C2=A0 rename data to node_id, use keylen =3D=3D 0, add a comment on why
> =C2=A0 max_cnid of a parent is set to HFS_INVALID_CNID, remove the
> function
> =C2=A0 name from the comment of hfs_btree_max_cnid().
> - v3:
> https://lore.kernel.org/r/20261211174312.2170864-1-hengyul@cs.unc.edu
>=20
> Tested in KVM with KASAN on hfs for-next. Deleting 8000 files, newest
> first, takes 11.5 s without the patch and 0.34 s with it. A debug
> build
> compared every max_cnid in memory with the records after each change
> and found no mismatch.
>=20
> =C2=A0fs/hfs/bfind.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 6 +
> =C2=A0fs/hfs/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | 329
> ++++++++++++++++++++++++++++++++++++-
> =C2=A0fs/hfs/btree.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 50 +++++-
> =C2=A0fs/hfs/catalog.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 98 ++---------
> =C2=A0include/linux/hfs_common.h |=C2=A0=C2=A0 1 +
> =C2=A05 files changed, 394 insertions(+), 90 deletions(-)
>=20
> diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
> index 78c67b3205b8..14e28d53827f 100644
> --- a/fs/hfs/bfind.c
> +++ b/fs/hfs/bfind.c
> @@ -135,6 +135,10 @@ int hfs_brec_find(struct hfs_find_data *fd)
> =C2=A0	nidx =3D tree->root;
> =C2=A0	if (!nidx)
> =C2=A0		return -ENOENT;
> +	if (!is_hfs_btree_depth_valid(tree)) {
> +		pr_err("unexpected depth of B*Tree: %u\n", tree-
> >depth);
> +		return -EIO;
> +	}
> =C2=A0	height =3D tree->depth;
> =C2=A0	res =3D 0;
> =C2=A0	parent =3D 0;
> @@ -150,6 +154,8 @@ int hfs_brec_find(struct hfs_find_data *fd)
> =C2=A0		if (bnode->type !=3D (--height ? HFS_NODE_INDEX :
> HFS_NODE_LEAF))
> =C2=A0			goto invalid;
> =C2=A0		bnode->parent =3D parent;
> +		hfs_btree_level_init(&fd->levels[bnode->height - 1],
> nidx,
> +				=C2=A0=C2=A0=C2=A0=C2=A0 bnode->height);
> =C2=A0
> =C2=A0		res =3D __hfs_brec_find(bnode, fd);
> =C2=A0		if (!height)
> diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> index b8d68209fdb8..6f108cfecc0c 100644
> --- a/fs/hfs/brec.c
> +++ b/fs/hfs/brec.c
> @@ -62,6 +62,308 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16
> rec)
> =C2=A0	return retval;
> =C2=A0}
> =C2=A0
> +static inline bool hfs_bnode_is_catalog_leaf(struct hfs_bnode *node)
> +{
> +	if (!node || !node->tree)
> +		return false;
> +
> +	return node->tree->cnid =3D=3D HFS_CAT_CNID && node->type =3D=3D
> HFS_NODE_LEAF;

I think we can introduce generic helper hfs_bnode_is_leaf(). And we can
reuse it for other trees too.

> +}
> +
> +/*
> + * Compute max_cnid of a catalog leaf node: the largest CNID of its
> file and
> + * folder records, starting from HFS_FIRSTUSER_CNID - 1.
> + */
> +static int hfs_brec_leaf_max_cnid(struct hfs_bnode *node)
> +{
> +	u32 max_cnid =3D HFS_FIRSTUSER_CNID - 1;
> +	hfs_cat_rec rec;
> +	u16 off, len, keylen;
> +	int entryoffset;
> +	int entrylength;
> +	u32 found_cnid;
> +	int i;
> +
> +	for (i =3D 0; i < node->num_recs; i++) {
> +		len =3D hfs_brec_lenoff(node, i, &off);
> +		keylen =3D hfs_brec_keylen(node, i);
> +		if (keylen =3D=3D 0) {
> +			pr_err("fail to get the keylen: node_id %u,
> record index %d\n",
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 node->this, i);
> +			return -EFSCORRUPTED;
> +		}
> +
> +		entryoffset =3D off + keylen;
> +		entrylength =3D len - keylen;
> +
> +		if (entrylength <=3D 0 || (size_t)entrylength >
> sizeof(rec)) {
> +			pr_err("unexpected record length:
> entrylength %d\n",
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 entrylength);
> +			return -EFSCORRUPTED;
> +		}
> +
> +		hfs_bnode_read(node, &rec, entryoffset,
> entrylength);
> +
> +		switch (rec.type) {
> +		case HFS_CDR_DIR:
> +			if ((size_t)entrylength !=3D sizeof(struct
> hfs_cat_dir))
> +				return -EFSCORRUPTED;
> +			found_cnid =3D be32_to_cpu(rec.dir.DirID);
> +			break;
> +		case HFS_CDR_FIL:
> +			if ((size_t)entrylength !=3D sizeof(struct
> hfs_cat_file))
> +				return -EFSCORRUPTED;
> +			found_cnid =3D be32_to_cpu(rec.file.FlNum);
> +			break;
> +		case HFS_CDR_THD:
> +		case HFS_CDR_FTH:
> +			/* a thread record has no CNID of its own */
> +			continue;
> +		default:
> +			return -EFSCORRUPTED;
> +		}
> +
> +		max_cnid =3D max(max_cnid, found_cnid);
> +	}
> +
> +	node->max_cnid =3D max_cnid;
> +	return 0;
> +}
> +
> +/*
> + * An index record holds the node number of a child node, not a
> CNID, so
> + * max_cnid of a catalog index node is the largest max_cnid of its
> child
> + * nodes. The level of @node in @fd keeps the next record to look at
> and the
> + * largest max_cnid of the child nodes before it.
> + *
> + * If a record is left, set up the level below for its child node.
> The caller
> + * computes max_cnid of this child node first. If no record is left,
> max_cnid
> + * of @node is known.
> + */
> +static int hfs_brec_index_max_cnid(struct hfs_find_data *fd,
> +				=C2=A0=C2=A0 struct hfs_bnode *node)
> +{
> +	struct hfs_btree_level *level;
> +	u16 off, len, keylen;
> +	__be32 node_id;
> +
> +	if (node->height < 2)

It will be better to introduce some named constant for 2. And it will
be good to have comments that explain why namely 2.

> +		return -EFSCORRUPTED;
> +
> +	level =3D &fd->levels[node->height - 1];
> +
> +	if (level->rec >=3D node->num_recs) {
> +		node->max_cnid =3D level->max_cnid;

I am not sure that I follow why we need to assign max_cnid of the level
to node if level->rec >=3D node->num_recs?

> +		return 0;
> +	}
> +
> +	len =3D hfs_brec_lenoff(node, level->rec, &off);
> +	keylen =3D hfs_brec_keylen(node, level->rec);
> +	if (keylen =3D=3D 0 || keylen + sizeof(node_id) > len)
> +		return -EFSCORRUPTED;
> +
> +	hfs_bnode_read(node, &node_id, off + keylen,
> sizeof(node_id));
> +
> +	hfs_btree_level_init(&fd->levels[node->height - 2],
> +			=C2=A0=C2=A0=C2=A0=C2=A0 be32_to_cpu(node_id), node->height -
> 1);
> +	return 0;
> +}
> +
> +static int hfs_brec_calc_max_cnid(struct hfs_find_data *fd,
> +				=C2=A0 struct hfs_bnode *node)
> +{
> +	switch (node->type) {
> +	case HFS_NODE_LEAF:
> +		return hfs_brec_leaf_max_cnid(node);
> +
> +	case HFS_NODE_INDEX:
> +		return hfs_brec_index_max_cnid(fd, node);
> +
> +	default:
> +		return -EFSCORRUPTED;
> +	}
> +}
> +
> +/*
> + * A record has been added to or removed from the node of @fd. If it
> is a
> + * catalog leaf node, compute its max_cnid again and update max_cnid
> of the
> + * nodes above it. hfs_brec_find() has saved these nodes in the
> levels of @fd.
> + */
> +static int hfs_brec_update_max_cnid(struct hfs_find_data *fd)
> +{
> +	struct hfs_btree *tree =3D fd->tree;
> +	struct hfs_bnode *node =3D fd->bnode;
> +	struct hfs_bnode *parent;
> +	u32 old_max, new_max;
> +	unsigned int height;
> +	bool more;

I don't see real necessity in more variable here.

> +	int res;
> +
> +	if (!hfs_bnode_is_catalog_leaf(node))
> +		return 0;
> +
> +	old_max =3D node->max_cnid;
> +
> +	res =3D hfs_brec_leaf_max_cnid(node);
> +	if (res) {
> +		/* max_cnid of this path is not known anymore */
> +		node->max_cnid =3D HFS_INVALID_CNID;
> +		old_max =3D HFS_INVALID_CNID;
> +	}
> +
> +	new_max =3D node->max_cnid;
> +	if (!res && new_max =3D=3D old_max)
> +		return 0;
> +
> +	for (height =3D node->height + 1; height <=3D tree->depth;
> height++) {
> +		parent =3D hfs_bnode_find(tree, fd->levels[height -
> 1].node_id);
> +		if (IS_ERR(parent)) {
> +			/*
> +			 * This node is not in memory, so it has no
> max_cnid.
> +			 * The nodes above it still have to be
> updated.
> +			 */
> +			res =3D PTR_ERR(parent);
> +			continue;
> +		}

This comment is not correct. hfs_bnode_find() reads the node from the
disk if it is not in memory. So, an error here means an I/O error or a
corrupted node, not a node that is not in memory.

> +
> +		more =3D true;
> +		if (parent->max_cnid =3D=3D HFS_INVALID_CNID) {
> +			/* computed when it is needed */
> +		} else if (new_max > parent->max_cnid) {
> +			parent->max_cnid =3D new_max;
> +		} else if (old_max =3D=3D HFS_INVALID_CNID ||
> +			=C2=A0=C2=A0 (new_max < old_max && parent->max_cnid <=3D
> old_max)) {
> +			/*
> +			 * The largest CNID of the parent may have
> been in
> +			 * the leaf node. The right value is the
> largest
> +			 * max_cnid of all child nodes of the
> parent; it is
> +			 * computed when it is needed.
> +			 */
> +			parent->max_cnid =3D HFS_INVALID_CNID;
> +		} else {
> +			/* the parents do not change */
> +			more =3D false;
> +		}

A small thing: old_max is HFS_INVALID_CNID after every split of a leaf
node, and when a record is inserted into a leaf node that was read from
disk after the mount. In the insert case, this branch invalidates all
nodes up to the root without a reason. An insert can only raise the
largest CNID, so raising the parents (the previous branch) is enough.
Only remove needs this invalidation. It is not a correctness issue,
only additional work for the next hfs_btree_max_cnid(). You could pass
a flag to hfs_brec_update_max_cnid() to tell an insert from a remove.

> +
> +		hfs_bnode_put(parent);
> +
> +		if (!more)
> +			break;
> +	}
> +
> +	return res;
> +}
> +
> +/*
> + * Find the largest CNID of the file and folder records of the
> catalog tree.
> + * It is max_cnid of the root node. max_cnid is not stored on disk,
> so walk
> + * down to the nodes that do not have it and compute it from the
> bottom up.
> + * The levels of @fd keep the state of this walk; the path that
> + * hfs_brec_find() has saved there is overwritten.
> + *
> + * Return HFS_INVALID_CNID if the largest CNID cannot be found.
> + */
> +u32 hfs_btree_max_cnid(struct hfs_find_data *fd)
> +{
> +	struct hfs_btree *tree =3D fd->tree;
> +	struct hfs_btree_level *level;
> +	struct hfs_bnode *node;
> +	u32 max_cnid =3D HFS_FIRSTUSER_CNID - 1;
> +	unsigned int height =3D tree->depth;
> +	int res;
> +
> +	if (!tree->root)
> +		return max_cnid;
> +
> +	if (!is_hfs_btree_depth_valid(tree))
> +		return HFS_INVALID_CNID;
> +
> +	hfs_btree_level_init(&fd->levels[height - 1], tree->root,
> height);
> +
> +	while (height <=3D tree->depth) {
> +		level =3D &fd->levels[height - 1];
> +
> +		node =3D hfs_bnode_find(tree, level->node_id);
> +		if (IS_ERR(node))
> +			return HFS_INVALID_CNID;
> +
> +		res =3D 0;
> +		if (node->height !=3D level->height)
> +			res =3D -EFSCORRUPTED;
> +		else if (node->max_cnid =3D=3D HFS_INVALID_CNID)
> +			res =3D hfs_brec_calc_max_cnid(fd, node);
> +
> +		max_cnid =3D node->max_cnid;
> +		hfs_bnode_put(node);
> +
> +		if (res)
> +			return HFS_INVALID_CNID;
> +
> +		if (max_cnid =3D=3D HFS_INVALID_CNID) {
> +			/* a child node has to be computed first */
> +			height--;
> +			continue;
> +		}
> +
> +		/* this node is done: its parent takes the value */
> +		height++;
> +		if (height <=3D tree->depth) {
> +			level =3D &fd->levels[height - 1];
> +			level->max_cnid =3D max(level->max_cnid,
> max_cnid);
> +			level->rec++;
> +		}
> +	}
> +
> +	return max_cnid;
> +}
> +
> +/*
> + * hfs_brec_find() has stopped at an index node, because the key is
> smaller
> + * than the first key of the tree. The record goes to the first leaf
> node:
> + * save the path from the root node to this leaf node in the levels
> of @fd.
> + */
> +static int hfs_brec_first_leaf_path(struct hfs_find_data *fd)
> +{
> +	struct hfs_btree *tree =3D fd->tree;
> +	struct hfs_bnode *node;
> +	u32 nidx =3D tree->root;
> +	unsigned int height;
> +	u16 off, len, keylen;
> +	__be32 node_id;
> +
> +	if (!is_hfs_btree_depth_valid(tree))
> +		return -EIO;
> +
> +	for (height =3D tree->depth; height > 0; height--) {
> +		hfs_btree_level_init(&fd->levels[height - 1], nidx,
> height);
> +		if (height =3D=3D 1)
> +			break;
> +
> +		node =3D hfs_bnode_find(tree, nidx);
> +		if (IS_ERR(node))
> +			return PTR_ERR(node);
> +
> +		if (node->type !=3D HFS_NODE_INDEX || node->height !=3D
> height ||
> +		=C2=A0=C2=A0=C2=A0 node->num_recs =3D=3D 0) {
> +			hfs_bnode_put(node);
> +			return -EFSCORRUPTED;
> +		}
> +
> +		len =3D hfs_brec_lenoff(node, 0, &off);
> +		keylen =3D hfs_brec_keylen(node, 0);
> +		if (keylen =3D=3D 0 || keylen + sizeof(node_id) > len) {
> +			hfs_bnode_put(node);
> +			return -EFSCORRUPTED;
> +		}
> +
> +		hfs_bnode_read(node, &node_id, off + keylen,
> sizeof(node_id));
> +		nidx =3D be32_to_cpu(node_id);
> +		hfs_bnode_put(node);
> +	}
> +
> +	return 0;
> +}
> +
> =C2=A0int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32
> entry_len)
> =C2=A0{
> =C2=A0	struct hfs_btree *tree;
> @@ -70,7 +372,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void
> *entry, u32 entry_len)
> =C2=A0	int data_off, end_off;
> =C2=A0	int idx_rec_off, data_rec_off, end_rec_off;
> =C2=A0	__be32 cnid;
> -	int res;
> +	int res, err =3D 0;
> =C2=A0
> =C2=A0	tree =3D fd->tree;
> =C2=A0	if (!fd->bnode) {
> @@ -81,6 +383,10 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0			return PTR_ERR(node);
> =C2=A0		fd->bnode =3D node;
> =C2=A0		fd->record =3D -1;
> +
> +		res =3D hfs_brec_first_leaf_path(fd);
> +		if (res)
> +			return res;

hfs_brec_insert() is used for the extents tree too, and this function
doesn't check the tree. So, the extents tree gets additional node reads
and a new -EFSCORRUPTED case, but it has no max_cnid. I think it makes
sense to call it only for the catalog tree.

> =C2=A0	}
> =C2=A0	new_node =3D NULL;
> =C2=A0	key_len =3D (fd->search_key->key_len | 1) + 1;
> @@ -132,6 +438,12 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0skip:
> =C2=A0	hfs_bnode_write(node, fd->search_key, data_off, key_len);
> =C2=A0	hfs_bnode_write(node, entry, data_off + key_len, entry_len);
> +
> +	/* finish the change of the tree before returning this error
> */
> +	res =3D hfs_brec_update_max_cnid(fd);
> +	if (res)
> +		err =3D res;
> +

This is the issue. When hfs_brec_update_max_cnid() fails, the record
is already in the node, and hfs_brec_insert() finishes the change of
the tree. But the callers see an error and think that the record was
not inserted:

- hfs_cat_create(): if the insert of the thread record fails, it goes
  to err2, and the thread record stays in the catalog without any file
  or folder record. If the insert of the file/folder record fails, it
  goes to err1 and removes the thread record, but the file/folder
  record stays in the catalog, and dir->i_size is not incremented.
- hfs_cat_move(): the new record in the destination folder stays, but
  the old record is not removed. So, we have two records with the same
  CNID.

hfs_brec_leaf_max_cnid() fails if any record in the leaf node has a bad
type or length, not only the inserted one. It is easy to get with a
crafted image. And the create in this folder works without your patch.
I checked it in the VM: a fresh volume with the files "a" and "x", the
type of the record "x" changed to 0x7f, then "touch new":

  without the patch: touch succeeds;
  with the patch:    touch: cannot touch 'new': Structure needs
cleaning

Then I restored the type of "x" and ran fsck.hfs. Without the patch it
only reports "Master Directory Block needs minor repair". With the
patch it reports "Incorrect number of thread records", because the
thread record of "new" stayed in the catalog.

Please, treat this error in hfs_brec_insert() as you do it in
hfs_brec_remove(): ignore it. hfs_brec_update_max_cnid() has already
set the path to HFS_INVALID_CNID, so nothing is lost. If the leaf node
is really corrupted, hfs_btree_max_cnid() will report it when the value
is needed. An error could only be returned from hfs_brec_insert() if it
is detected before the node is changed.

> =C2=A0	hfs_bnode_dump(node);
> =C2=A0
> =C2=A0	/*
> @@ -185,7 +497,7 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		goto again;
> =C2=A0	}
> =C2=A0
> -	return 0;
> +	return err;
> =C2=A0}
> =C2=A0
> =C2=A0int hfs_brec_remove(struct hfs_find_data *fd)
> @@ -209,6 +521,14 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0	hfs_dbg("rec %d, len %d\n",
> =C2=A0		fd->record, fd->keylength + fd->entrylength);
> =C2=A0	if (!--node->num_recs) {
> +		/*
> +		 * The record is already removed, so an error here
> must not
> +		 * make the callers skip the rest of their work. A
> max_cnid
> +		 * that cannot be updated is not known anymore; it
> is
> +		 * computed again when it is needed.
> +		 */
> +		hfs_brec_update_max_cnid(fd);
> +
> =C2=A0		hfs_bnode_unlink(node);
> =C2=A0		if (!node->parent)
> =C2=A0			return 0;
> @@ -255,6 +575,9 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0	 */
> =C2=A0	hfs_bnode_write_u16(node, end_off, 0);
> =C2=A0
> +	/* the record is removed: ignore an error, as above */
> +	hfs_brec_update_max_cnid(fd);
> +
> =C2=A0	hfs_bnode_dump(node);
> =C2=A0	if (!fd->record)
> =C2=A0		hfs_brec_update_parent(fd);
> @@ -335,6 +658,8 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd)
> =C2=A0	}
> =C2=A0	new_node->num_recs =3D node->num_recs - num_recs;
> =C2=A0	node->num_recs =3D num_recs;
> +	/* the records that move to the new node may hold the
> largest CNID */
> +	node->max_cnid =3D HFS_INVALID_CNID;
> =C2=A0
> =C2=A0	new_rec_off =3D tree->node_size - rec_size;
> =C2=A0	new_off =3D HFS_BNODE_FIRST_REC_OFF;
> diff --git a/fs/hfs/btree.h b/fs/hfs/btree.h
> index 0c51849b437a..3681aec621ee 100644
> --- a/fs/hfs/btree.h
> +++ b/fs/hfs/btree.h
> @@ -49,7 +49,12 @@ struct hfs_btree {
> =C2=A0	int node_hash_cnt;
> =C2=A0};
> =C2=A0
> -/* A HFS BTree node in memory */
> +/*
> + * A HFS BTree node in memory
> + *
> + * @max_cnid: catalog tree: largest CNID in the records in and below
> the node,
> + *	HFS_INVALID_CNID if it has not been computed yet
> + */
> =C2=A0struct hfs_bnode {
> =C2=A0	struct hfs_btree *tree;
> =C2=A0
> @@ -61,6 +66,7 @@ struct hfs_bnode {
> =C2=A0	u16 num_recs;
> =C2=A0	u8 type;
> =C2=A0	u8 height;
> +	u32 max_cnid;
> =C2=A0
> =C2=A0	struct hfs_bnode *next_hash;
> =C2=A0	unsigned long flags;
> @@ -74,6 +80,29 @@ struct hfs_bnode {
> =C2=A0#define HFS_BNODE_NEW		1
> =C2=A0#define HFS_BNODE_DELETED	2
> =C2=A0
> +/* The largest depth of a b-tree that the levels of hfs_find_data
> can hold */
> +#define HFS_BTREE_MAX_DEPTH	16
> +
> +/*
> + * One level of a walk through a b-tree
> + *
> + * @node_id: node of this level
> + * @max_cnid: largest max_cnid found in the child nodes of the node
> so far
> + * @height: height of the node (1 for a leaf node)
> + * @rec: next record of the node to look at
> + */
> +struct hfs_btree_level {
> +	u32 node_id;
> +	u32 max_cnid;
> +	u16 height;
> +	u16 rec;
> +};
> +
> +/*
> + * @levels: nodes of the path from the root node to @bnode, set up
> by
> + *	hfs_brec_find(). The level of a node is levels[height - 1].
> + *	hfs_btree_max_cnid() keeps the state of its walk here
> instead.
> + */
> =C2=A0struct hfs_find_data {
> =C2=A0	btree_key *key;
> =C2=A0	btree_key *search_key;
> @@ -83,8 +112,26 @@ struct hfs_find_data {
> =C2=A0	int record;
> =C2=A0	int keyoffset, keylength;
> =C2=A0	int entryoffset, entrylength;
> +	struct hfs_btree_level levels[HFS_BTREE_MAX_DEPTH];

We add here 16 * 16 =3D=3D 256 bytes. It looks like making the struct
hfs_find_data more heavy that it is really necessary. It looks like
overkill. Do you really need to keep the info about all levels? Also,
not every tree has 16 levels.

The whole logic looks much better now. But I really worry that we are
making this structure more heavier now.

> =C2=A0};
> =C2=A0
> +static inline bool is_hfs_btree_depth_valid(struct hfs_btree *tree)
> +{
> +	if (!tree)
> +		return false;
> +
> +	return tree->depth > 0 && tree->depth <=3D
> HFS_BTREE_MAX_DEPTH;
> +}
> +
> +static inline void hfs_btree_level_init(struct hfs_btree_level
> *level,
> +					u32 node_id, u16 height)
> +{
> +	level->node_id =3D node_id;
> +	level->max_cnid =3D HFS_FIRSTUSER_CNID - 1;
> +	level->height =3D height;
> +	level->rec =3D 0;
> +}
> +
> =C2=A0static inline bool is_hfs_bnode_range_valid(struct hfs_find_data
> *fd,
> =C2=A0					=C2=A0=C2=A0=C2=A0 size_t expected_len)
> =C2=A0{
> @@ -142,6 +189,7 @@ extern u16 hfs_brec_lenoff(struct hfs_bnode
> *node, u16 rec, u16 *off);
> =C2=A0extern u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec);
> =C2=A0extern int hfs_brec_insert(struct hfs_find_data *fd, void *entry,
> u32 entry_len);
> =C2=A0extern int hfs_brec_remove(struct hfs_find_data *fd);
> +extern u32 hfs_btree_max_cnid(struct hfs_find_data *fd);
> =C2=A0
> =C2=A0/* bfind.c */
> =C2=A0extern int hfs_find_init(struct hfs_btree *tree, struct
> hfs_find_data *fd);
> diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
> index 5235189566bf..d14b4816699b 100644
> --- a/fs/hfs/catalog.c
> +++ b/fs/hfs/catalog.c
> @@ -276,13 +276,10 @@ void hfs_set_next_unused_CNID(struct
> super_block *sb,
> =C2=A0 * Correct the next unused CNID of Catalog Tree.
> =C2=A0 */
> =C2=A0static
> -int hfs_correct_next_unused_CNID(struct super_block *sb, u32 cnid)
> +int hfs_correct_next_unused_CNID(struct super_block *sb,
> +				 struct hfs_find_data *fd, u32 cnid)
> =C2=A0{
> -	struct hfs_btree *cat_tree;
> -	struct hfs_bnode *node;
> -	s64 leaf_head;
> -	s64 leaf_tail;
> -	s64 node_id;
> +	u32 max_cnid;
> =C2=A0
> =C2=A0	hfs_dbg("cnid %u, next_id %lld\n",
> =C2=A0		cnid, atomic64_read(&HFS_SB(sb)->next_id));
> @@ -292,88 +289,15 @@ int hfs_correct_next_unused_CNID(struct
> super_block *sb, u32 cnid)
> =C2=A0		return 0;
> =C2=A0	}
> =C2=A0
> -	cat_tree =3D HFS_SB(sb)->cat_tree;
> -	leaf_head =3D cat_tree->leaf_head;
> -	leaf_tail =3D cat_tree->leaf_tail;
> -
> -	if (leaf_head > leaf_tail) {
> -		pr_err("node is corrupted: leaf_head %lld, leaf_tail
> %lld\n",
> -			leaf_head, leaf_tail);
> -		return -ERANGE;
> -	}
> -
> -	node =3D hfs_bnode_find(cat_tree, leaf_tail);
> -	if (IS_ERR(node)) {
> -		pr_err("fail to find leaf node: node ID %lld\n",
> -			leaf_tail);
> -		return -ENOENT;
> +	max_cnid =3D hfs_btree_max_cnid(fd);
> +	if (max_cnid =3D=3D HFS_INVALID_CNID) {
> +		pr_err("fail to find the max CNID\n");
> +		return -EIO;
> =C2=A0	}

hfs_cat_delete() has already removed the file/folder record and the
thread record at this point. If this function returns -EIO,
hfs_unlink() returns the error without clear_nlink(), and the dentry
stays while the catalog has no record for it. The old code had the same
problem, but it read only the last leaf nodes. Now a corrupted leaf
node anywhere in the catalog makes every deletion of the newest file or
folder fail this way. The correction of the next CNID is only an
optimization. I think that it is better to keep next_id unchanged, to
print a warning, and to return 0 here.

> =C2=A0
> -	node_id =3D leaf_tail;
> -
> -	do {
> -		int i;
> -
> -		if (node_id !=3D leaf_tail) {
> -			node =3D hfs_bnode_find(cat_tree, node_id);
> -			if (IS_ERR(node))
> -				return -ENOENT;
> -		}
> -
> -		hfs_dbg("node %lld, leaf_tail %lld, leaf_head
> %lld\n",
> -			node_id, leaf_tail, leaf_head);
> -
> -		hfs_bnode_dump(node);
> -
> -		for (i =3D node->num_recs - 1; i >=3D 0; i--) {
> -			hfs_cat_rec rec;
> -			u16 off, len, keylen;
> -			int entryoffset;
> -			int entrylength;
> -			u32 found_cnid;
> -
> -			len =3D hfs_brec_lenoff(node, i, &off);
> -			keylen =3D hfs_brec_keylen(node, i);
> -			if (keylen =3D=3D 0) {
> -				pr_err("fail to get the keylen: "
> -					"node_id %lld, record index
> %d\n",
> -					node_id, i);
> -				return -EINVAL;
> -			}
> -
> -			entryoffset =3D off + keylen;
> -			entrylength =3D len - keylen;
> -
> -			if (entrylength > sizeof(rec)) {
> -				pr_err("unexpected record length: "
> -					"entrylength %d\n",
> -					entrylength);
> -				return -EINVAL;
> -			}
> -
> -			hfs_bnode_read(node, &rec, entryoffset,
> entrylength);
> -
> -			if (rec.type =3D=3D HFS_CDR_DIR) {
> -				found_cnid =3D
> be32_to_cpu(rec.dir.DirID);
> -				hfs_dbg("found_cnid %u\n",
> found_cnid);
> -				hfs_set_next_unused_CNID(sb, cnid,
> found_cnid);
> -				hfs_bnode_put(node);
> -				return 0;
> -			} else if (rec.type =3D=3D HFS_CDR_FIL) {
> -				found_cnid =3D
> be32_to_cpu(rec.file.FlNum);
> -				hfs_dbg("found_cnid %u\n",
> found_cnid);
> -				hfs_set_next_unused_CNID(sb, cnid,
> found_cnid);
> -				hfs_bnode_put(node);
> -				return 0;
> -			}
> -		}
> -
> -		node_id =3D node->prev;
> -		hfs_bnode_put(node);
> -
> -	} while (node_id >=3D leaf_head);
> -
> -	return -ENOENT;
> +	hfs_dbg("max_cnid %u\n", max_cnid);
> +	hfs_set_next_unused_CNID(sb, cnid, max_cnid);
> +	return 0;
> =C2=A0}
> =C2=A0
> =C2=A0/*
> @@ -427,7 +351,7 @@ int hfs_cat_delete(u32 cnid, struct inode *dir,
> const struct qstr *str)
> =C2=A0	inode_set_mtime_to_ts(dir, inode_set_ctime_current(dir));
> =C2=A0	mark_inode_dirty(dir);
> =C2=A0
> -	res =3D hfs_correct_next_unused_CNID(sb, cnid);
> +	res =3D hfs_correct_next_unused_CNID(sb, &fd, cnid);
> =C2=A0	if (res)
> =C2=A0		goto out;
> =C2=A0
> diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
> index 2e847d61f4b4..d9bf66481131 100644
> --- a/include/linux/hfs_common.h
> +++ b/include/linux/hfs_common.h
> @@ -137,6 +137,7 @@
> =C2=A0#define HFS_FLG_INVISIBLE	0x4000
> =C2=A0
> =C2=A0/* Some special File ID numbers */
> +#define HFS_INVALID_CNID	0	/* no valid CNID */

The comment "no valid CNID" sounds really confusing.

> =C2=A0#define HFS_POR_CNID		1	/* Parent Of the Root */
> =C2=A0#define HFSPLUS_POR_CNID	HFS_POR_CNID
> =C2=A0#define HFS_ROOT_CNID		2	/* ROOT directory */
>=20
> base-commit: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83

I tested v4 in a KASAN/lockdep VM on top of 2c73838e66db, without and
with the patch:

- The reproducer from the commit message: "touch c" fails without the
  patch and works with it.
- 1500 files in 4 folders, the newest file deleted and a new file
  created 50 times: 50 of 50 creates fail with EEXIST without the
  patch, none with it, and fsck.hfs is OK.
- 4000 files in 6 folders, 400 rounds of deleting a random file (every
  third round the newest one) and creating a new file, with
  drop_caches every 50 rounds: 381 of 400 creates fail without the
  patch, none with it. No duplicate inode numbers, fsck.hfs is OK.
- Deleting 3000 files, newest first: 0.79 s without the patch and
  0.13 s with it.
- No KASAN or lockdep reports.

So, the patch fixes the issue, and the approach is good. Could you
please send v5 with the error of hfs_brec_update_max_cnid() ignored in
hfs_brec_insert() and with hfs_correct_next_unused_CNID() not failing
hfs_cat_delete()?

Thanks,
Slava.
