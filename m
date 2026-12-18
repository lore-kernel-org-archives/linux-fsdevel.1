Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614454;
	b=06RIUobm1zSbHaYcMMeVOrzqP5jB3J4aXsxm7tn9bkJk6n0Ks+k/AID1OzlHFrQAowil
	 7M4JuzPu0ycDVvzZpI4KKpqeBxDJLMgUWxYCKPeQgCVsyEfmBoLvdnSIVkI84VxbWWP4L
	 y1iJEzuSVamUhNPeza4xCl5DwFSGrJs6qTpa0GSst97Lw+d5Adj0x7VD3H9ZLEneEbGhy
	 Glj9SqQDSLF8ORi5TpABpyozyzWgUdLGWeB51Tb8siwEVdXk5tAygbVYZmBX+PhmDIdmZ
	 Vf8EwrgAwXw40wFB033quJmTRuLyUmTiTckbOgQM/iwQZmOdTrnJWmrqH1aL6KS8wjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Pj5jnpvq5C5poUvjiisL5jDWWIroEW8n9+HSGu6sPMQ=;
	b=mKZjb+ze2lmmLoPbLhhlRC2wb9Fn+IOnwToVCb384Y/WjvGA5bW+XhWZ0LUgIEtCBYBf
	 rOj4nz5zAMac1TqrJHzTCOTOqtvqN+UogNKGwsDFtNzE95ywClk+xJhVyShDvbGQhRQuz
	 mrIXiOPEo25JrfLD8AGB1yl89MRjPv8NYP+w8GdGz9Oh/gCfA0uoSS0p+MjM7iS5iwH8N
	 tlHrX8u4dbvjfcEndPsLjGUWQ0s5QFTUKeAIkOncPOtEIbs7yvqgSfnqn29QtOMfLz/Vh
	 Uwdrk+3eAjaTXSHr7P4USeOdLkWdxmSJZQnDg2ZTGqITtUzaeU+dGYh3RpULg7B5Vmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DQNnttx/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78736606A69C;
	Fri, 18 Dec 2026 17:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQNnttx/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 085511F000DB;
	Fri, 18 Dec 2026 17:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614454;
	bh=Pj5jnpvq5C5poUvjiisL5jDWWIroEW8n9+HSGu6sPMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DQNnttx/qLsukeqbGQhqPfVXJp7wpBOv/N0YCVQIW5/UO/J+BfPLZNFlXbPHx+5hx
	 L7sYZD9/RYIJwuB5ZkYnrYRBj4u5rTtRlYOgrBkF1h4F3KbVzVXtI5Ofy71LjmUYor
	 c4vfclbMAkzJrkPKFabfuYCbSQR4aVybp7Gge4oG1sF/1xor0aEFDrsHEKtxYDnPx7
	 /U9OdEAIxxHouWPzxYO/Vhkrmvi5qMfMuovIuNrbnYotCr+x9pep39RsVYq2kcy3jg
	 8L72TYxbR4sIBx4/CE+RySTcjQiJEz7JYIIErwLv/alY2A3/5j1MMunZnj55ud8E7P
	 8R0HNggh+5Wyw==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 19/21 for v7.5] vfs super
Date: Fri, 18 Dec 2026 18:19:03 +0100
Message-ID: <20261218-vfs-7.5-rc1.super-95ca5e649b2a@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218-vfs-v75-0b0253d279f9@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=37263; i=brauner@kernel.org; h=from:subject:message-id; bh=88y2M/HZb4m4sRccPeEwc9jX2zDE4dPFRy6DQCMUHVs=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsqDdvWa/UX9+MpCmiC6UFUsxWOdfF/qcdlP FOCGNAGh+mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrKgAKCRCOsFbVPuyx LaTUD/0eQeOpsaawIwyYuFfaK/PUdcqBxQNZmK+OzmNRf7JY4BLQZxujjGgGgpaPwEyECU5my/8 eX7eR1hcgof2HIp8MPGjnXFAGem33gqyK4wkVaQa8kZMtWWgRiulIYqmYntimLJpIOVl3QJ9CKN egiGrz9vWkz5GwYb5B2xea8jxuAtTxrPZJxCvV0mHimSoSWttUBjoSlf+8lnXAnF6pjsBBznksq V61QZh6Ql5DCAEzvAPv5za0FmQgKWDAbPF1HaWLoKqNNBhNAgDghmg1JNYnaGLk/xNIYn0bGrRG G7fO2uAtb89T6+BjoUymkJmnZwFcb8WM29f9w69NzmLKvmlVTBtSlOc7ybIiuv5w/lJWlHxbFlH zd7WiwXX9btOzGXRqbUpvz2AeZ5PVYAVqiYWS49nLRHuepzc+1pcmXyjbZCIZLDIA/o35FNwb+C 9dV1EuDmX7izTGmDD+LJ09oPfkMCjPpQd1JAqRSYiCFGG4ZhHU9kLo+tHCeHFQGYwxCvpygLTsd iVWrbFhoVAeHjwyegp4vqYdUogbOVYpQY5sIeuQ1bf/k2Zz5sPSJXamprui20LUqHCyoTCbg7H0 EVMwcI5Hh/nL01GynNqsB7B1mmhRh9g/OPbm1X7XcL7XiNptPOXBpFKM75/RCGnzfBUMMOdDiCh fUwwyMR4y
 aK3OFg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the super work for this cycle:

- Stop filesystems from setting SB_RDONLY after errors

  A lot of filesystems handle errors by setting SB_RDONLY from whatever
  context ran into the error and without holding s_umount. But SB_RDONLY
  is only supposed to change under s_umount through a proper remount.
  This races with everyone else changing sb->s_flags and it breaks
  freezing. freeze_super() and thaw_super() use sb_rdonly() to decide
  whether they need to take or release the s_writers rwsems. If an error
  happens while the filesystem is frozen thaw_super() leaves them locked
  and all writers hang in sb_start_write() after that. jfs even crashes
  on umount.

  ext4 and f2fs already stopped doing this and refuse modifications
  themselves. Doing the same in all other filesystems would mean adding
  the same checks to ->open, ->setattr, ->fsync and friends everywhere.
  So instead we add a generic emergency read-only state as Jan
  suggested. A filesystem now calls sb_set_emergency_ro() where it used
  to set SB_RDONLY. That sets SB_STATE_EMERGENCY_RO in the new
  sb->s_state field. The bit is never cleared and SB_RDONLY stays
  untouched so freezing keeps working.

  The VFS refuses modifications with EROFS in all the places where it
  does so for sb_rdonly(), also for files that were opened before the
  error. It also refuses to remount such a superblock read-write or to
  freeze it and doesn't sync it anymore. /proc/mounts, statmount() and
  statfs() report it as read-only.

  ext2, ext4, jfs, nilfs2, fat, exfat, hfs, affs, ufs, hpfs, ntfs,
  ocfs2, zonefs, btrfs and ubifs use the new state. gfs2 doesn't set
  SB_RDONLY on withdraw anymore and efivarfs tracks read-only efivar ops
  itself. With this no filesystem changes SB_RDONLY outside of mount and
  remount.

  Emergency remount (sysrq-u) has to be able to remount such a
  filesystem read-only now. ext4 in its emergency state and xfs after a
  shutdown refused that and exfat and ocfs2 refused any remount that
  didn't repeat all of their mount options. So emergency remount WARNed
  for all of them. gfs2 hit a BUG_ON() when it was remounted read-only
  while a withdraw was pending. All of that is fixed.

  ecryptfs now falls back to a read-only lower file as otherwise every
  lookup of a regular file on top of such a filesystem fails with EROFS.
  This also fixes a BUG() in jfs on umount after an error.

  There are user-visible changes but I think they're all fine. After an
  error "mount -o remount,rw" doesn't make the filesystem writable
  again. That's what ext4 has been doing since v6.12. Writes through
  file descriptors opened before the error, fsync(), syncfs() and Q_SYNC
  fail with EROFS. And FIFREEZE and device-mapper suspend with lockfs
  fail with EROFS like they already did for ext4.

- Don't let a stuck mount or unmount take everyone else with it

  In container workloads a single stuck mount can take out all other
  containers on the host. An unmount holds s_umount while it writes the
  filesystem out and on a dead device that takes forever. sync(2),
  drop_caches, quotactl(), ustat() and BLKFLSBUF all walk the
  superblocks and wait for s_umount until the unmount is done. They
  can't be killed while they wait and in the end they only find out that
  the superblock is going away.

  The same happens at the other end of a superblock's life. A superblock
  is put on the lists in sget_fc() but only becomes usable once
  vfs_get_tree() sets SB_BORN and super_lock() waits for that without
  being killable. A mount that is stuck on a dead device or on a server
  that went away blocks everyone behind it as well.

  Josef's three series address this:

  * super_lock() fails right away for a superblock that is being shut
    down instead of waiting for s_umount. Callers that actually need the
    unmount to be over such as sync(2), freezing for suspend and the
    block device callbacks now wait for that explicitly. sync(2),
    BLKFLSBUF and a new mount waiting for the old superblock to go away
    can be killed while they wait.

  * sync(2), drop_caches and Q_SYNC skip superblocks that aren't born
    yet. Nobody can have written to a filesystem that isn't mounted yet.
    A second mount of the same device, ustat(), quotactl() and BLKFLSBUF
    still wait for it but can be killed now.

  * syncfs(2), quotactl_fd(2), umount(2) of the root and remounts
    through mount(2) and fsconfig(2) can be killed while they wait for
    s_umount. Otherwise a remount that queued up behind a syncfs(2) on a
    dead device blocks every later reader of s_umount and none of them
    can be killed.

  On top of this I folded the four ways to lock a superblock and the two
  ways to wait for one that is being shut down into a single
  super_lock() that takes SUPER_LOCK_EXCL, SUPER_LOCK_KILLABLE and
  SUPER_LOCK_WAIT_SHUTDOWN. sync(2) can now also be killed while it
  waits for s_umount of a live superblock.

  This is only a first step. For example, syncfs(2) still can't be
  killed while it waits for writeback.

- Take freeze protection where it was missing

  zloop, the nvme target's file backend and the scsi target's fileio
  backend with fd_async_io=1 call ->write_iter() of their backing files
  without taking freeze protection. Their writes go straight through to
  a frozen filesystem and ext4 triggers a warning. loop does the same
  for discard and write zeroes, the fileio backend for UNMAP and zloop
  when it records its write pointers. The same goes for the truncate of
  the core file in coredump, storing the uuid xattr when mounting
  overlayfs, the truncate on OPEN in nfsd and the BPF xattr kfuncs.

  Add kiocb_write_iter() and kiocb_end_write_iter() so drivers that
  call ->write_iter() with their own kiocb don't have to open-code
  taking and dropping freeze protection anymore. Christoph pointed out
  that open-coding this everywhere is fragile. loop and
  vfs_iocb_iter_write() use them now as well.

  The fileio backend also freed its aio command in the completion
  callback while the filesystem could still use the kiocb. KASAN caught
  ext4 doing that for direct reads. fileio now keeps the command alive
  until ->read_iter() or ->write_iter() return just like loop, zloop and
  fs/backing-file.c do.

- Fix a bunch of bugs in freezing, reconfiguration and error reporting.
  Most of them are old. All fixes are tagged for stable and most come
  with a selftest:

  * Fix a deadlock in emergency remount (sysrq-u) when it races with an
    umount.

  * Don't WARN on resume for a filesystem that was frozen through
    FIFREEZE or through its block device. With panic_on_warn the resume
    panicked.

  * Make quotactl() properly wait for the thaw of a frozen read-only
    superblock. It used to spin on a cpu and couldn't be killed.

  * Fix two bugs in the fserror code. A missing barrier could make
    umount hang forever and a failed xfs or f2fs mount could free the
    superblock while an error report was still pending.

  * Don't leave superblocks frozen when fs_bdev_freeze() fails to sync
    the device after it had already frozen them.

  * Don't keep a device frozen for good when FITHAW dropped the freeze
    behind device-mapper's back. qemu-guest-agent does exactly that on
    every guest-fsfreeze-thaw.

  * Don't make a read-only superblock read-write when it is reconfigured
    through fspick() without "rw" or through a context that was used for
    a reconfiguration before.

- Account the block device page cache of mounted filesystems to the
  root memcg

  Filesystems such as ext4 cache shared metadata in the page cache of
  the block device through buffer heads. Accounting these pages to
  individual memcgs can trigger foreign writeback of the whole wb that
  owns the block device inode including unrelated file data. Instead,
  set AS_KERNEL_FILE on the block device mapping while a filesystem
  uses it so new pages are accounted to the root memcg.

  Julian tested this with ext4 on a device limited to 200 MiB/s and four
  memcgs doing buffered writes next to direct writes. Background write
  I/O went down from 6.178 GiB to 1.652 GiB and foreground bandwidth
  went up by 23%.

- Return -EALREADY instead of -EINVAL from thaw_super() for a thaw that
  finds nothing to drop. The block device thaw doesn't have to guess
  anymore whether the freeze is already gone. FITHAW still reports
  -EINVAL to userspace.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

[1]: https://lore.kernel.org/linux-next/av28A8BdSAcVJWk0@sirena.org.uk

This conflicts with mainline in drivers/nvme/target/io-cmd-file.c
between commit bcd5316e708d4 ("nvmet: use overflow-safe range checks in
the file backend") in mainline and commit 054280c7786b6 ("nvmet: take
freeze protection for writes to files") from this tree. Both add a new
helper right after nvmet_file_io_done(). Keep both:

diff --cc drivers/nvme/target/io-cmd-file.c
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@@ -121,19 -117,12 +121,25 @@@ static void nvmet_file_io_done(struct k
  	nvmet_req_complete(req, status);
  }

 +static bool nvmet_file_check_lba_range(struct nvmet_req *req, u64 slba,
 +				       u64 len, loff_t *pos)
 +{
 +	u64 pos64;
 +
 +	if (check_shl_overflow(slba, req->ns->blksize_shift, &pos64) ||
 +	    pos64 > req->ns->size || len > req->ns->size - pos64)
 +		return false;
 +
 +	*pos = pos64;
 +	return true;
 +}
 +
+ static void nvmet_file_io_complete(struct kiocb *iocb, long ret)
+ {
+ 	kiocb_end_write_iter(iocb);
+ 	nvmet_file_io_done(iocb, ret);
+ }
+
  static bool nvmet_file_execute_io(struct nvmet_req *req, int ki_flags)
  {
  	ssize_t nr_bvec = req->sg_cnt;

It also conflicts with five of the earlier tags in this pull request
series, so please merge it after them:

- with vfs-7.5-rc1.misc in fs/ufs/super.c between commit 0f97da93e6172
  ("ufs: free cylinder group structures on late mount failure") from
  that tag and commit 06ba19d831bd5 ("ufs: don't set SB_RDONLY after
  filesystem errors") from this tag. The misc tag moves the freeing of
  the cylinder group structures into ufs_free_cylinder_structures() and
  this tag skips writing the summary back after an error and jumps
  straight to the freeing. Keep the release label from this tag in front
  of the version from the misc tag.
- with vfs-7.5-rc1.directory, vfs-7.5-rc1.lookup and vfs-7.5-rc1.procfs
  in Documentation/filesystems/porting.rst. Add the entry from this tag
  after theirs.
- with vfs-7.5-rc1.directory, vfs-7.5-rc1.lookup and vfs-7.5-rc1.readdir
  in tools/testing/selftests/filesystems/.gitignore and
  tools/testing/selftests/filesystems/Makefile. Keep all the tests.

diff --cc fs/ufs/super.c
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@@ -614,6 -595,11 +616,10 @@@ static void ufs_put_super_internal(stru

  	UFSD("ENTER\n");

 -	base = space = (char*) sbi->s_csp;
+ 	/* Don't write anything back after an error, see ufs_error(). */
+ 	if (sb_emergency_ro(sb))
+ 		goto release;
+
  	ufs_put_cstotal(sb);
  	size = uspi->s_cssize;
  	blks = (size + uspi->s_fsize - 1) >> uspi->s_fshift;
@@@ -630,9 -615,19 +636,10 @@@
  		mark_buffer_dirty(bh);
  		brelse(bh);
  	}
+ release:
 -	for (i = 0; i < sbi->s_cg_loaded; i++) {
 -		ufs_put_cylinder (sb, i);
 -		kfree (sbi->s_ucpi[i]);
 -	}
 -	for (; i < UFS_MAX_GROUP_LOADED; i++)
 -		kfree (sbi->s_ucpi[i]);
 -	for (i = 0; i < uspi->s_ncg; i++)
 -		brelse (sbi->s_ucg[i]);
 -	kfree (sbi->s_ucg);
 -	sbi->s_ucg = NULL;
 -	kfree (base);
 -	sbi->s_csp = NULL;
 +	for (i = 0; i < sbi->s_cg_loaded; i++)
 +		ufs_put_cylinder(sb, i);
 +	ufs_free_cylinder_structures(sb);

  	UFSD("EXIT\n");
  }
diff --cc tools/testing/selftests/filesystems/.gitignore
--- a/tools/testing/selftests/filesystems/.gitignore
+++ b/tools/testing/selftests/filesystems/.gitignore
@@@ -9,6 -7,4 +9,7 @@@ mgtime_tes
  idmapped_tmpfile
  ustat_test
  rw_hint_test
 +pseudo_backing_test
 +readdir_fault_test
 +readdir_eof_test
+ fspick_reconfigure_test
diff --cc tools/testing/selftests/filesystems/Makefile
--- a/tools/testing/selftests/filesystems/Makefile
+++ b/tools/testing/selftests/filesystems/Makefile
@@@ -1,13 -1,12 +1,15 @@@
  # SPDX-License-Identifier: GPL-2.0

  CFLAGS += $(KHDR_INCLUDES)
 -TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test
 -TEST_GEN_PROGS += idmapped_tmpfile fspick_reconfigure_test
 +TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test open_o_creat_o_dir
- TEST_GEN_PROGS += idmapped_tmpfile pseudo_backing_test readdir_fault_test readdir_eof_test
++TEST_GEN_PROGS += idmapped_tmpfile pseudo_backing_test readdir_fault_test readdir_eof_test fspick_reconfigure_test
  TEST_GEN_PROGS_EXTENDED := dnotify_test
 +TEST_GEN_PROGS += mgtime_test
 +
 +LOCAL_HDRS += readdir_hold.h

+ LOCAL_HDRS += wrappers.h freeze/loop_util.h
+
  include ../lib.mk

  $(OUTPUT)/idmapped_tmpfile: LDLIBS += -lcap

Merge conflicts with other trees
================================

[1]: https://lore.kernel.org/linux-next/avxQNpa-V0yefH6d@sirena.org.uk
     https://lore.kernel.org/linux-next/av2mOPyANz3H59F5@sirena.org.uk
     https://lore.kernel.org/linux-next/axa46pHWfKaP6KcP@sirena.org.uk
     https://lore.kernel.org/linux-next/20261124174726.2223430-1-sashal@kernel.org

This conflicts with the exfat tree in fs/exfat/file.c and
fs/exfat/inode.c between commits b900c61a3f21b ("exfat: drain dirty
pages after forced shutdown"), cfdee4e5f5764 ("exfat: coordinate direct
writes with mmap faults"), e70ec3eaac957 ("exfat: increase VDL before
unlocking initialized folios") and b043a23f33aba ("exfat: do not change
the volume label of a read-only mount") from the exfat tree and commit
788f21d1f1923 ("exfat: don't set SB_RDONLY after filesystem errors")
from this tree. This tree turns the write side shutdown checks into
exfat_emergency_state() checks which also fail after a filesystem
error. Keep those in the conflicting hunks in fs/exfat/file.c (cf. the
resolution in [1]).

Note that the textual conflicts aren't the whole story. b900c61a3f21b
moves the shutdown check from exfat_writepages() into
exfat_writeback_range(). That merges cleanly but keeps
exfat_forced_shutdown() and so writeback keeps writing dirty data after
an error with errors=remount-ro. It needs to be exfat_emergency_state()
as well. exfat_writepages() takes the exfat side and loses the ret
variable this tree added:

diff --cc fs/exfat/iomap.c
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@@ -261,11 -261,16 +261,16 @@@ const struct iomap_ops exfat_write_ioma
  static ssize_t exfat_writeback_range(struct iomap_writepage_ctx *wpc,
  		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
  {
+ 	struct inode *inode = wpc->inode;
++	int error;
+
 -	if (exfat_forced_shutdown(inode->i_sb))
 -		return -EIO;
++	error = exfat_emergency_state(inode->i_sb);
++	if (error)
++		return error;
+
  	if (offset < wpc->iomap.offset ||
  	    offset >= wpc->iomap.offset + wpc->iomap.length) {
--		int error;
--
- 		error = __exfat_iomap_begin(wpc->inode, offset, len,
+ 		error = __exfat_iomap_begin(inode, offset, len,
  				0, &wpc->iomap, false);
  		if (error)
  			return error;

b900c61a3f21b also adds an exfat_forced_shutdown() check to
exfat_page_mkwrite() right after the exfat_emergency_state() check from
this tree. exfat_emergency_state() already covers it, so it can go.

[2]: https://lore.kernel.org/linux-next/aw7AHRp8MVmtotK2@sirena.org.uk

This conflicts with the gfs2 tree in fs/gfs2/util.c between commit
2e177e272b59c ("gfs2: fix withdraw after SDF_JOURNAL_LIVE clearing")
from the gfs2 tree and commit cb9a7305d280c ("gfs2: wait for a pending
withdraw before remounting read-only") from this tree. The gfs2 tree
removes the early return from do_withdraw() for a journal that isn't
live anymore and this tree wakes up the waiters when it clears
SDF_JOURNAL_LIVE:

diff --cc fs/gfs2/util.c
--- a/fs/gfs2/util.c
+++ b/fs/gfs2/util.c
@@@ -117,7 -117,11 +117,7 @@@ void gfs2_freeze_unlock(struct gfs2_sb
  static void do_withdraw(struct gfs2_sbd *sdp)
  {
  	down_write(&sdp->sd_log_flush_lock);
- 	clear_bit(SDF_JOURNAL_LIVE, &sdp->sd_flags);
 -	if (!test_bit(SDF_JOURNAL_LIVE, &sdp->sd_flags)) {
 -		up_write(&sdp->sd_log_flush_lock);
 -		return;
 -	}
+ 	clear_and_wake_up_bit(SDF_JOURNAL_LIVE, &sdp->sd_flags);
  	gfs2_ail_drain(sdp); /* frees all transactions */
  	up_write(&sdp->sd_log_flush_lock);

[3]: https://lore.kernel.org/linux-next/axgEbddbe6gUOU7X@sirena.org.uk
     https://lore.kernel.org/linux-next/20261210-weiht-extern-kinoleinwand-b5ad179537bd@brauner

This conflicts with the btrfs tree in fs/btrfs/fs.h between commit
a1629a5ca594c ("btrfs: zoned: don't wait for a zone finish after a
filesystem error") from the btrfs tree and commit 268b7090038e8 ("btrfs:
don't set SB_RDONLY after filesystem errors") from this tree. Both add
a line to btrfs_force_shutdown() and this tree rewrites the comment
above it. Keep both lines:

diff --cc fs/btrfs/fs.h
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@@ -1212,16 -1232,12 +1221,13 @@@ static inline bool btrfs_is_shutdown(co
  static inline void btrfs_force_shutdown(struct btrfs_fs_info *fs_info)
  {
  	/*
- 	 * Here we do not want to use handle_fs_error(), which will mark the fs
- 	 * read-only.
- 	 * Some call sites like shutdown ioctl will mark the fs shutdown when
- 	 * the fs is frozen. But thaw path will handle RO and RW fs
- 	 * differently.
- 	 *
- 	 * So here we only mark the fs error without flipping it RO.
+ 	 * A shutdown isn't an error, so don't use btrfs_handle_fs_error().
+ 	 * BTRFS_FS_STATE_RO doesn't touch SB_RDONLY, so it's fine while the
+ 	 * filesystem is frozen, e.g. for the shutdown ioctl.
  	 */
  	WRITE_ONCE(fs_info->fs_error, -EIO);
 +	clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
+ 	set_bit(BTRFS_FS_STATE_RO, &fs_info->fs_state);
  	if (!test_and_set_bit(BTRFS_FS_STATE_EMERGENCY_SHUTDOWN, &fs_info->fs_state)) {
  		btrfs_crit(fs_info, "emergency shutdown");
  		fserror_report_shutdown(fs_info->sb, GFP_KERNEL);

[4]: https://lore.kernel.org/linux-next/axwKYH6Muw-TrUXC@sirena.org.uk

This conflicts with the ntfs tree in fs/ntfs/iomap.c between commit
4c99144c5e44e ("ntfs: fix mrec_lock recursion in resident buffered
writes") from the ntfs tree and commit 063b7ac0edf80 ("ntfs: don't set
SB_RDONLY after filesystem errors") from this tree. The ntfs tree
restructures __ntfs_write_iomap_begin() and this tree replaces the
NVolShutdown() check at its start with ntfs_emergency_state():

diff --cc fs/ntfs/iomap.c
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@@ -777,24 -726,21 +777,26 @@@ static int __ntfs_write_iomap_begin(str
  				    struct iomap *iomap, int ntfs_iomap_flags)
  {
  	struct ntfs_inode *ni = NTFS_I(inode);
 -	struct ntfs_inode *mrec_ni;
+ 	int err;

- 	if (NVolShutdown(ni->vol))
- 		return -EIO;
+ 	err = ntfs_emergency_state(ni->vol);
+ 	if (err)
+ 		return err;

 -	if (!NInoNonResident(ni)) {
 -		mrec_ni = ntfs_inode_is_named_stream(ni) ?
 -				ntfs_base_inode(ni) : ni;
 -		mutex_lock(&mrec_ni->mrec_lock);
 -		return ntfs_write_iomap_begin_resident(inode, offset, iomap);
 +	if (NInoNonResident(ni))
 +		return ntfs_write_iomap_begin_non_resident(inode, offset, length,
 +				flags, iomap, ntfs_iomap_flags);
 +
 +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
 +		/* Map the resident data later, in ->get_folio(). */
 +		if (offset >= ni->data_size)
 +			return -EIO;
 +		iomap->type = IOMAP_INLINE;
 +		iomap->offset = 0;
 +		iomap->length = ni->data_size;
 +		return 0;
  	}
 -	return  ntfs_write_iomap_begin_non_resident(inode, offset, length, flags,
 -						    iomap, ntfs_iomap_flags);
 +	return ntfs_map_resident_data_for_write(inode, iomap);
  }

  static int ntfs_write_iomap_begin(struct inode *inode, loff_t offset,

[5]: https://lore.kernel.org/linux-next/axAWVwYB_NkDYXFa@sirena.org.uk
     https://lore.kernel.org/linux-next/20261202092425.af283511f3c3734c1acd218d@linux-foundation.org

This conflicts with the mm tree in fs/super.c between commit
7dae269d04637 ("mm/vmscan: fix legacy memcg reclaim deadlock against
filesystem freeze") from the mm tree and commit e4344c5966aec ("quota:
really wait for the thaw in quotactl_block()") from this tree. The mm
tree decrements sb_nr_freezing in the three places in freeze_super()
where this tree replaced wake_up_var() with sb_freeze_wake(). Keep both.
Andrew holds his change back for his second batch so this might already
be resolved in the mm tree by the time you get to it.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.super

for you to fetch changes up to 5c8e69ad504dde7286aae0ec24179fc42b646a2d:

  Merge patch series "fs: take freeze protection for writes to backing files" (2026-11-17 12:38:33 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.super

Please consider pulling these changes from the signed vfs-7.5-rc1.super tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (78):
      super: don't put the remount context under s_umount
      super: don't warn when resume thaws a userspace freeze
      quota: really wait for the thaw in quotactl_block()
      selftests/filesystems: add quotactl() tests for frozen superblocks
      fserror: fully order the last pending error decrement
      fserror: don't accept error reports before the superblock is born
      fs: don't fail fs_bdev_freeze() once a superblock is frozen
      selftests/filesystems: add a test for failed block device freezes
      fs: don't keep a device frozen when its freeze is already gone
      selftests/filesystems: add a test for thawing behind a device freeze
      super: keep the read-only state if a reconfiguration doesn't change it
      selftests/filesystems: add tests for reconfiguring through fspick()
      super: remove SUPER_ITER_EXCL
      fs: reset the flag mask in vfs_clean_context()
      selftests/filesystems: add tests for reconfiguring a reused fs_context
      Merge patch series "super: fixes for freezing, reconfiguration and error reporting"
      Merge patch series "fs: don't let a stuck unmount take everybody else with it"
      Merge patch series "fs: don't let a stuck mount take everybody else with it"
      super: add super_wait()
      super: let super_lock() take flags
      super: let super_lock() wait for a superblock being shut down
      super: make sync(2)'s wait for s_umount killable
      super: add a guard for super_lock()
      Merge patch series "super: rework super_lock()"
      Merge patch series "fs: make the system calls waiting for s_umount killable"
      super: return -EALREADY for a thaw that finds nothing to drop
      jfs: free uncommitted anonymous tlocks when evicting an inode
      jfs: use jfs_symlink_inode_operations in jfs_iget()
      ecryptfs: don't leak the inode when a lookup can't open the lower file
      ecryptfs: fall back to a read-only lower file
      fs: add a generic emergency read-only state
      ext2: don't set SB_RDONLY after filesystem errors
      jfs: don't set SB_RDONLY after filesystem errors
      nilfs2: don't set SB_RDONLY after filesystem errors
      fat: don't set SB_RDONLY after filesystem errors
      exfat: keep the current mount options on remount
      exfat: don't set SB_RDONLY after filesystem errors
      exfat: use the generic emergency read-only state
      hfs: don't set SB_RDONLY after MDB write errors
      hfs: use the generic emergency read-only state
      hfsplus: don't set SB_RDONLY when creating the attributes tree
      affs: don't set SB_RDONLY after filesystem errors
      ufs: don't set SB_RDONLY after filesystem errors
      hpfs: don't set SB_RDONLY after filesystem errors
      ntfs: don't set SB_RDONLY after filesystem errors
      ntfs: use the generic emergency read-only state
      ocfs2: keep the current mount options on remount
      ocfs2: don't set SB_RDONLY after filesystem errors
      zonefs: don't set SB_RDONLY after I/O errors
      zonefs: use the generic emergency read-only state
      btrfs: check BTRFS_FS_STATE_RO instead of SB_RDONLY at runtime
      btrfs: don't set SB_RDONLY after filesystem errors
      gfs2: wait for a pending withdraw before remounting read-only
      gfs2: don't set SB_RDONLY on withdraw
      efivarfs: stop using SB_RDONLY for read-only efivar ops
      ubifs: don't set SB_RDONLY after errors
      ext4: allow remounting read-only in the emergency state
      ext4: use the generic emergency read-only state
      xfs: allow remounting read-only after a shutdown
      Merge patch series "fs: don't set SB_RDONLY after filesystem errors"
      fs: add kiocb_start_write_trylock()
      fs: add kiocb_write_iter() and kiocb_end_write_iter()
      fs: add file_write guard
      zloop: take freeze protection for writes
      nvmet: take freeze protection for writes to files
      target: fileio: don't free the aio command under the filesystem
      target: fileio: take freeze protection for aio writes
      loop: take freeze protection for discard and write zeroes
      zloop: take freeze protection when recording write pointers
      target: fileio: take freeze protection for unmap
      coredump: take freeze protection for the truncate
      ovl: take freeze protection when storing the uuid
      bpf: fs/xattr: take freeze protection in the xattr kfuncs
      nfsd: take freeze protection for the truncate on open
      loop: use kiocb_write_iter()
      fs: use kiocb_write_iter() in vfs_iocb_iter_write()
      backing-file: use kiocb_end_write_iter()
      Merge patch series "fs: take freeze protection for writes to backing files"

Josef Bacik (15):
      fs: make sync(2) wait for superblocks being shut down explicitly
      fs: make freezing for suspend wait for superblocks being shut down
      fs: make the block device callbacks wait for superblocks being shut down
      fs: don't sleep on s_umount of a superblock being shut down
      fs: let a mount waiting for the old superblock to die be killed
      fs: make a mount waiting on another mount killable
      fs: make ustat() and quotactl() killable in lookup
      fs: make BLKFLSBUF's wait for a superblock killable
      fs: don't make sync(2) wait for unborn superblocks
      fs: skip unborn superblocks in drop_caches and Q_SYNC
      fs: make syncfs(2) killable on s_umount
      quota: make quotactl_fd(2) killable on s_umount
      fs: make mount(2) remounts killable on s_umount
      fs: make FSCONFIG_CMD_RECONFIGURE killable on s_umount
      fs: make umount(2) of the root killable on s_umount

Julian Sun (1):
      fs: account filesystem bdev caches as kernel files

 Documentation/filesystems/porting.rst              |  20 +
 Documentation/filesystems/vfs.rst                  |   4 +-
 Documentation/filesystems/zonefs.rst               |   4 +-
 block/bdev.c                                       |   2 +-
 drivers/block/loop.c                               |  13 +-
 drivers/block/zloop.c                              |  12 +-
 drivers/nvme/target/io-cmd-file.c                  |  20 +-
 drivers/target/target_core_file.c                  |  31 +-
 fs/affs/amigaffs.c                                 |   4 +-
 fs/affs/super.c                                    |  14 +-
 fs/attr.c                                          |   4 +
 fs/backing-file.c                                  |   8 +-
 fs/bpf_fs_kfuncs.c                                 |   8 +
 fs/btrfs/acl.c                                     |   3 +-
 fs/btrfs/bio.c                                     |   2 +-
 fs/btrfs/block-group.c                             |   2 +-
 fs/btrfs/dev-replace.c                             |   2 +-
 fs/btrfs/discard.c                                 |   2 +-
 fs/btrfs/disk-io.c                                 |   4 +-
 fs/btrfs/fs.h                                      |  20 +-
 fs/btrfs/inode.c                                   |   8 +-
 fs/btrfs/ioctl.c                                   |  13 +-
 fs/btrfs/messages.c                                |  16 +-
 fs/btrfs/qgroup.c                                  |   4 +-
 fs/btrfs/reflink.c                                 |   3 +-
 fs/btrfs/super.c                                   |  21 +-
 fs/btrfs/sysfs.c                                   |   4 +-
 fs/btrfs/tree-checker.c                            |   2 +-
 fs/btrfs/volumes.c                                 |   4 +-
 fs/btrfs/xattr.c                                   |   8 +-
 fs/coredump.c                                      |   6 +-
 fs/drop_caches.c                                   |   2 +-
 fs/ecryptfs/file.c                                 |   4 +-
 fs/ecryptfs/inode.c                                |  13 +-
 fs/ecryptfs/kthread.c                              |  15 +-
 fs/ecryptfs/read_write.c                           |   3 +
 fs/efivarfs/file.c                                 |   6 +
 fs/efivarfs/inode.c                                |  15 +
 fs/efivarfs/internal.h                             |  14 +-
 fs/efivarfs/super.c                                |  26 +-
 fs/exfat/exfat_fs.h                                |  10 +
 fs/exfat/file.c                                    |  63 ++-
 fs/exfat/inode.c                                   |  11 +-
 fs/exfat/misc.c                                    |  16 +-
 fs/exfat/namei.c                                   |  27 +-
 fs/exfat/super.c                                   |  41 +-
 fs/ext2/balloc.c                                   |   5 +
 fs/ext2/ialloc.c                                   |   2 +
 fs/ext2/inode.c                                    |   4 +-
 fs/ext2/super.c                                    |  13 +-
 fs/ext2/xattr.c                                    |   2 +
 fs/ext4/ioctl.c                                    |   4 +
 fs/ext4/super.c                                    |  19 +-
 fs/fat/dir.c                                       |   3 +
 fs/fat/fatent.c                                    |  11 +-
 fs/fat/file.c                                      |   8 +
 fs/fat/inode.c                                     |  13 +-
 fs/fat/misc.c                                      |  19 +-
 fs/fs_context.c                                    |   1 +
 fs/fserror.c                                       |  16 +-
 fs/fsopen.c                                        |   8 +-
 fs/gfs2/quota.c                                    |   2 +-
 fs/gfs2/super.c                                    |  42 +-
 fs/gfs2/util.c                                     |   7 +-
 fs/hfs/attr.c                                      |   3 +
 fs/hfs/extent.c                                    |   6 +
 fs/hfs/inode.c                                     |   7 +
 fs/hfs/mdb.c                                       |  16 +-
 fs/hfs/super.c                                     |   2 +-
 fs/hfsplus/btree.c                                 |  42 +-
 fs/hfsplus/hfsplus_fs.h                            |   1 +
 fs/hfsplus/super.c                                 |   5 +
 fs/hpfs/alloc.c                                    |   4 +-
 fs/hpfs/dir.c                                      |   2 +-
 fs/hpfs/map.c                                      |   3 +-
 fs/hpfs/super.c                                    |  11 +-
 fs/internal.h                                      |   2 +
 fs/ioctl.c                                         |  10 +-
 fs/jfs/acl.c                                       |   3 +
 fs/jfs/inode.c                                     |  15 +-
 fs/jfs/ioctl.c                                     |   4 +
 fs/jfs/jfs_dtree.c                                 |   3 +-
 fs/jfs/jfs_extent.c                                |  10 +
 fs/jfs/jfs_incore.h                                |   6 +
 fs/jfs/jfs_inode.c                                 |   3 +
 fs/jfs/jfs_txnmgr.c                                |  68 +++
 fs/jfs/jfs_txnmgr.h                                |   1 +
 fs/jfs/super.c                                     |  36 +-
 fs/jfs/xattr.c                                     |   3 +
 fs/namei.c                                         |   3 +-
 fs/namespace.c                                     |  26 +-
 fs/nfsd/nfs4state.c                                |  10 +-
 fs/nilfs2/inode.c                                  |   4 +-
 fs/nilfs2/ioctl.c                                  |   4 +
 fs/nilfs2/mdt.c                                    |   2 +-
 fs/nilfs2/page.c                                   |   2 +-
 fs/nilfs2/segment.c                                |  13 +-
 fs/nilfs2/sufile.h                                 |   2 +-
 fs/nilfs2/super.c                                  |  25 +-
 fs/ntfs/aops.c                                     |   5 +-
 fs/ntfs/dir.c                                      |   5 +-
 fs/ntfs/ea.c                                       |  10 +-
 fs/ntfs/file.c                                     |  63 ++-
 fs/ntfs/inode.c                                    |  18 +-
 fs/ntfs/iomap.c                                    |   6 +-
 fs/ntfs/mft.c                                      |  10 +-
 fs/ntfs/named_stream.c                             |  43 +-
 fs/ntfs/namei.c                                    |  40 +-
 fs/ntfs/super.c                                    |  56 ++-
 fs/ntfs/volume.h                                   |  13 +
 fs/ocfs2/acl.c                                     |   3 +
 fs/ocfs2/super.c                                   |  27 +-
 fs/ocfs2/xattr.c                                   |   8 +
 fs/open.c                                          |   4 +
 fs/overlayfs/util.c                                |   8 +-
 fs/proc_namespace.c                                |   2 +-
 fs/quota/dquot.c                                   |  27 +-
 fs/quota/quota.c                                   |  72 +--
 fs/read_write.c                                    |  12 +-
 fs/remap_range.c                                   |   4 +
 fs/statfs.c                                        |   9 +-
 fs/super.c                                         | 529 ++++++++++++++++-----
 fs/sync.c                                          |  33 +-
 fs/ubifs/file.c                                    |  12 +
 fs/ubifs/io.c                                      |   6 +-
 fs/ubifs/super.c                                   |  29 +-
 fs/ubifs/xattr.c                                   |   6 +
 fs/ufs/cylinder.c                                  |  12 +-
 fs/ufs/super.c                                     |  56 ++-
 fs/xfs/xfs_super.c                                 |  13 +-
 fs/zonefs/file.c                                   |  13 +-
 fs/zonefs/super.c                                  |  25 +-
 fs/zonefs/zonefs.h                                 |   1 +
 include/linux/blk_types.h                          |   1 +
 include/linux/blkdev.h                             |   1 +
 include/linux/fs.h                                 |  75 +++
 include/linux/fs/super.h                           |  23 +
 include/linux/fs/super_types.h                     |  19 +
 io_uring/rw.c                                      |   9 +-
 mm/memory.c                                        |   6 +
 tools/testing/selftests/filesystems/.gitignore     |   1 +
 tools/testing/selftests/filesystems/Makefile       |   4 +-
 .../selftests/filesystems/freeze/.gitignore        |   3 +
 .../testing/selftests/filesystems/freeze/Makefile  |   3 +-
 .../filesystems/freeze/bdev_freeze_test.c          | 234 +++++++++
 .../selftests/filesystems/freeze/bdev_thaw_test.c  | 251 ++++++++++
 tools/testing/selftests/filesystems/freeze/config  |   6 +
 .../selftests/filesystems/freeze/quotactl_test.c   | 256 ++++++++++
 .../filesystems/fspick_reconfigure_test.c          | 231 +++++++++
 149 files changed, 2827 insertions(+), 546 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/freeze/bdev_freeze_test.c
 create mode 100644 tools/testing/selftests/filesystems/freeze/bdev_thaw_test.c
 create mode 100644 tools/testing/selftests/filesystems/freeze/quotactl_test.c
 create mode 100644 tools/testing/selftests/filesystems/fspick_reconfigure_test.c
