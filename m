Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119528;
	b=i5wyM0miOmwDKjOVyOP07Un5XUd/Z5vT8XBf8kDHLOHEW4zP8Nc8mcxNWn4uMA2N1cIT
	 K1yo2IIrVLiFq13gd7CkbbcrYkUQI5lGLjBEJ4hN7pM9wxiolJYTrVMZzEnGdTu7m0seN
	 KrZgUVLRcsTa25rL9HBJ/XElfjvkDq/a8wnE40qtQ3AbzexB2XzRimJ2fM2rnFq04Ai2P
	 seZMHMY980WkBjaAXeRYBWQ8R7BmzihAxRhiRw5cFk4YKMazr7saRTe7jFRTVPcvl9ArT
	 0r/qrt2Akly0WRzqSRjOKn5P9C2DaEDHac4geehEpa5mAbFIeSuJR/jVoO8jfu+Tg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119528;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=4y2o+vkPKfryneq9/WD7wagq389kl32Plc4uYpJpnzk=;
	b=hQKL83eBYYJKDVh8cerTaWnddjv9g6vS6BJj28gxzjxrvIGsgrOBrdSN1J2dL/nkmJVi
	 9Akazzb6Da0ZomeuRHUs2IakaNNNef5BxIIiMXelj7aERqXjCv1D59/NBPJbIUBUXM7CS
	 J5+Zv3iJ4bz0pdXBbCGPtohzeb9xde5rtzFq44SzmJHcdpGY6olLDaoqA3a2VSlKthTqS
	 S6xbMhibrSpjbmeJcvyDoG0c3vnExjkBiXeR6KqB85ZK1ejyhbSAMuGmNtAgyMTzdHw8m
	 IfpvkqVbsxxF+78y0XWSV7xgo78mdmwOR63RFt60TECqqJWhbZSu7s/xqViKx025ZnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=DmZMlZhK;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5968B606A320;
	Thu, 24 Dec 2026 13:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5968B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=DmZMlZhK
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 0B26D1D06;
	Thu, 24 Dec 2026 13:39:22 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=DmZMlZhK;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 880BA1CC;
	Thu, 24 Dec 2026 13:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119525;
	bh=4y2o+vkPKfryneq9/WD7wagq389kl32Plc4uYpJpnzk=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=DmZMlZhKoz+RwpTcdZprrmITkc2qQeQbUObQF+6qq8tK9ciWCcAGcVGmVPGqNC480
	 K77oDNyn9bPzLzxQEtF0Mg+ixoQGpiQSxV7ObHc/YIxpWJWrQOnUxnDUf9urNEfvPs
	 qBzkA729KzLopDgPHsEzzSh/6D8T2hhWwkkJyaq8=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:44 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 04/10] fs/ntfs3: support fiemap for compressed files
Date: Thu, 24 Dec 2026 14:38:19 +0100
Message-ID: <20261224133825.4748-5-almaz.alexandrovich@paragon-software.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224133825.4748-1-almaz.alexandrovich@paragon-software.com>
References: <20261224133825.4748-1-almaz.alexandrovich@paragon-software.com>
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
Content-Type: text/plain
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

ntfs_fiemap() returns -EOPNOTSUPP for compressed files. As a result,
tools such as filefrag cannot show the layout of these files.

ntfs3 represents a compressed frame with the virtual COMPRESSED_LCN.
The LCN of a compressed frame does not map file data directly, so it
must never be used as a plain block mapping.

Add fiemap support for compressed files:

  - Add run_lookup_entry_cmpr(). It classifies the frame that contains
    a given VCN using only the cached runs. It returns the frame as a
    hole, as uncompressed data, or as COMPRESSED_LCN. It is a
    simplified version of attr_is_frame_compressed(). It returns false
    if the runs for the frame are not loaded or the layout is
    unexpected. The caller then falls back to the slow path.

  - Use run_lookup_entry_cmpr() in the fast (cached) path of
    attr_data_get_block() and attr_data_get_block_locked() for
    compressed files. Previously the fast path returned the raw LCN of
    a cached run without checking whether the frame was compressed.

  - In ntfs_iomap_begin(), report a compressed frame as IOMAP_MAPPED
    with the special address COMPRESSED_LBO when IOMAP_REPORT is set.
    For all other operations a compressed frame still returns
    -EOPNOTSUPP.

  - iomap cannot express FIEMAP_EXTENT_ENCODED. After iomap_fiemap()
    returns, ntfs_fiemap() scans the extents it produced and sets
    FIEMAP_EXTENT_ENCODED on every extent whose fe_physical is
    COMPRESSED_LBO.

User-visible change: FS_IOC_FIEMAP now works on compressed files.
Compressed frames are reported with FIEMAP_EXTENT_ENCODED, and their
fe_physical is not a real disk address.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/attrib.c  | 20 ++++++++++---
 fs/ntfs3/file.c    | 27 ++++++++++++-----
 fs/ntfs3/inode.c   | 17 +++++------
 fs/ntfs3/ntfs.h    |  1 +
 fs/ntfs3/ntfs_fs.h |  2 ++
 fs/ntfs3/run.c     | 75 ++++++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 122 insertions(+), 20 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 84feeb32ed54..66b0dd165972 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -930,8 +930,14 @@ int attr_data_get_block(struct ntfs_inode *ni, CLST vcn, CLST clen, CLST *lcn,
 	}
 	up_read(&ni->file.run_lock);
 
-	if (*len && (*lcn != SPARSE_LCN || !new))
-		return 0; /* Fast normal way without allocation. */
+	if (*len && (*lcn != SPARSE_LCN || !new)) {
+		if (!is_compressed(ni) ||
+		    (run_lookup_entry_cmpr(&ni->file.run, vcn, lcn, len) &&
+		     *len && (*lcn != SPARSE_LCN || !new))) {
+			/* Use cached pair [lcn + len). */
+			return 0;
+		}
+	}
 
 	/* No cluster in cache or we need to allocate cluster in hole. */
 	ni_lock(ni);
@@ -973,8 +979,14 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 		*len = 0;
 
 	if (*len) {
-		if (*lcn != SPARSE_LCN || !new)
-			goto out; /* normal way without allocation. */
+		if (*lcn != SPARSE_LCN || !new) {
+			if (!is_compressed(ni) ||
+			    (run_lookup_entry_cmpr(&ni->file.run, vcn, lcn,
+						   len) &&
+			     *len && (*lcn != SPARSE_LCN || !new))) {
+				goto out; /* normal way without allocation. */
+			}
+		}
 		if (clen > *len)
 			clen = *len;
 	}
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index e1357f190df0..33731302c094 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1471,13 +1471,6 @@ int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 	if (unlikely(is_bad_ni(ni)))
 		return -EINVAL;
 
-	if (is_compressed(ni)) {
-		/* Unfortunately cp -r incorrectly treats compressed clusters. */
-		ntfs_inode_warn(inode,
-				"fiemap is not supported for compressed file");
-		return -EOPNOTSUPP;
-	}
-
 	if (S_ISDIR(inode->i_mode)) {
 		/* TODO: add support for dirs (ATTR_ALLOC). */
 		ntfs_inode_warn(inode,
@@ -1495,6 +1488,26 @@ int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 	err = iomap_fiemap(inode, fieinfo, start, len, &ntfs_iomap_ops);
 
 	inode_unlock_shared(inode);
+
+	/*
+	 * iomap_fiemap does not process FIEMAP_EXTENT_ENCODED.
+	 * Correct extents for compressed files after iomap_fiemap.
+	 */
+	if (!err && fieinfo->fi_extents_mapped && is_compressed(ni)) {
+		u64 lbo;
+		u32 k, fe_flags;
+		struct fiemap_extent __user *fe = fieinfo->fi_extents_start;
+
+		for (k = 0; k < fieinfo->fi_extents_mapped; k++, fe++) {
+			get_user(lbo, &fe->fe_physical);
+			if (lbo == COMPRESSED_LBO) {
+				get_user(fe_flags, &fe->fe_flags);
+				fe_flags |= FIEMAP_EXTENT_ENCODED;
+				put_user(fe_flags, &fe->fe_flags);
+			}
+		}
+	}
+
 	return err;
 }
 
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index b0b2578463bc..974282f8e8d3 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1033,11 +1033,14 @@ static int ntfs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 	iomap->length = ((loff_t)clen << cluster_bits) - off;
 
 	if (lcn == COMPRESSED_LCN) {
-		/* should never be here. */
-		return -EOPNOTSUPP;
-	}
-
-	if (lcn == DELALLOC_LCN) {
+		if (!(flags & IOMAP_REPORT)) {
+			/* should never be here. */
+			return -EOPNOTSUPP;
+		}
+		/* special value for report. */
+		iomap->addr = COMPRESSED_LBO;
+		iomap->type = IOMAP_MAPPED;
+	} else if (lcn == DELALLOC_LCN) {
 		iomap->type = IOMAP_DELALLOC;
 		iomap->addr = IOMAP_NULL_ADDR;
 	} else {
@@ -1051,10 +1054,6 @@ static int ntfs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		if (lcn == SPARSE_LCN) {
 			iomap->addr = IOMAP_NULL_ADDR;
 			iomap->type = IOMAP_HOLE;
-			//			if (IOMAP_ZERO == flags && !off) {
-			//				iomap->length = (endbyte - offset) &
-			//						sbi->cluster_mask_inv;
-			//			}
 		} else if (endbyte <= ni->i_valid) {
 			iomap->type = IOMAP_MAPPED;
 		} else if (offset < ni->i_valid) {
diff --git a/fs/ntfs3/ntfs.h b/fs/ntfs3/ntfs.h
index 4589b16329c9..8d5c18d5e741 100644
--- a/fs/ntfs3/ntfs.h
+++ b/fs/ntfs3/ntfs.h
@@ -83,6 +83,7 @@ typedef u32 CLST;
 /* Below is virtual (not on-disk) values. */
 #define RESIDENT_LCN   ((CLST)-2)
 #define COMPRESSED_LCN ((CLST)-3)
+#define COMPRESSED_LBO ((u64)-3)
 #define EOF_LCN       ((CLST)-4)
 #define DELALLOC_LCN   ((CLST)-5)
 
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index ae8541f5f734..3ed6af7bd546 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -886,6 +886,8 @@ static inline void mi_get_ref(const struct mft_inode *mi, struct MFT_REF *ref)
 /* Globals from run.c */
 bool run_lookup_entry(const struct runs_tree *run, CLST vcn, CLST *lcn,
 		      CLST *len, size_t *index);
+bool run_lookup_entry_cmpr(const struct runs_tree *run, CLST vcn, CLST *lcn,
+			   CLST *len);
 bool run_lookup_entry_da(const struct runs_tree *run,
 			 const struct runs_tree *run_da, CLST vcn, CLST *lcn,
 			 CLST *len);
diff --git a/fs/ntfs3/run.c b/fs/ntfs3/run.c
index 6e3ef89fc666..54607ded9931 100644
--- a/fs/ntfs3/run.c
+++ b/fs/ntfs3/run.c
@@ -223,6 +223,81 @@ bool run_lookup_entry(const struct runs_tree *run, CLST vcn, CLST *lcn,
 	return true;
 }
 
+/*
+ * Compressed files use NTFS_LZNT_CLUSTERS(==16) clusters frame.
+ * This code is simplified version of 'attr_is_frame_compressed'
+ * assumed all runs are loaded
+ */
+bool run_lookup_entry_cmpr(const struct runs_tree *run, CLST vcn, CLST *lcn,
+			   CLST *len)
+{
+	size_t idx;
+	const struct ntfs_run *r;
+	CLST slen, dlen;
+	const CLST dvcn = vcn & (NTFS_LZNT_CLUSTERS - 1);
+	bool sp;
+
+	if (!run_lookup_entry(run, vcn & ~(u64)(NTFS_LZNT_CLUSTERS - 1), lcn,
+			      len, &idx)) {
+		/* not loaded. Try slow way. */
+		return false;
+	}
+
+	if (*lcn == SPARSE_LCN) {
+		sp = true;
+		slen = *len;
+		dlen = 0;
+	} else {
+		sp = false;
+		slen = 0;
+		dlen = *len;
+	}
+
+	while (dlen + slen < NTFS_LZNT_CLUSTERS) {
+		if (++idx >= run->count) {
+			/* not loaded. */
+			return false;
+		}
+
+		r = run->runs + idx;
+
+		/* TODO: check 16 clusters frame for all cases:
+		 *  (1): |sparse| |sparse| ...    - ok
+		 *  (2): |data|   |data| ...      - ok
+		 *  (3): |data|   |sparse| ...    - ok
+		 *  (4): |data|   |sparse| |data| - fail
+		 *  (5): |sparse| |data|          - fail
+		 */
+
+		if (r->lcn == SPARSE_LCN) {
+			slen += r->len;
+		} else {
+			if (sp) {
+				/* case (5)*/
+				return false;
+			}
+			dlen += r->len;
+		}
+	}
+
+	/* We have full frame position. */
+	if (!dlen) {
+		/* case (1) */
+		*lcn = SPARSE_LCN;
+		*len = slen - dvcn;
+	} else if (!slen) {
+		/* case (2) */
+		if (dvcn)
+			return run_lookup_entry(run, vcn, lcn, len, NULL);
+		/* lcn and len already filled. */
+	} else {
+		/* case (3) */
+		*lcn = COMPRESSED_LCN;
+		*len = NTFS_LZNT_CLUSTERS - dvcn;
+	}
+	return true;
+}
+
 /*
  * run_overlaps
  *
-- 
2.43.0

