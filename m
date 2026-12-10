Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890098;
	b=bN3WIAlqkTQ2476B6IIZs585ai11xU9L/Ea4pHTTuJudX49AJb1huCsZOWA0fsPztoaa
	 nEVgIj/LPBupGUrv7ODUutWzJiAf3zmrr5cGyk7M8AAoOq/oeSY4o7WLdoMaFZDvamDYl
	 aqKcBNDBsx3Q9HwwReWz8p+VAkwk7RFT7IYPm2gyUY4HeHt4BxOpWDnAmmW7SfpMKjlP6
	 sCmQl7O8fpFwZBuFrMc9a3HsotL+BmFX0tzu13/SOkekI9NtIKLaEI6hNOQLmWGNe9hiJ
	 gN9rotu5sKKqfk3lBhKVgV53efjz3NyK7c1HwM9p1GW3T3vQ7LD85IVwI28cbaBwUiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890098;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sB8NgIp2Nz0+PByCURaSG0E+tJT+6+pjLsEWpOUb0mA=;
	b=TGm5zAV77ZZctSN8edB1/epwvsXMwzDcc8S3Kha+dS0G6C0+oQZuQC+vOeX+H5cCAsVv
	 EB55/c2Obg93YLne05CekGo8i2q9Af2nYKfi8TONZWOSDttsra7j2za+HiIgttN2tyy8o
	 ZTdZjcOOKyDxylStWJVDgEyBAFajmz9tJe1BE3CXy9hX1gIcXG9Q2LVGGONHCVGNKg1A2
	 4cGNg4iNecXOo0s1A6aulR0/be/MbsNPTH9nazMP0/b/l1769Sy7g4ONKIHPLOqnWyK5U
	 ZQLZVKcZghP8iGwQ+GevdLCZosKsICgdgA2wwUr78d+Bq26/8RG+p2KaEpyh7D4H5HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="y9vW/2bA";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=fdYeu2Gk;
	arc=none smtp.remote-ip=125.209.209.22
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3584606A68F
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3584606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=y9vW/2bA;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=fdYeu2Gk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796890089;
	bh=lSz29iD8eCk6Aun3Jel+en0UqykNxEf25dpE/AL/G/0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=y9vW/2bAxi5Z4ZVYny8B8CXEI63XT9FztP2ZJg2EwANAgoBO81Gn0S3vCowUUE8SE
	 DtBZfUmIxuDsW55wYIxlm9du4asgM2ylT6+3ZDNaZpk/VfS0XZM4I/eQUYZiTlRRRK
	 yvjwHW0mvnZt5zYVVxFRrc9/n1vpAWgoVH9/xlYtt/X15U+JmKFU/0SdFGBDLqCFW4
	 U0HLMD2jh/dyow4VbjuBldEb//DBjUJBBaxHwk6zpmnywawOFrdVekRR3wqK5fFVwv
	 cA1IYBuMGhKADBtaCzPZHHS0ODiMFQ7+kR55SsXEArYCLZFLFJ6XvDHl04Mc/0xqeX
	 Tuf+DVP1nsM2A==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id dd-H4s5nQuuJGkRlWKhyyw
  for <linux-fsdevel@vger.kernel.org>;
  Thu, 10 Dec 2026 08:08:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796890089; bh=lSz29iD8eCk6Aun3Jel+en0UqykNxEf25dpE/AL/G/0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=fdYeu2GkkDDFXRYvXvyc7Pkh14AmER0ZaplaIR6qq5JK4mN1ijerntWYuU/teAL8T
	 iuqrWKqy4EBCCR7zmkGQlLbHZauTjl3Hbu1okG+/9FGpHSP64se+TEJ6vqvTMqfVct
	 oE+oB8q6DZ+WNqkrFF6B1QECQCTbKdPY04BGUK0/VVOefLBp2yAgMhWRczSQWaawx1
	 KofkrmaQ3qZah8gpiHzixtZ8wyW7X+oqke9C4dS9Z+pJ2d9zDWcfISdG9UuUGBcIJD
	 5JwSeviYda1pHYsye1HAyWSPYR4PGbILGSCEN52EKoAI53gB4yoEpafL6aEaucb19q
	 eUzAkF4z6w6Cw==
X-Session-ID: sRWSZBg6Q1+KTeLwuSyHpQ
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: urn9aAMlFqJZ+HmlaAMX+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id sRWSZBg6Q1+KTeLwuSyHpQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 10 Dec 2026 08:08:09 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] hfsplus: validate attribute key name length on every read path
Date: Thu, 10 Dec 2026 17:08:07 +0900
Message-ID: <f84e8533416f239b734891febcbbe32dccef3268.1796890047.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796890047.git.kyuwon.cho@skku.edu>
References: <cover.1796890047.git.kyuwon.cho@skku.edu>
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
length gives; catalog and extents keys keep the existing checks. Build
hfs_bnode_read_key() on hfs_brec_keylen(), pass it the record index and
make it return -EIO for an invalid key. Return that error from
hfs_brec_insert() and hfs_brec_update_parent(), releasing the nodes
they hold, so that an invalid key is not turned into a B-tree update
with a zeroed key.

hfs_brec_insert() reads the old first key of a node only to find the
node's entry in its parent. Do that only for a node that has a parent:
the root has no parent entry, and after the first insert into an empty
tree there is no old first key to read.

Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by records in attributes tree")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/hfsplus/bnode.c      |  30 ++++----
 fs/hfsplus/brec.c       | 163 ++++++++++++++++++++++++++++++----------
 fs/hfsplus/hfsplus_fs.h |   4 +-
 3 files changed, 138 insertions(+), 59 deletions(-)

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
index a6d890a6399e..226bcb4677d2 100644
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
+	key_len = hfs_bnode_read_u16(node, off) + 2;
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
+		return tree->max_key_len + 2;
+
+	key_len = hfs_bnode_read_u16(node, off) + 2;
+	if (key_len > tree->max_key_len + 2) {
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
@@ -78,6 +128,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	int data_off, end_off;
 	int idx_rec_off, data_rec_off, end_rec_off;
 	__be32 cnid;
+	int res;
 
 	tree = fd->tree;
 	if (!fd->bnode) {
@@ -147,10 +198,14 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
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
@@ -162,8 +217,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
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
@@ -174,8 +229,10 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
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
@@ -193,6 +250,10 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	}
 
 	return 0;
+
+out_put_new:
+	hfs_bnode_put(new_node);
+	return res;
 }
 
 int hfs_brec_remove(struct hfs_find_data *fd)
@@ -404,13 +465,17 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 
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
 
@@ -436,8 +501,10 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
@@ -476,16 +543,19 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
 
@@ -493,9 +563,10 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
@@ -505,6 +576,16 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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
index 43062f056f8c..8beaef1e7025 100644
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
-- 
2.43.0

