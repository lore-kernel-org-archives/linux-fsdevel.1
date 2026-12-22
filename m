Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909563;
	b=Ll1xaPKFBgEfkDnX7keNclP0/TJYjf1lgFVaxBu8jBNwKzQbLIfTlosrgfi5z2M2J4NU
	 h2iRn/S+eWyVN7R6/m+dDe5Whf8HHIQUoiBwRRTCIAkaF9A4xFTWD49pWIBBnJ+bi5sdE
	 u1dqqb76q8UYvFmO335jpQ7wpXpoOfKPA/y/kOO0GPl2bsvOi8KzN3Uzx3AJ2DH6E+5vb
	 eKBpo2FXpEvailbyp3yK4fD8JSm93ACMUfhzlu07wgvq2wV7ZrrgF/xTkChOuNejO7BFp
	 1CH82GXNhiOpSyAHGSnuUM9eHQgp0pmbB9xGmU0XTMPn+HGtS50DGfOWcrtCdra+NFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+rbhM0vs/9DVsYngPyWjtySUmQ1s31jLDuhEPd/eVMU=;
	b=4l1MLhijiwBQ9kkYMOI1LGvXwLC8gj6cunxeJXk50iQYJbeUeajtx291MWXlH42cakXv
	 NU8/cKYhh205EVKjrdKlQ9FA1T0b8Exulmu04XAw42BjmLKoW7z8W48eUoBLnqfvXTrNl
	 r40BFKWDt8Tm0LIfz9v+qC6ytr8hBJfHaN4y/sT0lSNMqAxRuDZ38CpuyRhocEu9QWWB7
	 LS9NjcwBOBX/pEyUXEPb4/9v78pQzC8nHzli0QNR65njNRWR+7DuP967U5hHv8fQLswQ0
	 4RJeic1CJSY7vDsT0lpdJssPan5Ac0m/nOHyaaeUN8PwsW882i02yIzAU8i9UmQ1R1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gO2ivwB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC925606A682;
	Tue, 22 Dec 2026 03:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gO2ivwB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E82A1F000DD;
	Tue, 22 Dec 2026 03:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909563;
	bh=+rbhM0vs/9DVsYngPyWjtySUmQ1s31jLDuhEPd/eVMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gO2ivwB08WlKeEylbFbFW//HmOQSPLm2Axi8GarbwCMY+Rn6sdYnLxPZ2Xz6eQp8W
	 YOQvvrW5BQNy/2QVJz4usFoLumHgZni2l7mtLLVE9+2LsUYib4eZGkCDfxAKcVI1yK
	 JZp1kn+agTf81ARajtDlK+pDAO+3Xmz908jYkyEr0eKT4EABd+d7wG3WZg/g77V3Xb
	 vNJtuACG0kbUpGjm0YV/tfHN2d/7xkWBkUae3b65KFwbcyN+UOmbR8eta3c9ftcc6o
	 sfrpUVnMQJiVL0ogNeU0oWoU4QLee/9ybynhPlmG4jFEK+uLStsSj9skgMOHh53vG/
	 gyEge79TtApiw==
From: Eric Biggers <ebiggers@kernel.org>
To: stable@vger.kernel.org
Cc: fsverity@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Andrey Albershteyn <aalbersh@kernel.org>
Subject: [PATCH 6.1 2/2] fsverity: Hold inode lock while building the Merkle tree
Date: Mon, 21 Dec 2026 19:18:48 -0800
Message-ID: <20261222031848.155310-3-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222031848.155310-1-ebiggers@kernel.org>
References: <20261222031848.155310-1-ebiggers@kernel.org>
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
[Backport-notes: adapted to 6.1 not having commit f77f281b6118
 ("fsverity: use a hashtable to find the fsverity_info") and
 commit 7c373e4f1445 ("fsverity: expose verified fsverity built-in
 signatures to LSMs").  Also dropped the change to how file data is read
 during Merkle tree construction, since 6.1 already used direct
 pagecache accesses that are compatible with i_rwsem.]
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 Documentation/filesystems/fsverity.rst |  8 +++--
 fs/verity/enable.c                     | 42 +++++++++++---------------
 include/linux/fsverity.h               |  9 +++---
 3 files changed, 28 insertions(+), 31 deletions(-)

diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/filesystems/fsverity.rst
index 3c7ddd6790baa..daa6121d28a19 100644
--- a/Documentation/filesystems/fsverity.rst
+++ b/Documentation/filesystems/fsverity.rst
@@ -140,7 +140,12 @@ FS_IOC_ENABLE_VERITY causes the filesystem to build a Merkle tree for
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
@@ -159,7 +164,6 @@ FS_IOC_ENABLE_VERITY can fail with the following errors:
 - ``EACCES``: the process does not have write access to the file
 - ``EBADF``: the file descriptor is not open for reading
 - ``EBADMSG``: the signature is malformed
-- ``EBUSY``: this ioctl is already running on the file
 - ``EEXIST``: the file already has verity enabled
 - ``EFAULT``: the caller provided inaccessible memory
 - ``EINTR``: the operation was interrupted by a fatal signal
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index 400c264bf8930..968a8048de556 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -242,27 +242,25 @@ static int enable_verity(struct file *filp,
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
 	pr_debug("Building Merkle tree...\n");
 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
 	err = build_merkle_tree(filp, &params, desc->root_hash);
@@ -290,13 +288,8 @@ static int enable_verity(struct file *filp,
 		pr_debug("Storing a %u-byte PKCS#7 signature alongside the file\n",
 			 arg->sig_size);
 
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
@@ -314,14 +307,15 @@ static int enable_verity(struct file *filp,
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
diff --git a/include/linux/fsverity.h b/include/linux/fsverity.h
index 40f14e5fed9de..7e22578b0a51e 100644
--- a/include/linux/fsverity.h
+++ b/include/linux/fsverity.h
@@ -34,8 +34,7 @@ struct fsverity_operations {
 	 * @filp: a readonly file descriptor for the file
 	 *
 	 * The filesystem must do any needed filesystem-specific preparations
-	 * for enabling verity, e.g. evicting inline data.  It also must return
-	 * -EBUSY if verity is already being enabled on the given file.
+	 * for enabling verity, e.g. evicting inline data.
 	 *
 	 * i_rwsem is held for write.
 	 *
@@ -58,8 +57,8 @@ struct fsverity_operations {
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
 	 * @log_blocksize: log base 2 of the Merkle tree block size
 	 *
 	 * This is only called between ->begin_enable_verity() and
-	 * ->end_enable_verity().
+	 * ->end_enable_verity(), with i_rwsem held for write.
 	 *
 	 * Return: 0 on success, -errno on failure
 	 */
-- 
2.56.1

