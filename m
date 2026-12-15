Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294962;
	b=IHynMEH+S6ZrZQVekSQf2wIGZdXXQkZDi1Pl9U2p/pxzZ+r/8LHoEO2sUbTnLV+cwK93
	 h3qJamKu+gZcf0b3INsNZekOoQzOwCQxR0IMyYKgGnx6h9Wc1kLKuBeGZiSQDd+3Ol41W
	 cmIlk3+vRlmq++nyYp7EWvi1Yeo74cYw27YxvWKVbnGc0yKzG7GKOIU2CswZ4NhgO7VjQ
	 jtZdPgJvymx3SMTq3wQ5zBoEFdEfAvMpbc+o46C0IVAenAtS6Of/bVHIO/lqnzDTouYPF
	 MvFXxrRMUuUxzWG0u77SUxnLPfYEtK2UB3dguODWjvXDOvjXb32yix77jjT8FrZ9exA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+SvJxEUMOwzeM5u6+GYNwOrUql43931Uql29uvOSdC8=;
	b=K/afscYWk6weKJLWrNldx/fafHLi2/22s870glu7nkFDuu9aAxTYwFRs/5Jd5tnNB4QE
	 YfSQZj5rJwMO6c0KPvc59ZkNJz70IFkAyRuY+zRuWFZiHDYIK013iOAjq1KzC8sw2egJ/
	 cWONBMyMRGVG0Ua2GWNHaB38pKjg1djdsavBRwu6FxUUo2gDoDBoXhgGAhd+o/xlj7WTD
	 mJpWqJcrdU46bAi2Do2RNS7BZMNy+IOuRFQ1mkphFLX0wsD84Q7MHI2fzkS53XCkGkbwC
	 0qeNOLpSH72daMIHKuE46YTWlfjSQxOzCx66HinIPMGXVShhWQCgESBOwWiqD9zse2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FUAi54yH;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B63606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FUAi54yH
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4c2da74c0so1723167b3.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 16:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797294960; x=1797899760; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+SvJxEUMOwzeM5u6+GYNwOrUql43931Uql29uvOSdC8=;
        b=FUAi54yHRfeEiCEcWed/N3PvHG87v7IFRo3VwJL4Y0Rseqs/emutgie06RoxxdYrjp
         TqG9M8G8BM1SU+uRqMDqP1X6X3scIAaeNK6+gfFrN3Rvy0KlW7uWN1WHnY46V0Vfr8ve
         jNlZvPMPh1bdBzEah/YMDEERkr7O54PSZErFxY7Kq22UF53LtQ7dGQFMK9vmLg4Lc5Qc
         RRWCGouvU789gty/VSYVQ+i+tW3YdyTfystm9xOMjIjumJgM0jQRYtZzx3MhV3vmWxNw
         1NwkGCrnZL+Tvh9/wF+KULbJAtPIOcK2DDOzqYUfZYcq8OXDaHMmfQBjb58x953CnphU
         T2PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294960; x=1797899760;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+SvJxEUMOwzeM5u6+GYNwOrUql43931Uql29uvOSdC8=;
        b=NdZSiLWkqOAXt4zyHxWlfSf7kvqPv5aRh1M1WpI7luwoTY5KknHm9BULXkwiFBHw/b
         JB9BKOaV1+JqXwZ+xIKxBHJnaL8z9Mzf6iizPvq9Q3b9Il5jwFGm+At7EpwbfpF1TPNp
         f7SXjBTPzRw2+OejysqK1peLdfqk/bvBoAKEcq3sM2/tr/Xpc2507X81ien+y8y8Dd58
         7V+hsyBk0MCbVJmeHEH59lY4qB4vnaB57nGnAyq6pj6yWYwfGI85Nya+PPw9eYiT0F15
         Dxtg66I9TNxt2xpATEkR/s8zUcH+LBKsYxxoN2bYlkLdkQ+lctIJeIKxf5ZLLY6qzAVI
         6GwQ==
X-Forwarded-Encrypted: i=1; AL+hErGmoS9dO/sRND8Dd44+4odWW8FFhXtXJV4vnfks7Ql25ChBdsbmryjjbqMSuuDNVktB10JvqgVTv7u9bEgs@vger.kernel.org
X-Gm-Message-State: AB4q+uF3kQ9kcYFLTFVQ+96aOeM3SSPovJK0+sV/qAEa6qgCWOmpHtc3
	USgfzLtyhALIgpqAVqnnc0OuDFT8BEsa7x8ofud1EshzGoI41RZBrxHYIFTgncVSMbQ=
X-Gm-Gg: AZFdTZeUdlRzKo7OVqnfqw/Aos5yML3Av4unYsMZSW40E74GRHpFKU5JmJtzOXek2TC
	jxad2lYEwekmMhZIx83PK9G8lSNIBIZpeaxfGWFH6BwAOenWF4K89Y69Jk+MyvmTeat1IGAPr5b
	9IHmFNtvFkUkZaC62jyoMwcPUG2S0Q6AD+Ruqq9GAg3qtIknaPEft3PEQSdZTkw7J8m2w5PfgiZ
	zwmEeIdpw1f1AXIVbEvwY7TudD2wO8Iwiw9K8lYnIPoGRuNNirvVpwwKPWaLl9eSzuMNuyMFhH+
	aN05ASSLGZKcNRDfp2sz3rp7CI5QK9mo2AUe3AOG/4cl32D0lx3WLzwCufe9Mmg0NE5/efcsOmU
	FGPLGY+CJVlMNKF4Q+MOOQNFRhZVuMS3Clu6aL8ADtwAzGZP4ru1Kbe9UOfq/Pj3ifSqPmLZQil
	ZxK7oeJOj+WdA/7ZDuKalPVU0bftuuNdlY+gjp7XjW/k4M17GL6LC5F0LKKgqvrz9oZBtEvYpEF
	beZfRweRB89cqKIDa3bOwBs8T0WghhNmVoHzdrXdoW7+0yKK1vDI2+myVKmcqVh5k5IuVxV0JYt
	BtswsWL0j+zhlooazfgwe8CMusmF+f4rnTGhcLVib03ETJgXvAIZWCA4NBqbrjQPzDp1nG2P0IJ
	TSJa3xEoik61Bdpbobsq/sP7OkW4pox93WJIVGg1gk7Xn/iL2WrI0xxhSO6nT8dA+bEFuWinXnZ
	5TDanFJOj50BwbCHtOi4w=
X-Received: by 2002:a05:690c:112:b0:8b5:6b8d:13fa with SMTP id 00721157ae682-8b7776c9f0cmr23938777b3.63.1797294959863;
        Mon, 14 Dec 2026 16:35:59 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bfed:7aa0:59e3:d6a4? ([2600:1700:6476:1430:bfed:7aa0:59e3:d6a4])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8356042sm1408887b3.5.2026.12.14.16.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:35:58 -0800 (PST)
Message-ID: <9a9becf8354554cea62943dc519afdb5957eb7db.camel@dubeyko.com>
Subject: Re: [PATCH v6 1/2] hfsplus: check the parent lookup after a node
 split
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 16:35:57 -0800
In-Reply-To: <6af0abe1941ea8587df84abccda25c742151b4b9.1796980840.git.kyuwon.cho@skku.edu>
References: <cover.1796980840.git.kyuwon.cho@skku.edu>
	 <6af0abe1941ea8587df84abccda25c742151b4b9.1796980840.git.kyuwon.cho@skku.edu>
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
> hfs_brec_insert() and hfs_brec_update_parent() look up the parent of
> a
> newly split node with hfs_bnode_find() and pass the result to
> __hfs_brec_find() without checking it for an error pointer. They also
> ignore the result of __hfs_brec_find(), which fails with -EINVAL on
> an
> invalid record or key in the parent. fd->record is then -1, and the
> new index record is inserted at record 0 of the parent, out of key
> order.
>=20
> Return both errors instead, and leave fd->bnode on a node the caller
> holds: hfs_brec_insert() puts the old node only after the lookup
> succeeded, and hfs_brec_update_parent() resets fd->bnode to the node
> it
> holds, as on its other exits. -ENOENT from __hfs_brec_find() only
> means
> that the key has no exact match, so it is not an error here, as at
> the
> start of hfs_brec_update_parent().
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: 9250f925972d ("hfsplus: handle more on-disk corruptions
> without oopsing")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> =C2=A0fs/hfsplus/brec.c | 32 ++++++++++++++++++++++++++++----
> =C2=A01 file changed, 28 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> index c56ca7a852b1..6663a6a79954 100644
> --- a/fs/hfsplus/brec.c
> +++ b/fs/hfsplus/brec.c
> @@ -78,6 +78,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void
> *entry, u32 entry_len)
> =C2=A0	int data_off, end_off;
> =C2=A0	int idx_rec_off, data_rec_off, end_rec_off;
> =C2=A0	__be32 cnid;
> +	int res;
> =C2=A0
> =C2=A0	tree =3D fd->tree;
> =C2=A0	if (!fd->bnode) {
> @@ -154,12 +155,19 @@ int hfs_brec_insert(struct hfs_find_data *fd,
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

The return value of hfs_btree_inc_height() is ignored here, and the
same happens in hfs_brec_update_parent(). If it fails, new_node->parent
is set to the old tree->root. The code already behaved this way before
your patch, so it can be fixed in a later patch.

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
> @@ -169,7 +177,11 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		/* get index key */
> =C2=A0		hfs_bnode_read_key(new_node, fd->search_key,
> =C2=A0				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> -		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> +		res =3D __hfs_brec_find(fd->bnode, fd,
> hfs_find_rec_by_key);
> +		if (res && res !=3D -ENOENT) {
> +			hfs_bnode_put(new_node);
> +			return res;
> +		}
> =C2=A0
> =C2=A0		hfs_bnode_put(new_node);
> =C2=A0		new_node =3D NULL;
> @@ -466,12 +478,24 @@ static int hfs_brec_update_parent(struct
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
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0
> -		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> +		res =3D __hfs_brec_find(fd->bnode, fd,
> hfs_find_rec_by_key);
> +		if (res && res !=3D -ENOENT) {
> +			hfs_bnode_put(fd->bnode);
> +			hfs_bnode_put(new_node);
> +			fd->bnode =3D node;
> +			return res;
> +		}
> =C2=A0		hfs_brec_insert(fd, &cnid, sizeof(cnid));
> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		hfs_bnode_put(new_node);

I tested the series on the hfs tree for-next branch (a3d51b7e9f42), on
top of Ozgun Kultekin's key buffer size patches, in a KASAN/lockdep VM.
xfstests -g quick on HFS+ has the same 8 failures as the baseline, with
no new KASAN or lockdep reports, and the attributes tree tests pass.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
