Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234335;
	b=pkO28pRLfneegABojU1jlOIiMkb1uheakov/IYF9e0xdUdN2zduLUA5OTauB4899JPhC
	 Dsph7H7/Gqx0hFhpemoknFysmZdBIA6G4dm/IGCL05HlNTsbENgGQb6xQNTIZTASUtQFV
	 aGYaSiSqXV1TdsaERYiNxe4Cx5rJ+F6HUnkExBIrYFM9W/KDf/1Nff8bNjLsGQXwyYDhk
	 zO9Fdq+L3aRJPF8pBFVS32rQPrfVJNfYcAyBepMdjtBJ+dNL3+5mtXCsQ3GUrpx+pZXno
	 TiqetLT9EJHYyoKvy9zVwIqlbMxqRI86Ma1fTQOUaDRp6+sLDvzz9isz7kBCQv+TOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234335;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gVy9fRE+DsQ9h5ItspiyouYnZWQXF6hN6ZpwlkFifXY=;
	b=v/sbMoDCZZExECFsjL+CzyqD10ZmMXsL11qzxa6Az6aERCtuB/g101OLMBe1zHLEh7pT
	 5r0IomxzYIp4Nm90NXmtGtkkvZVtpRfEVOlSZ4fFk7aQmw/t/dosx4AjYCqOZPqvxrulo
	 yEMRSgr2xfhdtPB3WWGlARvF2qFNDUNPc7+XxratpMG7DV6z9ogu6n/Gpz1cVsbVT5BoG
	 IWaNJrCkiHoO2kp30vKq7phz4BTg80yt2FHxUOotyvPRM/CP0PxPwwClC1rnzAQYJG0DX
	 54zm34G/a12pU8GjVICgBaKDB4PHhBioEj7TdK+FCHpMl6hTVMUfYCGbufaWiiCFmmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=kOsPSxjY;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85C2E606A6B7;
	Fri, 25 Dec 2026 21:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C2E606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=kOsPSxjY
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A2160C935D; Sat, 26 Dec 2026 06:32:13 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798234333;
	bh=XkESC67ftWM9e6ncWRf3GyIMbZVBGYR0c0eEOUrDJZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kOsPSxjYxWePPt9iiHdHAc1rHxHQhPQixPwu11wGtn9LI4DacpVG/pzvnMfDBhx2x
	 lHLaZ/J3yjlaIvI6yBvUZQR6G5Wv64vh+LjEMXeXL+vgt8YyYVVn9FOR+qA7bTZBIo
	 yqOGlsYK5sW6ecDh3z9dQo9gQ05KSMJzr+k4nSNweBRknmDwfe5rdhi146tzFTZjci
	 5NlwEV6O52Se2xMv1plCqTOAneH5/bUfqFexFV77BDQweeYAvYMiNooSXQVHnWFXdA
	 z3lgoZ6owzqtn6wCtfsIWDIcwiYhqbhsKAEWYh3VaaBvqh1Sd90Sdo8LK7j/zk9WbZ
	 xoaxc4UMULEMA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Ali Ahmet Memis <ali@iusegentoo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v3 5/6] ufs: let FreeBSD see that its soft updates journal is out of date
Message-ID: <20261226-ufs-suj-5-v3@snowrabbit.org>
Date: Sat, 26 Dec 2026 06:21:22 +0900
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

fsck on FreeBSD uses the journal of a filesystem with journaled soft
updates when the time stored with the journal is fs_mtime, and then does
not do the full check.  FreeBSD sets fs_mtime at each read-write mount.
ufs does not, so after a crash of Linux fsck recovers from a journal
that has nothing of what Linux wrote, and marks the filesystem clean.

Set fs_mtime when the filesystem becomes read-write, always to a later
time than it had, so that it does not come back to that of the journal.

With only fs_clean cleared, fsck_ffs -p of FreeBSD 15.0 used the journal
and marked clean all eight of the copies from the second patch, and
fsck_ffs -fn then found 154 to 225 errors in each.  With this it says

  Journal timestamp does not match fs mount time

goes on to the full check, and asks for a manual fsck.  This is about
fsck_ffs -p; I did not look at the background fsck of a filesystem with
soft updates only, or at gjournal.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v3: v2 only avoided the same time, and a mount and a remount within a
second of the time of the journal went T + 1 and back to T.
v2: "the copies from the second patch", which was the first.

 fs/ufs/super.c  | 26 ++++++++++++++++++++++++++
 fs/ufs/ufs_fs.h |  4 +++-
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index e5a7d6d1f..f56901777 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -595,6 +595,31 @@ out:
 	UFSD("EXIT\n");
 }
 
+/*
+ * FreeBSD's fsck takes the soft updates journal as current when the time
+ * kept with it is fs_mtime, and then skips the full check.  FreeBSD sets
+ * fs_mtime at each read-write mount; do the same, as the journal knows
+ * nothing about what is written here.
+ */
+static void ufs_44bsd_set_mtime(struct super_block *sb)
+{
+	struct ufs_sb_private_info *uspi = UFS_SB(sb)->s_uspi;
+	struct ufs_super_block_first *usb1 = ubh_get_usb_first(uspi);
+	struct ufs_super_block_third *usb3 = ubh_get_usb_third(uspi);
+	time64_t now = ktime_get_real_seconds();
+	__fs64 mtime;
+
+	/* Without these the place belongs to fields of the old superblock. */
+	if (uspi->fs_magic != UFS2_MAGIC &&
+	    !(usb1->fs_flags & UFS_FLAGS_UPDATED))
+		return;
+	memcpy(&mtime, usb3->fs_un2.fs_44.fs_mtime, sizeof(mtime));
+	/* Never go back, the journal can be of any time up to this one. */
+	now = max_t(time64_t, now, fs64_to_cpu(sb, mtime) + 1);
+	mtime = cpu_to_fs64(sb, now);
+	memcpy(usb3->fs_un2.fs_44.fs_mtime, &mtime, sizeof(mtime));
+}
+
 /*
  * FreeBSD keeps fs_clean at 0 and NetBSD at 2 or 0 while a filesystem is
  * mounted read-write, and at 1 otherwise, so that their fsck checks it after
@@ -614,6 +639,7 @@ static int ufs_44bsd_set_active(struct super_block *sb)
 				 &sbi->s_bdev_wb_err);
 	sbi->s_was_clean = clean == UFS_FSCLEAN;
 	usb1->fs_clean = UFS_FSACTIVE;
+	ufs_44bsd_set_mtime(sb);
 	ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
 	err = ubh_sync_block(USPI_UBH(sbi->s_uspi));
 	/* This has to be on the disk before anything else changes there. */
diff --git a/fs/ufs/ufs_fs.h b/fs/ufs/ufs_fs.h
index b8dc354ae..c5e9c6aab 100644
--- a/fs/ufs/ufs_fs.h
+++ b/fs/ufs/ufs_fs.h
@@ -937,7 +937,9 @@ struct ufs_super_block_third {
 			__fs32	fs_qfmask[2];	/* ~usb_fmask */
 		} fs_sunx86;
 		struct {
-			__fs32	fs_sparecon[50];/* reserved for future constants */
+			__fs32	fs_sparecon[23];/* reserved for future constants */
+			__fs32	fs_mtime[2];	/* last mount or fsck time */
+			__fs32	fs_sparecon2[25];/* reserved for future constants */
 			__fs32	fs_contigsumsize;/* size of cluster summary array */
 			__fs32	fs_maxsymlinklen;/* max length of an internal symlink */
 			__fs32	fs_inodefmt;	/* format of on-disk inodes */
-- 
2.54.0 (Apple Git-157)

