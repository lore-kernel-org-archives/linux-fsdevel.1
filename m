Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678702;
	b=nmNyrEe3umxP16y0/YuBlnBdb58Fk37ef7xt0UfNmoQ83hDH8bogre2QBZhVWmHwLa+N
	 zvFKRDCD4BLvF7jwSRmTkD4+EoE8dc+JEWHn37QjNpIMkwtQ5/W21hrRtGMqtjlk8iQR6
	 75EsgOHsurnXyt3zcHLmGv5hvYdAr2BqlNTUxCpBn3YuOqlPYxz3o+RVjoLWQCdyShnyt
	 zWXjxMhIROVXCM7A7axx8GA/9tnJItbzdSNarPIitYX+WE2eOEiBToWsj44VOzcQ8QZSj
	 HlF8UtgX+P5+AtYYpNXYMLhfR798KsqF6vSp1OcNbfkDgfMbP4M8y2Q0mmKqceapN6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678702;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3EzsDYS3DzluVtJFhuM+eAs0rZPNLgAGbpF73xGcVOY=;
	b=JNHACzyjsfXE6tdlwr9z00ClchwZSssppRbekuk5eMi/tOqeTpmD+bigb3zSNT3GCn6H
	 ltoqSMLTYbS8DNZPsi6XWxYmdjvbMQ2iFjlC1aasdlmwfTwE0vruvthwljS+WLzdgKRfO
	 7msQvYjzIDzCaqdQ6PaDDUwlTwdW/5YRniQ82bMEmh5O1TQcdiUyiMqyu0XeFVV5poSOd
	 eFXGNa4C6XSj0uW1q0Fs4XZM0i2w7DuSQmUhfuDfghXg8eBL4sdyh1GiwWpanoCpPHBkr
	 NK8MSPUcZaG1ZRFoA9oZxRADGoeKD1LU7TKvOT4YhLZ5mxhTqbDZ+068NiccR2re1Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=HBetXejA;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=g1EPXMpg;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E648606A334
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 21:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E648606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=HBetXejA;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=g1EPXMpg
DKIM2-Signature: i=1; m=1; t=1796678701; d=talkjune.com; mf=PGIxYXVqMjVq
	bjVhamlmZWpzcWdlN3Q1bmp4YTZiZWdtd2U1aTViZXJqeXE2ZGN0N3hxd2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:KM8S5GfOUSmyXblJTSaqOl5zx8X9FxwTp2ilXxtUXBECDc7cUV/k
	HmuMzl6Ma8dONMj8ZeMx0PDvLC65ifJhDN1iLbtcEfpiNMLadNlbKv/K0vWGoyFE9EoGLneK
	nYm+ouKUCwSfX56jVcL7Si48kZsuyeWqWO96hRvUQJLWUzXmh7RL+DNdEawdga8fURkUroaO
	DOJssGhOfk6swNL0pt7F6yVr4NuObkdQgEap9g1yDP4gcVImfuJylK8yFFO20ENmT18aVZOy
	nA8lN5WPjhuujsWqV6tr8P9kp6/sg6V9zUSHUaJ2XGt7beGyX/PakAhhyKT5FnbgUHbCKYDp
	0Q==;
Message-Instance: m=1; h=sha256:/xAcvemDEYqZtWo6yVt8lmbs8kxs72ALsIHeKmWG
	U78=:2HKJNIAWnMF4g80OIiLu4fIXy0Yu1RqDqEtK4IaHHaM=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796678701; x=1797283501; bh=
	3EzsDYS3DzluVtJFhuM+eAs0rZPNLgAGbpF73xGcVOY=; b=HBetXejApBqgZcmYksGkMcK14Yl
	0daopV62bIg9Ufor+JHpIa1m1eQ3TfrGuzCFSqHjPtn6IAUDDvTsxr+sthOV+rZ0plIXETomWwl
	UH1C7DyEOXe3pB3uHyjmstWwx/nGcRnCfE4efIW76EFE+bXS/Tnq3ozUrMiz07yBBAQAB02e8vY
	bU3hY8VlQiiK8PzznxCRFCcKynuNYaeZ9SZ6F8WKVwCLrQujMqc7rBsIEDmmd7zTPLt43D1E+Xx
	0oklCfQtLeV4KUxDLrHQcK7ityf5ZU5TCO0oUs33yKG94Y5/mbvcQWA4nkQs5QbUIuApGbmPQw9
	C+52NI7k1bVIkKA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796678701; x=1797283501; bh=
	3EzsDYS3DzluVtJFhuM+eAs0rZPNLgAGbpF73xGcVOY=; b=g1EPXMpgFL5Bvx5OMSWMBzT35Ij
	BX33s22pWTTViNi01hVCewnh+tuNsgAMqMIRpVcQ9kUraaUVqf2j/ZCnKunKB0a8RLuQOvbdIo2
	RNzUTKQ5ijZl33jk9/SmiV4NemZCO/tlqSp5/KpLjcoEZxpCblmyFwhRs1uKIVYOM39FSECOhM8
	Q3IpfXunOtN8WvFrnqXGQfLfPICwzQeYQeV8DgODvbK1vw/r9dZHyUsUuv9/5TlpTvAP13AhkCa
	vqKlOe79VJOnPq5aA7QvCdZQQszda+nUrQPDK8EuemaNmJBxaqF7gGhgPeq2rFHpADIDQaV/S84
	sI7p16sISstnooQ==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <KAvqzgZqK2um4RMFOgD9QYWvCXEJPqY4bPiS@talkjune.com>
Date: Mon, 07 Dec 2026 21:24:57 +0000
Subject: [PATCH v3] hfs: reject b-tree node sizes other than 512 bytes
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

HFS b-tree nodes are always 512 bytes.  Inside Macintosh: Files says
the nodes of a B*-tree file are "512 bytes long", and TN1150 says "In
an HFS B-tree, nodes always have a fixed size of 512 bytes".  But
hfs_btree_open() only checks that the node size in the header node is
a power of two, so it accepts any node size from 1 byte to 32 KiB.

hfs_bnode_write(), hfs_bnode_clear(), hfs_bnode_copy() and
hfs_bnode_move() only use a node's first page.  On a crafted image
whose catalog or extents tree has nodes larger than PAGE_SIZE, a change
to that tree can write up to 28 KiB past that page (with 4 KiB pages).

Reject any node size other than 512 bytes when the catalog or extents
tree is opened, and log it.  A 512-byte node never crosses a page
boundary, so the write helpers stay within node->page[0].

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v3:
- Use SZ_512 (and include <linux/sizes.h> in include/linux/hfs_common.h)
  for HFS_BTREE_NODE_SIZE (thanks, Slava).
- Link to v2: https://lore.kernel.org/linux-fsdevel/cqBIXnOxXx3ey7plxkEtHUg=
hzAOub4g70HWj@talkjune.com/

Changes in v2:
- Accept only 512-byte nodes, as Inside Macintosh and TN1150 define
  them for HFS (thanks, Slava), instead of making the write helpers
  walk the pages of larger nodes.  This replaces v1 patches 1 and 2.
- Drop the KUnit patch: its cases were for nodes larger than a page.
- Link to v1: https://lore.kernel.org/linux-fsdevel/MNEd8Lar2cPfPtaOkVL2Pis=
pJ3ysmgFipjnu@talkjune.com/

Built with W=3D1 for fs/hfs/ and fs/hfsplus/ on hfs/for-next (a2c27efbbd43)
and checked with checkpatch.pl --strict; applies cleanly to mainline as
well.  Runtime behavior is unchanged from v2 (tested with an x86_64 KASAN
build with CONFIG_DEBUG_VM under QEMU on hfs/for-next).

 fs/hfs/btree.c             | 5 +++--
 include/linux/hfs_common.h | 3 +++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
index f07038403..21ab54585 100644
--- a/fs/hfs/btree.c
+++ b/fs/hfs/btree.c
@@ -11,7 +11,6 @@
=20
 #include <linux/pagemap.h>
 #include <linux/slab.h>
-#include <linux/log2.h>
=20
 #include "btree.h"
=20
@@ -229,8 +228,10 @@ struct hfs_btree *hfs_btree_open(struct super_block *s=
b, u32 id, btree_keycmp ke
 	tree->depth =3D be16_to_cpu(head->depth);
=20
 	size =3D tree->node_size;
-	if (!is_power_of_2(size))
+	if (size !=3D HFS_BTREE_NODE_SIZE) {
+		pr_err("invalid node size %u\n", size);
 		goto fail_folio;
+	}
 	if (!tree->node_count)
 		goto fail_folio;
 	switch (id) {
diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
index eb119a1c5..b2800721c 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -7,6 +7,8 @@
 #ifndef _HFS_COMMON_H_
 #define _HFS_COMMON_H_
=20
+#include <linux/sizes.h>
+
 #ifdef pr_fmt
 #undef pr_fmt
 #endif
@@ -532,6 +534,7 @@ struct hfs_btree_header_rec {
=20
 /* HFS BTree misc info */
 #define HFS_TREE_HEAD				0
+#define HFS_BTREE_NODE_SIZE			SZ_512	/* The only HFS node size */
 #define HFS_BTREE_HDR_MAP_REC_INDEX		2	/* Map (bitmap) record in Header no=
de */
 #define HFS_BTREE_MAP_NODE_REC_INDEX		0	/* Map record in Map Node */
=20

base-commit: a2c27efbbd43d2e3756860ebd1bf891d7481f2c5
--=20
2.53.0


