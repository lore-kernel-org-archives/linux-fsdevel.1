Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636936;
	b=KmXjvn2TmwCx51wBIcxGEJ6nCU/fGFq1XmMKFjVPke25B4zBPGZymgTDAyWPoQNoJI/1
	 TMxqr0g7X2WdPyOQ7sWjz35+LvzCgTIzB7WIG1uHYCwS1sV8nzeSO1gX+z3dcMHgwim2x
	 p5QYNnfPzUXm0ePnsqiYWKma1B5JeMFtjoIr5o4Mh03AHMWj85UD4ulhGSmJRu79C1pOH
	 pyiQj4vZwRYrwtoSPAU0e5z86ktoSswAwOxeq2Xa60uywpcF0NDKtRANiCcL8GKDcCvAt
	 UiqEotSqCbHB6lrKOCtxcLnyt/DDCE0n8wBRsPR/ZnDIBZwchxED7InXr4nVsf8BkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=LuWZns2yA/OEhXu/DRPcih08A8dhhjEd+MRRitWms5U=;
	b=Qx/kgqf7IuY6tuc2CZLebaam3AYi7QH/Zb+/92J8fn6FMPbojO92CGX9UXDJl1v+0A/N
	 RdEV9RReP25gOdVSRMVZsVkmev2JiE4ML1/a8+JHsyaoJhJAzLsT3vfJTcHYz5+KhfCBs
	 aJr8kvDs5Cr49MXuZRatCwXjoBzuFfg7C9IvUVnrujK1GomYL+DV9vXcPCL3gYgt62oK5
	 +BJkfW7h7hvSjZGxBUfcQCfWyjBF+Sq+JMfE1gqbCFYg3CpVN3JEi/MAtESrILVpAhtZl
	 hKC4lpLvtfFYO3GGgogJ9/w2MSbOYFkMhjRbt6cy93HvbBB4LVxdv+QhlIYfQAy4CZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=keKM919b;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67054606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 23:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67054606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=keKM919b
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680c21f000eso2139197d50.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 15:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797636935; x=1798241735; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LuWZns2yA/OEhXu/DRPcih08A8dhhjEd+MRRitWms5U=;
        b=keKM919btCxv9Jqpn4cYhev6bp+hJH+C+Ra9nJsT+K4Wf7B530QobO0492OX2IIzXI
         c9TqeNRgszxKdd6wcR+NVjS64m8y9oW6XDyQZ3x/maySjigorAbuUQYons0bjxs6EjkC
         ejU9BPeYRO8aAcl9ZkrnEMUPyTKkuWn2c2fiZWHHcm+j1eE7MWAy2M3sWWkgoGJiBbwE
         mQUVFErDGlCavKOz/8tVD0azL8Ul4Qxia8o/OQK2/qzfZ6wVdqZxM99yBRDLnH1sJ3tK
         aFVgRv7lBILGvMYEtVrhnNp+EnA+pXjS6luvQiTJ3Zzta5F78ON8sJxEfZwJsUVM2Gsm
         3Blw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636935; x=1798241735;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LuWZns2yA/OEhXu/DRPcih08A8dhhjEd+MRRitWms5U=;
        b=b9s9Efedr+mag5afAmuhUYLjEdHJf6waFIj9b7IJzUfb+BzGPj7jMrJrE1EDChEMGX
         e3ANDr/sycSmDW0/zPDl1HN/OmIlehHIELFDjyPbtKGn/x7hIuN8y3R+bGBn7aNWEtVi
         Uhsxx0cvNnxeqfvuJE8HyC6XZu8nKEaESLxhWJC6vzJRddr4djyjY6tvuqL6gknqYl/n
         2FVh6ZKcH2xhCtrxvxIlw/nSz+EKWeCPnSz6QWWeNF8A7kOi5R3NvSjG2fiilk8NgfGe
         sofzdJjAxCygb6FDDSVvfeyMhh0JOOqi9qfuRCExtuI5xfKgvco+RMVU+G3lM+xYGpUx
         0xQA==
X-Forwarded-Encrypted: i=1; AL+hErHbn9WFNOupWgWk/UIO1536IfAWYSSq1hkFTCItsEvi2vZrdgUDxsdYTmCmFMlkurMA9jIXWdhhrA05YomC@vger.kernel.org
X-Gm-Message-State: AB4q+uHFHu/ruxSCMuBtIyhgS0Hj1NUeF6VFCUObRriA3DUcfjTxhmjK
	6LudRH4w0Wp6STmdslixF3Nxq5tnXEuRYmv9q2SkmdfkOA3oc3h8PZL40PNMpWqUTng=
X-Gm-Gg: AZFdTZf2jAmT88rPsOMqtviuSUg2VTyF0yDwHq9z0zByFewbXEpe5QMmYeuz+760cLV
	hXKnQXuMBG0Isw9JkqyPIoeak8iQ/TA9Aubxchti6BoQizxTH6zwRBs9it3bc/vyBM9/hNn+Zs1
	KKZrD67ZOTsQz+AUOpQ8+lXobXWfFeRQVothi04ANhFFaMVyK7mnLbGO2V1Ch3Q2wIrJ38zwxSv
	0Ioz0ZTtpsyIHqGjBvNeHNMGt35dxtMm7iEtuTXQOCs9Wqn3XblKEXAXt6ZRnlByv9HhBY/SOUl
	oxFNkTkROqTRDeDdlqaAItGpr0KqMhEKk4HLIst12TDzrvGeGzZFjlAFxzsPnk+zIEOAjcGx4/c
	aD4rz7ZEBfaSBZ5DhpV2L6blZHAHtyGTD8DKttS/JsTe5s8wbNxowigzQLKcBq9In66I0BorrHh
	2bGlqZ6EeGO1iT9FQ56QFJskfk+a3a5hJ27ryO8Ppsl07QlSJReNjEG1ichTxoyi2dt5CIttP4r
	ePRQ7MvjXxrBMGcMiIxTw5CroxgtuhzbPWaxh+67P4W4kt0YGCsu7hZLeDgxgtZs9k1Lt25GXOT
	hpxfLbrQ39X/mt+w0zn2H42KG94h/b2SJEM/OAQFXh8HOSvSW0aLD38hv3OZm24Le1EuMF8CEK0
	KcUGCSrNL5cNtBtpnvFgO+FbNU8K33P3iSPh0IxHmf3LFSnCJ39IsRFVIP2xGeaEJ5B1tiKJy/X
	I585TUgfDPfOrAudb+lQ5zB6zL5MCQPTTbtCA4
X-Received: by 2002:a05:690e:168e:b0:675:5e46:36cc with SMTP id 956f58d0204a3-680bd5f9da2mr2757854d50.82.1797636935283;
        Fri, 18 Dec 2026 15:35:35 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095381fecsm5061633d50.12.2026.12.18.15.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:35:34 -0800 (PST)
Message-ID: <eeafc757a0d2d7fc59ddd11e972aa3b4e6c201c1.camel@dubeyko.com>
Subject: Re: [PATCH v3] hfs: avoid reusing occupied CNIDs after deletion
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Fri, 18 Dec 2026 15:35:33 -0800
In-Reply-To: <20261217170348.2297781-1-hengyul@cs.unc.edu>
References: <5c95b15019a6a446deb05c83a20461213388c0f1.camel@dubeyko.com>
	 <20261217170348.2297781-1-hengyul@cs.unc.edu>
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

On Thu, 2026-12-17 at 12:03 -0500, Hengyu Liang wrote:
> Hi Slava,
>=20
> Thanks for the review. I agree with the remarks; the answers are
> below. There is one point I would like to check with you before v4
> (the uncomputed argument).
>=20
> On Tue, 2026-12-15 at 14:28 -0800, Viacheslav Dubeyko wrote:
> > > +static inline bool hfs_bnode_is_catalog_leaf(struct hfs_bnode
> > > *node)
> > > +{
> > > +	return node->tree->cnid =3D=3D HFS_CAT_CNID && node->type =3D=3D
> > > HFS_NODE_LEAF;
> >=20
> > I would like to check that node and node->tree is valid pointers
> > for
> > any case.
>=20
> OK, I will add the checks.
>=20
> > > +static int hfs_brec_calc_max_cnid(struct hfs_bnode *node, u32
> > > *uncomputed)
> >=20
> > I do not very like this uncomputed argument. Could we rework it?
> > Maybe,
> > we need to keep it into some structure that is not currently
> > argument
> > here?
>=20
> Yes. I will remove the uncomputed argument and keep the state of the
> walk in a structure, as you suggest. hfs_btree_max_cnid() will have
> an
> array of these, one entry for each level of the tree:
>=20
> 	struct hfs_max_cnid_level {

Maybe, hfs_btree_level?

> 		u32 node_id;	/* node at this level */
> 		u16 rec;	/* next record of the node */
> 		u32 max_cnid;	/* largest value found so far */

Do we need to have height here?

> 	};
>=20
> The walk starts at the root and works like this:
>=20
> - Leaf node: its max_cnid is the largest CNID of its file and folder
> =C2=A0 records.
> - Index node: look at its records one by one. Each record points to a
> =C2=A0 child node. If max_cnid of the child is already computed (it is no=
t
> =C2=A0 HFS_INVALID_CNID), the entry keeps the larger of its own max_cnid
> =C2=A0 and max_cnid of the child. If it is not computed, the walk goes
> down
> =C2=A0 one level, computes max_cnid of the child in the same way, comes
> =C2=A0 back and uses this value. Then it continues with the next record.
> - When all records of an index node are done, max_cnid of its entry
> is
> =C2=A0 stored in node->max_cnid.
>=20
> So hfs_brec_calc_max_cnid() does not need to tell its caller which
> child is not computed, and the uncomputed argument goes away. The
> leaf
> node case becomes a function of its own, and
> hfs_brec_update_max_cnid() calls this function directly.
>=20
> Would this work for you?

If I understood correctly, you will have local variable of struct
hfs_max_cnid_level type on stack of caller that will provide this as
argument. Correct? Frankly speaking, this structure looks like good
addition for struct hfs_find_data. What do you think?

I think it makes sense but I need to see the implementation.=20

>=20
> > > +	struct hfs_bnode *cnode;
> >=20
> > I don't if it's better. But, maybe, found_node?
>=20
> [...]
> > > +	__be32 data;
> >=20
> > You are extracting node ID. So, node ID will be better than data
> > name.
> > Because, who knows what is data?
>=20
> [...]
> > > +		if (!keylen || keylen + sizeof(data) > len)
> >=20
> > keylen =3D=3D 0?
>=20
> OK to all three.
>=20
> > > +			hfs_bnode_read(node, &rec, off,
> > > +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 min_t(u16, len,
> > > sizeof(rec)));
> >=20
> > Is it some error processing?
>=20
> No. hfs_cat_rec is a union, and folder and thread records are shorter
> than it, so this reads only the bytes that the record has, and never
> more than hfs_cat_rec. I will write it like the code that this patch
> removes from catalog.c: a record longer than hfs_cat_rec is an error,
> and otherwise all bytes of the record are read.

I am asking about error processing because it looks like you try to
prevent from using wrong len value. Am I right? If it is so, then it
sounds like we need to have an error checking here.=20

>=20
> > > +				if (len < sizeof(rec.dir))
> >=20
> > Do we have some check already for this?
>=20
> Not on this path. hfs_cat_validate_found_cnid() checks the length of
> a
> record found by a lookup, and is_hfs_bnode_range_valid() needs a
> struct hfs_find_data, but here all records of the node are read
> directly. I will write the checks here in the same way as in
> hfs_cat_validate_found_cnid().
>=20
> > Do we need default case here?
>=20
> Yes, I will add it. Thread records have no CNID of their own, so they
> get their own cases and are skipped. Any other record type is an
> error.
>=20
> > Should we consider this logic as a function?
> [...]
> > This flow looks bad for my taste. Let's have something like this:
> >=20
> > switch (node->type) {
> > case HFS_NODE_LEAF:
> > =C2=A0=C2=A0 <logic>
> > =C2=A0=C2=A0 break;
> >=20
> > case HFS_NODE_INDEX:
> > =C2=A0=C2=A0 <logic>
> > =C2=A0=C2=A0 break;
> >=20
> > default:
> > =C2=A0=C2=A0 return error;
> > }
>=20
> OK, I will do both: this switch, and a function for the logic of each
> case.
>=20
> > > +/* Forget max_cnid of all nodes of the tree */
> > > +static void hfs_btree_drop_max_cnid(struct hfs_btree *tree)
> >=20
> > When do we need this logic? Which case require this?
>=20
> When max_cnid of the nodes above a changed leaf node cannot be
> updated. node->parent exists only in memory. If one of the nodes
> above
> was freed under memory pressure and is read from disk again, its
> node->parent is 0, so the walk up stops there and cannot reach the
> root. Then the nodes that were not reached may keep an old max_cnid.
> If it is too small, next_id could be lowered to a CNID that is in
> use.
> So max_cnid of all nodes in memory is reset to HFS_INVALID_CNID, and
> the values are computed again when they are needed.

I will need to double check it in the next version of the patch.

>=20
> > > +static void hfs_brec_update_max_cnid(struct hfs_bnode *node)
> >=20
> > Can we survive without returning error?
> [...]
> > > +		hfs_btree_drop_max_cnid(tree);
> >=20
> > Why should we drop everything? If we cannot calculate, then it
> > sounds
> > like serious issue. No?
>=20
> You are right. In v4 the function returns the error here instead of
> calling hfs_btree_drop_max_cnid(), and hfs_brec_insert() and
> hfs_brec_remove() return this error to their callers.
>=20
> > > +	if (new_max =3D=3D old_max)
> >=20
> > If there is no change, then why have we done the searching of new
> > max
> > CNID?
>=20
> The function gets only the node, so it does not know which record was
> added or removed. It computes max_cnid of the leaf node again (this
> is
> one node that is already in memory) and compares the new value with
> the old one. In most cases they are equal, and the function returns
> without touching the parents.
>=20
> > > +			node->max_cnid =3D HFS_INVALID_CNID;
> >=20
> > If we have valid max CNID, then why have we changed it to
> > HFS_INVALID_CNID?
>=20
> Because max_cnid of the parent may not be valid anymore. max_cnid of
> the leaf node became smaller (new_max < old_max), and max_cnid of the
> parent is not larger than old_max. So the value of the parent may
> come
> from the record that was removed. The right value for the parent is
> the largest max_cnid of all its children. Instead of reading all
> children on every such delete, the parent is marked as not computed.
> It is computed again only when it is needed: hfs_btree_max_cnid() is
> called only when the deleted CNID was the newest one. I will add a
> comment.

If I understood correctly, then we have not valid values for one
arm/path (root -> index -> leaf) of the b-tree. But we are dropping
value of all nodes in the tree. I am still not completely sure that
it's not overkill. Do I have valid concerns?

Anyway, please, share the next version of patch and we continue there.
:)

Thanks,
Slava. =20

>=20
> > > +	/* a parent could not be reached */
> > > +	if (this !=3D tree->root)
> > > +		hfs_btree_drop_max_cnid(tree);
> >=20
> > Ditto. Why?
>=20
> This is the case described above: one of the nodes above was freed
> and read from disk again, so the walk up stops before the root. It is
> not an error.
>=20
> > > + * hfs_btree_max_cnid()
> >=20
> > This is useless. Let's remove it.
>=20
> OK.
>=20
> > > +int hfs_btree_max_cnid(struct hfs_btree *tree, u32 *max_cnid)
> >=20
> > Why not return max_cnid? If we have error, then we can return
> > HFS_INVALID_CNID.
>=20
> OK, I will change it.
>=20
> If this looks fine to you, I will send v4 based on the discussion
> here.
>=20
> Thanks,
> Hengyu
