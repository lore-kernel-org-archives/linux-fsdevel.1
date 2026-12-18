Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614457;
	b=5s1Ud3BsqTZVWe9QWXavBQYeUvF7JEPEqkvzRApWH/wK/Rk13JY3nUxIjgQfw0pTpKTH
	 m6rx1axIOzbsOzG8dcQ68Rk8DQN6v5F4StI3yRlZ30lfXkOQPgTdt9GGbyBVka+QcqIa0
	 gly5CshIaUZf6YYlQFlLKpl4KEjOHJboFb+0+QdRNg84AocX3chujuCksHFYMrJRkn7lf
	 /G7OnZ35AMTvUUo42ic0NvCyP6byHo1GI/CEftMD1gGTGgdgqc8ycTqGiOlQLEfybPk3e
	 La5sJFuW3qHOlux312oiHD0BCvUDv8pg5SALtWQuUmpfOXwD02JCMjjblkPFAwsDUQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=6NKYMvOAuzpT8cktpoZd0XVeyo3Anrzqbd33flgH5ew=;
	b=dTHvmNhAAd1vdH2CXJtFJ29no17N8HZdC/IdQpIU9eHvu90jaCeEeEzYV4xA+V6fa584
	 ELCjLFl6rWiPns/FcQ5wnQrAc6jh3CgJqrT7pYYAZ1ygsA6/cx9fFKuQVnBgQGf0FhPoy
	 wku6bv3XYUUarJz5MaLnJjAi1qRg5M61Fb53uHgIT6tHrkccBSyMxG5/fr2NoxDEyFa8r
	 PeRuwoDklt13slczcnl7UeP8NIkhyXSU9660dr2sjKkGsGf2nvr9FwG/39TUlmGVktx11
	 seZpGB8XYUZpJOtkUjefFdMnndsu/8d3K6i5ocJAtsfWF3NNe+Os3IDB1d/yKu/uUFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G107HL/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C226073A28;
	Fri, 18 Dec 2026 17:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G107HL/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E8F1F000DB;
	Fri, 18 Dec 2026 17:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614457;
	bh=6NKYMvOAuzpT8cktpoZd0XVeyo3Anrzqbd33flgH5ew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G107HL/AzRMa1ljumsFnCXBB+Fw3k5WHDfWKeRdHFDnz2ioV7zIc5fvjPjCFWLXWo
	 eaOakZGfdrEYjjsoinLAGhkJ8/3fDu7/ayHVE+KwQX+RE9wuvrJNtiH5UGJ2rPbETp
	 lwmayIzo644fLR3d5nRariGWLxD00fvZXNJiDOwm7q8BQjeNzKKxeTdNDU6kOPzTrT
	 YMQAOYsszCheeLjAJ0OyeGk7hRNYrgwrrJtbGdpT2OfFJ3cWGgpKAoI2tHgJgY6RkC
	 HTIGHRfRmRiG5ClwCn4xWFzbaffX0n/WIds5eD7b6i0Zc2R8R9nkBdDmMt9P9KWn3D
	 zdgx0QjEG5VgA==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 21/21 for v7.5] vfs writeback
Date: Fri, 18 Dec 2026 18:19:05 +0100
Message-ID: <20261218-vfs-7.5-rc1.writeback-0a86aa6cee5a@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6710; i=brauner@kernel.org; h=from:subject:message-id; bh=Z5B+NXASLqgDSvGiUf3/UbrsrWM59K7nWF2DMRvJU94=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWstEHzeRSikHVoTxZL5Zl6wHtLvnzPIKrpBB R9vKaEc/LSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrLQAKCRCOsFbVPuyx LW/bEACbZE1Uk0aU93UswebJb3B5uUV4/Y3mG5hsps9OTizqkc5/4k0imeDK8Y5bR5P/Ocr7QqZ OkCGcN1tMkA7qVKPPmVCh8QF2tk4kKf692Mjc/I0ZCNQoTbLZeLfkLRWju6X5ZHAMncqmO1QVre oBNYYCxL2QynHJMkEO557kL+Jk+rHJiNrz/uLrqtknaJpo0loIOaQCK34JJGMDtibtjDWwUWL8G +5bHpV/a8/GRqCxf5H23HfoGnEgnwyX/7Hpa/8vfg2FBrS/u0rPp2NruffQLso0Qkzw0+GrxrUs RIFXvazfm0JOEcPOUrJBoI7zddfWmdFcHo1cgUlDJsc6Qz/JORMEiNckriM46Sbwkaz1zDYh0PH LJhIAE/U9LvNAamg/G3ft8Z+I2oQgC2zMDLEO+5v7k+qEuI9DyqIeJlSOt1CneWinqfiYZbBeKa 0l2HivrGFj72U4SpFm55IW/r7H3AqiBElz3WZ6BMRCSH+OLJXh2DpAHT9Rm8gzR+BN1qmWPw+Nu RGp6rKIf/5XdxG7gkhi00SNOk/K8TTFp6xfueek7P9EESRGcN2U8eySOojtBgBzqXfsBcKZFpVM K40kfEmRXKmXxmFvrIb08l5ZOcNJ0BDvN5BE/2ONgsnoxlLxZwYnStFUw4t7OXSKjkj5Sidjbq8 P+yrMOABpe
 ZuELQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the writeback changes for this cycle:

- Let foreign flushes reach dying cgwbs

  Keep the wbs of a removed memcg in bdi->cgwb_tree until they are
  released. We used to take them out of the tree in cgwb_kill() while
  the dirty inodes stayed attached to them. So the foreign flushes of a
  cgroup that kept appending to these inodes failed with -ENOENT and
  that cgroup stalled in balance_dirty_pages() for seconds to minutes.

  That happens when a container is replaced and the new one keeps
  appending to the files that the old one left dirty. This matches the
  30-60s stall Honeycomb sees every time such a container is replaced.

  When a new wb takes over the slot of a killed one because the memcg's
  blkcg association changed switch all inodes of the old wb over to the
  new one right away. They used to move over only once they were
  written back.

  In the reproducer the writes of the new cgroup now fall behind by up
  to 1.0-1.2s instead of 46.9-85.3s.

- Make the slow writeback report more useful

  Terminate the slow writeback report with a newline so it shows up
  right away instead of once the next message is logged. Add the name of
  the bdi and the number of outstanding work items to it so it's
  possible to tell which device is slow. And log how long the wait took
  once it's over instead of printing one more "has been waiting" line.

  Since v6.19 a task that waits for writeback for longer than
  hung_task_timeout_secs logs this report instead of tripping the hung
  task detector. On Meta's machines it's logged about 19,000 times a
  day.

- Stop filesystems from testing I_DIRTY_* state directly

  Add inode_is_dirty() and inode_or_folios_dirty() helpers and switch
  jfs, gfs2, fuse, afs, nfsd and fscrypt over to them. xfs and orangefs
  now check the page cache tags directly and bdev stops looping over
  write_inode_now(). Testing I_DIRTY_PAGES directly is subtle and racy
  without holding i_lock as __writeback_single_inode() clears it and
  only sets it again later based on PAGECACHE_TAG_DIRTY. And some places
  forgot that I_DIRTY_TIME also means that the inode has dirty metadata.

  This also fixes the checks in gfs2_write_inode() and
  evict_linked_inode() which tested inode->i_flags instead of
  inode->i_state.

- Add a writeback_inode() helper that writes out an inode without
  waiting for the I/O but sets I_SYNC so the flusher can't write the
  same inode at the same time and break the I/O up into smaller
  requests. fat now uses it for its flush mount option which udisks
  uses. Copying a 3 GiB file to a USB 3 stick goes from 6.8-9.1 MB/s to
  17.2-18.0 MB/s.

- Record jiffies when the inode writeback trace events are recorded
  instead of reading jiffies in TP_printk() to compute the inode age.
  TP_printk() runs when the trace is read and tools such as trace-cmd
  resolve jiffies to its address there which made the printed age
  nonsense.

- Make wakeup_flusher_threads_bdi() static.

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

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.writeback

for you to fetch changes up to 611f5f2bdc22bbf9e47d54fb82824328fd9b26c3:

  fs: change wakeup_flusher_threads_bdi() to a static function (2026-12-11 14:07:34 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.writeback

Please consider pulling these changes from the signed vfs-7.5-rc1.writeback tag.

Thanks!
Christian

----------------------------------------------------------------
Breno Leitao (3):
      writeback: add the missing newline to the slow writeback report
      writeback: name the bdi in the slow writeback report
      writeback: log the end of a slow writeback wait

Bryanna Marihugh (1):
      fat: flush with new writeback_inode() helper that sets I_SYNC

Chaosheng Qu (1):
      tracing: record jiffies in writeback events instead of computing age

Christian Brauner (3):
      Merge patch series "writeback: let foreign flushes reach dying cgwbs"
      Merge patch series "writeback: make slow writeback report more actionable"
      Merge patch series "fs: Various I_DIRTY_* state handling fixes"

Damien Le Moal (1):
      fs: change wakeup_flusher_threads_bdi() to a static function

Jan Kara (12):
      bdev: Drop pointless loop from blkdev_flush_mapping()
      xfs: Drop pointless I_DIRTY_PAGES check in xfs_can_free_cowblocks()
      orangefs: Check PAGECACHE_TAG_DIRTY instead of I_DIRTY_PAGES inode state
      fs: Provide inode_is_dirty() helper
      jfs: Use inode_is_dirty() in jfs_fsync()
      gfs2: Avoid racy dirtiness check in gfs2_fsync()
      fuse: Use inode_is_dirty() check in fuse_evict_inode()
      fs: Provide inode_or_folios_dirty() helper
      gfs2: Fix dirtiness checks in gfs2_write_inode() and evict_linked_inode()
      afs: Use inode_or_folios_dirty() in afs_evict_inode()
      nfsd: Use inode_or_folios_dirty() for dirtiness check in wait_for_concurrent_writes()
      fscrypt: Use inode_or_folios_dirty() instead of explicit state check

Liz Fong-Jones (2):
      writeback: let foreign flushes reach dying cgwbs
      writeback: switch a replaced cgwb's inodes to its successor

 block/bdev.c                     |  25 ++-----
 fs/afs/inode.c                   |   6 +-
 fs/crypto/keysetup.c             |   2 +-
 fs/fat/inode.c                   |  21 ------
 fs/fs-writeback.c                | 137 ++++++++++++++++++++++++++++++++++----
 fs/fuse/inode.c                  |   2 +-
 fs/gfs2/file.c                   |  10 +--
 fs/gfs2/super.c                  |   5 +-
 fs/jfs/file.c                    |   3 +-
 fs/nfsd/vfs.c                    |   2 +-
 fs/orangefs/orangefs-utils.c     |  20 +++++-
 fs/xfs/xfs_reflink.h             |   3 +-
 include/linux/backing-dev-defs.h |  23 +++++--
 include/linux/backing-dev.h      |   6 +-
 include/linux/fs.h               |  18 +++++
 include/linux/writeback.h        |   4 +-
 include/trace/events/writeback.h |   8 ++-
 mm/backing-dev.c                 | 138 ++++++++++++++++++++++++++++++++-------
 mm/memcontrol.c                  |   2 +-
 19 files changed, 326 insertions(+), 109 deletions(-)
