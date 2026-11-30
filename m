Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080871;
	b=N+QAZKzNw5MTm7ph29VALcQ7jMyYgpHx3gWRrTB7hG7BnCZSucDbhadIdbEVh0ikXElQ
	 9S193Nd5TOAEvhOYGH/fOOPzDDz/jHFkXKATYrg8NoJvd1TCoQqG6B8qs4JPfg5X9n6SA
	 I2m/lUul32yLolmrwSgj7Xwznvc764iPEr6ThMvxrVTgrI3NVcPcijHRuPtAnFdeilefc
	 xm74eY4inelEvB4vIvlLodKh3cfy09NPMExrPYkZu07llUTITIPkNfZdMcUTh/6+HzAQh
	 lXFtkgVs5yCH7E4PvyA/y4wrfhQnRoFUyTu9sPyGjjumpu5vsPJNGINjTwLvuA3mxGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=OFORrtoHPTGHRE3DBUOSCTwwE1bJIS6+e4hMMpCP1SY=;
	b=aJbZ+OF3ruBLOY+vSb0WmZln22lekcRly+R0yGe3dSmthCkMI2gXkOBDvBQ8UV5Z4FNF
	 X6zgJ7aBUfVM61fj4PxX1zK202Uewz5ZwdJv1JcHP9lB909oNy63NY0bOWQFR/qHcbotD
	 uQQ4cSRPcZrDayzuh/e/isnYTolbyNBUUXw21XcgCkHQqwi0Hm5TkAkot/IKBfk1w1e7E
	 eAS/0qmoK4A7c3e9EJNibmXSqplnyy7y3Kn1x+cX2qsKniXl1DV1eGUxUqCnFzLChXnYo
	 eI8Jt7e1IElPj8j8sTna836IuqUm5eKAPsV2og7YjQ8aDbfQwpKKXf0KHN6teC+g3og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lCoyTl9n;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299AF606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 23:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lCoyTl9n
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67dabd38cdfso11390614d50.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 15:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796080869; x=1796685669; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OFORrtoHPTGHRE3DBUOSCTwwE1bJIS6+e4hMMpCP1SY=;
        b=lCoyTl9nyKPQ3GYv4QRIAzSEJBpejxwlJgytQO0QmiVVB7vOiIci5QERLKvD1Q6rMe
         xbBxaZUgeKYQjBkZ+P8d0XccutOf1z4jFttWKc6pxRvSPK8wV+NnFTT7evGdK3sBy8zc
         K6RPGTTtdyEIyrKEr6wPV0dJM2F6P5V+I713ZR9oc1dbQ2OST2r481WLLLKNdMDd9HVs
         21GD+z4GfYAvOGCxKf9Uki4Vu5UPN4qf2CQ9jyCfDjW7Ym843XAm4SuGzI/x02is2Eks
         3q0mbciLrb/ZJqS6fY10EBo1KLUAqasFEZ7ihhm4uqsb+Pk2T5QJRNqMXlJ6xNghfu6q
         sfTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796080869; x=1796685669;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OFORrtoHPTGHRE3DBUOSCTwwE1bJIS6+e4hMMpCP1SY=;
        b=gpr7P98dR6TPaqtISzkxnrtPHiCUJqXJJ0X67xkKenTcriqVRJdaISvVo+gf1jBuVC
         XaQb9Zn5aAHVJnerVIWKzTPJUdejBgUHZjOpI/N0WzbANmVaihjT1NOpFsFe/BYLBo5/
         fkB6pl5xVy/tRu1m77Lm+WtSvLmqNwBsuiFGKq7tM4DvPdEt6OyjnxsVo9p290hA8iA/
         p5hGkbV2iZ70XT1snZmHPnqBWeVL1GKdHOUdi8OKf3b/ngX5GP5T/qbB4TeVWRtmWuvy
         xNcZq9AhRdB19W8w4eoTGGoES8ejzv0eXPcnjdL78tdOooS+lYNO63IciL6fMzxExQvS
         wkxQ==
X-Gm-Message-State: APuU4Z+vSJG0yK/LQSNLIfhaprqdw0dJVrXTRnW/RBrLyBcterzz3QjD
	UjVZUoCXThbIxAQsC+QyneU7GuRX3K0PnXu92fNW6Cya/s4OG7phBaDmP0tyupZaGLw=
X-Gm-Gg: AZFdTZdd68nzjRXtcKIbrqBDCSKtB9I/8qQoP4ZtKtyfouwrWcRcesiPu72DgsBirhg
	y0FbqtopA3pzLTOa7ycxOyqiYhbQKqRsb6ybstN710fd9efT4Jl+EaK0Fk4Nzr9lioS7VsR0fVL
	c3kMQuLNYOChyC0If0u4p2fl2NBxurGCFVBg/RjUA6L47FsvrqAx+Dd8S3X0Icy6PNjnVoWqWOC
	MG95dDNhfTzMHt9ok8hi+RUr/E2DnqqoeZ1jX7vvFF3l5L2ffWxmSu5u0GVVTsRGcpIo3FIF6OZ
	F9ijHg0UxvJ1U8Hd17Pcyur/o+xhEOBV5BJHVFYieF3C5RxueWCmvYyUqDBuvzOXc3RQXgN/aNq
	q7akW9nuebZ4Oq98ztR9PzvrmvzaWxm6+9WFOB1+otE0EkE3m20689W23rN2nmwHhZ2SJIr3yAd
	l8zxAYFwJuiW5QsaibOTiId0R2/NejsUhktefRsK/R+fC+03tSvuraeTaZN4lSZdXDCH+u1bcbF
	rVm7v4W5k8zhqM+2wRxOsWFa1h7m3jJE85/Qvht01cOjNG3mp+1Mmm8snRMfR9QFTvwpulpuMtL
	aCNNxMs1/JiD+Oztyj4Iu6/va52GzAV+lhSdtWTs1XdZVseSnaqzREv5AVzlkyEPktp8rTHfmMc
	kz99XkuWYkU0nB6YUFBxJgRghPOQFW7mc+rCt01exu6J8xyWA0rPYsfQOh1GWHL5CHH/Gh+lTDl
	iuA70u42oUsVJS7weVj/PA4BpZKy2HbomL
X-Received: by 2002:a05:690e:1202:b0:67c:199a:5553 with SMTP id 956f58d0204a3-67df43cddbcmr15278040d50.37.1796080869026;
        Mon, 30 Nov 2026 15:21:09 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:6296:81e6:c:6227? ([2600:1700:6476:1430:6296:81e6:c:6227])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3394796sm15894553d50.17.2026.11.30.15.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:21:08 -0800 (PST)
Message-ID: <f309294b4f7a7584914479d68d8f52f4c9fb0151.camel@dubeyko.com>
Subject: Re: [PATCH v4 3/3] hfs/hfsplus: name the node descriptor size and
 the first record offset
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ozgun Kultekin <ozgunkultekin@gmail.com>, glaubitz@physik.fu-berlin.de, 
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org, yangguikun19@qq.com,
 stable@vger.kernel.org
Date: Mon, 30 Nov 2026 15:21:07 -0800
In-Reply-To: <20261127045416.1160-4-ozgunkultekin@gmail.com>
References: <20261119005943.37851-1-ozgunkultekin@gmail.com>
	 <20261127045416.1160-1-ozgunkultekin@gmail.com>
	 <20261127045416.1160-4-ozgunkultekin@gmail.com>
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

On Thu, 2026-11-26 at 20:54 -0800, Ozgun Kultekin wrote:
> Both drivers spell the size of struct hfs_bnode_desc, which is also
> the
> offset of record 0 in a node, in several ways: the literal 14 in
> brec.c
> and btree.c, a local node_desc_size in hfsplus hfs_bnode_split(),
> local
> desc_size variables in hfsplus_fs.h, and sizeof(struct
> hfs_bnode_desc)
> in bnode.c, btree.c and hfsplus/xattr.c.
>=20
> Add two names next to the structure: HFS_BNODE_DESC_SIZE for the size
> and HFS_BNODE_FIRST_REC_OFF for the offset of record 0, and use them
> everywhere. In hfs_btree_inc_height() keep the offset of the child
> pointer in a local variable and write its length as sizeof(cnid)
> instead of 4. Align the conditions next to the changed lines.
>=20
> No functional change.
>=20
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
> ---
> v4: moved to the end of the series without Cc: stable, since
> =C2=A0=C2=A0=C2=A0 include/linux/hfs_common.h only exists since v6.19. Se=
cond name
> =C2=A0=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF for offset uses, node_desc_siz=
e,
> =C2=A0=C2=A0=C2=A0 desc_size and sizeof(struct hfs_bnode_desc) converted =
too, local
> =C2=A0=C2=A0=C2=A0 cnid_off and sizeof(cnid) in hfs_btree_inc_height(), l=
ine breaks
> =C2=A0=C2=A0=C2=A0 after "=3D" and condition alignment as suggested by Vi=
acheslav.
> v3:
> https://lore.kernel.org/all/20261119005943.37851-2-ozgunkultekin@gmail.co=
m/
> ---
> =C2=A0fs/hfs/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +-
> =C2=A0fs/hfs/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | 45 ++++++++++++++++++-------------
> =C2=A0fs/hfs/btree.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 9 ++++---
> =C2=A0fs/hfsplus/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 2 +-
> =C2=A0fs/hfsplus/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 55 +++++++++++++++++++++---------------
> --
> =C2=A0fs/hfsplus/btree.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 9 ++++---
> =C2=A0fs/hfsplus/hfsplus_fs.h=C2=A0=C2=A0=C2=A0 |=C2=A0 8 +++---
> =C2=A0fs/hfsplus/xattr.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 6 ++---
> =C2=A0include/linux/hfs_common.h |=C2=A0 6 +++++
> =C2=A09 files changed, 82 insertions(+), 60 deletions(-)
>=20
> diff --git a/fs/hfs/bnode.c b/fs/hfs/bnode.c
> index 23ad1a565..5eb38b5a5 100644
> --- a/fs/hfs/bnode.c
> +++ b/fs/hfs/bnode.c
> @@ -426,7 +426,7 @@ struct hfs_bnode *hfs_bnode_find(struct hfs_btree
> *tree, u32 num)
> =C2=A0
> =C2=A0	rec_off =3D tree->node_size - 2;
> =C2=A0	off =3D hfs_bnode_read_u16(node, rec_off);
> -	if (off !=3D sizeof(struct hfs_bnode_desc))
> +	if (off !=3D HFS_BNODE_FIRST_REC_OFF)
> =C2=A0		goto node_error;
> =C2=A0	for (i =3D 1; i <=3D node->num_recs; off =3D next_off, i++) {
> =C2=A0		rec_off -=3D 2;
> diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> index 84da30f65..b488cccfa 100644
> --- a/fs/hfs/brec.c
> +++ b/fs/hfs/brec.c
> @@ -157,8 +157,8 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		entry_len =3D sizeof(cnid);
> =C2=A0
> =C2=A0		/* get index key */
> -		hfs_bnode_read_key(new_node, fd->search_key, 14,
> -				=C2=A0=C2=A0 fd->key_capacity);
> +		hfs_bnode_read_key(new_node, fd->search_key,
> +				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> =C2=A0		__hfs_brec_find(fd->bnode, fd);
> =C2=A0
> =C2=A0		hfs_bnode_put(new_node);
> @@ -282,7 +282,7 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd)
> =C2=A0		return next_node;
> =C2=A0	}
> =C2=A0
> -	size =3D tree->node_size / 2 - node->num_recs * 2 - 14;
> +	size =3D tree->node_size / 2 - node->num_recs * 2 -
> HFS_BNODE_DESC_SIZE;
> =C2=A0	old_rec_off =3D tree->node_size - 4;
> =C2=A0	num_recs =3D 1;
> =C2=A0	for (;;) {
> @@ -312,14 +312,14 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd)
> =C2=A0		hfs_bnode_get(new_node);
> =C2=A0		fd->bnode =3D new_node;
> =C2=A0		fd->record -=3D num_recs;
> -		fd->keyoffset -=3D data_start - 14;
> -		fd->entryoffset -=3D data_start - 14;
> +		fd->keyoffset -=3D data_start -
> HFS_BNODE_FIRST_REC_OFF;
> +		fd->entryoffset -=3D data_start -
> HFS_BNODE_FIRST_REC_OFF;
> =C2=A0	}
> =C2=A0	new_node->num_recs =3D node->num_recs - num_recs;
> =C2=A0	node->num_recs =3D num_recs;
> =C2=A0
> =C2=A0	new_rec_off =3D tree->node_size - 2;
> -	new_off =3D 14;
> +	new_off =3D HFS_BNODE_FIRST_REC_OFF;
> =C2=A0	size =3D data_start - new_off;
> =C2=A0	num_recs =3D new_node->num_recs;
> =C2=A0	data_end =3D data_start;
> @@ -332,7 +332,8 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd)
> =C2=A0		num_recs--;
> =C2=A0	}
> =C2=A0	hfs_bnode_write_u16(new_node, new_rec_off, new_off);
> -	hfs_bnode_copy(new_node, 14, node, data_start, data_end -
> data_start);
> +	hfs_bnode_copy(new_node, HFS_BNODE_FIRST_REC_OFF, node,
> data_start,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 data_end - data_start);
> =C2=A0
> =C2=A0	/* update new bnode header */
> =C2=A0	node_desc.next =3D cpu_to_be32(new_node->next);
> @@ -396,7 +397,8 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0
> =C2=A0	/* size difference between old and new key */
> =C2=A0	if (tree->attributes & HFS_TREE_VARIDXKEYS)
> -		newkeylen =3D (hfs_bnode_read_u8(node, 14) | 1) + 1;
> +		newkeylen =3D
> +			(hfs_bnode_read_u8(node,
> HFS_BNODE_FIRST_REC_OFF) | 1) + 1;
> =C2=A0	else
> =C2=A0		fd->keylength =3D newkeylen =3D tree->max_key_len + 1;
> =C2=A0	hfs_dbg("rec %d, keylength %d, newkeylen %d\n",
> @@ -435,7 +437,8 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0	hfs_bnode_move(parent, start_off + diff, start_off,
> =C2=A0		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 end_off - start_off);
> =C2=A0skip:
> -	hfs_bnode_copy(parent, fd->keyoffset, node, 14, newkeylen);
> +	hfs_bnode_copy(parent, fd->keyoffset, node,
> HFS_BNODE_FIRST_REC_OFF,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 newkeylen);
> =C2=A0	if (!(tree->attributes & HFS_TREE_VARIDXKEYS))
> =C2=A0		hfs_bnode_write_u8(parent, fd->keyoffset, newkeylen
> - 1);
> =C2=A0	hfs_bnode_dump(parent);
> @@ -452,8 +455,8 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0		}
> =C2=A0		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> =C2=A0		/* create index key and entry */
> -		hfs_bnode_read_key(new_node, fd->search_key, 14,
> -				=C2=A0=C2=A0 fd->key_capacity);
> +		hfs_bnode_read_key(new_node, fd->search_key,
> +				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0
> =C2=A0		__hfs_brec_find(fd->bnode, fd);
> @@ -465,7 +468,8 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			if (new_node =3D=3D node)
> =C2=A0				goto out;
> =C2=A0			/* restore search_key */
> -			hfs_bnode_read_key(node, fd->search_key, 14,
> +			hfs_bnode_read_key(node, fd->search_key,
> +					=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF,
> =C2=A0					=C2=A0=C2=A0 fd->key_capacity);
> =C2=A0		}
> =C2=A0		new_node =3D NULL;
> @@ -483,6 +487,7 @@ static int hfs_btree_inc_height(struct hfs_btree
> *tree)
> =C2=A0	struct hfs_bnode *node, *new_node;
> =C2=A0	struct hfs_bnode_desc node_desc;
> =C2=A0	int key_size, rec;
> +	u32 cnid_off;
> =C2=A0	__be32 cnid;
> =C2=A0
> =C2=A0	node =3D NULL;
> @@ -520,28 +525,32 @@ static int hfs_btree_inc_height(struct
> hfs_btree *tree)
> =C2=A0	hfs_bnode_write(new_node, &node_desc, 0, sizeof(node_desc));
> =C2=A0
> =C2=A0	rec =3D tree->node_size - 2;
> -	hfs_bnode_write_u16(new_node, rec, 14);
> +	hfs_bnode_write_u16(new_node, rec, HFS_BNODE_FIRST_REC_OFF);
> =C2=A0
> =C2=A0	if (node) {
> =C2=A0		/* insert old root idx into new root */
> =C2=A0		node->parent =3D tree->root;
> =C2=A0		if (node->type =3D=3D HFS_NODE_LEAF ||
> =C2=A0		=C2=A0=C2=A0=C2=A0 tree->attributes & HFS_TREE_VARIDXKEYS)
> -			key_size =3D hfs_bnode_read_u8(node, 14) + 1;
> +			key_size =3D
> +				hfs_bnode_read_u8(node,
> HFS_BNODE_FIRST_REC_OFF) + 1;
> =C2=A0		else
> =C2=A0			key_size =3D tree->max_key_len + 1;
> -		hfs_bnode_copy(new_node, 14, node, 14, key_size);
> +		hfs_bnode_copy(new_node, HFS_BNODE_FIRST_REC_OFF,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 node, HFS_BNODE_FIRST_REC_OFF,
> key_size);
> =C2=A0
> =C2=A0		if (!(tree->attributes & HFS_TREE_VARIDXKEYS)) {
> =C2=A0			key_size =3D tree->max_key_len + 1;
> -			hfs_bnode_write_u8(new_node, 14, tree-
> >max_key_len);
> +			hfs_bnode_write_u8(new_node,
> HFS_BNODE_FIRST_REC_OFF,
> +					=C2=A0=C2=A0 tree->max_key_len);
> =C2=A0		}
> =C2=A0		key_size =3D (key_size + 1) & -2;
> =C2=A0		cnid =3D cpu_to_be32(node->this);
> -		hfs_bnode_write(new_node, &cnid, 14 + key_size, 4);
> +		cnid_off =3D HFS_BNODE_FIRST_REC_OFF + key_size;
> +		hfs_bnode_write(new_node, &cnid, cnid_off,
> sizeof(cnid));
> =C2=A0
> =C2=A0		rec -=3D 2;
> -		hfs_bnode_write_u16(new_node, rec, 14 + key_size +
> 4);
> +		hfs_bnode_write_u16(new_node, rec, cnid_off +
> sizeof(cnid));
> =C2=A0
> =C2=A0		hfs_bnode_put(node);
> =C2=A0	}
> diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
> index 4f0ddc76e..7b1fbd524 100644
> --- a/fs/hfs/btree.c
> +++ b/fs/hfs/btree.c
> @@ -229,7 +229,7 @@ struct hfs_btree *hfs_btree_open(struct
> super_block *sb, u32 id, btree_keycmp ke
> =C2=A0
> =C2=A0	/* Load the header */
> =C2=A0	head =3D (struct hfs_btree_header_rec
> *)(kmap_local_folio(folio, 0) +
> -					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sizeof(struct
> hfs_bnode_desc));
> +					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> HFS_BNODE_FIRST_REC_OFF);
> =C2=A0	tree->root =3D be32_to_cpu(head->root);
> =C2=A0	tree->leaf_count =3D be32_to_cpu(head->leaf_count);
> =C2=A0	tree->leaf_head =3D be32_to_cpu(head->leaf_head);
> @@ -340,7 +340,7 @@ void hfs_btree_write(struct hfs_btree *tree)
> =C2=A0	/* Load the header */
> =C2=A0	page =3D node->page[0];
> =C2=A0	head =3D (struct hfs_btree_header_rec *)(kmap_local_page(page)
> +
> -					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sizeof(struct
> hfs_bnode_desc));
> +					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> HFS_BNODE_FIRST_REC_OFF);
> =C2=A0
> =C2=A0	head->root =3D cpu_to_be32(tree->root);
> =C2=A0	head->leaf_count =3D cpu_to_be32(tree->leaf_count);
> @@ -384,8 +384,9 @@ static struct hfs_bnode *hfs_bmap_new_bmap(struct
> hfs_bnode *prev, u32 idx)
> =C2=A0	desc.num_recs =3D cpu_to_be16(1);
> =C2=A0	desc.reserved =3D 0;
> =C2=A0	hfs_bnode_write(node, &desc, 0, sizeof(desc));
> -	hfs_bnode_write_u16(node, 14, 0x8000);
> -	hfs_bnode_write_u16(node, tree->node_size - 2, 14);
> +	hfs_bnode_write_u16(node, HFS_BNODE_FIRST_REC_OFF, 0x8000);
> +	hfs_bnode_write_u16(node, tree->node_size - 2,
> +			=C2=A0=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF);
> =C2=A0	hfs_bnode_write_u16(node, tree->node_size - 4, tree-
> >node_size - 6);
> =C2=A0
> =C2=A0	return node;
> diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
> index 144348bdb..d91714e97 100644
> --- a/fs/hfsplus/bnode.c
> +++ b/fs/hfsplus/bnode.c
> @@ -592,7 +592,7 @@ struct hfs_bnode *hfs_bnode_find(struct hfs_btree
> *tree, u32 num)
> =C2=A0
> =C2=A0	rec_off =3D tree->node_size - 2;
> =C2=A0	off =3D hfs_bnode_read_u16(node, rec_off);
> -	if (off !=3D sizeof(struct hfs_bnode_desc))
> +	if (off !=3D HFS_BNODE_FIRST_REC_OFF)
> =C2=A0		goto node_error;
> =C2=A0	for (i =3D 1; i <=3D node->num_recs; off =3D next_off, i++) {
> =C2=A0		rec_off -=3D 2;
> diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> index c9fb6873a..c56ca7a85 100644
> --- a/fs/hfsplus/brec.c
> +++ b/fs/hfsplus/brec.c
> @@ -167,8 +167,8 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		entry_len =3D sizeof(cnid);
> =C2=A0
> =C2=A0		/* get index key */
> -		hfs_bnode_read_key(new_node, fd->search_key, 14,
> -				=C2=A0=C2=A0 fd->key_capacity);
> +		hfs_bnode_read_key(new_node, fd->search_key,
> +				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> =C2=A0
> =C2=A0		hfs_bnode_put(new_node);
> @@ -260,7 +260,6 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd)
> =C2=A0	int num_recs, new_rec_off, new_off, old_rec_off;
> =C2=A0	int data_start, data_end, size;
> =C2=A0	size_t rec_off_tbl_size;
> -	size_t node_desc_size =3D sizeof(struct hfs_bnode_desc);
> =C2=A0	size_t rec_size =3D sizeof(__be16);
> =C2=A0
> =C2=A0	tree =3D fd->tree;
> @@ -290,7 +289,7 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd)
> =C2=A0
> =C2=A0	rec_off_tbl_size =3D node->num_recs * rec_size;
> =C2=A0	size =3D tree->node_size / 2;
> -	size -=3D node_desc_size;
> +	size -=3D HFS_BNODE_DESC_SIZE;
> =C2=A0	size -=3D rec_off_tbl_size;
> =C2=A0	old_rec_off =3D tree->node_size - (2 * rec_size);
> =C2=A0
> @@ -322,14 +321,14 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd)
> =C2=A0		hfs_bnode_get(new_node);
> =C2=A0		fd->bnode =3D new_node;
> =C2=A0		fd->record -=3D num_recs;
> -		fd->keyoffset -=3D data_start - node_desc_size;
> -		fd->entryoffset -=3D data_start - node_desc_size;
> +		fd->keyoffset -=3D data_start -
> HFS_BNODE_FIRST_REC_OFF;
> +		fd->entryoffset -=3D data_start -
> HFS_BNODE_FIRST_REC_OFF;
> =C2=A0	}
> =C2=A0	new_node->num_recs =3D node->num_recs - num_recs;
> =C2=A0	node->num_recs =3D num_recs;
> =C2=A0
> =C2=A0	new_rec_off =3D tree->node_size - rec_size;
> -	new_off =3D node_desc_size;
> +	new_off =3D HFS_BNODE_FIRST_REC_OFF;
> =C2=A0	size =3D data_start - new_off;
> =C2=A0	num_recs =3D new_node->num_recs;
> =C2=A0	data_end =3D data_start;
> @@ -342,8 +341,8 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd)
> =C2=A0		num_recs--;
> =C2=A0	}
> =C2=A0	hfs_bnode_write_u16(new_node, new_rec_off, new_off);
> -	hfs_bnode_copy(new_node, node_desc_size,
> -			node, data_start, data_end - data_start);
> +	hfs_bnode_copy(new_node, HFS_BNODE_FIRST_REC_OFF,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 node, data_start, data_end - data=
_start);
> =C2=A0
> =C2=A0	/* update new bnode header */
> =C2=A0	node_desc.next =3D cpu_to_be32(new_node->next);
> @@ -410,8 +409,9 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0
> =C2=A0	/* size difference between old and new key */
> =C2=A0	if ((tree->attributes & HFS_TREE_VARIDXKEYS) ||
> -				(tree->cnid =3D=3D HFSPLUS_ATTR_CNID))
> -		newkeylen =3D hfs_bnode_read_u16(node, 14) + 2;
> +	=C2=A0=C2=A0=C2=A0 (tree->cnid =3D=3D HFSPLUS_ATTR_CNID))
> +		newkeylen =3D
> +			hfs_bnode_read_u16(node,
> HFS_BNODE_FIRST_REC_OFF) + 2;
> =C2=A0	else
> =C2=A0		fd->keylength =3D newkeylen =3D tree->max_key_len + 2;
> =C2=A0	hfs_dbg("rec %d, keylength %d, newkeylen %d\n",
> @@ -451,7 +451,8 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0	hfs_bnode_move(parent, start_off + diff, start_off,
> =C2=A0		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 end_off - start_off);
> =C2=A0skip:
> -	hfs_bnode_copy(parent, fd->keyoffset, node, 14, newkeylen);
> +	hfs_bnode_copy(parent, fd->keyoffset, node,
> HFS_BNODE_FIRST_REC_OFF,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 newkeylen);
> =C2=A0	hfs_bnode_dump(parent);
> =C2=A0
> =C2=A0	hfs_bnode_put(node);
> @@ -466,8 +467,8 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0		}
> =C2=A0		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> =C2=A0		/* create index key and entry */
> -		hfs_bnode_read_key(new_node, fd->search_key, 14,
> -				=C2=A0=C2=A0 fd->key_capacity);
> +		hfs_bnode_read_key(new_node, fd->search_key,
> +				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> @@ -479,7 +480,8 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			if (new_node =3D=3D node)
> =C2=A0				goto out;
> =C2=A0			/* restore search_key */
> -			hfs_bnode_read_key(node, fd->search_key, 14,
> +			hfs_bnode_read_key(node, fd->search_key,
> +					=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF,
> =C2=A0					=C2=A0=C2=A0 fd->key_capacity);
> =C2=A0		}
> =C2=A0		new_node =3D NULL;
> @@ -497,6 +499,7 @@ static int hfs_btree_inc_height(struct hfs_btree
> *tree)
> =C2=A0	struct hfs_bnode *node, *new_node;
> =C2=A0	struct hfs_bnode_desc node_desc;
> =C2=A0	int key_size, rec;
> +	u32 cnid_off;
> =C2=A0	__be32 cnid;
> =C2=A0
> =C2=A0	node =3D NULL;
> @@ -534,29 +537,33 @@ static int hfs_btree_inc_height(struct
> hfs_btree *tree)
> =C2=A0	hfs_bnode_write(new_node, &node_desc, 0, sizeof(node_desc));
> =C2=A0
> =C2=A0	rec =3D tree->node_size - 2;
> -	hfs_bnode_write_u16(new_node, rec, 14);
> +	hfs_bnode_write_u16(new_node, rec, HFS_BNODE_FIRST_REC_OFF);
> =C2=A0
> =C2=A0	if (node) {
> =C2=A0		/* insert old root idx into new root */
> =C2=A0		node->parent =3D tree->root;
> =C2=A0		if (node->type =3D=3D HFS_NODE_LEAF ||
> -				tree->attributes &
> HFS_TREE_VARIDXKEYS ||
> -				tree->cnid =3D=3D HFSPLUS_ATTR_CNID)
> -			key_size =3D hfs_bnode_read_u16(node, 14) + 2;
> +		=C2=A0=C2=A0=C2=A0 tree->attributes & HFS_TREE_VARIDXKEYS ||
> +		=C2=A0=C2=A0=C2=A0 tree->cnid =3D=3D HFSPLUS_ATTR_CNID)
> +			key_size =3D
> +				hfs_bnode_read_u16(node,
> HFS_BNODE_FIRST_REC_OFF) + 2;
> =C2=A0		else
> =C2=A0			key_size =3D tree->max_key_len + 2;

Do we have fd->key_capacity available here?

> -		hfs_bnode_copy(new_node, 14, node, 14, key_size);
> +		hfs_bnode_copy(new_node, HFS_BNODE_FIRST_REC_OFF,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 node, HFS_BNODE_FIRST_REC_OFF,
> key_size);
> =C2=A0
> =C2=A0		if (!(tree->attributes & HFS_TREE_VARIDXKEYS) &&
> -				(tree->cnid !=3D HFSPLUS_ATTR_CNID)) {
> +		=C2=A0=C2=A0=C2=A0 (tree->cnid !=3D HFSPLUS_ATTR_CNID)) {
> =C2=A0			key_size =3D tree->max_key_len + 2;
> -			hfs_bnode_write_u16(new_node, 14, tree-
> >max_key_len);
> +			hfs_bnode_write_u16(new_node,
> HFS_BNODE_FIRST_REC_OFF,
> +					=C2=A0=C2=A0=C2=A0 tree->max_key_len);
> =C2=A0		}
> =C2=A0		cnid =3D cpu_to_be32(node->this);
> -		hfs_bnode_write(new_node, &cnid, 14 + key_size, 4);
> +		cnid_off =3D HFS_BNODE_FIRST_REC_OFF + key_size;
> +		hfs_bnode_write(new_node, &cnid, cnid_off,
> sizeof(cnid));
> =C2=A0
> =C2=A0		rec -=3D 2;
> -		hfs_bnode_write_u16(new_node, rec, 14 + key_size +
> 4);
> +		hfs_bnode_write_u16(new_node, rec, cnid_off +
> sizeof(cnid));
> =C2=A0
> =C2=A0		hfs_bnode_put(node);
> =C2=A0	}
> diff --git a/fs/hfsplus/btree.c b/fs/hfsplus/btree.c
> index bd4dbdbc8..b67e0b6d2 100644
> --- a/fs/hfsplus/btree.c
> +++ b/fs/hfsplus/btree.c
> @@ -300,7 +300,7 @@ struct hfs_btree *hfs_btree_open(struct
> super_block *sb, u32 id)
> =C2=A0
> =C2=A0	/* Load the header */
> =C2=A0	head =3D (struct hfs_btree_header_rec *)(kmap_local_page(page)
> +
> -		sizeof(struct hfs_bnode_desc));
> +		HFS_BNODE_FIRST_REC_OFF);
> =C2=A0	tree->root =3D be32_to_cpu(head->root);
> =C2=A0	tree->leaf_count =3D be32_to_cpu(head->leaf_count);
> =C2=A0	tree->leaf_head =3D be32_to_cpu(head->leaf_head);
> @@ -448,7 +448,7 @@ int hfs_btree_write(struct hfs_btree *tree)
> =C2=A0	/* Load the header */
> =C2=A0	page =3D node->page[0];
> =C2=A0	head =3D (struct hfs_btree_header_rec *)(kmap_local_page(page)
> +
> -		sizeof(struct hfs_bnode_desc));
> +		HFS_BNODE_FIRST_REC_OFF);
> =C2=A0
> =C2=A0	head->root =3D cpu_to_be32(tree->root);
> =C2=A0	head->leaf_count =3D cpu_to_be32(tree->leaf_count);
> @@ -491,8 +491,9 @@ static struct hfs_bnode *hfs_bmap_new_bmap(struct
> hfs_bnode *prev, u32 idx)
> =C2=A0	desc.num_recs =3D cpu_to_be16(1);
> =C2=A0	desc.reserved =3D 0;
> =C2=A0	hfs_bnode_write(node, &desc, 0, sizeof(desc));
> -	hfs_bnode_write_u16(node, 14, 0x8000);
> -	hfs_bnode_write_u16(node, tree->node_size - 2, 14);
> +	hfs_bnode_write_u16(node, HFS_BNODE_FIRST_REC_OFF, 0x8000);
> +	hfs_bnode_write_u16(node, tree->node_size - 2,
> +			=C2=A0=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF);
> =C2=A0	hfs_bnode_write_u16(node, tree->node_size - 4, tree-
> >node_size - 6);
> =C2=A0
> =C2=A0	return node;
> diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
> index 06d30bd5d..8a8d3eb28 100644
> --- a/fs/hfsplus/hfsplus_fs.h
> +++ b/fs/hfsplus/hfsplus_fs.h
> @@ -609,16 +609,15 @@ bool hfs_bnode_num_recs_invalid(struct
> hfs_bnode *node)
> =C2=A0	u32 table_size;
> =C2=A0	u32 area_size;
> =C2=A0	u32 rec_size =3D sizeof(__be16);
> -	u32 desc_size =3D sizeof(struct hfs_bnode_desc);
> =C2=A0
> =C2=A0	if (!node || !node->tree)
> =C2=A0		return true;
> =C2=A0
> =C2=A0	node_size =3D node->tree->node_size;
> -	if (node_size < desc_size)
> +	if (node_size < HFS_BNODE_DESC_SIZE)
> =C2=A0		return true;
> =C2=A0
> -	area_size =3D node_size - desc_size;
> +	area_size =3D node_size - HFS_BNODE_DESC_SIZE;
> =C2=A0	table_size =3D ((u32)node->num_recs + 1) * rec_size;
> =C2=A0
> =C2=A0	return table_size > area_size;
> @@ -641,12 +640,11 @@ bool hfs_brec_offsets_invalid(struct hfs_bnode
> *node, u16 off, u16 next_off)
> =C2=A0	u32 table_size;
> =C2=A0	u32 table_start;
> =C2=A0	u32 rec_size =3D sizeof(__be16);
> -	u32 desc_size =3D sizeof(struct hfs_bnode_desc);
> =C2=A0
> =C2=A0	if (!node || !node->tree)
> =C2=A0		return true;
> =C2=A0
> -	if (off < desc_size || (off & 1))
> +	if (off < HFS_BNODE_FIRST_REC_OFF || (off & 1))
> =C2=A0		return true;
> =C2=A0
> =C2=A0	if (next_off <=3D off ||
> diff --git a/fs/hfsplus/xattr.c b/fs/hfsplus/xattr.c
> index 71364e093..54aa0be83 100644
> --- a/fs/hfsplus/xattr.c
> +++ b/fs/hfsplus/xattr.c
> @@ -74,7 +74,7 @@ static u32 hfsplus_init_header_node(struct inode
> *attr_file,
> =C2=A0	desc =3D (struct hfs_bnode_desc *)buf;
> =C2=A0	desc->type =3D HFS_NODE_HEADER;
> =C2=A0	desc->num_recs =3D
> cpu_to_be16(HFSPLUS_BTREE_HDR_NODE_RECS_COUNT);
> -	offset =3D sizeof(struct hfs_bnode_desc);
> +	offset =3D HFS_BNODE_FIRST_REC_OFF;
> =C2=A0	*--rec_offsets =3D cpu_to_be16(offset);
> =C2=A0
> =C2=A0	head =3D (struct hfs_btree_header_rec *)(buf + offset);
> @@ -96,7 +96,7 @@ static u32 hfsplus_init_header_node(struct inode
> *attr_file,
> =C2=A0		u32 map_node_bits;
> =C2=A0
> =C2=A0		desc->next =3D cpu_to_be32(be32_to_cpu(head-
> >leaf_tail) + 1);
> -		map_node_bits =3D 8 * (node_size - sizeof(struct
> hfs_bnode_desc) -
> +		map_node_bits =3D 8 * (node_size - HFS_BNODE_DESC_SIZE
> -
> =C2=A0					(2 * sizeof(u16)) - 2);

I think to reorder will be more safe:

(node_size - HFS_BNODE_DESC_SIZE - (sizeof(u16) * 2) - 2) * 8

Could you please double check that your patch series can be applied on
for-next branch of HFS/HFS+ git tree? I think we should have conflict
with commit:

hfs: fix orphaned b-tree node in hfs_bnode_split()

Thanks,
Slava.

> =C2=A0		map_nodes =3D (be32_to_cpu(head->node_count) -
> =C2=A0				hdr_node_map_rec_bits +
> @@ -157,7 +157,7 @@ static void hfsplus_init_map_node(u8 *buf, u16
> node_size, u32 next_node)
> =C2=A0	rec_offsets =3D (__be16 *)(buf + node_size);
> =C2=A0
> =C2=A0	/* record #1 */
> -	offset =3D sizeof(struct hfs_bnode_desc);
> +	offset =3D HFS_BNODE_FIRST_REC_OFF;
> =C2=A0	*--rec_offsets =3D cpu_to_be16(offset);
> =C2=A0
> =C2=A0	/* record #2 */
> diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
> index d6a615e74..af9ddb461 100644
> --- a/include/linux/hfs_common.h
> +++ b/include/linux/hfs_common.h
> @@ -475,6 +475,12 @@ struct hfs_bnode_desc {
> =C2=A0	u16 reserved;
> =C2=A0} __packed;
> =C2=A0
> +/* Size of the node descriptor at the start of every node */
> +#define HFS_BNODE_DESC_SIZE	sizeof(struct hfs_bnode_desc)
> +
> +/* Offset of record 0, which follows the node descriptor */
> +#define HFS_BNODE_FIRST_REC_OFF	HFS_BNODE_DESC_SIZE
> +
> =C2=A0/* HFS/HFS+ BTree node types */
> =C2=A0#define HFS_NODE_INDEX	0x00	/* An internal (index) node */
> =C2=A0#define HFS_NODE_HEADER	0x01	/* The tree header node
> (node 0) */
