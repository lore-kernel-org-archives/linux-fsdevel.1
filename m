Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458173;
	b=DFq8pPZF9cC/K4B38fkf+FAZsVRFuaIarIva673uZA8bTePumcPdLgSxvGHzSreh8uEI
	 vTK2etdeylxajqBtLRQzH5a8hm/HeRDN8A7iZOFOU0eq06b57m0YHZ8FM55OUdv2eAgYP
	 mE8TWieZ0mc9WvyN0tVlbtLwgeDnP+VIkKDcqZVfWrhq8e7/S6pserHaFfKTkIWteimQl
	 efy9BkC8OEkGlBCVhavjmEeMbBWKoLkFCx1lW5pfZ70CA37RJ+TdyR03vKlf0bnxhQJ/2
	 3X7ICiirGDSSiAatPzo+usWyNoXEBBpdaJX4VzSEEkc8/fcrspltY216A/2Spa7AxDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458173;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P8XA86T9XnYmCh37BwK/wOSkXDpNhpLIBJGZLKMvqQQ=;
	b=SQVGF5z2cqWojJACMdoDB7Tw9AsRHupyBsBrvBip39c2r0seMPABMMueMNWm0XQP0bYW
	 TN3L/9h2O+HACJ0xkXD6OZSQziHsc4U7cDUvdPkdMew35yjpPstv+m/qOmI1eVSIKy4b/
	 M6+hDcxRzz2VjnQT80ztthfVGUcR9iAeUILsU/AX0VZ9co3ApGkFHIzHbXL7Gc5kJuYJL
	 mfsBv1Xvh2gJ/oeAFr6zVy1X8qjOH0sA3o3fvQ2eChM2YI5DV49FVqDIWClfbfiOO3VVR
	 7zCkxH8tNa0YemO5D3fOxcOaa64sPZFzu9zYbqbl/z6EekldR/KSMGisiirPhxbmX1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Ykvw96JG;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 530AE606A68C;
	Mon, 28 Dec 2026 11:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530AE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Ykvw96JG
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id EF9DAC935A; Mon, 28 Dec 2026 20:42:45 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798458165;
	bh=S/ws1WVDIjoMzAINRTF4WWy7Nkcqysvodj8bBaYarts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Ykvw96JG36ewwl46TL9kOaE6kvx70PVKN5ZUF/xb14Fw0jd0gDQBr6vO/8mthgBxH
	 Elvf0H99r+yPNXZWPsQ3pC1AOe0d2zRCqaAEhnRy0XZ1xFzljAbl2OvxZLqbkqotQA
	 QLU7ntAcqzZLcyhqPVATHoZBpEIgKS3DVQkaOiXOXTaty01PHXp7kl10yChCHl++uN
	 QWQrk4SZEUXwbwTlw2AR0g9Jno1jAFbe20rF6ZJvnHSA3SrffMIUgc5TzsEZrARDWb
	 SNYl9/j9RcrUfs2YcCyF8EgnGBZx8IMR28YeGGhxPSwapPQ+2QS9E3dCwwv5YO51HT
	 WBp6DesohUV+A==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Ali Ahmet Memis <ali@iusegentoo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 2/6] ufs: clear fs_clean of a 44bsd filesystem while it is read-write
Date: Mon, 28 Dec 2026 20:42:41 +0900
Message-ID: <20261228-ufs-suj-2-v4@snowrabbit.org>
In-Reply-To: <20261228-ufs-suj-0-v4@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
	<20261228-ufs-suj-0-v4@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

FreeBSD has fs_clean at 0 and NetBSD at 2 while a filesystem is mounted
read-write, and they set it to 1 at unmount, so that fsck checks it
after a crash.  ufs leaves it at 1, and after a crash of Linux
fsck_ffs -p on FreeBSD does not look at the filesystem:

  /dev/md0: FILE SYSTEM CLEAN; SKIPPING CHECKS

Set it to 0 when the filesystem becomes read-write, and to 1 when it
stops being so and the rest is on the disk, if it was 1 to begin with.
One that was not clean and was made read-write with remount stays not
clean, as it does on the BSDs.

This also changes what Linux does after a crash.  The next mount is
read-only, as ufs mounts a 44bsd filesystem with fs_clean 0, where it
was read-write so far.  I know of no fsck for UFS in current Linux
distributions, so the check has to be done on the BSD.  A remount to
read-write is still allowed before that.

If the 0 cannot be written, fail the mount or the remount, as ext4 does
when it cannot write its superblock.  Flush the write cache after the 0
and before the 1, so that neither changes places with other writes.

Do not set it to 1 when

 - the remount to read-only is forced, by SysRq-u, since that does not
   wait for writers or for unlinked files that are still open.  exfat
   does the same.

 - a write of metadata has failed since the filesystem became
   read-write.  An earlier sync has seen the error by then and
   sync_blockdev() does not return it again, so look at wb_err of the
   block device, as ext4 does.  Directories are in the page cache of
   their inodes, look there for theirs.

 - ufs_error() is called by a reader before the remount to read-only has
   set SB_RDONLY.  The 1 can be on the disk by then, so write the
   superblock again before the remount returns.  From then on ufs_error()
   leaves the superblock alone, as it does on any read-only mount.

I copied the disk under a mounted filesystem while files were created,
renamed and removed on it, and ran fsck_ffs of FreeBSD 15.0 on the copy.
The filesystems were UFS1 and UFS2 with journaled soft updates, the UFS2
with its check hashes turned off, as Linux does not keep them and fsck
stops there first.  Without the patch fsck_ffs -p skipped all eight
copies, and fsck_ffs -fn found 161 to 224 errors in each.  With it none
was skipped.  After an unmount or a remount to read-only fsck_ffs -fn
finds nothing.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v4: SB_RDONLY is set in s_clean_lock and ufs_set_bad() looks at it there,
and the remount writes out what ufs_set_bad() did before that.  In v3 the
1 could stay on the disk until the writeback of the device.  Return early
after an error.
A reader that is in ufs_error() already but takes the lock after
SB_RDONLY is set does not change the superblock.  fs_clean stays 1, and a
remount to read-write goes through.  I could see this with a delay before
the lock; v3 wrote the 0 about 31 seconds later there, and refused the
remount.  It is the same as an error found on a filesystem
that is already read-only, which ufs does not record either.
READ_ONCE() and WRITE_ONCE() for s_was_clean.  The message says "do not
set it to 1", since until the last patch an error leaves 0xff and not 0.
v3: the errors, the flushes, the forced remount and the lock against
ufs_error() are new.  ufs_error() and ufs_panic() share ufs_set_bad().
v2: the work is stopped by the previous patch before this writes
fs_clean.

 fs/ufs/dir.c   |   3 +
 fs/ufs/super.c | 148 ++++++++++++++++++++++++++++++++++++++++---------
 fs/ufs/ufs.h   |   3 +
 fs/ufs/util.c  |  10 +++-
 fs/ufs/util.h  |   2 +-
 5 files changed, 138 insertions(+), 28 deletions(-)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index e96174b73..edee0081e 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -62,6 +62,9 @@ static int ufs_handle_dirsync(struct inode *dir)
 	int err;
 
 	err = filemap_write_and_wait(dir->i_mapping);
+	/* A block is lost.  An fsync() can have taken the error, not wb_err. */
+	if (errseq_check(&dir->i_mapping->wb_err, 0))
+		WRITE_ONCE(UFS_SB(dir->i_sb)->s_was_clean, false);
 	if (!err)
 		err = sync_inode_metadata(dir, 1);
 	return err;
diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index c550151fb..96b6ccb0b 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -269,25 +269,31 @@ static void ufs_print_cylinder_stuff(struct super_block *sb,
 
 static const struct super_operations ufs_super_ops;
 
+/*
+ * SB_RDONLY needs s_umount, see sb_set_emergency_ro(). The superblock
+ * marked bad goes out with the block device.
+ */
+static void ufs_set_bad(struct super_block *sb)
+{
+	struct ufs_sb_info *sbi = UFS_SB(sb);
+	struct ufs_super_block_first *usb1 = ubh_get_usb_first(sbi->s_uspi);
+
+	/* A remount to read-only writes this out, or this sees SB_RDONLY. */
+	spin_lock(&sbi->s_clean_lock);
+	if (!sb_rdonly(sb) && sb_set_emergency_ro(sb)) {
+		usb1->fs_clean = UFS_FSBAD;
+		ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
+	}
+	spin_unlock(&sbi->s_clean_lock);
+}
+
 void ufs_error (struct super_block * sb, const char * function,
 	const char * fmt, ...)
 {
-	struct ufs_sb_private_info * uspi;
-	struct ufs_super_block_first * usb1;
 	struct va_format vaf;
 	va_list args;
 
-	uspi = UFS_SB(sb)->s_uspi;
-	usb1 = ubh_get_usb_first(uspi);
-	
-	/*
-	 * SB_RDONLY needs s_umount, see sb_set_emergency_ro(). The superblock
-	 * marked bad goes out with the block device.
-	 */
-	if (!sb_rdonly(sb) && sb_set_emergency_ro(sb)) {
-		usb1->fs_clean = UFS_FSBAD;
-		ubh_mark_buffer_dirty(USPI_UBH(uspi));
-	}
+	ufs_set_bad(sb);
 	va_start(args, fmt);
 	vaf.fmt = fmt;
 	vaf.va = &args;
@@ -308,19 +314,10 @@ void ufs_error (struct super_block * sb, const char * function,
 void ufs_panic (struct super_block * sb, const char * function,
 	const char * fmt, ...)
 {
-	struct ufs_sb_private_info * uspi;
-	struct ufs_super_block_first * usb1;
 	struct va_format vaf;
 	va_list args;
-	
-	uspi = UFS_SB(sb)->s_uspi;
-	usb1 = ubh_get_usb_first(uspi);
-	
-	/* See ufs_error(). */
-	if (!sb_rdonly(sb) && sb_set_emergency_ro(sb)) {
-		usb1->fs_clean = UFS_FSBAD;
-		ubh_mark_buffer_dirty(USPI_UBH(uspi));
-	}
+
+	ufs_set_bad(sb);
 	va_start(args, fmt);
 	vaf.fmt = fmt;
 	vaf.va = &args;
@@ -599,6 +596,77 @@ out:
 	UFSD("EXIT\n");
 }
 
+/*
+ * FreeBSD keeps fs_clean at 0 and NetBSD at 2 or 0 while a filesystem is
+ * mounted read-write, and at 1 otherwise, so that their fsck checks it after
+ * a crash.  Use 0 here.
+ */
+static int ufs_44bsd_set_active(struct super_block *sb)
+{
+	struct ufs_sb_info *sbi = UFS_SB(sb);
+	struct ufs_super_block_first *usb1 = ubh_get_usb_first(sbi->s_uspi);
+	__s8 clean = usb1->fs_clean;
+	int err;
+
+	if ((sbi->s_flags & UFS_ST_MASK) != UFS_ST_44BSD)
+		return 0;
+	/* Only errors from here on matter to ufs_44bsd_set_clean(). */
+	errseq_check_and_advance(&sb->s_bdev->bd_mapping->wb_err,
+				 &sbi->s_bdev_wb_err);
+	WRITE_ONCE(sbi->s_was_clean, clean == UFS_FSCLEAN);
+	usb1->fs_clean = UFS_FSACTIVE;
+	ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
+	err = ubh_sync_block(USPI_UBH(sbi->s_uspi));
+	/* This has to be on the disk before anything else changes there. */
+	if (!err)
+		err = blkdev_issue_flush(sb->s_bdev);
+	if (err) {
+		pr_err("(device %s): cannot mark the filesystem active, error %d\n",
+		       sb->s_id, err);
+		usb1->fs_clean = clean;
+	}
+	return err;
+}
+
+/*
+ * Nothing here has repaired a filesystem that was not clean to begin with or
+ * that has an error, so leave it to fsck.
+ */
+static void ufs_44bsd_set_clean(struct super_block *sb)
+{
+	struct ufs_sb_info *sbi = UFS_SB(sb);
+	struct ufs_super_block_first *usb1 = ubh_get_usb_first(sbi->s_uspi);
+	int err;
+
+	if ((sbi->s_flags & UFS_ST_MASK) != UFS_ST_44BSD ||
+	    !READ_ONCE(sbi->s_was_clean) || sb_emergency_ro(sb))
+		return;
+	/*
+	 * Everything else has to be on the disk before it is called clean.
+	 * sync_blockdev() does not return an error that a sync before it has
+	 * seen.
+	 */
+	err = sync_blockdev(sb->s_bdev);
+	if (!err)
+		err = errseq_check(&sb->s_bdev->bd_mapping->wb_err,
+				   sbi->s_bdev_wb_err);
+	if (!err)
+		err = blkdev_issue_flush(sb->s_bdev);
+	if (err) {
+		pr_err("(device %s): not marking the filesystem clean, error %d\n",
+		       sb->s_id, err);
+		return;
+	}
+	/* A reader can still run into ufs_set_bad() during a remount. */
+	spin_lock(&sbi->s_clean_lock);
+	if (READ_ONCE(sbi->s_was_clean) && !sb_emergency_ro(sb)) {
+		usb1->fs_clean = UFS_FSCLEAN;
+		ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
+	}
+	spin_unlock(&sbi->s_clean_lock);
+	ubh_sync_block(USPI_UBH(sbi->s_uspi));
+}
+
 /**
  * ufs_put_super_internal() - put on-disk intrenal structures
  * @sb: pointer to super_block structure
@@ -727,8 +795,10 @@ static void ufs_put_super(struct super_block *sb)
 	 */
 	cancel_delayed_work_sync(&sbi->sync_work);
 	/* NULL if a remount to read-only freed the cylinder groups */
-	if (sbi->s_ucg)
+	if (sbi->s_ucg) {
 		ufs_put_super_internal(sb);
+		ufs_44bsd_set_clean(sb);
+	}
 
 	ubh_brelse_uspi (sbi->s_uspi);
 	kfree (sbi->s_uspi);
@@ -795,6 +865,7 @@ static int ufs_fill_super(struct super_block *sb, struct fs_context *fc)
 	
 	mutex_init(&sbi->s_lock);
 	spin_lock_init(&sbi->work_lock);
+	spin_lock_init(&sbi->s_clean_lock);
 	INIT_DELAYED_WORK(&sbi->sync_work, delayed_sync_fs);
 
 	sbi->s_flavour = ctx->flavour;
@@ -1260,6 +1331,14 @@ magic_found:
 		ret = -ENOMEM;
 		goto failed_cg;
 	}
+	if (!sb_rdonly(sb)) {
+		ret = ufs_44bsd_set_active(sb);
+		if (ret) {
+			dput(sb->s_root);
+			sb->s_root = NULL;
+			goto failed_cg;
+		}
+	}
 
 	UFSD("EXIT\n");
 	return 0;
@@ -1322,8 +1401,19 @@ static int ufs_reconfigure(struct fs_context *fc)
 				ufs_set_fs_state(sb, usb1, usb3,
 					UFS_FSOK - fs32_to_cpu(sb, usb1->fs_time));
 			ubh_mark_buffer_dirty (USPI_UBH(uspi));
+			/* A forced remount does not wait for writers. */
+			if (!(fc->sb_flags & SB_FORCE))
+				ufs_44bsd_set_clean(sb);
 		}
+		spin_lock(&UFS_SB(sb)->s_clean_lock);
 		sb->s_flags |= SB_RDONLY;
+		spin_unlock(&UFS_SB(sb)->s_clean_lock);
+		/* What ufs_set_bad() did until then must not wait for writeback. */
+		if (sb_emergency_ro(sb) &&
+		    (ubh_sync_block(USPI_UBH(uspi)) ||
+		     blkdev_issue_flush(sb->s_bdev)))
+			pr_err("(device %s): cannot write the superblock after an error\n",
+			       sb->s_id);
 	} else {
 	/*
 	 * fs was mounted as ro, remounting rw
@@ -1333,6 +1423,8 @@ static int ufs_reconfigure(struct fs_context *fc)
 		mutex_unlock(&UFS_SB(sb)->s_lock);
 		return -EINVAL;
 #else
+		int err;
+
 		if (ufstype != UFS_MOUNT_UFSTYPE_SUN && 
 		    ufstype != UFS_MOUNT_UFSTYPE_SUNOS &&
 		    ufstype != UFS_MOUNT_UFSTYPE_44BSD &&
@@ -1347,6 +1439,12 @@ static int ufs_reconfigure(struct fs_context *fc)
 			mutex_unlock(&UFS_SB(sb)->s_lock);
 			return -EPERM;
 		}
+		err = ufs_44bsd_set_active(sb);
+		if (err) {
+			ufs_free_cylinder_structures(sb);
+			mutex_unlock(&UFS_SB(sb)->s_lock);
+			return err;
+		}
 		sb->s_flags &= ~SB_RDONLY;
 #endif
 	}
diff --git a/fs/ufs/ufs.h b/fs/ufs/ufs.h
index 541566f5b..246baa298 100644
--- a/fs/ufs/ufs.h
+++ b/fs/ufs/ufs.h
@@ -26,6 +26,9 @@ struct ufs_sb_info {
 	unsigned short s_cg_loaded;
 	unsigned s_flavour;
 	unsigned s_on_err;
+	bool s_was_clean;	/* 44bsd: mark it clean when it gets read-only */
+	errseq_t s_bdev_wb_err;	/* 44bsd: wb_err of s_bdev at that time */
+	spinlock_t s_clean_lock; /* fs_clean, ufs_error() against a remount */
 	struct super_block *sb;
 	int work_queued; /* non-zero if the delayed work is queued */
 	struct delayed_work sync_work; /* FS sync delayed work */
diff --git a/fs/ufs/util.c b/fs/ufs/util.c
index dff6f7461..1a2431464 100644
--- a/fs/ufs/util.c
+++ b/fs/ufs/util.c
@@ -99,17 +99,23 @@ void ubh_mark_buffer_dirty (struct ufs_buffer_head * ubh)
 		mark_buffer_dirty (ubh->bh[i]);
 }
 
-void ubh_sync_block(struct ufs_buffer_head *ubh)
+int ubh_sync_block(struct ufs_buffer_head *ubh)
 {
+	int err = 0;
+
 	if (ubh) {
 		unsigned i;
 
 		for (i = 0; i < ubh->count; i++)
 			write_dirty_buffer(ubh->bh[i], 0);
 
-		for (i = 0; i < ubh->count; i++)
+		for (i = 0; i < ubh->count; i++) {
 			wait_on_buffer(ubh->bh[i]);
+			if (buffer_write_io_error(ubh->bh[i]))
+				err = -EIO;
+		}
 	}
+	return err;
 }
 
 void ubh_bforget (struct ufs_buffer_head * ubh)
diff --git a/fs/ufs/util.h b/fs/ufs/util.h
index 391bb4f11..d804f0958 100644
--- a/fs/ufs/util.h
+++ b/fs/ufs/util.h
@@ -263,7 +263,7 @@ extern struct ufs_buffer_head * ubh_bread_uspi(struct ufs_sb_private_info *, str
 extern void ubh_brelse (struct ufs_buffer_head *);
 extern void ubh_brelse_uspi (struct ufs_sb_private_info *);
 extern void ubh_mark_buffer_dirty (struct ufs_buffer_head *);
-extern void ubh_sync_block(struct ufs_buffer_head *);
+int ubh_sync_block(struct ufs_buffer_head *ubh);
 extern void ubh_bforget (struct ufs_buffer_head *);
 extern int  ubh_buffer_dirty (struct ufs_buffer_head *);
 
-- 
2.54.0 (Apple Git-157)

