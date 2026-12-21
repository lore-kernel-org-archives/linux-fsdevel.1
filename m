Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841980;
	b=g8V9c6rQ0MdainExxNka2qYBcXRjn5PhrMAZtaJgVxx2kIhHkwzNFXWTwTTcOnCrhUW7
	 k4TmHA4yPL6QEcxBqbBOprfiFOMwu3VKFD8Je+qLkC4viARBVmcrZafubPY6xNO57XgcB
	 YRPWVezHos3+BtIpiopFQAaqaHPxLXmdM1sLSpl26aJ+rNTv4ejVVTfOIKdkvg1+JyYC+
	 dvWJhDIdfbGEs8LLya3fU5ww9JgOS82W+5zNQMEpoVkofRcMvwyLWnCso7use2OlyCgiN
	 SrgplI4KyHMu2hr6RMiNTtqmndO0lsTzCeRaMvVnwkOclzgoX3Csky3ph9eCrtsS5ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841980;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lq5v/FO0SOhw1vJGGO/4l9s8OGRWVwApMcWi+0dvec8=;
	b=2HcLWy4epApmHktywMGIZjUpbQl1ZgjvZT45rgFAtoH+oGZRSotq7T0TSOqb5NiTtfpR
	 zt6auep8NYcgGAPNEnTn8QzrAnrXHoq032jqR2ZYr18ZINf2ELOzlPnRfBVfmluwtnKPX
	 JB+FOJzt2vt1lsrd9JjhieWH37kvtFcR8ALw6SLbvalEYMyeT+pLj5UaH0QyMVEJtCyqj
	 apjwtU8hSLIX7yjpSWTrMfenk1hKwdRUxJiuIkHtVhNU5qsLJXH77mO7l1hAeFmJ3+hbl
	 rNOx4ELVMOgLLFR8FhhgmAnF8I80A2pT68ifEzRowYS5SmhNExdY+EJv2a57VDng2LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A52F606A689;
	Mon, 21 Dec 2026 08:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A52F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 19f7cd80fd1911f19a56ed5b684f684d-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:de67321b-84dd-4c7a-8871-88ac573e0cea,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:554938bcdec9207a2d2e6abf28450437,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 19f7cd80fd1911f19a56ed5b684f684d-20261221
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 942796858; Mon, 21 Dec 2026 16:32:47 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v12 1/6] ntfs: roll back the size update when the attribute lookup fails
Date: Mon, 21 Dec 2026 16:32:38 +0800
Message-Id: <20261221083243.603671-2-zenghongling@kylinos.cn>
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

ntfs_enlarge_attribute() truncates the attribute to the end of the
write before looking it up again, because the truncation can move the
attribute to a different mft record. If the lookup fails, the write
fails but the attribute stays extended.

Undo the truncation before returning the error. A resident resize
shrinks the value in place without sleeping on a folio, so it is
safe under mrec_lock. A non-resident shrink has to drop the folios
beyond the old EOF, which cannot happen under mrec_lock: writeback
locks a folio and waits for mrec_lock in
ntfs_write_iomap_begin_non_resident(). Defer it to
ntfs_inode_attr_pwrite(), which releases mrec_lock and follows
ntfs_setattr_size(): truncate_setsize() outside the lock, then the
size update under it, after re-checking that no concurrent write
took over the extension. Roll the sizes back with
__ntfs_attr_truncate_vfs() and ntfs_attr_set_data_size(): only the
clusters the write allocated are freed, and the allocation that
predates the write is preserved. The old allocation is
snapshotted only for a non-resident attribute, since a resident
allocated_size counts bytes, not clusters. If the rollback fails, mark the
volume and sync i_size with data_size.

Only the named streams can drop the folios in the deferred rollback:
the stream ioctl holds the mapping invalidate lock across the write, so
truncate_setsize() can do the job.  An internal attribute keeps its
folios, so the trim is gated on the state of the page cache instead.
The folios at or past the size to keep are first written out, and the
trim then runs only if filemap_range_has_writeback() finds no folio in
that range that is dirty, locked or being written back.  Writeback maps
a range under the record lock the trim takes, so a folio in none of
those states cannot hold a bio in flight for a cluster the trim frees,
and one that turns dirty later is mapped against the truncated runlist.
Giving up leaves the attribute extended, the state from before this
patch, rather than freeing a cluster under I/O.

Two more things are settled here.  The rollback is skipped when a
concurrent write has advanced the initialized size as well as the data
size, so that its data is neither truncated away nor met with the -EINVAL
that ntfs_attr_set_data_size() returns for a size below the initialized
one.  And i_size is kept in step under the record lock, which is what
serializes it against the other writers of it, as i_size_write() needs its
caller serialized.

Recompute the modified flag after the deferred rollback, so a failed
write the rollback restored completely does not update the base file
times of a named stream.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Suggested-by: Hyunchul Lee <hyc.lee@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/inode.c | 123 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 118 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index e2618ef8426a..da812dd0c88a 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -3862,12 +3862,20 @@ s64 ntfs_inode_attr_pread(struct inode *vi, s64 pos, s64 count, u8 *buf)
 }
 
 static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
-					 struct ntfs_attr_search_ctx *ctx)
+					 struct ntfs_attr_search_ctx *ctx,
+					 bool *deferred_rollback)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct super_block *sb = vi->i_sb;
+	unsigned long flags;
+	s64 old_data_size;
 	int ret;
 
+	/* Snapshot the rollback target under size_lock. */
+	read_lock_irqsave(&ni->size_lock, flags);
+	old_data_size = ni->data_size;
+	read_unlock_irqrestore(&ni->size_lock, flags);
+
 	if (pos + count <= ni->initialized_size)
 		return 0;
 
@@ -3877,7 +3885,7 @@ static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
 	if (NInoCompressed(ni))
 		return -EOPNOTSUPP;
 
-	if (pos + count > ni->data_size) {
+	if (pos + count > old_data_size) {
 		ret = ntfs_attr_truncate(ni, pos + count);
 		if (ret) {
 			ntfs_debug("Failed to truncate attribute");
@@ -3889,7 +3897,37 @@ static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
 				       CASE_SENSITIVE,
 				       0, NULL, 0, ctx);
 		if (ret) {
-			ntfs_error(sb, "Failed to look up attr %#x", ni->type);
+			int rollback_err;
+
+			/* A resident resize never sleeps on a folio under mrec_lock. */
+			if (NInoNonResident(ni)) {
+				/*
+				 * The shrink would drop folios under mrec_lock:
+				 * let the caller roll back once the lock is out.
+				 */
+				*deferred_rollback = true;
+				ntfs_error(sb, "Failed to look up attr %#x",
+					 ni->type);
+				return ret;
+			}
+			rollback_err = ntfs_attr_truncate(ni, old_data_size);
+			if (rollback_err) {
+				s64 current_data_size;
+
+				/* The sizes may be inconsistent now. */
+				read_lock_irqsave(&ni->size_lock, flags);
+				current_data_size = ni->data_size;
+				read_unlock_irqrestore(&ni->size_lock, flags);
+
+				i_size_write(vi, current_data_size);
+				NVolSetErrors(ni->vol);
+				ntfs_error(sb,
+					"Failed to look up attr %#x and roll back: %d",
+					ni->type, rollback_err);
+			} else {
+				ntfs_error(sb, "Failed to look up attr %#x",
+					ni->type);
+			}
 			return ret;
 		}
 	}
@@ -4117,6 +4155,67 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 	return ret ? ret : written;
 }
 
+/* Undo the deferred size update like ntfs_write_rollback() does. */
+static void ntfs_inode_rollback_enlarge(struct inode *vi,
+		struct ntfs_inode *mrec_ni, s64 new_data_size,
+		s64 old_data_size, s64 old_init_size, s64 old_alloc_size)
+{
+	struct ntfs_inode *ni = NTFS_I(vi);
+	bool stream = ntfs_inode_is_named_stream(ni);
+	s64 keep = max(old_data_size, old_alloc_size);
+	unsigned long flags;
+	s64 current_data_size, current_init_size;
+	int rollback_err = 0;
+
+	if (stream) {
+		truncate_setsize(vi, old_data_size);
+	} else if (NInoNonResident(ni)) {
+		if (filemap_write_and_wait_range(vi->i_mapping, keep, LLONG_MAX))
+			return;
+	}
+
+	mutex_lock(&mrec_ni->mrec_lock);
+	if (filemap_range_has_writeback(vi->i_mapping, keep, LLONG_MAX)) {
+		mutex_unlock(&mrec_ni->mrec_lock);
+		return;
+	}
+	read_lock_irqsave(&ni->size_lock, flags);
+	current_data_size = ni->data_size;
+	current_init_size = ni->initialized_size;
+	read_unlock_irqrestore(&ni->size_lock, flags);
+	if (current_data_size == new_data_size &&
+	    current_init_size == old_init_size) {
+		/* Free only what the write allocated. */
+		if (ni->allocated_size > keep)
+			rollback_err = __ntfs_attr_truncate_vfs(ni, keep,
+					keep);
+		if (!rollback_err && ni->data_size != old_data_size)
+			rollback_err = ntfs_attr_set_data_size(ni,
+					old_data_size);
+	}
+	if (rollback_err) {
+		/* The sizes may be inconsistent now. */
+		read_lock_irqsave(&ni->size_lock, flags);
+		current_data_size = ni->data_size;
+		read_unlock_irqrestore(&ni->size_lock, flags);
+		i_size_write(vi, current_data_size);
+	} else if (current_data_size != new_data_size ||
+		   current_init_size != old_init_size) {
+		/* A concurrent write took over the extension. */
+		i_size_write(vi, current_data_size);
+	} else if (!stream) {
+		/* No folio was dropped. */
+		i_size_write(vi, old_data_size);
+	}
+	/* The i_size updates above need mrec_lock held. */
+	mutex_unlock(&mrec_ni->mrec_lock);
+	if (rollback_err) {
+		NVolSetErrors(ni->vol);
+		ntfs_error(vi->i_sb, "Failed to roll back the size update: %d",
+				rollback_err);
+	}
+}
+
 s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
@@ -4124,9 +4223,11 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 	struct ntfs_inode *mrec_ni = ntfs_inode_is_named_stream(ni) ?
 			base_ni : ni;
 	struct ntfs_attr_search_ctx *ctx;
-	loff_t old_data_size, old_init_size;
+	loff_t old_data_size, old_init_size, old_alloc_size;
+	unsigned long flags;
 	s64 ret;
 	bool modified = false;
+	bool deferred_rollback = false;
 
 	WARN_ON(!NInoAttr(ni));
 
@@ -4173,7 +4274,9 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 
 	old_data_size = ni->data_size;
 	old_init_size = ni->initialized_size;
-	ret = ntfs_enlarge_attribute(vi, pos, count, ctx);
+	old_alloc_size = NInoNonResident(ni) ? ni->allocated_size : 0;
+	ret = ntfs_enlarge_attribute(vi, pos, count, ctx,
+				      &deferred_rollback);
 	modified = ni->data_size != old_data_size ||
 		   ni->initialized_size != old_init_size;
 	if (ret)
@@ -4216,6 +4319,16 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 	ntfs_attr_put_search_ctx(ctx);
 out_unlock:
 	mutex_unlock(&mrec_ni->mrec_lock);
+	if (deferred_rollback) {
+		ntfs_inode_rollback_enlarge(vi, mrec_ni, pos + count,
+					    old_data_size, old_init_size,
+					    old_alloc_size);
+		/* The rollback may have restored the sizes. */
+		read_lock_irqsave(&ni->size_lock, flags);
+		modified = ni->data_size != old_data_size ||
+			   ni->initialized_size != old_init_size;
+		read_unlock_irqrestore(&ni->size_lock, flags);
+	}
 	if (modified && ntfs_inode_is_named_stream(ni))
 		ntfs_stream_update_base_time(base_ni);
 	return ret;
-- 
2.25.1

