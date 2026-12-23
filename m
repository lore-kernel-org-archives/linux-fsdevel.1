Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020106;
	b=N3NtPwHecbQG1XAJNDIrxaZs6OqDQxe+N04yI4aaGQGH3lQqe18uVLmbWJcv/q7ZWYAe
	 OGwuf1Fcbtgb4nmaD3rWk7pwvMjtDlUd+JxQkmDRvQfnn/NGS9Y7aI6WER0q/3/q3Xndv
	 Ah0KAYjPpl6xTbGc+4r8EcFEq2TWX/z8L6eGtluwNNXUeQ6JQT3erVMC4neZE0NI4FEIa
	 w2g6aFpRDoTD0VqJG1G3fLxBfgSxCpcVcuq4Us0orwJ9F6FsQ7fSm4eIY08288rqoF8MP
	 7igNffBVsqspmv0EwVJxt+DWPgMn1eVQXQfcAgzKLu2FJeRBwKpMu4VDO2UWwD6CkIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020106;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ix4UOIRBKUwk2J2hyrjoX9nGE5hYRPzu1hJwa3omvYc=;
	b=GNkJf0C5MGhaFlLF4EwIfTwxawa7a2xoO+F8SHTDOSfXAtSk4Gbbuu6PwiilGEpn2L/7
	 J1zCHKEQAESe23/YW23i9qvqkN6xl9xoQPTNj71loMz5IdSz5jgGeoVnAb6+L6LZh/ANw
	 d7JcO2CO541jyDzUMNTSrNG3YjEsMGD9i/8Kk72tdvzKl2WMjyDvjWIgXlxQpuN/5+S9P
	 J4cbaTOrdY6AhzmK33qITDg2o9w5m/gLESd5BPS8tA82vHJ+0zOEZdNVSfvoswRIqI/bL
	 zWiG2pQiTPFduO5WTldImffHHSBq7GNXs+NbD5Uzy1QznMG3+JV5BQtvVhCnrRESd7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FE9606A699
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 10:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FE9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: d67e53b2feb711f19a56ed5b684f684d-20261223
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:aa6719b1-851f-4be8-87c9-13906f3be21e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:9dc7fc52d8c7e0ee84dfaf6ee225868a,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d67e53b2feb711f19a56ed5b684f684d-20261223
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2009546338; Wed, 23 Dec 2026 18:01:35 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH 2/2] ntfs: retry a metadata folio read that crossed a release
Date: Wed, 23 Dec 2026 18:01:26 +0800
Message-Id: <20261223100126.2087574-3-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223100126.2087574-1-zenghongling@kylinos.cn>
References: <20261223100126.2087574-1-zenghongling@kylinos.cn>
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

ntfs_read_metadata_folio() maps the clusters of an attribute and submits
the bio with only the runlist lock held, so a release that runs in
between leaves the folio in the cache filled from clusters that have
been handed to someone else. The folio stays uptodate, and a later read
of the same offset hits the cache instead of the disk.

Check the volume release count around the read and retry when it moved,
the same count the writeback side uses. The retries are bounded so that
a stream of releases cannot loop forever; past the bound the read fails
rather than return a folio whose contents came from released clusters.
ntfs_attr_readall() and the index reads of ntfs_ib_read() reach this
path.

The check covers a read that crosses a release. A folio cached before
one is still served from the cache, and dropping those would mean
storing the count per folio.

A folio that another thread has finished reading is checked the same
way, since this one cannot tell whose read filled it.
ntfs_read_device_folio() serves the block device mapping, whose owner is
not an ntfs inode, so it takes the count from the super block.

Fixes: 136760737a76 ("ntfs: don't let a fatal signal interrupt metadata reads")
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/aops.c    | 71 +++++++++++++++++++++++++++++++++++++----------
 fs/ntfs/bdev-io.c |  3 +-
 fs/ntfs/ntfs.h    |  3 ++
 3 files changed, 61 insertions(+), 16 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index d0d1a8402bc4..0e4f7b199ab4 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -305,21 +305,13 @@ static int ntfs_swap_activate(struct swap_info_struct *sis,
 			ntfs_read_iomap_next);
 }
 
-/**
- * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
- * @mapping:	address space of the metadata inode or block device
- * @index:	page cache index to read
- *
- * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
- * so a fatal signal cannot fail a metadata read in the middle of an update.
- * The caller must not hold the lock of the folio at @index.
- *
- * Return: the uptodate folio with a reference held, or an ERR_PTR().
- */
-struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
-				       pgoff_t index)
+static struct folio *__ntfs_read_metadata_folio(struct address_space *mapping,
+						pgoff_t index,
+						struct ntfs_volume *vol)
 {
 	struct folio *folio;
+	int retry = 0;
+	u64 seq;
 	int err;
 
 	folio = filemap_get_folio(mapping, index);
@@ -329,13 +321,14 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
 		folio_put(folio);
 	}
 repeat:
+	seq = atomic64_read(&vol->cluster_release_seq);
 	folio = __filemap_get_folio(mapping, index, FGP_LOCK | FGP_CREAT,
 				    mapping_gfp_mask(mapping));
 	if (IS_ERR(folio))
 		return folio;
 	/* $MFT updates clear uptodate under the folio lock, so check it locked. */
 	if (folio_test_uptodate(folio))
-		goto unlock;
+		goto stale_check;
 
 	/* ->read_folio() unlocks the folio when the read completes. */
 	err = mapping->a_ops->read_folio(NULL, folio);
@@ -357,13 +350,61 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
 		folio_put(folio);
 		return ERR_PTR(-EIO);
 	}
-unlock:
+stale_check:
+	/* The clusters behind this read may have been released meanwhile. */
+	if (atomic64_read(&vol->cluster_release_seq) != seq) {
+		folio_unlock(folio);
+		folio_put(folio);
+		if (++retry > 8)
+			return ERR_PTR(-EAGAIN);
+		invalidate_mapping_pages(mapping, index, index);
+		cond_resched();
+		goto repeat;
+	}
 	folio_unlock(folio);
 out:
 	folio_mark_accessed(folio);
 	return folio;
 }
 
+/**
+ * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
+ * @mapping:	address space of the metadata inode
+ * @index:	page cache index to read
+ *
+ * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
+ * so a fatal signal cannot fail a metadata read in the middle of an update.
+ * The caller must not hold the lock of the folio at @index.  A folio whose
+ * read crossed a cluster release is dropped and read again, because the
+ * clusters it came from may belong to someone else by then.
+ *
+ * Return: the uptodate folio with a reference held, or an ERR_PTR().
+ */
+struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
+				       pgoff_t index)
+{
+	return __ntfs_read_metadata_folio(mapping, index,
+					  NTFS_I(mapping->host)->vol);
+}
+
+/**
+ * ntfs_read_device_folio - read a metadata folio of the block device
+ * @sb:		pointer to the ntfs super block
+ * @mapping:	address space of the block device
+ * @index:	page cache index to read
+ *
+ * The block device mapping has no ntfs_inode of its own, so it takes the
+ * release count from @sb instead of from the owner of @mapping.
+ *
+ * Return: the uptodate folio with a reference held, or an ERR_PTR().
+ */
+struct folio *ntfs_read_device_folio(struct super_block *sb,
+				     struct address_space *mapping,
+				     pgoff_t index)
+{
+	return __ntfs_read_metadata_folio(mapping, index, NTFS_SB(sb));
+}
+
 const struct address_space_operations ntfs_aops = {
 	.read_folio		= ntfs_read_folio,
 	.readahead		= ntfs_readahead,
diff --git a/fs/ntfs/bdev-io.c b/fs/ntfs/bdev-io.c
index afb1d1df37e0..9b561eaca620 100644
--- a/fs/ntfs/bdev-io.c
+++ b/fs/ntfs/bdev-io.c
@@ -99,7 +99,8 @@ int ntfs_bdev_write(struct super_block *sb, void *buf, loff_t start, size_t size
 	for (; idx < idx_end; idx++, from = 0) {
 		u32 len;
 
-		folio = ntfs_read_metadata_folio(sb->s_bdev->bd_mapping, idx);
+		folio = ntfs_read_device_folio(sb, sb->s_bdev->bd_mapping,
+					       idx);
 		if (IS_ERR(folio)) {
 			ntfs_error(sb, "Unable to read %ld page", idx);
 			return PTR_ERR(folio);
diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
index 6de2bdc22f25..8f1e9c738478 100644
--- a/fs/ntfs/ntfs.h
+++ b/fs/ntfs/ntfs.h
@@ -290,6 +290,9 @@ static inline int ntfs_ffs(int x)
 /* From fs/ntfs/aops.c */
 struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
 				       pgoff_t index);
+struct folio *ntfs_read_device_folio(struct super_block *sb,
+				     struct address_space *mapping,
+				     pgoff_t index);
 
 /* From fs/ntfs/bdev-io.c */
 int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t size);
-- 
2.25.1

