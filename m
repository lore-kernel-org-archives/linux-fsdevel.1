Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464640;
	b=Y33+6RqK/TsZt4yTXA2JV8QhhEGJKsfyy2+URd3mXVeXhGXBoCWIkNSUACpCF3kmO2RQ
	 Bm4wWqz4o0ObiTJuCplrsB0NQMXXc0lI7j75VRpL6hurLuQDQ8WltaP0wp8OKWPa89oGp
	 U0StpOazPsbpKvHvQGH3URSMMf5TfHtpNdUd88NvsRD6sfrMaImICgP6qhOO1P/QI58qa
	 TTrrKH9LIfE8nZbrD4UtXJ73O2rXFGLTJoFtxSaU4RhKxSfh9h6Y6JRm0BSRnSz85dter
	 6/CHQB/qyoEwc1PrdWU1hIbnt2UFpqBRb/pOTMOqEoQD8j9DiTZB/5MnOJF8OFXGPRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464640;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sjCf/bCEcJZncv2w69cgl/zP/6qSfTGE2THiZwat/5Y=;
	b=e0Plsmh6ohwG1Q3shzimiWsmYHFHgQ6H7B6O5OztHcBa25iNo7n/O2dYp3rcv1Cq0Nl5
	 RoIB8xxQtWscRIWJ2qrAMecEXY8zR/FP9DpcPe5nhLqKRoVcop348McIntxTlHmQrYGU5
	 i18/hc1aPcv2AnPkqZEjnfg2jZKCgsWsI3AUs3IoF2CvnlO8AzHyQ4uKvUVhWl7QiSsMQ
	 +/YFmyR614c9PmoLqDtD1AZf/ohOv0y5inxTniBe7VmXbXzsQYkieMsIY/SjSwjWTwOPc
	 gemfRl+MorAb72VZeabZ8vAOo0WRFfxJCz+FspesMSXCgL2n+edblaUdak+Uj4Eta6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=acopDSbd;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74F77606A31F;
	Mon, 28 Dec 2026 13:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=acopDSbd
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id E5DF4C92FC; Mon, 28 Dec 2026 22:30:37 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798464637;
	bh=2ZpKiVCZr7K4rtwqzCud4IOx+ok8DLI20Q02gtZT6kA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=acopDSbddNHzThX0Kq0eapNY2m1ucVHTsjw9BMMr8POwOdwvTJffjhN7GSFEVRXkG
	 mr8CKHkxCXcEv9HCKhNP5Qc9sWPPIuMCQCA3hYQPb4shkZ9Hfu/Dx6M36KqNBNvM1c
	 BkTGvxlpYoMGDccr+Me2nEutasM3TI+oHsbVdN4+pWxAxdIZzbQ/+m/QgdAYVU5KnU
	 AbgaAAIBF3kkr5tDRYBY3QXLGz6zFoGcXneM6DUKZVV0nX0H8SX/WWlLz6VbP19zFe
	 oEuCBOkLJQp+vNSWrB/lObbjuHoOXe2cEl184Q7G/RrBk3r93gAH2FQ5041UF5pGlW
	 L7qM4MikIbMDw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Ali Ahmet Memis <ali@iusegentoo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] ufs: make FreeBSD check a filesystem with soft updates after a crash
Date: Mon, 28 Dec 2026 22:25:45 +0900
Message-ID: <20261228-ufs-needsfsck-1@snowrabbit.org>
In-Reply-To: <20261228-ufs-suj-0-v4@snowrabbit.org>
References: <20261228-ufs-suj-0-v4@snowrabbit.org>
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

With soft updates FreeBSD orders its writes so that after a crash the
only damage is blocks and inodes that are free but not marked so.  When
fs_clean is 0 it mounts such a filesystem read-write all the same, and
leaves the check to the background fsck.  With gjournal fsck_ffs -p only
looks for unlinked files, and marks the filesystem clean.

ufs does not write in that order.  After a crash of Linux the first
writes of FreeBSD can go to blocks that belong to files.

FreeBSD has a flag for a filesystem that needs the full check before it
is mounted read-write.  The background fsck sets FS_NEEDSFSCK when it
finds something that soft updates do not leave behind, and gjournal sets
it together with fs_clean 0 when its journal cannot be used.  Do the
same: set it with the write that sets fs_clean to 0, before anything
else changes on the disk, and take it away with the one that sets
fs_clean to 1.  When fs_clean stays at 0, after an error or because it
was 0 to begin with, leave the flag as well, and set it again when an
error during a remount to read-only takes the 1 back.  Leave it alone if
somebody else has set it.

Set it only with soft updates or gjournal.  NetBSD does not know the
flag, and refuses to mount a filesystem that has it.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
This goes on top of v4 of "ufs: fs_clean and fs_mtime of a 44bsd
filesystem that is read-write", which is where fs_clean gets the 0.

I copied disks while Linux was writing to them and gave the copies to
FreeBSD 15.0: 18 copies of UFS1 and UFS2 with soft updates or gjournal,
six of them from a real gjournal provider.  The UFS2 ones had their
check hashes turned off, as ufs does not keep them up to date.  With v4
alone it mounted all of them read-write.  Nine times it then panicked
with "ffs_valloc: dup alloc" while making new files, and on four of the
others files that were there before had changed.  With this patch it
refuses all 18, and mounts them after fsck_ffs -y.  I ran it with KASAN
and lockdep on x86_64, and without KASAN on i386 and s390x.

Two things to know about it.  After a crash of Linux, NetBSD refuses to
mount a filesystem from FreeBSD with soft updates until fsck_ffs -y has
run there.  And with gjournal the fsck_ffs -p of FreeBSD 15.0 crashes
when it sees the flag.  It writes nothing then and the filesystem stays
marked, so the boot stops and fsck_ffs -y has to be run by hand.  That
is a bug there.

 fs/ufs/super.c  | 47 +++++++++++++++++++++++++++++++++++++++++++++++
 fs/ufs/ufs.h    |  1 +
 fs/ufs/ufs_fs.h |  6 ++++--
 3 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index 365f46310..49c0325ca 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -269,6 +269,45 @@ static void ufs_print_cylinder_stuff(struct super_block *sb,
 
 static const struct super_operations ufs_super_ops;
 
+/*
+ * With soft updates FreeBSD mounts a filesystem that has fs_clean 0 read-write
+ * and leaves the check to the background, as all it expects are blocks and
+ * inodes that are not marked free.  With gjournal its fsck -p only looks for
+ * unlinked files.  Writes from here follow neither order.  UFS_NEEDSFSCK asks
+ * for the full check first.  Do not set it on others, NetBSD refuses to mount
+ * a filesystem with it.
+ */
+static bool ufs_44bsd_set_needsfsck(struct super_block *sb)
+{
+	struct ufs_sb_info *sbi = UFS_SB(sb);
+	struct ufs_super_block_first *usb1 = ubh_get_usb_first(sbi->s_uspi);
+	struct ufs_super_block_third *usb3 = ubh_get_usb_third(sbi->s_uspi);
+	u32 flags;
+
+	/* Without this the flags are still in the old place. */
+	if (!(usb1->fs_flags & UFS_FLAGS_UPDATED))
+		return false;
+	flags = fs32_to_cpu(sb, usb3->fs_un2.fs_44.fs_flags);
+	if (!(flags & (UFS_DOSOFTDEP | UFS_GJOURNAL)) ||
+	    (flags & UFS_NEEDSFSCK))
+		return false;
+	usb3->fs_un2.fs_44.fs_flags = cpu_to_fs32(sb, flags | UFS_NEEDSFSCK);
+	sbi->s_needsfsck = true;
+	return true;
+}
+
+/* Leave it alone if it was there before. */
+static void ufs_44bsd_clear_needsfsck(struct super_block *sb)
+{
+	struct ufs_sb_info *sbi = UFS_SB(sb);
+	struct ufs_super_block_third *usb3 = ubh_get_usb_third(sbi->s_uspi);
+
+	if (!sbi->s_needsfsck)
+		return;
+	usb3->fs_un2.fs_44.fs_flags &= ~cpu_to_fs32(sb, UFS_NEEDSFSCK);
+	sbi->s_needsfsck = false;
+}
+
 /*
  * SB_RDONLY needs s_umount, see sb_set_emergency_ro(). The superblock
  * marked bad goes out with the block device.
@@ -289,6 +328,9 @@ static void ufs_set_bad(struct super_block *sb)
 	spin_lock(&sbi->s_clean_lock);
 	if (!sb_rdonly(sb) && sb_set_emergency_ro(sb)) {
 		usb1->fs_clean = bad;
+		/* The remount can have marked it clean already. */
+		if ((sbi->s_flags & UFS_ST_MASK) == UFS_ST_44BSD)
+			ufs_44bsd_set_needsfsck(sb);
 		ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
 	}
 	spin_unlock(&sbi->s_clean_lock);
@@ -640,6 +682,7 @@ static int ufs_44bsd_set_active(struct super_block *sb)
 	struct ufs_super_block_third *usb3 = ubh_get_usb_third(sbi->s_uspi);
 	__s8 clean = usb1->fs_clean;
 	__fs32 mtime[2];
+	bool needsfsck;
 	int err;
 
 	if ((sbi->s_flags & UFS_ST_MASK) != UFS_ST_44BSD)
@@ -651,6 +694,7 @@ static int ufs_44bsd_set_active(struct super_block *sb)
 	usb1->fs_clean = UFS_FSACTIVE;
 	memcpy(mtime, usb3->fs_un2.fs_44.fs_mtime, sizeof(mtime));
 	ufs_44bsd_set_mtime(sb);
+	needsfsck = ufs_44bsd_set_needsfsck(sb);
 	ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
 	err = ubh_sync_block(USPI_UBH(sbi->s_uspi));
 	/* This has to be on the disk before anything else changes there. */
@@ -661,6 +705,8 @@ static int ufs_44bsd_set_active(struct super_block *sb)
 		       sb->s_id, err);
 		usb1->fs_clean = clean;
 		memcpy(usb3->fs_un2.fs_44.fs_mtime, mtime, sizeof(mtime));
+		if (needsfsck)
+			ufs_44bsd_clear_needsfsck(sb);
 	}
 	return err;
 }
@@ -698,6 +744,7 @@ static void ufs_44bsd_set_clean(struct super_block *sb)
 	spin_lock(&sbi->s_clean_lock);
 	if (READ_ONCE(sbi->s_was_clean) && !sb_emergency_ro(sb)) {
 		usb1->fs_clean = UFS_FSCLEAN;
+		ufs_44bsd_clear_needsfsck(sb);
 		ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
 	}
 	spin_unlock(&sbi->s_clean_lock);
diff --git a/fs/ufs/ufs.h b/fs/ufs/ufs.h
index 246baa298..26d2ae706 100644
--- a/fs/ufs/ufs.h
+++ b/fs/ufs/ufs.h
@@ -27,6 +27,7 @@ struct ufs_sb_info {
 	unsigned s_flavour;
 	unsigned s_on_err;
 	bool s_was_clean;	/* 44bsd: mark it clean when it gets read-only */
+	bool s_needsfsck;	/* 44bsd: UFS_NEEDSFSCK is from here */
 	errseq_t s_bdev_wb_err;	/* 44bsd: wb_err of s_bdev at that time */
 	spinlock_t s_clean_lock; /* fs_clean, ufs_error() against a remount */
 	struct super_block *sb;
diff --git a/fs/ufs/ufs_fs.h b/fs/ufs/ufs_fs.h
index c5e9c6aab..9ae75f297 100644
--- a/fs/ufs/ufs_fs.h
+++ b/fs/ufs/ufs_fs.h
@@ -329,10 +329,11 @@ struct ufs_csum_core {
  */
 #define UFS_UNCLEAN      0x01    /* file system not clean at mount (unused) */
 #define UFS_DOSOFTDEP    0x02    /* file system using soft dependencies */
-#define UFS_NEEDSFSCK    0x04    /* needs sync fsck (FreeBSD compat, unused) */
+#define UFS_NEEDSFSCK    0x04    /* FreeBSD: needs sync fsck before mount */
 #define UFS_INDEXDIRS    0x08    /* kernel supports indexed directories */
 #define UFS_ACLS         0x10    /* file system has ACLs enabled */
 #define UFS_MULTILABEL   0x20    /* file system is MAC multi-label */
+#define UFS_GJOURNAL     0x40    /* FreeBSD: gjournaled file system */
 #define UFS_FLAGS_UPDATED 0x80   /* flags have been moved to new location */
 
 #if 0
@@ -939,7 +940,8 @@ struct ufs_super_block_third {
 		struct {
 			__fs32	fs_sparecon[23];/* reserved for future constants */
 			__fs32	fs_mtime[2];	/* last mount or fsck time */
-			__fs32	fs_sparecon2[25];/* reserved for future constants */
+			__fs32	fs_sparecon2[24];/* reserved for future constants */
+			__fs32	fs_flags;	/* see UFS_FLAGS_UPDATED */
 			__fs32	fs_contigsumsize;/* size of cluster summary array */
 			__fs32	fs_maxsymlinklen;/* max length of an internal symlink */
 			__fs32	fs_inodefmt;	/* format of on-disk inodes */
