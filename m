Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007481;
	b=GKAIY/EFaHGSXRvvLxPU1MZojUYECs3NTh9hosxhNy1NVzD8agCGh+RCpFBEK2jdnEiT
	 fULlFBiJZUFeqUoFd+O4kQfOizK4H3NESAfJL6PGC/gtlbrjJJzmchNPWKOqkcEH74Ny7
	 hOxVSpAaf6CZBBjiIuMCIrgkiAm/Ze55A/u7DzylhXXhSGQR+g+iIM3z9FNJzaXI2FAP8
	 kyg5NtlzWiOOyG4j7d7OeDVWnU6V7twm9Y28fmhywf7N/ZF4fXpyg6ARWMDJJtYe6Mkij
	 jMLbuWrjVJsyZxsNjFUcMizJ6XD8FJJBnYKCauoLDv3lq9isGLKLU3zdLTxzj71kNTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007481;
	h=DMARC-Filter:X-UUID:X-CID-CACHE:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ldJ22OjsWKd8at2q2CxlFvTFYkLLdAZPOXCaMrM5hTQ=;
	b=r7ldr7l5cfPBq5txQ3O7XRZY268SJcyUoTpUa/6sAx6YAirCzXvU5W4m8kyfpFKyZFK+
	 ORZsS76HRWwcaGcCJWBAY1Z41ycZoS5JhVXOzVEsnn0dXOZ1It7j8x+ncFus+WW6Z7HUo
	 XrC9N3HJ2nJ12hz4O5h84Xq27PtFkW9HnrcMNjdFVt6RmZzeMvuDnM54qyvC40fbWddcm
	 knDQ2jceD5DlD6V4MxRfZ3R08bU5tDElB/I0+6wJKbbtrNviAU4TTqDTtE4zcb7QlquQG
	 at1LLueOAtJIohi4LZ1C3FEoi2kwwuMtv+SdCW62R2j09oUl780Bhmou0OoF/P5m4+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A45D606A33B
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 06:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A45D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 72cace94fe9a11f19a56ed5b684f684d-20261223
X-CID-CACHE: Type:Local,Time:202612231421+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5c36b78b-e2aa-4b62-8b76-72531c72823e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:b668ad6c5e88cdc316cd7f95e95a456a,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 72cace94fe9a11f19a56ed5b684f684d-20261223
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2115489635; Wed, 23 Dec 2026 14:31:12 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH 5/5] ntfs: factor the size trim out of ntfs_write_rollback()
Date: Wed, 23 Dec 2026 14:31:04 +0800
Message-Id: <20261223063104.1954641-6-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223063104.1954641-1-zenghongling@kylinos.cn>
References: <20261223063104.1954641-1-zenghongling@kylinos.cn>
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
---
 fs/ntfs/attrib.c | 28 +++++++++++++++++++++++++++-
 fs/ntfs/attrib.h |  3 ++-
 fs/ntfs/file.c   | 21 ++++-----------------
 3 files changed, 33 insertions(+), 19 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index b5a0f4114ab7..41a890f779dc 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2468,7 +2468,7 @@ int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
  * The caller holds mrec_lock.  @new_size must not be below the initialized
  * size or above the allocated size.
  */
-int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size)
+static int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size)
 {
 	struct ntfs_attr_search_ctx *ctx;
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
@@ -5397,6 +5397,32 @@ int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 	return err;
 }
 
+/*
+ * ntfs_attr_trim_size - trim a non-resident attribute without freeing the
+ * allocation that predates the update
+ *
+ * Free only the clusters allocated beyond @old_alloc_size, then set the
+ * data size to @new_data_size.
+ *
+ * The caller holds the mft record lock of the record that owns the attribute,
+ * and has dropped the folios at and beyond max(@new_data_size,
+ * @old_alloc_size), since __ntfs_attr_truncate_vfs() is called with the page
+ * cache already truncated.  Not for a compressed attribute, and
+ * @new_data_size must not be below ni->initialized_size.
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
index b5b851b35364..b815ccf53d7a 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1041,25 +1041,12 @@ static void ntfs_write_rollback(struct kiocb *iocb, ssize_t written,
 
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

