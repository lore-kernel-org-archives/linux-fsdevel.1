Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909478;
	b=U+TVwOvil/DdjS0uElZBx4W+IPc3dbgmvq0XbQ4Vp1tcekA1iaQjplSN3qD29fx632+B
	 fS6jSwUli44u0JZVRcmkFKjgRBdUhQQ3bMsyBlnB3PZCqaMjMYh0g5zkr2CrGPOhu3Hig
	 vL9sg1ODaxvZhficrj9yzC+21kR8zCo1I5/Ps257PDA+gEx6xLknDxsaC9RNH1kXiYfeJ
	 wtNrvfLcHxeLKpbcAdMyWY/8t2wpZzNVvvXjwb2Nro0ZFLDoEi2Td5vbWlqwpOUyjcAoM
	 020+TMY+gMboaNZse+vgeYqh4Mx6GwesvfphKBop+A436O4qnkKLrAGKEIW6twP/V+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5hEUXLwGPE6OJ9RuDxkwk/D6lBLuyMMXh7DxvSiY8CU=;
	b=TIOwU2OXhsk+n/f7bXEd6YhKlv4UA2sAELS/1OJSuTj5ZNacvV1sNvSrVGrTzEVwuiu5
	 zh8ASNkDdDk22sCnOL/q1Gxq7ss8C666Kz8gENGgs+rWiziDumjtUlj8Iog6H7UOZ3FRn
	 +5R1qG/wXZSY6HP/sEnpSpsmlP+EogIvYgazszOT4MzS01Hq5qES4XNsuioBUMFLpat0v
	 JbvrfiaTciuWQO3yIaxjCOBy8pxSGIjpg7ZbI6mAB9bIUhOGwNxpS9gYjlTTdydWFjCXM
	 pbOLhOKi7v4Rxmkkc64CmelogxygPKH3CBD7/LWTME0CGw/RyJ8SUSRTlKPW31jrSeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae+Jb3O8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D6860A2624;
	Tue, 22 Dec 2026 03:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae+Jb3O8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C361F008B4;
	Tue, 22 Dec 2026 03:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909478;
	bh=5hEUXLwGPE6OJ9RuDxkwk/D6lBLuyMMXh7DxvSiY8CU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ae+Jb3O84Bi1QOWGmN/Cl04V6yutXJkrSTNO9qvduN/EFUgPE35Zubsf+1gcIjauv
	 EUitlEuWjwAYDAVpt6f+Nzr8evCG14KOqXJVPKK5u14zR1CmpWy5TFJbSrCOEGyV8g
	 KW+whTUWGiX02EghgeTVdJ4lOQEVcw6srM4yg1JDqsHS1CC0zqZ0aF6u8yDxeP5NSU
	 eYr6lQuretlWooHcfE23//mvnOxRGwIPo7n2grEMK6sAQegLzHEtftEkNJg6Zx9gub
	 cJGOQlBs0MKoehODh+na1dp79FwXvLVqjDGWJoKRykyBmKADXj0/0aiMpVGcg1QS16
	 2vnodnC+1jrwQ==
From: Eric Biggers <ebiggers@kernel.org>
To: stable@vger.kernel.org
Cc: fsverity@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Andrey Albershteyn <aalbersh@kernel.org>
Subject: [PATCH 6.6 2/2] fsverity: Hold inode lock while building the Merkle tree
Date: Mon, 21 Dec 2026 19:17:51 -0800
Message-ID: <20261222031751.155245-3-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222031751.155245-1-ebiggers@kernel.org>
References: <20261222031751.155245-1-ebiggers@kernel.org>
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

commit dd909128b1cd7866516c8e1874f849d2d441a0bb upstream.

FS_IOC_ENABLE_VERITY drops i_rwsem while building the Merkle tree,
relying on deny_write_access() to keep the file from changing.

However, that doesn't exclude operations that take i_rwsem without
needing a writable fd.  Some of these are available to the file owner
(or, in the case of F2FS_IOC_SET_PIN_FILE, to anyone who can open the
file) and interfere with enabling verity:

- On ext4, clearing EXT4_EXTENTS_FL on a small file converts it to
  indirect block mapping.  Yet, enabling verity still completes.  The
  next time the inode is loaded, EXT4_ERROR_INODE() is called, which can
  remount the filesystem read-only or panic.

- On f2fs, F2FS_COMPR_FL or F2FS_IOC_SET_PIN_FILE can be set on a file
  that has no blocks allocated yet.  That flips its compression or
  pinning state while the Merkle tree is being written.

Also, ext4 and f2fs write the Merkle tree using buffered writes to the
pagecache.  That isn't safe without i_rwsem; e.g., concurrently changing
EXT4_JOURNAL_DATA_FL can corrupt the journal or the tree.

Fix this by holding i_rwsem from ->begin_enable_verity() through
->end_enable_verity().

Since ->read_iter() takes i_rwsem for read for O_DIRECT on ext4 and
btrfs, read the file data using filemap_read() instead of
__kernel_read().  Note: a side effect is that these internal reads no
longer generate fsnotify access events or count towards I/O stats.

This reverses the original decision not to hold i_rwsem during the
build.  chmod, chown, unlink, O_DIRECT reads, etc. on the file will now
wait -- possibly long enough to trigger hung task warnings on very large
files.  That risk is accepted: correctness requires the lock, and
enabling verity is rare and normally done on files not otherwise in use.

A concurrent FS_IOC_ENABLE_VERITY on the same file no longer fails with
EBUSY, but rather waits on the lock (killably) then fails with EEXIST
(or continues on, if the first call failed).  This breaks xfstest
generic/572, which tests the EBUSY case and will need to be updated; it
isn't known to break any real users.  The now-unreachable EBUSY checks
in the filesystems will be removed by later commits.

Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Link: https://patch.msgid.link/20261209231745.53819-1-ebiggers@kernel.org
[Backport-notes: adapted to 6.6 not having commit f77f281b6118
 ("fsverity: use a hashtable to find the fsverity_info") and
 commit 7c373e4f1445 ("fsverity: expose verified fsverity built-in
 signatures to LSMs").]
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 Documentation/filesystems/fsverity.rst |  8 ++-
 fs/verity/enable.c                     | 80 ++++++++++++++++----------
 include/linux/fsverity.h               |  9 ++-
 3 files changed, 59 insertions(+), 38 deletions(-)

diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/filesystems/fsverity.rst
index dab77d92e5903..a62fd23abdf54 100644
--- a/Documentation/filesystems/fsverity.rst
+++ b/Documentation/filesystems/fsverity.rst
@@ -143,7 +143,12 @@ FS_IOC_ENABLE_VERITY causes the filesystem to build a Merkle tree for
 the file and persist it to a filesystem-specific location associated
 with the file, then mark the file as a verity file.  This ioctl may
 take a long time to execute on large files, and it is interruptible by
-fatal signals.
+fatal signals.  The inode lock is held for the duration, so other
+operations on the file that need it (e.g. chmod, chown, unlink, and
+direct I/O reads) will wait until the ioctl finishes.  This includes a
+concurrent FS_IOC_ENABLE_VERITY on the same file, which waits and then
+fails with EEXIST if the first one succeeded.  (Older kernels instead
+fail immediately with EBUSY in this case.)
 
 FS_IOC_ENABLE_VERITY checks for write access to the inode.  However,
 it must be executed on an O_RDONLY file descriptor and no processes
@@ -162,7 +167,6 @@ FS_IOC_ENABLE_VERITY can fail with the following errors:
 - ``EACCES``: the process does not have write access to the file
 - ``EBADF``: the file descriptor is not open for reading
 - ``EBADMSG``: the builtin signature is malformed
-- ``EBUSY``: this ioctl is already running on the file
 - ``EEXIST``: the file already has verity enabled
 - ``EFAULT``: the caller provided inaccessible memory
 - ``EFBIG``: the file is too large to enable verity on
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index c284f46d1b535..38e7bb2ccc134 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -11,6 +11,7 @@
 #include <linux/mount.h>
 #include <linux/sched/signal.h>
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 
 struct block_buffer {
 	u32 filled;
@@ -28,8 +29,8 @@ static int hash_one_block(struct inode *inode,
 
 	/*
 	 * Safety check to prevent a buffer overflow in case of a filesystem bug
-	 * that allows the file size to change despite deny_write_access(), or a
-	 * bug in the Merkle tree logic itself
+	 * that allows the file size to change despite deny_write_access() and
+	 * i_rwsem being held, or a bug in the Merkle tree logic itself
 	 */
 	if (WARN_ON_ONCE(next->is_root_hash && next->filled != 0))
 		return -EINVAL;
@@ -61,6 +62,30 @@ static int write_merkle_tree_block(struct inode *inode, const u8 *buf,
 	return err;
 }
 
+/*
+ * Read file data directly from the pagecache.  ->read_iter() can't be used,
+ * since i_rwsem is already held for write and some ->read_iter()
+ * implementations (e.g. O_DIRECT on ext4 and btrfs) take it for read.  Clear
+ * ki_flags so that IOCB_DIRECT etc. aren't inherited from @filp; this is always
+ * a pagecache read.
+ */
+static ssize_t read_data_block(struct file *filp, void *buf, size_t count,
+			       loff_t pos)
+{
+	struct kvec iov = {
+		.iov_base = buf,
+		.iov_len = count,
+	};
+	struct kiocb kiocb;
+	struct iov_iter iter;
+
+	init_sync_kiocb(&kiocb, filp);
+	kiocb.ki_flags = 0;
+	kiocb.ki_pos = pos;
+	iov_iter_kvec(&iter, ITER_DEST, &iov, 1, count);
+	return filemap_read(&kiocb, &iter, 0);
+}
+
 /*
  * Build the Merkle tree for the given file using the given parameters, and
  * return the root hash in @root_hash.
@@ -110,12 +135,11 @@ static int build_merkle_tree(struct file *filp,
 	/* Hash each data block, also hashing the tree blocks as they fill up */
 	for (offset = 0; offset < data_size; offset += params->block_size) {
 		ssize_t bytes_read;
-		loff_t pos = offset;
 
 		buffers[-1].filled = min_t(u64, params->block_size,
 					   data_size - offset);
-		bytes_read = __kernel_read(filp, buffers[-1].data,
-					   buffers[-1].filled, &pos);
+		bytes_read = read_data_block(filp, buffers[-1].data,
+					     buffers[-1].filled, offset);
 		if (bytes_read < 0) {
 			err = bytes_read;
 			fsverity_err(inode, "Error %d reading file data", err);
@@ -228,27 +252,25 @@ static int enable_verity(struct file *filp,
 		goto out;
 
 	/*
-	 * Start enabling verity on this file, serialized by the inode lock.
-	 * Fail if verity is already enabled or is already being enabled.
+	 * Hold the inode lock continuously from ->begin_enable_verity() through
+	 * ->end_enable_verity().  This serializes concurrent enables, and it
+	 * excludes operations that deny_write_access() doesn't, i.e. ones that
+	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
+	 * It's also required because ->write_merkle_tree_block() may do
+	 * buffered writes to the pagecache.
 	 */
-	inode_lock(inode);
-	if (IS_VERITY(inode))
-		err = -EEXIST;
-	else
-		err = vops->begin_enable_verity(filp);
-	inode_unlock(inode);
+	err = inode_lock_killable(inode);
 	if (err)
 		goto out;
+	if (IS_VERITY(inode)) {
+		err = -EEXIST;
+		goto out_unlock;
+	}
+	err = vops->begin_enable_verity(filp);
+	if (err)
+		goto out_unlock;
 
-	/*
-	 * Build the Merkle tree.  Don't hold the inode lock during this, since
-	 * on huge files this may take a very long time and we don't want to
-	 * force unrelated syscalls like chown() to block forever.  We don't
-	 * need the inode lock here because deny_write_access() already prevents
-	 * the file from being written to or truncated, and we still serialize
-	 * ->begin_enable_verity() and ->end_enable_verity() using the inode
-	 * lock and only allow one process to be here at a time on a given file.
-	 */
+	/* Build the Merkle tree. */
 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
 	err = build_merkle_tree(filp, &params, desc->root_hash);
 	if (err) {
@@ -269,13 +291,8 @@ static int enable_verity(struct file *filp,
 		goto rollback;
 	}
 
-	/*
-	 * Tell the filesystem to finish enabling verity on the file.
-	 * Serialized with ->begin_enable_verity() by the inode lock.
-	 */
-	inode_lock(inode);
+	/* Tell the filesystem to finish enabling verity on the file. */
 	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
-	inode_unlock(inode);
 	if (err) {
 		fsverity_err(inode, "%ps() failed with err %d",
 			     vops->end_enable_verity, err);
@@ -293,14 +310,15 @@ static int enable_verity(struct file *filp,
 		 */
 		fsverity_set_info(inode, vi);
 	}
+	inode_unlock(inode);
 out:
 	kfree(params.hashstate);
 	kfree(desc);
 	return err;
 
 rollback:
-	inode_lock(inode);
 	(void)vops->end_enable_verity(filp, NULL, 0, params.tree_size);
+out_unlock:
 	inode_unlock(inode);
 	goto out;
 }
@@ -351,8 +369,8 @@ int fsverity_ioctl_enable(struct file *filp, const void __user *uarg)
 	if (err)
 		return err;
 	/*
-	 * __kernel_read() is used while building the Merkle tree.  So, we can't
-	 * allow file descriptors that were opened for ioctl access only, using
+	 * We need to read the file data while building the Merkle tree, so
+	 * reject file descriptors that were opened for ioctl access only using
 	 * the special nonstandard access mode 3.  O_RDONLY only, please!
 	 */
 	if (!(filp->f_mode & FMODE_READ))
diff --git a/include/linux/fsverity.h b/include/linux/fsverity.h
index 139a6f5c62171..54f16aae44356 100644
--- a/include/linux/fsverity.h
+++ b/include/linux/fsverity.h
@@ -35,8 +35,7 @@ struct fsverity_operations {
 	 * @filp: a readonly file descriptor for the file
 	 *
 	 * The filesystem must do any needed filesystem-specific preparations
-	 * for enabling verity, e.g. evicting inline data.  It also must return
-	 * -EBUSY if verity is already being enabled on the given file.
+	 * for enabling verity, e.g. evicting inline data.
 	 *
 	 * i_rwsem is held for write.
 	 *
@@ -59,8 +58,8 @@ struct fsverity_operations {
 	 * inode, e.g. setting a bit in the on-disk inode.  The filesystem is
 	 * also responsible for setting the S_VERITY flag in the VFS inode.
 	 *
-	 * i_rwsem is held for write, but it may have been dropped between
-	 * ->begin_enable_verity() and ->end_enable_verity().
+	 * i_rwsem is held for write continuously from ->begin_enable_verity()
+	 * through ->end_enable_verity().
 	 *
 	 * Return: 0 on success, -errno on failure
 	 */
@@ -114,7 +113,7 @@ struct fsverity_operations {
 	 * @size: the Merkle tree block size (in bytes)
 	 *
 	 * This is only called between ->begin_enable_verity() and
-	 * ->end_enable_verity().
+	 * ->end_enable_verity(), with i_rwsem held for write.
 	 *
 	 * Return: 0 on success, -errno on failure
 	 */
-- 
2.56.1

