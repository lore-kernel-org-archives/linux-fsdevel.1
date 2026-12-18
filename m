Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564099;
	b=FW56QqfUHAZ9/FfUkKu6XcHa73IGGV73B7JuTbYPbD7GXPtpzlRA3YhpZ4qfDM8wPNZ6
	 vIMZqZkMz54BO16uOb1y8M6I5OKMbSt/bza1t3wNRutsPCqvqencJnEMP8QQBGnygwHE0
	 7U5GypMV0HwCz41YBAX6bO8gYPi9SDgaFrVuSpEV16W87lX4BA1K2MPyWJ4MRM5PH8uq7
	 F723qYpuX+2HuUJeIWyi2Yw/IwIEEz+RfxvPxeyz3WYin0tUXHlY7NVihgqlzeqrzjQO/
	 ds1QkM1hNKuqdny0Xe7RG0UHLV2zNp8AnNzi2ytvzQFkWupA7SO3u7U5PK20EANT8CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564099;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/3oefD+DlOfk+hVvg/DJxTp6ODOoSffxRF+njpymtuo=;
	b=MMvye8u5VnjSvgDaVp6fqBvIFIHhLYyVol4pm5YlSVr/uSZQwkZSN6uEIpUdsW0+HzTZ
	 5IBtbLB6eM6+5gwPnth5SNiYvj76e0ft3EL+1S7o/hsvh5Nrx6pZTDmxSRnquC6JUql18
	 jkd0Gv5gtKf5CSVY+zl08XCXoARuicV4v0/i5ewPPttxlQMLaNjb0A+sdzU5Ds3EjLjhE
	 BfS0pCbYjsF5SsEGxXNCvPUkYfHXPdbx1nWzX85QWN9blc27EE+HNizk6Wu8AN4psF02I
	 MFv32NqjQ9cMtoxA/4C5yKQj5fgnlDQJ5NPMEoai5eYBbKqxQLfGFISZ2jlmYTQzlMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF2D606A32C;
	Fri, 18 Dec 2026 03:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF2D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 1e85ee88fa9211f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:928bbc1f-c76e-43c9-98a4-2c4ae38b366b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:ef47fa4e74c61ece27013f4dbfe3fdca,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1e85ee88fa9211f19a56ed5b684f684d-20261218
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1551347435; Fri, 18 Dec 2026 11:21:30 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v8 2/6] ntfs: read initialized_size under size_lock in the iomap paths
Date: Fri, 18 Dec 2026 11:21:21 +0800
Message-Id: <20261218032125.2106955-3-zenghongling@kylinos.cn>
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

The iomap read paths read ni->initialized_size without size_lock.
ntfs_read_iomap_begin_non_resident() reads it twice in the length
adjustment condition and once more in round_up(), so a concurrent
update in between lets the condition pass with one value while the
length is computed from another, which can yield a length matching
neither boundary.

Read initialized_size once under size_lock in the resident clamp,
the non-resident unwritten mapping, the length adjustment,
ntfs_iomap_put_folio_non_resident() and the bio completion path
ntfs_iomap_read_end_io(), so each decision is made on one value.
In ntfs_read_iomap_begin_non_resident() the unwritten mapping
decision and the length adjustment share that snapshot, so the type
and the length of a mapped extent cannot be decided against different
initialized_size boundaries.

The buffered write and direct I/O paths read initialized_size
unlocked too, when deciding whether the head or the tail of a newly
allocated cluster has to be zeroed first. The mmap write fault path
can extend initialized_size while holding neither the inode lock nor
the MFT record lock, so snapshot the field under size_lock there as
well.

The bio completion reads the field once per bio rather than once per
folio, and the direct I/O and simple write paths take a fresh snapshot for
the tail-cluster decision, which follows a blocking zeroing: a write fault
can initialize further while that I/O is in flight, and reusing the earlier
snapshot would then skip the zeroing of newly initialized data.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Fixes: 8b4064e6146e ("ntfs: zero out stale data in straddle block beyond initialized_size")
Reported-by: Hyunchul Lee <hyc.lee@gmail.com>
Link: https://lore.kernel.org/r/awfxvg7w_i49JxBv@hyunchul-PC02
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/aops.c  | 17 ++++++++--
 fs/ntfs/iomap.c | 88 ++++++++++++++++++++++++++++++++++++-------------
 2 files changed, 80 insertions(+), 25 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index d0d1a8402bc4..dcb2211f24e2 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -20,14 +20,25 @@ static void ntfs_iomap_read_end_io(struct bio *bio)
 {
 	int error = blk_status_to_errno(bio->bi_status);
 	struct folio_iter iter;
+	struct ntfs_inode *ni = NULL;
+	unsigned long flags;
+	s64 init_size;
 
 	bio_for_each_folio_all(iter, bio) {
 		struct folio *folio = iter.folio;
-		struct ntfs_inode *ni = NTFS_I(folio->mapping->host);
-		s64 init_size;
 		loff_t pos = folio_pos(folio);
 
-		init_size = ni->initialized_size;
+		/*
+		 * A read bio carries the folios of one inode, and the folio is
+		 * locked here, so one snapshot per bio is as fresh as one per
+		 * folio without locking on every iteration.
+		 */
+		if (ni != NTFS_I(folio->mapping->host)) {
+			ni = NTFS_I(folio->mapping->host);
+			read_lock_irqsave(&ni->size_lock, flags);
+			init_size = ni->initialized_size;
+			read_unlock_irqrestore(&ni->size_lock, flags);
+		}
 		if (pos + iter.offset < init_size &&
 		    pos + iter.offset + iter.length > init_size)
 			folio_zero_segment(folio, offset_in_folio(folio, init_size),
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 616a40a7925a..df6f3869469b 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -17,11 +17,14 @@ static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_t pos,
 {
 	struct ntfs_inode *ni = NTFS_I(inode);
 	unsigned long sector_size = 1UL << inode->i_blkbits;
+	unsigned long flags;
 	loff_t start_down, end_up, init;
 
 	start_down = round_down(pos, sector_size);
 	end_up = (pos + len - 1) | (sector_size - 1);
+	read_lock_irqsave(&ni->size_lock, flags);
 	init = ni->initialized_size;
+	read_unlock_irqrestore(&ni->size_lock, flags);
 
 	if (init >= start_down && init <= end_up) {
 		if (init < pos) {
@@ -88,6 +91,7 @@ static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, lo
 	loff_t i_size;
 	u32 attr_len;
 	int err = 0;
+	unsigned long irqflags;
 	char *kattr;
 
 	base_ni = ntfs_base_inode(ni);
@@ -106,8 +110,10 @@ static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, lo
 		goto out;
 
 	attr_len = le32_to_cpu(ctx->attr->data.resident.value_length);
+	read_lock_irqsave(&ni->size_lock, irqflags);
 	if (unlikely(attr_len > ni->initialized_size))
 		attr_len = ni->initialized_size;
+	read_unlock_irqrestore(&ni->size_lock, irqflags);
 	i_size = i_size_read(inode);
 
 	if (unlikely(attr_len > i_size)) {
@@ -200,6 +206,8 @@ static int ntfs_read_iomap_begin_non_resident(struct inode *inode, loff_t offset
 	struct ntfs_volume *vol = ni->vol;
 	loff_t vcn_ofs;
 	loff_t rl_length;
+	loff_t initialized_size;
+	unsigned long irqflags;
 
 	vcn = ntfs_bytes_to_cluster(vol, offset);
 	vcn_ofs = ntfs_bytes_to_cluster_off(vol, offset);
@@ -231,7 +239,10 @@ static int ntfs_read_iomap_begin_non_resident(struct inode *inode, loff_t offset
 			iomap->type = IOMAP_HOLE;
 		iomap->addr = IOMAP_NULL_ADDR;
 	} else {
-		if (need_unwritten && offset >= ni->initialized_size)
+		read_lock_irqsave(&ni->size_lock, irqflags);
+		initialized_size = ni->initialized_size;
+		read_unlock_irqrestore(&ni->size_lock, irqflags);
+		if (need_unwritten && offset >= initialized_size)
 			iomap->type = IOMAP_UNWRITTEN;
 		else
 			iomap->type = IOMAP_MAPPED;
@@ -261,9 +272,9 @@ static int ntfs_read_iomap_begin_non_resident(struct inode *inode, loff_t offset
 
 	if (!(flags & IOMAP_ZERO) &&
 			iomap->type == IOMAP_MAPPED &&
-			iomap->offset < ni->initialized_size &&
-			iomap->offset + iomap->length > ni->initialized_size) {
-		iomap->length = round_up(ni->initialized_size, 1 << inode->i_blkbits) -
+			iomap->offset < initialized_size &&
+			iomap->offset + iomap->length > initialized_size) {
+		iomap->length = round_up(initialized_size, 1 << inode->i_blkbits) -
 			iomap->offset;
 	}
 	iomap->flags |= IOMAP_F_MERGED;
@@ -388,6 +399,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 	struct runlist_element *rl, *rlc;
 	bool is_retry = false;
 	int err = 0, map_err = 0;
+	unsigned long flags;
 	s64 vcn, lcn;
 	s64 max_clu_count =
 		ntfs_bytes_to_cluster(vol, round_up(length, vol->cluster_size));
@@ -516,9 +528,14 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 		iomap->flags = IOMAP_F_NEW;
 		if (lcn <= LCN_HOLE) {
 			loff_t end = offset + length;
+			loff_t initialized_size;
+
+			read_lock_irqsave(&ni->size_lock, flags);
+			initialized_size = ni->initialized_size;
+			read_unlock_irqrestore(&ni->size_lock, flags);
 
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
-					end < ni->initialized_size)) {
+					end < initialized_size)) {
 				loff_t z_start, z_end;
 
 				z_start = vcn << vol->cluster_size_bits;
@@ -531,18 +548,28 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			}
 			if ((!err || err == -EPERM) &&
 			    max_clu_count > 1 &&
-			    (iomap->length & vol->cluster_size_mask &&
-			     end < ni->initialized_size)) {
+			    (iomap->length & vol->cluster_size_mask)) {
 				loff_t z_start, z_end;
 
-				z_start = (vcn + max_clu_count - 1) <<
-					vol->cluster_size_bits;
-				z_end = min_t(loff_t, z_start + vol->cluster_size,
-					      i_size_read(inode));
-				if (z_end > z_start)
-					err = ntfs_zero_range(inode,
-							      z_start,
-							      z_end - z_start);
+				/*
+				 * The zeroing above blocks on I/O, so take a
+				 * fresh snapshot rather than reuse the one
+				 * above for this decision.
+				 */
+				read_lock_irqsave(&ni->size_lock, flags);
+				initialized_size = ni->initialized_size;
+				read_unlock_irqrestore(&ni->size_lock, flags);
+				if (end < initialized_size) {
+					z_start = (vcn + max_clu_count - 1) <<
+						vol->cluster_size_bits;
+					z_end = min_t(loff_t,
+						      z_start + vol->cluster_size,
+						      i_size_read(inode));
+					if (z_end > z_start)
+						err = ntfs_zero_range(inode,
+								      z_start,
+								      z_end - z_start);
+				}
 			}
 
 			if (err == -EPERM)
@@ -586,6 +613,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	s64 vcn, start_lcn, lcn_count;
 	bool balloc = false, update_mp;
 	int err;
+	unsigned long irqflags;
 	s64 max_clu_count =
 		ntfs_bytes_to_cluster(vol, round_up(length, vol->cluster_size));
 
@@ -627,20 +655,36 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 		if (flags & IOMAP_DIRECT ||
 		    ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
 			loff_t end = offset + length;
+			loff_t initialized_size;
+
+			read_lock_irqsave(&ni->size_lock, irqflags);
+			initialized_size = ni->initialized_size;
+			read_unlock_irqrestore(&ni->size_lock, irqflags);
 
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
-					end < ni->initialized_size))
+					end < initialized_size))
 				err = ntfs_dio_zero_range(inode,
 							  start_lcn <<
 							  vol->cluster_size_bits,
 							  vol->cluster_size);
 			if (!err && lcn_count > 1 &&
-			    (iomap->length & vol->cluster_size_mask &&
-			     end < ni->initialized_size))
-				err = ntfs_dio_zero_range(inode,
-							  (start_lcn + lcn_count - 1) <<
-							  vol->cluster_size_bits,
-							  vol->cluster_size);
+			    (iomap->length & vol->cluster_size_mask)) {
+				/*
+				 * The zeroing above blocks on I/O, during which
+				 * a write fault can initialize further.  Take a
+				 * fresh snapshot for this decision instead of
+				 * reusing the one above.
+				 */
+				read_lock_irqsave(&ni->size_lock, irqflags);
+				initialized_size = ni->initialized_size;
+				read_unlock_irqrestore(&ni->size_lock,
+						       irqflags);
+				if (end < initialized_size)
+					err = ntfs_dio_zero_range(inode,
+								  (start_lcn + lcn_count - 1) <<
+								  vol->cluster_size_bits,
+								  vol->cluster_size);
+			}
 		} else {
 			if (lcn_count > ni->i_dealloc_clusters)
 				ni->i_dealloc_clusters = 0;
-- 
2.25.1

