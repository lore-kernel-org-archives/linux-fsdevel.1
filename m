Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614438;
	b=OY1KeDHFRzcjgYoxwODdtOffwRWBeAUQwwtPAF3pVK5luGOhWVkn5Y7DY5rLjKxH38Rt
	 O/SNc2MoRYJe/JOGoNyH4YN9eJEm92Wbzv1LLDJ+qbZHKvG58XS3dmOOViREJYn+FhpL5
	 qYp6xCFHfyrSEPrLIJeMAujXcYSwRlnKQDwTr7l6Jv1A/+rf7wTekVKxLTlivFg+ui4s+
	 T3N+13bSzZ042cY5qVzaVEEjq31UcPIilaXctMtDiP0jyHOQD6MS9hZYOiH2vTH+jffKd
	 UlllP1G0tCuTA8aR/yuXKciydmPBAFsM/A83MarGyJQv40FkHpYzdsSUGerczo+t3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=0EdHVkEiEEfyiqz3zvLtEL/CcXdeQ83gmssfU2UwGvo=;
	b=sRlvhomrQkFp52psnsm6oi1dzVDukrL5V42g++SiOnIkaELutPMttOVFMEojtMaGBbTj
	 tBHxsjyjo5JCXaAGlW6QqmzztyORHzxMKMPbDs64lUswnSKwAQf4nADRG2jNca5EZs05e
	 tH+KUchO7ALcn5uVMhtQsni51y7xF+WjLWnDKdEshaDC9aKgRhvt+MFKnw4xDU1/F4jcR
	 ecnbiIFc8qMIzqMCNK2relXJB0RU6CEBpcxSbpbuldF3fnWRnPomnO99Q9Rk1NGqnaWqt
	 pBskRoRJHe23dYY15U4SYz+NUq3iskaFIEK1Fvm8KoUphVxmDQCz0HTGTZ6AXM41sQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9tUNvb4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36505606A69A;
	Fri, 18 Dec 2026 17:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9tUNvb4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8A21F000E7;
	Fri, 18 Dec 2026 17:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614438;
	bh=0EdHVkEiEEfyiqz3zvLtEL/CcXdeQ83gmssfU2UwGvo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E9tUNvb4XIPvh8/Yo3eny060ARLTj2a4suukgyk0pi2fO6cO2ItT4LLX+yJT+CKin
	 r9ggSpj4AsaG8PMJp96TYbQ45eqP8lPQNM+HP8Y0/hnyXC9mdLz+dHak4WyIPMEt1g
	 N/bCJuPlIJcU6sKk5Lr3jVGp2v3OzV6twvZr7FOa2LiT+OhrBs8XQ/rUfkpIceGL0g
	 PEkFipXLgOQDt9gBg122tlLb6A1OG+WBADub0YwIlxZgY2qFmqugKQW8R3JdGXVR/P
	 aFvERJVgmm8SurA7Cu38jge5iC2URXr+sqrJFnwgunWTlH0Z/baWktiSGgCp4RryKZ
	 IAtS2BZx0CKew==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 09/21 for v7.5] vfs iomap
Date: Fri, 18 Dec 2026 18:18:53 +0100
Message-ID: <20261218-vfs-7.5-rc1.iomap-9d7221ecbd1a@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5845; i=brauner@kernel.org; h=from:subject:message-id; bh=Gc+N22L+/Q0c8/50U8+ZKC8dHh62V9hPXS0J9dUlqmY=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsYqlVscCY0jLMFGWnoaRfukLGr7RNSp8EAp kRYnaiIvy2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrGAAKCRCOsFbVPuyx LTnLD/41P1yEv533Ub6kjV8qPGYFc1ZRSHXjND1q9mmJ0/euPcuO3kCd4Fjuoc6aadkkmeqLcRV /uFTHuIZTPLpCmZpeyOeuVZR4z8k6sGkSw4bM5extBK6nDYBJPt1YlS2HgrZlnTOp4kunOzCNVI +8MKxkqzy9LW2mCy/+tTYVd8fpwIei57xu7xpn2nvoiZ7gv1qZSAs4HOSYSoqoWx0teFGJLOq7z bagjdOHx1QiokC2NgtHZRQ4pmJCTV2cZCO6RL3HRp78wjVJ/sTuWK5Y/hDsT86zOOGzF+ziptUF WNcEjY2sgYSxX1WBKFVFF5qE0VwGL5nu9qucBsLrHgQytJFqqkfNJkONmlIxo9spU+xhnBWOsZc jrxogvWwKEw9SvywDU9UgT/dX2ca0cQx+m3Gb8P+rghKAoKW9lo0ptB/Ck4mYbdG9TqdJPft9Lf 131V5Z8X2VGccBom8BMkKugFbIKpqb4s6sJvA74931uJq4Sw9rJmdvHekgK3tNG5ziW30PaSEMP 63MDhkiN77Q2UmQRDmJj8QZNMVShljFxwAWZAMZ0S2oYfWfiTTwQ0PaWZ7Z7OeVh9FhJS2ygNSt 8/s6OFy+2p6Geux3fjZ4UNRmyOD4E3+HcEaTI5GmPUsY5iFqzmInpbHkoHBmVeYgDToWSRYhHfw oAHtV4/Da0
 IbBGA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the iomap changes for this cycle:

- Speed up 4k direct I/O reads

  The simple direct I/O read path only ever maps a single extent and
  never calls back into the filesystem on completion. So it doesn't need
  the relatively large struct iomap_iter. Use a plain struct iomap and a
  dedicated callback for it instead. This duplicates a bit of code in
  the ext4 and xfs callbacks.

  On a single core this improves performance by:

    ext4 / IOPOLL:  +4.77% to  +6.86%
    ext4 / IRQ:     +3.51% to  +7.73%
    XFS / IOPOLL:   +4.77% to +12.03%
    XFS / IRQ:      +8.74% to  +9.30%

  Since v7.4 the simple read path doesn't use the workqueue set up by
  sb_init_dio_done_wq() anymore so stop calling it there.

- Initialize optional ioends in the core iomap code

  Move the initialization of the optional ioends that filesystems
  overlay on the bio for direct I/O and buffered reads into the core
  iomap code. Currently only xfs uses them and it initializes them
  itself. Filesystems now request an ioend by setting the new
  IOMAP_SUBMIT_F_IOEND flag in their read or direct I/O ops. This
  prepares for passing file data checksums from iomap to the filesystem
  in the ioend which xfs will implement soon.

- Cap direct I/O reads at the last block of the file. A read that
  crossed EOF kept its full length. So we still processed the bytes past
  i_size and zeroed the caller's buffer for any holes in that range only
  to revert all of it afterwards. For a user-backed iterator the read
  could also fail with EFAULT instead of returning the bytes it did
  read.

- Allocate struct iomap_folio_state with __GFP_RECLAIMABLE as its
  lifetime is tied to the page cache folio it belongs to. On an arm64
  Android device with 16k pages this moves about 102k objects (~6.3 MiB)
  from SUnreclaim to SReclaimable.

- Export iomap_bio_read_folio_range_sync() so exfat can use it in its
  own ->read_folio_range() handler.

- Fix kernel-doc warnings in iomap.h.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

This conflicts with mainline:

diff --combined fs/iomap/direct-io.c
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@@ -1059,7 -1062,7 +1065,7 @@@
  	}
  	bio->bi_end_io = iomap_dio_simple_end_io;
  	submit_bio(bio);
- 	trace_iomap_dio_rw_queued(iomi->inode, iomi->pos, iomi->len);
+ 	trace_iomap_dio_rw_queued(inode, pos, count);
  	return -EIOCBQUEUED;

  out_bio_release_pages:


also here:

diff --cc fs/iomap/direct-io.c
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@@ -64,11 -64,26 +64,18 @@@ static struct bio *iomap_dio_alloc_bio(
  static void iomap_dio_submit_bio(const struct iomap_iter *iter,
  		struct iomap_dio *dio, struct bio *bio, loff_t pos)
  {
 -	struct kiocb *iocb = dio->iocb;
 -
  	atomic_inc(&dio->ref);

- 	if (dio->dops && dio->dops->submit_io) {
- 		dio->dops->submit_io(iter, bio, pos);
- 		return;
 -	/* Sync dio can't be polled reliably */
 -	if ((iocb->ki_flags & IOCB_HIPRI) && !is_sync_kiocb(iocb)) {
 -		bio->bi_opf |= REQ_POLLED;
 -		WRITE_ONCE(iocb->private, bio);
 -	}
 -
+ 	if (dio->dops) {
+ 		if (dio->dops->submit_flags & IOMAP_SUBMIT_F_IOEND) {
+ 			iomap_init_ioend(iter->inode, bio, pos,
+ 					iomap_ioend_flags(&iter->iomap) |
+ 					IOMAP_IOEND_DIRECT);
+ 		}
+ 		if (dio->dops->submit_io) {
+ 			dio->dops->submit_io(iter, bio, pos);
+ 			return;
+ 		}
  	}

  	WARN_ON_ONCE(iter->iomap.flags & IOMAP_F_ANON_WRITE);

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.iomap

for you to fetch changes up to 6d8ffa02ec5d16f1e8276561c844627683b59bf4:

  Merge patch series "always initialize ioends in the core iomap code v3" (2026-12-18 15:01:01 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.iomap

Please consider pulling these changes from the signed vfs-7.5-rc1.iomap tag.

Thanks!
Christian

----------------------------------------------------------------
Chi Zhiling (1):
      iomap: export iomap_bio_read_folio_range_sync()

Christian Brauner (2):
      Merge patch series "speed up 4k dio reads by up to 12% v4"
      Merge patch series "always initialize ioends in the core iomap code v3"

Christoph Hellwig (4):
      iomap: don't call sb_init_dio_done_wq from the simple dio read path
      iomap: don't use struct iomap_iter for simple dio reads
      iomap: factor out a iomap_read_submit helper
      iomap: move optional ioend initialization to the core

Kelvin Zhang (1):
      iomap: mark iomap_folio_state allocations as __GFP_RECLAIMABLE

TAKANO Mitsuhiro (1):
      iomap: fix kernel-doc warnings in iomap.h

Zizhi Wo (1):
      iomap: cap DIO reads at the last block of the file

 fs/ext4/file.c         | 35 +++++++++++++++++-
 fs/ext4/inode.c        |  1 -
 fs/iomap/bio.c         |  4 +-
 fs/iomap/buffered-io.c | 23 +++++++++---
 fs/iomap/direct-io.c   | 57 ++++++++++++++++++-----------
 fs/iomap/internal.h    | 15 ++------
 fs/iomap/ioend.c       |  1 -
 fs/xfs/xfs_aops.c      |  5 +--
 fs/xfs/xfs_file.c      | 57 +++++++++++++++++++++++++----
 fs/xfs/xfs_ioend.c     | 14 +++----
 fs/xfs/xfs_ioend.h     |  3 +-
 fs/xfs/xfs_iomap.c     |  2 +-
 fs/xfs/xfs_iomap.h     |  4 --
 include/linux/iomap.h  | 99 ++++++++++++++++++++++++++++++++++----------------
 14 files changed, 218 insertions(+), 102 deletions(-)
