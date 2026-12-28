Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458170;
	b=YP2kW3IBTYVtm1/c6o8JnCCnffraU1rwkqlcQBQpMnwS6MsukpC1i+16A7rIhhr2SNd3
	 mvS7T5dRVnQYwgUY5QeW4Ixv0F559hCMQTWGTYM1LQBJUtrCE0fy2tpRxtNxG31tTyHp6
	 kSAEMWy7Jigqfp5ZVjcJ9MohIbrwLv/DyE9YCC2IhKVHgHO9L2WhhYeWntKK1YL5V0twq
	 6Ce15lA91T17nWrLgsqL4sh6xgylVE9ln1enp0fbtglafLXhwA2B2AAmZi4mlEd6l9U7r
	 1o/XBLi4OJVbJAa2Ueehq50uoSoIEUjSuddxUPR71eDAUcbkrKN/cP9STWyqWsz7R1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458170;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FwxVp0g29c01DCpItBlHx6NsEv+X7DbFRSDbvPRUi+s=;
	b=OtXP+N3tb/dc/yihdjzbsmR9V47/n5yvgrFB5naXIXkDG+CtKI67E88gxpDwEBaK/Mbw
	 ZCDBmODJRK80Y1t0zhKcJcvSgR2kVTDmnHU0yGezjDcHRMlSdgcZIG+L3z5Do6SSc4NFP
	 wCDHfAsDXOMEQiwGCDv7UnPmF2fGHG4489pNuAKIShYLC1UphQ/4YqbmL0n78r/3s9E2x
	 gzUDdkqmvzygvk9ybg7g6Po4+PzguftBSzPRt8jH/iHFt7IOiWMOntGAZGOVRTr1xkgVJ
	 wbIwNd3YBXgbDwDXFsiQaONXUyWDoTIFy30tpTWH9X77SogMDNfyGnKPcwjjeJS2YFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=dx4yLMzZ;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70735606A682;
	Mon, 28 Dec 2026 11:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70735606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=dx4yLMzZ
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C2B8CC92FC; Mon, 28 Dec 2026 20:42:41 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798458161;
	bh=zhBiaEPjAoDKPM9rvU7MpkLKLUBeOHcbjbtdqiJJWhw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dx4yLMzZYFh21Hv+Bpp7DPepKEQon7xhcZcEf/DUU5Aw2/kqLQ1xeOvlGXbvgZYR5
	 gUp1ZckzmrAa0p75nwV1B+5k2LIKn8wzsJbU1ioEFdt0qjEkclxlgO9Y6iKNJFPalk
	 AOaDu4sBWaMiGuEFCX846NDWvjD0+0C5MY3lZC/ncVPOMJUC1C0nxnL506Ac5pq5w+
	 vN+Bjepev33KsYjxcz6gKW9srYvHFxaWTfGjIoQIPcrz0xIfPQcHLiBFeU8kJPaaD7
	 BKGZNiyWrKcXbZs/H8OkvZtlDsq2SKxoLe8fMyjA77xF+GFhdiqYYS6VQGJGG0E7XB
	 9f70tkcz5fgxw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Ali Ahmet Memis <ali@iusegentoo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 0/6] ufs: fs_clean and fs_mtime of a 44bsd filesystem that is read-write
Date: Mon, 28 Dec 2026 20:42:39 +0900
Message-ID: <20261228-ufs-suj-0-v4@snowrabbit.org>
In-Reply-To: <20261226-ufs-suj-0-v3@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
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

The series does not solve this for a filesystem with soft updates but
no journal, or for one with gjournal.  After the crash FreeBSD still
mounts those read-write without a full check, and with some of my copies
it then panicked.  They need FS_NEEDSFSCK, for which I will send a patch
of its own.

Thanks to sashiko for looking at v3 as well.  The changes in v4 come from
that:

 - A reader can find an error while the remount to read-only marks the
   filesystem clean.  In v3 the 1 could then stay on the disk until the
   block device was written back.  With a delay added at that place it
   was there for 28 to 31 seconds.  The remount now writes the superblock
   again before it returns.
   One case is left, and there v3 did better in the end: a reader that has
   entered ufs_error() but gets the lock only after the remount has set
   SB_RDONLY.  v3 wrote the 0 with the writeback, v4 leaves the 1, and a
   later remount to read-write goes through.  By then it is an error
   found on a filesystem that is already read-only, and ufs does not
   write the superblock for those.
 - The flag that keeps a filesystem from being marked clean was written
   by several threads with plain stores, and KCSAN reports that.  They
   are WRITE_ONCE() now, and the reports are gone.
 - After an error the unmount does not flush the device once more for a
   filesystem it will not mark clean.
 - When the superblock cannot be written, fs_mtime is put back in memory
   along with fs_clean.

I ran the tests of v3 again on next-20261221, which is still the newest,
with KASAN and lockdep, on UFS1 and UFS2 made by FreeBSD 15.0 and by
NetBSD 11.0, and looked at the results with the fsck_ffs of each.  They
are the same as with v3 apart from the above.

v3: https://lore.kernel.org/all/20261226-ufs-suj-0-v3@snowrabbit.org/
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
 fs/ufs/super.c  | 207 ++++++++++++++++++++++++++++++++++++++++++------
 fs/ufs/ufs.h    |   3 +
 fs/ufs/ufs_fs.h |   4 +-
 fs/ufs/util.c   |  10 ++-
 fs/ufs/util.h   |   2 +-
 7 files changed, 205 insertions(+), 31 deletions(-)

-- 
2.54.0 (Apple Git-157)

