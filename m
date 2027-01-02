Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895952;
	b=BwbMkI7h0Yfij7lUCBRnz1JH1IwVSRcgphx+6Ls//aA6XTkWRauq/ApvzwFBqUeYCDLC
	 yUMmMZKDtMPu5c02cD84fuTtk36zyeM4tfma6sccFiTkw2YA965DpMddN3WZY4YHhhNBQ
	 iIrhTWrCjDGhXqVdEpSl0i83+AEgTuXvfw0tRxPYtmvCgZYpqET4ujQur+S90vnY/tAx+
	 Rs15T5NIUYhQQ5FUGW1Mz3ggUh5lrrtWodZbPpYC+ggLMOxttV0mX7H/Tlf/qLxpX6lSu
	 QD3t3H8mCPzuOxvsBl7FgThDaZ8BIXZfblZf0EP7c5pPvRFxLUQN7NGrfF5D4Jpx1GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895952;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BSIqGIMkJW8bt88lR1nSKbQ7pFT1GE759XU76jB1cM8=;
	b=ucmrpGoPU0Iur/gm2YarL7C2KKnsp8oyEmYQj95miuDTrAq4J04G4w3/hgu4DRFxbFTu
	 uJjEWOq4QhFVVQpssISWN1GRu6rf+RQOGaDBlX4pGVIEoJLFbS+AMQqzR19ncd8cRbHB3
	 cpcai5Zj2gJg1bq/W+srm0tdlUYpYYM/dZaL8D+pPm56E8taHK554luny1J1qNIctWW9E
	 NN3Fd4DTgVV8IUIQsBOw3EVZ9dPVqnRwGhzlSThySZNf9Le1CbC7YIZpIacKTRGKmxS1V
	 5WTnD4hey1Uw6Cy0hMveF7aTjskALn6sREcIeUbk8HmK2JDuNf17wxBK2DO1Nau4BmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHttPuEd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97225606A31F;
	Sat,  2 Jan 2027 13:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHttPuEd
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF0D91F000C4;
	Sat,  2 Jan 2027 13:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895952;
	bh=BSIqGIMkJW8bt88lR1nSKbQ7pFT1GE759XU76jB1cM8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YHttPuEdcmPBsPciUNkz7Vdtrn0FcQ+EUFIxFY7KIGic1yuVg/4pdNeuDDpihlrqd
	 06uSm2Z+lInR78LaOgvEQYb6GNd4WjEuhC6ACXv/ogGh9Cqsg+PsZs+tOxJBgbqah8
	 yDgXdnbvj1lB68ocypzO4tzm+JX2pK4gS9xOF5LKn/j7uWhmziELhlHbZaeBLkN0/2
	 jWvHbfzxfkTfNGHabP8ZT0g4FtnNTK5KhYb8a0hrGbZIMfrLBgYWwzesCfsxuy5oJM
	 Cxxk1FXyZlzEbZeWGJvoHzI8v/L5t9r0n/GPY2BpwkC4HBddtlPotQ873c8nUhU4aP
	 HLkePE5Mwnxmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35773595B3;
	Sat,  2 Jan 2027 13:18:41 +0000 (UTC)
From: Thomas Meng via B4 Relay <devnull+txm20.cantab.ac.uk@kernel.org>
Date: Sat, 02 Jan 2027 13:18:36 +0000
Subject: [PATCH 4/9] xfs: keep out other direct I/O during a CoW-based
 atomic write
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
Message-Id: <20270102-xfs-cow-freed-blocks-v1-4-19cd3a306c5c@cantab.ac.uk>
References: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
In-Reply-To: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 John Garry <john.garry@linux.dev>, Eddie Susalla <ejsusalla@gmail.com>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Willy Tarreau <w@1wt.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798895917; l=6405;
 i=txm20@cantab.ac.uk; s=xfs-series; h=from:subject:message-id;
 bh=Y2n8d8z6uTgBNgBrc7XfURijdMlsFGTBfF+A8mEztzs=;
 b=U1TOBkZ+QDftQoeufK3noThK83P4HNrYFKBf7yzmBXrM37FDAlrPeWQwP3bO914s85t8Ik+qa
 BsSRDIwPqQ2DWxm4TLJUBQte6C04hFb77ptuY3Ki1qF2Z1nA+qS3p9d
X-Developer-Key: i=txm20@cantab.ac.uk; a=ed25519;
 pk=o3aPPy28tuG4WyITSANXyCc/wwDcWQ5hSlgPJwdntVk=
X-Endpoint-Received: by B4 Relay for txm20@cantab.ac.uk/xfs-series with
 auth_id=2094
X-Original-From: Thomas Meng <txm20@cantab.ac.uk>
Reply-To: txm20@cantab.ac.uk
Content-Transfer-Encoding: 7bit

From: Thomas Meng <txm20@cantab.ac.uk>

Atomic writes that the disk can't do by itself go to new blocks in the CoW
fork. When they are done, these replace the old blocks in the data fork,
whether the old ones are shared or not. If they aren't shared, they are
freed. But nothing waits for other direct I/O that has already looked up
its blocks. It can then write to blocks that don't belong to the file any
more, or read from them.

So wait for all direct I/O to the file before an atomic write that uses
the CoW fork, and hold the IOLOCK exclusively until it is done. Unaligned
direct writes that may have to zero the rest of a block already work in
the same way.

Page faults and writeback don't take the IOLOCK. So before replacing the
blocks, take the MMAPLOCK as well, and remove the range from the page
cache. If a page can't be removed because it is dirty again, return
-EAGAIN, as at the start of an atomic write.

That isn't enough to keep the write atomic if pages of its range are
dirtied in the meantime, because writeback can use some of the new blocks
for them. See "xfs: redo CoW-based atomic writes if writeback has used
their blocks" for that.

The cost is that only one of these atomic writes can run at a time, and
that all other reads and writes of the same file have to wait for it.
Atomic writes that the disk can do by itself can still run in parallel.

Fixes: 9baeac3ab1f8 ("xfs: add xfs_file_dio_write_atomic()")
Cc: <stable@vger.kernel.org> # v6.16
Signed-off-by: Thomas Meng <txm20@cantab.ac.uk>
---
 fs/xfs/xfs_file.c    | 66 +++++++++++++++++++++++++++++++++++++++++-----------
 fs/xfs/xfs_reflink.c |  3 +++
 2 files changed, 56 insertions(+), 13 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de84..b8ba443a0 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -702,6 +702,40 @@ static const struct iomap_dio_ops xfs_dio_write_ops = {
 	.end_io		= xfs_dio_write_end_io,
 };
 
+/*
+ * Complete a COW-based atomic write.
+ *
+ * This replaces blocks whether they are shared or not, so the old ones can be
+ * freed, and nobody may be using them anymore.  The caller keeps out other
+ * direct I/O.  Lock out page faults as well, and remove the range from the page
+ * cache.  That writes back what was dirtied since the start of the write, and
+ * waits for reads and writeback that are in flight.
+ */
+static int
+xfs_dio_atomic_cow_write_end_io(
+	struct kiocb		*iocb,
+	ssize_t			size,
+	int			error,
+	unsigned int		flags)
+{
+	struct xfs_inode	*ip = XFS_I(file_inode(iocb->ki_filp));
+
+	if (error || !size)
+		return xfs_dio_write_end_io(iocb, size, error, flags);
+
+	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
+	error = kiocb_invalidate_pages(iocb, size);
+	if (error == -EBUSY)
+		error = -EAGAIN;
+	error = xfs_dio_write_end_io(iocb, size, error, flags);
+	xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
+	return error;
+}
+
+static const struct iomap_dio_ops xfs_dio_atomic_cow_write_ops = {
+	.end_io		= xfs_dio_atomic_cow_write_end_io,
+};
+
 static void
 xfs_dio_zoned_submit_io(
 	const struct iomap_iter	*iter,
@@ -825,8 +859,9 @@ xfs_file_dio_write_zoned(
  * - REQ_ATOMIC-based, which would typically use some form of HW offload in the
  *   disk
  * - COW-based, which uses a COW fork as a staging extent for data updates
- *   before atomically updating extent mappings for the range being written
- *
+ *   before atomically updating extent mappings for the range being written.
+ *   This frees the old blocks, so there must not be any other direct I/O to the
+ *   file until it is done.
  */
 static noinline ssize_t
 xfs_file_dio_write_atomic(
@@ -837,18 +872,23 @@ xfs_file_dio_write_atomic(
 	unsigned int		iolock = XFS_IOLOCK_SHARED;
 	ssize_t			ret, ocount = iov_iter_count(from);
 	unsigned int		dio_flags = 0;
-	iomap_iter_next_fn	next;
+	iomap_iter_next_fn	next = xfs_direct_write_iomap_next;
+	const struct iomap_dio_ops *dops = &xfs_dio_write_ops;
 
 	/*
 	 * HW offload should be faster, so try that first if it is already
 	 * known that the write length is not too large.
 	 */
-	if (ocount > xfs_inode_buftarg(ip)->bt_awu_max)
+	if (ocount > xfs_inode_buftarg(ip)->bt_awu_max) {
+retry_cow:
+		if (iocb->ki_flags & IOCB_NOWAIT)
+			return -EAGAIN;
+		iolock = XFS_IOLOCK_EXCL;
+		dio_flags = IOMAP_DIO_FORCE_WAIT;
 		next = xfs_atomic_write_cow_iomap_next;
-	else
-		next = xfs_direct_write_iomap_next;
+		dops = &xfs_dio_atomic_cow_write_ops;
+	}
 
-retry:
 	ret = xfs_ilock_iocb_for_write(iocb, &iolock);
 	if (ret)
 		return ret;
@@ -857,8 +897,10 @@ xfs_file_dio_write_atomic(
 	if (ret)
 		goto out_unlock;
 
-	/* Demote similar to xfs_file_dio_write_aligned() */
-	if (iolock == XFS_IOLOCK_EXCL) {
+	if (dio_flags & IOMAP_DIO_FORCE_WAIT) {
+		inode_dio_wait(VFS_I(ip));
+	} else if (iolock == XFS_IOLOCK_EXCL) {
+		/* Demote similar to xfs_file_dio_write_aligned() */
 		xfs_ilock_demote(ip, XFS_IOLOCK_EXCL);
 		iolock = XFS_IOLOCK_SHARED;
 	}
@@ -866,8 +908,7 @@ xfs_file_dio_write_atomic(
 	trace_xfs_file_direct_write(iocb, from);
 	if (mapping_stable_writes(iocb->ki_filp->f_mapping))
 		dio_flags |= IOMAP_DIO_BOUNCE;
-	ret = iomap_dio_rw(iocb, from, next, &xfs_dio_write_ops, dio_flags,
-			NULL, 0);
+	ret = iomap_dio_rw(iocb, from, next, dops, dio_flags, NULL, 0);
 
 	/*
 	 * The retry mechanism is based on the iomap_iter_next_fn callback
@@ -878,8 +919,7 @@ xfs_file_dio_write_atomic(
 	 */
 	if (ret == -ENOPROTOOPT && next == xfs_direct_write_iomap_next) {
 		xfs_iunlock(ip, iolock);
-		next = xfs_atomic_write_cow_iomap_next;
-		goto retry;
+		goto retry_cow;
 	}
 
 out_unlock:
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index f842d4eb2..eb24ad322 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -78,6 +78,9 @@
  * is direct I/O in flight.  Writeback that is overwriting such a block is
  * waited for by the direct writes that use the CoW fork.
  *
+ * CoW-based atomic writes always replace blocks, whether they are shared or
+ * not.  So they wait for other direct I/O, and keep it out until they are done.
+ *
  * When dirty pages are being written out (typically in writepage), the
  * delalloc reservations are converted into unwritten mappings by
  * allocating blocks and replacing the delalloc mapping with real ones.

-- 
2.51.0


