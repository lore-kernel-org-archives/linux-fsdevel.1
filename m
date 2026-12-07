Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687352;
	b=YO2mQGx5pA0GgxF/iUp74rW4RBAyO5uO7ffz0Dfs+sMX/X7FB9LJb3lm372k/nqklbX9
	 5bmvKDx0WueAjmG0q/DKdQcmzvVTO6TlraPN4VOMXmB3H9ghXF3DMNmeAQa9d2IuR8v7Z
	 oibevEHOtNPkp26dzVbCv6v3WU9a5FJ1BiQ53KUARzYLfgs410W06+UC3in2thn3JI6CE
	 O/W+Aq2l52sYrul+eKuoAii4O/kfBWr+1qAOy7g18J5qacIHbBq+VpQgGL0iiQPsxYh3Y
	 y51bFuE6hrwg33QjeM5nhb5p+OihYakHRxcxWzzA9Vjk5DITef5XjBGf+/Pmt2zcznA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=swWHUwnTIhLLWO3qeSIWZXbwSM/K6KcUv6uuyCnOkU8=;
	b=wgYooNkFcQ4/zbNK7M9AvqpD6sk9mX+QFB1MQsBbEmUP80kIF98S3ahPjoef5rrzAOQH
	 FmIVhfERgUMqyUD47HL1YfEwvyS/9wKbyKsSvKcm0Rso37AF1x5UFRq1Myr3IcPfwqp5D
	 J3/WRqC+XON/7Hu2iZwlenYDFJu8z6Ar2OsJonELR6EhI49JLtqfd5GT4HOMtkEp/iYEB
	 ah6+5HYJb1vT2jDHAXJoaU57bo0MiKLIOWlDYuKrSMyXejGWbsb8vgbENK5lmuR3bFoql
	 1HUodeBQHUafkVd0XYXoShvLUIN8DOTkp2t+X8NfNn38BAMLxJbZ/91iZWI9h0aMlHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aPNyeRy0;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5894606A32D
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 23:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5894606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aPNyeRy0
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b10d24345dso32390447b3.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 15:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796687351; x=1797292151; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=swWHUwnTIhLLWO3qeSIWZXbwSM/K6KcUv6uuyCnOkU8=;
        b=aPNyeRy0NP0Tteer2ijj+/ql4pvMsDNhyy+mNYWMJQePlhzcZqSTyke6aGQJFvALAf
         LNw2jrmZDoFosiD44kerP61Co+YCudIoKCnE72ksdMs01aJD3PnP+y6/G2XLaY1piuGE
         UcY5s9YkrhO7H1PaYOGMdAtDqzeki/vPaAeScDpmcTMwpL0Cy8HqO9rLa2AVbIH3VTPS
         MB4NbQCZWl2/NnKaCW5NwJqYmk8wHqDb/q6mAJ43F3aHktmjOc6tW8Gal+hTKPHKywhx
         MyJ9KJpvcGZt6SeF7/0uSG47tbQjON5iSB22045bxCzLl+wfm+pyGwK2vdb4+6f/Fr/8
         EpTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687351; x=1797292151;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=swWHUwnTIhLLWO3qeSIWZXbwSM/K6KcUv6uuyCnOkU8=;
        b=HYiDecfNbdRQCAjxbmY6BTepd51IdTSPLcWyfD5GcovYk99rfAAVv/IX/JHU7qbV9Y
         SOR4ULqmWbvUF9JOjn4/w8MCQtpsUIafOZ9kgCZiW1yDKIpBRA164MMxjsjct2+zL9yb
         8EBoBODRM3Vt6Nq70N/FqbXtj5VtuAftF95EBrijNREtITpC8AL7COmNvLsILVEwnFvH
         18rkWLdZN01TNKilz0FTXqHjZQ/ErHqT50L6PyVlspCyYGP1rIQosQEtj7f74u2iwCkv
         NXjzHYZTNVEy2n0PvYem6mjHJRDps8iRvqK5RUjPksw0OIk1djpMn29vcc3QBbAg4FWK
         75rg==
X-Forwarded-Encrypted: i=1; AL+hErEph39K49MuH8LlCXK7shAjNvwDyVFdyOKazRLTRqioUDAPjMI6fIRzSNkSEC1eXz2IvjfBtbRjJq2LJM9C@vger.kernel.org
X-Gm-Message-State: AB4q+uHC+MFIxbmL8B6sb3FF+lmObYfpNcI1Vag1HnWpjKsXf3pIfYGB
	wUxtxMmahHglytt9UzETybOpBtvqV6exmfMz/FJ16SQiPi9WH7Tfeo79K3ghzjUk78l4DwdI25G
	k58Y0
X-Gm-Gg: AZFdTZc3hpwnnzNcyRSuegFfvtDg/6JeQMUOTT8MbJjWa0YTXAmCc/GqxMpF4N1Zcr+
	zc/nNvfiKQ2R4mcRuQ9D4WMb+lUE7t/7RRoJCl5KgUgDdx6stBNv9xXq825Wr23R6W64mmKH+5G
	WsW3xYOUs+4UwrSwv1tpsZxHdFAWAY4esWLFOLnaySwF817SB7BRgPGDFV4phPVDf0zLcABRYuN
	WVKaEEvLJuUW0CsCdUVK2fYW/iE2U0Z28f8ATSJM71cU3B9FBUX2LYv9wTVVvh1dMKPtz9tmc5u
	aFXoveOnSGPQ08gw2TYO5TwBT2aObkdbJgaw/fR88uR3IRGleocXTwR65U1/VCR2xMM5oCznB6c
	D88bPvu/5qaO0yvuNR3pe1c6pSOvbkSDWW+OBkazQYC+xN6L75foWC2YuoqodAK/RRFepEfMlUl
	PVD2RsNnl+DW2T+gkfVHaSFTNrkNExfoScF23NI77BEh+4Doj40WJt9UOwsh0b7BtmWdk2grWxv
	jFmwVHcEQ0Hdhk2y1ljsdAAU5wLCKpeE+ZI+vqcEdvmS/DJfkoGt8KaflSpdlLxAsISsagrhxJ4
	HzcEch72DBmAWE/VpF0Xtiw4RkuDJRl4j32jg8LoPbCKMIEAETQZaLc/5ATwzz6sdeAMV1EGLWJ
	cQZ6FahBluT7aEFE+hInjLahE1dWkNgK0q3BKl4GqrS002FUcDGdaGrGTCw5uiBmxIfYEiZO0gn
	X67gwBk0Gdjbc7vtLBHyM=
X-Received: by 2002:a05:690e:190d:b0:67c:2804:fac7 with SMTP id 956f58d0204a3-67f72438bdfmr6166905d50.74.1796687350362;
        Mon, 07 Dec 2026 15:49:10 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:f33d:3145:e744:5227? ([2600:1700:6476:1430:f33d:3145:e744:5227])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm5106417d50.4.2026.12.07.15.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:49:09 -0800 (PST)
Message-ID: <131d32680ef1404856c83138532da3f9515ed04e.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfs: add KUnit tests for 512-byte b-tree node
 operations
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Mar Dominguez <mar@talkjune.com>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:49:08 -0800
In-Reply-To: <SQ0YV5B1ImbWEu7em5UuJu8XqNUvyvEANxTD@talkjune.com>
References: <SQ0YV5B1ImbWEu7em5UuJu8XqNUvyvEANxTD@talkjune.com>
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

On Mon, 2026-12-07 at 22:47 +0000, Mar Dominguez wrote:
> Add a KUnit suite for hfs_bnode_write(), hfs_bnode_clear(),
> hfs_bnode_copy() and hfs_bnode_move() (along with the u8/u16 and read
> helpers) on standard 512-byte HFS b-tree nodes.
>=20
> Because multiple 512-byte HFS nodes share a single page at different
> page_offset values, each test places its node at a non-zero
> page_offset
> and fills the rest of the page with a guard byte, checking after each
> operation that both the node contents match expectations and the
> surrounding regions of the page are untouched.=C2=A0 The suite covers
> normal
> ranges, overlapping and disjoint moves, copies between nodes on
> separate
> pages and on the same page, length clamping at node_size, out-of-
> range
> offsets and zero-length requests.
>=20
> Export the helpers with EXPORT_SYMBOL_IF_KUNIT(), as the existing HFS
> tests do for string.c and inode.c.
>=20
> Found and written with an LLM coding assistant.
>=20
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Mar Dominguez <mar@talkjune.com>
> ---
> Changes in v2:
> - Rename fs/hfs/bnode_test.c to fs/hfs/hfs_bnode_test.c (and update
> =C2=A0 fs/hfs/Makefile) to match hfs_time_test.o and avoid module name
> =C2=A0 clashes with HFS+ (thanks, Slava).
> - Trim the file header comment to a brief file-level description.
> - Use HFS_BTREE_NODE_SIZE from <linux/hfs_common.h> instead of a
> local
> =C2=A0 TEST_NODE_SIZE constant.
> - Link to v1:
> https://lore.kernel.org/linux-fsdevel/tRHvNuoAiBLt3aKUarIP1sTwJoGpSBPJHRt=
P@talkjune.com/
>=20
> Notes:
> Depends on [PATCH v3] hfs: reject b-tree node sizes other than 512
> bytes
> (
> https://lore.kernel.org/linux-fsdevel/KAvqzgZqK2um4RMFOgD9QYWvCXEJPqY4bPi=
S@talkjune.com
> /),
> which defines HFS_BTREE_NODE_SIZE in include/linux/hfs_common.h,
> applied
> on top of hfs/for-next (a2c27efbbd43).
>=20
> Tested with KUnit on UML with CONFIG_KASAN=3Dy (kunit.py run --
> kunitconfig=3Dfs/hfs
> --kconfig_add CONFIG_KASAN=3Dy 'hfs*'): all 20 tests pass (hfs_string
> 3/3,
> hfs_time 13/13, hfs_bnode 4/4), W=3D1 clean on fs/hfs/.
>=20
> =C2=A0fs/hfs/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 2 +-
> =C2=A0fs/hfs/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0 10 ++
> =C2=A0fs/hfs/hfs_bnode_test.c | 343
> ++++++++++++++++++++++++++++++++++++++++
> =C2=A03 files changed, 354 insertions(+), 1 deletion(-)
> =C2=A0create mode 100644 fs/hfs/hfs_bnode_test.c
>=20
> diff --git a/fs/hfs/Makefile b/fs/hfs/Makefile
> index be68c5305..3e57d9f26 100644
> --- a/fs/hfs/Makefile
> +++ b/fs/hfs/Makefile
> @@ -10,4 +10,4 @@ hfs-objs :=3D bitmap.o bfind.o bnode.o brec.o btree.o
> \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
part_tbl.o string.o super.o sysdep.o trans.o
> =C2=A0
> =C2=A0# KUnit tests
> -obj-$(CONFIG_HFS_KUNIT_TEST) +=3D string_test.o hfs_time_test.o
> +obj-$(CONFIG_HFS_KUNIT_TEST) +=3D string_test.o hfs_time_test.o
> hfs_bnode_test.o
> diff --git a/fs/hfs/bnode.c b/fs/hfs/bnode.c
> index ec1b0189a..1d84e0809 100644
> --- a/fs/hfs/bnode.c
> +++ b/fs/hfs/bnode.c
> @@ -12,6 +12,7 @@
> =C2=A0#include <linux/pagemap.h>
> =C2=A0#include <linux/slab.h>
> =C2=A0#include <linux/swap.h>
> +#include <kunit/visibility.h>
> =C2=A0
> =C2=A0#include "btree.h"
> =C2=A0
> @@ -54,6 +55,7 @@ void hfs_bnode_read(struct hfs_bnode *node, void
> *buf, u32 off, u32 len)
> =C2=A0		off =3D 0; /* page offset only applies to the first
> page */
> =C2=A0	}
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read);
> =C2=A0
> =C2=A0u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off)
> =C2=A0{
> @@ -62,6 +64,7 @@ u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32
> off)
> =C2=A0	hfs_bnode_read(node, &data, off, 2);
> =C2=A0	return be16_to_cpu(data);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read_u16);
> =C2=A0
> =C2=A0u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
> =C2=A0{
> @@ -70,6 +73,7 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32
> off)
> =C2=A0	hfs_bnode_read(node, &data, off, 1);
> =C2=A0	return data;
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read_u8);
> =C2=A0
> =C2=A0void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
> =C2=A0{
> @@ -116,6 +120,7 @@ void hfs_bnode_write(struct hfs_bnode *node, void
> *buf, u32 off, u32 len)
> =C2=A0	memcpy_to_page(page, off, buf, len);
> =C2=A0	set_page_dirty(page);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write);
> =C2=A0
> =C2=A0void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data)
> =C2=A0{
> @@ -123,12 +128,14 @@ void hfs_bnode_write_u16(struct hfs_bnode
> *node, u32 off, u16 data)
> =C2=A0	// optimize later...
> =C2=A0	hfs_bnode_write(node, &v, off, 2);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write_u16);
> =C2=A0
> =C2=A0void hfs_bnode_write_u8(struct hfs_bnode *node, u32 off, u8 data)
> =C2=A0{
> =C2=A0	// optimize later...
> =C2=A0	hfs_bnode_write(node, &data, off, 1);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write_u8);
> =C2=A0
> =C2=A0void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len)
> =C2=A0{
> @@ -154,6 +161,7 @@ void hfs_bnode_clear(struct hfs_bnode *node, u32
> off, u32 len)
> =C2=A0	memzero_page(page, off, len);
> =C2=A0	set_page_dirty(page);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_clear);
> =C2=A0
> =C2=A0void hfs_bnode_copy(struct hfs_bnode *dst_node, u32 dst,
> =C2=A0		=C2=A0=C2=A0=C2=A0 struct hfs_bnode *src_node, u32 src, u32 len)
> @@ -175,6 +183,7 @@ void hfs_bnode_copy(struct hfs_bnode *dst_node,
> u32 dst,
> =C2=A0	memcpy_page(dst_page, dst, src_page, src, len);
> =C2=A0	set_page_dirty(dst_page);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_copy);
> =C2=A0
> =C2=A0void hfs_bnode_move(struct hfs_bnode *node, u32 dst, u32 src, u32
> len)
> =C2=A0{
> @@ -196,6 +205,7 @@ void hfs_bnode_move(struct hfs_bnode *node, u32
> dst, u32 src, u32 len)
> =C2=A0	kunmap_local(ptr);
> =C2=A0	set_page_dirty(page);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_move);
> =C2=A0
> =C2=A0void hfs_bnode_dump(struct hfs_bnode *node)
> =C2=A0{
> diff --git a/fs/hfs/hfs_bnode_test.c b/fs/hfs/hfs_bnode_test.c
> new file mode 100644
> index 000000000..fc02e49a2
> --- /dev/null
> +++ b/fs/hfs/hfs_bnode_test.c
> @@ -0,0 +1,343 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * KUnit tests for HFS b-tree node operations
> + */
> +
> +#include <kunit/test.h>
> +#include <linux/gfp.h>
> +#include <linux/hfs_common.h>
> +#include <linux/highmem.h>
> +#include <linux/mm.h>
> +#include <linux/overflow.h>
> +#include <linux/string.h>
> +#include "btree.h"
> +
> +#define TEST_GUARD_BYTE		0xa5
> +
> +static void hfs_bnode_test_free_page(void *data)
> +{
> +	__free_page(data);
> +}
> +
> +static struct hfs_btree *hfs_bnode_test_tree(struct kunit *test)
> +{
> +	struct hfs_btree *tree;
> +
> +	tree =3D kunit_kzalloc(test, sizeof(*tree), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, tree);
> +	tree->node_size =3D HFS_BTREE_NODE_SIZE;
> +	tree->pages_per_bnode =3D 1;
> +
> +	return tree;
> +}
> +
> +static struct page *hfs_bnode_test_alloc_page(struct kunit *test)
> +{
> +	struct page *page;
> +	void *p;
> +
> +	page =3D alloc_page(GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, page);
> +	KUNIT_ASSERT_EQ(test, 0,
> +			kunit_add_action_or_reset(test,
> +						=C2=A0
> hfs_bnode_test_free_page,
> +						=C2=A0 page));
> +
> +	p =3D kmap_local_page(page);
> +	memset(p, TEST_GUARD_BYTE, PAGE_SIZE);
> +	kunmap_local(p);
> +
> +	return page;
> +}
> +
> +static struct hfs_bnode *hfs_bnode_test_init_node(struct kunit
> *test,
> +						=C2=A0 struct hfs_btree
> *tree,
> +						=C2=A0 struct page *page,
> +						=C2=A0 unsigned int
> page_offset)
> +{
> +	struct hfs_bnode *node;
> +
> +	KUNIT_ASSERT_LE(test, page_offset + HFS_BTREE_NODE_SIZE,
> PAGE_SIZE);
> +
> +	node =3D kunit_kzalloc(test, struct_size(node, page, 1),
> GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, node);
> +	node->tree =3D tree;
> +	node->page_offset =3D page_offset;
> +	node->page[0] =3D page;
> +	memzero_page(page, page_offset, HFS_BTREE_NODE_SIZE);
> +
> +	return node;
> +}
> +
> +/* Offset of the first byte that differs, or @len */
> +static u32 hfs_bnode_test_diff(const u8 *a, const u8 *b, u32 len)
> +{
> +	u32 i;
> +
> +	for (i =3D 0; i < len; i++)
> +		if (a[i] !=3D b[i])
> +			break;
> +
> +	return i;
> +}
> +
> +static void hfs_bnode_test_check_guard(struct kunit *test, struct
> page *page,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int start, unsigned
> int len)
> +{
> +	const u8 *p, *bad;
> +
> +	if (!len)
> +		return;
> +
> +	p =3D kmap_local_page(page);
> +	bad =3D memchr_inv(p + start, TEST_GUARD_BYTE, len);
> +	KUNIT_EXPECT_NULL_MSG(test, bad,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "guard byte modified at page offset
> %td",
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 bad ? bad - p : 0);
> +	kunmap_local(p);
> +}
> +
> +static void hfs_bnode_test_check_node(struct kunit *test,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct hfs_bnode *node,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const u8 *expected)
> +{
> +	u8 buf[HFS_BTREE_NODE_SIZE];
> +	u32 diff;
> +
> +	memcpy_from_page(buf, node->page[0], node->page_offset,
> +			 HFS_BTREE_NODE_SIZE);
> +	diff =3D hfs_bnode_test_diff(buf, expected,
> HFS_BTREE_NODE_SIZE);
> +	KUNIT_EXPECT_EQ_MSG(test, diff, HFS_BTREE_NODE_SIZE,
> +			=C2=A0=C2=A0=C2=A0 "node contents differ at offset %u",
> diff);
> +}
> +
> +/* Check node contents and that the rest of the shared page is
> untouched */
> +static void hfs_bnode_test_check(struct kunit *test, struct
> hfs_bnode *node,
> +				 const u8 *expected)
> +{
> +	unsigned int end =3D node->page_offset + HFS_BTREE_NODE_SIZE;
> +
> +	hfs_bnode_test_check_node(test, node, expected);
> +	hfs_bnode_test_check_guard(test, node->page[0], 0, node-
> >page_offset);
> +	hfs_bnode_test_check_guard(test, node->page[0], end,
> PAGE_SIZE - end);
> +}
> +
> +static u8 *hfs_bnode_test_pattern(struct kunit *test, u32 size, u8
> seed)
> +{
> +	u8 *buf;
> +	u32 i;
> +
> +	buf =3D kunit_kmalloc(test, size, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, buf);
> +	for (i =3D 0; i < size; i++)
> +		buf[i] =3D seed + i * 7 + (i >> 8);
> +
> +	return buf;
> +}
> +
> +static void hfs_bnode_write_test(struct kunit *test)
> +{
> +	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
> +	struct page *page =3D hfs_bnode_test_alloc_page(test);
> +	struct hfs_bnode *node;
> +	const struct { u32 off, len; } ranges[] =3D {
> +		{ 0, sizeof(struct hfs_bnode_desc) },
> +		{ 14, 100 },
> +		{ 250, 128 },
> +		{ HFS_BTREE_NODE_SIZE - 6, 6 },
> +	};
> +	u8 *expected, *data, *buf;
> +	u32 i;
> +
> +	node =3D hfs_bnode_test_init_node(test, tree, page,
> HFS_BTREE_NODE_SIZE);
> +
> +	expected =3D kunit_kzalloc(test, HFS_BTREE_NODE_SIZE,
> GFP_KERNEL);
> +	buf =3D kunit_kzalloc(test, HFS_BTREE_NODE_SIZE, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, expected);
> +	KUNIT_ASSERT_NOT_NULL(test, buf);
> +	data =3D hfs_bnode_test_pattern(test, HFS_BTREE_NODE_SIZE,
> 0x11);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(ranges); i++) {
> +		hfs_bnode_write(node, data, ranges[i].off,
> ranges[i].len);
> +		memcpy(expected + ranges[i].off, data,
> ranges[i].len);
> +
> +		hfs_bnode_read(node, buf, ranges[i].off,
> ranges[i].len);
> +		KUNIT_EXPECT_MEMEQ_MSG(test, buf, data,
> ranges[i].len,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "read back at offset %u",
> ranges[i].off);
> +	}
> +
> +	/* record offset at the end of the node and single-byte
> helper */
> +	hfs_bnode_write_u16(node, HFS_BTREE_NODE_SIZE - 2, 0x1234);
> +	expected[HFS_BTREE_NODE_SIZE - 2] =3D 0x12;
> +	expected[HFS_BTREE_NODE_SIZE - 1] =3D 0x34;
> +	KUNIT_EXPECT_EQ(test, 0x1234,
> +			hfs_bnode_read_u16(node, HFS_BTREE_NODE_SIZE
> - 2));
> +
> +	hfs_bnode_write_u8(node, 8, 0xab);
> +	expected[8] =3D 0xab;
> +	KUNIT_EXPECT_EQ(test, 0xab, hfs_bnode_read_u8(node, 8));
> +
> +	/* write past the end of the node must clamp and leave guard
> bytes */
> +	hfs_bnode_write(node, data, HFS_BTREE_NODE_SIZE - 4, 16);
> +	memcpy(expected + HFS_BTREE_NODE_SIZE - 4, data, 4);
> +
> +	/* out-of-range offset and zero-length writes are no-ops */
> +	hfs_bnode_write(node, data, HFS_BTREE_NODE_SIZE, 4);
> +	hfs_bnode_write(node, data, 0, 0);
> +
> +	hfs_bnode_test_check(test, node, expected);
> +}
> +
> +static void hfs_bnode_clear_test(struct kunit *test)
> +{
> +	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
> +	struct page *page =3D hfs_bnode_test_alloc_page(test);
> +	struct hfs_bnode *node;
> +	u8 *expected;
> +
> +	node =3D hfs_bnode_test_init_node(test, tree, page,
> +					HFS_BTREE_NODE_SIZE * 2);
> +	expected =3D hfs_bnode_test_pattern(test, HFS_BTREE_NODE_SIZE,
> 0x5a);
> +	hfs_bnode_write(node, expected, 0, HFS_BTREE_NODE_SIZE);
> +	hfs_bnode_test_check(test, node, expected);
> +
> +	hfs_bnode_clear(node, 14, 20);
> +	memset(expected + 14, 0, 20);
> +	hfs_bnode_test_check(test, node, expected);
> +
> +	/* clear past the end of the node clamps to node_size */
> +	hfs_bnode_clear(node, HFS_BTREE_NODE_SIZE - 8, 32);
> +	memset(expected + HFS_BTREE_NODE_SIZE - 8, 0, 8);
> +	hfs_bnode_test_check(test, node, expected);
> +
> +	/* out-of-range offset and zero-length clears are no-ops */
> +	hfs_bnode_clear(node, HFS_BTREE_NODE_SIZE, 8);
> +	hfs_bnode_clear(node, 0, 0);
> +	hfs_bnode_test_check(test, node, expected);
> +
> +	/* what hfs_bnode_put() does for a deleted node */
> +	hfs_bnode_clear(node, 0, HFS_BTREE_NODE_SIZE);
> +	memset(expected, 0, HFS_BTREE_NODE_SIZE);
> +	hfs_bnode_test_check(test, node, expected);
> +}
> +
> +static void hfs_bnode_copy_test(struct kunit *test)
> +{
> +	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
> +	struct page *src_page =3D hfs_bnode_test_alloc_page(test);
> +	struct page *dst_page =3D hfs_bnode_test_alloc_page(test);
> +	struct page *shared_page =3D hfs_bnode_test_alloc_page(test);
> +	struct hfs_bnode *src, *dst, *shared_a, *shared_b;
> +	const struct { u32 dst, src, len; } copies[] =3D {
> +		{ 14, 20, 100 },
> +		{ HFS_BTREE_NODE_SIZE - 64, 10, 64 },
> +		{ 3, 5, HFS_BTREE_NODE_SIZE - 8 },
> +		/* clamped to destination end */
> +		{ HFS_BTREE_NODE_SIZE - 10, 0, 32 },
> +		/* clamped to source end */
> +		{ 0, HFS_BTREE_NODE_SIZE - 12, 32 },
> +		/* zero-length no-op */
> +		{ 0, 0, 0 },
> +	};
> +	u8 *data, *expected;
> +	u32 i, eff_len;
> +
> +	src =3D hfs_bnode_test_init_node(test, tree, src_page,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 HFS_BTREE_NODE_SIZE);
> +	dst =3D hfs_bnode_test_init_node(test, tree, dst_page,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 HFS_BTREE_NODE_SIZE * 3);
> +
> +	data =3D hfs_bnode_test_pattern(test, HFS_BTREE_NODE_SIZE,
> 0x21);
> +	hfs_bnode_write(src, data, 0, HFS_BTREE_NODE_SIZE);
> +	hfs_bnode_test_check(test, src, data);
> +
> +	expected =3D kunit_kzalloc(test, HFS_BTREE_NODE_SIZE,
> GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, expected);
> +	for (i =3D 0; i < ARRAY_SIZE(copies); i++) {
> +		hfs_bnode_copy(dst, copies[i].dst, src,
> copies[i].src,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 copies[i].len);
> +		eff_len =3D min(copies[i].len,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 HFS_BTREE_NODE_SIZE - copies[i].src);
> +		eff_len =3D min(eff_len, HFS_BTREE_NODE_SIZE -
> copies[i].dst);
> +		if (eff_len)
> +			memcpy(expected + copies[i].dst,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 data + copies[i].src, eff_len);
> +		hfs_bnode_test_check(test, dst, expected);
> +	}
> +	hfs_bnode_test_check(test, src, data);
> +
> +	/* copy between two 512-byte nodes sharing the same page */
> +	shared_a =3D hfs_bnode_test_init_node(test, tree, shared_page,
> +					=C2=A0=C2=A0=C2=A0 HFS_BTREE_NODE_SIZE);
> +	shared_b =3D hfs_bnode_test_init_node(test, tree, shared_page,
> +					=C2=A0=C2=A0=C2=A0 HFS_BTREE_NODE_SIZE *
> 3);
> +	hfs_bnode_write(shared_a, data, 0, HFS_BTREE_NODE_SIZE);
> +	hfs_bnode_copy(shared_b, 0, shared_a, 0,
> HFS_BTREE_NODE_SIZE);
> +
> +	hfs_bnode_test_check_node(test, shared_a, data);
> +	hfs_bnode_test_check_node(test, shared_b, data);
> +	hfs_bnode_test_check_guard(test, shared_page, 0,
> HFS_BTREE_NODE_SIZE);
> +	hfs_bnode_test_check_guard(test, shared_page,
> HFS_BTREE_NODE_SIZE * 2,
> +				=C2=A0=C2=A0 HFS_BTREE_NODE_SIZE);
> +	hfs_bnode_test_check_guard(test, shared_page,
> HFS_BTREE_NODE_SIZE * 4,
> +				=C2=A0=C2=A0 PAGE_SIZE - HFS_BTREE_NODE_SIZE *
> 4);
> +}
> +
> +static void hfs_bnode_move_test(struct kunit *test)
> +{
> +	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
> +	struct page *page =3D hfs_bnode_test_alloc_page(test);
> +	struct hfs_bnode *node;
> +	const struct { u32 dst, src, len; } moves[] =3D {
> +		/* overlapping, towards the end (hfs_brec_insert())
> */
> +		{ 102, 100, HFS_BTREE_NODE_SIZE - 200 },
> +		{ 260, 250, 120 },
> +		/* overlapping, towards the start
> (hfs_brec_remove()) */
> +		{ 100, 102, HFS_BTREE_NODE_SIZE - 200 },
> +		{ 250, 260, 120 },
> +		/* disjoint */
> +		{ 260, 14, 200 },
> +		{ 14, 260, 200 },
> +		/* small move */
> +		{ 16, 14, 2 },
> +		/* clamped to node end */
> +		{ HFS_BTREE_NODE_SIZE - 10, 0, 32 },
> +		/* zero-length no-op */
> +		{ 0, 10, 0 },
> +	};
> +	u8 *expected;
> +	u32 i, eff_len;
> +
> +	node =3D hfs_bnode_test_init_node(test, tree, page,
> HFS_BTREE_NODE_SIZE);
> +	expected =3D hfs_bnode_test_pattern(test, HFS_BTREE_NODE_SIZE,
> 0x37);
> +	hfs_bnode_write(node, expected, 0, HFS_BTREE_NODE_SIZE);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(moves); i++) {
> +		hfs_bnode_move(node, moves[i].dst, moves[i].src,
> moves[i].len);
> +		eff_len =3D min(moves[i].len, HFS_BTREE_NODE_SIZE -
> moves[i].src);
> +		eff_len =3D min(eff_len, HFS_BTREE_NODE_SIZE -
> moves[i].dst);
> +		if (eff_len)
> +			memmove(expected + moves[i].dst,
> +				expected + moves[i].src, eff_len);
> +		hfs_bnode_test_check(test, node, expected);
> +	}
> +}
> +
> +static struct kunit_case hfs_bnode_test_cases[] =3D {
> +	KUNIT_CASE(hfs_bnode_write_test),
> +	KUNIT_CASE(hfs_bnode_clear_test),
> +	KUNIT_CASE(hfs_bnode_copy_test),
> +	KUNIT_CASE(hfs_bnode_move_test),
> +	{}
> +};
> +
> +static struct kunit_suite hfs_bnode_test_suite =3D {
> +	.name =3D "hfs_bnode",
> +	.test_cases =3D hfs_bnode_test_cases,
> +};
> +
> +kunit_test_suite(hfs_bnode_test_suite);
> +
> +MODULE_DESCRIPTION("KUnit tests for HFS b-tree node operations");
> +MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");

Thanks for the v2. The rename and the switch to HFS_BTREE_NODE_SIZE
look good.

I applied it on top of the node size v3 patch on hfs/for-next
(a2c27efbbd43) and ran the HFS suites:

- UML with CONFIG_KASAN=3Dy: 20/20 pass.
- x86_64 under QEMU with CONFIG_KASAN=3Dy and CONFIG_DEBUG_VM=3Dy: 20/20
  pass, no KASAN or VM_BUG reports.
- With HFS_FS=3Dm and HFS_KUNIT_TEST=3Dm, hfs.ko and hfs_bnode_test.ko
  build and link with W=3D1.

I also checked again that the tests catch real bugs: removing the
length clamp in hfs_bnode_write() makes hfs_bnode_write_test fail, and
using the wrong destination offset in hfs_bnode_copy() makes
hfs_bnode_copy_test fail.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
