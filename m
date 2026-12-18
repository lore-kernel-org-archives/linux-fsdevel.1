Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552519;
	b=UAHxkGg9ILln+GMq2ZbscZNFIZS/m05Eq9GQtSJnFyCDOBUXW77klKlJki+cpwnpZt0p
	 /xC3WDRQdnuenR9/8Urp2ggpFF2crYLC2TkGeVMaC9SAtCoNwVrOMPq1un273KGG17wL5
	 qq51esveZ2UIBMx/cUgSUT3dkg0IjMsT2GVpa3tIoo1ID+Xj/coOyKUFuGLzQ0DakeyTP
	 D+ykN68yO7Al8t5FQGazfXgeyiz0vvQFHC4KhQv0kbzLqlKMzpfh8dyY0n5kd3QQ765k8
	 2MI3s1WpUs8hdYHUY7bQwTIF1RCfOAhcrToaPUS+jm4Al/C9plouEE0snFCXDAg1+qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=wLqMPup3gPjY2F+fzBHdlyQ9K+bUUMZrEAK2Rctkwa8=;
	b=PIXte6KG06dL2n1mH2RarCf1kgt4FguYQ2SvVcNStex5olt5ii2q6p/szLm96SEL8VT9
	 TzS2oll5jSttQQYOttZp1e6u6FUG8dwURFvkPW+5QVLZ87BqsctVH35213fNDAcehrT3Y
	 hRszW+NQ+rdbYHcjD0l1r7MXUUVC7Z9nSrZlXsX8hO7HKwRXLm/ju74uMxImdpSURgmDv
	 rmLYyVoL5Xn83kplQwVPuam4npOtZgOe+S8UDwHgXO6ApjKciIhvpBfZQ2mvtgbJ5jYrU
	 uUVtY8Zfb2AlcjpMFU5TmNNr0zcKlIo1G6fiqoEvFw7+y9Kyt65cybbd5y035eKRVmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="X79a/k+T";
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A7C606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 00:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X79a/k+T
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7f42a6c29so896767b3.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 16:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797552518; x=1798157318; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wLqMPup3gPjY2F+fzBHdlyQ9K+bUUMZrEAK2Rctkwa8=;
        b=X79a/k+TxTwa49jc/tkPNuo1ya4/4c5GLy7WLhBkpuz7OKzjvCUfC5ms7egrEILBp8
         PMBsr8emi7l8IqbRsnC5tKTAM5wkF9RqIePYVr9yKvE/EPCdBGmnvvGJNTEAaRe7ZKu/
         x1Fsj8NPLyI78JYt9rpF2cPsMmNvfP0rFlWSPbgOloTNitBAP2yB3k3u03D0YTxOI8q8
         9qUsjoFsKY4B7+eVFh6r7s+neSMdQzOYDIZEzszafURnYT+UQ+OuWupdzqlxWky1lkuy
         KTIWMtIV55qD9eWc7ay9Obdh8v63GAqSMTtne6LrJOiMZUrVZLL7+WROIOfJHwueQMNT
         LsIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552518; x=1798157318;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wLqMPup3gPjY2F+fzBHdlyQ9K+bUUMZrEAK2Rctkwa8=;
        b=R+0Q0kj49mH/6k9iqBP6EEdQY8w7FMuNOAn5gc6qojRDc/IVOjbY/VSRxP7jU3bUDW
         R/0/CcByAHj4rq2/aRWHszF59HSgLt9QjSCsFoZWalclDAtcNYnElZBU76R6szXofpGT
         IAwbpVn1ns+rYiyoSU6Qny7xCaJm28tZaYLTyCy2E/fqeUWt87/TLLB1uNANv+TRzMFj
         iuv9E7c9HRCPf+JPqFKjJflmZOtvnHyxFXl7H9Nz4wZAXdZytPMcYYyXVRSI1K4xm7eR
         Wz+dt4Oo/ezGuYTE0ce4DEUtkljl5EonADnq6HHhWfuwCwLcWLP/B0v7gja0ulbGEVIi
         BLpQ==
X-Gm-Message-State: AB4q+uF+F9AVNk+R/larv3OvX0H4NYaLV1qY25VwZkBUwo2nluPrB4yA
	u2lOF75R4O3G5IHUd6mzvW1AKXBp5yANYgLVo2SyqBucDoq6vSmV4Y7BzzwTmqc5rT2XrG3Ui1t
	JqzymrpY=
X-Gm-Gg: AZFdTZfmGVTWgGeGi/oetGm1bg2I1yQHkx/KGkGlc5ZazEpHrjrcBajZJ51LQwTBtT0
	C4g1il4doZ5zK9gZMd6yeVqodWJN3i9L6u1Zxno8HqphPOBXoum+ijm9vR8LCQEiTCLFE1nP+na
	VIx2Or199mjX9yDj9qy8FX0JU+OE4MqDDCEjlxnwOptgbTpqkTNZD+bf0loUJ4DDd1HyOeS/qBF
	pKWPgRDNOgieBy77DWDinWDntAx8FKCvA+hzOXQ6se3mkbbI0We7YoevmpOlmdZ/+chLHq9z2Pu
	6o5VeGlLW97UiO8UCASa6tu9KJL+CEKZJ2oiQpu9qyy7+Fulx6kIpe/8u7YfHciYZuTu/IlLuUo
	npzAZ3Ct8POeNznOoaytz1Nhct6GuD83ncA4vQZF6MGb98ahkRQCn9ZNt+nqYacK14IZJywEGWt
	jgJI0AmmzkP41jc9sO3xLyDfeeYRhiY8ZZ8/EcUT0zOnCRZvjrzsFOs8ckDe2ak0Stdkh51vZT5
	F1kCkIgM9U9sSUMB797horVJswPPjlch3pN94+E5dbcbc0MVURKvqhGzevKuVaXn1hxmow5uyEn
	A6HnST5d/c8Q1DFUMB3QFMavKaujBYU8pYM3GbK4sA7+xh9aIjiueWPXNKzGb13n8BtaEQYzvVE
	SYVpS5EiGqidDOvEVwH4dZRslbPp0MCevQLYM2HiWpxVnxiP1yHpQzhubUswh+28Gm+Z1cEZi0T
	IkKEbks5JTJSsV4dCTQaN9VMt7d9R+KxdCF82mrEOLjs4ztdTwD6gVbbqFEr19/Q==
X-Received: by 2002:a05:690c:c14f:b0:8b5:6583:a09f with SMTP id 00721157ae682-8b7d8a51585mr10703257b3.100.1797552517817;
        Thu, 17 Dec 2026 16:08:37 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:e7ed:18df:9fd8:6fd8? ([2600:1700:6476:1430:e7ed:18df:9fd8:6fd8])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a846316esm47008347b3.30.2026.12.17.16.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:08:37 -0800 (PST)
Message-ID: <d8150dd8e786160b56d947de18b66a90cb3a2413.camel@dubeyko.com>
Subject: Re: [PATCH 1/2] hfsplus: check hfs_bnode_find() return value in
 brec.c
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>, John Paul Adrian
 Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org
Date: Thu, 17 Dec 2026 16:08:35 -0800
In-Reply-To: <20261216230916.100451-2-davemadmaxxx@gmail.com>
References: <20261216230916.100451-1-davemadmaxxx@gmail.com>
	 <20261216230916.100451-2-davemadmaxxx@gmail.com>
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

On Wed, 2026-12-16 at 23:09 +0000, David Maximiliano Hermitte wrote:
> hfs_bnode_find() returns ERR_PTR(-ENOMEM) or ERR_PTR(-EIO) on
> failure,
> never NULL. Both hfs_brec_insert() and hfs_brec_update_parent()
> assign
> its return value directly to fd->bnode after a B-tree node split and
> pass it to __hfs_brec_find() and hfs_bnode_put() without checking
> IS_ERR().
>=20
> On allocation failure, I/O error, or a corrupted volume with an
> invalid
> parent node number, this causes an ERR_PTR dereference in kernel
> space.
>=20
> Check IS_ERR(fd->bnode) in both paths, release new_node, avoid
> leaving
> an ERR_PTR in fd->bnode (which callers pass to hfs_find_exit()), and
> propagate the error code.

Thanks for the patch. The HFS+ part of this issue is already fixed in
the hfs tree by Kyuwon Cho's patch "hfsplus: check the parent lookup
after a node split":

https://patch.msgid.link/fccb39064dfb6cd0d364e18f88116d0e51d79841.179729702=
3.git.kyuwon.cho@skku.edu

It adds the same IS_ERR() checks, and it also checks the result of
__hfs_brec_find() in both places. Your patch doesn't apply on top of
it, and there is nothing left for it to fix, so I will not take this
one.

>=20
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> ---
> =C2=A0fs/hfsplus/brec.c | 14 ++++++++++++++
> =C2=A01 file changed, 14 insertions(+)
>=20
> diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> index f416e562d..8a4575b98 100644
> --- a/fs/hfsplus/brec.c
> +++ b/fs/hfsplus/brec.c
> @@ -159,6 +159,13 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0			new_node->parent =3D tree->root;
> =C2=A0		}
> =C2=A0		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> +		if (IS_ERR(fd->bnode)) {
> +			int err =3D PTR_ERR(fd->bnode);
> +
> +			fd->bnode =3D NULL;
> +			hfs_bnode_put(new_node);
> +			return err;
> +		}
> =C2=A0
> =C2=A0		/* create index data entry */
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> @@ -463,6 +470,13 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			new_node->parent =3D tree->root;
> =C2=A0		}
> =C2=A0		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> +		if (IS_ERR(fd->bnode)) {
> +			int err =3D PTR_ERR(fd->bnode);
> +
> +			fd->bnode =3D node;
> +			hfs_bnode_put(new_node);
> +			return err;
> +		}
> =C2=A0		/* create index key and entry */
> =C2=A0		hfs_bnode_read_key(new_node, fd->search_key, 14);
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);

The HFS patch is still needed. I replied to it separately.

Thanks,
Slava.
