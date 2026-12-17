Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545228;
	b=SMr8Sc1ipK6HdN22jQwUZwEFza2AC9NOwIvmEAbHmEXXFNeAPKZTKyVtcGWT3jzmhpx/
	 lgsd2rjykNvp4cFHVfGkH/AB7DQFZ//NDY8tzoocyzkCpVz23IzzVb1LOedL2yTY3WJJu
	 mzMqDZw2b1tf52u4GvXNgf+KfI3bUtJEAlSvWgmDs3C+uJI4DTyfw1mUXkgRQvNWM171p
	 QbNS3C+boTGiWnQ6No57DAt+QI47YzY4dgomwVTKZycJ8bx+igj7zMscKP6pKtvT5ObB4
	 sd/vO0pxxPas38I+al40+iYTFI7HJ1aScQFZc8bafMLNzZrOf/hpg6hoc0HBS9oGrGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=VL4ZkDiVAYrRzRhWBs84zGfy0r68j/rTY2oApX1TSK0=;
	b=LOTfdILVGt6OwNFRenGf8xzlpfBV/WhW6f0oxfHSOMtemLb930LjWZyBABRyDc6k2A1b
	 P7C83aBsjEKDfgKR61NO+daWlvWdF2FcuHQV0FKykEIZw3Oh2G4QM97P8DsiOrUPvLHYC
	 dEbWIcVcrPFvCPOpYlexjzyk7S+kBO+aXSsLAu5VL9F2tEZh1rFuhTG9zAIEbYCLDh/zF
	 iBCqOVQ3M69vhYUpDL4yLh1H4ZNyaSBe/ac3rj5p55RVvsXZ+lSPuvzxkJ8wNp/uAanPM
	 jlEdz/D5C5jMhlC5/tvaKZHNw9/fpYzepxkSsx01NqHCIfLe/X81aI/GlNb8wfWkYQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPPFtj9A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A04606A31D;
	Thu, 17 Dec 2026 22:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPPFtj9A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901BA1F000D9;
	Thu, 17 Dec 2026 22:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545227;
	bh=VL4ZkDiVAYrRzRhWBs84zGfy0r68j/rTY2oApX1TSK0=;
	h=From:To:Cc:Subject:Date;
	b=hPPFtj9AMrO9Kjyw226qH6ooCdhoZy231gPu4Uy18UIqU0emYR4GXq0ihkuiK/vcR
	 B4XBNlsSP4sK5ZIbmZa1fwb3HPn1I1Z51dc6TKki3OWkKyEQOiT1xZk/0M2i70jhea
	 gZ6ZjYawMrmoF0D0kCwR68D8C8gGEhJPJR1UXAcTl9gke+DPzvRMVruuXVa4NRibEd
	 ZZWNzZFmBYp4Vss5b0Q6eOs/7HbRCqZ/9Mdd0XPFWRATWDlngjuoz8Abydldz95Qoq
	 uTz8cRt3JJ7RDjQ05Qgz0yuHE5+1ErIgBZuX6b/D7QDJ0wgiHkLd6jNonjJUWWyRBr
	 Ag74gLAoe+drQ==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL for v7.4] vfs fixes
Date: Thu, 17 Dec 2026 23:06:40 +0100
Message-ID: <20261217-vfs-7.4-rc8.fixes-759602a3272b@brauner>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11231; i=brauner@kernel.org; h=from:subject:message-id; bh=lvpFU97Y2BXU7Mq2wt3vuUNyDcUthxqlX1kvzfQs8HI=; b=kA0DAAoBjrBW1T7ssS0ByyZiAGskXP6gqtkZyTlmVw3jxApINXqnVtC9AcF3PI+cZJhzthvqs YkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJFz+AAoJEI6wVtU+7LEteeoP/0BZ MiGFfoZb1Zp/yCKawaKbbdxLqesfXW0tuy74FNdEg9jlOaIojEblzEaSc9K2AX6wdBFIaLNSYuj 0CoZd0dtZRhkNF6J0GBR6mBeYwgzxCRvCxNA2i6aQvDg9o+YiEkkJAMcaVaozZsFP/OJT3zOuDA GEOqRMkJBkDCnV8H7xxQhiTsGmySTzgGi2k3/7w1OvFWHyXGijfVmj3rUEpM+ntliWiqq0e/c+X vycCTKZ7Xd9yDEm4PDMtDnZ3Sl7uT5B0TybgH2SyFLifBgqXui+Xs5ugKwB8QCgpZWX0H8aLl+0 plfN+rJDNwjXtZolZ6QgPZ1rroyS9ERgq46JhGXLU2dEoFMBlmCdBWBcw8weABiTkKtHLRiAXUF /TPB8bVmENIpEIZ9A9YNZdvtdk8gugWbTFpBR+Fsj7kN+cBIWPVKHZjUD0XdWMmGTzrD5JBG6tF 4X5U9kZdPdmalohhocMtMVMoNN6MvN4unNKRso7fhGHqTv0mY+4w4DvpbonmfdL2VaIip2i9oqo eWoTwQodNRBvv53bl/SuRYahI+MibFW/wpw2GQQ1GSc0A630Td6H9fsIeenC7YNe2323DviLxVd oLfbJKJGIo8DvP37hG9LFef+lWVxcGGH0FymVI5doYNNw4BKTKf4pQmOQLLarOPXD3i8SVJACAY p3g7v
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains various final fixes for this cycle:

VFS:

- Don't count symlinks twice when a path lookup is restarted. When a
  lookup in RCU mode failed and was retried all symlinks that had
  already been followed were counted again. So a path with more than 20
  symlinks could fail with -ELOOP if something was mounted or unmounted
  anywhere on the system at the same time.

- Don't release more pipe buffers in splice_to_socket() than were passed
  to sock_sendmsg(). A packet socket with a TX ring can report more
  bytes than it was given which caused a NULL pointer dereference.

- Also clear FMODE_NOWAIT on pipes used with io_uring splice and
  sendfile(). Otherwise RWF_NOWAIT reads and writes on such pipes could
  sleep on the pipe lock.

- Order the i_readcount increment before the break_lease() check during
  open. Otherwise a write lease could be granted on architectures with
  weak memory ordering while a read-only open was in progress.

- Drop the claim on a block device right away when opening it for
  writing by path fails because it is read-only. Otherwise the claim
  could outlive the failed open and the block layer could call
  ->mark_dead() on holder state the caller had already freed.

- Don't report a ppid of 0 from PIDFD_GET_INFO for a task that is being
  reaped. On arm64 we could still find the task on the list of its pid
  while its ->thread_pid had already been cleared.

- Fix a UAF in inode_switch_wbs_work_fn() when inodes are switched to
  the root writeback while the filesystem is unmounted. Taking a
  reference on the root writeback doesn't pin the bdi so pin it
  explicitly.

overlayfs:

- Fix a regression that breaks podman with --userns=auto. Earlier this
  cycle we made overlayfs fail the mount with index=on or nfs_export=on
  if two lower layers on the same filesystem have different idmaps. But
  the check compares the idmap objects and every mount_setattr() call
  allocates a new idmap object even if the same user namespace is used.
  Podman idmaps each lower layer with a separate mount_setattr() call
  using the same user namespace and so the mount fails. Since some
  distros enable index by default users run into this without ever
  asking for it.

  Compare the uid and gid mappings of the idmaps instead and add a
  selftest for it. The check is already in v6.18.67 so this needs to be
  backported as well.

- Don't revalidate disconnected lower dentries. The VFS never calls
  ->d_revalidate() on such dentries. With fuse as the lower layer this
  caused accesses to copied up files to fail with ESTALE after the
  dentry cache had been dropped.

- Don't report atomic write limits in statx(). Overlayfs doesn't support
  atomic writes and a write with RWF_ATOMIC fails with EOPNOTSUPP.

kernfs:

- Fix a misleading warning in kernfs_activate_one(). When cgroup
  pressure files are hidden and shown again while a PSI trigger is
  written the writer can still hold an active reference. Only check the
  active count before a node is activated for the first time.

- Fix two races in __kernfs_new_node(). kernfs_find_and_get_node_by_id()
  could find a new node in the idr while it was still being set up and
  after the error path had already freed it. Deactivate the node before
  it is added to the idr and free it after an RCU grace period on the
  error path.

- Don't treat a failed id allocation as a wraparound. After a single
  failed allocation all new nodes of that kernfs root got inode numbers
  above 32 bits on 64 bit kernels and 32 bit stat() and getdents()
  failed with EOVERFLOW.

- Make the count of mmapped files atomic. It was updated under different
  locks so updates could get lost. A removed sysfs binary attribute
  could then stay mapped or kernfs_drain_open_files() would warn.

iomap:

- Only poll direct I/O if it is a single bio. When io_uring polling is
  used and iomap waits for the direct I/O itself the bio is never polled
  and the I/O stalls until the request times out. For nvme that's 30
  seconds by default. This can e.g., happen for some unaligned writes on
  xfs and ext4.

- Don't rely on bi_vcnt when copying back reads from a bounce buffer. It
  can be zero for direct I/O from a bvec iterator and if the read was
  split we would copy into pages outside of the bvec.

- Don't touch the iocb after a simple direct read was submitted. A
  tracepoint accessed iocb->ki_pos when async in-kernel callers might
  have already freed the iocb.

- Don't report -EINTR from direct I/O as a file I/O error. A task that
  got killed during direct I/O caused a false error to be reported to
  fanotify.

ntfs3:

- Fix SEEK_DATA and SEEK_HOLE for WOF compressed and dedup files. The
  whole file looked like a hole and cp silently created a file full of
  zeros. This regressed in v7.0.

- Fix a double ni_unlock() in ntfs_readdir(). This was hit whenever
  getdents64() filled the supplied buffer.

Misc:

- Use a generation counter for expire waiters in autofs. Each new expire
  reinitialized the completion that tasks waiting on the previous expire
  might still be using. A task could then end up waiting for the next
  expire as well or have the waitqueue lock reinitialized while it was
  holding it.

- Make init_task the parent of idle tasks. Idle tasks are forked by the
  first thread of PID 1 which exits and is freed when another thread of
  PID 1 calls exec. They aren't reparented so RCU stall warnings or BPF
  programs could read a freed task_struct.

- Fix a UAF in taskstats. The thread group leader can be reaped and
  freed while the stats of one of its threads are read.

- Only clear the partial block at EOF when collecting a write in
  cachefiles. So far the whole range up to the size of the backing file
  was cleared which could include data another write had just stored.
  With CephFS and fscache later reads from the cache returned zeros.

- Fix an early boot crash when initrd or initrdmem is passed on the
  kernel command line without a value.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit b8e026b973764a52b92c0cdc1d3cf96f2abc1058:

  Merge patch series "namespace: allow bind mounts of ephemeral procfs files again" (2026-12-01 18:14:07 +0100)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.4-rc8.fixes

for you to fetch changes up to 24f91aae050e10d3744a75bb3c93d357dd54f44e:

  writeback: pin bdi in inode_switch_wbs_work_fn() for root wb (2026-12-15 23:31:20 +0100)

----------------------------------------------------------------
vfs-7.4-rc8.fixes

Please consider pulling these changes from the signed vfs-7.4-rc8.fixes tag.

Thanks!
Christian

----------------------------------------------------------------
Amir Goldstein (3):
      ovl: compare lower idmaps by their mappings
      selftests: overlayfs: accept equal lower idmaps on same fs
      ovl: do not report atomic write limits in statx

Andrew Morton (1):
      kernfs: fix a race on the count of mmapped files

Chris Mason (3):
      fork: make init_task the parent of idle tasks
      tsacct: don't read the leader of a reaped thread
      iomap: don't report -EINTR from direct I/O to fserror

Christian Aurich Zanettini Martins (1):
      fs/ntfs3: fix double ni_unlock() in ntfs_readdir()

Christian Brauner (2):
      Merge patch series "ovl: fix lower idmaps check regression"
      Merge patch series "kernfs: fix two races in __kernfs_new_node()"

Fengnan Chang (1):
      iomap: only poll direct I/O that is a single bio

Gleb Chesnokov (1):
      block: drop the claim on a rejected write open by path

Hungyu Lin (1):
      splice: also clear FMODE_NOWAIT for io_uring splice and sendfile

Josef Bacik (4):
      kernfs: deactivate a new node before publishing its id
      kernfs: RCU free a new node that was already in the idr
      kernfs: don't take a failed id allocation for a wrap
      pidfs: don't report ppid 0 for a task being reaped

Kyuwon Cho (2):
      splice: clamp an over-reported sendmsg result in splice_to_socket()
      autofs: use a generation counter for expiry waiters

Marcin Mennemann (1):
      fs/ntfs3: fix SEEK_DATA/SEEK_HOLE for WOF compressed and dedup files

Michael Greenberg (1):
      namei: don't count symlinks twice when a lookup restarts

Pavee Zheng (1):
      writeback: pin bdi in inode_switch_wbs_work_fn() for root wb

Qu Wenruo (1):
      iomap: don't rely on bi_vcnt when copying back bounced reads

Shakeel Butt (1):
      kernfs: check the active count only before a node's first activation

Song Yan (1):
      ovl: do not revalidate disconnected real dentries

Thorsten Blum (1):
      init: fix early boot crash with bare initrd/initrdmem params

Xiubo Li (1):
      cachefiles: only clear the partial tail block when collecting a write

Zhenwen Liang (1):
      fs: order the i_readcount increment before the break_lease() check

Zizhen Liu (1):
      iomap: don't read iocb->ki_pos after queueing a simple direct read

 block/bdev.c                                       |  2 +-
 fs/autofs/autofs_i.h                               |  4 +-
 fs/autofs/expire.c                                 | 13 +++---
 fs/autofs/inode.c                                  |  1 +
 fs/cachefiles/io.c                                 | 14 +++++--
 fs/fs-writeback.c                                  |  7 +++-
 fs/internal.h                                      |  1 +
 fs/iomap/direct-io.c                               | 46 ++++++++++-----------
 fs/iomap/ioend.c                                   | 47 +++++++++++++--------
 fs/kernfs/dir.c                                    | 37 ++++++++++++-----
 fs/kernfs/file.c                                   | 13 +++---
 fs/locks.c                                         |  3 ++
 fs/mnt_idmapping.c                                 | 37 +++++++++++++++++
 fs/namei.c                                         | 11 +++++
 fs/ntfs3/dir.c                                     |  5 ++-
 fs/ntfs3/file.c                                    |  4 +-
 fs/open.c                                          |  6 +++
 fs/overlayfs/inode.c                               | 12 ++++++
 fs/overlayfs/super.c                               |  6 ++-
 fs/pidfs.c                                         |  6 ++-
 fs/read_write.c                                    |  1 +
 fs/splice.c                                        | 22 +++++-----
 include/linux/mnt_idmapping.h                      |  1 +
 init/do_mounts_initrd.c                            |  3 ++
 kernel/fork.c                                      |  2 +
 kernel/tsacct.c                                    |  6 ++-
 .../filesystems/overlayfs/idmapped_mounts.c        | 48 ++++++++++++++++++++++
 27 files changed, 272 insertions(+), 86 deletions(-)
