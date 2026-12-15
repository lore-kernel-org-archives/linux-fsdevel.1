Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331683;
	b=KAF9NJkZmladGLC3MvnZH/BrbsPF3Zb8k0X+GCieScgUtaIGd5u4ma9DxNCQDS/kPsHX
	 SZjXGOH4SqpLukb/y666L3VD6CTB96A5WGpYt0WiEpiRGHActUKZvWCTgvtYxW4r60pDe
	 kVx2r6ijtzlmW7ljYbueq0Q9j2p4hJhrhkLzmVdHpeGsylliY54Eic/8gVEYSPc1ScA/G
	 bBC8zs8bqAH5w9hqSGppS2DMouFnqH85QS2ClrIiJHQSJVQnGS6stVDOCY4Y4hpLih0Bh
	 AqrTd5Sau1/W40GTGRObROcOy2n9Lpm3VzlpDIPuULUGAuc3XdWorGTLVwaC7AEa1NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331683;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1lhKcsm5pLA+P7GVzwxJA2Ni4SGwRh0cSH/zYq1NIXI=;
	b=FzXd7qhLO52mDBPvD54me/cnqzMnFQjlK71EgdsABZ4Nd/5HNX9xkgLs9a92OxTIMXTr
	 7ewcfXE4DA4LhB6N2KBCTcSN/vnTcNggCi2ryeX5xzvmcSk2nNRVMkmY9c1G2n21DUN6s
	 a+tx/TurMcUCLTyvZzlXFf9aVT5kdO8wCIqOfBl6BCExGlzWnkYU0fuUJQ1n9xCBIWPS4
	 3UhP2M8zTf/YQfCUASEuLrqVU3kxHg9jmynfGBl6RhnZ/h5XHiB5YUwh/SWf6GqsW/wqI
	 rG686l0PCeTgCqmxbpPsRdUtJev0utLZ2s+qezZGmJxb9jEgv53hvTypv9EeYtr+swA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="D0/29i3O";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=pW58Il9V;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB07606A322
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 10:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=D0/29i3O;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=pW58Il9V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797331675;
	bh=fxb5uc9vm18CeyHYKe97Z/jYXOxZQ7QpxztEPf7w9ys=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=D0/29i3OXv4r2lNzU2JCCbF4+A/jwO04DkXm6MDTfTIBdFQLAAoEwZ+mABmlC8niu
	 RWrxM6FfDj9jBeivy4smjpy9an0Dyhy49vA53hdV+PQnE201Vt57vZkxykFXNb1Iag
	 k7ucDBDVar8vgsHNSHMHUe1tXMT1BHeVsoldScCyiU5asuP/Mz26Hpp6W7jDd2t/EL
	 UiFNORkdPpdQTV8vSvQ8C5QU3mILr9VJS8EXo4pNcJC78tyYiwJz08Y0ew1jfrIK6X
	 l1EuaVgHtVef+1XH83RjKNXQcF+7awKPDfP1dElATOjOmZIsN6LpTElQJ1Gagmc2Tt
	 7Cbr7m6GajEbg==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id knqwfWWNRYCRkLgl4AZBgw
  for <linux-fsdevel@vger.kernel.org>;
  Tue, 15 Dec 2026 10:47:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797331675; bh=fxb5uc9vm18CeyHYKe97Z/jYXOxZQ7QpxztEPf7w9ys=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=pW58Il9Vmm89Z10ope8Ny6S2F5a7dP5+87E0nJxcHTLGiwiI4zLmhDda173RMCJlu
	 1AHI5YVTiQyMwrQ9TxvUPMH3d7t6eUDKriiNDq5JgbrBCQkRwDVqSWaXGPEBtteh3j
	 lg722xNtZgUwrse+1BLfPZq7RtEOeb89e79EKCMuGMu5rYksDiftmCdZbTyx8tZv0R
	 JFY0tOlprK8swIgIIxrgieUfAnWI4rqywY8nqtV5njLaAF40dkljEoMAlDDb0v2gNm
	 bklwEYnPBPk7bIQ4x9ahac6c7AshL7901ZTm9iM+Sg4TNbvv6+0u9DFV8NuIUNYCIp
	 hJa0Rq3agGKcw==
X-Session-ID: i0RiAo29SOmMIXyPIvlvyA
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: AdnlKoblFqJZ+HmdFqUl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id i0RiAo29SOmMIXyPIvlvyA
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
Subject: [PATCH v7 2/3] hfsplus: validate attribute key name length on every read path
Date: Tue, 15 Dec 2026 19:47:51 +0900
Message-ID: <650ab02355d85e16e84edd627702ec862b8b90e5.1797297023.git.kyuwon.cho@skku.edu>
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

Attribute keys carry an outer key length and an embedded Unicode name
length. hfsplus_attr_bin_cmp_key() trusts the embedded length, so an
inconsistent key can make it read beyond the key buffer.

Have hfs_brec_keylen() check a key by the tree it belongs to: an
attribute key must fit in its record and have exactly the size its name
length gives. A catalog or extents key must lie between the smallest and
the largest key of its tree: an extents key has the size of struct
hfsplus_ext_key, and a catalog key holds at least the parent CNID and
the name length. Before, only the upper bound was checked, so a key_len
of 0 passed as a two-byte key; the "key_len < 1" check in
hfs_bnode_read_key() could never be true because the length includes
the key_len field. Build hfs_bnode_read_key() on hfs_brec_keylen(),
pass it the record index and make it return -EIO for an invalid key.
Return that error from hfs_brec_insert() and hfs_brec_update_parent(),
releasing the nodes they hold, so that an invalid key is not turned
into a B-tree update with a zeroed key.

This makes hfs_bnode_read_key() stricter for catalog and extents keys
too: the record must lie within the node and its key must pass the
checks of hfs_brec_keylen(), and a key that fails them is an error
instead of a zeroed key. The largest key it accepts does not change,
since every caller's key buffer holds exactly the largest key of the
tree. Lookups use hfs_brec_keylen() as well, so they now also fail with
-EINVAL on a catalog or extents key shorter than the smallest key.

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
 fs/hfsplus/brec.c          | 189 +++++++++++++++++++++++++++----------
 fs/hfsplus/hfsplus_fs.h    |  13 ++-
 include/linux/hfs_common.h |   3 +
 5 files changed, 167 insertions(+), 77 deletions(-)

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
index 6663a6a79954..bb54828c522e 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -18,6 +18,68 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd);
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
+/* Catalog and extents keys, at least min_len bytes long */
+static u16 hfs_brec_default_keylen(struct hfs_bnode *node, u16 rec, u16 off,
+				   u16 min_len)
+{
+	struct hfs_btree *tree = node->tree;
+	u16 key_len;
+
+	if (node->type == HFS_NODE_INDEX &&
+	    !(tree->attributes & HFS_TREE_VARIDXKEYS))
+		return hfs_btree_key_capacity(tree);
+
+	key_len = hfs_bnode_read_u16(node, off) + HFSPLUS_KEY_LEN_SIZE;
+	if (key_len < min_len || key_len > hfs_btree_key_capacity(tree)) {
+		pr_err("key length %u out of range %u..%u in node %u record %u\n",
+		       key_len, min_len, hfs_btree_key_capacity(tree),
+		       node->this, rec);
+		return U16_MAX;
+	}
+
+	return key_len;
+}
+
 /* Get the length and offset of the given record in the given node */
 u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off)
 {
@@ -44,30 +106,26 @@ u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off)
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
+	case HFSPLUS_EXT_CNID:
+		return hfs_brec_default_keylen(node, rec, off,
+					       HFSPLUS_EXT_KEYLEN);
+	default:
+		/* a catalog key holds at least the parent and name length */
+		return hfs_brec_default_keylen(node, rec, off,
+				offsetof(struct hfsplus_cat_key, name.unicode));
 	}
-	return retval;
 }
 
 int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
@@ -146,12 +204,18 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 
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
@@ -163,8 +227,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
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
@@ -175,13 +239,13 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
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
@@ -198,6 +262,10 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	}
 
 	return 0;
+
+out_put_new:
+	hfs_bnode_put(new_node);
+	return res;
 }
 
 int hfs_brec_remove(struct hfs_find_data *fd)
@@ -409,13 +477,17 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 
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
 
@@ -441,8 +513,10 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
@@ -481,22 +555,21 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
 
@@ -504,9 +577,11 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
@@ -516,6 +591,16 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
index 0e0c32956a61..2e847d61f4b4 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -500,6 +500,9 @@ struct hfs_bnode_desc {
 /* Size of the node descriptor at the start of every node */
 #define HFS_BNODE_DESC_SIZE	sizeof(struct hfs_bnode_desc)
 
+/* Index of the first record in a node */
+#define HFS_BNODE_FIRST_REC	0
+
 /* Offset of record 0, which follows the node descriptor */
 #define HFS_BNODE_FIRST_REC_OFF	HFS_BNODE_DESC_SIZE
 
-- 
2.43.0

