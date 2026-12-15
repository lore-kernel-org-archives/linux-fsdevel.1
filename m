Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331683;
	b=sEfGvsWteAt0UBw9DS9KuPrzkho/atMwUUab8vXWxFRUfDSJtoCcUN5tZ1FCDzhyTqN+
	 QMXZoGtSB96VMBY4CkKyAukpPhlDladKfeFIfIE6QQBbfule3rZQPmYxlWgE7gItPYVKc
	 6FI1GBb4e2n2EUmoMFtOdTqbcjNmjWg2t7FP4ILuHQTD6BP4aotqiwDie6r0rdrTjvJIa
	 H9vjIoSZitGhYhc6LkNi6eqDQskBNhPaxUgwwj6np1cTs5AGu1jwnqSM/jJveyHDeGUPk
	 1AUfaSlp7uFJ0OGutK08JBMJE/dVPpvrGTB93u7vgZRZwqa5Or6ysHbwfT1siMn12AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331683;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SC5jG7cE5ROoEdL509vv8zQMyiA1B1wnVsJHhyJrB4g=;
	b=aStM2SkgCXYypsjpWWuXdhQBeHu2VX17n3V6ToDcyK8TTve3pJbfblcyRQRBLqrt7KT7
	 QVEokG+/jQFshFxy+BCIiHSW0oAOF8ZMKw4jxO7S517PpPhBquoh77aAXTyK1aLBz+k+S
	 qtwXd673PdMQzDb8TBFfkFZCJwjmAXQaM98ZQa7JghPXDyk1XOOn/RrwgFzDKQtE44CDx
	 CG4Z3378mpNL4JM+DxU6jSd6lwzK2BvYzsPsxfHVW97AwsneA1ccYMw5HxmFsymIC77DW
	 wMtW+3a2pd9qXNM8zMJ2Ny69vqihFYm7rtwmIyHpXavB6eWSFIh+qJGgg3mCZDXzvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=MJr0uwB2;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="Ux4rTk/q";
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA7F606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 10:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA7F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=MJr0uwB2;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Ux4rTk/q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797331674;
	bh=I0Mxi7/9yFII93zMiMqf7kk+h0u1YiSE+N/3jJjPzvw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=MJr0uwB2vhayUmiTw2dEK+5JvQbTo5JXcSBJIIVqTmg906MawhsAhiVMn+B2ezUYR
	 0UtCgUkhEz2g4a/HyJVwBWCOjPuV3Mg1XzIULnNeZ2z9W9Yr4QaeENDGNnRarT5/0V
	 rTWdPsCOHn9WFJwrWJlv2VI/kxCgbPXsO/DjUBqUxpzck+/lw7x77Lez9LbKxBNnsD
	 pH86iUeqEqdwhHsvjanwSt1lEyApV/9dacNVPEI8LqdRwVasKBTi03wyTr9luruRw8
	 BQw0icLrwZT6DlETOsHYy4n2yTHDfGWoBy2v63lwmWxUrtbYGiR2wygspyJgbauBZU
	 Qo9+YNhFM94/g==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id kszHKqSxS4ecqp-X3bYxrg
  for <linux-fsdevel@vger.kernel.org>;
  Tue, 15 Dec 2026 10:47:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797331674; bh=I0Mxi7/9yFII93zMiMqf7kk+h0u1YiSE+N/3jJjPzvw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Ux4rTk/qe0IdO34yv10brIn7TY3bBRqn57/A1JjPjCoSXALiQlDfCAD50jaA9MKbK
	 HBy867LTbujDjoqcRJi2BC/aJVq9bp7/PVtaI1KWqwGZWRGKiMFWFlhv6n8hRSug+B
	 Ecoc+RfU3is9YynBvKyozF9MzInqBnuWeOagVYBO5d8PbwQX0+HN9H7Gkpj3GKn0hT
	 9uiZ0DkQXzPh3jwV8EUf2dLZsQm4ao0JpNa32py25u7/x2gXjq2NOIMbeYoYbehlVR
	 KBPspuj/3GOy4guGzFNKHjEiJdCSS2tj5LC96y+3RCC+xuxdjcDjT/L2L85i6t4oRQ
	 HKVI864IJEz2A==
X-Session-ID: 4uS2iWiFTA2Y5PETtHxG8A
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: AdnlKoblFqJZ+HmdFqUl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 4uS2iWiFTA2Y5PETtHxG8A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 15 Dec 2026 10:47:54 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Eric Sandeen <sandeen@redhat.com>,
	Christoph Hellwig <hch@tuxera.com>,
	Alexey Khoroshilov <khoroshilov@ispras.ru>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/3] hfsplus: check the parent lookup after a node split
Date: Tue, 15 Dec 2026 19:47:50 +0900
Message-ID: <fccb39064dfb6cd0d364e18f88116d0e51d79841.1797297023.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797297023.git.kyuwon.cho@skku.edu>
References: <cover.1797297023.git.kyuwon.cho@skku.edu>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hfs_brec_insert() and hfs_brec_update_parent() look up the parent of a
newly split node with hfs_bnode_find() and pass the result to
__hfs_brec_find() without checking it for an error pointer. They also
ignore the result of __hfs_brec_find(), which fails with -EINVAL on an
invalid record or key in the parent. fd->record is then -1, and the
new index record is inserted at record 0 of the parent, out of key
order.

Return both errors instead, and leave fd->bnode on a node the caller
holds: hfs_brec_insert() puts the old node only after the lookup
succeeded, and hfs_brec_update_parent() resets fd->bnode to the node it
holds, as on its other exits. -ENOENT from __hfs_brec_find() only means
that the key has no exact match, so it is not an error here, as at the
start of hfs_brec_update_parent().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 9250f925972d ("hfsplus: handle more on-disk corruptions without oopsing")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/hfsplus/brec.c | 32 ++++++++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index c56ca7a852b1..6663a6a79954 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -78,6 +78,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	int data_off, end_off;
 	int idx_rec_off, data_rec_off, end_rec_off;
 	__be32 cnid;
+	int res;
 
 	tree = fd->tree;
 	if (!fd->bnode) {
@@ -154,12 +155,19 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	}
 
 	if (new_node) {
-		hfs_bnode_put(fd->bnode);
+		struct hfs_bnode *parent;
+
 		if (!new_node->parent) {
 			hfs_btree_inc_height(tree);
 			new_node->parent = tree->root;
 		}
-		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		parent = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(parent)) {
+			hfs_bnode_put(new_node);
+			return PTR_ERR(parent);
+		}
+		hfs_bnode_put(fd->bnode);
+		fd->bnode = parent;
 
 		/* create index data entry */
 		cnid = cpu_to_be32(new_node->this);
@@ -169,7 +177,11 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		/* get index key */
 		hfs_bnode_read_key(new_node, fd->search_key,
 				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
-		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
+		res = __hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
+		if (res && res != -ENOENT) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 
 		hfs_bnode_put(new_node);
 		new_node = NULL;
@@ -466,12 +478,24 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			new_node->parent = tree->root;
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(fd->bnode)) {
+			res = PTR_ERR(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		/* create index key and entry */
 		hfs_bnode_read_key(new_node, fd->search_key,
 				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
 		cnid = cpu_to_be32(new_node->this);
 
-		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
+		res = __hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
+		if (res && res != -ENOENT) {
+			hfs_bnode_put(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		hfs_brec_insert(fd, &cnid, sizeof(cnid));
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
-- 
2.43.0

