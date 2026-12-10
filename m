Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911370;
	b=BgKZNBSmo00F4LvgSPq9EaLpZEvQe9mGFB/YjY1RX5nCdEVpEZIb/MjfBwVUxe2Da5Qz
	 O65svjnOS8ppqxIMtHvnFd9+nVVQhFul8QQ6sNVfeNznQnC06JdahwEPG5O5PmRUTiT1V
	 wFE7R+0ffPOHKT81XKiwU8nniWcU9jmucJK8bw1XzCSsZnS5P/McPjgx/fias9iElTpuV
	 xPaDSHGcDbZv9+II+CW0HZokTlqxlOOyTLsy9t9H0Mcv24M7P9K94bBaMtM1UqDGOqU7i
	 ora1MGVFVanY4pAW6DzzVdeDor3LWPXMK8WBQxuPNDs/hlqlgpQ7Pj1RCJz79hYo8jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911370;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kJ+Y5nddhhvL655AFnJu7mtrCGVjH9PPgYWNMQNlrR4=;
	b=js5y+Zboh3j9aNZ99K6AA20evTizQeND/otTq/pMoqmZ+QSc0AWfiZ0j6xqAMAYKqoXy
	 F+nyVCiuZiYA1FzbsJAC6SfD5BoMJ9USgMdwkV8tzZ8Eb4lHRFV/An2fK3gWyBhxkqeSz
	 A5vGz/nj3srbFtVWIq/H1mLJKsw/gbbN4ssA63trk01UjN2AtWOpAGRDrSlr8+4txRnzI
	 bmf+aaVu8fajFOIbTZDTHMqSgC+hc2h+aA6/359mY2dA9BNBI/ToJ/RNmQyglzvxYgVQ6
	 HBS3blvMkHZG//J9rvU2rdZ5b1sJk0+2Chko8gqGkEtJsOqheKwaAtUZ/26lXnf0ojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+5dsI2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B09606A31A;
	Thu, 10 Dec 2026 14:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+5dsI2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1840F1F00936;
	Thu, 10 Dec 2026 14:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911370;
	bh=kJ+Y5nddhhvL655AFnJu7mtrCGVjH9PPgYWNMQNlrR4=;
	h=From:Subject:Date:To:Cc;
	b=k+5dsI2V3Ojt9HkGtkKO/jZ584lnb0auGyhlZ85K6/yYU6TxnBVTyjdw68LsOtK+q
	 hPt9uubITVI0NRfshG+Ztn5yCwZEKdUBHWsVElLA8NNNTVitGh1sBQvOWaZb/+l/v2
	 TuSg3cE2dx5Jy0IFFc/l6ifOAzsufuxp/UxCOtTeAwZ73v3c13xjm+j1hZ2JL9mr0u
	 iU+jX47FOani6muly6S/YwIKRujOakj10NjTT6Mipcua4ambINFOgOhW57WKuJiMkh
	 pj1964i8/4fG2/zK0EOZKEjHQW2mhVoocuGfHEEEF18mvmTXYJfJ9LEJB60M4RNvYn
	 SDb7NQVVSjBzw==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 00/32] readdir: copy directory entries from a kernel buffer
Date: Thu, 10 Dec 2026 15:01:14 +0100
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y3MTQrCMBCG4auUWTuhiRKqVxEX+ZnYWEjKxKpQe
 ncT6/IdvnlWKMSRCly6FZhescScashDB2406U4YfW1QvdJSyR7fmSdkMt5HxskuASmHORc86cG
 5cDwPpDTU95kpxM+Pvt72Lot9kHs2ry2sKYSWTXJjOzVZ/GXRZLHLou1g2748Sv4NrAAAAA==
X-Change-ID: 20261210-work-readdir-kbuf-eofpos-468ccf398e26
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5163; i=brauner@kernel.org;
 h=from:subject:message-id; bh=D+2epGLzV3rZtff10sK7lWo7XqoLjdsXZzQPfWC4i50=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDPTptGduGPDtTyikTdKo0kfz4lFSiFT6mhl
 CHpvtEb+5SJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqwzwAKCRCOsFbVPuyx
 LUlXD/0Tge8ABVL/55Gwo4fldcqVJtH5rsH3nZCH6dhMMkBmOfNeUXI2bdgDfyiDaeeAKzR9thz
 A+9Sgy84E6bT6xXcZCpg3vT/HLH6Kj1f3PqvGYxW5JR+qpajWke9Pri5x7T8OeucOcrGGjbISxL
 CVOhAPLt/GD1OLVDMq4bmJSvKZaVHZ1fs1gd15Z77eKP/vyVYf9h0k0jeFbmdOR4/9KUQyi8TJq
 WwzFuBI0sM2CWsc9UYLP2Us3g4bO/F4+rjbKyDp3yBN/OP6NU6Gc9k8HDpp/Cfj7yvD7+f5PTNO
 1dAlkL9H2yuGqtKAeFqBGvTANUM3xe3S5fJQs2+E0ayqVloz99tqZaqaRHuSQnAxRDHE7CEZLrd
 vkqapfc82vBU57stGFjdhQdxxHmhlAEzP4KYpwSrT/CSMTS5TQzbe/ppa3zifnXsjuSbxG78G0G
 ltKAlgz8Kvby0lUdelmbQTaWjuXVjM3aD7YrrMhRQ7mPVOHeNmwfpFMNG39negSVl5rnjWc4Jow
 0TfBnziOT4imZMKomp7vGQNH3yEOCx2Vj2YxPKbtvS8souYfWF7fMCG2OnUaITSl6fDts8UpljE
 DG+ZySk5cEp88SbSsWf9xd2W6hrHcBhF67U2Khdv738MNNNvO08EAxk272wTkrHZ7E4YIq7Z8sB
 TicXZVxJwQcvVeg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

This is Linus' series from [1] with what we discussed on top: getdents()
and friends fill a kernel buffer with the directory locked and copy it
out once the lock is dropped. So a fault in the caller's buffer no
longer holds up everyone else on that directory (cf. [2]).

On top of Linus' patches:

- a 32k buffer and a loop instead of truncating to a page, so a 32k read
  is one call again and FUSE sends as many READDIR requests as before
- names are checked while they're copied, no signal check in the actors
- btrfs, kernfs and procfs emit under their locks for actors that don't
  sleep
- a directory read to its end is parked at a fixed position, as ext4 and
  btrfs already do privately (cf. [3]). getdents returns 0 from there
  without allocating, locking or calling into the filesystem.
- one helper for the 32-bit position rule, shared with ext4 and nfs

Big directories list 10-29% faster than on mainline, 100 entries 19%.

The first patch is a mainline fix: /proc ended before the pids when read
from a position between its entries and its pids. Linus' patches have
two fixes folded in, each noted in the commit.

[1]: https://lore.kernel.org/gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org
[2]: https://lore.kernel.org/axmImqkuJWawV-K1@linux.dev
[3]: https://lore.kernel.org/CAHk-=wi3eCbtj=PxL2TMLxVunhx-XiRbd2i3ZLyZ5DPCwWev4w@mail.gmail.com

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (25):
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
 fs/fuse/readdir.c                                  |   4 +-
 fs/kernfs/dir.c                                    |  67 ++-
 fs/libfs.c                                         |   4 +
 fs/nfs/dir.c                                       |  15 +-
 fs/overlayfs/readdir.c                             |  56 +++
 fs/proc/base.c                                     |   5 +-
 fs/proc/generic.c                                  |  23 +-
 fs/proc/proc_net.c                                 |   4 +-
 fs/proc/root.c                                     |   9 +-
 fs/readdir.c                                       | 553 ++++++++++++---------
 fs/xfs/xfs_dir2_readdir.c                          |  17 +-
 fs/xfs/xfs_file.c                                  |   1 +
 include/linux/compat.h                             |  14 +
 include/linux/fs.h                                 |  18 +-
 tools/testing/selftests/filesystems/.gitignore     |   2 +
 tools/testing/selftests/filesystems/Makefile       |   5 +-
 .../selftests/filesystems/readdir_eof_test.c       | 378 ++++++++++++++
 .../selftests/filesystems/readdir_fault_test.c     |  80 +++
 tools/testing/selftests/filesystems/readdir_hold.h |   8 +-
 25 files changed, 1080 insertions(+), 360 deletions(-)
---
base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
change-id: 20261210-work-readdir-kbuf-eofpos-468ccf398e26

