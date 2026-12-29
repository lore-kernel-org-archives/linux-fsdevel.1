Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526805;
	b=1VowBtgETaom+xr+guZyWpJ0wWwpIbq8TXRl+WljZvmJh+jOy/5dT+BIU1qe6CJBYfXp
	 B/zmmbBQJBR1XVWORgNrslXcm3RTKTRr8+HcGU9+QqNnhbNjtSja6b7ccztuct9pwFLVR
	 ahPsW10cay8D+oDR3+pVI45CX7EqScyvONoFuiATinua+wSgP8DLXiGBg4ZPN0Y28im33
	 6HSM8QxL/9o4XAB5GlFNoEwoA+vwGFOphxfM9j8sgSpf4HY5ME+TwPSx5tb7H/ERPuUJD
	 5+jklFC81onyG+1fjIqOcCO3ldizS+gqZAhNTi6tFKY841RyAYgoGge1hdclguus+fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526805;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s3yGyUEgLWRIzAmYK3//vP2vhaAQ48P8a1XBWf74m9I=;
	b=POAtGt9XZayMoIUIA5BX5S85A/eNZx2/AoXisKbzPpaYAAtpOaVCz8b8VFPUkMYFg6Z7
	 Jj3ef5CceuiBnkKsfL6x8G67ydcjY1pODRV9gIw0dNL6pFDWIH+0MVRYHR8m4n+0AWeka
	 0FiCD7qJn2dpdbgU9m4XUHCP5IHpNgg2XwbQADJ3iRFzB1CL5YwehTDOBTGCc6nTevfrX
	 x9q/vZy5dtptzkzYy4bkOe6GhyMs0lnciU5sxRpSJ33IwIz3aAOV4hFHyOAUfu4p8SAOy
	 nxhW+Ljc/uJvtVRgJ6ckFzKX3FmsWHaOh3Gn1dJJA42VEYM7vDvICxP+o5LDgXGkouQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DC4606A684
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 06:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3DC4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 9420368e035311f29a56ed5b684f684d-20261229
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:140d905d-3d0f-4de0-9b2f-4b424385a855,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:4fe2a2900326a0bcb2add3d07cb6b529,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9420368e035311f29a56ed5b684f684d-20261229
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 275838; Tue, 29 Dec 2026 14:46:30 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v3 3/3] ntfs: don't reuse a cached writeback mapping after a runlist change
Date: Tue, 29 Dec 2026 14:46:20 +0800
Message-Id: <20261229064620.1342428-4-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229064620.1342428-1-zenghongling@kylinos.cn>
References: <20261229064620.1342428-1-zenghongling@kylinos.cn>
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

ntfs_writeback_range() maps a range once and then keeps using that mapping
for every folio that falls inside it.  A pass can outlive a change of the
attribute's runlist: the rollback of a failed attribute write, a
truncation, an expand, the attribute list repack and the $MFT record
reservation error path all move the clusters an attribute is mapped to,
and none of them excludes the pass, which maps under the mft record lock
but submits the bio after releasing it.  The folios after the change are
then submitted to clusters the volume no longer gives to the attribute.

Keep a change counter in the runlist and store it with the cached
mapping, which is what iomap's validity_cookie is for.  Replacing the
array changes the counter, and so do the mutators that edit elements in
place: ntfs_rl_truncate_nolock(), ntfs_rl_insert_hole() and the mft
bitmap append and its undo in mft.c.  All of them do it under the write
lock of the runlist, which is the lock the mapping takes too, and the
counter is read inside that same lock section: read after the lock is
dropped it could also see a change made after the mapping and hide it.
A counter per runlist also keeps a change of one attribute from
disturbing the writeback of the others.

Decoding more of the on-disk mapping replaces the array without changing
the clusters of the fragments that were mapped before, so
ntfs_map_runlist_nolock() and ntfs_attr_map_whole_runlist() use
ntfs_runlist_install_mapped() and leave the counter alone.  Without that
the counter changes on every lookup that crosses into a fragment that
was not decoded yet, and almost no cached mapping is ever reused.  An
allocation is not a decode: ntfs_attr_map_cluster() turns a hole into
real clusters and keeps the plain install, so that a writeback pass
holding a cached hole mapping remaps it.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/attrib.c  |  4 ++--
 fs/ntfs/iomap.c   |  8 +++++++-
 fs/ntfs/mft.c     |  3 +++
 fs/ntfs/runlist.c | 18 +++++++++++++++++-
 fs/ntfs/runlist.h | 13 +++++++++++++
 5 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index dcfc60f84611..2d348956895c 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -209,7 +209,7 @@ int ntfs_map_runlist_nolock(struct ntfs_inode *ni, s64 vcn, struct ntfs_attr_sea
 	if (IS_ERR(rl))
 		err = PTR_ERR(rl);
 	else {
-		ntfs_runlist_install(&ni->runlist, rl);
+		ntfs_runlist_install_mapped(&ni->runlist, rl);
 		ni->runlist.count = new_rl_count;
 	}
 err_out:
@@ -3505,7 +3505,7 @@ int ntfs_attr_map_whole_runlist(struct ntfs_inode *ni)
 				err = PTR_ERR(rl);
 				goto err_out;
 			}
-			ntfs_runlist_install(&ni->runlist, rl);
+			ntfs_runlist_install_mapped(&ni->runlist, rl);
 			ni->runlist.count = new_rl_count;
 		}
 
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index aa80b8a61ce4..e2194a64ead2 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -583,6 +583,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 			ntfs_base_inode(ni) : ni;
 	struct ntfs_volume *vol = ni->vol;
 	loff_t vcn_ofs, rl_length;
+	u32 seq;
 	s64 vcn, start_lcn, lcn_count;
 	bool balloc = false, update_mp;
 	int err;
@@ -598,6 +599,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	err = ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
 			max_clu_count, &balloc, update_mp,
 			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK);
+	seq = READ_ONCE(ni->runlist.seq);
 	up_write(&ni->runlist.lock);
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (err) {
@@ -622,6 +624,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 		iomap->flags = IOMAP_F_NEW;
 
 	iomap->addr = ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
+	iomap->validity_cookie = seq;
 
 	if (balloc == true) {
 		if (flags & IOMAP_DIRECT ||
@@ -858,7 +861,10 @@ DEFINE_IOMAP_ITER_NEXT_END(ntfs_dio_iomap_next, ntfs_dio_iomap_begin,
 static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
 		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
 {
-	if (offset < wpc->iomap.offset ||
+	/* A changed runlist means the cached mapping is stale. */
+	if (wpc->iomap.validity_cookie !=
+			READ_ONCE(NTFS_I(wpc->inode)->runlist.seq) ||
+	    offset < wpc->iomap.offset ||
 	    offset >= wpc->iomap.offset + wpc->iomap.length) {
 		int error;
 
diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 318335c38dff..cdb9633d30bd 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -1427,6 +1427,7 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 		/* Update the mft bitmap runlist. */
 		rl->length++;
 		rl[1].vcn++;
+		ntfs_runlist_touch(&mftbmp_ni->runlist);
 		status.added_cluster = 1;
 		ntfs_debug("Appending one cluster to mft bitmap.");
 	} else {
@@ -1599,12 +1600,14 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 		/* Truncate the last run in the runlist by one cluster. */
 		rl->length--;
 		rl[1].vcn--;
+		ntfs_runlist_touch(&mftbmp_ni->runlist);
 	} else if (status.added_run) {
 		lcn = rl->lcn;
 		/* Remove the last run from the runlist. */
 		rl->lcn = rl[1].lcn;
 		rl->length = 0;
 		mftbmp_ni->runlist.count--;
+		ntfs_runlist_touch(&mftbmp_ni->runlist);
 	}
 	/* Deallocate the cluster. */
 	down_write(&vol->lcnbmp_lock);
diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index bdc7f12b0967..b8860ecd2930 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -23,9 +23,23 @@
 /*
  * The caller must hold the write lock of @runlist, except at the sites
  * that initialize or clear the inode.  Every replacement of a runlist
- * array goes through here.
+ * array goes through here so that @runlist->seq cannot be left behind,
+ * which is what lets a cached vcn to lcn mapping be checked for
+ * staleness.
  */
 void ntfs_runlist_install(struct runlist *runlist, struct runlist_element *rl)
+{
+	runlist->rl = rl;
+	ntfs_runlist_touch(runlist);
+}
+
+/*
+ * Installs an array in which more of the on-disk mapping is decoded.  The
+ * fragments that were mapped before keep their clusters, so the change counter
+ * stays as it is and cached mappings of them remain usable.
+ */
+void ntfs_runlist_install_mapped(struct runlist *runlist,
+				 struct runlist_element *rl)
 {
 	runlist->rl = rl;
 }
@@ -1729,6 +1743,7 @@ int ntfs_rl_truncate_nolock(const struct ntfs_volume *vol, struct runlist *const
 		/* Runlist already has same size as requested. */
 		rl->lcn = LCN_ENOENT;
 	}
+	ntfs_runlist_touch(runlist);
 	ntfs_debug("Done.");
 	return 0;
 }
@@ -1872,6 +1887,7 @@ int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len)
 	/* Shift the following runs, including the terminator. */
 	for (i = pos + 1; i < runlist->count; i++)
 		rl[i].vcn += len;
+	ntfs_runlist_touch(runlist);
 	runlist->rl_hint = -1;
 	return 0;
 }
diff --git a/fs/ntfs/runlist.h b/fs/ntfs/runlist.h
index 26f1896da95a..ff6ad8f41e1a 100644
--- a/fs/ntfs/runlist.h
+++ b/fs/ntfs/runlist.h
@@ -39,12 +39,16 @@ struct runlist_element {
  * @rl:		pointer to an array of runlist elements
  * @lock:	read/write spinlock for serializing access to @rl
  * @rl_hint:	hint/cache pointing to the last accessed runlist element
+ * @seq:	Changed whenever @rl or the elements it points to change, so
+ *		that a vcn to lcn mapping cached from an older version can be
+ *		detected.  Read and written with READ_ONCE() and WRITE_ONCE().
  */
 struct runlist {
 	struct runlist_element *rl;
 	struct rw_semaphore lock;
 	size_t count;
 	int rl_hint;
+	u32 seq;
 };
 
 static inline void ntfs_init_runlist(struct runlist *rl)
@@ -53,6 +57,13 @@ static inline void ntfs_init_runlist(struct runlist *rl)
 	init_rwsem(&rl->lock);
 	rl->count = 0;
 	rl->rl_hint = -1;
+	rl->seq = 0;
+}
+
+/* The caller must hold the write lock of @runlist. */
+static inline void ntfs_runlist_touch(struct runlist *runlist)
+{
+	WRITE_ONCE(runlist->seq, READ_ONCE(runlist->seq) + 1);
 }
 
 enum {
@@ -67,6 +78,8 @@ enum {
 
 void ntfs_runlist_install(struct runlist *runlist,
 			  struct runlist_element *rl);
+void ntfs_runlist_install_mapped(struct runlist *runlist,
+				 struct runlist_element *rl);
 
 struct runlist_element *ntfs_runlists_merge(struct runlist *d_runlist,
 		struct runlist_element *srl, size_t s_rl_count,
-- 
2.25.1

