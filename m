Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614452;
	b=nenFHKPhIk7Es1GW4citbKuRlsmCuw5KNOPkr2X1YyTfh6lIc0SMVe2hMweXV+Gr+ztA
	 B5nnKz63ZhX6gbbad5q5lKKHb//qL/7EsRFsi1Gt+S3+cCoqlxkfHuz7oVbYAGNuOZv7o
	 8SV51UcnbnbT7VPl6oQSv5mve3KN8XKcLH+eaI3gAVTRi7ecBYB9K1V8lB3yG06CkqVuH
	 I+UB6ep1++4+6Vk0/9EcGAMEEbSVfff6ZRBrctrbCgeXfjGhVRi+YkjFmjanx2LAIVQcm
	 l47YVSWNlQElHuxNXJvYAgYr1g51UQGde1bb9o1zNp7yC2yZCRnb3qC9mzCrmvCGwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=P+A4WWpfsNOaWV9Fefort9pIq9JMwi3k9LrwIHqof44=;
	b=CfB2IdTztyrS0nZ7s/YctKdlHB6+aGqLd9xk/SLiisCvlPxEbkm6nZX2seuDALjiGRFj
	 jXArXUbuMhviCTQmwqt8HSmSZykFmXJALeW60QJbWaLqZ2N96X47QlmwlOPcTtpcMqXj6
	 x6GnKBWnmGVYlZAcNOvDwuyR+HBzr9/l+tJ1Co4ULOtY6WCT++gUKojnlsZ3QuQgtg3KG
	 q3NzVl5dnpYokArAEHL0af7Xzq7C/S+I0BLN2zRK+6EJ9wnYGP7rcPov0ZQE5RpFH5HLs
	 2JlAvmQJlf6oNKb7644JEPn0l+ErlIOM2BZpST5rw3h5sRK4kC6I8laZiXxZo7tuZzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdiugIrl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EDD60A6F79;
	Fri, 18 Dec 2026 17:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdiugIrl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CDA11F000E4;
	Fri, 18 Dec 2026 17:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614452;
	bh=P+A4WWpfsNOaWV9Fefort9pIq9JMwi3k9LrwIHqof44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AdiugIrlAarzz0YhVJ55Jk0rv11/i/+nrPyTfFQPL9GhIpjFNoqPbXUc3uQnTlrij
	 V+cEQ3Dne3+J7M409U+oUM1KOumK1ons4DIk/Uz/b5j94exFYHslnQAJaDPaFBlgML
	 eL80FgahiXCJ2M+x/r9QEKnfOu4uKSs//2kQyUqz1l9AMHMvFNnuUYdVDCk7ff4gb9
	 b4VIcBaa7QquYfk/MRA9evTWNHAUie0QaW6/OlaiuPtX7o7dq7odFjM8GN62Rb4a4q
	 HL2dmJ5f3jZf102uuX3/8hYG6Wna6jIwj3v8PCwZWQdc/KJFvgt51dipkiixenPqV5
	 AKmYSPv4daMyg==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 18/21 for v7.5] vfs readdir
Date: Fri, 18 Dec 2026 18:19:02 +0100
Message-ID: <20261218-vfs-7.5-rc1.readdir-7bc87ad4375b@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=18377; i=brauner@kernel.org; h=from:subject:message-id; bh=sz+2eUesvXpCId2Jg0wDuHa6Tm469jHExQWcFXJGcnI=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWso8UOMYAz0hYbBGqZFEsNl15nWjCbCacT1o Rk6X7EKkleJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrKAAKCRCOsFbVPuyx LWc3D/9GoCeueCECoyRfvdtrnpB/s5tOwX4n3w2FLZeLTnIURj9BgMo8eRCQiP46N5FAZq0QD1f I8Qyo57iWxpdO4KSIpGITbmo4bg+jfBUg3SdUEksLVZaniDsbrWCthUapXOKW3WyjfAu7z2oLFT qtDahpPN52gsF4N6u72/nKkdT2B+gs0jrqwopqleI+wEK+M4U+Qyff8pJHM0lmyPNAXamWvmZlP bYzLtz7CSB7alQ7mDHi7xmAqkT7EiRZW52Gt3GtVugLJzObc4PYsA0NUdDUvNfEN0hTX7mdFcIS yl7jF9mfHz5g9axl/8FOizlPxsLu4Kh6Y6mt+GVmifFnk5iDCXQMirZ7vuW84Fj1QVlAsq2M8w5 vu+e9TlRePXmavhWnSmhL8oCNR/zzDQLf3dP4fT7w0EdlfgqLBf+OQ6qzcG0W0NcgeCiTl9wFrg NaHWf/37CSxZDZCv4CyuStUzSOZRqbsut845VhEBimqsC4INo8oIJGJYdkdxsXuR/fphMFRk4sa TIrNtT0+Mi8KZzvzmQ9iUsncoefL13EgkOtSASVY66Y0xo4nikUquKnsTQKOzdkVbTNetyaKiPI 7WfgY4uInGe1kKqlbY+RaiObw+kQjdkVLl8U/sBaiwFp6wgiA0fCTUMfsreO2Z5bG4MqvjfssEd WBEYHgnZ/
 gW1Ppg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains Linus' series to copy directory entries from a kernel
buffer (cf. [1]) with the changes we discussed on top.

getdents() and friends now write the directory entries into a kernel
buffer with the directory locked and only copy them out to userspace
once the lock has been dropped. So a fault in the caller's buffer
doesn't hold up everyone else on that directory anymore (cf. [2]). This
is done for getdents64(), getdents(), old readdir() and their compat
variants as well as for alpha's osf_getdirentries() and the VFAT
readdir ioctls.

On top of that:

- Don't truncate getdents to a page

  With Linus' patches the kernel buffer is a page and a getdents call
  returned up to a page of entries no matter how large the caller's
  buffer was. glibc reads with 32k so listing a directory took eight
  times as many calls and FUSE sent 1564 READDIR requests for 200000
  entries where it used to send 197.

  Instead, getdents now loops. The first pass uses 4k and only a larger
  directory gets 8k from the second pass on. FUSE is told how much the
  whole call wants, keeps what didn't fit for the next pass and sends as
  many READDIR requests as before.

- Look for a '/' in a name while copying it instead of walking every
  name twice. Listing 200000 entries takes 6-14% less time depending on
  the filesystem.

- Don't check for signals in the actors. They don't block anymore and
  getdents ends the call once a signal is pending and it has something
  to return. This removes FILLDIR_FLAG_NOINTR and dt_flags_mask again.
  They were only needed so FUSE could opt out of the signal check and
  had already caused regressions for overlayfs and afs.

- Let filesystems know when the actor doesn't sleep

  The actors of getdents64(), getdents(), old readdir() and
  osf_getdirentries() write into the kernel buffer now. They don't
  fault, don't sleep and don't allocate. A new flag in struct
  dir_context says so and btrfs, kernfs and procfs now emit the entries
  with their locks held for such actors instead of working around a
  possible fault.

  Listing a btrfs directory with 200000 entries takes 33% less time
  with a 32k buffer, /sys/module 45% less, a cgroup directory with 600
  children 50% less and /proc/net 22% less.

- Move a directory that was read to its end to a fixed position

  A filesystem now sets ctx->eof when there's nothing left and the VFS
  moves the position to INT_MAX or, for a filesystem with 63-bit
  positions and a caller that can take them, to LLONG_MAX. getdents
  returns 0 from there without allocating, locking or calling into the
  filesystem. libfs, ext2, ext4, xfs, btrfs, kernfs, procfs and
  overlayfs opt in.

  Every listing ends with a getdents call that returns 0. Until now that
  call allocated the buffer, took i_rwsem and called into the
  filesystem which had nothing left to give. ext4 and btrfs already
  move a directory that was read to its end to a fixed position
  privately and Linus suggested to move that into the VFS (cf. [3]).

- Add dir_pos_is_32bit() for the 32-bit position rule and use it in
  ext4 and nfs instead of their own copies.

Listing big directories is 8-21% faster with this series and a
directory with 100 entries 15%. An empty directory is about as fast as
before.

The series starts with a fix for an old procfs bug. Reading /proc from
a position between its entries and the pids never got to the pids.
That happens after an lseek() or when an entry goes away and has been
broken since v3.11.

And I've folded two fixes into Linus' patches. A failed copy returned
4294967282 instead of -EFAULT on 64-bit and old readdir() could copy
out an uninitialized buffer if ->iterate_shared() returned a positive
value without an entry. eventfs does that at the end of a directory.

[1]: https://lore.kernel.org/gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org
[2]: https://lore.kernel.org/axmImqkuJWawV-K1@linux.dev
[3]: https://lore.kernel.org/CAHk-=wi3eCbtj=PxL2TMLxVunhx-XiRbd2i3ZLyZ5DPCwWev4w@mail.gmail.com

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

[1]: https://lore.kernel.org/linux-next/ax_yH8eMRBMvdweB@sirena.org.uk

This conflicts with mainline in fs/fuse/readdir.c between commit
3c8dc614fb628 ("fuse: make readdir requests big enough for the largest
dirent") in mainline and commit 8bc8fdf3bb1f1 ("readdir: don't truncate
getdents to a page") from this tree. Mainline makes the request at least
as big as the largest dirent and passes that minimum to
fuse_readdir_alloc_buf(). This tree sizes the request by everything the
caller reads in this call and only does that after it handled the
entries left over from an earlier pass. So the minimum has to go into
the clamp() and the fuse_readdir_alloc_buf() call further down. Git
doesn't see those two lines as part of the conflict:

diff --cc fs/fuse/readdir.c
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@@ -334,19 -331,24 +340,26 @@@ static ssize_t parse_dirplusfile(char *
  		buf += reclen;
  		nbytes -= reclen;

- 		ret = fuse_direntplus_link(file, direntplus, attr_version, evict_ctr);
- 		if (ret)
- 			fuse_force_forget(file, direntplus->entry_out.nodeid);
+ 		if (link) {
+ 			ret = fuse_direntplus_link(file, direntplus,
+ 						   attr_version, evict_ctr);
+ 			if (ret)
+ 				fuse_force_forget(file,
+ 						  direntplus->entry_out.nodeid);
+ 		} else if (over) {
+ 			/* Kept from an earlier pass, linked back then. */
+ 			break;
+ 		}
  	}

- 	return 0;
+ 	return emitted;
  }

 -static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize)
 +static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize,
 +					    size_t minsize)
  {
  	unsigned int i, nr_alloc, nr_pages = DIV_ROUND_UP(*bufsize, PAGE_SIZE);
 +	unsigned int nr_min = DIV_ROUND_UP(minsize, PAGE_SIZE);
  	struct page **pages = kzalloc_objs(*pages, nr_pages);

  	if (!pages)
@@@ -394,14 -468,23 +482,26 @@@ static int fuse_readdir_uncached(struc
  	struct fuse_io_args ia = {};
  	struct fuse_args_pages *ap = &ia.ap;
  	void *buf;
 +	/* Room for the largest entry the server may send, a direntplus. */
 +	size_t minsize = max(PAGE_SIZE,
 +			     FUSE_DIRENT_ALIGN(FUSE_NAME_OFFSET_DIRENTPLUS + fc->name_max));
- 	size_t bufsize = clamp((unsigned int) ctx->count, minsize, fc->max_pages << PAGE_SHIFT);
+ 	size_t bufsize;
  	u64 attr_version = 0, evict_ctr = 0;
  	bool locked;
- 	struct page **pages = fuse_readdir_alloc_buf(ap, &bufsize, minsize);
+ 	struct page **pages;
+
+ 	if (ctx->done == fuse_readdir_done) {
+ 		struct fuse_readdir_rest *rest = ctx->private;

+ 		if (rest->pos == ctx->pos)
+ 			return fuse_emit_rest(file, ctx);
+ 		fuse_readdir_done(ctx);
+ 	}
+
+ 	/* Ask for all the caller reads in this call, not just this pass. */
 -	bufsize = clamp((unsigned int) max(ctx->count, ctx->total), PAGE_SIZE,
++	bufsize = clamp((unsigned int) max(ctx->count, ctx->total), minsize,
+ 			fc->max_pages << PAGE_SHIFT);
 -	pages = fuse_readdir_alloc_buf(ap, &bufsize);
++	pages = fuse_readdir_alloc_buf(ap, &bufsize, minsize);
  	if (!pages)
  		return -ENOMEM;

It also conflicts with four of the earlier tags in this pull request
series, so please merge it after them:

- with vfs-7.5-rc1.procfs in fs/proc/generic.c and fs/proc/proc_net.c.
  Commit 3bd62ee5e9c0e ("proc: resume readdir after the last name it
  returned") from that tag resumes a listing after the last name it
  returned, using a cursor in the open file. Commits ad94ed39d111e
  ("proc: don't drop proc_subdir_lock for actors that don't sleep") and
  25c6130915bea ("proc: mark a directory when it has ended") from this
  tag emit all entries under proc_subdir_lock for actors that don't
  sleep and report the end of the directory in ctx->eof. The loop for
  those actors has to record the last name in the cursor as well.
  Otherwise the next getdents() is back to counting entries from the
  start. Neither tag has that part, see the first hunk of
  fs/proc/generic.c below. In fs/proc/proc_net.c take the version from
  this tag.
- with vfs-7.5-rc1.directory and vfs-7.5-rc1.lookup in
  tools/testing/selftests/filesystems/.gitignore and
  tools/testing/selftests/filesystems/Makefile. Keep all the tests.
- with vfs-7.5-rc1.misc in include/linux/fs.h. Commit 3d038ffac80d7
  ("block: move FMODE_HAS_METADATA to fop_flags") from that tag adds
  FOP_HAS_METADATA as bit 11 and commit c83e43c2e7e28 ("readdir: move
  a directory that was read to its end to a fixed position") from
  this tag adds FOP_DIR_EOF and FOP_DIR_EOF64 as bits 9 and 10. Both
  add their flags after FOP_IMMUTABLE and the bits don't overlap.
  Keep all three.

diff --cc fs/proc/generic.c
--- a/fs/proc/generic.c
+++ b/fs/proc/generic.c
@@@ -350,22 -295,31 +350,44 @@@ int proc_readdir_de(struct file *file,
  	if (!dir_emit_dots(file, ctx))
  		return 0;

 -	i = ctx->pos - 2;
  	read_lock(&proc_subdir_lock);
 -	de = pde_subdir_first(de);
 -	for (;;) {
 -		if (!de) {
 -			read_unlock(&proc_subdir_lock);
 -			return 1;
 -		}
 -		if (!i)
 -			break;
 -		de = pde_subdir_next(de);
 -		i--;
 +	cursor = proc_dir_cursor_at(file, ctx->pos);
 +	if (cursor) {
 +		/* Resume after the last entry emitted, wherever it is now. */
 +		de = pde_subdir_after(dir, cursor->name, cursor->len);
 +	} else {
 +		/* Moved by a seek, count from the start like always. */
 +		de = pde_subdir_first(dir);
 +		for (i = ctx->pos - 2; de && i; i--)
 +			de = pde_subdir_next(de);
 +	}
 +	if (!de) {
 +		read_unlock(&proc_subdir_lock);
 +		return 1;
  	}

+ 	/* An actor that doesn't sleep is fine under proc_subdir_lock. */
+ 	if (ctx->atomic) {
++		struct proc_dir_entry *last = NULL;
++
+ 		while (de && dir_emit(ctx, de->name, de->namelen,
+ 				      de->low_ino, de->mode >> 12)) {
+ 			ctx->pos++;
++			last = de;
+ 			de = pde_subdir_next(de);
+ 		}
++		/* proc_dir_cursor_set() can allocate, keep @last until then. */
++		if (last)
++			pde_get(last);
+ 		read_unlock(&proc_subdir_lock);
++		if (last) {
++			proc_dir_cursor_set(file, last->name, last->namelen,
++					    ctx->pos);
++			pde_put(last);
++		}
+ 		return !de;
+ 	}
+
  	do {
  		struct proc_dir_entry *next;
  		pde_get(de);
@@@ -392,33 -341,20 +414,29 @@@

  int proc_readdir(struct file *file, struct dir_context *ctx)
  {
- 	struct inode *inode = file_inode(file);
- 	struct proc_fs_info *fs_info = proc_sb_info(inode->i_sb);
-
- 	if (fs_info->pidonly == PROC_PIDONLY_ON)
- 		return 1;
-
- 	return proc_readdir_de(file, ctx, PDE(inode));
+ 	ctx->eof = proc_readdir_de(file, ctx, PDE(file_inode(file)));
+ 	return 0;
  }

 +/* the ->iterate_shared() of every /proc directory but the root */
 +static int proc_dir_readdir(struct file *file, struct dir_context *ctx)
 +{
 +	int ret = proc_readdir(file, ctx);
 +
 +	return ret > 0 ? 0 : ret;
 +}
 +
  /*
   * These are the generic /proc directory operations. They
   * use the in-memory "struct proc_dir_entry" tree to parse
   * the /proc directory.
   */
  static const struct file_operations proc_dir_operations = {
+ 	.fop_flags		= FOP_DIR_EOF,
  	.llseek			= generic_file_llseek,
  	.read			= generic_read_dir,
 -	.iterate_shared		= proc_readdir,
 +	.iterate_shared		= proc_dir_readdir,
 +	.release		= proc_dir_release,
  };

  static int proc_net_d_revalidate(struct inode *dir, const struct qstr *name,
diff --cc tools/testing/selftests/filesystems/.gitignore
--- a/tools/testing/selftests/filesystems/.gitignore
+++ b/tools/testing/selftests/filesystems/.gitignore
@@@ -9,4 -7,5 +9,6 @@@ mgtime_tes
  idmapped_tmpfile
  ustat_test
  rw_hint_test
 +pseudo_backing_test
+ readdir_fault_test
+ readdir_eof_test
diff --cc tools/testing/selftests/filesystems/Makefile
--- a/tools/testing/selftests/filesystems/Makefile
+++ b/tools/testing/selftests/filesystems/Makefile
@@@ -1,11 -1,12 +1,13 @@@
  # SPDX-License-Identifier: GPL-2.0

  CFLAGS += $(KHDR_INCLUDES)
 -TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test
 -TEST_GEN_PROGS += idmapped_tmpfile readdir_fault_test readdir_eof_test
 +TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test open_o_creat_o_dir
- TEST_GEN_PROGS += idmapped_tmpfile pseudo_backing_test
++TEST_GEN_PROGS += idmapped_tmpfile pseudo_backing_test readdir_fault_test readdir_eof_test
  TEST_GEN_PROGS_EXTENDED := dnotify_test
 +TEST_GEN_PROGS += mgtime_test

+ LOCAL_HDRS += readdir_hold.h
+
  include ../lib.mk

  $(OUTPUT)/idmapped_tmpfile: LDLIBS += -lcap
diff --cc include/linux/fs.h
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@@ -1987,8 -1991,10 +1994,12 @@@ struct file_operations
  #define FOP_DONTCACHE		((__force fop_flags_t)(1 << 7))
  /* Never changes and is never removed, readdir of a directory takes no lock */
  #define FOP_IMMUTABLE		((__force fop_flags_t)(1 << 8))
+ /* Directory: parked at INT_MAX once read to its end, see dir_eof_pos() */
+ #define FOP_DIR_EOF		((__force fop_flags_t)(1 << 9))
+ /* Directory: parked at LLONG_MAX for callers that take 63-bit positions */
+ #define FOP_DIR_EOF64		((__force fop_flags_t)(1 << 10))
 +/* Supports IOCB_HAS_METADATA, ->read_iter/->write_iter validate it */
 +#define FOP_HAS_METADATA	((__force fop_flags_t)(1 << 11))

  /* Wrap a directory iterator that needs exclusive inode access */
  int wrap_directory_iterator(struct file *, struct dir_context *,

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.readdir

for you to fetch changes up to 8f2877c176c820eaba81f693dec6a3f82281b735:

  Merge patch series "readdir: copy directory entries from a kernel buffer" (2026-12-11 15:44:22 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.readdir

Please consider pulling these changes from the signed vfs-7.5-rc1.readdir tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (26):
      proc: don't end /proc before the pids
      selftests/filesystems: check that a faulting readdir stalls nobody
      readdir: add do_getdents()
      readdir: don't truncate getdents to a page
      readdir: look for '/' while copying the name
      readdir: don't check for signals in the actors
      readdir: tell filesystems when the actor doesn't sleep
      btrfs: don't buffer directory entries for actors that don't sleep
      kernfs: add kernfs_dir_next()
      kernfs: don't drop kernfs_rwsem for actors that don't sleep
      proc: don't drop proc_subdir_lock for actors that don't sleep
      fs: add dir_pos_is_32bit()
      ext4: use dir_pos_is_32bit()
      nfs: use dir_pos_is_32bit()
      readdir: move a directory that was read to its end to a fixed position
      libfs: mark a directory when it has ended
      ext4: mark a directory when it has ended
      xfs: mark a directory when it has ended
      btrfs: mark a directory when it has ended
      kernfs: mark a directory when it has ended
      proc: mark a directory when it has ended
      ovl: mark a directory when it has ended
      ext2: mark a directory when it has ended
      selftests/filesystems: check that a rewind brings a listing back
      selftests/filesystems: check where a directory read to its end is parked
      Merge patch series "readdir: copy directory entries from a kernel buffer"

Linus Torvalds (7):
      readdir: use a kernel buffer for getdents64 callbacks
      readdir: fill a kernel buffer in getdents and copy it out afterwards
      readdir: fill a kernel buffer in compat getdents and copy it out afterwards
      readdir: fill a kernel buffer in old_readdir and copy it out afterwards
      readdir: fill a kernel buffer in compat old_readdir and copy it out afterwards
      alpha: fill a kernel buffer in osf_getdirentries and copy it out afterwards
      fat: fill a kernel buffer in the VFAT readdir ioctls and copy it out afterwards

 arch/alpha/kernel/osf_sys.c                        |  69 ++-
 fs/afs/dir.c                                       |   1 -
 fs/btrfs/inode.c                                   |  24 +-
 fs/ext2/dir.c                                      |   6 +-
 fs/ext4/dir.c                                      |  23 +-
 fs/fat/dir.c                                       |  54 +-
 fs/fuse/readdir.c                                  | 157 +++++-
 fs/kernfs/dir.c                                    |  67 ++-
 fs/libfs.c                                         |   4 +
 fs/nfs/dir.c                                       |  15 +-
 fs/overlayfs/readdir.c                             |  62 ++
 fs/proc/base.c                                     |   5 +-
 fs/proc/generic.c                                  |  23 +-
 fs/proc/proc_net.c                                 |   4 +-
 fs/proc/root.c                                     |   9 +-
 fs/readdir.c                                       | 627 +++++++++++++--------
 fs/xfs/xfs_dir2_readdir.c                          |  17 +-
 fs/xfs/xfs_file.c                                  |   1 +
 include/linux/compat.h                             |  14 +
 include/linux/fs.h                                 |  26 +-
 tools/testing/selftests/filesystems/.gitignore     |   2 +
 tools/testing/selftests/filesystems/Makefile       |   5 +-
 .../selftests/filesystems/readdir_eof_test.c       | 378 +++++++++++++
 .../selftests/filesystems/readdir_fault_test.c     |  80 +++
 tools/testing/selftests/filesystems/readdir_hold.h |   8 +-
 25 files changed, 1284 insertions(+), 397 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/readdir_eof_test.c
 create mode 100644 tools/testing/selftests/filesystems/readdir_fault_test.c
