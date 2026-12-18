Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564100;
	b=SYIAMYzbbH7PH9xs47jXxKW+jtCxj/8g2IZ84g2eEjanxG1jcOv7GnFxBxrvfgW+QPS/
	 JWGLcQuWXc5rwzibw2zHa77k6twyrRxdokG+sr5iru2oX9vgCF+KLBMb7IyeePQ+bN2el
	 O9Xbkp2+2+3mNO9mH8Y6w6i+h/jwPM/c5XfTeqFrHMEDP13FmxM6l6L/Gwq1etIvrsjuS
	 xcZ9kGJd/HjoODRQB9fDF//kszOpua/fnRfNxKxTWXSeyVTGLCg78xP9Rm+neLx9H6h4I
	 GEu4kt2Ro19Npq9UPaH+gBQstK1C5odCs7gcHtQIeKxW6mC3BGBfecQANGW3OiN1LdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564100;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mzIV2O+JX2yK/UXbMhN/kdLXDJeawQpERgZAazjthiA=;
	b=nswkLnoi6Xhk4BcDQ33hM5395uRycIkepls+sPIX1Vog4EJHew96KAkasCROrmhEFvqM
	 i98oLuEfAbpEw6/hKGXOLg3bxSyrnuueZur+EgtUQDLWHbTNrLmoaD7G3OlrQzia/+z7t
	 SEGh46RutHeePX61Fhdx0tPrYsJfeQU4ZqpZtEJkkERAkSRFJfa3axxAZrWZqURWRrXFo
	 pCRii8WNsByImuguykJILw84H8Wo1DhtnQzoSS3XoXcvQenqcE5BiyKskvp5HWtAF+QDv
	 nIYnQVKUGPaL1EwwF1aJB0GydSNdsEjpJJPdyes5CzeiECGTzJ7dqLj6DtGCKW/+NJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFD7606A685
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 03:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFD7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 208b394afa9211f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ad515c41-5de0-4b14-b8f3-7bbc09cd6345,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:a5e02ca73e3d10edddca1b4223b5f6e3,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 208b394afa9211f19a56ed5b684f684d-20261218
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1812762239; Fri, 18 Dec 2026 11:21:34 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v8 6/6] ntfs: share the size trim between the write path rollbacks
Date: Fri, 18 Dec 2026 11:21:25 +0800
Message-Id: <20261218032125.2106955-7-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218032125.2106955-1-zenghongling@kylinos.cn>
References: <20261218032125.2106955-1-zenghongling@kylinos.cn>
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

Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/attrib.c | 22 ++++++++++++++++++++++
 fs/ntfs/attrib.h |  2 ++
 fs/ntfs/file.c   | 20 ++++----------------
 fs/ntfs/inode.c  | 14 +++-----------
 4 files changed, 31 insertions(+), 27 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 169627138eb0..46def5bc2031 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5396,6 +5396,28 @@ int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 	return err;
 }
 
+/*
+ * ntfs_attr_trim_size - trim a non-resident attribute to @new_data_size
+ * without freeing the allocation that predates the update
+ *
+ * Free only the clusters allocated beyond @old_alloc_size, such as
+ * space reserved with FALLOC_FL_KEEP_SIZE, then set the data size.
+ * The caller holds mrec_lock and has dropped the page cache beyond
+ * @new_data_size if it shrinks the attribute.
+ */
+int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
+		loff_t old_alloc_size)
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
index 0415f817dcf5..fd5334764780 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -103,6 +103,8 @@ int ntfs_attr_set(struct ntfs_inode *ni, const s64 ofs, const s64 cnt,
 		const u8 val);
 int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size);
 int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size);
+int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
+		loff_t old_alloc_size);
 int ntfs_attr_open(struct ntfs_inode *ni, const __le32 type,
 		__le16 *name, u32 name_len);
 void ntfs_attr_close(struct ntfs_inode *n);
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index b5b851b35364..3bc3b47cf756 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1041,22 +1041,10 @@ static void ntfs_write_rollback(struct kiocb *iocb, ssize_t written,
 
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
+					old_alloc_size);
+		else {
 			data_err = __ntfs_attr_truncate_vfs(ni,
 					new_data_size, new_data_size);
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 01aec8e3d9d0..3baba1c17132 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -4194,17 +4194,9 @@ static void ntfs_inode_rollback_enlarge(struct inode *vi,
 	read_lock_irqsave(&ni->size_lock, flags);
 	current_data_size = ni->data_size;
 	read_unlock_irqrestore(&ni->size_lock, flags);
-	if (current_data_size == new_data_size) {
-		/* Free only what the write allocated. */
-		s64 keep = max(old_data_size, old_alloc_size);
-
-		if (ni->allocated_size > keep)
-			rollback_err = __ntfs_attr_truncate_vfs(ni, keep,
-					keep);
-		if (!rollback_err && ni->data_size != old_data_size)
-			rollback_err = ntfs_attr_set_data_size(ni,
-					old_data_size);
-	}
+	if (current_data_size == new_data_size)
+		rollback_err = ntfs_attr_trim_size(ni, old_data_size,
+				old_alloc_size);
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (rollback_err) {
 		/* The sizes may be inconsistent now. */
-- 
2.25.1

