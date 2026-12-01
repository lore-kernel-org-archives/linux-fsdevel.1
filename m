Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134719;
	b=tIQKbK05nQDgL1vqfo/CcFUUkvouIFUm5IVcX5gqzlcMtKajDnR6Yq7fwcofpRCNX1gf
	 a39/uBvY/RRS9BMYho0V6o+zkiHHj+GZs6MzP42mpGTuqUL4JryD8d+9+oNi8CGlDdvJJ
	 ieORCvEAiAtB0d6RoxNR/Vacj1LHuvkqqguCTAlqWJXfzEtCHd+rC//BfZdcTgf0nk3WQ
	 1PSwfTmgT4U/8D+gJzWGg0CCnf6Fe4KBLS+hB8zQMVt5RP/7JibgQC/Tph3vegNio9GCu
	 QsugyYMy75kt3kJIOgl6LYOxFgDsNZa2meJqKn9rP3/T58a0BW2CPDiZtba/2TdsN4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134719;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=RmI/bWy8h5D8pLFH1UNcxy6rx5GPPVpmrkPGH+bU2h4=;
	b=DTe8uwzTC5UjLG12zvp9aBJ1a4uqMDKv67ZnJLoEG4mkHc7fgDPENyYAeYNcfiAdKUGG
	 +zaKsOG0qAWAs2r8lEE2LRo9InleSlTcVR5z7HH5Lliu5C2DguVapP77ijtxt/bETJDKH
	 eK4sIMDagqaQybYjaYpHgZ9IYCDb7TrWAOXqU6iJxLwJEWeHtbXvwn64wbbzJXmynqF/k
	 7wdSUpsa4aqjLJCH3ogr2mUq1fF3ui2PJUN4HbTO4NEd49OChYNoG7vCAMq4ybKrrWVen
	 A/e1uahSgCr0Jzq8+475XCg8KniTV8PC9Gae1/uD6c9GMd0uRpWbg6Q8H/0AKqv6j7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k7zoaOMu;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6988B606A325;
	Tue,  1 Dec 2026 14:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6988B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k7zoaOMu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID; bh=RmI/bWy8h5D8pLF
	H1UNcxy6rx5GPPVpmrkPGH+bU2h4=; b=k7zoaOMuAr+Gi46IR16H1Q2npS+kTZt
	4xtQyJ7L791c1VA89i3N1qtfVmVfcHemZuinvGSdDIA7X2T7iheCa70d4FcoiD5s
	Nw3fqjObtFkc12KSHl/5jBuEn45dsoH0TkwHtfy8H5DV1uKhlBHUfntZA1S4BKcJ
	5ewdwiq/oaXw=
From: Shawn Shao <shawnq1@163.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] hfsplus: validate B-tree map chain at mount
In-Reply-To: <26bf2beb0e958385812405d43eed469333f31b94.camel@dubeyko.com>
References: <20261128082828.3075144-1-shawnq1@163.com>
	<26bf2beb0e958385812405d43eed469333f31b94.camel@dubeyko.com>
Date: Tue, 01 Dec 2026 14:18:15 -0000
Message-ID:
 <179613469562.187341.18363138064359075616.1796134695.6-1-shawnq1@163.com>
X-CM-TRANSID:PigvCgB3nS4n1w5rXnmRJQ--.9687S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw13XF4ruw43ur4fAw43Wrg_yoW5KFyfpF
	4fJayYkrnrtFn2gw1vvF4Fq34Fk3W0yFWjkrykurn3Zw18Jw1xtr10va45twsrArZ5Z345
	XF4Yqa15WrW7tFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3DGnUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QtebGsO1yujcgAA3A
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

Hello Slava,

Thanks for the review. I moved validation of the B-tree node map chain into
`hfs_btree_open()`, so it runs while the volume is being mounted. The check
bounds node indices by both the B-tree header's node count and the number of
complete nodes in the tree file, verifies the header/map node types, and
rejects out-of-range links and cycles.

If the map chain is malformed, the filesystem now emits a warning, recommends
`fsck.hfsplus`, and sets `SB_RDONLY` before returning the tree. The cycle
fixture completes mounting read-only instead of looping; the normal-map
control still mounts writable.

Tested on Linux 7.4-rc4, commit
7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046, tree
194227446ae61b4971eea1b7bed06856fe3cc477, with gcc 11.4.0 and QEMU 6.2.0.
The x86-64 bzImage build completed. The reproducer, kernel configuration,
patch, and fixed-kernel console logs are collected here:
https://gist.github.com/shaos26/9280cbfdae1690b6b20c86bfe0c8db8e

Changes in v2:
- Validate the B-tree map chain during mount.
- Force a read-only mount and recommend `fsck.hfsplus` on map corruption.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Thanks,
Shawn Shao

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
diff --git a/fs/hfsplus/btree.c b/fs/hfsplus/btree.c
index bd4dbdbc8f98c..54d22755707a2 100644
--- a/fs/hfsplus/btree.c
+++ b/fs/hfsplus/btree.c
@@ -211,6 +211,63 @@ static bool hfs_bmap_test_bit(struct hfs_bnode *node, u32 node_bit_idx)
 	return (byte & mask) != 0;
 }
 
+static int hfs_bmap_next_node(struct hfs_btree *tree, u32 index,
+			      u32 max_nodes, u32 *next)
+{
+	struct hfs_bnode *node;
+	int err = 0;
+
+	if (index >= max_nodes)
+		return -EIO;
+
+	node = hfs_bnode_find(tree, index);
+	if (IS_ERR(node))
+		return PTR_ERR(node);
+
+	if ((index == HFSPLUS_TREE_HEAD && node->type != HFS_NODE_HEADER) ||
+	    (index != HFSPLUS_TREE_HEAD && node->type != HFS_NODE_MAP)) {
+		err = -EIO;
+		goto out;
+	}
+
+	*next = node->next;
+	if (*next >= max_nodes && *next)
+		err = -EIO;
+out:
+	hfs_bnode_put(node);
+	return err;
+}
+
+static int hfs_bmap_check_map_chain(struct hfs_btree *tree)
+{
+	u32 max_nodes, slow = HFSPLUS_TREE_HEAD, fast = HFSPLUS_TREE_HEAD;
+	u32 steps;
+	int err;
+
+	max_nodes = min_t(u64, tree->node_count,
+			  tree->inode->i_size >> tree->node_size_shift);
+	if (!max_nodes || tree->node_count > max_nodes)
+		return -EIO;
+
+	for (steps = 0; steps < max_nodes; steps++) {
+		err = hfs_bmap_next_node(tree, slow, max_nodes, &slow);
+		if (err || !slow)
+			return err;
+
+		err = hfs_bmap_next_node(tree, fast, max_nodes, &fast);
+		if (err || !fast)
+			return err;
+		err = hfs_bmap_next_node(tree, fast, max_nodes, &fast);
+		if (err || !fast)
+			return err;
+
+		if (slow == fast)
+			return -EIO;
+	}
+
+	return -EIO;
+}
+
 
 /**
  * hfs_bmap_clear_bit - clear a bit in the b-tree map
@@ -274,6 +331,7 @@ struct hfs_btree *hfs_btree_open(struct super_block *sb, u32 id)
 	struct inode *inode;
 	struct page *page;
 	unsigned int size;
+	int err;
 
 	tree = kzalloc_obj(*tree);
 	if (!tree)
@@ -385,7 +443,12 @@ struct hfs_btree *hfs_btree_open(struct super_block *sb, u32 id)
 	if (IS_ERR(node))
 		goto free_inode;
 
-	if (!hfs_bmap_test_bit(node, 0)) {
+	err = hfs_bmap_check_map_chain(tree);
+	if (err == -ENOMEM) {
+		hfs_bnode_put(node);
+		goto free_inode;
+	}
+	if (err || !hfs_bmap_test_bit(node, 0)) {
 		pr_warn("(%s): %s (cnid 0x%x) map record invalid or bitmap corruption detected, forcing read-only.\n",
 				sb->s_id, hfs_btree_name(id), id);
 		pr_warn("Run fsck.hfsplus to repair.\n");

