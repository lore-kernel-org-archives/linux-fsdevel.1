Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798895922;
	b=tiimomVujgZWSQmx6YDOwGe98pWaCQ+SeaPrHmlPtbuIU5arjIZibrIYdJdsPOs4W3p3
	 V2n7tlqVMmskMoCD5avTsEYNMDB4MsJkviM1KMu2CMiel4zsK2pRPxlEn5Kp+nx3hym7/
	 GybAHwIBkOIfnS+G4YVhZKr92ys7YAOl7dj7Jr9oZWhobZQlmmBdkrQqvr46w3D7Cu9kX
	 4BgChKD3XNbobqLcbjc0ovkSZL3xLtLXRU0ilUO4DggvPA3qMz0uA9cVXF5dWsY72hrE1
	 8RSnM00vIvBEn3C1h/kcrCegzidls8MKXLjPgsDlfmtfcawHqg+rUO8faOaeNmoQ/Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CDUIIrfHpa+wudRHmnDBl+8p5J2opdKjaZ0QREjtxJM=;
	b=QisMw+5fXS0lHtqqgImQ5lnRgc24//7NzkW77epD3Pt8QVurOvYpHDBCyssE3akKlGNI
	 OrPrSSdRK3aHcNRl3fm8VsbJ42zNAaQTI2CT/b1qUC2V9g/kc0ka6mRBbD7l4SECruowY
	 otGqS0WTUuPwnnwRI5iU12usLsaa797dy4mHAwQZMgcaUzp/bwV3IxSi0+XMpXNz6GCOi
	 2A+ukh4caSVDJ1/POzSurQOlEqnbDStCk8A51tmHVgedEw0w1O+mSSBsdv4jsSUAq39MB
	 M8aNMc/x9QvvKd9F3T/cWmncNEX7yQjrrJPSsHv3RpPAV8HbEFU9wHqM+dgbhWj45KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQtccR8u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A7A606A699;
	Sat,  2 Jan 2027 13:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQtccR8u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798895922;
	b=dvsXI00YkbRSR4e3I9dN9brPXmcRyGk1ruxR5arwTnUD5WpjfR7c25itxUo8dfZFIwcg
	 u2l/X7gBjNq8xcEwo3ogJzsKEDOOGZRWbEWVVM85lmgbdQ2++QsAJitl4q/fZyj18tzts
	 1k7N53RpN2TOcOFFNx28I3to7Lfxnndgo0OobZbuK1kntjZWcwf5qBhYcTzS8JNUDsTWG
	 +XD8hNemW2WouvcoFWrypID0SgvALq+u06M4uRR9U4/DjUG901XefdiEYpgAbXlqpUGSC
	 yXACA7E5Pya8VEl55AeJW6JWFA26EyyL0EAvR7ix33faBZGVnNBp/vTOeVL78mdrmNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798895922;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CDUIIrfHpa+wudRHmnDBl+8p5J2opdKjaZ0QREjtxJM=;
	b=AldlAE8n+CAR+xSUJGdyf78Fzq/pcWMJK0GnsLRBnFk5jECqZnIZKqfvL1KOQPbxaMBI
	 EberYmnyk/GULVi3V80xA2kz+OAjarr7k5rUzBg6Tj6vWt923DidXujvJ2desZhbFOfu5
	 lRMy0FvXbh1tqZ9PtxeV7SSi5bExtB8q/uYrSyBrzB5zVZ7PWd2R9BqGQNssBBJivdPIy
	 9EkURyYZKCMnE7Bvx1p6qsJIXJoMT3mqubHKXkjdDa4lVdGQ8F8U/XYtOKcsJ5S2epnZJ
	 1x4UUj17MEyOim9TTqlD+XiQk61YYXH75CKzw8a/YAg8fcyQ81nAc9E7Ahxx0MVzvHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64CF51F000D0;
	Sat,  2 Jan 2027 13:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895922;
	bh=CDUIIrfHpa+wudRHmnDBl+8p5J2opdKjaZ0QREjtxJM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nQtccR8u8eO9vllm8G7r7oxaOQuDGEbkiVacqoTWW+06ehBEQUz5h4HXJT4moNcx7
	 Bj20198NbtuSkCB8O1BEyWkK6DoAAi7ZC2B1kIEDD9tg5kzKf5FN3KkXJS5RnZdf3L
	 d+8pYpZBLQwFR3aezkRk3tFTIPYwIWB4sezPsxhT+wZetdGjmFyCyxgRxXbY7wes4k
	 5peNEfKrA0zN+TQE5Cuxq6EnmpbWoJVx7JzzDoK5kTNl8GVHSlfb4nUALbR8BOqXxP
	 idNea6in7+be7DJagLGa80IjEPm9Hc9/XnL4Zz7jgqx1dHLM8jG2lW6pNfooluV400
	 6204+xh3OOT/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0AB3595AF;
	Sat,  2 Jan 2027 13:18:40 +0000 (UTC)
From: Thomas Meng via B4 Relay <devnull+txm20.cantab.ac.uk@kernel.org>
Date: Sat, 02 Jan 2027 13:18:35 +0000
Subject: [PATCH 3/9] xfs: don't preallocate CoW blocks over blocks that
 direct I/O writes to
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
Message-Id: <20270102-xfs-cow-freed-blocks-v1-3-19cd3a306c5c@cantab.ac.uk>
References: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
In-Reply-To: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 John Garry <john.garry@linux.dev>, Eddie Susalla <ejsusalla@gmail.com>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Willy Tarreau <w@1wt.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798895917; l=12337;
 i=txm20@cantab.ac.uk; s=xfs-series; h=from:subject:message-id;
 bh=dpXGGXbLEpQ2sIftL/tR59JEPMqmSFLnHHEt4SROiIM=;
 b=2ZWdgJV88bi6g092m9a8Sz3Rvyna8AC0MxsRtGR6HpjR+2aPfz+WmbucTVnnoiYbFQVxyWeut
 kAHySVyiH3rAto+Z5aeJOEi6C+SPSs+65fAMYqEXkTrreqZx16MQ4Kr
X-Developer-Key: i=txm20@cantab.ac.uk; a=ed25519;
 pk=o3aPPy28tuG4WyITSANXyCc/wwDcWQ5hSlgPJwdntVk=
X-Endpoint-Received: by B4 Relay for txm20@cantab.ac.uk/xfs-series with
 auth_id=2094
X-Original-From: Thomas Meng <txm20@cantab.ac.uk>
Reply-To: txm20@cantab.ac.uk
Content-Transfer-Encoding: 7bit

From: Thomas Meng <txm20@cantab.ac.uk>

When a CoW ends, xfs_reflink_end_cow() remaps every block of the range
that has a written staging extent in the CoW fork. It drops the reference
to the old block, which frees it unless it is shared. It doesn't wait for
other direct I/O to these blocks, and it can't: it can be called from the
completion of direct I/O, or from writeback that direct I/O waits for.

For shared blocks that is fine, because nobody writes to them in place.
But because of the CoW extent size hint, staging extents can also cover
neighbours that aren't shared. A direct write that has already looked up
its blocks can be about to write to these in place. If they are freed in
the meantime, it writes to blocks that don't belong to the file any more.

There is a second problem with these staging extents. Since
commit 5eda43000064 ("xfs: mark speculative prealloc CoW fork extents
unwritten"), the end of a CoW skips preallocated blocks that nobody has
used yet, because they are still unwritten. But they are converted before
the data is submitted, and nothing undoes that if a direct write fails. If
such blocks are in the range of another direct write that went to the old
blocks, they are remapped without ever having been written to.

So don't create staging extents over blocks that aren't shared while there
is other direct I/O in flight. Direct I/O is counted in i_dio_count before
it looks up its blocks, and direct writes that do so later find the
staging extents and use them. Blocks can't become shared while there are
direct writes in flight, as remapping waits for these.

Buffered writes ignore the CoW extent size hint if i_dio_count isn't zero.
A direct write is counted there itself, and an earlier part of it might
have gone to neighbouring blocks, so what it preallocates always stays
within the shared blocks of the extent.

Writeback can also be overwriting a block in place, if a page was dirtied
again after the direct write has flushed the page cache, but before the
staging extent was there. So when a direct write finds a staging extent,
wait for writeback, and then look again, because writeback can also have
used the staging extent itself.

Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork after copy-write")
Cc: <stable@vger.kernel.org> # v4.9
Signed-off-by: Thomas Meng <txm20@cantab.ac.uk>
---
 fs/xfs/libxfs/xfs_bmap.c |   4 +-
 fs/xfs/libxfs/xfs_bmap.h |   6 ++-
 fs/xfs/xfs_iomap.c       |  36 +++++++++++++++--
 fs/xfs/xfs_reflink.c     | 100 +++++++++++++++++++++++++++++++++++++++++++++--
 fs/xfs/xfs_rtalloc.c     |   2 +-
 5 files changed, 139 insertions(+), 9 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
index f2627ec2d..d9c644704 100644
--- a/fs/xfs/libxfs/xfs_bmap.c
+++ b/fs/xfs/libxfs/xfs_bmap.c
@@ -3233,7 +3233,9 @@ xfs_bmap_compute_alignments(
 	else if (mp->m_dalign)
 		stripe_align = mp->m_dalign;
 
-	if (ap->flags & XFS_BMAPI_COWFORK)
+	if (ap->flags & XFS_BMAPI_NOEXTSZ)
+		align = 0;
+	else if (ap->flags & XFS_BMAPI_COWFORK)
 		align = xfs_get_cowextsz_hint(ap->ip);
 	else if (ap->datatype & XFS_ALLOC_USERDATA)
 		align = xfs_get_extsz_hint(ap->ip);
diff --git a/fs/xfs/libxfs/xfs_bmap.h b/fs/xfs/libxfs/xfs_bmap.h
index fb7481e81..2448df865 100644
--- a/fs/xfs/libxfs/xfs_bmap.h
+++ b/fs/xfs/libxfs/xfs_bmap.h
@@ -97,6 +97,9 @@ struct xfs_bmalloca {
  */
 #define XFS_BMAPI_CONVERT_ONLY	(1u << 12)
 
+/* Allocate only the given range, don't widen it to the extent size hints */
+#define XFS_BMAPI_NOEXTSZ	(1u << 13)
+
 #define XFS_BMAPI_FLAGS \
 	{ XFS_BMAPI_ENTIRE,	"ENTIRE" }, \
 	{ XFS_BMAPI_METADATA,	"METADATA" }, \
@@ -110,7 +113,8 @@ struct xfs_bmalloca {
 	{ XFS_BMAPI_NODISCARD,	"NODISCARD" }, \
 	{ XFS_BMAPI_NORMAP,	"NORMAP" },\
 	{ XFS_BMAPI_EXTSZALIGN,	"EXTSZALIGN" }, \
-	{ XFS_BMAPI_CONVERT_ONLY,	"CONVERT_ONLY" }
+	{ XFS_BMAPI_CONVERT_ONLY,	"CONVERT_ONLY" }, \
+	{ XFS_BMAPI_NOEXTSZ,	"NOEXTSZ" }
 
 
 static inline int xfs_bmapi_aflag(int w)
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 07f8ff0ba..74eacabb6 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -902,7 +902,7 @@ xfs_direct_write_iomap_begin(
 	int			nimaps = 1, error = 0;
 	bool			shared = false;
 	u16			iomap_flags = 0;
-	bool			needs_alloc;
+	bool			needs_alloc, waited = false;
 	unsigned int		lockmode;
 	u64			seq;
 
@@ -1067,6 +1067,22 @@ xfs_direct_write_iomap_begin(
 				 iomap_flags | IOMAP_F_NEW, seq);
 
 out_found_cow:
+	/*
+	 * Once the write is done, the blocks that it replaces can be freed.  If
+	 * a page was dirtied after the page cache was flushed for the write and
+	 * before the COW fork extent was added, writeback might still be
+	 * overwriting them in place, so wait for that.  If writeback has used
+	 * the COW fork extent instead, it isn't there anymore after that, so
+	 * look again.
+	 */
+	if ((flags & IOMAP_DIRECT) && !waited && inode->i_mapping->nrpages) {
+		xfs_iunlock(ip, lockmode);
+		filemap_fdatawait_range_keep_errors(inode->i_mapping, offset,
+				XFS_FSB_TO_B(mp, end_fsb) - 1);
+		waited = true;
+		goto relock;
+	}
+
 	length = XFS_FSB_TO_B(mp, cmap.br_startoff + cmap.br_blockcount);
 	trace_xfs_iomap_found(ip, offset, length - offset, XFS_COW_FORK, &cmap);
 	if (imap.br_startblock != HOLESTARTBLOCK) {
@@ -1518,6 +1534,19 @@ xfs_bmapi_reserve_delalloc(
 	bool			use_cowextszhint =
 					whichfork == XFS_COW_FORK && !prealloc;
 
+	/*
+	 * Preallocation in the COW fork can cover blocks that aren't shared.
+	 * They are freed when the COW operation completes, so don't do that
+	 * while direct writes might be overwriting them in place.  All direct
+	 * I/O is counted before it looks up its blocks under the ILOCK, and
+	 * writes use the COW fork for everything that we reserve here.
+	 */
+	if (whichfork == XFS_COW_FORK &&
+	    atomic_read(&VFS_I(ip)->i_dio_count)) {
+		use_cowextszhint = false;
+		prealloc = 0;
+	}
+
 retry:
 	/*
 	 * Cap the alloc length. Keep track of prealloc so we know whether to
@@ -1901,8 +1930,9 @@ xfs_buffered_write_iomap_begin(
 	 * fork extent. This serves two purposes: first this implements the
 	 * speculative preallocation using cowextsize, so that we also unshare
 	 * block adjacent to shared blocks instead of just the shared blocks
-	 * themselves. Second the lookup in the extent list is generally faster
-	 * than going out to the shared extent tree.
+	 * themselves (unless there is direct I/O in flight). Second the lookup
+	 * in the extent list is generally faster than going out to the shared
+	 * extent tree.
 	 */
 	eof = !xfs_iext_lookup_extent(ip, &ip->i_df, offset_fsb, &icur, &imap);
 	if (eof)
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2f..f842d4eb2 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -70,6 +70,14 @@
  * D: --RRRRRRSSSRRRRRRRR--- (data fork)
  * C: ------DDDDDDD--------- (CoW fork)
  *
+ * The extra pieces can cover blocks that aren't shared, and these are freed
+ * once the new blocks have replaced them (see below).  That must not happen to
+ * a block that a direct write is overwriting in place.  Writes to reflink files
+ * go to the CoW fork wherever it has an extent, whether the block is shared or
+ * not, so it is enough to leave out blocks that aren't shared as long as there
+ * is direct I/O in flight.  Writeback that is overwriting such a block is
+ * waited for by the direct writes that use the CoW fork.
+ *
  * When dirty pages are being written out (typically in writepage), the
  * delalloc reservations are converted into unwritten mappings by
  * allocating blocks and replacing the delalloc mapping with real ones.
@@ -433,6 +441,73 @@ xfs_reflink_convert_unwritten(
 	return error;
 }
 
+/*
+ * Widen a range that is about to be allocated in the CoW fork to the CoW extent
+ * size hint, but leave out blocks that aren't shared: direct writes might be
+ * overwriting them in place, including the one that we are called for.  Blocks
+ * can't become shared while there are direct writes in flight.
+ *
+ * Don't look beyond the data fork extent we are in.  That keeps this cheap, and
+ * holes have to be left out as well: a direct write that has found a hole drops
+ * the ILOCK before it allocates blocks for it, and doesn't look at the CoW fork
+ * again.
+ */
+static int
+xfs_reflink_align_cow(
+	struct xfs_inode	*ip,
+	const struct xfs_bmbt_irec *imap,
+	struct xfs_bmbt_irec	*range)
+{
+	struct xfs_iext_cursor	icur;
+	struct xfs_bmbt_irec	got, prev;
+	xfs_fileoff_t		off = imap->br_startoff;
+	xfs_extlen_t		len = imap->br_blockcount;
+	int			nimaps = 1;
+	int			error;
+	bool			eof, shared;
+
+	/* Fit the aligned range into the hole in the CoW fork. */
+	eof = !xfs_iext_lookup_extent(ip, ip->i_cowfp, off, &icur, &got);
+	if (!xfs_iext_peek_prev_extent(ip->i_cowfp, &icur, &prev))
+		prev.br_startoff = NULLFILEOFF;
+	error = xfs_bmap_extsize_align(ip->i_mount, &got, &prev,
+			xfs_get_cowextsz_hint(ip), 0, eof, 0, 0, &off, &len);
+	if (error)
+		return error;
+
+	/* Fit it into the data fork extent. */
+	error = xfs_bmapi_read(ip, imap->br_startoff, imap->br_blockcount, &got,
+			&nimaps, XFS_BMAPI_ENTIRE);
+	if (error)
+		return error;
+	xfs_trim_extent(&got, off, len);
+
+	/*
+	 * Fit it into the shared blocks.  If there are others in front of imap,
+	 * don't widen the range in that direction.
+	 */
+	*range = got;
+	error = xfs_bmap_trim_cow(ip, range, &shared);
+	if (error)
+		return error;
+	if (shared &&
+	    range->br_startoff + range->br_blockcount > imap->br_startoff)
+		return 0;
+
+	xfs_trim_extent(&got, imap->br_startoff, len);
+	*range = got;
+	error = xfs_bmap_trim_cow(ip, range, &shared);
+
+	/*
+	 * The other owner can give up its reference at any time, so the blocks
+	 * might not be shared anymore.  Our caller has seen that those in imap
+	 * were since it took the ILOCK, so nobody is overwriting them in place.
+	 */
+	if (!error && !shared)
+		*range = *imap;
+	return error;
+}
+
 static int
 xfs_reflink_fill_cow_hole(
 	struct xfs_inode	*ip,
@@ -444,11 +519,13 @@ xfs_reflink_fill_cow_hole(
 {
 	struct xfs_mount	*mp = ip->i_mount;
 	struct xfs_trans	*tp;
+	struct xfs_bmbt_irec	range;
 	xfs_filblks_t		resaligned;
 	unsigned int		seq_before = READ_ONCE(ip->i_df.if_seq);
 	unsigned int		dblocks = 0, rblocks = 0;
 	int			nimaps;
 	int			error;
+	bool			align = true;
 	bool			found;
 
 	resaligned = xfs_aligned_fsb_count(imap->br_startoff,
@@ -461,6 +538,7 @@ xfs_reflink_fill_cow_hole(
 		rblocks = 0;
 	}
 
+retry:
 	xfs_iunlock(ip, *lockmode);
 	*lockmode = 0;
 
@@ -496,11 +574,18 @@ xfs_reflink_fill_cow_hole(
 		goto convert;
 	}
 
+	range = *imap;
+	if (align) {
+		error = xfs_reflink_align_cow(ip, imap, &range);
+		if (error)
+			goto out_trans_cancel;
+	}
+
 	/* Allocate the entire reservation as unwritten blocks. */
 	nimaps = 1;
-	error = xfs_bmapi_write(tp, ip, imap->br_startoff, imap->br_blockcount,
-			XFS_BMAPI_COWFORK | XFS_BMAPI_PREALLOC, 0, cmap,
-			&nimaps);
+	error = xfs_bmapi_write(tp, ip, range.br_startoff, range.br_blockcount,
+			XFS_BMAPI_COWFORK | XFS_BMAPI_PREALLOC |
+			XFS_BMAPI_NOEXTSZ, 0, cmap, &nimaps);
 	if (error)
 		goto out_trans_cancel;
 
@@ -509,6 +594,15 @@ xfs_reflink_fill_cow_hole(
 	if (error)
 		return error;
 
+	/*
+	 * If free space is too fragmented for the hint, we might not have
+	 * reached the range that we need.  Allocate just that.
+	 */
+	if (cmap->br_startoff + cmap->br_blockcount <= imap->br_startoff) {
+		align = false;
+		goto retry;
+	}
+
 convert:
 	return xfs_reflink_convert_unwritten(ip, imap, cmap, convert_now);
 
diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index 31d90828b..bd1b14f38 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -2175,7 +2175,7 @@ xfs_bmap_rtalloc(
 	xfs_extlen_t		orig_length = ap->length;
 	xfs_rtxlen_t		raminlen;
 	bool			rtlocked = false;
-	bool			noalign = false;
+	bool			noalign = ap->flags & XFS_BMAPI_NOEXTSZ;
 	bool			initial_user_data =
 		ap->datatype & XFS_ALLOC_INITIAL_USER_DATA;
 	int			error;

-- 
2.51.0


