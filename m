Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798895924;
	b=nmz4sRH4X1/8RkRmk6nFHR/EuJCNMC9/ZFsDi/DTpY6r6WYocFbAUPj00+G3BIuictZw
	 eiYtDd310BQ8ivUFSU9plV9AISUBgPPUVgInfGzGZ8GNEwbXC1p4tX/UK2dCG9LVOcWSw
	 Q0uP/yG2Gj0uNsKEDK9snyDxTfEJmpZouQ9jubd8OHTZhC/IZG5Zvu9CNuhraadyrnShB
	 ninWSdCryU8yu1rAoJR0SKHU54MnS4T1uEqvqRFjVuvPlFlP1udg+hd+5Y9SG+vitKxV3
	 WrSKIj+n+zxAmLgtsJ4sRSxfC7fPQuqCdfMpJQuSGDZUbqoWj7YkAur2mJYy9dIwMjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895924;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u5petEVszXaLZxNokIN+zbm9m2hTfidmyKLK8mSX8zY=;
	b=oTMv99i7JnKLQve8XEIkjsmGz7hED+rHo74GppNa8girF1+0dmqF19isfjE5tcoVIl2d
	 IcGbSXy/DNduDBD6VOjO95HuDPNMQyDjbpMTp2QzBgBFIs2F/HSG3w7ptr84j0XVmdz2S
	 2yFlp1p0TC4gcXcyXl/cU49zIgHOiPSObApU4jLdGsWK12TdO3QmV8x3McQpcDdNIpvs7
	 wh6lHemygzB1OqKfDLGLHK2OTR9HZtPaiYUY7R4QBraHqo20fejuFwIn7ZpY53iJ3jMWv
	 fqOBgBEkZXHya7pmyLOSvtI/O4vHODLALwKxJ4TFujuXubGVqZzzX/oa/roYe6/gu9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PR+UvKLB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53053606A6AE;
	Sat,  2 Jan 2027 13:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PR+UvKLB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798895924;
	b=D31PdsMLW4TIHZH81v1qDQb6UgHBa+JQ1HMVeKQ0jsxB8HldyJZfNfahgbH76V1XJ52R
	 IwGNo69nDzrEd0JcTF/giJK8QssSsWsP7mXL6fBNLpWlcWfuPFr7pk9ZPSozKL6IQCDpC
	 fSsn4CmFkwt2rBTfUM4Zq3oTIJgI35LAum0gNwIT4WrObvVSKUX4PWul1rA/qsN1Olw4R
	 WpuO+wjQPWnmC+QHiduiU3xSwJAirid0oeFjHHTlWIAVIVdyb1aMAaRtPA0l+yDd7O/I1
	 ZR0kzva2rivsna94xumN9OMk92KCGnVL75Xc1W/AcedotJrBlu1Txzy9YW0tUs8FfjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798895924;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u5petEVszXaLZxNokIN+zbm9m2hTfidmyKLK8mSX8zY=;
	b=y1mEQHiVxj49uR5na72aQKt+/FFbqJwHokrZeHB4vtCRpAHSfPfC+VDS5cpjuHFOe8gm
	 bOf+pvgVuRMBPS9pEVktIB+AA8CaCZz4jFobrN4+MVRxvtqWliE3sNVAscOj71jvzJF4d
	 7raDjqmOCQnjDVJIM2/sTQkmtZh/HlkL2O77goUqoHRZFCtGnl8WDbUpNiWjwl+m8mPxo
	 A4QcElxywMPq3jdGx3SSGYbM95HHV7e9FJ2htvg98w4WQo9xk/qcNtMsLO443wTRVgqwr
	 GvNFa08JXV0POyNegwh+BIm7xoArvrqllwKzpmYCLbVMEgLSSlLw/hISFjzFVSzJihQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3931E1F000C4;
	Sat,  2 Jan 2027 13:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895924;
	bh=u5petEVszXaLZxNokIN+zbm9m2hTfidmyKLK8mSX8zY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PR+UvKLB/LtGTFGSyl6ZNyt9lK8tupOxyJaYV7JY17Ogr4HZGPvxHDanm0XxR1d+a
	 0GMzQES8cto1fvWVEEGM7yAACaMnJUFzZAy8/R5RlI3+4628iTN2ZLnA1+eAwEFR2k
	 JBX9GVYHGdY7NSCPqB2z5BxlU4NoYxSdWsnX22qSHW3o2p+N/OtLIAblMeCWxkRQuv
	 CahVlYe6g9NfjaieJb1gU32iphLooRloVzYf7yz1K/gQsnu9qVHQM9GStewtsLPxbg
	 0oUuY6t20CZQCrRic0INMSkCbuTU/vAT+IFzlSPajNXliD2IDSOmF/iW1TT7JUOW7k
	 qmlL7umVf6/BA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BECEA595BB;
	Sat,  2 Jan 2027 13:18:41 +0000 (UTC)
From: Thomas Meng via B4 Relay <devnull+txm20.cantab.ac.uk@kernel.org>
Date: Sat, 02 Jan 2027 13:18:38 +0000
Subject: [PATCH 6/9] xfs: wait for direct reads before CoW replaces their
 blocks
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-xfs-cow-freed-blocks-v1-6-19cd3a306c5c@cantab.ac.uk>
References: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
In-Reply-To: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 John Garry <john.garry@linux.dev>, Eddie Susalla <ejsusalla@gmail.com>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Willy Tarreau <w@1wt.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798895917; l=21981;
 i=txm20@cantab.ac.uk; s=xfs-series; h=from:subject:message-id;
 bh=WAQmplJI32Moxq0Ff7H2dJHUbSb1rjtzfbTUwVLTVaM=;
 b=3Ak+XrHAwoebVCRX2TzfeDpMgQBIqA/V6KQ+dHKqAhwQ6UppGOPW5UmSkRWkrgcdiRr8ZOjzL
 xjKMUPb6vRgDlhxtnsY0TjBuHjU8HW3Ac/eVR4ntNrh7iOGyrgEjUfF
X-Developer-Key: i=txm20@cantab.ac.uk; a=ed25519;
 pk=o3aPPy28tuG4WyITSANXyCc/wwDcWQ5hSlgPJwdntVk=
X-Endpoint-Received: by B4 Relay for txm20@cantab.ac.uk/xfs-series with
 auth_id=2094
X-Original-From: Thomas Meng <txm20@cantab.ac.uk>
Reply-To: txm20@cantab.ac.uk
Content-Transfer-Encoding: 7bit

From: Thomas Meng <txm20@cantab.ac.uk>

Direct reads look up their blocks under the ILOCK, and use them after
dropping it. If a CoW moves the file to new blocks in the meantime, the
old ones can be freed and given to another file, or the file that they
were shared with overwrites them in place. The read then returns data that
was never in this file.

That can happen before the bio is submitted, and also after that, while it
is still queued in the block layer. So only checking the mapping again
before submission isn't enough.

The end of a CoW can't wait for i_dio_count to drop, as it can be part of
the completion of a direct write. And it must not wait for reads that
still have to pin the memory of the caller, as that can fault, and a page
fault can in turn wait for writeback.

So keep a list of the reads that are in flight. Add a read to it right
before it is submitted, when its memory has been pinned. Blocks that were
replaced before that are noticed with the sequence counter of the data
fork, and looked up again. Before a CoW replaces the blocks of a range, it
holds back new reads of this range and waits for those on the list.

That can take a while if the block layer holds back a read, for example
because of a cgroup limit. The completion of direct writes already waits
for reads into the page cache in the same way, when it invalidates the
page cache.

While a read is on the list, a CoW can be waiting for it. So don't leave
these reads in the plug of the caller, and don't let their completion
depend on somebody who polls for it.

If the blocks that were looked up again aren't contiguous any more, read
them piece by piece into bounce buffers, and then copy the data. That is
rare, and the pages of the caller can't be used for it if XFS has to
verify protection information, as they aren't stable.

This is only needed for reflink files. The blocks of all other files don't
change while there is direct I/O in flight, so these keep the fast path
for small reads.

Zoned devices are not covered, they never write in place and reuse blocks
in a different way. DAX isn't covered either. There, read() copies the
data itself instead of submitting anything.

Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork after copy-write")
Cc: <stable@vger.kernel.org> # v4.9
Signed-off-by: Thomas Meng <txm20@cantab.ac.uk>
---
 fs/xfs/xfs_aops.c    |   2 +-
 fs/xfs/xfs_file.c    |  16 ++--
 fs/xfs/xfs_icache.c  |   2 +
 fs/xfs/xfs_inode.h   |   7 ++
 fs/xfs/xfs_ioend.c   | 246 +++++++++++++++++++++++++++++++++++++++++++++++++--
 fs/xfs/xfs_ioend.h   |   2 +-
 fs/xfs/xfs_reflink.c | 154 +++++++++++++++++++++++++++++++-
 fs/xfs/xfs_reflink.h |  19 ++++
 8 files changed, 430 insertions(+), 18 deletions(-)

diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
index df004bc02..856ab6f01 100644
--- a/fs/xfs/xfs_aops.c
+++ b/fs/xfs/xfs_aops.c
@@ -598,7 +598,7 @@ xfs_bio_submit_read(
 	const struct iomap_iter		*iter,
 	struct iomap_read_folio_ctx	*ctx)
 {
-	xfs_ioend_submit_read(iter->inode, ctx->read_ctx);
+	xfs_ioend_submit_read(iter, ctx->read_ctx);
 	ctx->read_ctx = NULL;
 }
 
diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index b8ba443a0..0625122dd 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -171,19 +171,20 @@ xfs_ilock_iocb_for_write(
 
 /*
  * Bounce buffering dio reads need a user context to copy back the data.
- * Use an ioend to provide that.
+ * Use an ioend to provide that.  It is also used to keep track of reads if CoW
+ * could replace the blocks.
  */
 static void
-xfs_dio_read_bounce_submit_io(
+xfs_dio_read_ioend_submit_io(
 	const struct iomap_iter	*iter,
 	struct bio		*bio,
 	loff_t			file_offset)
 {
-	xfs_ioend_submit_read(iter->inode, bio);
+	xfs_ioend_submit_read(iter, bio);
 }
 
-static const struct iomap_dio_ops xfs_dio_read_bounce_ops = {
-	.submit_io	= xfs_dio_read_bounce_submit_io,
+static const struct iomap_dio_ops xfs_dio_read_ioend_ops = {
+	.submit_io	= xfs_dio_read_ioend_submit_io,
 	.bio_set	= &iomap_ioend_bioset,
 	.submit_flags	= IOMAP_SUBMIT_F_IOEND,
 };
@@ -251,9 +252,10 @@ xfs_file_dio_read(
 	ret = xfs_ilock_iocb(iocb, XFS_IOLOCK_SHARED);
 	if (ret)
 		return ret;
-	if (mapping_stable_writes(iocb->ki_filp->f_mapping)) {
+	if (mapping_stable_writes(iocb->ki_filp->f_mapping) ||
+	    xfs_reflink_tracks_reads(ip)) {
 		ret = iomap_dio_rw(iocb, to, xfs_read_iomap_next,
-				&xfs_dio_read_bounce_ops, 0, NULL, 0);
+				&xfs_dio_read_ioend_ops, 0, NULL, 0);
 	} else {
 		ret = iomap_dio_read_simple(iocb, to, xfs_read_simple_begin);
 		if (ret == -ENOTBLK)
diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
index de8be344e..06aeae0c9 100644
--- a/fs/xfs/xfs_icache.c
+++ b/fs/xfs/xfs_icache.c
@@ -122,6 +122,8 @@ xfs_inode_alloc(
 	ip->i_checked = 0;
 	INIT_WORK(&ip->i_ioend_work, xfs_end_io);
 	INIT_LIST_HEAD(&ip->i_ioend_list);
+	INIT_LIST_HEAD(&ip->i_cow_reads);
+	INIT_LIST_HEAD(&ip->i_cow_ranges);
 	spin_lock_init(&ip->i_ioend_lock);
 	ip->i_next_unlinked = NULLAGINO;
 	ip->i_prev_unlinked = 0;
diff --git a/fs/xfs/xfs_inode.h b/fs/xfs/xfs_inode.h
index b16eee99b..51bb75972 100644
--- a/fs/xfs/xfs_inode.h
+++ b/fs/xfs/xfs_inode.h
@@ -98,6 +98,13 @@ typedef struct xfs_inode {
 	spinlock_t		i_ioend_lock;
 	struct work_struct	i_ioend_work;
 	struct list_head	i_ioend_list;
+
+	/*
+	 * Reads in flight, and ranges that CoW is about to replace the blocks
+	 * of.  Both are protected by i_ioend_lock.
+	 */
+	struct list_head	i_cow_reads;
+	struct list_head	i_cow_ranges;
 } xfs_inode_t;
 
 static inline bool xfs_inode_on_unlinked_list(const struct xfs_inode *ip)
diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
index 900e9593e..392bb2c3c 100644
--- a/fs/xfs/xfs_ioend.c
+++ b/fs/xfs/xfs_ioend.c
@@ -10,6 +10,7 @@
 #include "xfs_trans_resv.h"
 #include "xfs_mount.h"
 #include "xfs_inode.h"
+#include "xfs_bmap.h"
 #include "xfs_iomap.h"
 #include "xfs_trace.h"
 #include "xfs_bmap_util.h"
@@ -48,12 +49,14 @@ static void
 xfs_end_bio_bounced(
 	struct bio		*bio)
 {
+	struct iomap_ioend	*ioend = iomap_ioend_from_bio(bio);
+
 	/*
 	 * Just complete the original ioends as all verification is done by the
 	 * end_io handlers for the clone bio(s).
 	 */
-	iomap_finish_ioends(iomap_ioend_from_bio(bio),
-			blk_status_to_errno(bio->bi_status));
+	xfs_reflink_read_done(XFS_I(ioend->io_inode), ioend);
+	iomap_finish_ioends(ioend, blk_status_to_errno(bio->bi_status));
 }
 
 static void
@@ -117,19 +120,54 @@ xfs_end_io_read(
 		}
 	}
 
+	xfs_reflink_read_done(ip, ioend);
 	iomap_finish_ioends(ioend, error);
 }
 
-void
-xfs_ioend_submit_read(
-	struct inode		*inode,
+/*
+ * Complete a read that only uses an ioend to keep track of it.  Unlike the
+ * other end_io handlers, this one doesn't need task context.
+ */
+static void
+xfs_end_bio_tracked(
 	struct bio		*bio)
 {
-	struct xfs_inode	*ip = XFS_I(inode);
 	struct iomap_ioend	*ioend = iomap_ioend_from_bio(bio);
+	struct folio_iter	fi;
+
+	xfs_reflink_read_done(XFS_I(ioend->io_inode), ioend);
+
+	if (ioend->io_flags & IOMAP_IOEND_DIRECT) {
+		iomap_dio_bio_end_io(bio);
+		return;
+	}
+
+	/* Errors have to be reported from task context, though. */
+	if (bio->bi_status && bio_complete_in_task(bio))
+		return;
+	bio_for_each_folio_all(fi, bio)
+		iomap_finish_folio_read(fi.folio, fi.offset, fi.length,
+				blk_status_to_errno(bio->bi_status));
+	bio_put(bio);
+}
+
+static void
+xfs_ioend_submit_read_bio(
+	struct iomap_ioend	*ioend)
+{
+	struct bio		*bio = &ioend->io_bio;
+	struct xfs_inode	*ip = XFS_I(ioend->io_inode);
+
+	/* Only used for tracking? */
+	if (!mapping_stable_writes(ioend->io_inode->i_mapping)) {
+		bio->bi_end_io = xfs_end_bio_tracked;
+		submit_bio(bio);
+		return;
+	}
 
 	if ((ioend->io_flags & IOMAP_IOEND_DIRECT) &&
 	    READ_ONCE(ip->i_mount->m_read_bounce) == XFS_READ_BOUNCE_ALWAYS) {
+		bio->bi_end_io = xfs_end_bio_bounced;
 		iomap_bounce_read(ioend, bdev_logical_block_size(bio->bi_bdev),
 				xfs_bounce_submit_ioend);
 		return;
@@ -142,6 +180,202 @@ xfs_ioend_submit_read(
 	submit_bio(bio);
 }
 
+/*
+ * Find the blocks for a part of a tracked read.  Reduces @len if they aren't
+ * contiguous.
+ */
+static int
+xfs_ioend_map_read(
+	struct xfs_inode	*ip,
+	loff_t			offset,
+	unsigned int		*len,
+	sector_t		*sector)
+{
+	struct xfs_mount	*mp = ip->i_mount;
+	xfs_fileoff_t		offset_fsb = XFS_B_TO_FSBT(mp, offset);
+	xfs_fileoff_t		end_fsb = XFS_B_TO_FSB(mp, offset + *len);
+	struct xfs_bmbt_irec	imap;
+	int			nimaps = 1;
+	unsigned int		lockmode;
+	int			error;
+
+	if (xfs_is_shutdown(mp))
+		return -EIO;
+
+	lockmode = xfs_ilock_data_map_shared(ip);
+	error = xfs_bmapi_read(ip, offset_fsb, end_fsb - offset_fsb, &imap,
+			&nimaps, 0);
+	xfs_iunlock(ip, lockmode);
+	if (error)
+		return error;
+
+	/*
+	 * CoW only ever replaces written blocks with other written ones, and
+	 * our callers hold a lock that keeps out everything else.  The only
+	 * exception is the read that uprobes does, which can race with punching
+	 * a hole.
+	 */
+	if (!xfs_bmap_is_written_extent(&imap))
+		return -EIO;
+
+	*len = min_t(loff_t, *len, XFS_FSB_TO_B(mp, imap.br_startoff +
+				imap.br_blockcount) - offset);
+	*sector = xfs_fsb_to_db(ip, imap.br_startblock) +
+			BTOBBT(offset - XFS_FSB_TO_B(mp, offset_fsb));
+	return 0;
+}
+
+/*
+ * Read from blocks that aren't contiguous.
+ *
+ * That only happens if CoW has replaced them since the bio was built, so don't
+ * bother doing this asynchronously.
+ */
+static int
+xfs_ioend_read_extents(
+	struct iomap_ioend	*ioend)
+{
+	struct bio		*bio = &ioend->io_bio;
+	loff_t			offset = ioend->io_offset;
+	int			error = 0;
+
+	while (!error && bio->bi_iter.bi_size) {
+		struct iomap_ioend	part;
+		unsigned int		len = bio->bi_iter.bi_size;
+		sector_t		sector;
+
+		error = xfs_ioend_map_read(XFS_I(ioend->io_inode), offset, &len,
+				&sector);
+		if (error)
+			break;
+		error = bio_init_clone(bio->bi_bdev, &part.io_bio, bio,
+				GFP_NOFS);
+		if (error)
+			break;
+
+		/* An ioend can't start in the middle of the bvec array. */
+		part.io_bio.bi_io_vec += bio->bi_iter.bi_idx;
+		part.io_bio.bi_iter.bi_idx = 0;
+		part.io_bio.bi_iter.bi_sector = sector;
+		part.io_bio.bi_iter.bi_size = len;
+		part.io_bvec_offset = bio->bi_iter.bi_offset;
+		part.io_sector = sector;
+		part.io_size = len;
+
+		if (ioend->io_flags & IOMAP_IOEND_INTEGRITY)
+			fs_bio_integrity_alloc(&part.io_bio);
+		error = submit_bio_wait(&part.io_bio);
+		if (bio_integrity(&part.io_bio)) {
+			if (!error)
+				error = iomap_ioend_integrity_verify(&part);
+			fs_bio_integrity_free(&part.io_bio);
+		}
+		bio_uninit(&part.io_bio);
+
+		bio_advance(bio, len);
+		offset += len;
+	}
+	return error;
+}
+
+static void
+xfs_bounce_read_extents(
+	struct iomap_ioend	*ioend)
+{
+	int			error = xfs_ioend_read_extents(ioend);
+
+	iomap_bounce_read_end_io(ioend, ioend->io_bio.bi_private, error);
+}
+
+/*
+ * Look up the blocks for a tracked read again, and submit it.
+ */
+static void
+xfs_ioend_resubmit_read(
+	struct iomap_ioend	*ioend)
+{
+	struct bio		*bio = &ioend->io_bio;
+	unsigned int		len = ioend->io_size;
+	int			error;
+
+	error = xfs_ioend_map_read(XFS_I(ioend->io_inode), ioend->io_offset,
+			&len, &ioend->io_sector);
+	if (!error && len == ioend->io_size) {
+		bio->bi_iter.bi_sector = ioend->io_sector;
+		xfs_ioend_submit_read_bio(ioend);
+		return;
+	}
+
+	/* The data is verified piece by piece, and that needs stable pages. */
+	if (!error && (ioend->io_flags & IOMAP_IOEND_DIRECT)) {
+		bio->bi_end_io = xfs_end_bio_bounced;
+		iomap_bounce_read(ioend, bdev_logical_block_size(bio->bi_bdev),
+				xfs_bounce_read_extents);
+		return;
+	}
+
+	if (!error)
+		error = xfs_ioend_read_extents(ioend);
+	bio_endio_status(bio, errno_to_blk_status(error));
+}
+
+/*
+ * Submit a read, and keep CoW from replacing the blocks until it is done.
+ */
+static void
+xfs_ioend_submit_tracked_read(
+	const struct iomap_iter	*iter,
+	struct iomap_ioend	*ioend)
+{
+	struct xfs_inode	*ip = XFS_I(iter->inode);
+	struct bio		*bio = &ioend->io_bio;
+	bool			nowait = iter->flags & IOMAP_NOWAIT;
+	unsigned int		nofs_flag;
+
+	bio->bi_end_io = xfs_end_bio_tracked;
+
+	/*
+	 * CoW might have to wait for this read.  So don't leave it in a plug
+	 * while the caller prepares more I/O, and don't rely on somebody
+	 * polling for the completion.
+	 */
+	if (current->plug)
+		blk_finish_plug(current->plug);
+	bio_clear_polled(bio);
+
+	if (!xfs_reflink_read_start(ip, ioend, nowait)) {
+		bio_wouldblock_error(bio);
+		return;
+	}
+
+	/*
+	 * If the extents have changed since the iomap was looked up, we might
+	 * have the wrong blocks.
+	 */
+	nofs_flag = memalloc_nofs_save();
+	if (iter->iomap.validity_cookie ==
+	    xfs_iomap_inode_sequence(ip, iter->iomap.flags))
+		xfs_ioend_submit_read_bio(ioend);
+	else if (nowait)
+		bio_wouldblock_error(bio);
+	else
+		xfs_ioend_resubmit_read(ioend);
+	memalloc_nofs_restore(nofs_flag);
+}
+
+void
+xfs_ioend_submit_read(
+	const struct iomap_iter	*iter,
+	struct bio		*bio)
+{
+	struct iomap_ioend	*ioend = iomap_ioend_from_bio(bio);
+
+	if (xfs_reflink_tracks_reads(XFS_I(iter->inode)))
+		xfs_ioend_submit_tracked_read(iter, ioend);
+	else
+		xfs_ioend_submit_read_bio(ioend);
+}
+
 static void
 xfs_end_ioend_write_zoned(
 	struct iomap_ioend	*ioend)
diff --git a/fs/xfs/xfs_ioend.h b/fs/xfs/xfs_ioend.h
index 684ca93ee..df2675d12 100644
--- a/fs/xfs/xfs_ioend.h
+++ b/fs/xfs/xfs_ioend.h
@@ -12,6 +12,6 @@ static inline bool xfs_ioend_is_append(struct iomap_ioend *ioend)
 }
 
 void xfs_end_bio(struct bio *bio);
-void xfs_ioend_submit_read(struct inode *inode, struct bio *bio);
+void xfs_ioend_submit_read(const struct iomap_iter *iter, struct bio *bio);
 
 #endif /* __XFS_IOEND_H */
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 6ef2403b3..c832dc160 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -129,6 +129,12 @@
  * D: --RRRRRRrrSRRRRRRRR---
  * C: ------UU--UUU---------
  *
+ * Until then, reads go to the old blocks, and they don't hold any lock while
+ * they are in flight.  Once these blocks are unmapped they can be freed, or the
+ * file they were shared with can overwrite them in place, and a read that gets
+ * there after that would return somebody else's data.  So before remapping a
+ * range, hold back new reads and wait for the ones that are in flight.
+ *
  * Since the remapping operation can be applied to an arbitrary file
  * range, we record the need for the remap step as a flag in the ioend
  * instead of declaring a new IO type.  This is required for direct io
@@ -1066,6 +1072,138 @@ xfs_reflink_end_cow_extent(
 	return error;
 }
 
+/*
+ * A range that is about to be remapped.
+ */
+struct xfs_cow_range {
+	struct list_head	list;
+	loff_t			start;
+	loff_t			end;
+	atomic_t		nr_reads;	/* reads to wait for */
+};
+
+static inline bool
+xfs_cow_range_overlaps(
+	const struct xfs_cow_range	*range,
+	const struct iomap_ioend	*ioend)
+{
+	return ioend->io_offset < range->end &&
+	       ioend->io_offset + ioend->io_size > range->start;
+}
+
+/*
+ * Hold back new reads of a range, and wait for the ones that are in flight.
+ *
+ * Call this without the ILOCK, and not in a transaction, as the reads might
+ * need the ILOCK before they can be submitted.
+ */
+static void
+xfs_reflink_block_reads(
+	struct xfs_inode	*ip,
+	struct xfs_cow_range	*range,
+	xfs_fileoff_t		offset_fsb,
+	xfs_fileoff_t		end_fsb)
+{
+	struct iomap_ioend	*ioend;
+
+	range->start = XFS_FSB_TO_B(ip->i_mount, offset_fsb);
+	range->end = XFS_FSB_TO_B(ip->i_mount, end_fsb);
+	atomic_set(&range->nr_reads, 0);
+
+	spin_lock_irq(&ip->i_ioend_lock);
+	list_add_tail(&range->list, &ip->i_cow_ranges);
+	list_for_each_entry(ioend, &ip->i_cow_reads, io_list) {
+		if (xfs_cow_range_overlaps(range, ioend))
+			atomic_inc(&range->nr_reads);
+	}
+	spin_unlock_irq(&ip->i_ioend_lock);
+
+	wait_var_event(&range->nr_reads, !atomic_read(&range->nr_reads));
+}
+
+static void
+xfs_reflink_unblock_reads(
+	struct xfs_inode	*ip,
+	struct xfs_cow_range	*range)
+{
+	spin_lock_irq(&ip->i_ioend_lock);
+	list_del(&range->list);
+	wake_up_var_locked(&ip->i_cow_ranges, &ip->i_ioend_lock);
+	spin_unlock_irq(&ip->i_ioend_lock);
+}
+
+static bool
+xfs_reflink_try_read_start(
+	struct xfs_inode	*ip,
+	struct iomap_ioend	*ioend)
+{
+	struct xfs_cow_range	*range;
+	bool			blocked = false;
+
+	spin_lock_irq(&ip->i_ioend_lock);
+	list_for_each_entry(range, &ip->i_cow_ranges, list) {
+		if (xfs_cow_range_overlaps(range, ioend)) {
+			blocked = true;
+			break;
+		}
+	}
+	if (!blocked)
+		list_add_tail(&ioend->io_list, &ip->i_cow_reads);
+	spin_unlock_irq(&ip->i_ioend_lock);
+	return !blocked;
+}
+
+/*
+ * Keep CoW from replacing the blocks of a read until xfs_reflink_read_done().
+ *
+ * If it is about to do that already, wait for it, or return false if @nowait is
+ * set.  The blocks might have been replaced since they were looked up, so the
+ * caller has to check them again after this.
+ *
+ * Only call this when everything else is ready, in particular the memory to
+ * read into, as that can depend on user space.  Until the read is submitted,
+ * the caller must not wait for writeback, so it can only allocate memory in
+ * NOFS context.
+ */
+bool
+xfs_reflink_read_start(
+	struct xfs_inode	*ip,
+	struct iomap_ioend	*ioend,
+	bool			nowait)
+{
+	if (xfs_reflink_try_read_start(ip, ioend))
+		return true;
+	if (nowait)
+		return false;
+	wait_var_event(&ip->i_cow_ranges,
+			xfs_reflink_try_read_start(ip, ioend));
+	return true;
+}
+
+/*
+ * The read is done, or will not be submitted.  Does nothing if it wasn't
+ * started.  Can be called from interrupt context.
+ */
+void
+xfs_reflink_read_done(
+	struct xfs_inode	*ip,
+	struct iomap_ioend	*ioend)
+{
+	struct xfs_cow_range	*range;
+	unsigned long		flags;
+
+	if (list_empty(&ioend->io_list))
+		return;
+
+	spin_lock_irqsave(&ip->i_ioend_lock, flags);
+	list_del_init(&ioend->io_list);
+	list_for_each_entry(range, &ip->i_cow_ranges, list) {
+		if (xfs_cow_range_overlaps(range, ioend))
+			atomic_dec_and_wake_up(&range->nr_reads);
+	}
+	spin_unlock_irqrestore(&ip->i_ioend_lock, flags);
+}
+
 /*
  * Remap parts of a file's data fork after a successful CoW.
  */
@@ -1075,6 +1213,7 @@ xfs_reflink_end_cow(
 	xfs_off_t			offset,
 	xfs_off_t			count)
 {
+	struct xfs_cow_range		range;
 	xfs_fileoff_t			offset_fsb;
 	xfs_fileoff_t			end_fsb;
 	int				error = 0;
@@ -1084,6 +1223,8 @@ xfs_reflink_end_cow(
 	offset_fsb = XFS_B_TO_FSBT(ip->i_mount, offset);
 	end_fsb = XFS_B_TO_FSB(ip->i_mount, offset + count);
 
+	xfs_reflink_block_reads(ip, &range, offset_fsb, end_fsb);
+
 	/*
 	 * Walk forwards until we've remapped the I/O range.  The loop function
 	 * repeatedly cycles the ILOCK to allocate one transaction per remapped
@@ -1119,6 +1260,8 @@ xfs_reflink_end_cow(
 	while (end_fsb > offset_fsb && !error)
 		error = xfs_reflink_end_cow_extent(ip, &offset_fsb, end_fsb);
 
+	xfs_reflink_unblock_reads(ip, &range);
+
 	if (error)
 		trace_xfs_reflink_end_cow_error(ip, error, _RET_IP_);
 	return error;
@@ -1140,6 +1283,7 @@ xfs_reflink_end_atomic_cow(
 	xfs_fileoff_t			end_fsb;
 	int				error = 0;
 	struct xfs_mount		*mp = ip->i_mount;
+	struct xfs_cow_range		range;
 	struct xfs_trans		*tp;
 	unsigned int			resblks;
 
@@ -1155,10 +1299,12 @@ xfs_reflink_end_atomic_cow(
 	resblks = (end_fsb - offset_fsb) *
 			XFS_NEXTENTADD_SPACE_RES(mp, 1, XFS_DATA_FORK);
 
+	xfs_reflink_block_reads(ip, &range, offset_fsb, end_fsb);
+
 	error = xfs_trans_alloc(mp, &M_RES(mp)->tr_atomic_ioend, resblks, 0,
 			XFS_TRANS_RESERVE, &tp);
 	if (error)
-		return error;
+		goto out_unblock;
 
 	xfs_ilock(ip, XFS_ILOCK_EXCL);
 	xfs_trans_ijoin(tp, ip, 0);
@@ -1172,11 +1318,13 @@ xfs_reflink_end_atomic_cow(
 		goto out_cancel;
 	}
 	error = xfs_trans_commit(tp);
-	xfs_iunlock(ip, XFS_ILOCK_EXCL);
-	return error;
+	goto out_unlock;
 out_cancel:
 	xfs_trans_cancel(tp);
+out_unlock:
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
+out_unblock:
+	xfs_reflink_unblock_reads(ip, &range);
 	return error;
 }
 
diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
index 1310cc9fe..e51a799ce 100644
--- a/fs/xfs/xfs_reflink.h
+++ b/fs/xfs/xfs_reflink.h
@@ -6,6 +6,8 @@
 #ifndef __XFS_REFLINK_H
 #define __XFS_REFLINK_H 1
 
+struct iomap_ioend;
+
 /*
  * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
  * to do so when an inode has dirty cache or I/O in-flight, even if no shared
@@ -24,6 +26,23 @@ xfs_can_free_cowblocks(struct xfs_inode *ip)
 	return true;
 }
 
+/*
+ * Check if CoW can replace the blocks of a file while it is being read.  If so,
+ * reads have to call xfs_reflink_read_start() before they are submitted.
+ *
+ * In files without the reflink flag, only atomic writes replace blocks.  They
+ * wait for reads, and keep out new ones until they are done.
+ */
+static inline bool
+xfs_reflink_tracks_reads(struct xfs_inode *ip)
+{
+	return xfs_is_cow_inode(ip) && !xfs_is_zoned_inode(ip);
+}
+
+bool xfs_reflink_read_start(struct xfs_inode *ip, struct iomap_ioend *ioend,
+		bool nowait);
+void xfs_reflink_read_done(struct xfs_inode *ip, struct iomap_ioend *ioend);
+
 int xfs_reflink_trim_around_shared(struct xfs_inode *ip,
 		struct xfs_bmbt_irec *irec, bool *shared);
 int xfs_bmap_trim_cow(struct xfs_inode *ip, struct xfs_bmbt_irec *imap,

-- 
2.51.0


