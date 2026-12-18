Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614440;
	b=oxEJMZpI7iMbH2GhyriNBKGUIua+Ub/H3CgCosLIFbhE/5t0XEM9WQYvGAp9EsvmGPYX
	 fHMm9hmhMXi2NXZ2glXHmMf/LLInz78WvPopai8uvBiVq7igwFhImWNzXwJKJSobX4eJ7
	 P25gGHBWd+HGFO/XQh7AT3PwGJpCd9pEErgx3x4Wv/iVZ6cQIEgaSmn4lO2Oqb7ejRdkJ
	 wgQqIFzid81QBJJldGzl3BoLzTKzX0+9Ny7PnYWwKseLWFevXs8TZUHuINtA6iD6DkJaB
	 ZHinXhRflZbsBrXWSvw15dD/mminVsoUkKO83DWe0dv/0mJcZzpfNbT/FTYBXQ+aOxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=2fcIrr5yqX733CrbWPKH/sW7efGgw7RJhd+EG9IcDZM=;
	b=w9OTU2Q5Yv0xlTj7Rf6KOFucegAl63hs1+rANNePqA9XKiW/7I7k7Fv9gsspmrMZGk6S
	 aXPU5XLCeckJeDiudN/JL+V7fTTAMfPtp1NAc75ZFEbXMgKD9jndRsS4NtknvcCI4Q5Cx
	 e6bl/XVuVug6EwcDBUdn+ICpCllj2ZTG95mRSA2QT6tdlOscpBQ7CvjnKP4xk4hXu0hxX
	 4s8LGJTYHnaQzeNcykOpf4NvxgVbY9Zl1Wk52d9F/FV4dTOnsKcN+YA0amyFCjzf9hbJ+
	 3sbE56dQdwJPJ8HE/xqnzQCNncPZhu12ZOIvS9jjaVdnbo1w83b7L2MkrWlnTLXpJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR9iaBPD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212F1606A689;
	Fri, 18 Dec 2026 17:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR9iaBPD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 882991F008B0;
	Fri, 18 Dec 2026 17:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614439;
	bh=2fcIrr5yqX733CrbWPKH/sW7efGgw7RJhd+EG9IcDZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZR9iaBPDXX7IRwaAd26DLwzypLI55lakbWbMtxf1rEhINsHeNafuXBprNp3UNfsKf
	 Ya2uXL8h0nkHhudAlkQJCG8G8BkDa6MiUSXF7qB9ogSPb0Quf1v8ckDjI0C+Qj1FPu
	 paBCGQhamQ4mQJSMMsVAm9ddVrJ+5EtFBHrNVGizAiXN9IQOcmJpM8TaSLW4G9TORI
	 gg4LdYNrezyWOsMfc1ew1WGDvjuSOoIprPtM7Vs+RvblNcyPfvk8e97pqd5ZFa90lA
	 0JJ9J2MJnpBHIPawXd+vr8VOaLLBQHiAuRIukZVZ7cPYexYvLUmfxiQpq59mshMGQe
	 Uq0wUHvPG3B0g==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 10/21 for v7.5] vfs kernfs
Date: Fri, 18 Dec 2026 18:18:54 +0100
Message-ID: <20261218-vfs-7.5-rc1.kernfs-02b73c52c2cb@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7181; i=brauner@kernel.org; h=from:subject:message-id; bh=ZPXDaiQeyYHQjBbp277p7zrWf2JiX6w95qE1/6mWAlw=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsaVf7qqVEHOTq7+cMJnrRknEZ/h3tW0U/Cn naHjX63WDGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrGgAKCRCOsFbVPuyx LasQEACagENzp0mdBNCsj2mp3hLIm40eStiVmgH1XEmbU/Xp/QMOb4zJY78rvtsmXTNRkmu/lvz w6V7VzapBQNYkiInXqsX4T5If6nYRSwENRT777wOvRxTDt141AY9zULWRsc3cQKCepe+tTbWJjX +4uveLkbVHcHI8EiFHABm6MGpYvNq5pwXaahjfF59+pQoKO1RvWQlwm6jC8Iv+hi3QcBl5k1+v+ 7u+CPkdFz1HkLKlEDZ4SM1NN4i+UIAWTxbGT5VvI+mQ3EeLQ54ARv45M7okRQeMxaW6GW1LZWF/ 1Z6pl7wDLyPnOLWAVCQoblaatLNIiAuQ2UTPhVWJsNytH5BAKI/RW0tqz4qFKp3s4QiaPHiLskr 2vwWa9eI4HoBzg5ZIckKKN23EXifQNKwNlnvwhSXLPBbgUpllfkJ4IRdVDIzaUYxj24Ttr8TxDc M/3Aehaayvkc1eYNx7lYUfWvMLxyKcitUDnAefChi+75DvR6uxDYhxJywG8ndKSx5s9/MnSUZ0l UmU3LJq1TfNHau3UscIgeJAF/96AExBmBPx0ncmp8ckUn0M5R1Q7t5tCwLNfN1DvbI25Zu3zrr8 12OaMTmMAUVQyhJv3bxxpL81ZlHovRKW4l+qC5NKtdA0myLlywbpgKs7RhQ91IVmYIf94M3MJBy bPGEb23YlV
 jyOYA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the kernfs updates for this cycle. A good chunk of it is
work from Shakeel to get rid of stalls that cgroup operations run into
on Meta's machines.

- Stop taking kernfs_iattr_rwsem for writing in mkdir and rmdir

  cgroup mkdir and rmdir hold cgroup_mutex and kernfs_rwsem while they
  wait for kernfs_iattr_rwsem which every path walk takes for reading.
  And they take it once or twice for every file of the cgroup. systemd,
  clone3() into a cgroup and the OOM daemon all wait behind them. Under
  heavy load that stalls the whole machine and Meta has seen the OOM
  daemon stuck for up to 22 minutes.

  We don't need the write lock for most of what it protects. The
  directory counters and KERNFS_REMOVING are already serialized by
  kernfs_rwsem, the times of a directory get a seqlock of their own,
  and getattr now reports the times and the link count from the
  kernfs_node instead of copying them into the inode first.

  In a VM with 32 threads walking cgroupfs paths 99% of cgroup mkdir
  calls finish within 37us instead of 9.0ms and 99% of rmdir calls
  within 38us instead of 12.7ms.

- Don't allocate memory under kernfs_rwsem or an active reference

  New inodes and the seq_file of an opened kernfs file are charged to
  the memory cgroup of the caller. If that cgroup is at its limit the
  allocation can stay in reclaim for a long time.

  kernfs_iop_lookup() and the export operations allocated a new inode
  while holding kernfs_rwsem for reading. As soon as a task waits to
  take the lock for writing every new reader queues behind it. On
  cgroup2 that blocks all cgroupfs users on the machine. And
  kernfs_fop_open() did its allocations while holding the active
  reference of the file. Removing the file waits for that so a cgroup
  rmdir waited for the reclaim with cgroup_mutex held.

  We now do these allocations before taking the lock or the active
  reference. With a task in a full memory cgroup the OOM daemon
  waits up to 0.1ms for kernfs_rwsem instead of 236ms and rmdir waits
  up to 6.3ms instead of 377ms with cgroup_mutex held.

- Refuse splice on /sys/power/resume

  resume_store() looks up the written string with lookup_bdev(). On
  autofs that can trigger an automount and autofs then writes a mount
  request to its daemon pipe while kernfs holds of->mutex. But splice()
  calls into kernfs files with a pipe mutex held. So a splice from the
  autofs daemon pipe into /sys/power/resume deadlocks.

  Add SYSFS_NO_SPLICE which makes all opens of a sysfs file refuse
  splice and use it for /sys/power/resume. Writable opens of such files
  also get their own lockdep classes so splice into other kernfs files
  doesn't make lockdep report the cycle anymore.

- Make sure IN_DELETE_SELF is sent for a kernfs file that is looked up
  while it is removed. __kernfs_remove() deactivated the node before it
  set i_nlink to zero. A lookup in between killed the dentry while
  i_nlink was still 1 and no IN_DELETE_SELF was generated.

- Update the inode from the kernfs node before changing its attributes.
  The owner and mode live in the kernfs_node and the inode only has a
  copy that setattr didn't update first. With sysfs mounted in two
  network namespaces that copy is out of date once the node was changed
  through the other mount. A chmod by the owner could then fail with
  EPERM and a chown could leave setuid or setgid set or drop a setgid
  bit that should stay.

- Hold kernfs_iattr_rwsem when initializing a new inode as holding
  kernfs_rwsem doesn't prevent a concurrent setattr.

- Attach the inode to the dentry in kernfs_iop_mkdir(). It returned
  with the dentry still negative and the new directory only got an
  inode on the next lookup. That's fine for mkdir() but
  O_CREAT|O_DIRECTORY has to open the directory that ->mkdir() created.

- Return EOPNOTSUPP instead of EPERM from mkdir() if the kernfs
  filesystem doesn't support it, e.g., sysfs. That matches what
  vfs_mkdir() returns after the errno change in the vfs directory pull
  request.

- Fix a comment in kernfs_iop_mkdir().

Note that the vfs directory pull request is based on the IN_DELETE_SELF
fix and the kernfs_iop_mkdir() change in here. So if you merge that one
first both will already be in your tree.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.kernfs

for you to fetch changes up to 2f5e58eb7d938f54cecabd1be533da0fe4a7bab9:

  kernfs: use the refreshed mode to drop setid on chown (2026-12-10 10:30:54 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.kernfs

Please consider pulling these changes from the signed vfs-7.5-rc1.kernfs tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (4):
      kernfs: clear i_nlink before deactivating removed nodes
      Merge patch series "kernfs, sysfs: refuse splice on /sys/power/resume"
      Merge patch series "kernfs: stop taking kernfs_iattr_rwsem for writing in mkdir/rmdir"
      kernfs: fix comment in kernfs_iop_mkdir()

Jori Koolstra (3):
      kernfs: instantiate the dentry in kernfs_iop_mkdir()
      kernfs: hold kernfs_iattr_rwsem when initializing a new inode
      kernfs: return -EOPNOTSUPP if mkdir isn't supported

Josef Bacik (2):
      kernfs: refresh the inode before changing attributes
      kernfs: use the refreshed mode to drop setid on chown

Krystian Kaniewski (2):
      kernfs, sysfs: add SYSFS_NO_SPLICE to refuse splice
      PM: hibernate: refuse splice on /sys/power/resume

Shakeel Butt (7):
      kernfs: allocate inodes and dentry outside kernfs_rwsem
      kernfs: report times and link count from the node in getattr
      kernfs: don't copy times and link count into the inode on refresh
      kernfs: don't take kernfs_iattr_rwsem for the directory counters
      kernfs: don't take kernfs_iattr_rwsem to publish KERNFS_REMOVING
      kernfs: update a directory's times without kernfs_iattr_rwsem
      kernfs: allocate in open before taking the active reference

 fs/kernfs/dir.c             | 122 ++++++++++++++++---------
 fs/kernfs/file.c            | 147 ++++++++++++++++++++----------
 fs/kernfs/inode.c           | 214 ++++++++++++++++++++++++++++++++++++++++----
 fs/kernfs/kernfs-internal.h |   5 ++
 fs/kernfs/mount.c           |  49 ++++++----
 fs/sysfs/file.c             |  23 +++++
 fs/sysfs/group.c            |   4 +-
 include/linux/kernfs.h      |   9 ++
 include/linux/sysfs.h       |  22 +++--
 kernel/power/hibernate.c    |   3 +-
 10 files changed, 463 insertions(+), 135 deletions(-)
