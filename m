Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614441;
	b=J7pcrFxyaytmLsrrHTHM41gu5LToR8T41vT8yZMIrt/r8xS60O1SETUd4puSZ4S3abDX
	 6WHIaSiOdg06Xi2cCuOJsZAbEi8eKoDC8DpELP3SVAdh5UYN8D5FMstd8FnbA3RGX4T9w
	 kvLMTgnjJHdKl1xP9zghPjBN00dd6W+unYpl1G4maiI4FevthhPZZIuGsrm37KjATa3mq
	 UOpiNe01qL1v37ASM6B+W7LEE2OD+npk/JD0jHBlFmT8jN/xzuVxtqIQP8gTHSMVz65Nw
	 YEBkVIqgT2ceoPbjbrgXHNYsxqYOtImnjesV+hS+0UcEeGN/Lz2+p9dpcqahuKnggkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=nYGtSoKRAHo4gBrXuGZ1wxOAnbc85e/gM06x4+/WCpo=;
	b=X05dnV2TKHELNtwMSWUePWK4U3ix9hveZ8KJ71MYp3HV5W0mA+761pHKYXMIn0SL7UE/
	 ZI0g501tqccfs1jsrTpQgaQ9rT+c8zR4jFYLasQowjmpYSB5u5uxQpWkbfYEUHkmTeiuL
	 xmDdVk7ZFmYWwRpX9ydwdRVRE1oNkReDquwEH8x0G8eBQDcNLjku1CC8x+fJrNk54Jbaq
	 h849RBCu2I0dUXJBPqmTg0rDCAJGDPwb1IBaNnfL7ZuSwv+IgTLTPbNpk1xlnhOxYByKC
	 M7OoMVXD35id0wcfbBB30lxA2XNnEy77XWe24v9+afiuFGsjELBD7GiuEontwjJaFBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fs6sMnc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760B1606A33F;
	Fri, 18 Dec 2026 17:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fs6sMnc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247D21F008B4;
	Fri, 18 Dec 2026 17:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614441;
	bh=nYGtSoKRAHo4gBrXuGZ1wxOAnbc85e/gM06x4+/WCpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fs6sMnc8jmSplLI/ap6SaGxWwiEKgML+t4RrafzzID/UU7vjUFa6at5tg/m/UwJPg
	 j43iGvX6MieAXjN+8ogf8Ww9W/jVBMqNPWOVVWXrSCQq1ITxMyNMojBNlnurp7gLM9
	 SQOopc1bkYPw9vsFvrcj5ET4OE04j5eLl76Ev1Y88jcNkfBdvW0aIKHlM0vvUfUkXO
	 8PZ6mRzeAsWvsmw28115TZ7xeSpopOMWpk7oeOplbh86IxMvN/ghp9cNfKsSPTCmBc
	 mXRQfLDEE2MuQMVgFjBnnhXV73SSkiiDGZVgS11RObI+mWazwDdKl7A3X3fWevnVia
	 ANyxcHM/+1+Dw==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 11/21 for v7.5] vfs lookup
Date: Fri, 18 Dec 2026 18:18:55 +0100
Message-ID: <20261218-vfs-7.5-rc1.lookup-c86d7bb453e7@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=24730; i=brauner@kernel.org; h=from:subject:message-id; bh=0xVMqRGoD/uAaVZi4Xgg7VeDuaNv+CpcUXWh39sHdPw=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWscKzT2/r2Fah8hfQ0sr1X12zwyGQySPUsDQ qQcZNM9DDaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrHAAKCRCOsFbVPuyx LQZUEACZ8lxNSrThFi1AnQmPYc3ueuvhJP2gzpQhWDDX62otox0MM2fmVljVu+N13yjDerV7vs/ L1mTFOO362gsm+4qlt1HcYyvfjtz85nNFt7F6P5blJ6Otbq9v+esJX2j2BXACT0HBjaPujPqmxl +rFZ/ZkATwBj4sTvj6DMtEPAH7JJLJ4tUrmnF9QHX4njO7sdpj++WXvSRqS/GfCjLKEzw7OSdJb 1Z1HZugfcMf8PM2reRtU3wAuEeCOMZtvs7evRWKFqOtch1mBYxoprIby53G2UFC7XEWdJYl+Gd2 IgstagCeSHoqgKNnWNKLdg1KiJ39fX6+0NkwUsTvIN9ZYxR9UYcDyJmL8hZ+RtLMgHPk/QIhlWG D46P/Nrs/6Cc5vd+iENNLEUFNtMY5oesdxYhkYsm/NDJ7cZB3Y1AJMjOQziE5WGmK2gb2TGhDBq VWBb8mApw8NllSYDxo/UrvA5H4yo/VrGcucE7UZk/1BVDkD0sMlZuUh/7lidtx6GO08BVCEO/8E D2jNaL386AwcfO2vlSzt+L7/mJcqAVL8Y2+BPGKHZwt80w4Nw6Ljw8JYmxMiC/M2RO/FUzl9QVP mCkURfBeTrk1NVuRLJj656Or10OoJyTSUL5oiE7bgEaF5WwFRG5LZugZcRtSE/XLmId8BtqsLv8 omva3VAT3
 1FFipQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the lookup and dcache work for this cycle. Note that the
work to refuse files on pseudo filesystems as backing files is in here
as well because it builds on the d_real() changes:

- Refuse files on pseudo filesystems as backing files

  Add SB_I_PSEUDO so a filesystem can state that its regular files are
  kernel interfaces and must not be used to store data. Loop, zloop, the
  nvme target's file backend, the scsi target's fileio backend, fuse
  passthrough, the usb mass storage gadget, erofs file-backed mounts and
  acct(2) now refuse such files.

  Currently, loop happily takes any regular file that implements
  ->read_iter() as a backing file and any file that also implements
  ->write_iter() as a writable one. That includes files on procfs, sysfs
  and all the other pseudo filesystems. For example, /proc/kcore
  attaches read-only as a loop device the size of the kernel's virtual
  address space (64 PiB with 5-level paging) and sysfs attributes attach
  read-write as 4096 byte loop devices.

  That's not just nonsensical. It can be abused. Loop calls
  ->read_iter() and ->write_iter() of the backing file directly from its
  worker which runs with kernel credentials. But pseudo files enforce
  part of their access rules at read and write time against the caller
  and a lot of sysfs ->show() and ->store() methods call capable().
  Setting up a loop device doesn't require any capabilities though, only
  access to the device nodes. So a caller with access to a loop device
  skips all of these capable() checks.

  For example, on v7.4-rc1 uid 0 without any capabilities can't kill a
  process of uid 1000 and can't poison its memory either:

    $ grep CapEff /proc/self/status
    CapEff: 0000000000000000
    $ kill -9 327
    bash: kill: (327) - Operation not permitted
    $ echo 0x220689000 > /sys/devices/system/memory/hard_offline_page
    bash: echo: write error: Operation not permitted

  But put hard_offline_page behind a loop device, write a block
  containing 0x220689000 to the loop device and the loop worker happily
  does it:

    Memory failure: 0x220689: recovery action for dirty LRU page: Recovered
    MCE: Killing victim:327 due to hardware memory corruption fault at 7f468e972000

  The same goes for /sys/kernel/reboot/mode, the rfkill, md and scsi
  disk attributes and the dmi-sysfs attributes. And an unprivileged
  container that was handed a loop device can change gro_flush_timeout
  of its own network devices which usually requires CAP_NET_ADMIN in the
  initial user namespace.

  zloop, the nvme target, the scsi target, fuse passthrough and the usb
  mass storage gadget have the same problem. erofs and acct(2) take such
  files as well but they read and write them with the caller's
  credentials so it's just pointless there.

  The new file_check_backing() helper does all the checks in one place.
  It only accepts regular files and, if the caller asks for it, block
  devices. It refuses files on pseudo filesystems and checks that the
  file is open for what the caller is going to do with it and that it
  implements the ->read_iter() and ->write_iter() methods it needs. For
  files on overlayfs we look at the inode that actually provides the
  data so stacking overlayfs on top of sysfs doesn't get around it.

  zloop, the nvme target and the scsi target also took character devices
  and FIFOs so far. They don't anymore.

  All pseudo filesystems now use a common initialization helper
  fc_init_pseudo() which raises SB_I_PSEUDO, SB_I_NOEXEC and SB_I_NODEV.
  init_pseudo() uses it for the internal pseudo filesystems, all
  mountable pseudo filesystems call it from their ->init_fs_context()
  and kernfs calls it from kernfs_get_tree().

  Some pseudo filesystems raised SB_I_NOEXEC and SB_I_NODEV already,
  most didn't. I went through all of them and none of them needs to
  execute anything. The files that can be mapped map data and the
  tracing ring buffer refuses VM_EXEC anyway. devpts, binderfs,
  selinuxfs and securityfs clear SB_I_NODEV again as they need device
  nodes. systemd mounts most of these filesystems with noexec and nodev
  already.

  The series starts with three independent fixes. Loop never checked
  whether its backing file is open for reading. It relied on
  vfs_iter_read() refusing such files but direct I/O never went through
  vfs_iter_read() and since v6.15 buffered I/O doesn't either. IOW, a
  caller with access to a loop device can read files it could only open
  for writing. And the nvme target and the scsi target called
  ->read_iter() and ->write_iter() of the backing file without checking
  that they exist.

- Restrict pseudo filesystems as overlayfs layers

  We now refuse pseudo filesystems as upper layer. None of them actually
  work as one. Most of them fail to create the work directory and the
  mount falls back to read-only, others fail the mount later. Setups
  that used to fall back to a read-only mount now fail to mount.

  Pseudo filesystems are only allowed as lower layers in legacy setups
  where offline changes to the lower layers are allowed, i.e., not
  together with metacopy, index, redirect_dir=on, xino=on or data-only
  layers. The contents of pseudo filesystems aren't stable so they can't
  be expected to behave like stable lower layers. Data-only layers on
  pseudo filesystems are refused as well and data-only layers now also
  count as a feature that doesn't allow offline changes to the lower
  layers.

- Refuse pseudo filesystems as the source of an ecryptfs mount.

- Allow d_real() to fail

  We now allow d_real() to fail for D_REAL_DATA. There are two new
  helpers d_real_data_inode() and d_real_metadata_inode() that return an
  error pointer and all callers are switched over to them and handle the
  error. uprobes fail when they're created, IMA checks the file again as
  it can't tell whether the data changed, IPE treats the file as if it
  had no dm-verity or fs-verity state and the bpf_real_data_inode()
  kfunc returns NULL. We also remove d_real_inode() so nobody can ignore
  the error again.

  overlayfs looks up the data of a metacopy file in a data-only layer
  lazily and validates its verity digest when it's first needed. Both
  can fail but d_real() had no way to report it. Instead, ovl_d_real()
  would WARN() and hand back the overlayfs dentry and every caller
  silently worked with an inode that doesn't provide the data.

  uprobes got created just fine and failed later with a bogus -EIO and
  every new uprobe triggered the WARN() again. With panic_on_warn that's
  a panic. IMA skipped detecting changes to the backing file and handed
  out a cached result and IPE checked its policy against an inode that
  has none of the dm-verity or fs-verity properties of the real file.

  The first patch only drops the WARN() and should be backported to
  v6.5 and later.

  I ran into this with the pseudo filesystem work where
  file_check_backing() has to look at the file that provides the data
  of O_PATH files registered for fuse passthrough. With this it can just
  return the error.

- Fix the easy bits of the negative dentry problem

  This is work from Neil that addresses two reported problems with a
  large number of negative dentries:

  (1) Every child holds a reference to its parent through ->d_parent.
      The reference count of a parent can thus overflow if it has a huge
      number of (negative) children. Now we only count a single
      reference on the parent for all of its children as long as
      ->d_children isn't empty.

  (2) Walking the ->d_children list can take arbitrarily long and
      trigger softlockups. The new d_for_each_positive_child() iterator
      only reports positive children and drops the lock and calls
      cond_resched() as needed. It places an on-stack cursor dentry to
      keep its place while doing that. fsnotify is switched over to it
      and doesn't walk the children with i_lock or the mark spinlock
      held anymore.

  This doesn't try to reduce the number of negative dentries. It only
  addresses specific problems they cause.

- Prepare cifs for the directory locking changes

  cifs now uses d_alloc_trylock() in the places where it ended up
  calling d_alloc_parallel() with the directory locked. It also doesn't
  unhash the dentry anymore to block new opens of the target of an
  unlink or rename. Instead, it sets DCACHE_PRIVATE on the dentry and
  ->d_revalidate() blocks until the unlink or rename is done similar to
  what NFS does.

  This is preparation for Neil's directory locking work. He wants to
  lift d_alloc_parallel() above i_rwsem so it runs without the directory
  locked. Consequently it can't be called with the directory locked
  anymore. And a dentry must not be dropped while an operation is
  ongoing as d_alloc_parallel() could then create a second dentry with
  the same name.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

[1]: https://lore.kernel.org/linux-next/awBbd8nN6VxxArGV@sirena.org.uk
     https://lore.kernel.org/linux-next/aw2P55vpAJtWiLEB@sirena.org.uk

This conflicts with mainline. Both take the same s_iflags bit.

It also conflicts with the vfs-7.5-rc1.directory tag in three files. The
directory tag is merged before this one:

diff --cc include/linux/fs/super_types.h
--- a/include/linux/fs/super_types.h
+++ b/include/linux/fs/super_types.h
@@@ -359,7 -359,6 +359,8 @@@ struct super_block
  #define SB_I_NOIDMAP	0x00002000	/* No idmapped mounts on this superblock */
  #define SB_I_ALLOW_HSM	0x00004000	/* Allow HSM events on this superblock */
  #define SB_I_NO_DATA_INTEGRITY	0x00008000 /* fs cannot guarantee data persistence on sync */
 -#define SB_I_PSEUDO	0x00010000	/* regular files are kernel interfaces, not storage */
 +#define SB_I_MULTIROOT	0x00010000	/* Multiple roots to the dentry tree */
 +#define SB_I_NO_ATOMIC_MKDIR	0x00020000 /* no O_CREAT|O_DIRECTORY on this fs */
++#define SB_I_PSEUDO	0x00040000	/* regular files are kernel interfaces, not storage */

  #endif /* _LINUX_FS_SUPER_TYPES_H */
diff --cc tools/testing/selftests/filesystems/Makefile
--- a/tools/testing/selftests/filesystems/Makefile
+++ b/tools/testing/selftests/filesystems/Makefile
@@@ -1,8 -1,8 +1,8 @@@
  # SPDX-License-Identifier: GPL-2.0

  CFLAGS += $(KHDR_INCLUDES)
 -TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test
 +TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test open_o_creat_o_dir
- TEST_GEN_PROGS += idmapped_tmpfile
+ TEST_GEN_PROGS += idmapped_tmpfile pseudo_backing_test
  TEST_GEN_PROGS_EXTENDED := dnotify_test

  include ../lib.mk

Merge conflicts with other trees
================================

[1]: https://lore.kernel.org/linux-next/ax_xuQWM6Wetgrqw@sirena.org.uk
     https://lore.kernel.org/linux-next/20261214180127.1845910-1-sashal@kernel.org

This conflicts with the erofs tree in fs/erofs/super.c between commit
69c0ecb8d3d9b ("erofs: open extra devices when parsing mount options")
from the erofs tree and commit 8a424a87b31fd ("erofs: refuse files on
pseudo filesystems as backing files") from this tree. The erofs tree
keeps the file of an extra device in the erofs_device_info and
erofs_release_device_info() puts it. So it drops the fput() calls in the
error paths of erofs_init_device(). This tree only changes the condition
of the branch that refuses the file and the fput() below it is just
context. That fput() has to go as well, otherwise a refused extra device
is put twice. The resolution in next-20261214 still had it:

diff --cc fs/erofs/super.c
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@@ -145,30 -145,37 +145,30 @@@ static int erofs_init_device(struct ero
  	if (IS_ERR(dis))
  		return PTR_ERR(dis);

 -	if (!sbi->devs->flatdev && !dif->path) {
 -		if (!dis->tag[0]) {
 -			erofs_err(sb, "empty device tag @ pos %llu", *pos);
 -			return -EINVAL;
 -		}
 -		dif->path = kmemdup_nul(dis->tag, sizeof(dis->tag), GFP_KERNEL);
 -		if (!dif->path)
 -			return -ENOMEM;
 -	}
 -
  	if (!sbi->devs->flatdev) {
 -		file = erofs_is_fileio_mode(sbi) ?
 -				filp_open(dif->path, O_RDONLY | O_LARGEFILE, 0) :
 -				fs_bdev_file_open_by_path(dif->path,
 -						BLK_OPEN_READ, sb->s_type, sb);
 -		if (IS_ERR(file)) {
 -			if (file == ERR_PTR(-ENOTBLK))
 -				return -EINVAL;
 -			return PTR_ERR(file);
 -		}
 -
  		if (!erofs_is_fileio_mode(sbi)) {
 -			dif->dax_dev = fs_dax_get_by_bdev(file_bdev(file),
 +			struct block_device *bdev;
 +
 +			if (!S_ISBLK(file_inode(file)->i_mode))
 +				return -EINVAL;
 +			bdev = file_bdev(file);
 +			file = fs_bdev_file_open_by_dev(bdev->bd_dev,
 +						BLK_OPEN_READ, sb->s_type, sb);
 +			if (IS_ERR(file))
 +				return PTR_ERR(file);
 +			if (file_bdev(file) != bdev) {
 +				fs_bdev_file_release(file, sb);
 +				return -ENXIO;
 +			}
 +			fput(dif->file);
 +			dif->file = file;
 +			dif->dax_dev = fs_dax_get_by_bdev(bdev,
  					&dif->dax_part_off, NULL, NULL);
- 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
+ 		} else if (file_check_backing(file, FMODE_READ, 0)) {
 -			fput(file);
  			return -EINVAL;
  		} else if (erofs_is_stacked_file(file)) {
 -			erofs_err(sb, "%s: file-backed devices cannot be on stacked fses",
 -				  dif->path);
 -			fput(file);
 +			erofs_err(sb, "%pD: file-backed devices cannot be on stacked fses",
 +				  file);
  			return -EINVAL;
  		}
  		if (!dif->dax_dev && test_opt(&sbi->opt, DAX_ALWAYS)) {

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.lookup

for you to fetch changes up to c12cdbbd335a9522dd4956f766dfe66d152ba652:

  Merge patch series "Fix easy bits of the negative dentry problem" (2026-12-14 13:49:10 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.lookup

Please consider pulling these changes from the signed vfs-7.5-rc1.lookup tag.

Thanks!
Christian

----------------------------------------------------------------
Alexander Mikhalitsyn (1):
      ecryptfs: refuse pseudo filesystems as a source

Amir Goldstein (7):
      ovl: do not change redirect_dir=follow to on in a non-upper mount
      ovl: do not allow offline lower changes with data-only layers
      ovl: refuse pseudo filesystem as upper layer
      ovl: refuse pseudo lower layers unless offline lower changes are allowed
      selftests/ovl: test pseudo filesystem upper and lower layers
      selftests/ovl: use legacy setups for pseudo lower layer tests
      fsnotify: update children flags only when parent starts watching children

Christian Brauner (63):
      Merge patch series "smb/client: prepare for locking changes."
      ovl: don't warn when the lazy lowerdata lookup fails in ovl_d_real()
      fs: add d_real_data_inode() and d_real_metadata_inode()
      tracing/uprobes: handle errors from resolving the real inode
      bpf: handle errors from resolving the real inode in uprobe_multi
      selftests/bpf: handle d_real_data_inode() errors in bpf_testmod
      ima: handle errors from resolving the real inode
      ima,evm: use d_real_metadata_inode()
      ipe: handle errors from resolving the real inode
      bpf: return NULL from bpf_real_data_inode() on errors
      ovl: return the error from the lazy lowerdata lookup in ovl_d_real()
      fs: remove d_real_inode()
      selftests/ftrace: add uprobe tests on overlayfs
      selftests/bpf: add uprobe_multi test on overlayfs without data
      Merge patch series "fs: let d_real() fail"
      loop: refuse backing files that aren't open for reading
      nvmet: check that the file backend supports ->{read,write}_iter
      target: fileio: check that the backing file supports ->{read,write}_iter
      fs: add SB_I_PSEUDO
      kernfs: use fc_init_pseudo()
      proc: use fc_init_pseudo()
      binfmt_misc: use fc_init_pseudo()
      mqueue: use fc_init_pseudo()
      bpf: use fc_init_pseudo() for bpffs
      nullfs: use fc_init_pseudo()
      failfs: use fc_init_pseudo()
      rust_binderfs: use fc_init_pseudo()
      devpts: use fc_init_pseudo()
      debugfs: use fc_init_pseudo()
      tracefs: use fc_init_pseudo()
      configfs: use fc_init_pseudo()
      securityfs: use fc_init_pseudo()
      selinux: use fc_init_pseudo() for selinuxfs
      smack: use fc_init_pseudo() for smackfs
      apparmor: use fc_init_pseudo() for apparmorfs
      nfsd: use fc_init_pseudo()
      sunrpc: use fc_init_pseudo() for rpc_pipefs
      fuse: use fc_init_pseudo() for fusectl
      efivarfs: use fc_init_pseudo()
      pstore: use fc_init_pseudo()
      xenfs: use fc_init_pseudo()
      openpromfs: use fc_init_pseudo()
      ocfs2: use fc_init_pseudo() for dlmfs
      s390/hypfs: use fc_init_pseudo()
      powerpc/spufs: use fc_init_pseudo()
      usb: gadget: f_fs: use fc_init_pseudo()
      usb: gadget: gadgetfs: use fc_init_pseudo()
      ovl: refuse data-only layers on pseudo filesystems
      selftests/ovl: test data-only layers on pseudo filesystems
      fs: add file_check_backing()
      loop: refuse files on pseudo filesystems as backing files
      zloop: refuse zone files on pseudo filesystems
      nvmet: refuse files on pseudo filesystems as namespace backing files
      target: fileio: refuse files on pseudo filesystems as backing files
      fuse: refuse files on pseudo filesystems as passthrough backing files
      usb: gadget: f_mass_storage: refuse files on pseudo filesystems
      erofs: refuse files on pseudo filesystems as backing files
      acct: refuse files on pseudo filesystems
      selftests/filesystems: add backing file tests for pseudo files
      Merge patch series "fs: don't use pseudo filesystem files as storage"
      Merge patch series "ovl: restrict pseudo filesystems as overlayfs layers"
      Merge patch "ecryptfs: refuse pseudo filesystems as a source"
      Merge patch series "Fix easy bits of the negative dentry problem"

Guilherme Pinto Barros (1):
      selftests/filesystems: expect EIO for missing overlayfs lowerdata

Ihor Solodrai (1):
      selftests/bpf: Match overlayfs open error in uprobe_multi_test

NeilBrown (7):
      smb/client: don't unhash and rehash to prevent new opens.
      smb/client: use d_alloc_trylock in cifs_silly_fullpath()
      smb/client: Use d_alloc_trylock() in cifs_prime_dcache()
      VFS: don't count references through ->d_parent
      fsnotify: don't hold i_lock while walking d_children in fsnotify_set_children_dentry_flags()
      VFS: add d_for_each_positive_child family of iterators
      fsnotify: use d_for_each_positive_child()

 Documentation/filesystems/overlayfs.rst            |   7 +-
 Documentation/filesystems/porting.rst              |  31 +
 Documentation/filesystems/vfs.rst                  |   7 +
 arch/powerpc/platforms/cell/spufs/inode.c          |   2 +
 arch/s390/hypfs/inode.c                            |   2 +
 drivers/android/binder/rust_binderfs.c             |   3 +-
 drivers/block/loop.c                               |  14 +-
 drivers/block/zloop.c                              |   5 +-
 drivers/nvme/target/io-cmd-file.c                  |   4 +
 drivers/target/target_core_file.c                  |  14 +
 drivers/usb/gadget/function/f_fs.c                 |   2 +
 drivers/usb/gadget/function/storage_common.c       |  11 +-
 drivers/usb/gadget/legacy/inode.c                  |   2 +
 drivers/xen/xenfs/super.c                          |   2 +
 fs/autofs/expire.c                                 |  43 +-
 fs/binfmt_misc.c                                   |   5 +-
 fs/bpf_fs_kfuncs.c                                 |  13 +-
 fs/configfs/mount.c                                |   2 +
 fs/dcache.c                                        | 210 +++--
 fs/debugfs/inode.c                                 |   2 +
 fs/devpts/inode.c                                  |   2 +
 fs/ecryptfs/main.c                                 |   6 +
 fs/efivarfs/super.c                                |   2 +
 fs/erofs/super.c                                   |   5 +-
 fs/failfs.c                                        |   3 +-
 fs/fuse/backing.c                                  |   4 +
 fs/fuse/control.c                                  |   2 +
 fs/fuse/passthrough.c                              |   7 +
 fs/internal.h                                      |   2 +
 fs/kernfs/mount.c                                  |   4 +-
 fs/libfs.c                                         |  16 +-
 fs/nfsd/nfsctl.c                                   |   2 +
 fs/notify/dnotify/dnotify.c                        |   6 +
 fs/notify/fanotify/fanotify_user.c                 |   4 +-
 fs/notify/fsnotify.c                               |  34 +-
 fs/notify/inotify/inotify_user.c                   |   2 +-
 fs/notify/mark.c                                   |  86 +-
 fs/nullfs.c                                        |   3 +-
 fs/ocfs2/dlmfs/dlmfs.c                             |   2 +
 fs/openpromfs/inode.c                              |   2 +
 fs/overlayfs/overlayfs.h                           |   4 +-
 fs/overlayfs/params.c                              |  19 +-
 fs/overlayfs/super.c                               |  30 +-
 fs/proc/root.c                                     |   4 +-
 fs/pstore/inode.c                                  |   2 +
 fs/read_write.c                                    |  53 ++
 fs/smb/client/dir.c                                |  32 +-
 fs/smb/client/inode.c                              |  68 +-
 fs/smb/client/readdir.c                            |  50 +-
 fs/tracefs/inode.c                                 |   2 +
 include/linux/dcache.h                             | 106 ++-
 include/linux/fs.h                                 |   2 +
 include/linux/fs/super_types.h                     |   1 +
 include/linux/fsnotify_backend.h                   |  10 +-
 include/linux/list.h                               |  30 +
 include/linux/pseudo_fs.h                          |  12 +
 ipc/mqueue.c                                       |   3 +-
 kernel/acct.c                                      |   6 +-
 kernel/bpf/inode.c                                 |   4 +-
 kernel/trace/bpf_trace.c                           |   9 +-
 kernel/trace/trace_probe.h                         |   1 +
 kernel/trace/trace_uprobe.c                        |  57 +-
 net/sunrpc/rpc_pipe.c                              |   2 +
 security/apparmor/apparmorfs.c                     |   2 +
 security/inode.c                                   |   4 +
 security/integrity/evm/evm_crypto.c                |   5 +-
 security/integrity/evm/evm_main.c                  |   9 +-
 security/integrity/ima/ima_api.c                   |  17 +-
 security/integrity/ima/ima_main.c                  |  14 +-
 security/ipe/eval.c                                |  13 +-
 security/selinux/selinuxfs.c                       |   5 +
 security/smack/smackfs.c                           |   2 +
 .../selftests/bpf/prog_tests/uprobe_multi_test.c   | 156 ++++
 .../testing/selftests/bpf/test_kmods/bpf_testmod.c |  11 +-
 tools/testing/selftests/filesystems/.gitignore     |   1 +
 tools/testing/selftests/filesystems/Makefile       |   2 +-
 tools/testing/selftests/filesystems/config         |  16 +
 .../selftests/filesystems/overlayfs/.gitignore     |   1 +
 .../selftests/filesystems/overlayfs/Makefile       |   1 +
 .../filesystems/overlayfs/automount_in_layer.c     |   6 +-
 .../filesystems/overlayfs/pseudo_datadir.c         | 228 +++++
 .../selftests/filesystems/pseudo_backing_test.c    | 936 +++++++++++++++++++++
 tools/testing/selftests/ftrace/config              |   3 +
 .../test.d/dynevent/add_remove_uprobe_overlayfs.tc |  96 +++
 84 files changed, 2314 insertions(+), 296 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/pseudo_datadir.c
 create mode 100644 tools/testing/selftests/filesystems/pseudo_backing_test.c
 create mode 100644 tools/testing/selftests/ftrace/test.d/dynevent/add_remove_uprobe_overlayfs.tc
