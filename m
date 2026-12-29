Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576057;
	b=b7tuj/wKxVsEuvUDkWG0GoSw0bz1QVIV3TBc4lXLbqChHJA3e61hiZMMs95JX+ZErZjB
	 W1pJpr6FVtbMJqtIrm1te9/W+sKaNC4qFUsTJalbWXGc/E7JKkXLIX1STVuqLukoqptNZ
	 HX5rXt8mwffzJqfiHzVkJTskPeT1/nnfb0eKMCaWF+Nta9cFKhfoNmjyUmO8Y+L3pASRn
	 Y/29C251NZYa4J2+lYniaj9kAN7Vw8jRpzi5E97YTmGk8aWgOUPKZ3qdR694HvV1WemJe
	 N3XdPzQL872sA7t18OyiEneslsfIlPiyUd/AZHP12CgkWSMDrNHG0F8Q1m9+rjJnb5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=hz6w3ioIehVoczYykhGFLPSI5i7zshAo5N03oalwd0I=;
	b=VFy6afqwd5fBFP+0SVcQDn9udCDkqGVC968tUS4iHN32wEDqtmpYB3vbwx6+/OASrHOv
	 Rfvqv/T1MbjDGqLT7eOG2lWvOR9dBnw3eUcrJOw9EMotxrCG8/mpraL9WNNh/2bHfilmx
	 4bIonY89EpxSOBBvSOFZjg2GBIhwOnyM6FwutduwxZKYmNeSfsNc+mVUq2eKTvWpl+4W1
	 z2NV8nCMtT9wpU5pS1uhAq06Rn3MlNL2iyUCtEW+WBKRCfO5OMDrz/d5rP+0BKsVg5CHo
	 sBjTSUav+cKPURiTiGb6o3kO5bXy91f+YcF3c2+ifLpt062/4zX9dMDUnJiY2LbvLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCinoMsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE6F606A31F;
	Tue, 29 Dec 2026 20:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCinoMsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A15F1F000DA;
	Tue, 29 Dec 2026 20:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576056;
	bh=hz6w3ioIehVoczYykhGFLPSI5i7zshAo5N03oalwd0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MCinoMsW0DMY11QBqVYe6/wpdNtvSS6otwyIVtUk2LmNKFcdY0sRNFGwTX5ACd470
	 2KwzlDithd5+gXGLtnxcLYb3ux46sMPW7NEFa6I5+rALUgq3v1qUbD4mClXzg2XO3g
	 5CzMybhYsIafOz9vdvebxCl5awK4DBF+77gF41ftt1389IpipnHaBfYQtzz7qMZRKf
	 5uo06ftE51D3aF7WuCN/OaT7KdZ7tNCl28A6vI3MjZvsfAZ81lT1qfRB0QZSA7VKks
	 ahshlTu00xX7wetyEYN2F46+r9STfXV76LUb/SgLH9Io8HqqHyHNYMZ5+l1eFEmE48
	 HFDPgLhGPu6Tw==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 22/21 for v7.5] vfs dentry atomic refcount
Date: Tue, 29 Dec 2026 21:18:41 +0100
Message-ID: <20261229-vfs-7.5-rc1.dentry.atomic.refcount-8f42c28f9dba@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8007; i=brauner@kernel.org; h=from:subject:message-id; bh=LOvziDuHOfZ9jtPsy/GOFnz5qreS4Dll/IRMIHVLkD4=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrNBW3V1wL3qBRHLbWgnfgNF+DC2jwuI6OE/VFS +x96FwAEwiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCazQVtwAKCRCOsFbVPuyx LRgJD/9ZMktsYpAdMoY8wpKMXNimIpetPDWS2mZZWAZmS2YTDai2Pr+r2G2SFHEOSit6VulI6i7 QMf71PYz3nlU8AZ93UEQN205Qcelf2BX12eUNhSlUcYYk+RjqJiB4HcaBgGaunjcP+lrps9wBoO 3Aei0AWNpf5XaTOSTp4FIa2LhXow9IWf/GuBK76SaePqM0mV6Q8Q3mQ5GetwwQlbx3WBEfTnO0r AkCRmsAiBVIk0wXZl8o2zNQ4qujKnP4Adi5dUsm8uJVoD6VIWw9lNdJI21D9XjWdT/I8ULsgHIC 5o7w2HSQJvk6S15j4M41PYUiBlx8rqJMdvsaIZcK5e2kaUjsOFc79ZVrVoXrgQFEyFy0Qymy20l JfQZ7tQUAXxEgFEYw99qKvMuA16b+XI7lHiDwOTfdCTZzsiydKhBh+Gl91KHXGgzeE4hOwK2/L7 agLBplIkCz+zB1Tfva4/1O/shsbD2Muk3pwnisj+vy4uZo4+t4nWIsFlT/Va2LFJZpsZGCXsaEd c7rkQiNSVFGEDcN1p/ntW6Qs2mdqZ5vrxWB3f9dKJBfaf3uwM8XBoBaSYDNOLLb5OMD0d2z2vGF 0gBsVa59QFI7Rd9dDXwIDJn1XA2EjTMpHULuedGxOK6uT3GimPrdyuRHgOoteFpz5OxpJMgC3SZ Jp/Q3uzjUi
 hfliQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

This work came late in the cycle but as discussed off-list we both would
like this to go in for this cycle. So here it is.

/* Summary */

This contains the work to scale the reference count of dentries.

This looks big, it isn't. The first part just removes the remaining
users of d_time in struct dentry. Work that was started years ago but
was never finished. kernfs, vboxsf and nfs use d_fsdata now.

We've known for a long time that lockref isn't just a scaling bottleneck
but also that it is easy to overflow. Both points recently came up
again:

- The reference count of a dentry is an int that shares a 64-bit word
  with ->d_lock. On a machine with enough memory it is possible to take
  2^32 references to the same dentry. At that point the count is back
  where it started while all of the references are still held and the
  dentry gets freed while it is still in use.

- A reference is taken and dropped with a cmpxchg loop on the whole word
  which only works as long as ->d_lock isn't held. As soon as someone
  takes ->d_lock everyone who wants a reference or wants to drop one has
  to take ->d_lock as well.

So this switches dentries to a reference count based on what I did for
file_ref. file_ref scales well and has held up well. It even has a
formal model attached to it. Same as for this reference count here. The
count is an atomic_long_t next to ->d_lock. A get is an unconditional
increment and a put an unconditional decrement and both only look at the
result afterwards. Neither of them looks at ->d_lock anymore. On 64-bit
the count can't overflow anymore. struct dentry stays at 192 bytes
because d_time is gone.

It's file_ref for dentries with one addition. The dcache relied on
->d_lock keeping the count stable and that's gone. What ->d_lock still
guarantees is that a dentry can't die while you hold it. A caller that
needs more than that sets D_COUNT_NEED_LOCK with ->d_lock held. While
the bit is set a task that doesn't hold a reference yet has to take
->d_lock to get one and a put that drops the last reference takes
->d_lock as well. Other gets and puts don't care. Only a few places need
that. Filesystems use d_lock_users() and d_unlock_users() for it.

I've been testing this on AMD EPYC 9754 with 256 CPUs, Intel Xeon
6975P-C with 192 CPUs and Graviton4 with 192 CPUs. Here is how many
times faster than lockref this is with one process per CPU on the same
file or directory:

                                 EPYC 9754   Xeon 6975P-C   Graviton4
  stat()                              2.0x           3.2x        1.7x
  open(O_PATH), close()               2.1x           4.1x        1.5x
  open(), close()                     1.3x           1.9x        1.1x
  stat() next to create+unlink        2.2x           3.9x        1.7x
  stress-ng chdir                     1.7x           4.2x        2.0x

Processes that each call stat() on a file of their own and a single
process don't change or get slightly faster. The merge message has all
of the numbers.

This also fixes a bug in nfs. d_time isn't initialized when a dentry is
allocated so a name could keep pointing to the wrong inode until the
directory changed again (cf. [1]).

[1]: https://lore.kernel.org/r/20261213124433.1477416-1-dan.aloni@vastdata.com

There should be a separate stable fix for that backported.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 64d0b2eb8742862beb59c400a33fafcf924f1165:

  Merge branch 'wait-tail-only' (2026-12-20 21:57:23 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.dentry.atomic.refcount

for you to fetch changes up to c4036a98a2f89219e8cdad627e5532ff7fd45fbd:

  Merge patch series "dcache: scale the reference count" (2026-12-29 20:51:50 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.dentry.atomic.refcount

Please consider pulling these changes from the signed vfs-7.5-rc1.dentry.atomic.refcount tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (30):
      vboxsf: set the timestamp of the root dentry
      kernfs: store the directory revision in d_fsdata
      cgroup: update outdated comment about d_fsdata
      vboxsf: store the dentry timestamp in d_fsdata
      nfs: don't set a verifier on root dentries
      nfs: block revalidation with DCACHE_PRIVATE
      nfs: add helpers for the data in d_fsdata
      nfs: bump the directory cookie in steps of four
      nfs: store the directory verifier in d_fsdata
      Documentation: filesystems: stop mentioning d_time
      dcache: remove d_time
      dcache: move the locked part of fast_dput() out of line
      dcache: add dget_not_dead()
      dcache: use dget_not_dead() in dget_alias_ilocked()
      dcache: use dget_dlock() where references are taken by hand
      dcache: let d_count() return the number of references
      dcache: use d_count() to read the reference count
      dcache: add d_dead() and d_idle()
      dcache: use dget_not_dead() in dget_parent()
      dcache: split dentry_unlink_inode()
      dcache: add d_lock_users() and d_unlock_users()
      afs: use d_lock_users() in afs_unlink() and afs_rename()
      ovl: use d_lock_users() in ovl_lookup_positive_unlocked()
      fuse: use d_lock_users() in fuse_dentry_tree_work()
      smb: use d_lock_users() in __cifs_unlink()
      nfs: use d_lock_users() in nfs_unlink() and nfs_rename()
      erofs: add missing lockref include
      dcache: switch to an atomic reference count
      dcache: don't take rcu_read_lock() in fast_dput()
      Merge patch series "dcache: scale the reference count"

 Documentation/filesystems/fuse/fuse-caches.rst |   8 +-
 Documentation/filesystems/orangefs.rst         |   4 +-
 Documentation/filesystems/path-lookup.rst      |  21 +-
 Documentation/filesystems/porting.rst          |  29 ++
 fs/afs/dir.c                                   |  15 +-
 fs/autofs/root.c                               |   2 +-
 fs/ceph/dir.c                                  |   8 +-
 fs/ceph/inode.c                                |   2 +-
 fs/ceph/mds_client.c                           |   6 +-
 fs/configfs/dir.c                              |   2 +-
 fs/dcache.c                                    | 356 ++++++++++++++++++-------
 fs/erofs/zdata.c                               |   1 +
 fs/fuse/dir.c                                  |   4 +-
 fs/kernfs/kernfs-internal.h                    |  10 +-
 fs/libfs.c                                     |   4 +-
 fs/namei.c                                     |   6 +-
 fs/nfs/dir.c                                   | 209 ++++++++++-----
 fs/nfs/getroot.c                               |   5 +-
 fs/nfs/internal.h                              |  74 +++++
 fs/nfs/namespace.c                             |   2 +-
 fs/nfs/unlink.c                                |  54 +++-
 fs/orangefs/namei.c                            |   2 +-
 fs/overlayfs/namei.c                           |   7 +-
 fs/smb/client/inode.c                          |   6 +-
 fs/vboxsf/dir.c                                |   2 +-
 fs/vboxsf/super.c                              |   1 +
 fs/vboxsf/utils.c                              |   5 +-
 fs/vboxsf/vfsmod.h                             |  16 ++
 include/linux/cgroup-defs.h                    |   6 +-
 include/linux/dcache.h                         | 298 ++++++++++++++++++---
 include/linux/nfs_fs.h                         |   6 +-
 include/linux/nfs_xdr.h                        |   2 +
 32 files changed, 900 insertions(+), 273 deletions(-)
