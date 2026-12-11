Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023546;
	b=lK0Um7rQiuRknV55r5JGrVgcuCFZUmvw0uM44xm9VYKdDT+sz2+lZxVQ6gwmVo1Xuo2X
	 3K1waqx/QkB+PWvl+NqI/ERKfq7Y4VJVqsQdyezwK7Xn2HMCptoQVrgxsayvM8GGoLHOH
	 4fth0hE43v72VmWEz6ddCVMzxMYIUdkCCqpNELYZTSHiYEJMc+ylQtdzTLpDAKVkVu2yn
	 vCJsYcfZ/d103bK6CQ/u+kcsaRa+h0nNmNkuuqnzyumhxFJTRo/izuKB+YXZYaT8RXa6U
	 gxONuZAus02g6zieAL03hGWc9S905uHAiCDA1oC4AaAKX8yt76V0FGgeBq1/pNdgP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023546;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SH9vMYR4ZJaBkq2ZJNzKILqQ1cXGXX8WFSktZcnr3ts=;
	b=KBqBx/QUV5eLKCCT6Gse9D+wOnDHQPKoXSMEpT6Xeijdkbfr/Y2tfnXfvcvH5JRRXke/
	 QXWf3plG5DL2d7HwpUIaTcfxrLE/bZUfjahAAcEx4ReNCUaaPvPaBFW5KXAqfEIrOuvta
	 dgUqg1w2cL3QqfdMyoXhpx+D8Z31FvdqR18JN0o1g3ndicRs+5FMj0xqJ45ONN0rgaqAH
	 go9I3j2aUCqvucPsnXXkoAMABnsBgN8oH18bC4cO3lvQ430/FjI/91DxzqqIg8PWLjAyi
	 qmscPIrdsV58n66b9B32OpZSZGZbgH1M1mQv2wYH0BSMQ3Hz5nk7ANZ2vASxts2Ks0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=d2uAMoFN;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Wi0At7+O;
	arc=none smtp.remote-ip=125.209.209.76
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4B4606A680
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 21:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4B4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=d2uAMoFN;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Wi0At7+O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797023537;
	bh=P/QwCEn6mXvxiOZ1vngF55TO0rEEEHRGS2PJs8U5TOI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=d2uAMoFNLfVCyyX+EgoL9SkupnJkW0Hyj6eLV04AamJuKqaL9G/g/7cSj4qj1DSel
	 tNdMl8Kg/tlrnqhzwHzwmsWN/xx3DFKu8RAYFUEH5ZMpMpbPosraE9n/1qz7JqI7t8
	 jfGCehPJfg/oHOgFQvivzNleAAmKpdHXSvpIaakn4mCcwLkw3+BL/w0ZGRzPoMqYvN
	 1bftNvqB0I/nVKcbKMqP196jw1x+2duzlW9RenS+QZ+nywMHk7cwi3BWyUkEGNd6PN
	 nSKdyZpXoRM2AwjytX4PiHW6/tZHuVwtbdU9o33/74PTFADUDHT4L9y+npGJ4+3eO+
	 jsyxkZKIF/V5w==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id vt2tpylYRkaf1-xM9YKrqw
  for <linux-fsdevel@vger.kernel.org>;
  Fri, 11 Dec 2026 21:12:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797023537; bh=P/QwCEn6mXvxiOZ1vngF55TO0rEEEHRGS2PJs8U5TOI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Wi0At7+OfzeY6Bue3HzaxNfg+rzMaCWQm9/+l9DAmtnXTAO/EzltSiTiTEhXNU7Kp
	 Q2YY6feKQr80F2odwny5THZE2pX2UrSNTgf70m4SL47BU6qAiKQK+hGtTYUtBK29+2
	 sK/OrqpEMETdJd1w8nf1oVnTMsrnQWPMIJTYKDw3rLd/aoN8yofgfAB/trbwSnArna
	 1WLmgxJ1uE58o6yXNIPKtY/LX7ywvLVl1WQFPYNjrTvpFZUj2SRXnzBalNvsFlLgpc
	 KiKQeyha5TpcddA5Iosm2WQANSdKatdgiG2Gp5fNtH37oUo3x9BVDAdWlg2l0iVn2x
	 LWSdWp3dd5IQg==
X-Session-ID: UzBEMNj3Rs+Ciogk49kjOA
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: iZKlaxMlFqJZ+HmXKquw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id UzBEMNj3Rs+Ciogk49kjOA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 11 Dec 2026 21:12:17 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/2] hfsplus: validate attribute key name length on every read path
Date: Sat, 12 Dec 2026 06:12:16 +0900
Message-ID: <7b2480dbb5d856ca8e66420d4ab2c252da8cc501.1796980840.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796980840.git.kyuwon.cho@skku.edu>
References: <cover.1796980840.git.kyuwon.cho@skku.edu>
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

Attribute keys carry an outer key length and an embedded Unicode name
length. hfsplus_attr_bin_cmp_key() trusts the embedded length, so an
inconsistent key can make it read beyond the key buffer.

Have hfs_brec_keylen() check a key by the tree it belongs to: an
attribute key must fit in its record and have exactly the size its name
length gives; catalog and extents keys get the same checks in
hfs_brec_keylen() as before. Build hfs_bnode_read_key() on
hfs_brec_keylen(), pass it the record index and make it return -EIO for
an invalid key. Return that error from hfs_brec_insert() and
hfs_brec_update_parent(), releasing the nodes they hold, so that an
invalid key is not turned into a B-tree update with a zeroed key.

This makes hfs_bnode_read_key() stricter for catalog and extents keys
too: the record must lie within the node and its key must pass the
checks of hfs_brec_keylen(), and a key that fails them is an error
instead of a zeroed key. The largest key it accepts does not change,
since every caller's key buffer holds exactly the largest key of the
tree.

Name the values these checks use: HFSPLUS_KEY_LEN_SIZE for the key_len
field, which key_len does not count, hfs_btree_key_capacity() for the
largest key of a tree, which hfs_find_init() now also uses for the key
buffer size, and HFS_BNODE_FIRST_REC for the first record of a node.

hfs_brec_insert() reads the old first key of a node only to find the
node's entry in its parent. Do that only for a node that has a parent:
the root has no parent entry, and after the first insert into an empty
tree there is no old first key to read.

Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by records in attributes tree")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/hfsplus/bfind.c         |   9 +-
 fs/hfsplus/bnode.c         |  30 +++---
 fs/hfsplus/brec.c          | 181 ++++++++++++++++++++++++++-----------
 fs/hfsplus/hfsplus_fs.h    |  13 ++-
 include/linux/hfs_common.h |   3 +
 5 files changed, 159 insertions(+), 77 deletions(-)

diff --git a/fs/hfsplus/bfind.c b/fs/hfsplus/bfind.c
index 657f22df1adf..4b5ca6d28a4b 100644
--- a/fs/hfsplus/bfind.c
+++ b/fs/hfsplus/bfind.c
@@ -14,18 +14,13 @@
 
 int hfs_find_init(struct hfs_btree *tree, struct hfs_find_data *fd)
 {
-	const size_t key_len_size = sizeof_field(hfsplus_btree_key, key_len);
 	void *ptr;
 
 	fd->tree = tree;
 	fd->bnode = NULL;
 	hfs_find_result_init(fd);
-	/*
-	 * max_key_len does not count the key_len field at the start of
-	 * every key, so each key buffer needs max_key_len + key_len_size
-	 * bytes. search_key and key share one allocation of two buffers.
-	 */
-	fd->key_capacity = tree->max_key_len + key_len_size;
+	/* search_key and key share one allocation of two buffers */
+	fd->key_capacity = hfs_btree_key_capacity(tree);
 	ptr = kzalloc(fd->key_capacity * 2, GFP_KERNEL);
 	if (!ptr)
 		return -ENOMEM;
diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
index d91714e97b9b..21e0a5720410 100644
--- a/fs/hfsplus/bnode.c
+++ b/fs/hfsplus/bnode.c
@@ -71,27 +71,25 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 	return data;
 }
 
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
-			u32 key_capacity)
+int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u16 rec,
+		       u32 key_capacity)
 {
-	struct hfs_btree *tree;
-	u32 key_len;
+	u16 key_len, off;
 
-	tree = node->tree;
-	if (node->type == HFS_NODE_LEAF ||
-	    tree->attributes & HFS_TREE_VARIDXKEYS ||
-	    node->tree->cnid == HFSPLUS_ATTR_CNID)
-		key_len = hfs_bnode_read_u16(node, off) + 2;
-	else
-		key_len = tree->max_key_len + 2;
-
-	if (key_len > key_capacity || key_len < 1) {
-		memset(key, 0, key_capacity);
-		pr_err("hfsplus: Invalid key length: %u\n", key_len);
-		return;
+	key_len = hfs_brec_keylen(node, rec);
+	if (hfs_brec_len_invalid(node, key_len)) {
+		pr_err("invalid key in node %u record %u\n", node->this, rec);
+		return -EIO;
+	}
+	if (key_len > key_capacity) {
+		pr_err("key length %u exceeds key buffer size %u\n",
+		       key_len, key_capacity);
+		return -EIO;
 	}
 
+	hfs_brec_lenoff(node, rec, &off);
 	hfs_bnode_read(node, key, off, key_len);
+	return 0;
 }
 
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len)
diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index 6663a6a79954..d010d4c90831 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -18,6 +18,65 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd);
 static int hfs_brec_update_parent(struct hfs_find_data *fd);
 static int hfs_btree_inc_height(struct hfs_btree *);
 
+/*
+ * Size of an attribute key, including its key_len field, whose name is
+ * name_len characters long
+ */
+static u16 hfsplus_attr_key_size(u16 name_len)
+{
+	return offsetof(struct hfsplus_attr_key, key_name.unicode) +
+	       name_len * sizeof(hfsplus_unichr);
+}
+
+static u16 hfsplus_attr_keylen(struct hfs_bnode *node, u16 rec, u16 off,
+			       u16 rec_len)
+{
+	u16 key_len, name_len;
+
+	if (rec_len < hfsplus_attr_key_size(0)) {
+		pr_err("attribute record length %u too short in node %u record %u\n",
+		       rec_len, node->this, rec);
+		return U16_MAX;
+	}
+
+	key_len = hfs_bnode_read_u16(node, off) + HFSPLUS_KEY_LEN_SIZE;
+	if (key_len > rec_len) {
+		pr_err("attribute key length %u exceeds record length %u in node %u record %u\n",
+		       key_len, rec_len, node->this, rec);
+		return U16_MAX;
+	}
+
+	name_len = hfs_bnode_read_u16(node, off +
+			offsetof(struct hfsplus_attr_key, key_name.length));
+	if (name_len > HFSPLUS_ATTR_MAX_STRLEN ||
+	    key_len != hfsplus_attr_key_size(name_len)) {
+		pr_err("attribute name length %u does not match key length %u in node %u record %u\n",
+		       name_len, key_len, node->this, rec);
+		return U16_MAX;
+	}
+
+	return key_len;
+}
+
+/* Catalog and extents keys */
+static u16 hfs_brec_default_keylen(struct hfs_bnode *node, u16 off)
+{
+	struct hfs_btree *tree = node->tree;
+	u16 key_len;
+
+	if (node->type == HFS_NODE_INDEX &&
+	    !(tree->attributes & HFS_TREE_VARIDXKEYS))
+		return hfs_btree_key_capacity(tree);
+
+	key_len = hfs_bnode_read_u16(node, off) + HFSPLUS_KEY_LEN_SIZE;
+	if (key_len > hfs_btree_key_capacity(tree)) {
+		pr_err("keylen %d too large\n", key_len);
+		return U16_MAX;
+	}
+
+	return key_len;
+}
+
 /* Get the length and offset of the given record in the given node */
 u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off)
 {
@@ -44,30 +103,21 @@ u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off)
 /* Get the length of the key from a keyed record */
 u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec)
 {
-	u16 retval, recoff, len;
+	u16 len, off;
 
 	if (node->type != HFS_NODE_INDEX && node->type != HFS_NODE_LEAF)
 		return 0;
-	if (hfs_brec_record_invalid(node, rec))
+
+	len = hfs_brec_lenoff(node, rec, &off);
+	if (hfs_brec_len_invalid(node, len))
 		return U16_MAX;
 
-	if ((node->type == HFS_NODE_INDEX) &&
-	   !(node->tree->attributes & HFS_TREE_VARIDXKEYS) &&
-	   (node->tree->cnid != HFSPLUS_ATTR_CNID)) {
-		retval = node->tree->max_key_len + 2;
-	} else {
-		len = hfs_brec_lenoff(node, rec, &recoff);
-		if (hfs_brec_len_invalid(node, len))
-			return len;
-
-		retval = hfs_bnode_read_u16(node, recoff) + 2;
-		if (retval > node->tree->max_key_len + 2) {
-			pr_err("keylen %d too large\n",
-				retval);
-			retval = U16_MAX;
-		}
+	switch (node->tree->cnid) {
+	case HFSPLUS_ATTR_CNID:
+		return hfsplus_attr_keylen(node, rec, off, len);
+	default:
+		return hfs_brec_default_keylen(node, off);
 	}
-	return retval;
 }
 
 int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
@@ -146,12 +196,18 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 
 	/*
 	 * update parent key if we inserted a key
-	 * at the start of the node and it is not the new node
+	 * at the start of the node and it is not the new node;
+	 * the parent still holds the old first key, which the
+	 * insert has moved to the next record
 	 */
-	if (!rec && new_node != node) {
-		hfs_bnode_read_key(node, fd->search_key, data_off + size,
-				   fd->key_capacity);
-		hfs_brec_update_parent(fd);
+	if (!rec && new_node != node && node->parent) {
+		res = hfs_bnode_read_key(node, fd->search_key, rec + 1,
+					 fd->key_capacity);
+		if (res)
+			goto out_put_new;
+		res = hfs_brec_update_parent(fd);
+		if (res)
+			goto out_put_new;
 	}
 
 	if (new_node) {
@@ -163,8 +219,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		}
 		parent = hfs_bnode_find(tree, new_node->parent);
 		if (IS_ERR(parent)) {
-			hfs_bnode_put(new_node);
-			return PTR_ERR(parent);
+			res = PTR_ERR(parent);
+			goto out_put_new;
 		}
 		hfs_bnode_put(fd->bnode);
 		fd->bnode = parent;
@@ -175,13 +231,13 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key,
+					 HFS_BNODE_FIRST_REC, fd->key_capacity);
+		if (res)
+			goto out_put_new;
 		res = __hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
-		if (res && res != -ENOENT) {
-			hfs_bnode_put(new_node);
-			return res;
-		}
+		if (res && res != -ENOENT)
+			goto out_put_new;
 
 		hfs_bnode_put(new_node);
 		new_node = NULL;
@@ -198,6 +254,10 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	}
 
 	return 0;
+
+out_put_new:
+	hfs_bnode_put(new_node);
+	return res;
 }
 
 int hfs_brec_remove(struct hfs_find_data *fd)
@@ -409,13 +469,17 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 
 again:
 	parent = hfs_bnode_find(tree, node->parent);
-	if (IS_ERR(parent))
-		return PTR_ERR(parent);
+	if (IS_ERR(parent)) {
+		res = PTR_ERR(parent);
+		goto out_err;
+	}
 	res = __hfs_brec_find(parent, fd, hfs_find_rec_by_key);
 	if (res && res != -ENOENT)
-		return res;
-	if (fd->record < 0)
-		return -ENOENT;
+		goto out_put_parent;
+	if (fd->record < 0) {
+		res = -ENOENT;
+		goto out_put_parent;
+	}
 	hfs_bnode_dump(parent);
 	rec = fd->record;
 
@@ -441,8 +505,10 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			hfs_dbg("splitting index node\n");
 			fd->bnode = parent;
 			new_node = hfs_bnode_split(fd);
-			if (IS_ERR(new_node))
-				return PTR_ERR(new_node);
+			if (IS_ERR(new_node)) {
+				res = PTR_ERR(new_node);
+				goto out_put_parent;
+			}
 			parent = fd->bnode;
 			rec = fd->record;
 			rec_off = tree->node_size - (rec + 2) * 2;
@@ -481,22 +547,21 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		if (IS_ERR(fd->bnode)) {
 			res = PTR_ERR(fd->bnode);
 			hfs_bnode_put(new_node);
-			fd->bnode = node;
-			return res;
+			goto out_err;
 		}
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key,
+					 HFS_BNODE_FIRST_REC, fd->key_capacity);
+		if (res)
+			goto out_put_new;
 		cnid = cpu_to_be32(new_node->this);
 
 		res = __hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
-		if (res && res != -ENOENT) {
-			hfs_bnode_put(fd->bnode);
-			hfs_bnode_put(new_node);
-			fd->bnode = node;
-			return res;
-		}
-		hfs_brec_insert(fd, &cnid, sizeof(cnid));
+		if (res && res != -ENOENT)
+			goto out_put_new;
+		res = hfs_brec_insert(fd, &cnid, sizeof(cnid));
+		if (res)
+			goto out_put_new;
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
 
@@ -504,9 +569,11 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key,
-					   HFS_BNODE_FIRST_REC_OFF,
-					   fd->key_capacity);
+			res = hfs_bnode_read_key(node, fd->search_key,
+						 HFS_BNODE_FIRST_REC,
+						 fd->key_capacity);
+			if (res)
+				goto out_err;
 		}
 		new_node = NULL;
 	}
@@ -516,6 +583,16 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 out:
 	fd->bnode = node;
 	return 0;
+
+out_put_new:
+	hfs_bnode_put(fd->bnode);
+	hfs_bnode_put(new_node);
+	goto out_err;
+out_put_parent:
+	hfs_bnode_put(parent);
+out_err:
+	fd->bnode = node;
+	return res;
 }
 
 static int hfs_btree_inc_height(struct hfs_btree *tree)
diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
index 43062f056f8c..b732c851b3e2 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -65,6 +65,15 @@ struct hfs_btree {
 	int node_hash_cnt;
 };
 
+/* Size of the key_len field; key_len does not count it */
+#define HFSPLUS_KEY_LEN_SIZE	sizeof_field(hfsplus_btree_key, key_len)
+
+/* Size of the largest key in @tree, including its key_len field */
+static inline u32 hfs_btree_key_capacity(const struct hfs_btree *tree)
+{
+	return tree->max_key_len + HFSPLUS_KEY_LEN_SIZE;
+}
+
 struct page;
 
 /* An HFS+ BTree node in memory */
@@ -405,8 +414,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
 void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
 u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
-			u32 key_capacity);
+int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u16 rec,
+		       u32 key_capacity);
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data);
 void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len);
diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
index 10324627f937..1a62ee627857 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -498,6 +498,9 @@ struct hfs_bnode_desc {
 /* Size of the node descriptor at the start of every node */
 #define HFS_BNODE_DESC_SIZE	sizeof(struct hfs_bnode_desc)
 
+/* Index of the first record in a node */
+#define HFS_BNODE_FIRST_REC	0
+
 /* Offset of record 0, which follows the node descriptor */
 #define HFS_BNODE_FIRST_REC_OFF	HFS_BNODE_DESC_SIZE
 
-- 
2.43.0

