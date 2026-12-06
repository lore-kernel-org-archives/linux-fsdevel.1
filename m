Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544400;
	b=L08u4QZTV8REYppa7MB1CuotKva9ukd/RumMZj8/eIcuBeKQZadKpq7HUQFm1bJWALb3
	 8J3eS+oo3jt9Y6cBZLPkI2OL/jFLol0j6xYfYgfLm8XwMuL699wfAJC4SGJcWExYGpPQU
	 QudGrKIKDvhvTJD6RigFRmTFurYtwI/n/StguDn+17jToHfoV6K8RWToXvnLZTzxNMrfW
	 YjdR9s3no/To86yuUyHq+95kyA+84mFolqK8kthColWWC163ZmSARKcEfFnQeOFVqw2r/
	 0AGKKa+G+c7jhhq9ynylF58ooLbe8+CdKxKFvjzFYQi8XUt07tIrfskCq/JyElwoKaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544400;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zIjF7/br0piL/VGBxPGbKjL3DdrNiJxCZFvD6YBQEdo=;
	b=QOGNSbpWR82lE2BETZxlP+13po4wLtNE9YbkAT2lBG68Yvpek/xQw0ywD6Zj+NB4ygxp
	 vZm0/3Db8Tkhq2TjuXCS/aRrAZvOEUUfRj0dDgvz6gPcGpfwUC7N2ojWzGY9YjvMPwXGw
	 6QshsBIojW4nEPf5kP9zmAK+Xv9T9+TbBE3+NjehZCZdEcxpndd1k1d3/LOSPuu242gwn
	 ARQTdLeIr/ODiHSTKC2VzSXko3qJhRColVacdzNldBfM2HBaBqK0kVtAHgZ7zBzJzqw7J
	 cKqnoOC46GzXLHEZJJ+oheWXD+ligoNDriT7Ea/N8J6wI9vo61aTGN+7Nmf3MGOVmtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=KAXqiUUt;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=HY0oC85R;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803B4606A321
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 08:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803B4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=KAXqiUUt;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=HY0oC85R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796544397;
	bh=r+LlIVqpo7oGXgCxRLANJujm/j3lAHfDw5u9d8fDH/A=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=KAXqiUUt5RTjHLtndYOY2J9F7Lia1ajgbkgYxrqxmG7Lv19xcOQgdhynGTRPle/O8
	 ByCH4K9yvV1yraFM4npQWeV0BHJeOWDSRKt27gjCxhdzPO/V8MJLQC6Hksxz+kmCkF
	 raLyIO+841LO7zNDD/FU8PlPrAeheydS3oo8dH4WAq59+XrtDSyS/ciys91tX7R6g4
	 ZzdoXKce4KGCSDBAscRjgCsVaYC4KSd6s714Pug38zMdz113njs91u9iAjSf9vuflf
	 Q1RbORfZouolhAZFxslXISvYQkUEOZNISmuRrcu93apC8IFwdCiqfeCFjm4Sv03vht
	 nTBLoMhSP7lhA==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id oOCz5AEGSOixZkbZk72EwA
  for <linux-fsdevel@vger.kernel.org>;
  Sun, 06 Dec 2026 08:06:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796544397; bh=r+LlIVqpo7oGXgCxRLANJujm/j3lAHfDw5u9d8fDH/A=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=HY0oC85RB5AduJq48VQDkWFM7qM1iVDQ+dfeN7DTwvPr5/dLm3M/hvklhiYrb10wB
	 K4yrABQZFlBCsNKp7nx57bIA0XXPsSNvSvq6y0mG9n2qwNT0JTCBe2fm5SGe/Cd9/I
	 Fj4QEnPZusIx4KTeqmn99aTCUj1k0otvzJ0Mz2+YiGIlGIcFf0dJA7/oBdOzbB60+a
	 CKDDfri6JA4yIKgP25BWIDvDwexH5CsDLu9elU0Vv+sN23MtYyDqk1NSMngrLrHQGw
	 Zk8tuwC2jO/1vd7K50xirn68gY3P+OforsW+PQAZikPSok103b9KDwCzc6qFbvBB95
	 oFV5jCcW8aMAw==
X-Session-ID: bok3dT5uSzuMwc0wBR5QFA
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: e9nwFxMlFqJZ+HmXaxvw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id bok3dT5uSzuMwc0wBR5QFA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 08:06:37 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] hfsplus: validate attribute key name length on every read path
Date: Sun,  6 Dec 2026 17:06:36 +0900
Message-ID: <179653694340.214440.16243261264542319861@skku.edu>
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

Validate the lengths in a common helper used by hfs_brec_keylen() and
hfs_bnode_read_key(). Have hfs_bnode_read_key() derive the offset from the
record index and return -EIO for an invalid key. Propagate that error from
record insertion and parent updates so detected corruption cannot be turned
into a zero-key B-tree update.

Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by records in attributes tree")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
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
Review reply: https://lore.kernel.org/all/179643157800.1720719.12188333346797756271@skku.edu/
Base series: https://lore.kernel.org/all/20261201094246.80197-1-ozgunkultekin@gmail.com/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/hfsplus/bnode.c      | 19 ++++++++---
 fs/hfsplus/brec.c       | 72 ++++++++++++++++++++++++++++++++---------
 fs/hfsplus/hfsplus_fs.h |  6 ++--
 3 files changed, 75 insertions(+), 22 deletions(-)

diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
index d91714e97b9b..c67a23565167 100644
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
+		pr_err("hfsplus: invalid record length in node %u record %u\n",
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
 		pr_err("hfsplus: Invalid key length: %u\n", key_len);
-		return;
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
index c56ca7a852b1..ead231cb900d 100644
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
+		pr_err("hfsplus: attribute record length %u is too short for key length %u in node %u record %u\n",
+		       rec_len, key_len, node->this, rec);
+		return false;
+	}
+
+	name_len = hfs_bnode_read_u16(node, key_off +
+			offsetof(struct hfsplus_attr_key, key_name.length));
+	if (name_len > HFSPLUS_ATTR_MAX_STRLEN || key_len > rec_len ||
+	    key_len != min_key_len + 2 * name_len) {
+		pr_err("hfsplus: invalid attribute name length %u for key length %u in node %u record %u\n",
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
@@ -148,9 +175,13 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	 * at the start of the node and it is not the new node
 	 */
 	if (!rec && new_node != node) {
-		hfs_bnode_read_key(node, fd->search_key, data_off + size,
-				   fd->key_capacity);
-		hfs_brec_update_parent(fd);
+		res = hfs_bnode_read_key(node, fd->search_key, 1,
+					 fd->key_capacity);
+		if (res)
+			return res;
+		res = hfs_brec_update_parent(fd);
+		if (res)
+			return res;
 	}
 
 	if (new_node) {
@@ -167,8 +198,12 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key, 0,
+					 fd->key_capacity);
+		if (res) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
 
 		hfs_bnode_put(new_node);
@@ -248,7 +283,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 skip:
 	hfs_bnode_dump(node);
 	if (!fd->record)
-		hfs_brec_update_parent(fd);
+		return hfs_brec_update_parent(fd);
 	return 0;
 }
 
@@ -467,12 +502,16 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key, 0,
+					 fd->key_capacity);
+		if (res)
+			return res;
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
-		hfs_brec_insert(fd, &cnid, sizeof(cnid));
+		res = hfs_brec_insert(fd, &cnid, sizeof(cnid));
+		if (res)
+			return res;
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
 
@@ -480,9 +519,10 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key,
-					   HFS_BNODE_FIRST_REC_OFF,
-					   fd->key_capacity);
+			res = hfs_bnode_read_key(node, fd->search_key, 0,
+						 fd->key_capacity);
+			if (res)
+				return res;
 		}
 		new_node = NULL;
 	}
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

