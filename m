Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614444;
	b=2V3MEMvtpGTXXU0f/Rg+wY5q6o0WccOQLc1cWYd6au1LlWbIWsmJyEaI9PxKAjoKtAm3
	 yox6yRT8JSNdTw47tMTwAg+b9QLI9IbWOLWzV7dWfYc4/Bo7vg1QUhYfRnj3C8ycJF/KY
	 XpbVjRSAlgEfMea+fpfAC3RzKn+N4Hr8y0oyjY67cSm9DMXZPTWBN+++wG9Abbt3KD8KC
	 +W8A9KKyOeZ7lPx26WlfysiXVIO00MOOXhOHr+2KIE+NnTRJFWVnbM30y4EsRLEs8rA+Q
	 SY7sAvp9ENG6vNBBEQRIltlFnvg2NQIFqg2ImpFZ4Gz9fLzCZw05iG/O53+wWnQ9aOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=/7GO+af0iaXKChS+ux/DFklBSuyfWkezfk4bV4rYW/I=;
	b=PT7BKssCZDum4p9DBrHjI6TRAtY0J8S9QtvOkp6UKz+XP5jd0ntS729eNzfYon5W1VX0
	 EdGcZE05qfNmTi0T8MzfdGZ0T/t9eDpCAu4ns1UxasYFKbXZmf3Cuc4E98Jv6USXISKeZ
	 eqlEsTJkgN90fDC338mMzlMMV90ZSAZADvO5l/ny4+J+uA8+G/fIyu1PJ0qzg/XmnNCww
	 aUhL6ymCcScFtU5ZZ/F+UxhbxyBsugj01UnkfeMSXNBX42mkLFqF0XNeBz7pd10G6bdK2
	 7WGCJj+7o3kwGpLELlQx7gjCCDcj/9sH0NgkudbrbO+k1/MYSGYP7CNL/hfhyvfPiJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYuHX7uA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F18606A6B6;
	Fri, 18 Dec 2026 17:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYuHX7uA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65B761F00AE8;
	Fri, 18 Dec 2026 17:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614444;
	bh=/7GO+af0iaXKChS+ux/DFklBSuyfWkezfk4bV4rYW/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aYuHX7uARa+09ndn6zZt0FKSQlREWXnDjfQVMlJLSI9AInKCSbS1akgN/UgeFSfYI
	 KwhGa4PgUc6mcUfzoXCfCr6R6t2nlx9gfYQH/E77bP/vpDSXpcVM0uOky1qtuEwY1I
	 wWnHF+TOBey2Hb6O4KCrRQVHWnm3Kyy51vvjpiCKQGFRzhSGnq5XEjZtID1PbdZ1hW
	 VgKYu6Npm0Hz9OehbTdqVoPQG3OaL/dBqfGy8f1uAMp0p+5SrA5vm7SzZPu7+FuSuj
	 TTsR3g6KGfJcklzDSkH4hA/oldSHX5M+MLHWho7eF6AZ8WCxX7yP67ZMiFx93DpELa
	 +11S4iNImSDBA==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 13/21 for v7.5] vfs mount
Date: Fri, 18 Dec 2026 18:18:57 +0100
Message-ID: <20261218-vfs-7.5-rc1.mount-3f153297d017@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16043; i=brauner@kernel.org; h=from:subject:message-id; bh=2aAsEvWgtDpUKQXkzBiFwmiODeJd2nFpR8zl8B47CVg=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsfVVLKkp2v7WPhsuJPdTowkI9EZ2N6CoJdx 9jEcCq/ocaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrHwAKCRCOsFbVPuyx LYMdD/9CV1NPoxxauFieFrfgzfDmC4AgkEJeZzeP/6XWVZBqrfmo3PVYQI+ZS94xYFQUh4U3/n0 GdbNw6M9aA1kjJG+eHYc0FV5+eY9YZifm9krV4SHUvPzs9vMozo61aHl/ycmIU/R2E2aqsSpxk/ bS4BY66tObhkzBRXbptxkZ6ZGKvekaLi8IRPpcQVnYmYVQR86XRdFZ1B3IrGZSWp0XVF3JKUo9U FcxIlb0fY6giyv9Z9UnGJIhweVW1hWM9iF9FCuBQjdC3K95twaiUTfu9VBJmhN6BzBm/qbdroXT IWZkygjzCQZh1fSyZ5eT6Y4I8MUZV7HNWg9Wag4SS2Z7AQrHSFl4lFX8oJJnWmGlmz2EUrq6wtT gsl8H3OVdvO/d10/u3NNR17gJGE60CrtUNXTRwZYmykuFCfj8wW9W+ztNlzc1nsIh66NhXG3eR4 x+fJ3rZ806v3Jw3d2ATAXoLPtGBRYI45wlUmun0rLxMUC71lmP/6vASZLF5nT7onH4zAMtPKeM4 twEuYkSDfGFbkcfOLzjFRcnU6rSTMfnAsAin9d9CxqeeGsXtvkE509OVYPg6AEkU/t0nS6B5noj TCdkrPnPVFh3OfXs3RmucHb6HGFvcOW7eck1AewdX/W9K789qgjf7gRtLDsKuoa73saJvXiR5s9 APuSx+mPS
 ShwJoQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the mount updates for this cycle:

- Unmount without a grace period when nothing else holds the mounts

  Currently, namespace_unlock() waits for an expedited RCU grace period
  every time it puts the mounts that umount_tree() unmounted. An
  expedited grace period IPIs every CPU. On a 64 CPU VM that's half of
  the time a mount and umount pair takes. On PREEMPT_RT or with
  rcupdate.rcu_normal=1 it's a normal grace period and a podman run --rm
  waits for 14 of them per container.

  The grace period is needed because the fastpath of mntput_no_expire()
  and rcu lookup in __legitimize_mnt() change the count of a mount
  without mount_lock. But since commit 7eb84d54fac5 ("fs: don't let a
  migrating task hide its reference from do_umount()") the count is
  split into gets and puts and mnt_get_count() adds up the puts before
  the gets.

  So if the count under mount_lock is one after the mount has left its
  namespace it can only be the mount's own reference. Nobody else holds
  the mount and nobody can find it anymore. We drop that reference and
  finish the mount off right there. Mounts that are still held wait for
  the grace period as before. kern_unmount() and kern_unmount_array()
  work the same way now.

  Nothing changes for path lookup or userspace. Overlayfs relied on the
  grace period for what it accesses in rcu lookup and the ipc namespace
  for the lockless lookups of the namespace tree. Both now free that
  after a grace period of their own. This also adds LKMM litmus tests
  for the mount reference count under Documentation/litmus-tests/fs/.

  With one worker on a 64 CPU VM a mount and umount loop gets 118%
  faster and getting rid of a single detached mount 347% faster. With
  rcupdate.rcu_normal=1 a podman run --rm in an 8 CPU VM goes from 124
  to 93 ms.

- Don't reveal overmounted dentries that lost their mounts

  A name that is a mountpoint in one mount namespace can be removed in
  another. Since commit 8ed936b5671b ("vfs: Lazily remove mounts on
  unlinked files and directories.") the mounts on it are unmounted
  lazily. But a lookup that found the name before it was removed still
  holds the dentry. If it takes the mount step after the mounts are gone
  it ends up on what they covered.

- Block mounts on the links into /proc/self

  /proc/self, /proc/thread-self, /proc/mounts, /proc/net and the afs and
  nfs links below /proc/fs/ resolve to a different directory for every
  process. Every lookup through such a link would cross a mount on the
  link itself so a single mount would redirect all processes in that
  mount namespace at once. There's no good reason to ever do that and
  nothing I found does. Mounting through the links keeps working and the
  mount ends up on the caller's own entry as before.

  In v6.12 I stopped allowing mounts on the entries below
  /proc/<pid>/fd/, /proc/<pid>/fdinfo/ and /proc/<pid>/map_files/ and
  the entries below /proc/<pid>/net/ followed as a fix in v7.4-rc1. What
  I really wanted was to block mounts on everything below /proc/<pid>/
  but systemd services in released distributions mount on their own
  entries so we can't.

- Stop using d_invalidate() for removed names in casefolded directories

  ext4, f2fs and tmpfs don't leave negative dentries in casefolded
  directories as a negative dentry remembers one spelling of the name.
  So their ->unlink() and ->rmdir() called d_invalidate() on the dentry.
  But d_invalidate() walks the subtree and gets rid of every mount it
  finds under namespace_sem, here from inside the filesystem's own
  directory operation. Now d_delete() __d_drop()s the dentry itself when
  the parent is casefolded and xfs d_drop()s it in ascii-ci mode.
  Nothing changes for userspace.

- Don't let a pseudo dentry become a mountpoint. Pseudo dentries carry
  DCACHE_NORCU and are freed without waiting for a grace period so
  d_set_mounted() now refuses them.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

[1]: https://lore.kernel.org/linux-next/axAE6J8S0H9K9rZs@sirena.org.uk

This conflicts with mainline:

[2]: https://lore.kernel.org/linux-next/ax_xpB6KprsCUrqU@sirena.org.uk

diff --cc tools/testing/selftests/filesystems/fuse/.gitignore
--- a/tools/testing/selftests/filesystems/fuse/.gitignore
+++ b/tools/testing/selftests/filesystems/fuse/.gitignore
@@@ -6,4 -6,6 +6,7 @@@ write_extend_eof_tes
  fuse_acl_cache_test
  fuse_symlink_cache_test
  fuse_readdir_cache_test
 +fuse_readdir_long_name_test
+ unlink_reval_test
+ revive_removed_dir_test
+ invalidate_reval_test
diff --cc tools/testing/selftests/filesystems/mount_cycle/.gitignore
--- a/tools/testing/selftests/filesystems/mount_cycle/.gitignore
+++ b/tools/testing/selftests/filesystems/mount_cycle/.gitignore
@@@ -6,4 -6,6 +6,7 @@@ mount_cover_tes
  locked_handle_test
  nsfs_rbind_loop_test
  overmount_ns_file_test
 +procfs_source_test
+ unheld_umount_test
+ detach_mounts_test
+ fs_removal_test
diff --cc tools/testing/selftests/filesystems/mount_cycle/Makefile
--- a/tools/testing/selftests/filesystems/mount_cycle/Makefile
+++ b/tools/testing/selftests/filesystems/mount_cycle/Makefile
@@@ -1,6 -1,7 +1,7 @@@
  # SPDX-License-Identifier: GPL-2.0
  TEST_GEN_PROGS := loop_cycle_test unmounted_tree_test overmount_reparent_test mount_cover_test locked_handle_test
- TEST_GEN_PROGS += nsfs_rbind_loop_test overmount_ns_file_test procfs_source_test
 -TEST_GEN_PROGS += nsfs_rbind_loop_test overmount_ns_file_test unheld_umount_test
++TEST_GEN_PROGS += nsfs_rbind_loop_test overmount_ns_file_test procfs_source_test unheld_umount_test
+ TEST_GEN_PROGS += detach_mounts_test fs_removal_test

  CFLAGS += -Wall -O2 -g $(KHDR_INCLUDES)

It also conflicts with mainline in fs/dcache.c:

diff --cc fs/dcache.c
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@@ -1646,16 -1637,20 +1646,20 @@@ int d_set_mounted(struct dentry *dentry
  		spin_unlock(&p->d_lock);
  	}
  	spin_lock(&dentry->d_lock);
- 	if (!d_unlinked(dentry)) {
+ 	/* a pseudo dentry is freed without an RCU delay, no walk may find it */
 -	if (!d_unlinked(dentry) && !cant_mount(dentry) &&
 -	    !(dentry->d_flags & DCACHE_NORCU)) {
++	if (!d_unlinked(dentry) && !(dentry->d_flags & DCACHE_NORCU)) {
  		ret = -EBUSY;
  		if (!d_mountpoint(dentry)) {
  			dentry->d_flags |= DCACHE_MOUNTED;
  			ret = 0;
  		}
+ 		/* it gets a mount again, see find_submount() */
+ 		if (!cant_mount(dentry))
+ 			dentry->d_flags &= ~DCACHE_UNCOVERED;
  	}
 - 	spin_unlock(&dentry->d_lock);
 +	spin_unlock(&dentry->d_lock);
  out:
 +	write_sequnlock(&d_set_mounted_lock);
  	read_sequnlock_excl(&rename_lock);
  	return ret;
  }

It also conflicts with the vfs-7.5-rc1.file tag. Both add their tests right
below the fs heading. Keep the file reference count tests first and the mount
ones after them.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.mount

for you to fetch changes up to b309d33ec57dd598b952e8a80e55d0e1b279b856:

  Merge patch series "namespace: treat invalidated names like removed ones" (2026-12-18 16:38:07 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.mount

Please consider pulling these changes from the signed vfs-7.5-rc1.mount tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (33):
      proc: don't let /proc/self and /proc/thread-self be mountpoints
      proc: don't let /proc/mounts and /proc/net be mountpoints
      afs: create /proc/fs/afs with proc_self_symlink()
      nfs: create the /proc/fs/nfsfs links with proc_self_symlink()
      proc: explain which entries can't be mountpoints
      selftests/proc: test which entries can't be mountpoints
      Merge patch series "proc: block mounts below /proc/<pid>/net and on the links into /proc/self"
      dcache: don't leave negative dentries in casefolded directories
      xfs: unhash a removed name in ascii-ci mode instead of invalidating it
      Merge patch series "dcache: don't leave negative dentries in casefolded directories"
      ovl: free the ovl_fs after a grace period
      fs: split the final put out of mntput_no_expire_slowpath()
      fs: drop the caller's umount(2) reference under mount_lock
      fs: unmount without a grace period when nothing else holds the mounts
      fs: port kern_unmount{_array}() to mntput_unmounted()
      selftests/filesystems: check that unheld mounts are gone after umount
      Documentation/litmus-tests: add the mount reference count tests
      ipc: free the namespace after a grace period
      ipc: unmount the mqueue mount with kern_unmount()
      Merge patch series "fs: unmount without a grace period when nothing else holds the mounts"
      namei: make the walk flags a named enum
      namespace: don't reveal overmounted dentries that lost their mounts
      selftests/filesystems: test the removal of a name that is a mountpoint elsewhere
      selftests/filesystems: test walks racing the unlink of covered names
      Merge patch series "mount: don't reveal overmounted dentries that lost their mounts"
      selftests/filesystems: test binds of a revived removed directory
      fs: don't let a pseudo dentry become a mountpoint
      btrfs: refuse lookups in a deleted subvolume
      fuse: drop the mountpoint check from FUSE_NOTIFY_DELETE
      namespace: treat an invalidated name like a removed one
      selftests/filesystems: test walks racing d_invalidate()
      selftests/filesystems: test mounts on names that a filesystem removes
      Merge patch series "namespace: treat invalidated names like removed ones"

 Documentation/litmus-tests/README                  |  95 +++
 .../fs/mnt-gp-sees-fastpath-put-nogp.litmus        |  75 ++
 .../fs/mnt-gp-sees-fastpath-put-sync-rcu.litmus    |  73 ++
 .../fs/mnt-gp-sees-fastpath-put.litmus             |  79 ++
 .../fs/mnt-holder-get-before-put-getsfirst.litmus  |  63 ++
 .../fs/mnt-holder-get-before-put-nomb.litmus       |  62 ++
 .../fs/mnt-holder-get-before-put-nowmb.litmus      |  62 ++
 .../fs/mnt-holder-get-before-put.litmus            |  73 ++
 .../mnt-kern-unmount-gp-sees-fastpath-put.litmus   |  70 ++
 .../mnt-kern-unmount-holder-get-before-put.litmus  |  60 ++
 .../fs/mnt-sum-misses-fastpath-put.litmus          |  69 ++
 .../fs/mnt-walker-bail-sees-doomed-nolock.litmus   |  89 ++
 .../fs/mnt-walker-bail-sees-doomed.litmus          |  95 +++
 .../mnt-walker-get-vs-seqcount-no-outer-mb.litmus  |  92 +++
 .../fs/mnt-walker-get-vs-seqcount-nomb.litmus      |  92 +++
 .../fs/mnt-walker-get-vs-seqcount.litmus           | 102 +++
 .../fs/mnt-walker-late-sees-new-pwd-nomb.litmus    |  89 ++
 .../fs/mnt-walker-late-sees-new-pwd-nowmb.litmus   |  88 ++
 .../fs/mnt-walker-late-sees-new-pwd.litmus         | 103 +++
 fs/afs/main.c                                      |   2 +-
 fs/btrfs/inode.c                                   |  12 +-
 fs/dcache.c                                        |  31 +-
 fs/ext4/namei.c                                    |  19 -
 fs/f2fs/namei.c                                    |   9 -
 fs/fuse/dir.c                                      |   4 -
 fs/fuse/fuse_i.h                                   |   1 -
 fs/namei.c                                         |  58 +-
 fs/namespace.c                                     | 318 ++++---
 fs/nfs/client.c                                    |   4 +-
 fs/overlayfs/ovl_entry.h                           |   2 +
 fs/overlayfs/params.c                              |  29 +-
 fs/proc/generic.c                                  |  26 +-
 fs/proc/internal.h                                 |  18 +-
 fs/proc/proc_net.c                                 |   2 +-
 fs/proc/root.c                                     |   2 +-
 fs/proc/self.c                                     |   2 +
 fs/proc/thread_self.c                              |   2 +
 fs/xfs/xfs_iops.c                                  |   4 +-
 include/linux/dcache.h                             |   5 +-
 include/linux/mount.h                              |   1 -
 include/linux/proc_fs.h                            |   5 +
 ipc/namespace.c                                    |  17 +-
 mm/shmem.c                                         |   7 -
 .../testing/selftests/filesystems/fuse/.gitignore  |   3 +
 tools/testing/selftests/filesystems/fuse/Makefile  |   6 +
 .../filesystems/fuse/invalidate_reval_test.c       | 833 +++++++++++++++++++
 .../filesystems/fuse/revive_removed_dir_test.c     | 449 ++++++++++
 .../selftests/filesystems/fuse/unlink_reval_test.c | 617 ++++++++++++++
 .../selftests/filesystems/mount_cycle/.gitignore   |   3 +
 .../selftests/filesystems/mount_cycle/Makefile     |   4 +-
 .../selftests/filesystems/mount_cycle/config       |   1 +
 .../filesystems/mount_cycle/detach_mounts_test.c   | 914 +++++++++++++++++++++
 .../filesystems/mount_cycle/fs_removal_test.c      | 501 +++++++++++
 .../filesystems/mount_cycle/unheld_umount_test.c   | 262 ++++++
 tools/testing/selftests/proc/.gitignore            |   1 +
 tools/testing/selftests/proc/Makefile              |   1 +
 tools/testing/selftests/proc/proc-unmountable.c    | 150 ++++
 57 files changed, 5664 insertions(+), 192 deletions(-)
 create mode 100644 Documentation/litmus-tests/fs/mnt-gp-sees-fastpath-put-nogp.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-gp-sees-fastpath-put-sync-rcu.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-gp-sees-fastpath-put.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-holder-get-before-put-getsfirst.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-holder-get-before-put-nomb.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-holder-get-before-put-nowmb.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-holder-get-before-put.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-kern-unmount-gp-sees-fastpath-put.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-kern-unmount-holder-get-before-put.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-sum-misses-fastpath-put.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-walker-bail-sees-doomed-nolock.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-walker-bail-sees-doomed.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-walker-get-vs-seqcount-no-outer-mb.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-walker-get-vs-seqcount-nomb.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-walker-get-vs-seqcount.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-walker-late-sees-new-pwd-nomb.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-walker-late-sees-new-pwd-nowmb.litmus
 create mode 100644 Documentation/litmus-tests/fs/mnt-walker-late-sees-new-pwd.litmus
 create mode 100644 tools/testing/selftests/filesystems/fuse/invalidate_reval_test.c
 create mode 100644 tools/testing/selftests/filesystems/fuse/revive_removed_dir_test.c
 create mode 100644 tools/testing/selftests/filesystems/fuse/unlink_reval_test.c
 create mode 100644 tools/testing/selftests/filesystems/mount_cycle/detach_mounts_test.c
 create mode 100644 tools/testing/selftests/filesystems/mount_cycle/fs_removal_test.c
 create mode 100644 tools/testing/selftests/filesystems/mount_cycle/unheld_umount_test.c
 create mode 100644 tools/testing/selftests/proc/proc-unmountable.c
