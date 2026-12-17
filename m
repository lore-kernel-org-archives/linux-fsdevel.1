Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497922;
	b=kINoGd8fi+A2FiFFJBg2ZuBPamDSP/bdBlMfYkDvMiGLb49gGgIXspsA9QU4m/xh2xmK
	 z71o/8dRyBPjgj8MjRiWc6zOy+wpcZ0e6iVjbjKF53ojXwds6jw3frNUwcgjAeNNA9T/l
	 FRR7ehXLZIrw7LdLAOkT7MbRCj1+KszAR0tJNtT0y8sLtCXgOGqk+jxuR0Enoyw+geaZR
	 YiJfkbZ6PpWd1I5caGTdT3W36wPs+0U1Arxhdak5HAZk0hoUkk0DJEMTVU39pS88ImYsm
	 /bYm0znFTuyAI/p+0rhTDDYqyiQf3wz+/DxJXOEi3yfgHg+Lds28/IxMe01qjfEl3XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497922;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6zv5Hzw5jXN4pwkbuTXzGANb809ehEdiahCV1boD7GA=;
	b=n4fS6n9Pu28XEwA/na2I3iF0msSUA6oZCDVZiAhVbQMIoNLdGgDyGiRsaBAL7smuy37B
	 MB6cbPumwTT6r+r1SBaXUge3Qf75NXBXsl507hE2dtbZ9N0K0o6XPyxlFiuNGrzxauXbr
	 lN6222860B/QaNZbSQjA4G+ypuUmTtzVYhjoI+A7IrWihkW2JggBjB4TUvLZF/Kw8WJ3m
	 mn8kCagLpzSmj6eI8w2aJB2Pjhx0/jB4KKVd83b5M/42SwOtV5qwiUgN0D/+t5eM1kt5Y
	 mJRpSDtGXynE9ZxgdeXNxLuxAJ341/7FgRK9aatGdr1iLOtnazEmuR5uQa9bxBXPddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68360606A332
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 08:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68360606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0866cfb8f9f811f19a56ed5b684f684d-20261217
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:d6324675-d0a3-4739-9f3f-e629b635dfc2,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:9e10bea4262b60a7c1ddf6cd0d560f04,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0866cfb8f9f811f19a56ed5b684f684d-20261217
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 997195887; Thu, 17 Dec 2026 16:58:31 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v7 7/7] ntfs: share the size trim between the write path rollbacks
Date: Thu, 17 Dec 2026 16:58:22 +0800
Message-Id: <20261217085822.1713956-8-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217085822.1713956-1-zenghongling@kylinos.cn>
References: <20261217085822.1713956-1-zenghongling@kylinos.cn>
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
index 97a5d41a0a92..890fcf4bdfb4 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5394,6 +5394,28 @@ int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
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
index 66e65a96f543..bc230f88fd72 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -4183,17 +4183,9 @@ static void ntfs_inode_rollback_enlarge(struct inode *vi,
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

