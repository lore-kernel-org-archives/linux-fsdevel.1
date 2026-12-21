Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841978;
	b=iLoLIUm1hG+is1e7Vz76gXQXgtQi2av1cVwBsYwev30BhhgP4mF/OgLpckg3CfCJY7Dm
	 BW42u9r4oTdoXNZ9Hx/FuTW9zN2mGPCkjYTC5ImGqXpI/LKOMx2GMgpafuLvWxJvt8m5v
	 ksPRIwCZNAKkFrIfetJKCiBA8bWQlWoL09gFkEjXF8qACeE5BbTGe7sG7FKIAjL4y79Xh
	 vpgmdcvq0P5pzSJeS0hHpwcGECC6J6ynm5KZB8bS4aVOUj7aKtA2tewp/72uoVx5dSBSP
	 nPsD3dR7YEC5YKkazWOW518UpEmqdnEN0CiOAWa+CKwT763aPzh6fKE+1QRHhW3Ncmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841978;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=12d/UTB7/o8N7hFFYuqbu4Oe5usgl9KCZ10F1llqO5g=;
	b=YoHj12vk9ZpTOgYPgZpZqML/mECe7W7aVEpzRCygxwCKuxEtvucXRUZmnNxP2nXPw5+Z
	 VQ74rF9hhqEywuiTITyGx0nX5KZi+Uq6TuZ+ZzF1RWSB1P+VcTrl2ooZVlqfsF0ZuVwjX
	 MRSGZ93frjNaNpTCX92UIBjo1K5oHLTN7bCN17Xk6LIZW3IIdt8Pke4Fqac1Sfoz6dOWa
	 8hf9FzzUjgf9jV2Ox5qSgcuSVy5WLJwhfKGEgWdWD3MED+sDVAemj6aFtD7C0juNcm5au
	 xdrrr7k57v2UG7c9uS4NyWC4AcLcd1kBVAgXv/UJO1zSAWrUu4gTzes+VwR6Acl+2kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BD2606A33C
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 08:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BD2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 1b9807d6fd1911f19a56ed5b684f684d-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:86ecac5d-956b-4b90-81dc-46d18d62dfd5,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:2eb3a38b02e7817b9e9bdc47db39c83a,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1b9807d6fd1911f19a56ed5b684f684d-20261221
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 513088933; Mon, 21 Dec 2026 16:32:50 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v12 6/6] ntfs: share the size trim between the write path rollbacks
Date: Mon, 21 Dec 2026 16:32:43 +0800
Message-Id: <20261221083243.603671-7-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261221083243.603671-1-zenghongling@kylinos.cn>
References: <20261221083243.603671-1-zenghongling@kylinos.cn>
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

ntfs_write_rollback() and ntfs_inode_rollback_enlarge() shrink a
non-resident attribute the same way: free only the clusters the
failed or short write allocated, preserving the allocation that
predates it, then set the data size back.  Extract the trim into
ntfs_attr_trim_size() and use it from both.

The callers keep their own mrec lock, page cache handling and size
sync: the write path locks the base record and truncates under the
invalidate lock, while the internal attributes of
ntfs_inode_attr_pwrite() run under the record lock their callers
hold and keep their folios.

Refactor only, no functional change.
Spell out what the helper expects of its caller: which mft record lock is
held, that the caller owns the folios beyond the new data size (a named
stream drops them, an internal attribute of ntfs_inode_attr_pwrite() keeps
them and drains the writeback), that a compressed attribute is not handled
here, and that the new data size must not fall below the initialized one.
ntfs_attr_set_data_size() has no other user once both callers go through
the helper, so make it static.

Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/attrib.c | 28 +++++++++++++++++++++++++++-
 fs/ntfs/attrib.h |  3 ++-
 fs/ntfs/file.c   | 21 ++++-----------------
 fs/ntfs/inode.c  |  9 ++-------
 4 files changed, 35 insertions(+), 26 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index b5a0f4114ab7..711b027ef2a6 100644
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
+ * The caller holds the mft record lock of the record owning the attribute,
+ * and has dealt with the folios beyond @new_data_size: a named stream drops
+ * them, an internal attribute drains the writeback instead.  Not for a
+ * compressed attribute, and @new_data_size must not be below
+ * ni->initialized_size.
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
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index dd994f5aaee3..93a613bc74d6 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -4194,13 +4194,8 @@ static void ntfs_inode_rollback_enlarge(struct inode *vi,
 	read_unlock_irqrestore(&ni->size_lock, flags);
 	if (current_data_size == new_data_size &&
 	    current_init_size == old_init_size) {
-		/* Free only what the write allocated. */
-		if (ni->allocated_size > keep)
-			rollback_err = __ntfs_attr_truncate_vfs(ni, keep,
-					keep);
-		if (!rollback_err && ni->data_size != old_data_size)
-			rollback_err = ntfs_attr_set_data_size(ni,
-					old_data_size);
+		rollback_err = ntfs_attr_trim_size(ni, old_data_size,
+						   old_alloc_size);
 	}
 	if (rollback_err) {
 		/* The sizes may be inconsistent now. */
-- 
2.25.1

