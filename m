Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641662;
	b=rwfmhMkiJPwsKOHlCX/vaFtocmZWLbTcS9pd/XrE73w3ONiTME5ctZifZmayhE1kUMXl
	 D6blq0CYtSHWIIZGVB/et7rBgOxgTUdOspIggP4j8MWCyAcZwaGL52QSySj1Xm6mA/W/u
	 3G98Tf4GcPiy4gHnmS78vEt7h6b9Pcua1NiK+kIgq5EKXocemdTGJzud2RKnJsvV/cFRw
	 qrtjr+8jbwBWAPqXJU6wNqQufabvygn74TAG4X7eUjcfEzFa49joM28nShWLVvZjdQJdm
	 lw9JbK1WEAQkfiBCicy5jFnc2wbSG9YKZfTAGR2hX6G6LLmYfgwRrjhYNExKVgQJekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641662;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/1K+fS6bWHZxCWlX2vt8tLXJ7S8BRrC/JR835iPZlxo=;
	b=uwhto0EexbRsUcYPKlD9dNQogf1+g6n942pUbLrLRBLUkWmXmE1NzBlB5OMuyDyDT/JD
	 7zz0udr5Mt7ZCXinde41j3c6ftVOWmSAWzB/A3GS/mVm2PMCeY51dNPnFpTiQc2fX0+e6
	 w4AKqt4GVijpmW8B9rB8X1iqc5C5GftUy7T9o8D7KCAXeHI1hAroDMYj0FhmBTNaEPgjp
	 lxlIFlUp/Fckka+yQuclfhJUwibBWkllf9J4X75Mo7PbDGgNncS1koSRSMZSUvm9N6fo0
	 rMOU1n6N0ipMROGm4MTqv+QkHZJ8MfjVX9QIjwacBvxgBKeBqi5nifBTAMqYijv5P4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=hhGF1l8d;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C30606A31F;
	Wed, 30 Dec 2026 14:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=hhGF1l8d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798641660; x=1830177660;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/1K+fS6bWHZxCWlX2vt8tLXJ7S8BRrC/JR835iPZlxo=;
  b=hhGF1l8doCFI6p7UiDZT3C9vomT7rRCVvirZU1QiKEgcbPqRg/ZlL8bM
   8vEQKI6MEIm0p+VbzytMjKtkoGjMU6YJh16jfQ9mH5gpDiR5uVey5eX6N
   1T3Di8avMlPvLaGwLaVSzVEc2qQa8+EhD//Ll+MZSkYhoY6rYD5oEgYGN
   ULZ+TURufRWpkER0cwJJR9qwN+WKqKPcuCPDob9xmoRDoaoACDxRQ++TY
   Vk+UZJ/ZFSBDpWEVH0EynHkCWBUX0fe38LFIwD+920E74MRngSQ/kHqR1
   PaydJBZOZeMnOfcmcEAtipNlmCJQRPYQx7O/iwez1AAjtefIGyASRvecq
   Q==;
X-CSE-ConnectionGUID: Uaq+6SYcTcGQnj4dbYqVLw==
X-CSE-MsgGUID: JSFl5BzbQISlf71DkGIzyQ==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38488662"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 14:40:59 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:23693]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.171:2525] with esmtp (Farcaster)
 id 28394ea1-56e4-44d1-904c-bee93420f500; Wed, 30 Dec 2026 14:40:59 +0000 (UTC)
X-Farcaster-Flow-ID: 28394ea1-56e4-44d1-904c-bee93420f500
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 14:40:59 +0000
Received: from 7cf34ddbb23f.amazon.com (10.1.213.26) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 14:40:57 +0000
From: Daniel Rubinstein <drrubins@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-fsdevel@vger.kernel.org>, "Bernd
 Schubert" <bernd@bsbernd.com>, Jimmy Zuber <jamz@amazon.com>, Joanne Koong
	<joannelkoong@gmail.com>, <stable@vger.kernel.org>
Subject: [PATCH v2] fuse: take fi->truncate_sem in cached reads to exclude truncate
Date: Wed, 30 Dec 2026 09:40:45 -0500
Message-ID: <20261230144045.58733-1-drrubins@amazon.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223161858.38661-1-drrubins@amazon.com>
References: <20261223161858.38661-1-drrubins@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A read() racing with a truncate that shrinks the file can return zeroes
past the new end of the file. Example with a file of 8192 bytes, where
i_size is the kernel's cached size of the file:

CPU0                                CPU1
ftruncate(6000)
  set FUSE_I_SIZE_UNSTABLE
  send FUSE_SETATTR
    server shortens the file
                                    read(0, 8192)
                                      FUSE_READ returns 6000 bytes
                                      zero-fill 6000-8191
                                      FUSE_I_SIZE_UNSTABLE is set:
                                        i_size stays 8192
                                      return 8192 bytes
  i_size = 6000

An open with O_TRUNC has the same race if FUSE_OPEN truncates the file
(FUSE_ATOMIC_O_TRUNC):

CPU0                                CPU1
                                    read(0, 8192)
                                      send FUSE_READ
stat()
  update fi->attr_version
open(O_TRUNC)
  send FUSE_OPEN
    server truncates the file
                                      FUSE_READ returns 0 bytes
                                      zero-fill 0-8191
                                      fi->attr_version is newer:
                                        i_size stays 8192
                                      return 8192 bytes
  i_size = 0

Introduce fi->truncate_sem, a per-inode read/write lock (rw_semaphore).
A truncate or an open that truncates holds it exclusively until i_size
and the page cache are updated. Buffered reads, including splice() from
the page cache, hold it shared, so these reads no longer see the
shortened file with the old i_size.

Fixes: 06a7c3c27814 ("fuse: hotfix truncate_pagecache() issue")
Fixes: 6ff958edbf39 ("fuse: add atomic open+truncate support")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Rubinstein <drrubins@amazon.com>
---

Notes:
    v2:
    - Take a separate per-inode rw_semaphore, fi->truncate_sem, instead of
      i_rwsem, as Bernd suggested. Cached reads no longer wait on i_rwsem
      for writes and fsync.
    - Reword the commit message, as Bernd suggested.
    
    Tested on User Mode Linux: without this patch, read(), splice() and
    O_DIRECT reads racing a shrinking truncate can return bytes past the
    new end of the file; with it they don't. Lockdep reports nothing with
    this patch.

 fs/fuse/dir.c    |  9 ++++++++-
 fs/fuse/file.c   | 51 ++++++++++++++++++++++++++++++++++++++++++------
 fs/fuse/fuse_i.h |  7 +++++++
 3 files changed, 60 insertions(+), 7 deletions(-)

diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index 020d30068..fada04d98 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -2494,6 +2494,8 @@ int fuse_do_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		if (WARN_ON(!S_ISREG(inode->i_mode)))
 			return -EIO;
 		is_truncate = true;
+		/* A read racing with truncate could return zeroes past EOF */
+		down_write(&fi->truncate_sem);
 	}
 
 	if (FUSE_IS_VDAX(inode) && is_truncate) {
@@ -2504,7 +2506,8 @@ int fuse_do_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			goto unlock;
 	} else if (FUSE_IS_EXTMAP_DAX(inode) && is_truncate) {
 		/* No truncate for DAX yet */
-		return -EINVAL;
+		err = -EINVAL;
+		goto unlock;
 	}
 
 	if (attr->ia_valid & ATTR_OPEN) {
@@ -2639,6 +2642,8 @@ int fuse_do_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 out:
 	if (fault_blocked)
 		filemap_invalidate_unlock(mapping);
+	if (is_truncate)
+		up_write(&fi->truncate_sem);
 
 	return 0;
 
@@ -2651,6 +2656,8 @@ int fuse_do_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 unlock:
 	if (fault_blocked)
 		filemap_invalidate_unlock(mapping);
+	if (is_truncate)
+		up_write(&fi->truncate_sem);
 	return err;
 }
 
diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index f20982e2a..f9e865d9b 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -276,6 +276,10 @@ static int fuse_open(struct inode *inode, struct file *file)
 	if (is_wb_truncate || vdax_truncate)
 		inode_lock(inode);
 
+	/* A read racing with open(O_TRUNC) could return zeroes past EOF */
+	if (is_truncate)
+		down_write(&fi->truncate_sem);
+
 	if (vdax_truncate) {
 		filemap_invalidate_lock(inode->i_mapping);
 		err = fuse_vdax_break_layouts(inode, 0, -1);
@@ -307,6 +311,8 @@ static int fuse_open(struct inode *inode, struct file *file)
 out_unlock:
 	if (vdax_truncate)
 		filemap_invalidate_unlock(inode->i_mapping);
+	if (is_truncate)
+		up_write(&fi->truncate_sem);
 	if (is_wb_truncate || vdax_truncate)
 		inode_unlock(inode);
 
@@ -1181,6 +1187,8 @@ static ssize_t fuse_cache_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct inode *inode = iocb->ki_filp->f_mapping->host;
 	struct fuse_conn *fc = get_fuse_conn(inode);
+	struct fuse_inode *fi = get_fuse_inode(inode);
+	ssize_t res;
 
 	/*
 	 * In auto invalidate mode, always update attributes on read.
@@ -1195,7 +1203,17 @@ static ssize_t fuse_cache_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			return err;
 	}
 
-	return generic_file_read_iter(iocb, to);
+	/* A read racing with truncate could return zeroes past EOF */
+	if (iocb->ki_flags & IOCB_NOWAIT) {
+		if (!down_read_trylock(&fi->truncate_sem))
+			return -EAGAIN;
+	} else if (down_read_killable(&fi->truncate_sem)) {
+		return -EINTR;
+	}
+	res = generic_file_read_iter(iocb, to);
+	up_read(&fi->truncate_sem);
+
+	return res;
 }
 
 static void fuse_write_args_fill(struct fuse_io_args *ia, struct fuse_file *ff,
@@ -1756,11 +1774,23 @@ ssize_t fuse_do_direct_io(struct fuse_io_priv *io, struct iov_iter *iter,
 		}
 	}
 	if (!cuse && filemap_range_has_writeback(mapping, pos, (pos + count - 1))) {
-		if (!write)
+		if (write) {
+			fuse_sync_writes(inode);
+		} else if (fopen_direct_io) {
 			inode_lock(inode);
-		fuse_sync_writes(inode);
-		if (!write)
+			fuse_sync_writes(inode);
 			inode_unlock(inode);
+		} else {
+			/*
+			 * Reached from fuse_cache_read_iter() with
+			 * fi->truncate_sem held.  fuse_sync_writes() needs
+			 * i_rwsem, which a truncate holds while waiting for
+			 * fi->truncate_sem, so wait only for writeback of
+			 * this read's range instead.
+			 */
+			filemap_fdatawait_range_keep_errors(mapping, pos,
+							    pos + count - 1);
+		}
 	}
 
 	if (fopen_direct_io && write) {
@@ -1943,6 +1973,8 @@ static ssize_t fuse_splice_read(struct file *in, loff_t *ppos,
 				unsigned int flags)
 {
 	struct fuse_file *ff = in->private_data;
+	struct fuse_inode *fi = get_fuse_inode(file_inode(in));
+	ssize_t res;
 
 	/* FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH */
 
@@ -1950,8 +1982,14 @@ static ssize_t fuse_splice_read(struct file *in, loff_t *ppos,
 		return copy_splice_read(in, ppos, pipe, len, flags);
 	else if (fuse_is_passthrough(ff))
 		return fuse_passthrough_splice_read(in, ppos, pipe, len, flags);
-	else
-		return filemap_splice_read(in, ppos, pipe, len, flags);
+
+	/* A read racing with truncate could return zeroes past EOF */
+	if (down_read_killable(&fi->truncate_sem))
+		return -EINTR;
+	res = filemap_splice_read(in, ppos, pipe, len, flags);
+	up_read(&fi->truncate_sem);
+
+	return res;
 }
 
 static ssize_t fuse_splice_write(struct pipe_inode_info *pipe, struct file *out,
@@ -3272,6 +3310,7 @@ void fuse_init_file_inode(struct inode *inode, unsigned int flags)
 	fi->iocachectr = 0;
 	init_waitqueue_head(&fi->page_waitq);
 	init_waitqueue_head(&fi->direct_io_waitq);
+	init_rwsem(&fi->truncate_sem);
 
 	if (IS_ENABLED(CONFIG_FUSE_VDAX))
 		fuse_vdax_inode_init(inode, flags);
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f741c31ea..5168b8a67 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -193,6 +193,13 @@ struct fuse_inode {
 
 			/** @direct_io_waitq: waitq for direct-io completion */
 			wait_queue_head_t direct_io_waitq;
+
+			/**
+			 * @truncate_sem: Read/write semaphore held exclusively
+			 * by a truncate until i_size and the page cache are
+			 * updated, and shared by cached reads
+			 */
+			struct rw_semaphore truncate_sem;
 		};
 
 		/** @rdc: readdir cache (directory only) */

base-commit: 485cabb01826ac645a668ca4b652a527142bd063
-- 
2.47.3

