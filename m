Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422874;
	b=eyUqvIQPiKUroApU1/zCCLQ/0ADZGQ7yzTd/C9XoqiMi/BefGlUW9KpgPECxjNEC7V90
	 R/71EO0OeySl5AhKo3ruRhuVYLWTycPEPmrqON+fz85AWlUv3rVWIu4i3p4jrxol3SnSs
	 EPqxJaeLhW2LKjtdnjRaObyifSHIOhRXPXY793DVk1wu7Pud7UgAJe+/IvEHkfQQWtcE5
	 Lp67xArxOgwBEw5sWWj/0yI9miTX17rcDxdsQGTt8esmll85uueiCclsdpFIhkWmT+VSM
	 +Kr4zlfQjniPkzEL49ON+ftEYumDkz6Z2kSEo+fpv3ZLHcDF+j/YrtD0WmMjJHGUzeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422874;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iqWr/FY60NksKCDHc6ec1xok3dbJqiOa2IXKeSetqmY=;
	b=QSOepGUUXu4cJhYCUViF7P+bsqh5EpU+08EIkuleOjnfGlvUXVNNshIhIXZ6atfRYMnL
	 DyvcBZiW5PpKsL6THk11xTkbZQhiNT6toohVU6DHzXIaq7gHyVV6Sw/GL954tfifT3eBU
	 9nad2mYX4o9+0UGG5OGdiZ2ApW3lNNKZofu4zL7g1GlDpQEdH7WusiNwiRC5+BydU7309
	 hOIv8utPx3W38c2eZtYkESSLooRzKeRb4tmaHSnPSLwitNkNUV6pIsQecpYFYPtpbKbrb
	 z/yNb8jNhHuldFede9vYFvPdYX2IDigm1+z9MpktVw/+NR1m/rpgvwzNJnw7NJitNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=X8oEjsrV;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=An433sn2;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904DE606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 22:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=X8oEjsrV;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=An433sn2
DKIM2-Signature: i=1; m=1; t=1796422873; d=talkjune.com; mf=PGIxYXVqeGVu
	dzRoZTMydmhpZm9zc3p0MndpeGM0eTdhdzNtcGt5eGs0NzR1bGdrNm82eHFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:eJPy61GtJlNL7Lr6rmdoG7Q9WI9TYEkujUcrEE/kjSbQOfANwwLK
	3sgxYDDPPD3BEFXUnWDXQpq6f/VXL2JBnNMhNZA8SbgSvGkdu0V/9w3mqNSkri8kP5h8T9di
	AS/G+C0PBYbWBkCOxUn44rGLpCF7vMY2vBG7D8+jeQDC4mscFkd4P5/j9qPGCX5al9yRTwYD
	9qSVHCfwDtu1C6/Vs+I4b1NRFe7+r4Rt/+xyC0yKgKLj0xxrBozok7KhbK6HPukIVni4S38z
	5X1FpuE6VjcDeIRpmNI6cw6KnJtmVJ7znaXcGoHM4wZz6qlhAODpAFWuyqsBubWNxc9UYMMv
	tQ==;
Message-Instance: m=1; h=sha256:pAGwurhUbIuNYJthGQgdcwSaYtBy+1ONnvy434RW
	yD0=:0gIrnBl1F4kkC5xqp8kO6Mg4EUfAPNcXNAennmZXLaY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796422873; x=1797027673; bh=
	iqWr/FY60NksKCDHc6ec1xok3dbJqiOa2IXKeSetqmY=; b=X8oEjsrV8NZWQMMfTV1itLg/dRi
	pXe/IMqJhI88TBr6YdQxq1XoxGuUBFSC5GSLqSGOEzJZGxWU+rGPBT79wvxjGlh2IChfjz2hYk/
	99KleK5+kR0FSjROnGPcSGSzmOffFh2jYF6scDPO9hbaFFDPFGj/i2FX6bEeWG76ZsSj+jKCCWC
	h0RMKyVSSujgKLvG2cSVIrs1RqaGQ0gYVJqN0IxXBn84oBaMBoOe6PcPXFQxljKm8/rXzSucozj
	8b/oo4HGHudlY4o1Ra7uHMwdv2fchyzsr8kq8oC71qSXjaZAMLMjW3iVt4AwHVCT3MlmCYoHZGR
	64AFKSnDKlOwOpQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796422873; x=1797027673; bh=
	iqWr/FY60NksKCDHc6ec1xok3dbJqiOa2IXKeSetqmY=; b=An433sn2xtHFEQqyRrsHCLLgF8w
	fe+iBgspG4OcLgGrhF20q+o000/+TuFyq9o8dIGOmpzybITal/ZFmf2RonE/fnwSJL2p/C3p8Vy
	jaJR3lhcsoJOTVz72M1X8ruhe0PTzR7a/kLmH4OtUfdTkj6U3TPdYit6Ai8G+LWzoEYJkNYsFeU
	VHO+4je3JJGgncEHz7AwqXoq+IelABdEbE3jd8kMr2xG1JPOoQ7D1KFr/XU4Qk9SYoJS1Tt6CSB
	Vmtkj8DBVn+fBS12bdC6zDIgBcByIN6Okmfko8uzEMHdGWN2xF4rbDJNKDiVqmoMmpNRqkDQ97e
	U3P30DbdvKOPYvA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HWj@talkjune.com>
Date: Fri, 04 Dec 2026 22:21:10 +0000
Subject: [PATCH v2] hfs: reject b-tree node sizes other than 512 bytes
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
Changes in v2:
- Accept only 512-byte nodes, as Inside Macintosh and TN1150 define
  them for HFS (thanks, Slava), instead of making the write helpers
  walk the pages of larger nodes.  This replaces v1 patches 1 and 2.
- Drop the KUnit patch: its cases were for nodes larger than a page.
- Link to v1: https://lore.kernel.org/linux-fsdevel/MNEd8Lar2cPfPtaOkVL2Pis=
pJ3ysmgFipjnu@talkjune.com/

Tested with an x86_64 KASAN build with CONFIG_DEBUG_VM under QEMU on
hfs/for-next: volumes whose catalog tree has 256-byte, 8 KiB or 32 KiB
nodes are now refused at mount ("hfs: invalid node size ..."), and a
volume made with hformat (512-byte nodes) mounts, and mkdir and rmdir
work on it as before.  The patch also applies to mainline.

 fs/hfs/btree.c             | 5 +++--
 include/linux/hfs_common.h | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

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
index eb119a1c5..7260bda49 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -532,6 +532,7 @@ struct hfs_btree_header_rec {
=20
 /* HFS BTree misc info */
 #define HFS_TREE_HEAD				0
+#define HFS_BTREE_NODE_SIZE			512	/* The only HFS node size */
 #define HFS_BTREE_HDR_MAP_REC_INDEX		2	/* Map (bitmap) record in Header no=
de */
 #define HFS_BTREE_MAP_NODE_REC_INDEX		0	/* Map record in Map Node */
=20

base-commit: a2c27efbbd43d2e3756860ebd1bf891d7481f2c5
--=20
2.53.0


