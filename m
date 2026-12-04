Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366084;
	b=0owYhehfG23Eqvv1HyuVjy13vc8KC7HwQfzyJ+/oYMHV00AJyYqQQoNw8Pms5ZGYuuDa
	 LlGIVehPmIacitouYNp882jXXTHfw7KD+Ykhd+9jdsURqlfxUswaV8rblZDX9//JbEylz
	 zu8bfLhe9gvnlAIPaAU6x+Ybwid0xURvvIJz/Ev6Dn+ZdVe9qZQgSI9HpvhMWFJ2g9Sbf
	 bbZ5iQfogk+fkZtGR3FcGF8XGgLfTCjr5xSEZcdMZ7zdQNkaBA9D+ul0tcdRNxcizedNr
	 /fimp5MXA9iRUfXopCtPzitPO+M3GzznuG09vhDyB9n5xODHanXl0WKXjsi++ngHaSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366084;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uke8ner4m0AaAx7flJUN1ggkggwDNLAIn5qeF24hTks=;
	b=lq7VJiRdkj1DHZuFbuENmmu04dpUoz8XQPV6dLRUki+l/VHcakcQv+6VtGSqDkghs2g1
	 oAzBNIiYuot3wkCp7s3gwf7O8Xefx5MT4VhCTD1V6BqaH2suMYzfRBbEGAVssPMMB8mVO
	 ZzGBcpsyIoN35i0zR2LI/gO0oB+9+8alA+0dLFC4ga9vim7OziIuoT2f/CwfaJ+s9Situ
	 HeJCM59UEZ6Ns8Pit5UuIccTPGFXqKo/l+Lds4RUjrMZS98t/F68nTDunXMY8aY6pR9zO
	 p576fMVcEon2LIFei8v20ttdvBa5/ZHMpeGMkOA3T/XS19YSeaNCpccYFMskIL0gNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=NdE1ZNJI;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=mGpdsEdl;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C1A606A335
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 06:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C1A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=NdE1ZNJI;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=mGpdsEdl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366080;
	bh=mG6WqFcGQSK/tuzfOOgy9v7qfRUU+7MZTGqSbBpE+n0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=NdE1ZNJIQCIBYKHxLOqxE6StBmmyIpW6onMPoHArXSOBbzf8l3hJiF2JmRMu6Vckh
	 rXvPJyWqlROJTsWUU/PIyxHzvtgQKiK0KkgnZ/raMujRWEJbTlFq8LNms7ZSTzUwxG
	 uNIPibi1D7W3xIJj+KnDBfwpG/aXAAqh5Zc+F7nt6jE/bmH34+7Uaj0lCymxV0CjzB
	 vm97wSKUBqfpBN5O3XqTDk9fC3kQbWfqU9pi1dJPfT8ZcVpAkNaKFr700hJ5kNAB/p
	 5IlqFSxzr9YKh0JMFDlvAlb8eR/RUpD48so7YBYXqKdjdFTSDjRmbThJz+m78NX3gB
	 XOZoQ8+fVvUKQ==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id R4WwfEwtSUenojrSLxPJ2A
  for <linux-fsdevel@vger.kernel.org>;
  Fri, 04 Dec 2026 06:34:40 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366080; bh=mG6WqFcGQSK/tuzfOOgy9v7qfRUU+7MZTGqSbBpE+n0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=mGpdsEdluQYRUq+V+xkNNxhqy3XbVdTw+0QyUhSf7JssHrsbDkdGEWAouGq7tFfdB
	 CZnsxTEeHEpPyXZviU1BSnqVmwwidCEFGn5AKDnkIHg90GsmA/RWFBOrmuU3rEvMuU
	 Huemp4GIABpIE1FrpTnl/uuRhKUbVzUmb3UcsN9LGQl5WsODGPQLJxLoCfEseKkI4N
	 wUT99BP2y63OfRC1t/aq6H7nHeZxAg/tDc2hWxBo4B7WzJsb7+ZwPTcW6BZGXdHagx
	 TQ3DRrZ4qeefWVASQVA8BnZE31uG+Nvuh1qK+S1fPT/RyTabg58HFzAeIelIyf/KRI
	 F0AwV9i3Sd2wQ==
X-Session-ID: FmQ3pg10SlqeeQJFbakdsg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqbqKqMlFqJZ+HmmaAMq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id FmQ3pg10SlqeeQJFbakdsg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:34:40 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] hfsplus: validate attribute key name length on every read path
Date: Fri,  4 Dec 2026 15:34:39 +0900
Message-ID: <179636379461.1106205.12507366887678809732@skku.edu>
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
hfs_bnode_read_key(). The latter covers keys copied while inserting a
record, updating a parent, or splitting a node. Check that the record is
large enough before reading the embedded length, and include the node and
record numbers in corruption messages.

Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by records in attributes tree")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Move attribute-key validation into a helper used by both
  hfs_brec_keylen() and hfs_bnode_read_key(), covering insert, parent
  update, and node-split key copies, as requested by Viacheslav Dubeyko.
- Reject short records before reading the embedded name length, return
  immediately after an oversized outer key, and report the name length,
  key length, node ID, and record index.
- Rebase on Ozgun Kultekin's v5 key-buffer-size series.

v1: https://lore.kernel.org/all/179619831256.1663618.16544869010167759924@skku.edu/
Base series: https://lore.kernel.org/all/20261201094246.80197-1-ozgunkultekin@gmail.com/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

Tested with setxattr-driven attribute-tree node splits on a valid HFS+
volume; the attributes remain readable after remount.

The reproducer is attached to my reply in the v1 thread.

 fs/hfsplus/bnode.c      | 12 +++++++++++-
 fs/hfsplus/brec.c       | 43 ++++++++++++++++++++++++++++++++++-------
 fs/hfsplus/hfsplus_fs.h |  4 +++-
 3 files changed, 50 insertions(+), 9 deletions(-)

diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
index d91714e97b9b..97e570b10853 100644
--- a/fs/hfsplus/bnode.c
+++ b/fs/hfsplus/bnode.c
@@ -71,7 +71,7 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 	return data;
 }
 
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off, u16 rec,
 			u32 key_capacity)
 {
 	struct hfs_btree *tree;
@@ -90,6 +90,16 @@ void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
 		pr_err("hfsplus: Invalid key length: %u\n", key_len);
 		return;
 	}
+	if (tree->cnid == HFSPLUS_ATTR_CNID) {
+		u16 rec_off;
+		u16 rec_len = hfs_brec_lenoff(node, rec, &rec_off);
+
+		if (hfs_brec_len_invalid(node, rec_len) || rec_off != off ||
+		    !hfsplus_attr_key_valid(node, rec, off, key_len, rec_len)) {
+			memset(key, 0, key_capacity);
+			return;
+		}
+	}
 
 	hfs_bnode_read(node, key, off, key_len);
 }
diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index c56ca7a852b1..babbd51a9db6 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -18,6 +18,34 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd);
 static int hfs_brec_update_parent(struct hfs_find_data *fd);
 static int hfs_btree_inc_height(struct hfs_btree *);
 
+bool hfsplus_attr_key_valid(struct hfs_bnode *node, u16 rec, u32 key_off,
+			    u16 key_len, u16 rec_len)
+{
+	const u16 min_key_len =
+		offsetof(struct hfsplus_attr_key, key_name.unicode);
+	u16 name_len;
+
+	if (node->tree->cnid != HFSPLUS_ATTR_CNID)
+		return true;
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
@@ -62,10 +90,11 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec)
 
 		retval = hfs_bnode_read_u16(node, recoff) + 2;
 		if (retval > node->tree->max_key_len + 2) {
-			pr_err("keylen %d too large\n",
-				retval);
-			retval = U16_MAX;
+			pr_err("keylen %d too large\n", retval);
+			return U16_MAX;
 		}
+		if (!hfsplus_attr_key_valid(node, rec, recoff, retval, len))
+			return U16_MAX;
 	}
 	return retval;
 }
@@ -148,7 +177,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	 * at the start of the node and it is not the new node
 	 */
 	if (!rec && new_node != node) {
-		hfs_bnode_read_key(node, fd->search_key, data_off + size,
+		hfs_bnode_read_key(node, fd->search_key, data_off + size, 1,
 				   fd->key_capacity);
 		hfs_brec_update_parent(fd);
 	}
@@ -168,7 +197,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 
 		/* get index key */
 		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+				   HFS_BNODE_FIRST_REC_OFF, 0, fd->key_capacity);
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
 
 		hfs_bnode_put(new_node);
@@ -468,7 +497,7 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
 		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+				   HFS_BNODE_FIRST_REC_OFF, 0, fd->key_capacity);
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
@@ -481,7 +510,7 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 				goto out;
 			/* restore search_key */
 			hfs_bnode_read_key(node, fd->search_key,
-					   HFS_BNODE_FIRST_REC_OFF,
+					   HFS_BNODE_FIRST_REC_OFF, 0,
 					   fd->key_capacity);
 		}
 		new_node = NULL;
diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
index 43062f056f8c..963c664172ca 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -405,7 +405,7 @@ void hfs_bmap_free(struct hfs_bnode *node);
 void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
 u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off, u16 rec,
 			u32 key_capacity);
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data);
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

