Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614443;
	b=jT0Rpgipwya5CVzFR8SgcKKWe5+iPeHfUfGNdqoz2bdO4qukaeNxl6U0qODtW/7QgQXS
	 cEGO6RuAYMQMOW5jlWlHSmr1jL6jSGzkoNDrPousa5at/yqep0oxCFgQmid8ZnInppgNA
	 jopN3gC5Vlnmc4QAJR8Vq0Rqf5YJlrKJ+HP4fU2eZ3TPjNoHFS5god9h7MAlu+qu/aGUt
	 ++K7JTUOS+59H8wB3mzzqxfl9cXLizKUsFczLkrtVS7qdzewfU7WRxbbkiwKP2i62gbFA
	 K0yJuzAmoFpgVonJUkFAhuf0tVIvPH462Nj0h3ICC39R77iK8CRmOAdQjAkb3QqRV0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Type:Content-Transfer-Encoding;
	bh=3EMrWTK+NaeZfNIhzaGj56IMjcx8c8jbs5rH/mfn8Tc=;
	b=ScZgCm3kkJzPEP1hC1fDHjc7zHxT5B8TrQSBf9VauxkqgIGQHByqKyXrNPn+3qbyKPvk
	 Tn+RERwymJkuMTZknz68e4ac+X2mcmTwDjrD0kx2gaK5PWGqcEv662yHh1FJE1dTZGNvn
	 AQdktxz1TYyvGcJrA9eqNGI1+yRt4wdmqW1SOMFtW5OMwqZDzIilLRBKRH+esMlch9kHZ
	 4IEkyaqJhFFRZCbpPv5eV1TftTE/AuNpRVfoFpiXk573qq2DVHHPGzv20LqDkjeO2i3IW
	 0Tgx45tMWqFF8khYS+IWys3a8qOqn+k+xnJ7XE153aOhVRsTinfXFOkjMU0VA1nd4Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQMhxP1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F76606A68A;
	Fri, 18 Dec 2026 17:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQMhxP1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C839D1F000DB;
	Fri, 18 Dec 2026 17:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614442;
	bh=3EMrWTK+NaeZfNIhzaGj56IMjcx8c8jbs5rH/mfn8Tc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mQMhxP1hckKOTzBKa0A7FzwVTOYzWHQDeVE+KmxSc7MqKWE6PBwPjE8reyesuectp
	 CToVTJzk4NardXTbID1Awht4TCGHvL6O67sFuH2wHcYw49AUIRlED3WYfSeJ9dnzSY
	 /rgiJAH+rrZKGJewjbJESKxzUUWUKKuvnFFaI5lT18qo2vpyiEQu6Q3QCM/gdCpO3A
	 RR9uGOtC+fx7nWcmrZU+JVTSMA0Eu2ycm2ZARy5L4rbMRjHw6YVmMHV6zVqkJJILjM
	 XcRAidCHVfPa4TEYIhjcHNhBjYV9gmBMEr4dZ72dIz/bX+6s09dqpkv5/a9r4XQg+X
	 FkGxJiXT752HQ==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 12/21 for v7.5] vfs misc
Date: Fri, 18 Dec 2026 18:18:56 +0100
Message-ID: <20261218-vfs-7.5-rc1.misc-6aa4418650b4@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=28483; i=brauner@kernel.org; h=from:subject:message-id; bh=srB0LJpQO74hnLRQ1eHO1YfgDosGUM5C5rezSRVXBkI=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsdDGxEtWduhp8qJMHdGGLO7ifN/QmD2RtAJ lbciAUInwqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrHQAKCRCOsFbVPuyx LSsjEAC3tA6BM40qfqIf4H3UEPtkhbtPI1/65+xuvgMC9udDgRSLLkmaiZv4z3Tdlm93yGAIkX3 6JzkDKQGoOmqsU/PM5Y9tBsOVh8EG1FY5qr8ZSy2rP6BqI4ABzhNy5ZGMfaPelvXjc9DiCSuUXu +/9b7wbcBfhS+oShNgjdExA6e4vZPekw0uS264yuaZNrpPxzbtPbj4AHHeWVWYNeL7chTIsSuwX FR8FyGFlmtedAzddOgSXDGgpvF6KmQKOm8714eGEW5jhy4VudurQJEkRT7n0kZ4APekVJMdf85g 7JcolIa9Kl/ZN5PRJHNfZSewu/lb72T9Moggi3dbFnY9+8WJdiPpA0X22JxKlioB66h0dd8yUXz CY2NXdLkN5ydHBjtkc4lIUIQcXTqARb6enAMYY0bobva4TwX1sRf6NH6JkB+CVfUKLL6KGbtcaH vXwPYYrpw5gnOHbpaY+Ar+4/ZpOBO+oiv9FFDipJgJa8msTZOsAkwBwyiglcBT9RIZ9aQ65ca71 uSnyLzUwDgvaa/BEQT7rxrkLRh/97CpvIQxi9apUUKmi8l2jSNrjkYiFG8Z0SDF3xtyZv2zVJih 099z7THkrC+a+Wymy5ovQXF8E+EdgKTRafkuFEE3AJimQjoxV68/IqqDpiL71axsz9oL79tdlp1 bYRy6Gtps
 UgomIw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the usual selections of misc updates for this cycle.

The smaller fixes from the -rc4 fixes pull request that I moved to the
merge window are in here as well: devpts, iov_iter, shmem, exit and
pipe.

Features:

- Add FILE_DEDUPE_RANGE_REPORT_PROGRESS flag to FIDEDUPERANGE

  Deduplication tools such as duperemove, bees and rmlint advance their
  file offsets by the bytes_deduped value that FIDEDUPERANGE returns.
  But when the kernel shortens a request to a block boundary it still
  reports the requested length and these tools never deduplicate the
  rest of such a range. With the new flag bytes_deduped is the length
  that was actually deduplicated. The default can't be changed as e.g.,
  duperemove would then keep retrying a request that was shortened to
  nothing.

- Add a ->f_real() file operation

  sync_file_range() and cachestat() operate on file->f_mapping. But for
  a file on overlayfs the page cache is in the backing file so
  sync_file_range() wrote back nothing and cachestat() reported nothing.
  Add ->f_real() which returns the backing file of a stacked file
  similar to ->d_real(), implement it for overlayfs and use it in
  sync_file_range() and cachestat().

- Mark tasks sleeping in epoll_wait(), select() and poll() as
  TASK_FREEZABLE so the freezer doesn't have to wake them all up on
  suspend and again on resume. On an ARM64 test device this reduces
  thaw latency by 63%.

- Kill both percpu reference counts of a kioctx at the same time so
  io_destroy() and exiting tasks with a live aio context only wait for
  one RCU grace period instead of two. This makes io_destroy() about
  twice as fast and speeds up LVM commands such as lvcreate and lvremove
  that set up and destroy an aio context every time.

- Check the event mask in ep_poll_callback() before taking ep->lock so
  events nobody asked for don't take the lock at all.

- Limit the length that anon_pipe_write() passes to
  copy_page_from_iter() to what's left in the iterator to avoid a
  pointless second pass through its loop. This gives about 2% in
  UnixBench pipe.

- Add STATX_ATTR_MULTIGRAIN_TIMESTAMP so userspace can figure out
  whether a file has multigrain timestamps.

- Allow the *xattrat() system calls to operate on O_PATH file
  descriptors with an empty path and AT_EMPTY_PATH like fstatat() and
  fchmodat() do.

- Convert eventfd to ->write_iter() so io_uring doesn't have to punt
  every write to a blocking eventfd to io-wq.

- Add a filelock_conflict tracepoint that records the request and the
  lock it conflicts with when a lock request fails or is deferred.

- Add the Arabic code pages CP720 and CP1256 to fs/nls.

- Allow befs to serve files larger than 2GiB.

- Add UNSHARE_* aliases for the CLONE_* flags so unshare(2) reads
  consistently and is easier to document.

Cleanups:

- Free up two more FMODE_* bits. FMODE_EXEC becomes a kernel internal
  open flag and FMODE_HAS_METADATA moves to ->fop_flags. Without
  O_DIRECT io_uring now fails metadata I/O to a disk without an
  integrity profile with EOPNOTSUPP instead of EINVAL. Also document
  where a new flag for an open file should go.

- Sort and extend the namespaces MAINTAINERS entry to cover all of the
  namespace infrastructure that we've been routing and add Alexander
  Mikhalitsyn as a reviewer.

- Update the VFS locking documentation and the documentation of struct
  file_system_type, struct super_operations and struct inode_operations.

- Fix the title of porting.rst.

- Fix a few wrong comments.

- Convert cramfs_blkdev_read() to folios.

- Use page_private() and set_page_private() in the watch queue code.

- Use check_add_overflow() in sync_file_range().

- Use IS_ERR_OR_NULL() for the return value of ufs_get_locked_folio().

- Remove the magic member from struct fasync_struct.

- Remove unused includes from ramfs.

- Fix sparse warnings in fs/filesystems.c.

- Add the namespaces selftests to the selftests TARGETS so they're
  actually built and run.

- Extend the initramfs kunit tests.

- Various fixes to the filesystems, coredump, namespaces, pidfd, proc
  and statmount selftests.

Fixes:

- Fix lbmDONE races in jfs

  This is the root cause of syzbot's "general protection fault in
  lo_rw_aio" which got a lot of loop patches over the last months. It's
  not a loop bug. Starting with v7.1 jfs could skip waiting for the
  write of the log superblock at unmount, free its buffers and release
  the block device while the write was still queued in the loop device.
  None of the proposed loop changes are needed.

- Fix multigrain timestamps of tmpfs directories. Starting with v6.13 a
  tmpfs directory whose timestamps were queried could come out of
  link(), unlink(), rmdir() or a rename over an existing entry with the
  same ctime and mtime as before.

- Only use multigrain timestamps on filesystems with nanosecond
  granularity.

- Fix the AT_FDCWD handling of the xattr system calls. Starting with
  v6.15 fsetxattr() and fgetxattr() operated on the current working
  directory when passed AT_FDCWD instead of failing with EBADF. And
  listxattrat() and removexattrat() failed with EBADF for AT_FDCWD with
  an empty path and AT_EMPTY_PATH.

- Retry inserting a simple xattr when it races with a resize of the
  hashtable. For sockfs any user could make other users' setxattr()
  calls fail with EBUSY.

- Only charge the size increase when a simple xattr is replaced.

- Enforce the xattr name and size limits for in-kernel callers as well.

- Fix a few watch queue bugs. A pending loss notification wasn't
  reported as readable and 32-bit tasks on 64-bit kernels couldn't use
  the ioctls. And a note that a racing reader gave back too early stayed
  in use until the pipe was closed. Once all notes were gone every
  notification was dropped without the loss being reported.

- Refuse ids that aren't mapped in the owning user namespace in chown()
  on a mount without an idmapping, for SysV IPC objects and for the
  whiteout that RENAME_WHITEOUT creates.

- Create devpts pty nodes under the inode lock of the devpts root. A
  racing lookup could make stat() or open() of a new pty fail with
  ENOENT.

- Validate the segment that iov_iter_extract_bvecs() actually extracts.

- Allow DMA-compatible pages from different dev_pagemaps in
  iov_iter_extract_bvecs().

- Don't extend i_size in simple_write_end() when nothing was copied.

- Don't fail sendfile() with EOVERFLOW at the file size limit if the
  input file ends exactly at the limit.

- Return right away for a zero-length sendfile() to a pipe instead of
  blocking on a full pipe.

- Ignore RLIMIT_FSIZE values above LLONG_MAX.

- Reject pipe-max-size sysctl writes above UINT_MAX.

- Fix statmount() and listmount() on empty mount namespaces and
  statmount() on detached mounts with nothing mounted on them.

- Reject a non-zero spare2 in the listns() request.

- Don't delay periodic data writeback of an inode forever when a
  filesystem keeps writing the inode's metadata.

- Account a folio only once for cgroup writeback ownership in
  mpage_write_folio().

- Don't let non-directories in a casefold tmpfs directory inherit
  FS_CASEFOLD_FL.

- Fix a WARN_ON() in shmem_initxattrs() when it races with a remount
  that sets nr_inodes=0.

- Use mm->total_vm in acct_collect() instead of walking all vmas of an
  exiting process.

- Free the cylinder group structures on late ufs mount failures.

- Fix a divide-by-zero, a skipped magic check and an out-of-bounds index
  in qnx6 on crafted images.

- Fix the befs allocation group consistency check that printed an error
  for basically every valid volume.

- Annotate a bunch of benign data races that KCSAN reported.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

[1]: https://lore.kernel.org/linux-next/aw2P3X3XuwTCitGf@sirena.org.uk

This conflicts with mainline in mm/filemap.c between commit
a0b98d51112dc ("mm: report all-zero cachestat for DAX mappings") in
mainline and commit f9b088d910e88 ("fs: add ->f_real() file operation")
from this tree. Mainline skips filemap_cachestat() for DAX mappings and
this tree makes cachestat() look at the mapping of the real file of a
stacked file. The DAX check has to look at the mapping of the real file
too, so keep both. That's the second hunk below.

[2]: https://lore.kernel.org/linux-next/avXF5GjvL3_FuQO4@sirena.org.uk

It also conflicts in filemap_splice_read() between commit c6c9a4c1c9a16
("mm: limit pagecache folio refcount when splicing into pipes") in
mainline and commit 028bbac710376 ("fs: annotate lockless file position
updates in sendfile") from this tree. Keep the data_race() annotation
from this tree and the new check from mainline. That's the first hunk.

And it conflicts in tools/testing/selftests/namespaces/.gitignore and
tools/testing/selftests/namespaces/Makefile with commit f133fdf1a0724
("selftests/namespaces: test joining a user namespace from a chroot") in
mainline and with commit cbe977960cb3d ("selftests/namespaces: test the
CAP_SETFCAP rule for user namespaces") from the namespace-7.5-rc1.misc
tag, which is merged before this one. Commit 6b39a72c7335c
("selftests/namespaces: add tests for IDs unmapped in the owning user
namespace") from this tree adds its test at the same spot. Keep all
three:

diff --cc mm/filemap.c
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@@ -3181,8 -3165,9 +3182,9 @@@ ssize_t filemap_splice_read(struct fil
  			len -= n;
  			total_spliced += n;
  			*ppos += n;
- 			in->f_ra.prev_pos = *ppos;
+ 			/* readahead hint, racy updates are benign */
+ 			data_race(in->f_ra.prev_pos = *ppos);
 -			if (pipe_is_full(pipe))
 +			if (pipe_is_full(pipe) || *ppos < folio_next_pos(folio))
  				goto out;
  		}

@@@ -4834,11 -4816,8 +4842,11 @@@ SYSCALL_DEFINE4(cachestat, unsigned int
  	last_index =
  		csr.len == 0 ? ULONG_MAX : (csr.off + csr.len - 1) >> PAGE_SHIFT;
  	memset(&cs, 0, sizeof(struct cachestat));
- 	mapping = fd_file(f)->f_mapping;
+ 	mapping = real_file->f_mapping;
 -	filemap_cachestat(mapping, first_index, last_index, &cs);
 +
 +	/* DAX mappings have no page cache; report all zeros. */
 +	if (!dax_mapping(mapping))
 +		filemap_cachestat(mapping, first_index, last_index, &cs);

  	if (copy_to_user(cstat, &cs, sizeof(struct cachestat)))
  		return -EFAULT;
diff --cc tools/testing/selftests/namespaces/.gitignore
--- a/tools/testing/selftests/namespaces/.gitignore
+++ b/tools/testing/selftests/namespaces/.gitignore
@@@ -11,5 -11,4 +11,6 @@@ stress_tes
  listns_pagination_bug
  regression_pidfd_setns_test
  uid_map_range_test
 +userns_chroot_test
 +setfcap_test
+ unmapped_ids_test
diff --cc tools/testing/selftests/namespaces/Makefile
--- a/tools/testing/selftests/namespaces/Makefile
+++ b/tools/testing/selftests/namespaces/Makefile
@@@ -15,8 -15,7 +15,9 @@@ TEST_GEN_PROGS := nsid_test
  		  listns_pagination_bug \
  		  regression_pidfd_setns_test \
  		  uid_map_range_test \
 +		  userns_chroot_test \
- 		  setfcap_test
++		  setfcap_test \
+ 		  unmapped_ids_test

  include ../lib.mk

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.misc

for you to fetch changes up to 11f0f24338329b31bda3c5eda2496148e7cb3906:

  xattr: retry inserting simple xattrs while the hashtable is resized (2026-12-18 14:02:52 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.misc

Please consider pulling these changes from the signed vfs-7.5-rc1.misc tag.

Thanks!
Christian

----------------------------------------------------------------
Alejandro Colomar (1):
      include/uapi/linux/sched.h: Add UNSHARE_* flags for consistency

Alexander Mikhalitsyn (3):
      ipc: refuse IDs unmapped in the IPC namespace's user namespace
      fs: refuse IDs unmapped in the filesystem's user namespace on setattr
      selftests/namespaces: add tests for IDs unmapped in the owning user namespace

Alexey Dobriyan (1):
      vfs: delete fasync_struct.magic

Amir Goldstein (2):
      fs: add ->f_real() file operation
      xattr: enforce the name and size limits for in-kernel callers

Andreas Gruenbacher (1):
      xattrat: accept empty O_PATH file descriptors

Andrew Morton (1):
      shmem: consume the reserved xattr space despite remount

Arav Verma (1):
      ramfs: drop unused includes from inode.c

Arbab Haider (1):
      qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()

Axel Dörfler (2):
      befs: Allow file sizes beyond 2GiB
      befs: Fix allocation group consistency check

Bagas Sanjaya (1):
      fs: porting: Retitle

Christian Brauner (38):
      Merge patch series "vfs: add FILE_DEDUPE_RANGE_REPORT_PROGRESS flag to FIDEDUPERANGE"
      Merge patch series "fs/epoll: mark epoll_wait tasks TASK_FREEZABLE"
      Merge patch series "initramfs_test: minor coverage improvements"
      Merge patch series "befs: Large file support and a superblock check fix"
      Merge patch series "fs/nls: Add Arabic code pages CP720 and CP1256"
      Merge patch "fs: add ->f_real() file operation"
      libfs: don't copy the child's ctime to the parent directory
      selftests/filesystems: test multigrain timestamps of tmpfs directories
      Merge patch series "libfs: fix multigrain timestamps of tmpfs directories"
      jfs: wait for lbmDONE under LCACHE_LOCK in lbmRead()
      jfs: set lbmDONE before dropping LCACHE_LOCK for lmPostGC()
      Merge patch series "jfs: fix lbmDONE races in lbmIODone() (was "loop bug saga")"
      acct: don't take the mmap lock to get the size of the mm
      devpts: create pty nodes under the parent lock
      xattr: don't route f*xattr() through the *xattrat() helpers
      xattr: let listxattrat() and removexattrat() handle AT_FDCWD
      selftests/xattr: add AT_FDCWD tests
      Merge patch series "xattr: fix AT_FDCWD handling"
      Merge patch series "tmpfs: fix casefold flag inheritance and document mount constraints"
      proc: fix data-race in proc_invalidate_siblings_dcache()
      Merge patch series "selftests/coredump: drop unused <linux/fs.h> include"
      Merge patch series "listns(): validate the reserved spare2 field"
      MAINTAINERS: sort the namespaces entry
      MAINTAINERS: extend the namespaces entry
      Merge patch series "MAINTAINERS: a few fixes and updates"
      Merge patch series "A few user namespace/idmapping fixes"
      pipe: report a pending loss notification as readable
      pipe: handle the watch queue ioctls for compat tasks
      selftests/pipe: test waiting for a loss notification
      Merge patch series "pipe: fix a bunch of watch queue bugs"
      watch_queue: claim the note before publishing the buffer
      fs: update outdated struct file comments
      nfs: don't use FMODE_EXEC
      fs: free up FMODE_EXEC
      block: move FMODE_HAS_METADATA to fop_flags
      docs/vfs: document where flags of an open file go
      Merge patch series "fs: free up FMODE_* bits"
      xattr: retry inserting simple xattrs while the hashtable is resized

Daehyeon Ko (1):
      iov_iter: validate extracted segment for bvec alignment

David Disseldorp (3):
      initramfs_test: drop dir data segment from PATH_MAX test
      initramfs_test: test unpack of dir with data segment
      initramfs_test: test clean_path collisions

Ding Feng (1):
      fs: ignore RLIMIT_FSIZE above LLONG_MAX in generic_write_check_limits()

Fuad Tabba (2):
      fs/nls: Add codepage 720 (Arabic)
      fs/nls: Add Windows codepage 1256 (Arabic)

Hungyu Lin (3):
      pipe: reject oversized pipe-max-size sysctl writes
      libfs: do not extend i_size when no data was copied
      fs: allow sendfile EOF at the file size limit

Ingyu Jang (1):
      ufs: Defensively handle NULL return from ufs_get_locked_folio()

Jan Kara (1):
      writeback: Avoid postponing periodic data writeback indefinitely

Jeff Layton (2):
      statx: add STATX_ATTR_MULTIGRAIN_TIMESTAMP
      fs: use multigrain timestamps only with nanosecond granularity

Jens Axboe (1):
      eventfd: convert write to write_iter

Jiayuan Chen (1):
      eventpoll: check the event mask before taking ep->lock

Josef Bacik (1):
      fs: refuse RENAME_WHITEOUT if the caller isn't mapped

Joseph Qi (1):
      ufs: free cylinder group structures on late mount failure

Kurt Lin (1):
      selftests/proc: proc-empty-vm: handle CPUs without protection keys

Li Qiang (1):
      pipe: clamp new-page copies to the remaining iterator count

Luo Qiu (1):
      fs: fix typo in do_open() comment

Mani Tofigh (2):
      fs: annotate data race in get_nr_inodes()
      exit: use READ_ONCE() to read mm->owner

Mateusz Guzik (1):
      fs: fix sparse warnings in fs/filesystems.c

Matthias Goergens (2):
      vfs: add FILE_DEDUPE_RANGE_REPORT_PROGRESS flag to FIDEDUPERANGE
      qnx6: keep the top-level pointer index unsigned in qnx6_block_map()

Mehtab Zafar (1):
      splice: return immediately for zero-length file-to-pipe splices

Mohamed Ali Bouhaouala (2):
      docs: filesystems: update VFS locking documentation
      docs: filesystems: update filesystem type, superblock and inode documentation

Mohammad Shahid (1):
      fs: sync: use check_add_overflow() in sync_file_range()

Naman Jain (1):
      iov_iter: Allow DMA-compatible device pages in bvec extraction

Nguyen Ngoc Thang (2):
      fs: annotate lockless file position updates in sendfile
      fs/dcache: annotate the lockless d_unhashed() check in retain_dentry()

Nikolai Dokutovich (8):
      selftests/filesystems: move kernel UAPI includes after libc headers
      selftests/coredump: drop unused <linux/fs.h> include
      selftests/coredump: include <stddef.h> for offsetof
      nstree: reject a non-zero spare2 in the listns() request
      selftests/namespaces: check that listns() rejects a non-zero spare2
      uapi/fcntl: fix the syscall name in the AT_EXECVE_CHECK comment
      namei: drop the stale parent parameter from the end_removing kernel-doc
      exportfs: name open_by_handle_at(2) in the kernel-doc

Nilay Vaish (1):
      watch_queue: use page_private() accessors

Pavel Tikhomirov (1):
      selftests/cachestat: add overlayfs test cases

Qiliang Yuan (1):
      aio: overlap the grace periods of the kioctx refcounts

Qingshuang Fu (1):
      selftests/proc: stop depending on glibc for the mount API

Sadrul Chowdhury (2):
      fs/epoll: mark epoll_wait tasks TASK_FREEZABLE
      fs/select: mark select and poll tasks TASK_FREEZABLE

Sasha Levin (5):
      selftests/filesystems: remove the unused list_del()
      selftests/statmount: initialize the byte written to the child
      selftests/namespaces: initialize the byte the children write
      selftests/pidfd: print time_t as long long
      selftests: add namespaces to TARGETS

Shao Mingyin (1):
      mount: fix statmount() and listmount() on empty mount namespaces

Shawn Shao (1):
      xattr: account for existing values on replacement

Tal Zussman (1):
      cramfs: convert cramfs_blkdev_read() to use folios

Tao Cui (2):
      shmem: do not inherit FS_CASEFOLD_FL onto non-directories
      Documentation: tmpfs: document casefold option constraints

Tianyi Chen (1):
      filelock: trace the conflicting lock when a request is refused or deferred

Xavier Xia (1):
      fs: mpage: account cgroup ownership after the folio is added to the bio

Zhu Jun (3):
      stat: annotate the lockless inode block count snapshot
      buffer: Annotate the remote buffer LRU occupancy check
      pipe: annotate lockless checks of the file count

linfordWu (1):
      selftests/pidfd: skip setns tests without namespace ioctls

 Documentation/filesystems/locking.rst              |  19 +-
 Documentation/filesystems/multigrain-ts.rst        |   6 +
 Documentation/filesystems/porting.rst              |   8 +-
 Documentation/filesystems/tmpfs.rst                |   9 +
 Documentation/filesystems/vfs.rst                  | 246 +++++++++++---
 Documentation/staging/magic-number.rst             |   1 -
 .../translations/it_IT/staging/magic-number.rst    |   1 -
 .../translations/sp_SP/process/magic-number.rst    |   1 -
 .../translations/zh_CN/process/magic-number.rst    |   1 -
 .../translations/zh_TW/process/magic-number.rst    |   1 -
 MAINTAINERS                                        |  39 ++-
 block/bio-integrity.c                              |   2 +-
 block/bio.c                                        |   2 +-
 block/blk.h                                        |  19 --
 block/fops.c                                       |  12 +-
 fs/aio.c                                           |   7 +-
 fs/backing-file.c                                  |  13 +
 fs/befs/linuxvfs.c                                 |   1 +
 fs/befs/super.c                                    |  22 +-
 fs/buffer.c                                        |   2 +-
 fs/cramfs/inode.c                                  |  23 +-
 fs/dcache.c                                        |   5 +-
 fs/devpts/inode.c                                  |   8 +-
 fs/eventfd.c                                       |  13 +-
 fs/eventpoll.c                                     |  29 +-
 fs/fcntl.c                                         |   6 -
 fs/filesystems.c                                   |   5 +-
 fs/fs-writeback.c                                  |  74 ++--
 fs/inode.c                                         |   4 +-
 fs/jfs/jfs_logmgr.c                                |   6 +-
 fs/libfs.c                                         |  10 +-
 fs/locks.c                                         |  16 +-
 fs/mpage.c                                         |   2 +-
 fs/namei.c                                         |   7 +-
 fs/namespace.c                                     |   8 +-
 fs/nfs/internal.h                                  |   5 +-
 fs/nfs/nfs4proc.c                                  |   6 +-
 fs/nfs/nfs4trace.h                                 |   2 +-
 fs/nfs/nfstrace.h                                  |   4 +-
 fs/nls/Kconfig                                     |  34 +-
 fs/nls/Makefile                                    |   2 +
 fs/nls/nls_cp1256.c                                | 378 +++++++++++++++++++++
 fs/nls/nls_cp720.c                                 | 335 ++++++++++++++++++
 fs/notify/fanotify/fanotify_user.c                 |   2 +-
 fs/overlayfs/file.c                                |  17 +
 fs/pipe.c                                          |  48 ++-
 fs/proc/inode.c                                    |   2 +-
 fs/qnx6/inode.c                                    |   2 +-
 fs/qnx6/super_mmi.c                                |  16 +-
 fs/ramfs/inode.c                                   |   6 -
 fs/read_write.c                                    |  23 +-
 fs/remap_range.c                                   |   4 +-
 fs/select.c                                        |   4 +-
 fs/splice.c                                        |   3 +
 fs/stat.c                                          |   9 +-
 fs/sync.c                                          |  18 +-
 fs/ufs/inode.c                                     |   2 +-
 fs/ufs/super.c                                     |  72 ++--
 fs/xattr.c                                         | 198 +++++++++--
 include/linux/backing-file.h                       |  26 ++
 include/linux/exportfs.h                           |   2 +-
 include/linux/fcntl.h                              |  11 +
 include/linux/fs.h                                 |  22 +-
 include/linux/memremap.h                           |  28 ++
 include/linux/mnt_idmapping.h                      |  16 +-
 include/linux/namei.h                              |   1 -
 include/linux/nfs_fs.h                             |   2 +
 include/trace/events/filelock.h                    |  55 +++
 include/trace/misc/fs.h                            |   3 +-
 include/trace/misc/nfs.h                           |   7 +
 include/uapi/asm-generic/fcntl.h                   |   4 +-
 include/uapi/linux/fcntl.h                         |   2 +-
 include/uapi/linux/fs.h                            |  11 +-
 include/uapi/linux/sched.h                         |  18 +-
 include/uapi/linux/stat.h                          |   1 +
 init/initramfs_test.c                              | 221 +++++++++++-
 io_uring/rw.c                                      |   2 +-
 ipc/msg.c                                          |   2 +-
 ipc/sem.c                                          |   2 +-
 ipc/shm.c                                          |   2 +-
 ipc/util.c                                         |  35 +-
 ipc/util.h                                         |   3 +-
 kernel/acct.c                                      |  20 +-
 kernel/exit.c                                      |   2 +-
 kernel/nstree.c                                    |   2 +-
 kernel/watch_queue.c                               |  12 +-
 lib/iov_iter.c                                     |  12 +-
 mm/filemap.c                                       |  12 +-
 mm/shmem.c                                         |  12 +-
 security/apparmor/lsm.c                            |   2 +-
 security/tomoyo/tomoyo.c                           |   2 +-
 tools/testing/selftests/Makefile                   |   1 +
 tools/testing/selftests/cachestat/test_cachestat.c | 172 +++++++++-
 .../selftests/coredump/coredump_socket_test.c      |   1 +
 .../selftests/coredump/coredump_test_helpers.c     |   1 +
 tools/testing/selftests/coredump/stackdump_test.c  |   1 -
 tools/testing/selftests/filesystems/.gitignore     |   1 +
 tools/testing/selftests/filesystems/Makefile       |   1 +
 .../filesystems/freeze/shared_bdev_test.c          |   4 +-
 tools/testing/selftests/filesystems/mgtime_test.c  | 244 +++++++++++++
 .../filesystems/statmount/statmount_test_ns.c      |   2 +-
 tools/testing/selftests/filesystems/utils.c        |  10 -
 .../testing/selftests/filesystems/xattr/.gitignore |   1 +
 tools/testing/selftests/filesystems/xattr/Makefile |   3 +-
 .../selftests/filesystems/xattr/xattr_fdcwd_test.c | 265 +++++++++++++++
 .../filesystems/xattr/xattr_sockfs_test.c          |  44 +++
 tools/testing/selftests/namespaces/.gitignore      |   1 +
 tools/testing/selftests/namespaces/Makefile        |   3 +-
 .../selftests/namespaces/listns_pagination_bug.c   |   2 +-
 tools/testing/selftests/namespaces/listns_test.c   |  11 +
 tools/testing/selftests/namespaces/stress_test.c   |   4 +-
 .../selftests/namespaces/unmapped_ids_test.c       | 339 ++++++++++++++++++
 tools/testing/selftests/pidfd/pidfd_setns_test.c   |   3 +
 tools/testing/selftests/pidfd/pidfd_test.c         |   5 +-
 tools/testing/selftests/pipe/.gitignore            |   1 +
 tools/testing/selftests/pipe/Makefile              |   4 +-
 tools/testing/selftests/pipe/config                |   3 +
 tools/testing/selftests/pipe/watch_queue_test.c    | 317 +++++++++++++++++
 tools/testing/selftests/proc/proc-empty-vm.c       |   3 +
 tools/testing/selftests/proc/proc-pidns.c          |  39 ++-
 120 files changed, 3443 insertions(+), 415 deletions(-)
 create mode 100644 fs/nls/nls_cp1256.c
 create mode 100644 fs/nls/nls_cp720.c
 create mode 100644 tools/testing/selftests/filesystems/mgtime_test.c
 create mode 100644 tools/testing/selftests/filesystems/xattr/xattr_fdcwd_test.c
 create mode 100644 tools/testing/selftests/namespaces/unmapped_ids_test.c
 create mode 100644 tools/testing/selftests/pipe/config
 create mode 100644 tools/testing/selftests/pipe/watch_queue_test.c
