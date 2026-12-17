Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471152;
	b=btX/YKugCu2Zt05tcA9ZVF+Zqaj4po6OTcaHiph3wQZTLrOC3ccfeJNkCUAmMhrJn/xQ
	 ZHkTQTp3oXNUpkHKaNZ169ZfeWs8PR620zEpoYlxySGHKTF0y3V7PPWUMNwAAFpncFXMK
	 s3TJOj6Yitf8Emcefp/S1pj5r/z7FVnrQxagfl0pVs4DHxweFEoU4SgB4j/Bmzt/IwWyI
	 MQDUsfO2HLsf+7TJcS02edAI/HCtWFx+IOaI3ItX4G9m8VwcwbhdArIoUYEv11ObCzHHr
	 4ol5y+OWePvssojop812Ek8QZnQhlLs3ULkiqyTHg5/aMCikRBUDr9TLjPk+CzNVVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=AZQeazXUFCBHkZfEUxbsj4XVTiQs2103iuCaTOXtvGc=;
	b=O16bj/GgjYGisEtyuL+JDyXnL7doyx3gCLSaADAUDthgvKPXZ4BcGjlcEXA0BKIPN5YF
	 RXIBLK9IBV4WbYA9jpuAO8nqVhv9JOCh1Y6EZ+8U+zMSdwgKNqAu6QZDtD9HgmYuVaCvn
	 EOZUknL+P/IHhcgd6Nc/sU+XapQXSretWXBAWwYpQtYpTRM1khGYXNaDaZq6VSX8ipans
	 w3Ipapwll1qyvcTo0aj9nNu6yKw2pe3JIFKm4vm+qZsBcihc16aW9lt+MhZ6ANjR2s8Rh
	 hTSQs76TbMaQKteZvoeH+mHKg3yP6mPGaALX8BHoojseIhjWJ9ObYTDR4U5cbgTBuAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=my91lUoA;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC17606A338
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 01:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC17606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=my91lUoA
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4e2fcc300so1657987b3.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 17:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797471151; x=1798075951; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AZQeazXUFCBHkZfEUxbsj4XVTiQs2103iuCaTOXtvGc=;
        b=my91lUoAWGk/C7IeXtLZwlZuWR0ChrQ+1Pvt6/D/D/Q7AV/2ebbIC+Wtj5Wy5nY39o
         O03pKz7SwEecKQGfOTqgVauxDoz3isRv1n7438WbPVGWbeB1Yl8HSAcqox4WJiSAPEoe
         4h9ZLy9OisB28IDjCaVLRwOuanx5XQCAT/KNWgkuou7QtycGRd1Jrge7jGA/zNpoYlw8
         Q8s37rJH+2/jr626des1umVoF0WDLXtN8PSrjhhNz8IzMl+6ufI+MLRdOtfwqf9yQblP
         JzcJbFC2eE8K/nRKDFGCG3puy4ItmP/OgIHCHKgZZHNEOZOYI8FwiB0ZSQhhnezGOu4A
         RpTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471151; x=1798075951;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZQeazXUFCBHkZfEUxbsj4XVTiQs2103iuCaTOXtvGc=;
        b=Ugbiwaana4AaZE1LVgqoFXhMtQXX2lagrjGcvz9B1bC5+KciqbIBu1WvoJhdzjPDuu
         SpMKNbStSO23j4qRVNuAqcW3bXiiJUvE2/v4j+tOpgTGDD9DdHsClvh/ivjxykrIDtA2
         hDj8tUtoD7hk4JILAVFt9QWgR4+5ptEA0+JlQ28JtIA3XEiM/sZM0ySrMQF3HhFBvmAX
         lhngfPRC7dAV18gQWrgRtVXDOlWXyN7hNRnSaRkCLIP0TtnhrQGmFQQtLKx308n49kE8
         6ZChqqnf065j0PqefNUWawNhETRdknovHGg9TBS2XoEbAahyAVnwAjQE+2yq5HGtkb+Z
         md1A==
X-Gm-Message-State: AB4q+uFKNorBBDPuHbpXIJ0sMXIzDA7TVy6nXgYKiNu8v+UehGzpbCnG
	CiS+h05ueWowzZPVbXnQoVs2zLx3p66P+/m1UxGOwaGlm9EoBnp9nneM/YBGwZP+PkQ=
X-Gm-Gg: AZFdTZeeNPIoIhosgcXv3kBZGK9PYixCNYrhqf+wmqTHiYPy2Qo3fzGP7yHC6CPeqCR
	Udf4JPJS4nn0oTwMd3jlAHlyXXTYiwHkh9KPklbiMkXzoLze/MlkCc+NbTLaL/pOJQhudBloaEj
	dVV2gs7xq6wVcbgb5IiDzPSbapwdX3PWb1TcW1jmUY6okGU0Ym3QvlqFcAwVYIk/4RU5eI2HYC0
	YewABV++voQzpBPfxqva7lT+I0p2kgXqqtQC9cOZQwB4EzNQtQVx0Pb2OSpZwWhmJI/E587BHnl
	YUk4jQ0aEYMDHOm+/fGTn/a7YCGReyMErLGoWSOZP0NmReTnikz8zM9zX8kllU3ws/Y+m5inRRb
	ynu+codAbCT2oai0hUbvjqgPyB1zCEN1ey9LS0na1j1U4vEgjoewLP786esEUUzcP4SlYLqCb9n
	S0ADW84UFGLlrZ6p2hUAfjf+IzL9Bd5Vg9rfuKKcNelzD3edZVmeTK8snIpHFgTt1UE6juSy+Ao
	vkb0kwyj8yArorT3tuT+I/zLyN33k2opNBG3oj5zTWixnA0bvU5NOokMHcrSll7ISo0uTjvKWle
	m4heKyW+e8Z+ibkd5vmXJRQ0U04K4VXF6gCD4qh5eamNy3cOWKPd8LgdUGV2IUDrucXU6zj3XaH
	O4rOeDHaKtApsKwvikoelJXXcAo3uFuE3FoK5I7pyYBsnNLRLFCo1/RG2CbkktVImviYGqnDyRa
	FjEnqYkXDwaCRsmhgzb6yd6iD4uhDG8s5PX5uhHqT1
X-Received: by 2002:a05:690c:a417:20b0:8b4:a39e:484a with SMTP id 00721157ae682-8b7d88d6530mr293187b3.3.1797471150600;
        Wed, 16 Dec 2026 17:32:30 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bb6a:76a6:480f:5b93? ([2600:1700:6476:1430:bb6a:76a6:480f:5b93])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8462fd7sm32771677b3.27.2026.12.16.17.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:32:29 -0800 (PST)
Message-ID: <d32e6e6cf81f5d45f6e8d825f0b3f9e5cbf0077c.camel@dubeyko.com>
Subject: [GIT PULL] hfs/hfsplus changes for 7.5-rc1
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: torvalds@linux-foundation.org
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	glaubitz@physik.fu-berlin.de, frank.li@vivo.com, vdubeyko@coreweave.com, 
	ozgunkultekin@gmail.com, kyuwon.cho@skku.edu, thdwjdgkr123@gmail.com, 
	mar@talkjune.com, guvenlik@noroxi.com, yangguikun19@qq.com,
 kartikey406@gmail.com, 	750592120@qq.com, hengyul@cs.unc.edu,
 maurycy@maurycy.com
Date: Wed, 16 Dec 2026 17:32:27 -0800
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello Linus,

This pull request contains fixes of syzbot and fuzzing reported
issues in HFS/HFS+, fixes of xfstests failures, more strict
validation of on-disk metadata of crafted images, and support of
timestamps after February 2040 in both file systems.

Ozgun Kultekin, Kyuwon Cho and Viacheslav Dubeyko have reworked
the logic of reading keys in HFS/HFS+ b-tree code.

Kyuwon Cho has fixed the slab-out-of-bounds read in hfs_strcmp().
The HFS catalog key comparison trusted the embedded Pascal string
lengths. Now, these lengths are clamped by the HFS_NAMELEN limit
and the corruption is reported.

Song Jeonghak has fixed the syzbot reported issue: HFS and HFS+
force a volume read-only when they find a corrupted b-tree map at
mount time, but "mount -o remount,rw" undid it. As a result, the
following modification of the volume hit the BUG() in HFS case.
Now, the corrupted volume stays read-only on remount.

Mar Dominguez has fixed the issue of HFS b-tree node size
validation. HFS b-tree nodes are always 512 bytes, but
hfs_btree_open() accepted any power of two node size. On a crafted
image with nodes larger than PAGE_SIZE, the node modification
methods could write up to 28 KiB beyond the page. Now, any node
size other than 512 bytes is rejected. Also, Mar Dominguez has added
KUnit tests for 512-byte b-tree node operations.

Mahmut Emin Kurhan has fixed the B-tree node leak on the
hfs_btree_open() error path in HFS and HFS+: the errored head node
stayed in tree->node_hash and it was never freed.

Yangguikun has fixed the issue of HFS B-tree inodes that were left
with i_mode =3D=3D 0. A crafted catalog record with CNID 3 or 4 could
return one of these inodes through hfs_iget() and trigger
VFS_BUG_ON_INODE() in may_open(). Now, B-tree inodes are initialized
before publishing them, and catalog CNIDs and record types are
validated before the inode cache lookup. Also, hfs_iget() returns
ERR_PTR() so that the callers can distinguish corruption (-EIO) from
allocation failure (-ENOMEM).

Deepanshu Kartikey has fixed the HFS+ issue of the hidden directory
that was not created on remount read-write if the volume was
mounted read-only. Also, the transition read-write -> read-only now
marks the volume header as cleanly unmounted.

Lei Qiu has fixed the validation of uid and gid mount options in
HFS/HFS+. After conversion to the new mount API, invalid ID
4294967295 was accepted and IDs supplied through fsconfig() in a
non-initial user namespace were not translated.

Hengyu Liang has fixed the HFS issue of extending a file by setattr:
ftruncate() could return zero while the file remained not extended.
Now, EFBIG or ENOSPC is reported. Also, the HFS+ listxattr() now
preserves osx.com.apple.FinderInfo in the list of extended
attributes. Maurycy Pawlowski-Wieronski has fixed the HFS+
listxattr() that dropped the last character of every osx. name.

Viacheslav Dubeyko has fixed several issues:
- The mount of crafted images could loop forever (and mount(2)
  could not be killed) if an HFS wrapper or an Apple partition map
  had zero start value.
- syzbot reported a lockdep "possible recursive locking" warning on
  extents_lock in HFS+. It was fixed by rejecting special files larger
  than their allocation at mount time.
- s_maxbytes is set from the volume capacity, so the VFS returns
  EFBIG instead of the long zero-filling that ends with ENOSPC.
- Preallocated blocks are released on truncate, because the deleted
  file could leave its blocks marked as used in the bitmap.
- inode_lock is not taken in fsync anymore.
- HFS+ takes the bitmap page lock for allocate/free operations.
- The hidden directory name in HFS+ is independent from the nls of
  the mount (with nls=3Dcp437, the hidden directory was created with
  garbled name).
- HFS+ holds vh_mutex while deleting an unlinked file on last close,
  because the race corrupted the volume file count.
- cgroup writeback support has been enabled for HFS/HFS+
  (xfstests generic/563).
- The fixes of HFS+ b-tree logic have been ported to HFS (logic of
  alloc/free b-tree node, orphaned b-tree node in hfs_bnode_split()
  (xfstests generic/013), and race conditions on tree_lock).

The following changes since commit
6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/vdubeyko/hfs.git
tags/hfs-v7.5-tag1

for you to fetch changes up to
2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83:

  hfsplus: return the error of inserting a new extent record (2026-12-
16 13:00:03 -0800)

----------------------------------------------------------------
hfs/hfsplus updates for v7.5

- hfsplus: return the error of inserting a new extent record
- hfsplus: validate attribute key name length on every read path
- hfsplus: check the parent lookup after a node split
- hfs: stop when hfs_bnode_read_key() finds an invalid key
- hfs/hfsplus: name the node descriptor size and the first record
offset
- hfs: pass the key buffer size to hfs_bnode_read_key()
- hfsplus: pass the key buffer size to hfs_bnode_read_key()
- hfs: keep a corrupted volume read-only on remount
- hfsplus: keep a corrupted volume read-only on remount
- hfsplus: enable cgroup writeback support
- hfs: enable cgroup writeback support
- hfsplus: hold vh_mutex while deleting an unlinked file on last close
- hfs: clamp catalog key name lengths during comparison
- hfs: add KUnit tests for 512-byte b-tree node operations
- hfs: reject b-tree node sizes other than 512 bytes
- hfs: stop at the first matching entry of the old partition map
- hfs: validate the partition map entry before following it
- hfs: look for the MDB in the order of the on-disk layout
- hfsplus: validate the partition map entry before following it
- hfsplus: validate the HFS wrapper before following it
- hfsplus: look for the volume header in the order of the on-disk
layout
- hfs: add KUnit tests for date/time conversion
- hfs: store timestamps after February 2040 in spare catalog fields
- hfs: fix timestamp wrapped issue
- hfsplus: add KUnit tests for date/time conversion
- hfsplus: store timestamps after February 2040 in xattrs
- hfsplus: fix timestamp wrapped issue
- hfsplus: name the constants of the allocation bitmap check
- hfsplus: reject an allocation bitmap that does not cover the volume
- hfsplus: give the special files their own extents_lock lockdep class
- hfsplus: map the allocation file without the extents B-tree
- hfsplus: reject special files larger than their allocation at mount
- hfs/hfsplus: validate uid and gid mount options
- hfs: don't take inode_lock in hfs_file_fsync()
- hfsplus: don't take inode_lock in hfsplus_file_fsync()
- hfs: release preallocated blocks in hfs_file_truncate()
- hfsplus: release preallocated blocks in hfsplus_file_truncate()
- hfsplus: take the bitmap page lock for allocate/free
- hfs/hfsplus: exchange hardcoded number of extents on named constants
- hfs: set s_maxbytes from the volume capacity
- hfsplus: set s_maxbytes from the volume capacity
- hfsplus: add KUnit check for hidden directory name
- hfsplus: make hidden directory name independent from mount's nls
- hfsplus: create hidden directory on remount read-write
- hfs: fix potential race conditions in b-tree functionality
- hfs: fix orphaned b-tree node in hfs_bnode_split()
- hfs: fix logic of alloc/free b-tree node
- hfsplus: fix truncated xattr names in listxattr()
- hfsplus: preserve FinderInfo when listing extended attributes
- hfs: report errors when extending files with setattr
- hfs: return ERR_PTR() from hfs_iget()
- hfs: initialize B-tree inodes and validate catalog CNIDs
- hfs: fix B-tree node leak on hfs_btree_open() error path
- hfsplus: fix B-tree node leak on hfs_btree_open() error path

----------------------------------------------------------------
Deepanshu Kartikey (1):
      hfsplus: create hidden directory on remount read-write

Hengyu Liang (2):
      hfs: report errors when extending files with setattr
      hfsplus: preserve FinderInfo when listing extended attributes

Kyuwon Cho (4):
      hfs: clamp catalog key name lengths during comparison
      hfsplus: check the parent lookup after a node split
      hfsplus: validate attribute key name length on every read path
      hfsplus: return the error of inserting a new extent record

Lei Qiu (1):
      hfs/hfsplus: validate uid and gid mount options

Mahmut Emin Kurhan (2):
      hfsplus: fix B-tree node leak on hfs_btree_open() error path
      hfs: fix B-tree node leak on hfs_btree_open() error path

Mar Dominguez (2):
      hfs: reject b-tree node sizes other than 512 bytes
      hfs: add KUnit tests for 512-byte b-tree node operations

Maurycy Pawlowski-Wieronski (1):
      hfsplus: fix truncated xattr names in listxattr()

Ozgun Kultekin (3):
      hfsplus: pass the key buffer size to hfs_bnode_read_key()
      hfs: pass the key buffer size to hfs_bnode_read_key()
      hfs/hfsplus: name the node descriptor size and the first record
offset

Song jeonghak (2):
      hfsplus: keep a corrupted volume read-only on remount
      hfs: keep a corrupted volume read-only on remount

Viacheslav Dubeyko (34):
      hfs: fix logic of alloc/free b-tree node
      hfs: fix orphaned b-tree node in hfs_bnode_split()
      hfs: fix potential race conditions in b-tree functionality
      hfsplus: make hidden directory name independent from mount's nls
      hfsplus: add KUnit check for hidden directory name
      hfsplus: set s_maxbytes from the volume capacity
      hfs: set s_maxbytes from the volume capacity
      hfs/hfsplus: exchange hardcoded number of extents on named
constants
      hfsplus: take the bitmap page lock for allocate/free
      hfsplus: release preallocated blocks in hfsplus_file_truncate()
      hfs: release preallocated blocks in hfs_file_truncate()
      hfsplus: don't take inode_lock in hfsplus_file_fsync()
      hfs: don't take inode_lock in hfs_file_fsync()
      hfsplus: reject special files larger than their allocation at
mount
      hfsplus: map the allocation file without the extents B-tree
      hfsplus: give the special files their own extents_lock lockdep
class
      hfsplus: reject an allocation bitmap that does not cover the
volume
      hfsplus: name the constants of the allocation bitmap check
      hfsplus: fix timestamp wrapped issue
      hfsplus: store timestamps after February 2040 in xattrs
      hfsplus: add KUnit tests for date/time conversion
      hfs: fix timestamp wrapped issue
      hfs: store timestamps after February 2040 in spare catalog fields
      hfs: add KUnit tests for date/time conversion
      hfsplus: look for the volume header in the order of the on-disk
layout
      hfsplus: validate the HFS wrapper before following it
      hfsplus: validate the partition map entry before following it
      hfs: look for the MDB in the order of the on-disk layout
      hfs: validate the partition map entry before following it
      hfs: stop at the first matching entry of the old partition map
      hfsplus: hold vh_mutex while deleting an unlinked file on last
close
      hfs: enable cgroup writeback support
      hfsplus: enable cgroup writeback support
      hfs: stop when hfs_bnode_read_key() finds an invalid key

yangguikun (2):
      hfs: initialize B-tree inodes and validate catalog CNIDs
      hfs: return ERR_PTR() from hfs_iget()

 fs/hfs/Makefile                                    |   2 +-
 fs/hfs/bfind.c                                     |  11 +-
 fs/hfs/bnode.c                                     |  31 +-
 fs/hfs/brec.c                                      |  98 +++--
 fs/hfs/btree.c                                     | 103 +++---
 fs/hfs/btree.h                                     |   4 +-
 fs/hfs/catalog.c                                   |  21 +-
 fs/hfs/dir.c                                       |   2 -
 fs/hfs/extent.c                                    |  13 +-
 fs/hfs/hfs_bnode_test.c                            | 343
++++++++++++++++++
 fs/hfs/hfs_fs.h                                    |  88 ++++-
 fs/hfs/hfs_time_test.c                             | 400
+++++++++++++++++++++
 fs/hfs/inode.c                                     | 203 +++++++++--
 fs/hfs/mdb.c                                       |  32 +-
 fs/hfs/part_tbl.c                                  |  54 ++-
 fs/hfs/super.c                                     |  29 +-
 fs/hfsplus/Makefile                                |   2 +-
 fs/hfsplus/attributes.c                            |  85 ++++-
 fs/hfsplus/bfind.c                                 |   6 +-
 fs/hfsplus/bitmap.c                                |  22 +-
 fs/hfsplus/bnode.c                                 |  31 +-
 fs/hfsplus/brec.c                                  | 232 +++++++++---
 fs/hfsplus/btree.c                                 |  52 +--
 fs/hfsplus/catalog.c                               | 191 ++++++++--
 fs/hfsplus/dir.c                                   |  50 ++-
 fs/hfsplus/extents.c                               | 158 +++++++-
 fs/hfsplus/hfsplus_fs.h                            | 107 +++++-
 fs/hfsplus/hfsplus_time_test.c                     | 354
++++++++++++++++++
 .../{unicode_test.c =3D> hfsplus_unicode_test.c}     |  55 +++
 fs/hfsplus/inode.c                                 | 325
+++++++++++++++--
 fs/hfsplus/options.c                               |   4 +-
 fs/hfsplus/part_tbl.c                              |  48 ++-
 fs/hfsplus/super.c                                 | 398
+++++++++++++++-----
 fs/hfsplus/wrapper.c                               | 172 +++++++--
 fs/hfsplus/xattr.c                                 | 222 ++++++++++--
 fs/hfsplus/xattr.h                                 |  32 +-
 include/linux/hfs_common.h                         |  53 ++-
 37 files changed, 3466 insertions(+), 567 deletions(-)
 create mode 100644 fs/hfs/hfs_bnode_test.c
 create mode 100644 fs/hfs/hfs_time_test.c
 create mode 100644 fs/hfsplus/hfsplus_time_test.c
 rename fs/hfsplus/{unicode_test.c =3D> hfsplus_unicode_test.c} (96%)
