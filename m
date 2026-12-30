Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618121;
	b=2frheeXBiR22J0LrhCYIkyEYZvKIKV9tRWo73/wNF1fZEeEz/U3h+n21LMMtpaVN6rAQ
	 Qy7P72DDNxHsjhCSFRGBcZVCt7RCKmGPgC8rkdZFEiPKcKtmsQkPauoyLOxSbnJ/5bpoE
	 O9fjyk1op29U7ZUgiPbKvRJKFOqnYsopJEq7PQys8fvMuRHJWPWIsRivnnsUZjF9gaAlZ
	 v9aZAa/0BdryA+49c9raII4wJfr38rN5iU2B8Te8ycu/wLJamHEuO7Ygfk5uahMUyMd+e
	 Id6/oA4NRMyh8DNH9ybqOLy6C9u+wnSlfuH73pe45hTWzET3ClGK766TUEkTMxPSLng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618121;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4BQixHmz/rPIvQJk+/TYPF0LatrpWMCEAQ2E2J+7liQ=;
	b=44NwmpaCJd66RkgIzn0jyxuqtmlDvscPZRRNuxbiF4WnWe9YXay+Fpw3iSj5F1J5Ja4D
	 S/22d9rVqiO6BwIXPirN6rA2LGsnM4Um0DUznoIx0KO1hHHfxD47c6aTfieFBH9kcYFkM
	 96cIgKESUklMP78d7jOPPbk1NuzyrWL5x2oenaB7RgerC+190wNdplKSD8L5+wLCg9FMn
	 dGk7SXtNG2pMBu4o8kDZ95gBk5Kd1TKaxuN62K14VUcUMOnzCjNrU0I/mT7Y9IEWHZW92
	 9WcFycXmpouwZzEx5cr6ljH6hmf1uJ3cJW3LNJV3oK4WiSjM/HOnxsMpMZbNkmALyPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDC9606A6A4
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 08:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDC9606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 34d19756042811f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:92a6a456-f24c-47ab-b9de-c717c0cf828b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:80bdd01ffb4c082b22850c1797249421,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 34d19756042811f29a56ed5b684f684d-20261230
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1885409607; Wed, 30 Dec 2026 16:08:33 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v3 5/5] ntfs: factor the size trim out of ntfs_write_rollback()
Date: Wed, 30 Dec 2026 16:08:24 +0800
Message-Id: <20261230080824.95984-6-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230080824.95984-1-zenghongling@kylinos.cn>
References: <20261230080824.95984-1-zenghongling@kylinos.cn>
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

ntfs_write_rollback() frees only the clusters the failed or short write
allocated, preserving the allocation that predates it, then sets the data
size back.  Neither step is obvious from the code, and the preconditions
they rely on are stated nowhere.  Factor them into ntfs_attr_trim_size()
and spell out which record lock the caller holds and which folios it has
already dropped.

ntfs_attr_set_data_size() has no other user once the rollback goes through
the helper, so make it static and drop it from attrib.h.  A follow-up size
rollback needs the same rules, which is one more reason to state them here.

Refactor only, no functional change.

Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 29 ++++++++++++++++++++++++++++-
 fs/ntfs/attrib.h |  3 ++-
 fs/ntfs/file.c   | 21 ++++-----------------
 3 files changed, 34 insertions(+), 19 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 0d343f0e89ae..c7cca9eb6711 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2471,7 +2471,7 @@ int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
  * The caller holds mrec_lock.  @new_size must not be below the initialized
  * size or above the allocated size.
  */
-int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size)
+static int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size)
 {
 	struct ntfs_attr_search_ctx *ctx;
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
@@ -5407,6 +5407,33 @@ int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 	return err;
 }
 
+/*
+ * ntfs_attr_trim_size - trim a non-resident attribute without freeing the
+ * allocation that predates the update
+ *
+ * Free only the clusters allocated beyond @old_alloc_size, then set the
+ * data size to @new_data_size.
+ *
+ * The caller holds ntfs_base_inode(ni)->mrec_lock, the record this updates
+ * through, and has dropped the folios at and beyond max(@new_data_size,
+ * @old_alloc_size) with page faults excluded: __ntfs_attr_truncate_vfs() is
+ * called with the page cache already truncated.  The caller must not hold the
+ * runlist lock, since the shrink takes it.  Not for a compressed attribute,
+ * and @new_data_size must not be below ni->initialized_size.
+ */
+int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
+			loff_t old_alloc_size)
+{
+	loff_t keep = max(new_data_size, old_alloc_size);
+	int err = 0;
+
+	if (ni->allocated_size > keep)
+		err = __ntfs_attr_truncate_vfs(ni, keep, keep);
+	if (!err && ni->data_size != new_data_size)
+		err = ntfs_attr_set_data_size(ni, new_data_size);
+	return err;
+}
+
 int ntfs_attr_expand_locked(struct ntfs_inode *ni, const s64 newsize,
 			    const s64 prealloc_size,
 			   struct ntfs_inode *locked_ni)
diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
index 0415f817dcf5..11c5b1cc410e 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -102,7 +102,8 @@ int ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_size);
 int ntfs_attr_set(struct ntfs_inode *ni, const s64 ofs, const s64 cnt,
 		const u8 val);
 int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size);
-int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size);
+int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
+			loff_t old_alloc_size);
 int ntfs_attr_open(struct ntfs_inode *ni, const __le32 type,
 		__le16 *name, u32 name_len);
 void ntfs_attr_close(struct ntfs_inode *n);
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index b113baa0a94f..a836d327b6f0 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1058,25 +1058,12 @@ static void ntfs_write_rollback(struct kiocb *iocb, ssize_t written,
 
 		truncate_setsize(vi, new_data_size);
 		mutex_lock(&mrec_ni->mrec_lock);
-		if (NInoNonResident(ni) && !NInoCompressed(ni)) {
-			/*
-			 * Only free what the write allocated, not clusters that
-			 * were there before, such as space reserved with
-			 * FALLOC_FL_KEEP_SIZE.
-			 */
-			loff_t keep = max(new_data_size,
-					  old_alloc_size);
-
-			if (ni->allocated_size > keep)
-				data_err = __ntfs_attr_truncate_vfs(ni,
-						keep, keep);
-			if (!data_err && ni->data_size != new_data_size)
-				data_err = ntfs_attr_set_data_size(ni,
-						new_data_size);
-		} else {
+		if (NInoNonResident(ni) && !NInoCompressed(ni))
+			data_err = ntfs_attr_trim_size(ni, new_data_size,
+						       old_alloc_size);
+		else
 			data_err = __ntfs_attr_truncate_vfs(ni,
 					new_data_size, new_data_size);
-		}
 		mutex_unlock(&mrec_ni->mrec_lock);
 		/* Like ntfs_setattr_size(): stay on the durable size. */
 		if (data_err)
-- 
2.25.1

