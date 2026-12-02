Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202208;
	b=n/LnPnMdpGn/7aftPvaS0USP4rti7feuuVWjCEYhIMWXuXF5PIl4eS5h+9vJsTz5eOvt
	 HSJdv9q+qucNuydlv1iizH2ALDjkH0M7UfSzPMtE17wZwUO9N3EajiVqv+XV37XJFXFXp
	 ju0399+cR70unu7Yjb61Ob/xAzW4KJcEoEuX9iZQOFjcDO1sjBXLF9XwcABbV1mpCBHtJ
	 RoVxEm1RQNpjK9a9y0dgA+kugO6kSWIhqSsgECSv9j4ZyDOOf7mqet7ooXvB30DruY6mZ
	 y8+WCbVI+7U8yQshfCl8vW9IzIH517xZPjWDXsRp0aZejiwYilWBaNqaY0XpsgtfhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202208;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:To:Cc:From:Mime-Version:
	 X-Lms-Return-Path:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 Subject:References;
	bh=r/6GNCbtUS5SfZWYfaVHE0MYAyCRWIHjGoFChUX4tPc=;
	b=iop2FYOW+KxHvARohG9Fmyt2ONtp81easnfyubfoFgvSFMSDC3JLL33BvaOWX0LzuDEh
	 e9oYd3WHbN8Tvg5ESbE0UjqK2qICe919gM3PjTlISxWnUHvA0iAK5uDvu3GUp6TMpT5rq
	 EU1D5FCFjoO4snbpJKFUgQ290UdMrJGTdjilKJJrv8+UWqYZwS+7x/CX3nesQ/h9KqgkC
	 eVg5LTz4uz7DZPBpw7l4L6QJzpSu4+RSdYg2DbLNGw3yfnYrL5JKVUPktKBOq+znMYZWC
	 d+QxOx0InfZimXcNP4cJ7e1ZHRPSFlQDtBLY1uTA7LpLIOu6+A/aKl9Mxq1meB0hGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VgNUK8Zp;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D21606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 09:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VgNUK8Zp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796202200; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=r/6GNCbtUS5SfZWYfaVHE0MYAyCRWIHjGoFChUX4tPc=;
 b=VgNUK8ZpasTKSMUMCJ1PVQUUoERSZUX5P3MCoFcOcFrKyT2gdmO/Nq9upIMvKy/DIMXKE8
 tuQjvbUeLDDHU499gLlXvqzwG6eC4blXlzrVtwhROz7ScjbFC60mI2YdhMkpkeans2yyk2
 WpZCcBT5Cr7mn6FdT0DaS6SEl2HjocY7DXf552VRQTVMTQodxkxcvcNs0QoVBGun7q9FSw
 vJkzz4nP6sN+dKOxJKCcJeeHTE6HZwxXIblh33roa/NB5GKd9LI2+2m/9LmPcBf4t5j1bH
 FxbAVKy8Vm/eEoFcgplvYkGxbW+aakq3zgKyzFyewbVCXwm7KvbGTChPXM5AYA==
Date: Wed, 02 Dec 2026 17:03:14 +0800
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.be5b28c8.0ab6.405d.b063.f46814ff7c44@bytedance.com>
To: "Christoph Hellwig" <hch@lst.de>
Cc: <brauner@kernel.org>, <linux-xfs@vger.kernel.org>, 
	<linux-fsdevel@vger.kernel.org>
From: "changfengnan" <changfengnan@bytedance.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+16b0fded5+fb55fc+vger.kernel.org+changfengnan@bytedance.com>
In-Reply-To: <20261202082058.1799710-1-hch@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] iomap: don't call sb_init_dio_done_wq from the simple dio read path
References: <20261202082058.1799710-1-hch@lst.de>

> From: "Christoph Hellwig"<hch@lst.de>
> Date:=C2=A0 Wed, Dec 2, 2026, 16:21
> Subject:=C2=A0 [PATCH] iomap: don't call sb_init_dio_done_wq from the sim=
ple dio read path
> To: <brauner@kernel.org>
> Cc: <linux-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, <changf=
engnan@bytedance.com>
> Since commit bcb0d867a601 ("iomap: use bio_complete_in_task for
> buffered simple dio read failures"), the simple read path doesn't
> ever use the per-sb dio aio workqueue, so don't initialize it.
>=C2=A0
> Signed-off-by: Christoph Hellwig <hch@lst.de>

Looks good to me.
Reviewed-by: Fengnan Chang <changfengnan@bytedance.com>

> ---
> =C2=A0fs/iomap/direct-io.c | 7 -------
> =C2=A01 file changed, 7 deletions(-)
>=C2=A0
> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index f00b0841fdd0..0d6ce1a30b2c 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -1001,13 +1001,6 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb=
, struct iov_iter *iter,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto out_di=
o_end;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> =C2=A0
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0if (unlikely(!iomi->inode->i_sb->s_dio_done_=
wq &&
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0!is_sync_kiocb(iocb))) {
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D sb_init_=
dio_done_wq(iomi->inode->i_sb);
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret < 0)
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0goto out_dio_end;
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> -
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0trace_iomap_dio_rw_begin(iocb, iter, 0,=
 0);
> =C2=A0
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bio =3D bio_alloc_bioset(iomi->iomap.bd=
ev,
> --=C2=A0
> 2.53.0
>=C2=A0
