Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072112;
	b=Y0v5B1eJ+jsj3fH5Fiu8ZbBE81SzRQOhzrcjLVaW5YUmo1v8SeLaM4jnz0RMMA8vFxK4
	 cNxirnQ0fq7fp+Sm9qYGXdCsxvm2zTxy33AQrGM4iWWZpH+PoSHlzigZeGSakhcLZs0YU
	 2PrNtbwCqD4VgT0N/DGGdMowQ9ou8lYIcJ7t/5XmqUyOZe/jMlQ7c/F2xtuLSAMKvlr+6
	 QwnfdzxQh93BkcB5XF3jAfcKyJvrJqKJ+4lErLcC6eVe1xHqVhc5fJIfBwV3RSvjA7dAQ
	 9JmF26CZniLbHvUYDwo6do2eRGjFcurmNRZNkAtlpvRzkjuPQykpKhT9g7G7f6F8SZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lQEHu6sFp/OwFtiqR9pHCNVAbel+tU4f6A+RJ9cdgW4=;
	b=Q8bEaKCOQ+qMnaLT68g5JPrhczlahrvIToUFy+z4wlNDZuy5G0RaIf7BaDzQlYpV8kAh
	 hE5uZ/rSH3nfsfCbxoxdfR+kUdK6Ywzk9LOYZpur6CJOU/f2QsGN0rj+tFKEf84n5l1UO
	 YAyZHETIx62L15V1T1UKBKqyimnndQAxhvftfH8CPKjikOKoXVKpHMh/Y3Pd1KMhTmISH
	 mz5aFisX2+7m2leH6ad0bVi5jyPRMgMpnAKPa76LasQsuMnWHXV4iZJeHqz2zN9Wl3Kw0
	 sbANIpdKQih6XkoQ7pVVCpWiMOrT4JBA0QwNrCZnokWaRFb3PR6qGL4pJ8Et+80J9kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJi3TaAs;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981B9606A330
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 10:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981B9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJi3TaAs
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9410145e9.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 02:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072110; x=1797676910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQEHu6sFp/OwFtiqR9pHCNVAbel+tU4f6A+RJ9cdgW4=;
        b=SJi3TaAsdhJeuQ/pHwRNqsUwcw9rMiLU3NRM8J5rTpIV0xFDYzISut5383NBx1KyoE
         BqMca2ekqqaNumA5kKDWAUsLQSy4UYnkadZ8ijiuTopP77vfHxHVdgZMl1MLKMjGToY7
         7SdxrFrPnkXILVURLaswF++mn+jGDzLFfMlKL3CKedKF1jGcrC69NiY8iyuvn7I+u2AF
         7PI3f+oobqyBklE8Xm4stLzZSmH5D2Dq254bQukZlyg4IAAe8t1uAxPUaW7+S5jIjkcT
         aH2EFKmy1ziLR78if2WIf3u26RhPxda4tptM19VPSFgCRBeoxvWi8jCgf1PVCmL1qzKF
         8oMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072110; x=1797676910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQEHu6sFp/OwFtiqR9pHCNVAbel+tU4f6A+RJ9cdgW4=;
        b=0mF07/zInFA9F+uFY7jAh0LKDgSDGCPxIiuc1sG/iB1qd3w4+rqWGxDKwHHsS1cbPi
         sBMWjPIjXi/8Mc5TTxJraYif9Zvcr1gUOSlRu5WNpKy6biXXslioxyGNKSBjjdXBGEgd
         BUEIQG5cKgxOodzN7J+80FTkapTveqeApxtKBLwnnDzaN8pU1fEj2Qc0fzYqT6SA8cqC
         ZOuCXEKixtFm15T6ZvfmQ66uEsE5gDZU3GQc227m+WEXmLSir/0gFo2TuG1LsBztUshu
         S0J3JD7HqSochsk85Q4FrYJ6qy43hPqWcsxcyyyV9U164Q68soB9W4IKnOwGYdSQ/11+
         bH/w==
X-Gm-Message-State: APuU4Z8IlZeOHIhw2Txc8DwAXm+TNahO1sY/SzsmUyh465cxfuN+W4sZ
	MQhvQIbJOX/Df41uliSb5loAABTTz7/h/b9Wgfk1x4hsP3j/IzqHajKb
X-Gm-Gg: AZFdTZeyxSfiuGfF+xpElCWckiw6MZJrzSdRDCh8VgZpH0UItBWuP2bQsndV7S7+M3E
	TQqAx8MS3q9FQXTfpfBOYz8rUANAbvP5vrsQURFY6J4X1LmPt5GzdfHJQDITNP+NTWXqGVT0y39
	+e8mxrFtXKEGM4I8hysyLmO+sXSjQ+CKE6vtAL5L0JD8ws3w4xwddA5GuK6VUuo0ImVq30kaBnI
	734AtXFYa0q9B/aZKS/0FE6f8aIa6u5PjI++psO5g6aeChpPSCM1uApeKv04pHgvJEcVJpVQxby
	EXRBLhepWCldpJlAAENuPA4ja2Rrs7Tn3ic5Pzdw7aevWgab+8LBbiqORB9eOgul3rFY9R0SSoE
	U+VSSsClIanmrTj+Zdw/9jFrIiJk6wW3et5Z2Zclvhv0Cd/vB4l9zBMp2yxnxN8z8dU/3c/YXr4
	VuTBcVr682i43Optd7wjTBfumlofRfftk9FEad0/yaxI2KELh9umypwh/HGi2QndXNliPSCxnMn
	iLRA74fFIJ6dLHGSdMAmrv0gIAZ5KnItp9pd+mupW315Om9C2pyv8hm2tbfeHmuvewTiMnl8DRv
	62zTg62cqIn1bialQN5Cxq4rWYVaiyQdDo58PFVyTuZBhYjh5QXZt/eH0OQiDYF0DB0gdPC0joe
	wtkcLM43y8fGdOrL7gct4MtRv0g7uy5EFnKB3MfUZpzFFsntoyaeNc8S0bxfEhFg/
X-Received: by 2002:a05:600c:614:b0:4bb:60b3:7ea9 with SMTP id 5b1f17b1804b1-4bc31841591mr31713495e9.0.1797072109874;
        Sat, 12 Dec 2026 02:41:49 -0800 (PST)
Received: from localhost ([212.253.221.142])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee123sm11426140f8f.4.2026.12.12.02.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:41:49 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	yangguikun19@qq.com,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kovalev@altlinux.org,
	brauner@kernel.org,
	cengiz.can@canonical.com,
	Ozgun Kultekin <ozgunkultekin@gmail.com>
Subject: [PATCH v6 3/4] hfs/hfsplus: name the node descriptor size and the first record offset
Date: Sat, 12 Dec 2026 13:41:36 +0300
Message-ID: <20261212104137.78568-4-ozgunkultekin@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212104137.78568-1-ozgunkultekin@gmail.com>
References: <20261127045416.1160-1-ozgunkultekin@gmail.com>
 <20261212104137.78568-1-ozgunkultekin@gmail.com>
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

Both drivers spell the size of struct hfs_bnode_desc, which is also the
offset of record 0 in a node, in several ways: the literal 14 in brec.c
and btree.c, a local node_desc_size in hfs_bnode_split() of both
drivers, local desc_size variables in hfsplus_fs.h, and
sizeof(struct hfs_bnode_desc) in bnode.c, btree.c and hfsplus/xattr.c.

Add two names next to the structure: HFS_BNODE_DESC_SIZE for the size
and HFS_BNODE_FIRST_REC_OFF for the offset of record 0, and use them
everywhere. In hfs_btree_inc_height() keep the offset of the child
pointer in a local variable and write its length as sizeof(cnid)
instead of 4. Align the conditions next to the changed lines.

No functional change.

Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 fs/hfs/bnode.c             |  2 +-
 fs/hfs/brec.c              | 47 ++++++++++++++++++--------------
 fs/hfs/btree.c             |  9 ++++---
 fs/hfsplus/bnode.c         |  2 +-
 fs/hfsplus/brec.c          | 55 +++++++++++++++++++++-----------------
 fs/hfsplus/btree.c         |  9 ++++---
 fs/hfsplus/hfsplus_fs.h    |  8 +++---
 fs/hfsplus/xattr.c         |  8 +++---
 include/linux/hfs_common.h |  6 +++++
 9 files changed, 83 insertions(+), 63 deletions(-)

diff --git a/fs/hfs/bnode.c b/fs/hfs/bnode.c
index f2781afea7..f976e4092a 100644
--- a/fs/hfs/bnode.c
+++ b/fs/hfs/bnode.c
@@ -429,7 +429,7 @@ struct hfs_bnode *hfs_bnode_find(struct hfs_btree *tree, u32 num)
 
 	rec_off = tree->node_size - 2;
 	off = hfs_bnode_read_u16(node, rec_off);
-	if (off != sizeof(struct hfs_bnode_desc))
+	if (off != HFS_BNODE_FIRST_REC_OFF)
 		goto node_error;
 	for (i = 1; i <= node->num_recs; off = next_off, i++) {
 		rec_off -= 2;
diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index 15520b2b15..d6ba3722ec 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -157,8 +157,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key, 14,
-				   fd->key_capacity);
+		hfs_bnode_read_key(new_node, fd->search_key,
+				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
 		__hfs_brec_find(fd->bnode, fd);
 
 		hfs_bnode_put(new_node);
@@ -257,7 +257,6 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 	int num_recs, new_rec_off, new_off, old_rec_off;
 	int data_start, data_end, size;
 	size_t rec_off_tbl_size;
-	size_t node_desc_size = sizeof(struct hfs_bnode_desc);
 	size_t rec_size = sizeof(__be16);
 
 	tree = fd->tree;
@@ -287,7 +286,7 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 
 	rec_off_tbl_size = node->num_recs * rec_size;
 	size = tree->node_size / 2;
-	size -= node_desc_size;
+	size -= HFS_BNODE_DESC_SIZE;
 	size -= rec_off_tbl_size;
 	old_rec_off = tree->node_size - (2 * rec_size);
 
@@ -319,14 +318,14 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 		hfs_bnode_get(new_node);
 		fd->bnode = new_node;
 		fd->record -= num_recs;
-		fd->keyoffset -= data_start - node_desc_size;
-		fd->entryoffset -= data_start - node_desc_size;
+		fd->keyoffset -= data_start - HFS_BNODE_FIRST_REC_OFF;
+		fd->entryoffset -= data_start - HFS_BNODE_FIRST_REC_OFF;
 	}
 	new_node->num_recs = node->num_recs - num_recs;
 	node->num_recs = num_recs;
 
 	new_rec_off = tree->node_size - rec_size;
-	new_off = node_desc_size;
+	new_off = HFS_BNODE_FIRST_REC_OFF;
 	size = data_start - new_off;
 	num_recs = new_node->num_recs;
 	data_end = data_start;
@@ -339,8 +338,8 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 		num_recs--;
 	}
 	hfs_bnode_write_u16(new_node, new_rec_off, new_off);
-	hfs_bnode_copy(new_node, node_desc_size,
-			node, data_start, data_end - data_start);
+	hfs_bnode_copy(new_node, HFS_BNODE_FIRST_REC_OFF,
+		       node, data_start, data_end - data_start);
 
 	/* update new bnode header */
 	node_desc.next = cpu_to_be32(new_node->next);
@@ -404,7 +403,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 
 	/* size difference between old and new key */
 	if (tree->attributes & HFS_TREE_VARIDXKEYS)
-		newkeylen = (hfs_bnode_read_u8(node, 14) | 1) + 1;
+		newkeylen =
+			(hfs_bnode_read_u8(node, HFS_BNODE_FIRST_REC_OFF) | 1) + 1;
 	else
 		fd->keylength = newkeylen = tree->max_key_len + 1;
 	hfs_dbg("rec %d, keylength %d, newkeylen %d\n",
@@ -443,7 +443,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 	hfs_bnode_move(parent, start_off + diff, start_off,
 		       end_off - start_off);
 skip:
-	hfs_bnode_copy(parent, fd->keyoffset, node, 14, newkeylen);
+	hfs_bnode_copy(parent, fd->keyoffset, node, HFS_BNODE_FIRST_REC_OFF,
+		       newkeylen);
 	if (!(tree->attributes & HFS_TREE_VARIDXKEYS))
 		hfs_bnode_write_u8(parent, fd->keyoffset, newkeylen - 1);
 	hfs_bnode_dump(parent);
@@ -460,8 +461,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key, 14,
-				   fd->key_capacity);
+		hfs_bnode_read_key(new_node, fd->search_key,
+				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd);
@@ -473,7 +474,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key, 14,
+			hfs_bnode_read_key(node, fd->search_key,
+					   HFS_BNODE_FIRST_REC_OFF,
 					   fd->key_capacity);
 		}
 		new_node = NULL;
@@ -491,6 +493,7 @@ static int hfs_btree_inc_height(struct hfs_btree *tree)
 	struct hfs_bnode *node, *new_node;
 	struct hfs_bnode_desc node_desc;
 	int key_size, rec;
+	u32 cnid_off;
 	__be32 cnid;
 
 	node = NULL;
@@ -528,28 +531,32 @@ static int hfs_btree_inc_height(struct hfs_btree *tree)
 	hfs_bnode_write(new_node, &node_desc, 0, sizeof(node_desc));
 
 	rec = tree->node_size - 2;
-	hfs_bnode_write_u16(new_node, rec, 14);
+	hfs_bnode_write_u16(new_node, rec, HFS_BNODE_FIRST_REC_OFF);
 
 	if (node) {
 		/* insert old root idx into new root */
 		node->parent = tree->root;
 		if (node->type == HFS_NODE_LEAF ||
 		    tree->attributes & HFS_TREE_VARIDXKEYS)
-			key_size = hfs_bnode_read_u8(node, 14) + 1;
+			key_size =
+				hfs_bnode_read_u8(node, HFS_BNODE_FIRST_REC_OFF) + 1;
 		else
 			key_size = tree->max_key_len + 1;
-		hfs_bnode_copy(new_node, 14, node, 14, key_size);
+		hfs_bnode_copy(new_node, HFS_BNODE_FIRST_REC_OFF,
+			       node, HFS_BNODE_FIRST_REC_OFF, key_size);
 
 		if (!(tree->attributes & HFS_TREE_VARIDXKEYS)) {
 			key_size = tree->max_key_len + 1;
-			hfs_bnode_write_u8(new_node, 14, tree->max_key_len);
+			hfs_bnode_write_u8(new_node, HFS_BNODE_FIRST_REC_OFF,
+					   tree->max_key_len);
 		}
 		key_size = (key_size + 1) & -2;
 		cnid = cpu_to_be32(node->this);
-		hfs_bnode_write(new_node, &cnid, 14 + key_size, 4);
+		cnid_off = HFS_BNODE_FIRST_REC_OFF + key_size;
+		hfs_bnode_write(new_node, &cnid, cnid_off, sizeof(cnid));
 
 		rec -= 2;
-		hfs_bnode_write_u16(new_node, rec, 14 + key_size + 4);
+		hfs_bnode_write_u16(new_node, rec, cnid_off + sizeof(cnid));
 
 		hfs_bnode_put(node);
 	}
diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
index f070384031..c3cd94f219 100644
--- a/fs/hfs/btree.c
+++ b/fs/hfs/btree.c
@@ -216,7 +216,7 @@ struct hfs_btree *hfs_btree_open(struct super_block *sb, u32 id, btree_keycmp ke
 
 	/* Load the header */
 	head = (struct hfs_btree_header_rec *)(kmap_local_folio(folio, 0) +
-					       sizeof(struct hfs_bnode_desc));
+					       HFS_BNODE_FIRST_REC_OFF);
 	tree->root = be32_to_cpu(head->root);
 	tree->leaf_count = be32_to_cpu(head->leaf_count);
 	tree->leaf_head = be32_to_cpu(head->leaf_head);
@@ -312,7 +312,7 @@ void hfs_btree_write(struct hfs_btree *tree)
 	/* Load the header */
 	page = node->page[0];
 	head = (struct hfs_btree_header_rec *)(kmap_local_page(page) +
-					       sizeof(struct hfs_bnode_desc));
+					       HFS_BNODE_FIRST_REC_OFF);
 
 	head->root = cpu_to_be32(tree->root);
 	head->leaf_count = cpu_to_be32(tree->leaf_count);
@@ -356,8 +356,9 @@ static struct hfs_bnode *hfs_bmap_new_bmap(struct hfs_bnode *prev, u32 idx)
 	desc.num_recs = cpu_to_be16(1);
 	desc.reserved = 0;
 	hfs_bnode_write(node, &desc, 0, sizeof(desc));
-	hfs_bnode_write_u16(node, 14, 0x8000);
-	hfs_bnode_write_u16(node, tree->node_size - 2, 14);
+	hfs_bnode_write_u16(node, HFS_BNODE_FIRST_REC_OFF, 0x8000);
+	hfs_bnode_write_u16(node, tree->node_size - 2,
+			    HFS_BNODE_FIRST_REC_OFF);
 	hfs_bnode_write_u16(node, tree->node_size - 4, tree->node_size - 6);
 
 	return node;
diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
index 144348bdbf..d91714e97b 100644
--- a/fs/hfsplus/bnode.c
+++ b/fs/hfsplus/bnode.c
@@ -592,7 +592,7 @@ struct hfs_bnode *hfs_bnode_find(struct hfs_btree *tree, u32 num)
 
 	rec_off = tree->node_size - 2;
 	off = hfs_bnode_read_u16(node, rec_off);
-	if (off != sizeof(struct hfs_bnode_desc))
+	if (off != HFS_BNODE_FIRST_REC_OFF)
 		goto node_error;
 	for (i = 1; i <= node->num_recs; off = next_off, i++) {
 		rec_off -= 2;
diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index c9fb6873ac..c56ca7a852 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -167,8 +167,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key, 14,
-				   fd->key_capacity);
+		hfs_bnode_read_key(new_node, fd->search_key,
+				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
 
 		hfs_bnode_put(new_node);
@@ -260,7 +260,6 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 	int num_recs, new_rec_off, new_off, old_rec_off;
 	int data_start, data_end, size;
 	size_t rec_off_tbl_size;
-	size_t node_desc_size = sizeof(struct hfs_bnode_desc);
 	size_t rec_size = sizeof(__be16);
 
 	tree = fd->tree;
@@ -290,7 +289,7 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 
 	rec_off_tbl_size = node->num_recs * rec_size;
 	size = tree->node_size / 2;
-	size -= node_desc_size;
+	size -= HFS_BNODE_DESC_SIZE;
 	size -= rec_off_tbl_size;
 	old_rec_off = tree->node_size - (2 * rec_size);
 
@@ -322,14 +321,14 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 		hfs_bnode_get(new_node);
 		fd->bnode = new_node;
 		fd->record -= num_recs;
-		fd->keyoffset -= data_start - node_desc_size;
-		fd->entryoffset -= data_start - node_desc_size;
+		fd->keyoffset -= data_start - HFS_BNODE_FIRST_REC_OFF;
+		fd->entryoffset -= data_start - HFS_BNODE_FIRST_REC_OFF;
 	}
 	new_node->num_recs = node->num_recs - num_recs;
 	node->num_recs = num_recs;
 
 	new_rec_off = tree->node_size - rec_size;
-	new_off = node_desc_size;
+	new_off = HFS_BNODE_FIRST_REC_OFF;
 	size = data_start - new_off;
 	num_recs = new_node->num_recs;
 	data_end = data_start;
@@ -342,8 +341,8 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 		num_recs--;
 	}
 	hfs_bnode_write_u16(new_node, new_rec_off, new_off);
-	hfs_bnode_copy(new_node, node_desc_size,
-			node, data_start, data_end - data_start);
+	hfs_bnode_copy(new_node, HFS_BNODE_FIRST_REC_OFF,
+		       node, data_start, data_end - data_start);
 
 	/* update new bnode header */
 	node_desc.next = cpu_to_be32(new_node->next);
@@ -410,8 +409,9 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 
 	/* size difference between old and new key */
 	if ((tree->attributes & HFS_TREE_VARIDXKEYS) ||
-				(tree->cnid == HFSPLUS_ATTR_CNID))
-		newkeylen = hfs_bnode_read_u16(node, 14) + 2;
+	    (tree->cnid == HFSPLUS_ATTR_CNID))
+		newkeylen =
+			hfs_bnode_read_u16(node, HFS_BNODE_FIRST_REC_OFF) + 2;
 	else
 		fd->keylength = newkeylen = tree->max_key_len + 2;
 	hfs_dbg("rec %d, keylength %d, newkeylen %d\n",
@@ -451,7 +451,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 	hfs_bnode_move(parent, start_off + diff, start_off,
 		       end_off - start_off);
 skip:
-	hfs_bnode_copy(parent, fd->keyoffset, node, 14, newkeylen);
+	hfs_bnode_copy(parent, fd->keyoffset, node, HFS_BNODE_FIRST_REC_OFF,
+		       newkeylen);
 	hfs_bnode_dump(parent);
 
 	hfs_bnode_put(node);
@@ -466,8 +467,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key, 14,
-				   fd->key_capacity);
+		hfs_bnode_read_key(new_node, fd->search_key,
+				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
@@ -479,7 +480,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key, 14,
+			hfs_bnode_read_key(node, fd->search_key,
+					   HFS_BNODE_FIRST_REC_OFF,
 					   fd->key_capacity);
 		}
 		new_node = NULL;
@@ -497,6 +499,7 @@ static int hfs_btree_inc_height(struct hfs_btree *tree)
 	struct hfs_bnode *node, *new_node;
 	struct hfs_bnode_desc node_desc;
 	int key_size, rec;
+	u32 cnid_off;
 	__be32 cnid;
 
 	node = NULL;
@@ -534,29 +537,33 @@ static int hfs_btree_inc_height(struct hfs_btree *tree)
 	hfs_bnode_write(new_node, &node_desc, 0, sizeof(node_desc));
 
 	rec = tree->node_size - 2;
-	hfs_bnode_write_u16(new_node, rec, 14);
+	hfs_bnode_write_u16(new_node, rec, HFS_BNODE_FIRST_REC_OFF);
 
 	if (node) {
 		/* insert old root idx into new root */
 		node->parent = tree->root;
 		if (node->type == HFS_NODE_LEAF ||
-				tree->attributes & HFS_TREE_VARIDXKEYS ||
-				tree->cnid == HFSPLUS_ATTR_CNID)
-			key_size = hfs_bnode_read_u16(node, 14) + 2;
+		    tree->attributes & HFS_TREE_VARIDXKEYS ||
+		    tree->cnid == HFSPLUS_ATTR_CNID)
+			key_size =
+				hfs_bnode_read_u16(node, HFS_BNODE_FIRST_REC_OFF) + 2;
 		else
 			key_size = tree->max_key_len + 2;
-		hfs_bnode_copy(new_node, 14, node, 14, key_size);
+		hfs_bnode_copy(new_node, HFS_BNODE_FIRST_REC_OFF,
+			       node, HFS_BNODE_FIRST_REC_OFF, key_size);
 
 		if (!(tree->attributes & HFS_TREE_VARIDXKEYS) &&
-				(tree->cnid != HFSPLUS_ATTR_CNID)) {
+		    (tree->cnid != HFSPLUS_ATTR_CNID)) {
 			key_size = tree->max_key_len + 2;
-			hfs_bnode_write_u16(new_node, 14, tree->max_key_len);
+			hfs_bnode_write_u16(new_node, HFS_BNODE_FIRST_REC_OFF,
+					    tree->max_key_len);
 		}
 		cnid = cpu_to_be32(node->this);
-		hfs_bnode_write(new_node, &cnid, 14 + key_size, 4);
+		cnid_off = HFS_BNODE_FIRST_REC_OFF + key_size;
+		hfs_bnode_write(new_node, &cnid, cnid_off, sizeof(cnid));
 
 		rec -= 2;
-		hfs_bnode_write_u16(new_node, rec, 14 + key_size + 4);
+		hfs_bnode_write_u16(new_node, rec, cnid_off + sizeof(cnid));
 
 		hfs_bnode_put(node);
 	}
diff --git a/fs/hfsplus/btree.c b/fs/hfsplus/btree.c
index 0a9b32d5c5..c42f655e71 100644
--- a/fs/hfsplus/btree.c
+++ b/fs/hfsplus/btree.c
@@ -322,7 +322,7 @@ struct hfs_btree *hfs_btree_open(struct super_block *sb, u32 id)
 
 	/* Load the header */
 	head = (struct hfs_btree_header_rec *)(kmap_local_page(page) +
-		sizeof(struct hfs_bnode_desc));
+		HFS_BNODE_FIRST_REC_OFF);
 	tree->root = be32_to_cpu(head->root);
 	tree->leaf_count = be32_to_cpu(head->leaf_count);
 	tree->leaf_head = be32_to_cpu(head->leaf_head);
@@ -454,7 +454,7 @@ int hfs_btree_write(struct hfs_btree *tree)
 	/* Load the header */
 	page = node->page[0];
 	head = (struct hfs_btree_header_rec *)(kmap_local_page(page) +
-		sizeof(struct hfs_bnode_desc));
+		HFS_BNODE_FIRST_REC_OFF);
 
 	head->root = cpu_to_be32(tree->root);
 	head->leaf_count = cpu_to_be32(tree->leaf_count);
@@ -497,8 +497,9 @@ static struct hfs_bnode *hfs_bmap_new_bmap(struct hfs_bnode *prev, u32 idx)
 	desc.num_recs = cpu_to_be16(1);
 	desc.reserved = 0;
 	hfs_bnode_write(node, &desc, 0, sizeof(desc));
-	hfs_bnode_write_u16(node, 14, 0x8000);
-	hfs_bnode_write_u16(node, tree->node_size - 2, 14);
+	hfs_bnode_write_u16(node, HFS_BNODE_FIRST_REC_OFF, 0x8000);
+	hfs_bnode_write_u16(node, tree->node_size - 2,
+			    HFS_BNODE_FIRST_REC_OFF);
 	hfs_bnode_write_u16(node, tree->node_size - 4, tree->node_size - 6);
 
 	return node;
diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
index 3d33f2df0b..43062f056f 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -659,16 +659,15 @@ bool hfs_bnode_num_recs_invalid(struct hfs_bnode *node)
 	u32 table_size;
 	u32 area_size;
 	u32 rec_size = sizeof(__be16);
-	u32 desc_size = sizeof(struct hfs_bnode_desc);
 
 	if (!node || !node->tree)
 		return true;
 
 	node_size = node->tree->node_size;
-	if (node_size < desc_size)
+	if (node_size < HFS_BNODE_DESC_SIZE)
 		return true;
 
-	area_size = node_size - desc_size;
+	area_size = node_size - HFS_BNODE_DESC_SIZE;
 	table_size = ((u32)node->num_recs + 1) * rec_size;
 
 	return table_size > area_size;
@@ -691,12 +690,11 @@ bool hfs_brec_offsets_invalid(struct hfs_bnode *node, u16 off, u16 next_off)
 	u32 table_size;
 	u32 table_start;
 	u32 rec_size = sizeof(__be16);
-	u32 desc_size = sizeof(struct hfs_bnode_desc);
 
 	if (!node || !node->tree)
 		return true;
 
-	if (off < desc_size || (off & 1))
+	if (off < HFS_BNODE_FIRST_REC_OFF || (off & 1))
 		return true;
 
 	if (next_off <= off ||
diff --git a/fs/hfsplus/xattr.c b/fs/hfsplus/xattr.c
index 3aeca4d177..37e04fa253 100644
--- a/fs/hfsplus/xattr.c
+++ b/fs/hfsplus/xattr.c
@@ -80,7 +80,7 @@ static u32 hfsplus_init_header_node(struct inode *attr_file,
 	desc = (struct hfs_bnode_desc *)buf;
 	desc->type = HFS_NODE_HEADER;
 	desc->num_recs = cpu_to_be16(HFSPLUS_BTREE_HDR_NODE_RECS_COUNT);
-	offset = sizeof(struct hfs_bnode_desc);
+	offset = HFS_BNODE_FIRST_REC_OFF;
 	*--rec_offsets = cpu_to_be16(offset);
 
 	head = (struct hfs_btree_header_rec *)(buf + offset);
@@ -102,8 +102,8 @@ static u32 hfsplus_init_header_node(struct inode *attr_file,
 		u32 map_node_bits;
 
 		desc->next = cpu_to_be32(be32_to_cpu(head->leaf_tail) + 1);
-		map_node_bits = 8 * (node_size - sizeof(struct hfs_bnode_desc) -
-					(2 * sizeof(u16)) - 2);
+		map_node_bits = (node_size - HFS_BNODE_DESC_SIZE -
+				 (sizeof(u16) * 2) - 2) * 8;
 		map_nodes = (be32_to_cpu(head->node_count) -
 				hdr_node_map_rec_bits +
 				(map_node_bits - 1)) / map_node_bits;
@@ -163,7 +163,7 @@ static void hfsplus_init_map_node(u8 *buf, u16 node_size, u32 next_node)
 	rec_offsets = (__be16 *)(buf + node_size);
 
 	/* record #1 */
-	offset = sizeof(struct hfs_bnode_desc);
+	offset = HFS_BNODE_FIRST_REC_OFF;
 	*--rec_offsets = cpu_to_be16(offset);
 
 	/* record #2 */
diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
index eb119a1c56..10324627f9 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -495,6 +495,12 @@ struct hfs_bnode_desc {
 	u16 reserved;
 } __packed;
 
+/* Size of the node descriptor at the start of every node */
+#define HFS_BNODE_DESC_SIZE	sizeof(struct hfs_bnode_desc)
+
+/* Offset of record 0, which follows the node descriptor */
+#define HFS_BNODE_FIRST_REC_OFF	HFS_BNODE_DESC_SIZE
+
 /* HFS/HFS+ BTree node types */
 #define HFS_NODE_INDEX	0x00	/* An internal (index) node */
 #define HFS_NODE_HEADER	0x01	/* The tree header node (node 0) */
-- 
2.39.5

