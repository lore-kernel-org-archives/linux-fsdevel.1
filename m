Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458173;
	b=pcvwTAnQJMKaiDRQWUVMpC87bqjuVeO6/rYS+sU8+o2/vRjMrkhf/09ZcnHEU2mhWiaW
	 hlb1OHr1OO12WefK5ZPUUWStaETbv5SRDsoamUXmUm9sq377KXoHGk1KL+8nnjGhGS2qk
	 OhtIr3xq5pcl8goRp0fNAowZylF/mZUiUoVMXSnx590Mp7RGOjpGvkkg+XuBISOTdn7uS
	 c/deegpNBR+a1wupus2dEnehw5zWpuxWjTvigs2/JLidMSVNjHr6+g/9zIVcpG89UIqPO
	 841Hi7fedz6NQFjydw9JMYxnPlO2b9ukJPTZRIgq1AD0zU36In8E9xwOzYmP6ntBTwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458173;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xwOhBqzVXy0gNreyzc+eiw+b05KjOnvjPuGj3dVKwkk=;
	b=fYffl+1muVjHEiWr34xwRLcsGWbH1G5+Gt9z00xgIvRODCb4XQ1QWu+JngjLGfcsANP9
	 SXU23LidLJbnBhoXPFmAL3xVQKwRNupbTQ2Hs5YL8N/kPSw8qReZWzjoJ10roSiqv33Ms
	 T/oTQR23bwirM72hZYtzUbN0L2fDLav6698e57A2QzkPqsJ9fQYDKw92F+KmFAd8AKrPe
	 e+yu4hqG7WV/JoN9PRR/t8mKShQc4LZdbWwyJ6xVN497VUt5GDPiDJHxNmb9l/flfMNLe
	 2ad5ekXAASSatiNRW2PlW65VVDeN3ciidCC7AJ8tX29SQ8lhMfnFI8nDYO1fHTK7PkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=RIWAqIfD;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 237A2606A6B8;
	Mon, 28 Dec 2026 11:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237A2606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=RIWAqIfD
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 3F0F8C935D; Mon, 28 Dec 2026 20:42:52 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798458172;
	bh=0Zi994avl+rvUCUdBY18cG0iTmK4cmYfKERP53Z8qAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RIWAqIfDFPSKNoTFh6EzCFOIHubOPDWuGDeIDm4Hl7u3Ge9ypdGKrg+mdHrb7glMN
	 HORw4seyE06Wlhju/4RGJvWrGUgADNLK4i+7747SGYwVPgCgdCr3M8I0PiaWcE4lJs
	 1+bqWePy+iQHkgQlfwCgbSl1oPneZQsyMfUYgnNQACbkk4io6V+6/eElLI1zahmsEa
	 Qa0r7bVVrsR5CT22lP/dl0H1EziEIJ8EreG5ZoVk+WL3Ix3AKk73W6zYe+qR3pWnwy
	 kaKevOFqp/0CGsIFdfgh68Y3DSo0qKK6lQEGvGN/L/XGUKxHlLOiIQXDm7MDP+G7zv
	 J3dowivUCmrrA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Ali Ahmet Memis <ali@iusegentoo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 5/6] ufs: let FreeBSD see that its soft updates journal is out of date
Date: Mon, 28 Dec 2026 20:42:44 +0900
Message-ID: <20261228-ufs-suj-5-v4@snowrabbit.org>
In-Reply-To: <20261228-ufs-suj-0-v4@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
	<20261228-ufs-suj-0-v4@snowrabbit.org>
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

goes on to the full check, and asks for a manual fsck.

This does not help a filesystem with soft updates only, or one with
gjournal.  With fs_clean at 0 FreeBSD mounts the first read-write and
leaves the check to the background fsck, which is too late for the errors
Linux leaves.  On the second fsck_ffs -p only looks for unreferenced
inodes and marks it clean.  Both are left for another patch.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v4: put fs_mtime back too when the superblock cannot be written.
v3: v2 only avoided the same time, and a mount and a remount within a
second of the time of the journal went T + 1 and back to T.
v2: "the copies from the second patch", which was the first.

 fs/ufs/super.c  | 30 ++++++++++++++++++++++++++++++
 fs/ufs/ufs_fs.h |  4 +++-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index 2cf1021e6..4378579b7 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -596,6 +596,31 @@ out:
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
@@ -605,7 +630,9 @@ static int ufs_44bsd_set_active(struct super_block *sb)
 {
 	struct ufs_sb_info *sbi = UFS_SB(sb);
 	struct ufs_super_block_first *usb1 = ubh_get_usb_first(sbi->s_uspi);
+	struct ufs_super_block_third *usb3 = ubh_get_usb_third(sbi->s_uspi);
 	__s8 clean = usb1->fs_clean;
+	__fs32 mtime[2];
 	int err;
 
 	if ((sbi->s_flags & UFS_ST_MASK) != UFS_ST_44BSD)
@@ -615,6 +642,8 @@ static int ufs_44bsd_set_active(struct super_block *sb)
 				 &sbi->s_bdev_wb_err);
 	WRITE_ONCE(sbi->s_was_clean, clean == UFS_FSCLEAN);
 	usb1->fs_clean = UFS_FSACTIVE;
+	memcpy(mtime, usb3->fs_un2.fs_44.fs_mtime, sizeof(mtime));
+	ufs_44bsd_set_mtime(sb);
 	ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
 	err = ubh_sync_block(USPI_UBH(sbi->s_uspi));
 	/* This has to be on the disk before anything else changes there. */
@@ -624,6 +653,7 @@ static int ufs_44bsd_set_active(struct super_block *sb)
 		pr_err("(device %s): cannot mark the filesystem active, error %d\n",
 		       sb->s_id, err);
 		usb1->fs_clean = clean;
+		memcpy(usb3->fs_un2.fs_44.fs_mtime, mtime, sizeof(mtime));
 	}
 	return err;
 }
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

