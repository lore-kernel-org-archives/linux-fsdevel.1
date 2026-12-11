Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011005;
	b=jtNybkKf5H12HZDw+l+IJFOft8odEIzvO+rxN1N5FDb1fk9Q2UHXv5f8NFGhK5CBLROn
	 OI3b3iLiFj8wMMg3r6e8O2wOe9aHztLIIE7W33ifKpD0gEgPG4ehxLMlYgg+TVg5xOQ+O
	 dVGyq3eh+m/jlfydDSb9Zokn2hw4YvgWC4w9mqB1O/O6GIZyAEPC5ia/db/OmAdGpAcw+
	 3RZ462lLKZLoOI55PCmj7ZTiCtxfC3JktChiSJOFNyO+GWhVQiBcJ5wen3fsmDkbleZHi
	 57dsw/Zmy1K/7NaZzORSBI32VUQSRMqfpafp1qlJDLgo2Ixaqjy8qOyjM9VXvepkgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TjEdQ49HJ84jSs9y7g8hqypl0ciWP5W+l4Ry/iz/Qoc=;
	b=Athpo/DMjQEc1qKbGEkfvGz29K4pcYRQj7GruuJlT2Bi6Lmdhbj9ZnhUfRMNTPmiVJhs
	 UNmtLoY8WHQQwrxpIQMa/pmCCND4dgLvbFOLiv07T70IjqBMR2WXNtPG/X+P63I2RM2up
	 23uJ4iB/ym9hipEbAHEpIoAxE83C082NYnOW72xcguXj69RhyJFVsTPMIAarMRYUQy2KC
	 imwv2jwtySSlJQdVojW+2QqD5hRQPTrn0k8f34jPieeCNznCN5JnCksr/OJWr812IUjGp
	 Rh4kvUSMhsE2DRfw9woeLqa8v1PFV8vUsVKY/qZZqXTHuqJq9Ld3TFkWltr8x3mwrEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=MVYcOepm;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A111606A327
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 17:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A111606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=MVYcOepm
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b724a664ebso10921827b3.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 09:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1797011004; x=1797615804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjEdQ49HJ84jSs9y7g8hqypl0ciWP5W+l4Ry/iz/Qoc=;
        b=MVYcOepmXwQRVNWGdKZJufU/gYJqma7s1M+VHm3EXn/vi2lXnqaXrfKDUKQBD+zz2r
         AXgWri8luqH22hnmxW60wzbrbeUljU4+SOAiQb57Xw3QqxG710KNBPLAlNVld3OoevRf
         jzQ+EIqcSyKg9oPhrV62W+008HdeSqnjYU672UP6I6qKPYoe2H/ZtDBIh0S7O4CxJCdz
         gGyRb73avxo2m7rsLdF4WBy2QFzgitopjmMyX4xZ14v9ddd1Zo+BJKldN7gB7wzvlnLv
         GT8NNdy9PPiQyuy5K6FHG9y1yBtxekPTTLK2CDY0aNW+frH8zsey3dqhj+XiuvKRSOhV
         Q85g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011004; x=1797615804;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjEdQ49HJ84jSs9y7g8hqypl0ciWP5W+l4Ry/iz/Qoc=;
        b=x6VpA4ubFlQjKS+ufrzoLJsQymvBgPLP8EZptabx3Ec4feU9VBMgN6UCTcexVcYX//
         19whwNcHeBHXiCRFx2vAllOOn+wW1fLmSD0cKQC+smZei9qABbzp+4DGTTR5QVEvUc8i
         FBcpQQHuQ600145eJMC93olGkwEdg2BHnyTvXcliTLppxJb++YM8kO3KlYCCE5SunKLg
         oXO1gCczclepYfHEQyMIKyXeGDVEA8ySEGnoKylQpl3KUpgaxpCUjTuihqUSe4owh0JW
         68rrnql0+BoKBUs9wj6j32BNF9jVZhBROtWQ5WPwY3FXUS5DGzzhy0g4ZXlsA8eyMDum
         u2rQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ3wOjklDfhW0JqznWAkYTejrUOpqILtET/H3pQE4/guw2pG1HH4CXibYMRyI68aDi2GZbPUFzVzF1N717@vger.kernel.org
X-Gm-Message-State: AB4q+uHBWbAd/+y3WRKOuXWONnC1bgpsR+DOwqFYFhj8Gir0Llg9465V
	ye/5xdg+7oCsKHWFtO1vYINRCSC9Iheih3cBmR8iQUbtBV9k2Qxh0fZ2zUAztZ4ucg==
X-Gm-Gg: AZFdTZev+GVsF6sY1n+BhMOxHy7l2ubIylpiOYEMel53JEUcWh00rbC7JGLO+RpkZ7l
	uF1dsQJI2ykNNCxChwl2jJb9j/ehquhpt1OYT6e6ck0IeE7OqL6Oj7MK54WHUMIYmMQHuVv8mGe
	QnkvpGzqbMFhFhd0fRBsyotBttnE56cABv4SONCRQUAsAOH7lLodQ1xy2Vi3Kpz9cxs2Qia6ZA6
	goYQOfNwdhAvO8E+9oqqRqHWZYJI1DX0AspdAkwhXdfHfilBCIFPi8orMEF1bYBthviVzmhMukQ
	5zxY2vqVwTQH//Vdj5GF1KIeJOEv/B8eya0sWOR7chV78qHdvjARG1jxE6FG67Wfz1i9AKPq5Lx
	RH7vYZl3hunkli+MTyQWouA7tsEeyFz2Wg0Jp552TVaqhoKMxi55h5sjFNAscQrh0N2LecBXDf1
	YMhuWi4PAx3kxgSW+nHK4103PM+j68xVZwl6Qc9f6f5+Jc3WjWu0O/lRdnFjji6+dxdSnzUoMF7
	6LNpKBbWpl549GbEYJzROKk6J7EcK+QEif3sF/Ym+mhn72lkxlYRugcSuvx7Ld7/MfI1PDyE0nn
	bsYDULRRLd1pxPGeZh4PV6Sh47nO7JNGsBcQTKnVITT69qJZ5t3o
X-Received: by 2002:a05:690c:113:b0:8b4:e258:3dc with SMTP id 00721157ae682-8b75eafd09emr15255797b3.49.1797011003966;
        Fri, 11 Dec 2026 09:43:23 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb85405sm13324257b3.16.2026.12.11.09.43.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:43:23 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] hfs: avoid reusing occupied CNIDs after deletion
Date: Fri, 11 Dec 2026 12:43:12 -0500
Message-ID: <20261211174312.2170864-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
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

Commit a06ec283e125 ("hfs: add logic of correcting a next unused CNID")
made hfs_correct_next_unused_CNID() lower the next CNID after the
newest file or directory is deleted. It takes the CNID of the last
file or directory record in the catalog as the largest CNID in use.

However, catalog records are sorted by parent ID and name, not by
CNID, so the next CNID can be one that is still in use. As of now,
creating a file after deleting the newest one can fail with EEXIST.
Commit 6592287869bf ("hfs: fix incorrect inode ID assignment in
hfs_new_inode()") exposed this issue.

The issue can be reproduced on a freshly formatted HFS volume with:

    mkdir z
    touch a b
    rm b
    touch c

Without this change, the result is:

    touch: cannot touch 'c': File exists

With it, c is created.

Keep the largest CNID of the records in and below each catalog node
in memory, in leaf nodes and in index nodes, so that the root node
gives the largest CNID in use. Adding a record raises it in the nodes
above, and removing the record with the largest CNID makes them
compute it again.

Fixes: a06ec283e125 ("hfs: add logic of correcting a next unused CNID")
Cc: stable@vger.kernel.org
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
Changes in v3, from Viacheslav's review of v2:
- max_cnid == HFS_INVALID_CNID (new constant) means "not computed yet",
  instead of the HFS_BNODE_MAX_CNID flag; computed values start from
  HFS_FIRSTUSER_CNID - 1.
- Read the record as hfs_cat_rec; inline helper for the catalog leaf
  node check.
- No insert argument: the leaf's value is computed again after the
  change and compared with the old one; the walk up is bounded by the
  tree height.
- -EFSCORRUPTED, struct comment in one place, @child renamed to
  @uncomputed, empty lines; the `<` check is unchanged.
- v2: https://lore.kernel.org/r/20261112110128.4082071-1-hengyul@cs.unc.edu

Tested in KVM with KASAN on hfs for-next: deleting 8000 files newest
first takes 11.9 s without the patch and 0.43 s with it, and a debug
build that compares every cached value with the records after each
change found no mismatch.

 fs/hfs/brec.c              | 198 +++++++++++++++++++++++++++++++++++++
 fs/hfs/btree.h             |   9 +-
 fs/hfs/catalog.c           |  94 ++----------------
 include/linux/hfs_common.h |   1 +
 4 files changed, 215 insertions(+), 87 deletions(-)

diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index 1ca1ee9f73ef..72e2ad43142f 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -62,6 +62,199 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec)
 	return retval;
 }
 
+static inline bool hfs_bnode_is_catalog_leaf(struct hfs_bnode *node)
+{
+	return node->tree->cnid == HFS_CAT_CNID && node->type == HFS_NODE_LEAF;
+}
+
+/*
+ * Compute max_cnid of a catalog node: the largest CNID of the file and
+ * directory records of a leaf node, or the largest max_cnid of the children
+ * of an index node, starting from HFS_FIRSTUSER_CNID - 1. An index record
+ * holds the node number of a child, not a CNID. If a child has no max_cnid
+ * yet, return its node number in @uncomputed instead, so that the caller
+ * computes that child first.
+ */
+static int hfs_brec_calc_max_cnid(struct hfs_bnode *node, u32 *uncomputed)
+{
+	struct hfs_bnode *cnode;
+	u32 max_cnid = HFS_FIRSTUSER_CNID - 1;
+	hfs_cat_rec rec;
+	u16 off, len, keylen;
+	__be32 data;
+	int i;
+
+	for (i = 0; i < node->num_recs; i++) {
+		len = hfs_brec_lenoff(node, i, &off);
+		keylen = hfs_brec_keylen(node, i);
+		if (!keylen || keylen + sizeof(data) > len)
+			return -EFSCORRUPTED;
+
+		off += keylen;
+		len -= keylen;
+
+		if (node->type == HFS_NODE_LEAF) {
+			hfs_bnode_read(node, &rec, off,
+				       min_t(u16, len, sizeof(rec)));
+
+			switch (rec.type) {
+			case HFS_CDR_DIR:
+				if (len < sizeof(rec.dir))
+					return -EFSCORRUPTED;
+				max_cnid = max(max_cnid, be32_to_cpu(rec.dir.DirID));
+				break;
+			case HFS_CDR_FIL:
+				if (len < sizeof(rec.file))
+					return -EFSCORRUPTED;
+				max_cnid = max(max_cnid, be32_to_cpu(rec.file.FlNum));
+				break;
+			}
+
+			continue;
+		}
+
+		hfs_bnode_read(node, &data, off, sizeof(data));
+		cnode = hfs_bnode_find(node->tree, be32_to_cpu(data));
+		if (IS_ERR(cnode))
+			return PTR_ERR(cnode);
+
+		if (cnode->height != node->height - 1) {
+			hfs_bnode_put(cnode);
+			return -EFSCORRUPTED;
+		}
+
+		if (cnode->max_cnid == HFS_INVALID_CNID) {
+			cnode->parent = node->this;
+			*uncomputed = cnode->this;
+			hfs_bnode_put(cnode);
+			return 0;
+		}
+
+		max_cnid = max(max_cnid, cnode->max_cnid);
+		hfs_bnode_put(cnode);
+	}
+
+	node->max_cnid = max_cnid;
+	return 0;
+}
+
+/* Forget max_cnid of all nodes of the tree */
+static void hfs_btree_drop_max_cnid(struct hfs_btree *tree)
+{
+	struct hfs_bnode *node;
+	int i;
+
+	spin_lock(&tree->hash_lock);
+	for (i = 0; i < NODE_HASH_SIZE; i++) {
+		for (node = tree->node_hash[i]; node; node = node->next_hash)
+			node->max_cnid = HFS_INVALID_CNID;
+	}
+	spin_unlock(&tree->hash_lock);
+}
+
+/*
+ * Records have been added to or removed from @node. If it is a catalog leaf
+ * node, compute its max_cnid again and update max_cnid of its parents: a
+ * larger value raises it, and a parent that may have lost its largest CNID
+ * has to compute it again.
+ */
+static void hfs_brec_update_max_cnid(struct hfs_bnode *node)
+{
+	struct hfs_btree *tree = node->tree;
+	u32 old_max = node->max_cnid;
+	u32 new_max, uncomputed, this, parent;
+	unsigned int height;
+	bool more;
+
+	if (!hfs_bnode_is_catalog_leaf(node))
+		return;
+
+	if (hfs_brec_calc_max_cnid(node, &uncomputed)) {
+		hfs_btree_drop_max_cnid(tree);
+		return;
+	}
+
+	new_max = node->max_cnid;
+	if (new_max == old_max)
+		return;
+
+	this = node->this;
+	parent = node->parent;
+
+	for (height = node->height + 1; height <= tree->depth && parent; height++) {
+		node = hfs_bnode_find(tree, parent);
+		if (IS_ERR(node))
+			break;
+
+		more = true;
+		if (node->max_cnid == HFS_INVALID_CNID) {
+			/* computed when it is needed */
+		} else if (new_max > node->max_cnid) {
+			node->max_cnid = new_max;
+		} else if (old_max == HFS_INVALID_CNID ||
+			   (new_max < old_max && node->max_cnid <= old_max)) {
+			/* the leaf node may have held the largest CNID */
+			node->max_cnid = HFS_INVALID_CNID;
+		} else {
+			/* the parents do not change */
+			more = false;
+		}
+
+		this = node->this;
+		parent = node->parent;
+		hfs_bnode_put(node);
+
+		if (!more || this == tree->root)
+			return;
+	}
+
+	/* a parent could not be reached */
+	if (this != tree->root)
+		hfs_btree_drop_max_cnid(tree);
+}
+
+/*
+ * hfs_btree_max_cnid()
+ *
+ * Find the largest CNID of the file and directory records of the catalog
+ * tree. It is max_cnid of the root node. max_cnid is not stored on disk,
+ * so walk down to the nodes that do not have it and compute it from the
+ * bottom up.
+ */
+int hfs_btree_max_cnid(struct hfs_btree *tree, u32 *max_cnid)
+{
+	struct hfs_bnode *node;
+	u32 nidx = tree->root;
+	u32 uncomputed;
+	int res = 0;
+
+	*max_cnid = HFS_FIRSTUSER_CNID - 1;
+
+	while (nidx && !res) {
+		node = hfs_bnode_find(tree, nidx);
+		if (IS_ERR(node))
+			return PTR_ERR(node);
+
+		uncomputed = 0;
+		if (node->max_cnid == HFS_INVALID_CNID)
+			res = hfs_brec_calc_max_cnid(node, &uncomputed);
+
+		if (res || uncomputed) {
+			nidx = uncomputed;
+		} else if (nidx == tree->root) {
+			*max_cnid = node->max_cnid;
+			nidx = 0;
+		} else {
+			/* a node that was read again has lost its parent */
+			nidx = node->parent ? node->parent : tree->root;
+		}
+
+		hfs_bnode_put(node);
+	}
+
+	return res;
+}
+
 int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 {
 	struct hfs_btree *tree;
@@ -131,6 +324,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 skip:
 	hfs_bnode_write(node, fd->search_key, data_off, key_len);
 	hfs_bnode_write(node, entry, data_off + key_len, entry_len);
+	hfs_brec_update_max_cnid(node);
 	hfs_bnode_dump(node);
 
 	/*
@@ -195,6 +389,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 	hfs_dbg("rec %d, len %d\n",
 		fd->record, fd->keylength + fd->entrylength);
 	if (!--node->num_recs) {
+		hfs_brec_update_max_cnid(node);
 		hfs_bnode_unlink(node);
 		if (!node->parent)
 			return 0;
@@ -240,6 +435,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 	 * Remove the obsolete offset to free space.
 	 */
 	hfs_bnode_write_u16(node, end_off, 0);
+	hfs_brec_update_max_cnid(node);
 
 	hfs_bnode_dump(node);
 	if (!fd->record)
@@ -322,6 +518,8 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 	}
 	new_node->num_recs = node->num_recs - num_recs;
 	node->num_recs = num_recs;
+	/* the records that move to the new node may hold the largest CNID */
+	node->max_cnid = HFS_INVALID_CNID;
 
 	new_rec_off = tree->node_size - rec_size;
 	new_off = node_desc_size;
diff --git a/fs/hfs/btree.h b/fs/hfs/btree.h
index 1f703f2c53d8..926b51606dde 100644
--- a/fs/hfs/btree.h
+++ b/fs/hfs/btree.h
@@ -49,7 +49,12 @@ struct hfs_btree {
 	int node_hash_cnt;
 };
 
-/* A HFS BTree node in memory */
+/*
+ * A HFS BTree node in memory
+ *
+ * @max_cnid: catalog tree: largest CNID in the records in and below the node,
+ *	HFS_INVALID_CNID if it has not been computed yet
+ */
 struct hfs_bnode {
 	struct hfs_btree *tree;
 
@@ -61,6 +66,7 @@ struct hfs_bnode {
 	u16 num_recs;
 	u8 type;
 	u8 height;
+	u32 max_cnid;
 
 	struct hfs_bnode *next_hash;
 	unsigned long flags;
@@ -140,6 +146,7 @@ extern u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off);
 extern u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec);
 extern int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len);
 extern int hfs_brec_remove(struct hfs_find_data *fd);
+extern int hfs_btree_max_cnid(struct hfs_btree *tree, u32 *max_cnid);
 
 /* bfind.c */
 extern int hfs_find_init(struct hfs_btree *tree, struct hfs_find_data *fd);
diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
index 490c5e130da3..d650ae8e72c3 100644
--- a/fs/hfs/catalog.c
+++ b/fs/hfs/catalog.c
@@ -271,11 +271,8 @@ void hfs_set_next_unused_CNID(struct super_block *sb,
 static
 int hfs_correct_next_unused_CNID(struct super_block *sb, u32 cnid)
 {
-	struct hfs_btree *cat_tree;
-	struct hfs_bnode *node;
-	s64 leaf_head;
-	s64 leaf_tail;
-	s64 node_id;
+	u32 max_cnid;
+	int res;
 
 	hfs_dbg("cnid %u, next_id %lld\n",
 		cnid, atomic64_read(&HFS_SB(sb)->next_id));
@@ -285,88 +282,13 @@ int hfs_correct_next_unused_CNID(struct super_block *sb, u32 cnid)
 		return 0;
 	}
 
-	cat_tree = HFS_SB(sb)->cat_tree;
-	leaf_head = cat_tree->leaf_head;
-	leaf_tail = cat_tree->leaf_tail;
-
-	if (leaf_head > leaf_tail) {
-		pr_err("node is corrupted: leaf_head %lld, leaf_tail %lld\n",
-			leaf_head, leaf_tail);
-		return -ERANGE;
-	}
-
-	node = hfs_bnode_find(cat_tree, leaf_tail);
-	if (IS_ERR(node)) {
-		pr_err("fail to find leaf node: node ID %lld\n",
-			leaf_tail);
-		return -ENOENT;
-	}
-
-	node_id = leaf_tail;
-
-	do {
-		int i;
-
-		if (node_id != leaf_tail) {
-			node = hfs_bnode_find(cat_tree, node_id);
-			if (IS_ERR(node))
-				return -ENOENT;
-		}
-
-		hfs_dbg("node %lld, leaf_tail %lld, leaf_head %lld\n",
-			node_id, leaf_tail, leaf_head);
-
-		hfs_bnode_dump(node);
-
-		for (i = node->num_recs - 1; i >= 0; i--) {
-			hfs_cat_rec rec;
-			u16 off, len, keylen;
-			int entryoffset;
-			int entrylength;
-			u32 found_cnid;
-
-			len = hfs_brec_lenoff(node, i, &off);
-			keylen = hfs_brec_keylen(node, i);
-			if (keylen == 0) {
-				pr_err("fail to get the keylen: "
-					"node_id %lld, record index %d\n",
-					node_id, i);
-				return -EINVAL;
-			}
-
-			entryoffset = off + keylen;
-			entrylength = len - keylen;
-
-			if (entrylength > sizeof(rec)) {
-				pr_err("unexpected record length: "
-					"entrylength %d\n",
-					entrylength);
-				return -EINVAL;
-			}
-
-			hfs_bnode_read(node, &rec, entryoffset, entrylength);
-
-			if (rec.type == HFS_CDR_DIR) {
-				found_cnid = be32_to_cpu(rec.dir.DirID);
-				hfs_dbg("found_cnid %u\n", found_cnid);
-				hfs_set_next_unused_CNID(sb, cnid, found_cnid);
-				hfs_bnode_put(node);
-				return 0;
-			} else if (rec.type == HFS_CDR_FIL) {
-				found_cnid = be32_to_cpu(rec.file.FlNum);
-				hfs_dbg("found_cnid %u\n", found_cnid);
-				hfs_set_next_unused_CNID(sb, cnid, found_cnid);
-				hfs_bnode_put(node);
-				return 0;
-			}
-		}
-
-		node_id = node->prev;
-		hfs_bnode_put(node);
-
-	} while (node_id >= leaf_head);
+	res = hfs_btree_max_cnid(HFS_SB(sb)->cat_tree, &max_cnid);
+	if (res)
+		return res;
 
-	return -ENOENT;
+	hfs_dbg("max_cnid %u\n", max_cnid);
+	hfs_set_next_unused_CNID(sb, cnid, max_cnid);
+	return 0;
 }
 
 /*
diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
index eb119a1c565f..8604869cd4e2 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -135,6 +135,7 @@
 #define HFS_FLG_INVISIBLE	0x4000
 
 /* Some special File ID numbers */
+#define HFS_INVALID_CNID	0	/* no valid CNID */
 #define HFS_POR_CNID		1	/* Parent Of the Root */
 #define HFSPLUS_POR_CNID	HFS_POR_CNID
 #define HFS_ROOT_CNID		2	/* ROOT directory */

base-commit: d536283b12c4597f8fc8cc65a034edb8753a9880
-- 
2.53.0

