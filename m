Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373732;
	b=LlZ0N6dQGOAbZw5OWXADsSyOWM6WCZHjRyHB1l7zD2xUeYLNT/0AZU7ZWs53XyxyRSOb
	 rVSQYyHQvI+oyiiPrc2JitM323exjH0mCkEXIVmVKbIO8zeU/HRI11/tZnR7yICWhVXCU
	 zlSmg+HmZyrvem21d6kNI8Cte2kCGDFFaJU58Xdp43PTVMn+Fqr1xAS2CHKEjfei3Dq/9
	 nV2sZoG4dzyg56VGRwX6ffQKPTfbbbkqEroK1GTUD3O7SsHrJlbERFEGMFj+GCmUOaJY9
	 T+vnG+bBqE7+ywUOvAU74Dw6LmiqmPGAYL1UkY8yP4+CWvkZyhRMVIwUqi5zXpvJpkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+ZMsWBUYgY2vC7uu4cgFktxnpvX83pusdmkgvmblFeQ=;
	b=Vsd0h1e+jR3np+ehgrxNYS8yuQqyhESk/x0Iok+a8DcDluAm+k2qVw6AbsHgotDzN4CP
	 xiAU2R+Mt0qCvJhfgq67eOLNO8kOz58MGvAC73X0UQKGilZZegSNIwOnEmUq6wzBGuo8f
	 NX0AhNvw5/x+17DY8lJUgSJmF2bLWo/IHp9/knzmmWFgCvfBQRkbNoqe9V7KSwOLFxgt1
	 P86aanKL2Fj147oh5UkSb/tdm5S4m2wtt6TKilt98pIZkE/jAJdoyi1d7b59q3vrzYpEa
	 m2+sqyaQATbyXSHAqK1l4pnxS7Et0vyuMIYE2lmTDYdzhdXZxpIplhcnjBtLSnNv16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JvF93Y7k;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B8A606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 22:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JvF93Y7k
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4c2da74c0so13438217b3.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 14:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797373730; x=1797978530; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ZMsWBUYgY2vC7uu4cgFktxnpvX83pusdmkgvmblFeQ=;
        b=JvF93Y7kn1rqMjZWzCmEHaaR2qbgGs9HPgNl83zXAPvYdcA0PyzcIZBrIBS9z3Yrrt
         jnXx1dbTXX9oWPPQWIDvw3y4sx1+4JaFdzEqXNsxo8xMz2J496II30VSh0rOOqP94BvH
         tHd907lZdYrK5v+EcsfpwaYGS2FDuphNIZIw034hnlGSj8wjPskKYn9OcabJfiGlMVBx
         5zmSR65lqt1W0m/pzWlEXRljnbRDtGs/M39gqIq9WhNSMuzPInARKPn6fXh1f3Px7Ig7
         l7Teix5lY/IucEz+L9OhnsJvrma4Sv/tdinthu+2bN81RUK2hK/k9GxLE+3T58ajBw7g
         JsGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373730; x=1797978530;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+ZMsWBUYgY2vC7uu4cgFktxnpvX83pusdmkgvmblFeQ=;
        b=SQSI+cRDGmcKvX21HAYahadLYzbNENh0/ruv+oG60i9Gd935hRvtF2VgXTdVF18oXO
         NO43KiFTjOq34U3eqyfk9WqeL86HFyybFBJ4+KS/D9CytFeo2wk6JCQkqCoe2mFpdYP+
         jnUm9yXib2RlnCzpcehTC1UY2eHQ8piW6DQ5T6c+VCn/H0/U60o4/Fn0QjKiSKc3nnxu
         YtCA1jEc3SXxDJM3Cv56A/Evdub5QNYaiuze+Bq1Ssn+6yVhSiRJjxbgilhEC3eTVOm/
         Xaqg+pLsZrz3ISa2SLj3aRtyCgJBeoRmRwig48cWHXESy+wXoguViBUtqsRaVfscONgk
         i+/g==
X-Forwarded-Encrypted: i=1; AL+hErFD6jGt65+i1MB7V3+PbaIHcNI7ETm4JH7bkkXBZ2AGp3zhs4XnQdNiiGTYWTkNhhvgzQeR5AmMOSCMp4W8@vger.kernel.org
X-Gm-Message-State: AB4q+uG3V57V8y4eBJ3Gv+DwcD8GG1ZagZwyKebmd8ScMiGaYhx/bDS0
	etyd30jxnbGb1xi5F8SCg8ruj0Tb6W4vQqp0jBepw7n+PQflVuTGGfs3KmrHe7D3NW0=
X-Gm-Gg: AZFdTZe17yVA2sQyjF374DbxTlqKl/CQ/vCWLR/bfrauSJIxc6NIKAk5hYJx9P2HcTR
	351VLlLqUly6apBMHR2N+fZysVhKllTg7lSr4tXntCufaKAOJDj4RcFDhPo2/2bSRvEIx+TmOtJ
	5Kox7Ii30FJYKjLH5k2BcD0jwMWxeHRrZZk613cxId4NSyd3vpbKkTMU/nloqoS5ytm/P7O3Yrv
	72wrY3kVFCkbNPbEgcEvZVPXE3AHofFkSnE6iz3+mdpS50MPVc+izKSsqWeiPTPxGjT9VJh4UJ4
	4TPeINWsRmsfq0TCFpAdOx5LaQbMJtcG/dCM+4hkvYB5LoV5IgHvDCUuUOsm4CyYYFe5IdS4qvP
	lN8jYIz0oZ/a9PU7EAJTHhUHYrBGhc7QCrPqC3t/7mRx1yiiFZsr9xZ2vbibGRCQpHZhtJr01Ui
	jsQ1H58mbo9pTBSZsLrcs/piFprs06GPSkZQaG/gxOdFyXCKcZvnMI+gs4Sl4YXQ6+RqBdffCYm
	+WeR0V4Idi+p/j01kfzWG404Wn4N7gzurpotUjdaN388uve7lUr2PPaBPm5kwX+ed8RtsxtBgNZ
	x8fjRE7kCwbuVihVXqT2QWAJaFPHgD5lyU2mseQcZD5ouAwdMxGh22W+IWCmIcCvztL0ZT2mGOn
	20atpFBIqnTpCBa8bx1SNRz+sBUBhcQHf41f/TvB65TsG951X7PoJcgNUvKNHRhp0cCTyfDEFc9
	P6vh1f7bGoxOmI9AZ1HKVTwtcambIBZj9k7vS02w==
X-Received: by 2002:a05:690c:e185:20b0:8b7:a3d6:3413 with SMTP id 00721157ae682-8b7bf25819emr68207b3.12.1797373730382;
        Tue, 15 Dec 2026 14:28:50 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:98a2:b0d2:672c:983? ([2600:1700:6476:1430:98a2:b0d2:672c:983])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a84634e9sm15727187b3.32.2026.12.15.14.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:28:49 -0800 (PST)
Message-ID: <5c95b15019a6a446deb05c83a20461213388c0f1.camel@dubeyko.com>
Subject: Re: [PATCH v3] hfs: avoid reusing occupied CNIDs after deletion
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 15 Dec 2026 14:28:47 -0800
In-Reply-To: <20261211174312.2170864-1-hengyul@cs.unc.edu>
References: <20261211174312.2170864-1-hengyul@cs.unc.edu>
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

On Fri, 2026-12-11 at 12:43 -0500, Hengyu Liang wrote:
> Commit a06ec283e125 ("hfs: add logic of correcting a next unused
> CNID")
> made hfs_correct_next_unused_CNID() lower the next CNID after the
> newest file or directory is deleted. It takes the CNID of the last
> file or directory record in the catalog as the largest CNID in use.
>=20
> However, catalog records are sorted by parent ID and name, not by
> CNID, so the next CNID can be one that is still in use. As of now,
> creating a file after deleting the newest one can fail with EEXIST.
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
> Keep the largest CNID of the records in and below each catalog node
> in memory, in leaf nodes and in index nodes, so that the root node
> gives the largest CNID in use. Adding a record raises it in the nodes
> above, and removing the record with the largest CNID makes them
> compute it again.
>=20
> Fixes: a06ec283e125 ("hfs: add logic of correcting a next unused
> CNID")
> Cc: stable@vger.kernel.org
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
> ---
> Changes in v3, from Viacheslav's review of v2:
> - max_cnid =3D=3D HFS_INVALID_CNID (new constant) means "not computed
> yet",
> =C2=A0 instead of the HFS_BNODE_MAX_CNID flag; computed values start from
> =C2=A0 HFS_FIRSTUSER_CNID - 1.
> - Read the record as hfs_cat_rec; inline helper for the catalog leaf
> =C2=A0 node check.
> - No insert argument: the leaf's value is computed again after the
> =C2=A0 change and compared with the old one; the walk up is bounded by th=
e
> =C2=A0 tree height.
> - -EFSCORRUPTED, struct comment in one place, @child renamed to
> =C2=A0 @uncomputed, empty lines; the `<` check is unchanged.
> - v2:
> https://lore.kernel.org/r/20261112110128.4082071-1-hengyul@cs.unc.edu
>=20
> Tested in KVM with KASAN on hfs for-next: deleting 8000 files newest
> first takes 11.9 s without the patch and 0.43 s with it, and a debug
> build that compares every cached value with the records after each
> change found no mismatch.
>=20
> =C2=A0fs/hfs/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | 198
> +++++++++++++++++++++++++++++++++++++
> =C2=A0fs/hfs/btree.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 9 +-
> =C2=A0fs/hfs/catalog.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 94 ++----------------
> =C2=A0include/linux/hfs_common.h |=C2=A0=C2=A0 1 +
> =C2=A04 files changed, 215 insertions(+), 87 deletions(-)
>=20
> diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> index 1ca1ee9f73ef..72e2ad43142f 100644
> --- a/fs/hfs/brec.c
> +++ b/fs/hfs/brec.c
> @@ -62,6 +62,199 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16
> rec)
> =C2=A0	return retval;
> =C2=A0}
> =C2=A0
> +static inline bool hfs_bnode_is_catalog_leaf(struct hfs_bnode *node)
> +{
> +	return node->tree->cnid =3D=3D HFS_CAT_CNID && node->type =3D=3D
> HFS_NODE_LEAF;

I would like to check that node and node->tree is valid pointers for
any case.

> +}
> +
> +/*
> + * Compute max_cnid of a catalog node: the largest CNID of the file
> and
> + * directory records of a leaf node, or the largest max_cnid of the
> children
> + * of an index node, starting from HFS_FIRSTUSER_CNID - 1. An index
> record
> + * holds the node number of a child, not a CNID. If a child has no
> max_cnid
> + * yet, return its node number in @uncomputed instead, so that the
> caller
> + * computes that child first.
> + */
> +static int hfs_brec_calc_max_cnid(struct hfs_bnode *node, u32
> *uncomputed)

I do not very like this uncomputed argument. Could we rework it? Maybe,
we need to keep it into some structure that is not currently argument
here?=20

> +{
> +	struct hfs_bnode *cnode;

I don't if it's better. But, maybe, found_node?

> +	u32 max_cnid =3D HFS_FIRSTUSER_CNID - 1;
> +	hfs_cat_rec rec;
> +	u16 off, len, keylen;
> +	__be32 data;

You are extracting node ID. So, node ID will be better than data name.
Because, who knows what is data?

> +	int i;
> +
> +	for (i =3D 0; i < node->num_recs; i++) {
> +		len =3D hfs_brec_lenoff(node, i, &off);
> +		keylen =3D hfs_brec_keylen(node, i);
> +		if (!keylen || keylen + sizeof(data) > len)

keylen =3D=3D 0?

> +			return -EFSCORRUPTED;
> +
> +		off +=3D keylen;
> +		len -=3D keylen;
> +
> +		if (node->type =3D=3D HFS_NODE_LEAF) {
> +			hfs_bnode_read(node, &rec, off,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 min_t(u16, len,
> sizeof(rec)));

Is it some error processing?

> +
> +			switch (rec.type) {
> +			case HFS_CDR_DIR:
> +				if (len < sizeof(rec.dir))

Do we have some check already for this?

> +					return -EFSCORRUPTED;
> +				max_cnid =3D max(max_cnid,
> be32_to_cpu(rec.dir.DirID));
> +				break;
> +			case HFS_CDR_FIL:
> +				if (len < sizeof(rec.file))

Ditto.

> +					return -EFSCORRUPTED;
> +				max_cnid =3D max(max_cnid,
> be32_to_cpu(rec.file.FlNum));
> +				break;

Do we need default case here?

> +			}

Should we consider this logic as a function?=20

> +
> +			continue;

This flow looks bad for my taste. Let's have something like this:

switch (node->type) {
case HFS_NODE_LEAF:
   <logic>
   break;

case HFS_NODE_INDEX:
   <logic>
   break;

default:
   return error;
}

> +		}
> +
> +		hfs_bnode_read(node, &data, off, sizeof(data));
> +		cnode =3D hfs_bnode_find(node->tree,
> be32_to_cpu(data));
> +		if (IS_ERR(cnode))
> +			return PTR_ERR(cnode);
> +
> +		if (cnode->height !=3D node->height - 1) {
> +			hfs_bnode_put(cnode);
> +			return -EFSCORRUPTED;
> +		}
> +
> +		if (cnode->max_cnid =3D=3D HFS_INVALID_CNID) {
> +			cnode->parent =3D node->this;
> +			*uncomputed =3D cnode->this;

I still don't quite follow what this uncomputed means.

> +			hfs_bnode_put(cnode);
> +			return 0;
> +		}

Should we consider this logic as a function?=20

> +
> +		max_cnid =3D max(max_cnid, cnode->max_cnid);
> +		hfs_bnode_put(cnode);
> +	}
> +
> +	node->max_cnid =3D max_cnid;
> +	return 0;
> +}
> +
> +/* Forget max_cnid of all nodes of the tree */
> +static void hfs_btree_drop_max_cnid(struct hfs_btree *tree)

When do we need this logic? Which case require this?

> +{
> +	struct hfs_bnode *node;
> +	int i;
> +
> +	spin_lock(&tree->hash_lock);
> +	for (i =3D 0; i < NODE_HASH_SIZE; i++) {
> +		for (node =3D tree->node_hash[i]; node; node =3D node-
> >next_hash)
> +			node->max_cnid =3D HFS_INVALID_CNID;
> +	}
> +	spin_unlock(&tree->hash_lock);
> +}
> +
> +/*
> + * Records have been added to or removed from @node. If it is a
> catalog leaf
> + * node, compute its max_cnid again and update max_cnid of its
> parents: a
> + * larger value raises it, and a parent that may have lost its
> largest CNID
> + * has to compute it again.
> + */
> +static void hfs_brec_update_max_cnid(struct hfs_bnode *node)

Can we survive without returning error?

> +{
> +	struct hfs_btree *tree =3D node->tree;
> +	u32 old_max =3D node->max_cnid;
> +	u32 new_max, uncomputed, this, parent;

Ditto. This uncomputed...

> +	unsigned int height;
> +	bool more;
> +
> +	if (!hfs_bnode_is_catalog_leaf(node))
> +		return;
> +
> +	if (hfs_brec_calc_max_cnid(node, &uncomputed)) {

Ditto. This uncomputed...

> +		hfs_btree_drop_max_cnid(tree);

Why should we drop everything? If we cannot calculate, then it sounds
like serious issue. No?

> +		return;
> +	}
> +
> +	new_max =3D node->max_cnid;
> +	if (new_max =3D=3D old_max)

If there is no change, then why have we done the searching of new max
CNID?

> +		return;
> +
> +	this =3D node->this;
> +	parent =3D node->parent;
> +
> +	for (height =3D node->height + 1; height <=3D tree->depth &&
> parent; height++) {
> +		node =3D hfs_bnode_find(tree, parent);
> +		if (IS_ERR(node))
> +			break;
> +
> +		more =3D true;
> +		if (node->max_cnid =3D=3D HFS_INVALID_CNID) {
> +			/* computed when it is needed */
> +		} else if (new_max > node->max_cnid) {
> +			node->max_cnid =3D new_max;
> +		} else if (old_max =3D=3D HFS_INVALID_CNID ||
> +			=C2=A0=C2=A0 (new_max < old_max && node->max_cnid <=3D
> old_max)) {
> +			/* the leaf node may have held the largest
> CNID */
> +			node->max_cnid =3D HFS_INVALID_CNID;

If we have valid max CNID, then why have we changed it to
HFS_INVALID_CNID?

> +		} else {
> +			/* the parents do not change */
> +			more =3D false;
> +		}
> +
> +		this =3D node->this;
> +		parent =3D node->parent;
> +		hfs_bnode_put(node);
> +
> +		if (!more || this =3D=3D tree->root)
> +			return;
> +	}
> +
> +	/* a parent could not be reached */
> +	if (this !=3D tree->root)
> +		hfs_btree_drop_max_cnid(tree);

Ditto. Why?

> +}
> +
> +/*
> + * hfs_btree_max_cnid()

This is useless. Let's remove it.

> + *
> + * Find the largest CNID of the file and directory records of the
> catalog
> + * tree. It is max_cnid of the root node. max_cnid is not stored on
> disk,
> + * so walk down to the nodes that do not have it and compute it from
> the
> + * bottom up.
> + */
> +int hfs_btree_max_cnid(struct hfs_btree *tree, u32 *max_cnid)

Why not return max_cnid? If we have error, then we can return
HFS_INVALID_CNID.

> +{
> +	struct hfs_bnode *node;
> +	u32 nidx =3D tree->root;
> +	u32 uncomputed;

Ditto. This uncomputed...

Thanks,
Slava.

> +	int res =3D 0;
> +
> +	*max_cnid =3D HFS_FIRSTUSER_CNID - 1;
> +
> +	while (nidx && !res) {
> +		node =3D hfs_bnode_find(tree, nidx);
> +		if (IS_ERR(node))
> +			return PTR_ERR(node);
> +
> +		uncomputed =3D 0;
> +		if (node->max_cnid =3D=3D HFS_INVALID_CNID)
> +			res =3D hfs_brec_calc_max_cnid(node,
> &uncomputed);
> +
> +		if (res || uncomputed) {
> +			nidx =3D uncomputed;
> +		} else if (nidx =3D=3D tree->root) {
> +			*max_cnid =3D node->max_cnid;
> +			nidx =3D 0;
> +		} else {
> +			/* a node that was read again has lost its
> parent */
> +			nidx =3D node->parent ? node->parent : tree-
> >root;
> +		}
> +
> +		hfs_bnode_put(node);
> +	}
> +
> +	return res;
> +}
> +
> =C2=A0int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32
> entry_len)
> =C2=A0{
> =C2=A0	struct hfs_btree *tree;
> @@ -131,6 +324,7 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0skip:
> =C2=A0	hfs_bnode_write(node, fd->search_key, data_off, key_len);
> =C2=A0	hfs_bnode_write(node, entry, data_off + key_len, entry_len);
> +	hfs_brec_update_max_cnid(node);
> =C2=A0	hfs_bnode_dump(node);
> =C2=A0
> =C2=A0	/*
> @@ -195,6 +389,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0	hfs_dbg("rec %d, len %d\n",
> =C2=A0		fd->record, fd->keylength + fd->entrylength);
> =C2=A0	if (!--node->num_recs) {
> +		hfs_brec_update_max_cnid(node);
> =C2=A0		hfs_bnode_unlink(node);
> =C2=A0		if (!node->parent)
> =C2=A0			return 0;
> @@ -240,6 +435,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0	 * Remove the obsolete offset to free space.
> =C2=A0	 */
> =C2=A0	hfs_bnode_write_u16(node, end_off, 0);
> +	hfs_brec_update_max_cnid(node);
> =C2=A0
> =C2=A0	hfs_bnode_dump(node);
> =C2=A0	if (!fd->record)
> @@ -322,6 +518,8 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd)
> =C2=A0	}
> =C2=A0	new_node->num_recs =3D node->num_recs - num_recs;
> =C2=A0	node->num_recs =3D num_recs;
> +	/* the records that move to the new node may hold the
> largest CNID */
> +	node->max_cnid =3D HFS_INVALID_CNID;
> =C2=A0
> =C2=A0	new_rec_off =3D tree->node_size - rec_size;
> =C2=A0	new_off =3D node_desc_size;
> diff --git a/fs/hfs/btree.h b/fs/hfs/btree.h
> index 1f703f2c53d8..926b51606dde 100644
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
> @@ -140,6 +146,7 @@ extern u16 hfs_brec_lenoff(struct hfs_bnode
> *node, u16 rec, u16 *off);
> =C2=A0extern u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec);
> =C2=A0extern int hfs_brec_insert(struct hfs_find_data *fd, void *entry,
> u32 entry_len);
> =C2=A0extern int hfs_brec_remove(struct hfs_find_data *fd);
> +extern int hfs_btree_max_cnid(struct hfs_btree *tree, u32
> *max_cnid);
> =C2=A0
> =C2=A0/* bfind.c */
> =C2=A0extern int hfs_find_init(struct hfs_btree *tree, struct
> hfs_find_data *fd);
> diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
> index 490c5e130da3..d650ae8e72c3 100644
> --- a/fs/hfs/catalog.c
> +++ b/fs/hfs/catalog.c
> @@ -271,11 +271,8 @@ void hfs_set_next_unused_CNID(struct super_block
> *sb,
> =C2=A0static
> =C2=A0int hfs_correct_next_unused_CNID(struct super_block *sb, u32 cnid)
> =C2=A0{
> -	struct hfs_btree *cat_tree;
> -	struct hfs_bnode *node;
> -	s64 leaf_head;
> -	s64 leaf_tail;
> -	s64 node_id;
> +	u32 max_cnid;
> +	int res;
> =C2=A0
> =C2=A0	hfs_dbg("cnid %u, next_id %lld\n",
> =C2=A0		cnid, atomic64_read(&HFS_SB(sb)->next_id));
> @@ -285,88 +282,13 @@ int hfs_correct_next_unused_CNID(struct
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
> -	}
> -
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
> +	res =3D hfs_btree_max_cnid(HFS_SB(sb)->cat_tree, &max_cnid);
> +	if (res)
> +		return res;
> =C2=A0
> -	return -ENOENT;
> +	hfs_dbg("max_cnid %u\n", max_cnid);
> +	hfs_set_next_unused_CNID(sb, cnid, max_cnid);
> +	return 0;
> =C2=A0}
> =C2=A0
> =C2=A0/*
> diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
> index eb119a1c565f..8604869cd4e2 100644
> --- a/include/linux/hfs_common.h
> +++ b/include/linux/hfs_common.h
> @@ -135,6 +135,7 @@
> =C2=A0#define HFS_FLG_INVISIBLE	0x4000
> =C2=A0
> =C2=A0/* Some special File ID numbers */
> +#define HFS_INVALID_CNID	0	/* no valid CNID */
> =C2=A0#define HFS_POR_CNID		1	/* Parent Of the Root */
> =C2=A0#define HFSPLUS_POR_CNID	HFS_POR_CNID
> =C2=A0#define HFS_ROOT_CNID		2	/* ROOT directory */
>=20
> base-commit: d536283b12c4597f8fc8cc65a034edb8753a9880
