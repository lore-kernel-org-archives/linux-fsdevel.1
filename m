Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151218;
	b=wa3i5d0xplp1sWJ1kTR8bp9RHnLhIzOObzWN7jWR0gvORvDcSNeDPqv5VKsCtKaLQJ1G
	 +KFLuLjfHlqZgP1mP9CXparYnRYg27YthXRMFrcRtkbptzTcAd6DdTKKb7Zu8a08sSW9n
	 /Q1ebYFR/h93xALMSvWBXPFEV26Hgbx4EaEiOVLMPsnPT+fuxWwY/1a9ng+Mr3KCsUN6R
	 pMC1Y0grtCFGzNyTWg2GemXvG1TOeRPRdHPrx9K8frP/cmYZ/Clsaz7uFRNrpL2ZoK7z5
	 Tlr5CZGWzh0qvxZpM4uCgzpyKFvfv+Z3MezST+02C3lcfcYvWR0u/uLcw90PVYV2cQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=1w73jBLQdN9IHalzyY0FyQaBPWC7pMi8Rsk6A9Li31I=;
	b=fHV9Yxud2B/PCokqtElEn3qyWIZD3hvQBKWNMgHlDN3BWk7qgCeyO5ss1v7dnIjFq131
	 RIkhkMMLSTJ1ArOmz/0ZTjmv6HA4rcnwki3ysUABouZ1n4kjsWvhHoxrbNeTRlyGDVbPN
	 0ovDKdxv2cDm2t8IXF0Pz9t9lgeZNLV1zconUxOavdl9Mpm+7KKLFsbEaAScyg2i19AOw
	 7nrPx5j8QVjoBQIwTXJILWVw8bLe11bxhTWfBy0zCLwSStg1NU15kJSrmcWZrRsBxJ/gM
	 x3U4/daOrJlR6ZeO5XgRBSiOk+DIz8sk8nhAswZuOp3gjdjG0m4OLXabOTsvg3yEx5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ewl6ii9x;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A3D606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 22:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ewl6ii9x
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8e3244f6cso29830527b3.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 14:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798151217; x=1798756017; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1w73jBLQdN9IHalzyY0FyQaBPWC7pMi8Rsk6A9Li31I=;
        b=Ewl6ii9xib+xCx1jK/ioI37kcfdVYyS6itYICW4C0ANzxvhIb/mIkWs6jEeCQoKqU4
         Ts1yH6RXCNgKqqeDqdJiDe5hf9JTQXT55zhc7eqE/zejLgoiLzTvJipm4VTfNQ5BHNxM
         v6B288rFWRYlwza5G6xNILqhQVM3cHeuX4JMD1vUhJYqQeqAMH0f2cC5A3IkhlOYQOcr
         +BprcghCHS1l7c5JePpwDSJUre0rNs3e4YguZMLQGjX+bqRPbJPBAhWxOhiw+Ovxqzvp
         B3Q1M6xb0x6KTB+aQik/+ggJ4y8skkD+0Gj5C3Wm/R2hbSqzghkNrm+7kv1TRAa8veU1
         dU2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798151217; x=1798756017;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1w73jBLQdN9IHalzyY0FyQaBPWC7pMi8Rsk6A9Li31I=;
        b=a626PkCLo2hMNruA9N4DfPBOKxHlQRUvJB9uwlKkcF322ckRF4zXZM52AxlsJH5uon
         CRLAxUJOvdxO5MrGXKVTySzg6CysQN7ItCkgfbcuPXcFMQk2IQQWOXvcMBMWB3MOfJ4e
         Tv2oPl2Y+pfosniD1UMZoSE0rpDIP6l0s0LuEUqWTrrkQ+hC9ygUb5WvSpqIasP7FHAp
         W/opg1O/mZ6roMcr+3u1USiNnVoVlfNDDGCCNKUj40kNhwTWl/tBvA0qGL2BbdDDXs/7
         W1m7CvR4Vh0vp70MX7kVxG/atvVSMPjciOXks1dBbwFhi/VI2hdGVELD7mHHIAHsVT+C
         TuDQ==
X-Forwarded-Encrypted: i=1; AL+hErE/0HeBDHub6JOTJ3cL/vmcMwoa/CIBs1DrXPkSclYrHHfDqc1qgr24wC5WO40p9Ruqw1x8uNNJgk7tWiPa@vger.kernel.org
X-Gm-Message-State: AB4q+uG/8yDQwqdiXz26AukwgCKri4O8Wo3syJ8m5omwPXiPHyKKZPjU
	DxZQjjmT1nMe5wTa5jeOzq/vGjGFH/t9fxMyQBCwEm1iBPPBQNRrbMDuu/EHf1kxYHSRiUhqU66
	8Dzzl
X-Gm-Gg: AZFdTZdeUlJmGnssih6iTN4dseaZBWe9e4lP0+8/yxdLouXcjQwtfoQTv9jUJ6oSXcl
	mmPe8//5Yo4qpKMa9IL3t6cMhUDunoypTwrclEoPRfzDjBDrhd5BNKh/JGwN0rSQ9+16RtYMfba
	Lgs3+HHXcw53rTJE/Vz0GGsheMopwCiRR2RzBZpJu1ktsqbBJGvVNdq89wZeAuXd6gorD0QYpqW
	rJGEiPSUiyXvnorMQMx/NUdd258kpGCNZALZfTUvyWHygMPWGICpnN/PLkhD3EG3VIvcIlUhGa7
	XCH4kOvFm4UFmTdfC3NVHuzC0daXfiSpizFSrXH7MruzIXpsiheOTVJG0GCnCXQJ6s2SakjeauB
	WuVGBPfaTcvaIQoTyAbSwE+fhjxlnPTMts3P3XhyRs/mpOjiR71YWphoYpCSRvTZdq7gTNfD7E4
	5Eq6FNLbZTGkb74LCg8FpFj6CYASSCqbbAg0NeUxAGb0yMJZ0pl4KAOk3trEEpgwfPN4T7J1y1r
	YJWyP9s99x2I9xAe5IlZkXYotNLrwq1NCxrKZBt0pgeJMGyRZPIyxB6Rb5rkVkWDBeUk/3BSUOq
	ikh2M2x0mjECBkIDV3FtI9syTm14v6cFRXtWPU9MJR22YcfH90tIZzKUNsuzeL9oQ/a5iSxwyj5
	ykBwKv+dTzqygSHH944fR5MSRFFyckfiUiVoCcInTFRKV4+e6dSHOnyc+UvZmYH88OdqEL2DaNl
	jatZbL41v67NFTHQQWt2lqtmsqAxYSvBzrrboGhJeH
X-Received: by 2002:a05:690c:785:b0:8b7:c5f7:aa3e with SMTP id 00721157ae682-8b9192d258dmr34724617b3.13.1798151217211;
        Thu, 24 Dec 2026 14:26:57 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:95d9:7534:f9c0:a9e0? ([2600:1700:6476:1430:95d9:7534:f9c0:a9e0])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ebf518e4sm75612457b3.9.2026.12.24.14.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:26:56 -0800 (PST)
Message-ID: <8a3ec7a5b01584f2b96d2aadf9fe7c630b8bd18b.camel@dubeyko.com>
Subject: Re: [PATCH v3] hfs: propagate errors from B-tree parent updates
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, 
	linux-fsdevel@vger.kernel.org
Date: Thu, 24 Dec 2026 14:26:55 -0800
In-Reply-To: <20261224212840.2336-1-davemadmaxxx@gmail.com>
References: <20261222224040.15289-1-davemadmaxxx@gmail.com>
	 <20261224212840.2336-1-davemadmaxxx@gmail.com>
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

On Thu, 2026-12-24 at 21:28 +0000, David Maximiliano Hermitte wrote:
> hfs_brec_insert() ignores the return value of
> hfs_brec_update_parent(),
> reporting success even if updating an index key fails.
> hfs_brec_update_parent() also ignores failures from
> __hfs_brec_find(),
> leaks a bnode reference when no predecessor record is found or when
> hfs_bnode_split() fails, and ignores failures from the recursive
> hfs_brec_insert() call.
>=20
> In addition, when ascending to the parent node in
> hfs_brec_update_parent(), fd->bnode is left pointing at the child
> node
> that was already released with hfs_bnode_put(). If a subsequent
> iteration fails and returns early, the caller releases that same node
> a
> second time in hfs_find_exit(), triggering a kernel BUG at
> fs/hfs/bnode.c:540 (hfs_bnode_put()).
>=20
> Similarly, when a node becomes empty in hfs_brec_remove() and the
> code
> ascends to the parent, the return value of __hfs_brec_find() is
> ignored.
>=20
> Fix these paths:
> - Propagate hfs_brec_update_parent() errors from hfs_brec_insert()
> and
> =C2=A0 release any pending split node reference.
> - In hfs_brec_update_parent(), check __hfs_brec_find() (accepting
> =C2=A0 -ENOENT only when a valid predecessor exists), release the parent
> =C2=A0 reference on error paths, keep fd->bnode updated to the held node
> when
> =C2=A0 ascending or returning from a failed split, and propagate errors
> from
> =C2=A0 the recursive hfs_brec_insert() after dropping temporary
> references.
> - In hfs_brec_remove(), check __hfs_brec_find() and fd->record < 0
> when
> =C2=A0 ascending after unlinking an empty node. Return -EIO when no
> =C2=A0 predecessor exists, since this indicates a corrupted index node.
> =C2=A0 Leave the trailing hfs_brec_update_parent() call ignoring errors
> =C2=A0 with a comment
> =C2=A0 explaining why: the record is already removed and the old parent
> key
> =C2=A0 remains smaller than all remaining keys in the node.
>=20
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> ---
> This follow-up applies on top of the reviewed HFS v2
> ("hfs: check parent lookup and __hfs_brec_find() after split")
> rebased on vdubeyko/hfs for-next (2c73838e66db).
>=20
> Changes in v3:
> - Return -EIO instead of -ENOENT when fd->record < 0 in
> =C2=A0 hfs_brec_remove(), as suggested by Viacheslav Dubeyko.
>=20
> Changes in v2:
> - Preserve the trailing parent update in hfs_brec_remove()
> =C2=A0 without propagating errors, and explain why.
> - Check the parent search after unlinking an empty node.
> - Document the double hfs_bnode_put() kernel BUG.
> - Split multiple assignment for checkpatch --strict.
>=20
> Validation:
> - v3: Compile-tested on x86-64 with W=3D1 (brec.o and hfs.o).
> - v2: Tested by Viacheslav Dubeyko using fault injection,
> =C2=A0 xfstests, KASAN and lockdep. No new xfstests failures.
> - Runtime testing of v3 was not performed.
>=20
> =C2=A0fs/hfs/brec.c | 44 +++++++++++++++++++++++++++++++++++++-------
> =C2=A01 file changed, 37 insertions(+), 7 deletions(-)
>=20
> diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> index 8ef270fa3..57db66f1c 100644
> --- a/fs/hfs/brec.c
> +++ b/fs/hfs/brec.c
> @@ -146,7 +146,11 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0			hfs_bnode_put(new_node);
> =C2=A0			return res;
> =C2=A0		}
> -		hfs_brec_update_parent(fd);
> +		res =3D hfs_brec_update_parent(fd);
> +		if (res) {
> +			hfs_bnode_put(new_node);
> +			return res;
> +		}
> =C2=A0	}
> =C2=A0
> =C2=A0	if (new_node) {
> @@ -205,6 +209,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0	struct hfs_bnode *node, *parent;
> =C2=A0	int end_off, rec_off, data_off, size;
> =C2=A0	int src, dst, len;
> +	int res;
> =C2=A0
> =C2=A0	tree =3D fd->tree;
> =C2=A0	node =3D fd->bnode;
> @@ -229,7 +234,11 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0		hfs_bnode_put(node);
> =C2=A0		node =3D fd->bnode =3D parent;
> =C2=A0
> -		__hfs_brec_find(node, fd);
> +		res =3D __hfs_brec_find(node, fd);
> +		if (res && res !=3D -ENOENT)
> +			return res;
> +		if (fd->record < 0)
> +			return -EIO;
> =C2=A0		goto again;
> =C2=A0	}
> =C2=A0	hfs_bnode_write_u16(node, offsetof(struct hfs_bnode_desc,
> num_recs), node->num_recs);
> @@ -267,8 +276,16 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0	hfs_bnode_write_u16(node, end_off, 0);
> =C2=A0
> =C2=A0	hfs_bnode_dump(node);
> -	if (!fd->record)
> +	if (!fd->record) {
> +		/*
> +		 * The record is already removed; propagating an
> error here
> +		 * would make callers skip cleanup (e.g. updating
> dir->i_size
> +		 * or removing the thread record). Leaving the old
> parent key
> +		 * is safe because it remains smaller than all keys
> left in
> +		 * this node, so lookups still reach it.
> +		 */
> =C2=A0		hfs_brec_update_parent(fd);
> +	}
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> @@ -419,9 +436,15 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0	parent =3D hfs_bnode_find(tree, node->parent);
> =C2=A0	if (IS_ERR(parent))
> =C2=A0		return PTR_ERR(parent);
> -	__hfs_brec_find(parent, fd);
> -	if (fd->record < 0)
> +	res =3D __hfs_brec_find(parent, fd);
> +	if (res && res !=3D -ENOENT) {
> +		hfs_bnode_put(parent);
> +		return res;
> +	}
> +	if (fd->record < 0) {
> +		hfs_bnode_put(parent);
> =C2=A0		return -ENOENT;
> +	}
> =C2=A0	hfs_bnode_dump(parent);
> =C2=A0	rec =3D fd->record;
> =C2=A0
> @@ -446,8 +469,11 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			printk(KERN_DEBUG "splitting index
> node...\n");
> =C2=A0			fd->bnode =3D parent;
> =C2=A0			new_node =3D hfs_bnode_split(fd);
> -			if (IS_ERR(new_node))
> +			if (IS_ERR(new_node)) {
> +				hfs_bnode_put(parent);
> +				fd->bnode =3D node;
> =C2=A0				return PTR_ERR(new_node);
> +			}
> =C2=A0			parent =3D fd->bnode;
> =C2=A0			rec =3D fd->record;
> =C2=A0			rec_off =3D tree->node_size - (rec + 2) * 2;
> @@ -474,6 +500,7 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0	hfs_bnode_dump(parent);
> =C2=A0
> =C2=A0	hfs_bnode_put(node);
> +	fd->bnode =3D parent;
> =C2=A0	node =3D parent;
> =C2=A0
> =C2=A0	if (new_node) {
> @@ -508,9 +535,12 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			fd->bnode =3D node;
> =C2=A0			return res;
> =C2=A0		}
> -		hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		res =3D hfs_brec_insert(fd, &cnid, sizeof(cnid));
> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		hfs_bnode_put(new_node);
> +		fd->bnode =3D node;
> +		if (res)
> +			return res;
> =C2=A0
> =C2=A0		if (!rec) {
> =C2=A0			if (new_node =3D=3D node)

Thanks for v3. It looks good.

Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
