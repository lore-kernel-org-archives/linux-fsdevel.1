Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556368;
	b=xmRJ4eEWngq3wCVue9Jcegfb91KpGbi56DL8HXNXGI5KP/p1oYRT3bjtZBLTAPB2008R
	 yfkei0C1e1JawosmwUwz5tGbcgvmEsLkG7+KrFhEEP99CQDh6b0jxncr6GClsxUF3cm6+
	 x76MMm5iSTXBOh066dqe9iH/UgEHdIHavFrJGNwInr0ve5QHMeBZ3wIt7Ox5yvoLwxzxr
	 4vVeYlQ4EgmFL7jBtUaeOBBiGroA2xBJ2IPeNBpKpqpAEwUDQ6SjmRZaAOGKMd3EA0Sjf
	 g56NSLdG9KeQ5lyZrjIu0jUMFmIqQ5jdM0Dt0oDt80GF0H5j1JC6YQLSn+sZ9N8au/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dss4LGcL0hXhBsyk4qz+lCuPcUEi+noJMOWoSRPxGc4=;
	b=inGZKL92g/a/wQiDUGmOqgrTxPwEBJY3KlwIuoiBFyS0Nh0JTq5JUryVTRaIk18QPi7Z
	 p0K3nYYX41DRIrT30WEN7zxvYnb4szXe3a2Q63N0Z8ge3JlvMzw0ZgWliWA3SD9YH0opH
	 dZuMnEa5pd2nC6HtA+6tUgtq9i3sT3XLpQBpVFhmXVXeEvzwTAuwskVmWQnbUoWGLkBMR
	 jPeE2zKK+qqJcc2azp4WlT6sNCPsPH21hFDXFHtWsJ1TrNsUG+cM74CGSCiXYtBrbXG2j
	 Y/VWr+D81tLewOhsidbFTQxR6s1zjEYRz7Z4s5bt0CNiioA1z3MYUfXih28ts3eK/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="dg4/lBzC";
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E7D606A33A
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 01:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E7D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dg4/lBzC
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680c5f45206so817285d50.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 17:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797556365; x=1798161165; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dss4LGcL0hXhBsyk4qz+lCuPcUEi+noJMOWoSRPxGc4=;
        b=dg4/lBzC6V0aOLvY7eUNwly1b2BsLV/WeTljsc2fvaLYv+B3UE0AqO4fKhGGKKZXLE
         FPFrAeaTSPL00600kf3xIbnq6uWD9rgzcIjIHJscw3TB1NZ3zHR/Jx9Xb0cJGcQnEqf4
         yqoC+8sxVM+9E0JNJpv3eO36Tnk6ugXhm98te61lq1jh0IyxVVWSSoXvZQLGEMH0gwx2
         MOL69p3013b791HLoFS4Tp/n06xlYIJCbl1rzdRJZ67lC+l/DCMle5sW60Y58v7b1cIq
         /qbr+8L2JiFaDLOuCuqWSFcJx7zlcSm9KxF2fhQMk0w1bbK0etXoG/+8aHISubPSnTu9
         8Ijw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556365; x=1798161165;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dss4LGcL0hXhBsyk4qz+lCuPcUEi+noJMOWoSRPxGc4=;
        b=jEtXLwp1zNILWgxrOOOnQu6/qlxEVx1Z9hXNCXHkpYLhtZJ1mhim4twZjXBWRtyMm7
         qQRPvlqf20C0+p1qAIHJ2eG/Cov1Jp94dFweXJ5ZwmXy9WBJIeOZGQQp8at4iOTjOeQN
         tqM+6KcijDtPxaDlz97KY91Z7noqieTND6CzvSJI0yOyPya88Lw5u8weRzJvJAeKbIKm
         ioZO/86p8scQ0oRUQG5zzc79rK9RkfpAuupSl7SOQ+8W7FMY09/JDbC02mf0ap6rGa17
         HWX1pa1Tbqowrk1fcpQ8cyHYxdqF08J4Vgtz2rK6XLGTf3qgPXP5TFD353NCmFYVD7ID
         NA4g==
X-Gm-Message-State: AB4q+uG3Yo3UokTV5IG5Ybb0QZXR6BxTS7MUtxlpvjwY7Lt+17juTlw/
	05dMrD8RCGSW8dSTC6ADYsrQqyFenlTlXL4b3TQAVtzSeUOqZN68YkqzdZY+xFkqUWNaoVjnD9U
	BVY8urc8=
X-Gm-Gg: AZFdTZdJZBLXsbRgQmNdA/8Ly7L/6BnuTS5GWoSJJLqQmLJNztBNb79rVrX3LsljNMH
	ecEr4h+zTT8jACQk6DJSPjybwh6ro+AQuo/tEdnzCJFJ0V+aA7ZbX/f2gbDneiMttkjGHX4P3ND
	4cyQDpQ6toieyS3yP2lPfVCTyVneymnPHiAjw4sRTD/fLyUy0R+1WiOCvbzdRvqikfmRuhm3eQd
	uGNTlo2BMnKeuwXwq8adFiFserJLDcTrPHI6g7HAgsGtwd3HUsQT7v12+SE3FePjeaLDXT0bzUN
	jpP/q6npnd72Zd6EBZCH3g4Xo47zBn40FBERfx2M3P/sYfHTXNHaSOHWjFGi0Bzqu3dykPYnyz6
	6io+FNQzJbV6TYMxfPUoyncjC818YrjT+IxmIvNrAQNpK22tAM9+C0z8ggPTjq3h+HCKOJ4cGvW
	3KdF8uTA6gHB689/XcxhLqyfDFkPEUfq3iN7WWNFsY85rdUR3s4OCS623jps4sJ4/RzRDBLhpK7
	huqezAc6wV4jlKUqecqv0Zz1mlqK2LquJX7+MsYKwzLtNVq8AVADfVtLa/Z3mCICr8Cz0D8+3l/
	TVWkS+TZqPUPLEu6Kpi99xixblX7K2J/lKL6rP5S2ruU7kXmDRVLuKV4AYH7MXipc6li9kH6GcD
	cIksHKNaaO/NpKk0pi/pjqEK5h1OabUy6MJtcQK4VoxB3gRfTLXXCgM1MUuAMRrc+f6LSx/J2bb
	D7R6VklhKjK0hlRAxVBWI3Rc3UZuzDyi+S092H92xajyIi3ktBZJOA+sCRCpigQA==
X-Received: by 2002:a05:690c:e188:20b0:8b7:84cb:c0be with SMTP id 00721157ae682-8b7d8a4cd45mr10845047b3.94.1797556365202;
        Thu, 17 Dec 2026 17:12:45 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:e7ed:18df:9fd8:6fd8? ([2600:1700:6476:1430:e7ed:18df:9fd8:6fd8])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8462b52sm47066927b3.25.2026.12.17.17.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:12:44 -0800 (PST)
Message-ID: <7c9a089fdff2dff78792cabb8a7d9dcf6190eb76.camel@dubeyko.com>
Subject: Re: [PATCH 2/2] hfs: check hfs_bnode_find() return value in brec.c
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>, John Paul Adrian
 Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org
Date: Thu, 17 Dec 2026 17:12:43 -0800
In-Reply-To: <20261216230916.100451-3-davemadmaxxx@gmail.com>
References: <20261216230916.100451-1-davemadmaxxx@gmail.com>
	 <20261216230916.100451-3-davemadmaxxx@gmail.com>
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

The parent node number doesn't come from the volume here.
new_node->parent was set when hfs_brec_find() went down through the
parent node, or it is the new root made by hfs_btree_inc_height(). The
lookup can fail because hfs_release_folio() frees B-tree nodes that
nobody holds. Reading the parent node again can then fail with -ENOMEM,
or with -EIO on an I/O error or a node that fails the checks in
hfs_bnode_find(). Could you describe it this way in v2?

>=20
> Check IS_ERR(fd->bnode) in both paths, release new_node, avoid
> leaving
> an ERR_PTR in fd->bnode (which callers pass to hfs_find_exit()), and
> propagate the error code.
>=20
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

Please add a Fixes tag:

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

> ---
> =C2=A0fs/hfs/brec.c | 14 ++++++++++++++
> =C2=A01 file changed, 14 insertions(+)
>=20
> diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> index 5a2f740dd..8d66cb35c 100644
> --- a/fs/hfs/brec.c
> +++ b/fs/hfs/brec.c
> @@ -149,6 +149,13 @@ int hfs_brec_insert(struct hfs_find_data *fd,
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

But a few lines below, the result of __hfs_brec_find() is ignored, both
here and in hfs_brec_update_parent(). If the parent node has a record
with an invalid key, __hfs_brec_find() returns -EINVAL before it sets
fd->record. fd->record then still holds the position from the previous
search in the child node, and the new index record is inserted at that
position in the parent. Could you check this result too, the same way
as the HFS+ fix does?

        res =3D __hfs_brec_find(fd->bnode, fd);
        if (res && res !=3D -ENOENT) {
                ...
                return res;
        }

-ENOENT only means that there is no exact match, which is the normal
case here.

> @@ -449,6 +456,13 @@ static int hfs_brec_update_parent(struct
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

The current hfs tree has changed this place: hfs_bnode_read_key() now
takes the size of the key buffer, returns an error, and is called
before the parent lookup. Your patch doesn't apply there, so please
rebase v2 on the current hfs tree. I resolved the conflict by hand for
testing; the result is just the IS_ERR() check right after the lookup.

I tested this patch on top of the current hfs tree in a KASAN/lockdep
VM. I used a test-only module parameter that makes the parent lookup
after a node split fail, and then created files on a fresh HFS volume:

- Without your patch: general protection fault in __hfs_brec_find()
  called from hfs_brec_insert() ("KASAN: null-ptr-deref"). The task
dies
  holding the catalog tree lock, and writeback then hangs on it.
- With your patch: one touch fails with -EIO and the other files are
  created. There is no oops, and the volume unmounts and mounts again.
  fsck.hfs reports "Invalid sibling link", since the new leaf node is
  in the leaf chain but has no index record. That is expected after an
  insert fails halfway through.

xfstests -g quick on HFS shows no new failures: 10 tests failed, all of
them known failures from the baseline. There are no new KASAN or
lockdep reports.

Thanks,
Slava.
