Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042753;
	b=ZSiLic7JXnlbwRA6Klel+xt7dllIIE0zI5r1sb4BCDMMT9QP9/yRAG/Ms8Ly9/SYDCNJ
	 P+0XZSmZgoqrizODkvnXgOmA/qf0gIsNYuTWguulHJG1zx8Wv/Rvq10F7mBgMyapAvwNX
	 PRxtMiJDylxsMQoGy5S/2O0njSOeaBp0U0DW45th+hmL7hJvn+g/xaqScjeZoMNfLHC88
	 9H6pA/o+u/18QtvOtxUxtn3Nd97x5qOK8S71NYl0BTu93l8ESS5+RmhDzAx831IHhG3nG
	 qoyqTRG1dkj64H1bvpSE1Q6g7ZyXtOCYGrIp62DubC3J+0tbnptML1pPqkGxb5hZwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042753;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 To:CC:Message-ID:From:Date:Subject:MIME-Version:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=TV4ffMZka2XXpfJ+AzC4o8ftEHB+cnPQJTmXInVdgME=;
	b=nOvb/3SQHKbMEMmZArJNVxCT9mJzoSbDslByKvdlfsmKe4UVBgOjCfHUDIkhvO+qrVLy
	 5DpKrmRz0fC1zQTx+NCBc4FuB5po0RHDCaw2U92bE5uos9Q89jOkpn5c8WMlyRXpukvsm
	 oSXdva5u3LneVy+AKwxg75RWucVwH1Hpx0d/Z8M3eO6c0YeXxxNOfWwxBxN+CdiigHGwS
	 d5cPnQ9ONQyECH+mqeg4THhr1x03/OH6o84D1NWdPne9wpWY6wscWxYta+oVYzP1NuYlL
	 5Qb0/p86TPN6zqn9DLB/IcnIGBNRbWNzEJMp/HkubQ/RhXSVt4pYYhuW2seKwOHrRIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=p5aQWEGF;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4ED8606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 16:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4ED8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=p5aQWEGF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798042752; x=1829578752;
  h=to:cc:message-id:from:date:subject:mime-version;
  bh=TV4ffMZka2XXpfJ+AzC4o8ftEHB+cnPQJTmXInVdgME=;
  b=p5aQWEGFf9wj/7Ihp84zoQEF1fa0NBcwNP936v2lNpksPfcJlbB8/F2v
   emjq3Y+szbX8NFWBaSdrBxnjK3CjEnFuxGD1GENN0ISbFUiMLR7AXQ4G5
   jJvJcMc6j+xzerauj9ziDXbTJ+sbWHmJ9h9YTbLVgix9iVkZCKMiT08OM
   hdyPk7ujxVcQwas0YiGWJgFbYgNWr/B/PV07goJ87reQNpqbJntZ9eZXQ
   nteu9haaETHOR9LJBsfgRhvYrvzZ66tz/Wrnzd3Ri1kU5LKe2OJtKP8Gz
   VriKBwowdfN0LFpO7A+NraXxT+7y+UhzatpHcGJZkSftuoDPWZ8EC1awZ
   g==;
X-CSE-ConnectionGUID: si+bJtAISamRQ1P9pIIxWw==
X-CSE-MsgGUID: JAu0jj97S4ie+NdLMzJA1Q==
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="37764268"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 16:19:12 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:6137]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id 23bb1dab-4450-4b4b-94f5-df5832950cdf; Wed, 23 Dec 2026 16:19:12 +0000 (UTC)
X-Farcaster-Flow-ID: 23bb1dab-4450-4b4b-94f5-df5832950cdf
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 23 Dec 2026 16:19:11 +0000
Received: from dev-dsk-drrubins-1a-51776c22.us-east-1.amazon.com
 (10.169.115.211) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Wed, 23 Dec 2026
 16:19:11 +0000
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-fsdevel@vger.kernel.org>, "Bernd
 Schubert" <bernd@bsbernd.com>, Jimmy Zuber <jamz@amazon.com>
Message-ID: <20261223161858.38661-1-drrubins@amazon.com>
From: Daniel Rubinstein <drrubins@amazon.com>
Date: Wed, 23 Dec 2026 16:18:58 +0000
Subject: [RFC PATCH] fuse: take i_rwsem in buffered reads to exclude truncate
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

This change causes buffered reads to take i_rwsem, a per-inode lock that
is held during a truncate.

Today, buffered reads do not take i_rwsem, so a read can run while a
truncate is in progress. If the truncate decreases the file size
("truncate down"), the server may shorten the file before it answers the
read, while the kernel is still waiting for the truncate's reply. The
read can then return zeroes past the new end of the file.

This happens because a read returns data up to i_size (the kernel's copy
of the file size). A truncate() or ftruncate() call sends the server a
FUSE_SETATTR request with the new size, and the kernel updates i_size
only after the server replies to it. So if the read gets the reply to
its FUSE_READ request and looks at i_size before the truncating thread
has updated it, i_size is still the pre-truncate size, and the read is
padded with zeroes up to that size. This can happen even if the server
sends the FUSE_SETATTR reply first.

The zeroes come from the kernel. It copies the FUSE_READ reply into
pages in the page cache. When the reply is short (fewer bytes than the
read asked for), it fills the rest of those pages with zeroes.

Normally a short reply also lowers i_size, because it shows that the
file ends at an earlier offset. That does not happen here, because the
truncating thread sets the FUSE_I_SIZE_UNSTABLE flag before it sends the
FUSE_SETATTR, and clears it only after it has processed the reply. While
the flag is set, a short reply does not lower i_size.

This change fixes this race between a read and a truncate down. A
truncate that increases the file size ("truncate up") does not have this
problem.

With this change, reads take i_rwsem as a shared lock, so they can still
run in parallel with each other. Truncates take it as an exclusive lock,
so a read and a truncate of the same file no longer run at the same
time.

A read now also waits while another operation on the same file holds
i_rwsem exclusively, such as a write, fsync, fallocate or another
setattr, and those operations wait for reads in progress. A read with
IOCB_NOWAIT set does not wait: it returns -EAGAIN if it cannot take
i_rwsem at once.

With FUSE_ATOMIC_O_TRUNC, an open with O_TRUNC truncates the file in
its FUSE_OPEN. A read racing that open can also return zeroes when the
short reply cannot lower i_size, for example with writeback_cache or
when the attributes were updated after the FUSE_READ was sent.
fuse_open() held i_rwsem across such an open only with writeback_cache
or virtiofs DAX. It now always does.

Reads take i_rwsem in fuse_cache_read_iter() and fuse_splice_read(), so
an O_DIRECT read on a file opened without FOPEN_DIRECT_IO now reaches
fuse_do_direct_io() holding i_rwsem shared, and cannot take it
exclusively. Where fuse_do_direct_io() used to take i_rwsem and call
fuse_sync_writes() when filemap_range_has_writeback() is true for a
read's range, it now calls filemap_fdatawait_range_keep_errors() on that
range instead.

This change does not cover reads through mmap() (page faults), which do
not take i_rwsem. It also does not cover an O_CREAT|O_TRUNC open sent
as FUSE_CREATE, when the server truncates an existing file while
handling it.

This patch was drafted with an AI coding assistant.

Fixes: 06a7c3c27814 ("fuse: hotfix truncate_pagecache() issue")
Fixes: 6ff958edbf39 ("fuse: add atomic open+truncate support")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Rubinstein <drrubins@amazon.com>
---
I tested this on User Mode Linux with lockdep enabled. lockdep reported
no warnings. For each test I used a minimal single-threaded FUSE server
that keeps the file in memory.

To reproduce the race, I ran truncate downs on a file, and in parallel
read the end of that same file. The server for this test applied each
truncate at once but held its FUSE_SETATTR reply until just before the
next read's reply (at most 200 ms). Without this change, about 1 in 6
reads returned unexpected zeroes at the end of the file. After I applied
this change, no read returned zeroes.

For performance, I used a kernel built without lockdep and a server that
answered every request as soon as it arrived (no waiting for the
FUSE_SETATTR reply). With one thread calling ftruncate() to the file's
current size in a loop and another thread reading random chunks of the
same file in a loop, we went from around 6,000 to 2,000 reads per
second. Without concurrent truncates, the same read workload showed no
measurable performance change.

I also tried a fix without a lock: when a short FUSE_READ reply cannot
lower i_size, send the read again. That also fixed reads through mmap(),
and only a read that got such a reply had to wait. But it needs a limit
on the retries, and a truncate that took longer than the limit still
returned zeroes. It also needs a change in fs/iomap. I can post it if
you prefer that direction.

mapping->invalidate_lock is not enough here, because readahead can drop
it before the server answers the FUSE_READ.

 fs/fuse/file.c | 59 +++++++++++++++++++++++++++++++++++---------------
 1 file changed, 42 insertions(+), 17 deletions(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index f20982e2aa..a74b57fd2b 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -273,7 +273,8 @@ static int fuse_open(struct inode *inode, struct file *file)
 	if (err)
 		return err;
 
-	if (is_wb_truncate || vdax_truncate)
+	/* Exclude cached reads and writes until atomic O_TRUNC sets i_size */
+	if (is_truncate)
 		inode_lock(inode);
 
 	if (vdax_truncate) {
@@ -307,7 +308,7 @@ static int fuse_open(struct inode *inode, struct file *file)
 out_unlock:
 	if (vdax_truncate)
 		filemap_invalidate_unlock(inode->i_mapping);
-	if (is_wb_truncate || vdax_truncate)
+	if (is_truncate)
 		inode_unlock(inode);
 
 	return err;
@@ -1181,6 +1182,15 @@ static ssize_t fuse_cache_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct inode *inode = iocb->ki_filp->f_mapping->host;
 	struct fuse_conn *fc = get_fuse_conn(inode);
+	ssize_t res;
+
+	/* Exclude truncate while the cached read uses i_size */
+	if (iocb->ki_flags & IOCB_NOWAIT) {
+		if (!inode_trylock_shared(inode))
+			return -EAGAIN;
+	} else if (inode_lock_shared_killable(inode)) {
+		return -EINTR;
+	}
 
 	/*
 	 * In auto invalidate mode, always update attributes on read.
@@ -1189,13 +1199,15 @@ static ssize_t fuse_cache_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	 */
 	if (fc->auto_inval_data ||
 	    (iocb->ki_pos + iov_iter_count(to) > i_size_read(inode))) {
-		int err;
-		err = fuse_update_attributes(inode, iocb->ki_filp, STATX_SIZE);
-		if (err)
-			return err;
+		res = fuse_update_attributes(inode, iocb->ki_filp, STATX_SIZE);
+		if (res)
+			goto out;
 	}
 
-	return generic_file_read_iter(iocb, to);
+	res = generic_file_read_iter(iocb, to);
+out:
+	inode_unlock_shared(inode);
+	return res;
 }
 
 static void fuse_write_args_fill(struct fuse_io_args *ia, struct fuse_file *ff,
@@ -1756,11 +1768,15 @@ ssize_t fuse_do_direct_io(struct fuse_io_priv *io, struct iov_iter *iter,
 		}
 	}
 	if (!cuse && filemap_range_has_writeback(mapping, pos, (pos + count - 1))) {
-		if (!write)
-			inode_lock(inode);
-		fuse_sync_writes(inode);
-		if (!write)
-			inode_unlock(inode);
+		/*
+		 * A read may hold i_rwsem shared: wait for the range only,
+		 * errors stay for fsync
+		 */
+		if (write)
+			fuse_sync_writes(inode);
+		else
+			filemap_fdatawait_range_keep_errors(mapping, pos,
+							    pos + count - 1);
 	}
 
 	if (fopen_direct_io && write) {
@@ -1943,6 +1959,8 @@ static ssize_t fuse_splice_read(struct file *in, loff_t *ppos,
 				unsigned int flags)
 {
 	struct fuse_file *ff = in->private_data;
+	struct inode *inode = file_inode(in);
+	ssize_t res;
 
 	/* FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH */
 
@@ -1950,8 +1968,14 @@ static ssize_t fuse_splice_read(struct file *in, loff_t *ppos,
 		return copy_splice_read(in, ppos, pipe, len, flags);
 	else if (fuse_is_passthrough(ff))
 		return fuse_passthrough_splice_read(in, ppos, pipe, len, flags);
-	else
-		return filemap_splice_read(in, ppos, pipe, len, flags);
+
+	/* Exclude truncate while filemap_splice_read() uses i_size */
+	if (inode_lock_shared_killable(inode))
+		return -EINTR;
+	res = filemap_splice_read(in, ppos, pipe, len, flags);
+	inode_unlock_shared(inode);
+
+	return res;
 }
 
 static ssize_t fuse_splice_write(struct pipe_inode_info *pipe, struct file *out,
@@ -2919,9 +2943,10 @@ __fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter, bool exclusive)
 
 /*
  * Writes only get here through generic_file_direct_write(), which is always
- * invoked with the inode lock held exclusively.  Reads also get here from
- * generic_file_read_iter() without any inode lock, but @exclusive is not
- * looked at in that case.
+ * invoked with the inode lock held exclusively.  O_DIRECT reads get here
+ * from generic_file_read_iter() while its caller holds the lock shared; an
+ * asynchronous read may complete after the lock is dropped.  @exclusive is
+ * ignored for reads.
  */
 static ssize_t fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
 {

base-commit: 485cabb01826ac645a668ca4b652a527142bd063
-- 
2.47.3

