Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725800;
	b=b9hooO7sPzjxfu8SKM3Nuu7bvMWMqfKtIj9gsVdT1LfDJdX00jvJHaUShR0ICoWlUjjw
	 JhFZkm1CFKPqkMl0IKsDSjAEGqlGWWG1nCfvBA5vyZFZNdi3qyxPYzEUvm/ogUn5cBl8/
	 i/ABEfio1uINi2FHTMMkEUgZ6V077LIYHUV2F3Cz6G4mLfXZdr1mFH5vlFXCb5Bw4/cgF
	 e6aSXxpzQQnHHkzZbH9FtHhurk9pKqskbYU3IyzdyjkdkRSv2IiOKzodqQ6zHTyZN40lz
	 SAlbxkm/SQuKDT4wS1olFSBVwyeaGPTy6BUaj9XnXECyC6u1aFBCS3z9JgB+/2HaoxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725800;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=50Y12bk0E1W9uxwF/3c6PXEX6GqCaGo9YGeUTQrDMnk=;
	b=fMsicb6zv5VjHZEh69HPQFEr2hWwuyK+4CQ2zy9Q7v/MzJRH7Ew8LwgFl8E8+hkUhS/3
	 RbRqitAfo9k/cays/dH/+eRJTGMkCqKrCLgNqSQdz6QC6uqAcotEYy2v8evrzGxYV3Ixi
	 ai2BFhL5fpSB9nWuwPhig+tYDGxr+ThglbTPLqnNWmXlx/ZZNj1KAhjhkGCTrj48nlQF7
	 /54/zEBBonn62cUKwWNXP4bmPXZOv4PYzQGIdctOfrtBIlHz4RrgceKahuGNMRvVSnCoH
	 ckkMmX/YgvV2BrpCrVRxkKmtGX9KJQ/vwlIYAr5Bv1p4vAgwRQdofygYdhsK9yNzZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=uzrLqpUw;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=cSuXV7Zv;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9F6606A32F
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 10:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D9F6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=uzrLqpUw;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=cSuXV7Zv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796725797;
	bh=yeZa6PAhHparOrG1MKR9n/TQq+BAZV01yl7a0EKsCOM=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=uzrLqpUwfia39Oml+1ilL95c9ipRqM8FXI8HASRAYOJuhX3h6OIaM0Rfzb+v9bSKt
	 gbcYYch86wr8TAdmmn6XcAB5Ly59O2NyJfRiE3dJn1JMhYzLWtfX4UcFFpG4LQmxeC
	 0G4T37jnySmIsg0MnKHqyQCQRM/lUAPx55fdsseIxKJS+hWr/mRbM8JDLCkcOekJGZ
	 wTmCXPuk5PMFPOamUzuWOJT73qWGHgLqG6+PFjHb5pyKFuOCycpxFAsVLP20tZw91F
	 U3IxDhg/ZpObc+C4WayzPnC/tqqWZXlFejES2uavZ0pTIkYwAIWfGWJCahqSoGspAD
	 gsxPC0zk6hk9w==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id 2G+OBstDTbKvOaf6mik5Rw
  for <linux-fsdevel@vger.kernel.org>;
  Tue, 08 Dec 2026 10:29:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796725797; bh=yeZa6PAhHparOrG1MKR9n/TQq+BAZV01yl7a0EKsCOM=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=cSuXV7ZvGWDtL7/7Q36z6rMuiNCBwis4U9MQvkDWZGhDz5tz7fuqjJOmbUcts91Qm
	 lonjTQK+XQbrEQ2NYbGsmX8sXVyK88RZfzjwdecGoCh1LDSWDAP6tFnjxb8SEbkgAo
	 PcLPFWnM5FhEEN6+8rpD2/ts0PQKAEDIMN8y/m2VEHbdxS+SCMgeUDVvY5LZuuNFKE
	 Cdt5AoakT5ZpRRKbNgzlqQiWK32H1lmOzKM9oukzbypV9FIhhWes4a5omV9VlxjN6n
	 cXTycNw8mDCwcikB4kXjjk1SVDgRcJajlA7EhZrrk0wqh2pEAA3TfaQxPGV5cslN34
	 OCggEzoCBoghA==
X-Session-ID: OhH+uYVLQMyZ7Pkv8Y2KOQ
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: zdblFoMlFqJZ+HmraxKq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id OhH+uYVLQMyZ7Pkv8Y2KOQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 08 Dec 2026 10:29:56 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] hfsplus: validate attribute key name length on every read path
Date: Tue,  8 Dec 2026 19:29:56 +0900
Message-ID: <179672579464.2041177.14929362768468661331@skku.edu>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attribute keys carry an outer key length and an embedded Unicode name
length. hfsplus_attr_bin_cmp_key() trusts the embedded length, so an
inconsistent key can make it read beyond the key buffer.

Validate the lengths in a common helper used by hfs_brec_keylen() and
hfs_bnode_read_key(). Have hfs_bnode_read_key() derive the offset from the
record index and return -EIO for an invalid key. Return that error from
hfs_brec_insert() and hfs_brec_update_parent(), releasing the nodes they
hold, so that detected corruption is not turned into a B-tree update with
a zeroed key.

hfs_brec_insert() reads the old first key of a node only to find the
node's entry in its parent. Do that only for a node that has a parent: the
root has no parent entry, and after the first insert into an empty tree
there is no old first key to read.

Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by records in attributes tree")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v4:
- Read the old first key in hfs_brec_insert() only for a node that has a
  parent.  v3 failed the first insert into an empty tree with -EIO
  although the record was written, as reported by Viacheslav Dubeyko.
- Release the nodes held on the error paths of hfs_brec_insert() and
  hfs_brec_update_parent() and leave fd->bnode on a held node, through a
  common exit, as requested by Viacheslav Dubeyko.  The older returns in
  hfs_brec_update_parent() use the same exit.
- Keep ignoring hfs_brec_update_parent() errors in hfs_brec_remove(), as
  before v3; the record is already removed at that point.
- Drop the duplicated "hfsplus: " prefix from the messages.
- Ran the xfstests quick group on HFS+ with and without the patch: the
  same tests fail on both, and the xattr tests pass.

Changes in v3:
- Make hfs_bnode_read_key() return and propagate -EIO instead of
  continuing with a zeroed key, as requested by Viacheslav Dubeyko.
- Pass only the record index and derive the record offset internally;
  remove the duplicate attribute-tree check from the validator.
- Add a corrupt split-node first-key test.  The v2 code continued with a
  zeroed key; this version returns -EIO without modifying the key buffer.

Changes in v2:
- Move attribute-key validation into a helper used by both
  hfs_brec_keylen() and hfs_bnode_read_key(), covering insert, parent
  update, and node-split key copies, as requested by Viacheslav Dubeyko.
- Reject short records before reading the embedded name length, return
  immediately after an oversized outer key, and report the name length,
  key length, node ID, and record index.
- Rebase on Ozgun Kultekin's v5 key-buffer-size series.

v1: https://lore.kernel.org/all/179619831256.1663618.16544869010167759924@skku.edu/
v2: https://lore.kernel.org/all/179636379461.1106205.12507366887678809732@skku.edu/
v3: https://lore.kernel.org/all/179653694340.214440.16243261264542319861@skku.edu/
Review reply: https://lore.kernel.org/all/179643157800.1720719.12188333346797756271@skku.edu/
Base series: https://lore.kernel.org/all/20261201094246.80197-1-ozgunkultekin@gmail.com/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

Reproducer: https://lore.kernel.org/all/179635949724.947420.1149298557052345751@skku.edu/

 fs/hfsplus/bnode.c      |  21 ++++++--
 fs/hfsplus/brec.c       | 104 +++++++++++++++++++++++++++++++---------
 fs/hfsplus/hfsplus_fs.h |   6 ++-
 3 files changed, 101 insertions(+), 30 deletions(-)

diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
index d91714e97b9b..4fceb8ade9b3 100644
--- a/fs/hfsplus/bnode.c
+++ b/fs/hfsplus/bnode.c
@@ -71,13 +71,21 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 	return data;
 }
 
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
-			u32 key_capacity)
+int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u16 rec,
+		       u32 key_capacity)
 {
 	struct hfs_btree *tree;
+	u16 off, rec_len;
 	u32 key_len;
 
 	tree = node->tree;
+	rec_len = hfs_brec_lenoff(node, rec, &off);
+	if (hfs_brec_len_invalid(node, rec_len)) {
+		pr_err("invalid record length in node %u record %u\n",
+		       node->this, rec);
+		return -EIO;
+	}
+
 	if (node->type == HFS_NODE_LEAF ||
 	    tree->attributes & HFS_TREE_VARIDXKEYS ||
 	    node->tree->cnid == HFSPLUS_ATTR_CNID)
@@ -86,12 +94,15 @@ void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
 		key_len = tree->max_key_len + 2;
 
 	if (key_len > key_capacity || key_len < 1) {
-		memset(key, 0, key_capacity);
-		pr_err("hfsplus: Invalid key length: %u\n", key_len);
-		return;
+		pr_err("Invalid key length: %u\n", key_len);
+		return -EIO;
 	}
+	if (tree->cnid == HFSPLUS_ATTR_CNID &&
+	    !hfsplus_attr_key_valid(node, rec, off, key_len, rec_len))
+		return -EIO;
 
 	hfs_bnode_read(node, key, off, key_len);
+	return 0;
 }
 
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len)
diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index c56ca7a852b1..d8bd956b9882 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -18,6 +18,31 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd);
 static int hfs_brec_update_parent(struct hfs_find_data *fd);
 static int hfs_btree_inc_height(struct hfs_btree *);
 
+bool hfsplus_attr_key_valid(struct hfs_bnode *node, u16 rec, u32 key_off,
+			    u16 key_len, u16 rec_len)
+{
+	const u16 min_key_len =
+		offsetof(struct hfsplus_attr_key, key_name.unicode);
+	u16 name_len;
+
+	if (rec_len < min_key_len) {
+		pr_err("attribute record length %u is too short for key length %u in node %u record %u\n",
+		       rec_len, key_len, node->this, rec);
+		return false;
+	}
+
+	name_len = hfs_bnode_read_u16(node, key_off +
+			offsetof(struct hfsplus_attr_key, key_name.length));
+	if (name_len > HFSPLUS_ATTR_MAX_STRLEN || key_len > rec_len ||
+	    key_len != min_key_len + 2 * name_len) {
+		pr_err("invalid attribute name length %u for key length %u in node %u record %u\n",
+		       name_len, key_len, node->this, rec);
+		return false;
+	}
+
+	return true;
+}
+
 /* Get the length and offset of the given record in the given node */
 u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off)
 {
@@ -62,10 +87,12 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec)
 
 		retval = hfs_bnode_read_u16(node, recoff) + 2;
 		if (retval > node->tree->max_key_len + 2) {
-			pr_err("keylen %d too large\n",
-				retval);
-			retval = U16_MAX;
+			pr_err("keylen %d too large\n", retval);
+			return U16_MAX;
 		}
+		if (node->tree->cnid == HFSPLUS_ATTR_CNID &&
+		    !hfsplus_attr_key_valid(node, rec, recoff, retval, len))
+			return U16_MAX;
 	}
 	return retval;
 }
@@ -74,7 +101,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 {
 	struct hfs_btree *tree;
 	struct hfs_bnode *node, *new_node;
-	int size, key_len, rec;
+	int size, key_len, rec, res;
 	int data_off, end_off;
 	int idx_rec_off, data_rec_off, end_rec_off;
 	__be32 cnid;
@@ -147,10 +174,14 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	 * update parent key if we inserted a key
 	 * at the start of the node and it is not the new node
 	 */
-	if (!rec && new_node != node) {
-		hfs_bnode_read_key(node, fd->search_key, data_off + size,
-				   fd->key_capacity);
-		hfs_brec_update_parent(fd);
+	if (!rec && new_node != node && node->parent) {
+		res = hfs_bnode_read_key(node, fd->search_key, 1,
+					 fd->key_capacity);
+		if (res)
+			goto out_put_new;
+		res = hfs_brec_update_parent(fd);
+		if (res)
+			goto out_put_new;
 	}
 
 	if (new_node) {
@@ -167,8 +198,10 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key, 0,
+					 fd->key_capacity);
+		if (res)
+			goto out_put_new;
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
 
 		hfs_bnode_put(new_node);
@@ -186,6 +219,10 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	}
 
 	return 0;
+
+out_put_new:
+	hfs_bnode_put(new_node);
+	return res;
 }
 
 int hfs_brec_remove(struct hfs_find_data *fd)
@@ -397,13 +434,17 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 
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
 
@@ -429,8 +470,10 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
@@ -467,12 +510,16 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key, 0,
+					 fd->key_capacity);
+		if (res)
+			goto out_put_new;
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
-		hfs_brec_insert(fd, &cnid, sizeof(cnid));
+		res = hfs_brec_insert(fd, &cnid, sizeof(cnid));
+		if (res)
+			goto out_put_new;
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
 
@@ -480,9 +527,10 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key,
-					   HFS_BNODE_FIRST_REC_OFF,
-					   fd->key_capacity);
+			res = hfs_bnode_read_key(node, fd->search_key, 0,
+						 fd->key_capacity);
+			if (res)
+				goto out_err;
 		}
 		new_node = NULL;
 	}
@@ -492,6 +540,16 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
index 43062f056f8c..271565e9de37 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -405,8 +405,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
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
@@ -427,6 +427,8 @@ bool hfs_bnode_need_zeroout(struct hfs_btree *tree);
 /* brec.c */
 u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off);
 u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec);
+bool hfsplus_attr_key_valid(struct hfs_bnode *node, u16 rec, u32 key_off,
+			    u16 key_len, u16 rec_len);
 int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len);
 int hfs_brec_remove(struct hfs_find_data *fd);
 
-- 
2.43.0

