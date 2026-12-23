Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020104;
	b=Bd0Ax3GUNT/hU/lgzJYhQqjCm0EKKZBpDRgIy7kM4ek7mZw2IZbLQECzNIZe5K2p+/Ns
	 wWsMctcs0iTlsy+70C7JxduayKkEBzjdDKrg11emNVvjHkh0gQByHnPlgev7nJbzcz/v3
	 woZdtGGILSZKlARYsvTb/LScFS+bX/zg4R6otPzgFZJ1/ZXIux3sgB2WbAJbF+CoFq8BQ
	 G0HWwfgJGgGxImH4N6ayjqmzFwH+qW7Z97jldwTjxZXXjpC0TJlyS0LM++l0mw8bYmH+x
	 Qp+RISYT1kCYxML5rYmnasadgeD355BGzVz0dfb6KRpx3tdXdZ1rYjqKBCxpZiLw3Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020104;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=olTU+104jqJndOXo8ofbrnbZi8Uiw04ii0g3LBKsA6g=;
	b=MQdzZ86zLxi+Gfwqfs0PzVINY5c8kbvtaJwYk/wOVqUxL4sW55sAPJjVaDxI1DY1hTjb
	 2drjfiCWEo+EKrycwatd9CuYRlGH+cJ7Tosg9aYNmF4Eh5l3ZLBCHtfjknFH2gkCuiiD/
	 lN6qBKjIJ5Bh6VP+/ZmHb6lLPHLvqJvev7kgiA7zLNq0j8FAaPQelnYEuatB6/BLNAfSu
	 ROndAgMDbHDgK3JsPLx/pYkTJTT7l9Wx/BfekWYhki5hp2sRfTb6HMjf2NgUHloYQhJQv
	 k2psRV13lSkQFLi5gURUkiTxQQHMJFRGxBMx1RdiYGa6mvlMBYPwYX8EA4+uX+zCCag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264DE606A695
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 10:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264DE606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: d588e1e8feb711f19a56ed5b684f684d-20261223
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5ada351c-3872-4687-8551-81087eea9963,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:36a7f3174a8f7cb4a94bfbc25364f826,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:2,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d588e1e8feb711f19a56ed5b684f684d-20261223
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1297870352; Wed, 23 Dec 2026 18:01:34 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH 1/2] ntfs: don't reuse a cached writeback mapping across releases
Date: Wed, 23 Dec 2026 18:01:25 +0800
Message-Id: <20261223100126.2087574-2-zenghongling@kylinos.cn>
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

ntfs_writeback_range() maps a range once and then keeps using that
mapping for every folio that falls inside it, so a writeback pass that
outlives a cluster release submits the later folios to clusters that are
no longer the attribute's own. A release can happen while the pass runs:
the rollback of a failed attribute write, a truncation and the $MFT
record reservation error path all release clusters, and none of them
excludes the pass, which maps under the mft record lock but submits the
bio after releasing it.

Count the releases on the volume and keep the count with the mapping,
which is what iomap's validity_cookie is for. Reuse the mapping only
while the count is unchanged, so a stale one is remapped instead.

The count is bumped both before and after a release, because a mapping
taken while the clusters are being handed back has to be caught by the
second bump. The three release paths all end in
ntfs_inc_free_clusters(), which carries it. The bump before the release
is enough on its own only because the writeback path maps under the same
mft record lock that releases the clusters, which leaves nothing to
observe in between.

The count is per volume: two of the three release paths only have the
volume at hand. A release then invalidates cached mappings of other
attributes as well, at the cost of one extra mapping per affected range.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/iomap.c    | 7 ++++++-
 fs/ntfs/lcnalloc.c | 4 ++++
 fs/ntfs/mft.c      | 1 +
 fs/ntfs/volume.h   | 3 +++
 4 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 616a40a7925a..959d4439ba46 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -856,7 +856,11 @@ DEFINE_IOMAP_ITER_NEXT_END(ntfs_dio_iomap_next, ntfs_dio_iomap_begin,
 static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
 		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
 {
-	if (offset < wpc->iomap.offset ||
+	u64 seq = atomic64_read(&NTFS_I(wpc->inode)->vol->cluster_release_seq);
+
+	/* Read before the mapping: a release during it is caught. */
+	if (wpc->iomap.validity_cookie != seq ||
+	    offset < wpc->iomap.offset ||
 	    offset >= wpc->iomap.offset + wpc->iomap.length) {
 		int error;
 
@@ -866,6 +870,7 @@ static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
 				NTFS_IOMAP_FLAGS_WRITEBACK);
 		if (error)
 			return error;
+		wpc->iomap.validity_cookie = seq;
 	}
 
 	return iomap_add_to_ioend(wpc, folio, offset, end_pos, len);
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..e3ad458d7cf8 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -44,6 +44,8 @@ int ntfs_cluster_free_from_rl_nolock(struct ntfs_volume *vol,
 	if (!rl)
 		return 0;
 
+	atomic64_inc(&vol->cluster_release_seq);
+
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
 
@@ -886,6 +888,8 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 	if (start_vcn < 0 || count < -1)
 		return -EINVAL;
 
+	atomic64_inc(&vol->cluster_release_seq);
+
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
 
diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index c998fc1d1e9a..a0aae8ed8fa3 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -1608,6 +1608,7 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 	}
 	/* Deallocate the cluster. */
 	down_write(&vol->lcnbmp_lock);
+	atomic64_inc(&vol->cluster_release_seq);
 	if (ntfs_bitmap_clear_bit(vol->lcnbmp_ino, lcn)) {
 		ntfs_error(vol->sb, "Failed to free allocated cluster.%s", es);
 		NVolSetErrors(vol);
diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
index ed5c0ccb9cd9..3155ad6d8e31 100644
--- a/fs/ntfs/volume.h
+++ b/fs/ntfs/volume.h
@@ -86,6 +86,7 @@
  * @nls_utf8: NLS table for UTF-8.
  * @free_waitq: Wait queue for threads waiting for free clusters or MFT records.
  * @free_clusters: Track the number of free clusters.
+ * @cluster_release_seq: Bumped when clusters are released.
  * @bad_clusters: Number of clusters recorded in $BadClus:$Bad.
  * @free_mft_records: Track the free mft records.
  * @dirty_clusters: Number of clusters that are dirty.
@@ -161,6 +162,7 @@ struct ntfs_volume {
 	bool nls_utf8;
 	wait_queue_head_t free_waitq;
 	atomic64_t free_clusters;
+	atomic64_t cluster_release_seq;
 	atomic64_t free_mft_records;
 	atomic64_t dirty_clusters;
 	u8 sparse_compression_unit;
@@ -267,6 +269,7 @@ static inline void ntfs_inc_free_clusters(struct ntfs_volume *vol, s64 nr)
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
 	atomic64_add(nr, &vol->free_clusters);
+	atomic64_inc(&vol->cluster_release_seq);
 }
 
 static inline void ntfs_dec_free_clusters(struct ntfs_volume *vol, s64 nr)

base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244
-- 
2.25.1

