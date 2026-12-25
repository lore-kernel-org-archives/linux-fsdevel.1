Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234324;
	b=g6dfCzraaHvvIos4RD97oVa1sEBu46FA7tTXaAfP0tGNspPo6Zld9K2nOSohurUDSI1o
	 7t68bede0mAUFJwXnRr1EgR14Av9PCoo8FQje2ya/IdIwPW/gL9sRQh7P9gv1YJJpi12W
	 WDX9JW5a3Zxlka3A5S1TIn4Dl2HSykIkTPHp9GDpu8UmX3oV/qmuq6Nat9MXh8om7ld7X
	 3oKPEHmqPyiHmlqmBW812aFBsLfJlZtcF0cnFe5uRTw3OkOGd5Rbz8JgOrH47iyiwiStC
	 Hy/yTfh2jv+eK1RTiZU7m0RMDE/LxAMeM3YDlEKxjnfvAmFbomJVj+fFC3lUK0pp9Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234324;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yWuGw6uGYfaGy1oaqfroz4gfrQvfvGF4SZEbFKT4zgE=;
	b=n62BHkPDUEenj3NK8dFRCxZ8yv3NIAitoXuv+METP8Oef0calLJcDgIOyrFRIx+V86GU
	 D8+psIZD/r6m/9nbckmqbf1SB9RtyznVWQfxZKwLvqt/CDfX8s2MGjb5lYDvHJTUJYqx7
	 ZztBEFW9Q3amhg5vflm4xMYS6hjK38ovaIn7couOn4NaDMHQDTs0T/xxDz0Lz0Vzlk4XJ
	 h95Kh7VZTaTiFqQwevkCfKGa5SPVqeYREXnZf3wBUUtnTGVrUGylFEqQY1Db5xivQFNc/
	 DYSkf0mVqnLQzfnYSF1iVRz3Xgh5fZ7r9IdinM1xcbgROClkKN6GWkx4m3IH/PYLFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0ehO1uTK;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E675E606A31F;
	Fri, 25 Dec 2026 21:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E675E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0ehO1uTK
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 2707AC9358; Sat, 26 Dec 2026 06:32:03 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798234323;
	bh=v/3C5TdhtjkBJIoe0Paa5F8kofFxW5fJ+/jZoLm5gnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=0ehO1uTKSYY8Q5s1Bx7VyxDkojYI0FW3YEuyMWbR0cNsXVroYcUnDJjLfTfU18340
	 919EcorG3l8lRlUqnJ1Zy8Rl44ahR8SDJJ2hAjJDDVm/psW2nRJDalebI1LqaWBnEM
	 /f9yEa5LFcG7Maj5YZHpanLRQXls6n0bBuOYx5dpv5BiyqTB/Mm10Ml2c0J4qzLxmQ
	 OQhLLcwDejezmc2rqohcxYcQ97a5mm4zoCo3IGvW4GC40lDBD+S86kJffnZtggVU8D
	 nsnefkWs/XORucBcvhCz3uCA8N6QSFKMYGyBU6CK1inReHC7qGBn35R6IRMAuE71iw
	 aDfidrDGiEd0A==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Ali Ahmet Memis <ali@iusegentoo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v3 0/6] ufs: fs_clean and fs_mtime of a 44bsd filesystem that is read-write
Message-ID: <20261226-ufs-suj-0-v3@snowrabbit.org>
Date: Sat, 26 Dec 2026 06:21:22 +0900
In-Reply-To: <20261223-ufs-suj-0-v2@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

After Linux crashes with a FreeBSD UFS mounted read-write, fsck_ffs -p
of FreeBSD 15.0 takes the filesystem for clean and skips it, and
fsck_ffs -fn then finds many errors in it.  ufs leaves fs_clean at 1
while the filesystem is read-write.  The v1 cover letter has the
details and the numbers.

sashiko had more comments on v2, and they were a great help: v2 still
marked a filesystem clean in several cases where it should not.  I could
see each of these with v2:

 - after SysRq-u, with an unlinked file open.  fsck_ffs -p skips the
   filesystem and fsck_ffs -fn finds the lost file.
 - after a failed write that an earlier sync had already reported.
 - when a reader finds a bad directory during the remount to read-only.
   This one was worse than without the patches: fs_clean became 1 where
   it had been 0xff, and the next mount was read-write.
 - when the superblock could not be written at mount.  It went on
   read-write with fs_clean still 1 on the disk.
 - fs_clean went out without a flush, so that a power loss could keep
   the 1 and lose the writes before it.
 - fs_mtime went back to the time of the journal after a remount within
   the same second.

v3 leaves fs_clean at 0 in the first three, refuses the mount in the
fourth, flushes around fs_clean, and always moves fs_mtime forward.
Patch 3 is new, for blocks that could not be read; I found those while
looking at the write errors.

I ran all of these on next-20261221 as it is, with v2 and with v3, with
KASAN and lockdep, on UFS1 and UFS2 made by FreeBSD 15.0 (with journaled
soft updates, the check hashes turned off) and by NetBSD 11.0 (without a
log), and looked at the results with the fsck_ffs of each.  With v3
fsck_ffs -p skips none in which fsck_ffs -fn finds an error, and it
still skips the filesystem after an ordinary unmount or remount to read-
only, where there is nothing to find.  The tests of v1 give the same
results as before.

v2: https://lore.kernel.org/all/20261223-ufs-suj-0-v2@snowrabbit.org/
v1: https://lore.kernel.org/all/20261127-ufs-suj-0-v1@snowrabbit.org/

Showta Ishizaki (6):
  ufs: do not leave the superblock work running at unmount and remount
  ufs: clear fs_clean of a 44bsd filesystem while it is read-write
  ufs: leave fs_clean at 0 when an inode or an indirect block cannot be
    read
  ufs: do not take a filesystem NetBSD has mounted for clean
  ufs: let FreeBSD see that its soft updates journal is out of date
  ufs: leave fs_clean of a 44bsd filesystem at 0 after an error

 fs/ufs/dir.c    |   3 +
 fs/ufs/inode.c  |   7 +-
 fs/ufs/super.c  | 192 +++++++++++++++++++++++++++++++++++++++++-------
 fs/ufs/ufs.h    |   3 +
 fs/ufs/ufs_fs.h |   4 +-
 fs/ufs/util.c   |  10 ++-
 fs/ufs/util.h   |   2 +-
 7 files changed, 190 insertions(+), 31 deletions(-)

-- 
2.54.0 (Apple Git-157)

