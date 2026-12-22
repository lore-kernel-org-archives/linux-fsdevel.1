Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957767;
	b=1rsTLq2MH0uaxARyLpqisyR+52BL0Ou6CcBrjp6GCHoyrFO3IEjXInv/Z1d/FhhFZxq1
	 66FgNy9RyylSluqRfE4BEJPMwiC4tbt4l2bQBPNLeQMSq/KYSDxwnG1I7onGteShfqcCx
	 foXanx/zXyZQrHoyc5E4Jk3OlDzV9KCfe3s3NIL8seR8EBcwBTK2khn5ObGfsOjjv6MpU
	 pRp2WNtSNU2puGDsSwifJtNcpAA4SmI54QsRxKFVIaoW2hPn8FzqcDSO3Ulijbe3Ut7Mr
	 +fVLElbw4W/ln5GYzicK4TOxjwx/d6k0GkquU0SColVTvRFL41hJWP1tWHy0n/0tdiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957767;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:To:Cc:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RB5tY6WPgjNlawGfoYJg9SP6zJs2xUjqiQ/Zk/04QA8=;
	b=NV8wh4umESlcSydJODu2wmv98Z6GJ5WGeVjDh6YsTWn5slnlbVc8vwHFFh4it3aqXkCh
	 MIJBQ/0MUhQe9K0dgmmed5SqTa6F6EzX9P+xdeY/yY4xsHFnOwNE5QN7XgPgWTvv2uz1K
	 h8PQePHawT7JeE44MQzT+x1MBzERtXqGbZo8lfLJQRuvqAgNKL/MgGoqZy+NpxfICOuZd
	 U7UzC5AsiXrRPIZxThTEr0G7CX1XrpsYa4ycj4J84AsWCyt19vJGmeP2zZ3oiwLXOPly0
	 /ShLhvgCRgHzjDRcnNEEK5xKNzwfUZggo9fjUh/0YOgGjN9w+7HQmBrw2Ga1zeXaTkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=ENtW4azu;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DB10606A6AD;
	Tue, 22 Dec 2026 16:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB10606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=ENtW4azu
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id CD33FC9358; Wed, 23 Dec 2026 01:42:39 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797957759;
	bh=iCXnnnpEy/fKuFvhX173RZSrPf2MpIM6ZndoyAr4j/8=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References:From;
	b=ENtW4azuDhusx/6MnLEh2+3IYvmDepHrePtIWEKZbRE69/MZKj/js+OoGefiZeyXK
	 GiPWFhp8kp60cAMpIlLwaqIKHIIhO6h80PzbUlHoTXjV36blivXvdsbl3jTpqbw97R
	 sgVdEIl7Ce12GKAtATRozrnqI4gBCbpyakNvfJEKur31RkPra6nRBzjFjfkkaNpcuC
	 4Maoy4walWamOtd/OPSJ3pzaITp0EvEbacpuRrAyQKFzovuwidFjlG78LVb1aGdxgI
	 f3SOlxyIVTWfY/e09Vbh/6CxI0LVFH653tlFWvERr7AN2qi4Q4gOonLZRN5GF/5tr2
	 qVk+p5jh4E6fg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Wed, 23 Dec 2026 01:32:47 +0900
Subject: [PATCH v2 2/5] ufs: clear fs_clean of a 44bsd filesystem while it is
 read-write
To: Alexander Viro <viro@zeniv.linux.org.uk>,
    Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
    Ali Ahmet Memis <ali@iusegentoo.com>,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Message-ID: <20261223-ufs-suj-2-v2@snowrabbit.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FreeBSD has fs_clean at 0 and NetBSD at 2 while a filesystem is mounted
read-write, and they set it to 1 at unmount, so that fsck checks it
after a crash.  ufs leaves it at 1, and after a crash of Linux
fsck_ffs -p on FreeBSD does not look at the filesystem:

  /dev/md0: FILE SYSTEM CLEAN; SKIPPING CHECKS

Set it to 0 when the filesystem becomes read-write, and to 1 when it
stops being so and the rest is on the disk, if it was 1 to begin with.
One that was not clean and was made read-write with remount stays not
clean, as it does on the BSDs.

I copied the disk under a mounted filesystem while files were created,
renamed and removed on it, and ran fsck_ffs of FreeBSD 15.0 on the copy.
The filesystems were UFS1 and UFS2 with journaled soft updates, the UFS2
with its check hashes turned off, as Linux does not keep them and fsck
stops there first.  Without the patch fsck_ffs -p skipped all eight
copies, and fsck_ffs -fn found 161 to 224 errors in each.  With it none
was skipped.  After an unmount or a remount to read-only fsck_ffs -fn
finds nothing.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: the work is stopped by the previous patch before this writes
fs_clean.

 fs/ufs/super.c | 53 +++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/ufs/ufs.h   |  1 +
 2 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index cfc30345a0..c79b5e8e8f 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -599,6 +599,51 @@ out:
 	UFSD("EXIT\n");
 }
 
+/*
+ * FreeBSD keeps fs_clean at 0 and NetBSD at 2 or 0 while a filesystem is
+ * mounted read-write, and at 1 otherwise, so that their fsck checks it after
+ * a crash.  Use 0 here.
+ */
+static void ufs_44bsd_set_active(struct super_block *sb)
+{
+	struct ufs_sb_info *sbi = UFS_SB(sb);
+	struct ufs_super_block_first *usb1 = ubh_get_usb_first(sbi->s_uspi);
+
+	if ((sbi->s_flags & UFS_ST_MASK) != UFS_ST_44BSD)
+		return;
+	sbi->s_was_clean = usb1->fs_clean == UFS_FSCLEAN;
+	usb1->fs_clean = UFS_FSACTIVE;
+	ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
+	ubh_sync_block(USPI_UBH(sbi->s_uspi));
+}
+
+/*
+ * Nothing here has repaired a filesystem that was not clean to begin with,
+ * so leave it to fsck.
+ */
+static void ufs_44bsd_set_clean(struct super_block *sb)
+{
+	struct ufs_sb_info *sbi = UFS_SB(sb);
+	struct ufs_super_block_first *usb1 = ubh_get_usb_first(sbi->s_uspi);
+	int err;
+
+	if ((sbi->s_flags & UFS_ST_MASK) != UFS_ST_44BSD || !sbi->s_was_clean)
+		return;
+	/* Everything else has to be on the disk before it is called clean. */
+	err = sync_blockdev(sb->s_bdev);
+	/* The error has been reported; fs_clean stays as that left it. */
+	if (sb_emergency_ro(sb))
+		return;
+	if (err) {
+		pr_err("(device %s): not marking the filesystem clean, error %d\n",
+		       sb->s_id, err);
+		return;
+	}
+	usb1->fs_clean = UFS_FSCLEAN;
+	ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
+	ubh_sync_block(USPI_UBH(sbi->s_uspi));
+}
+
 /**
  * ufs_put_super_internal() - put on-disk intrenal structures
  * @sb: pointer to super_block structure
@@ -718,8 +763,10 @@ static void ufs_put_super(struct super_block *sb)
 	 */
 	cancel_delayed_work_sync(&sbi->sync_work);
 	/* NULL if a remount to read-only freed the cylinder groups */
-	if (sbi->s_ucg)
+	if (sbi->s_ucg) {
 		ufs_put_super_internal(sb);
+		ufs_44bsd_set_clean(sb);
+	}
 
 	ubh_brelse_uspi (sbi->s_uspi);
 	kfree (sbi->s_uspi);
@@ -1251,6 +1298,8 @@ magic_found:
 		ret = -ENOMEM;
 		goto failed_cg;
 	}
+	if (!sb_rdonly(sb))
+		ufs_44bsd_set_active(sb);
 
 	UFSD("EXIT\n");
 	return 0;
@@ -1315,6 +1364,7 @@ static int ufs_reconfigure(struct fs_context *fc)
 				ufs_set_fs_state(sb, usb1, usb3,
 					UFS_FSOK - fs32_to_cpu(sb, usb1->fs_time));
 			ubh_mark_buffer_dirty (USPI_UBH(uspi));
+			ufs_44bsd_set_clean(sb);
 		}
 		sb->s_flags |= SB_RDONLY;
 	} else {
@@ -1340,6 +1390,7 @@ static int ufs_reconfigure(struct fs_context *fc)
 			mutex_unlock(&UFS_SB(sb)->s_lock);
 			return -EPERM;
 		}
+		ufs_44bsd_set_active(sb);
 		sb->s_flags &= ~SB_RDONLY;
 #endif
 	}
diff --git a/fs/ufs/ufs.h b/fs/ufs/ufs.h
index 541566f5b5..86e045f207 100644
--- a/fs/ufs/ufs.h
+++ b/fs/ufs/ufs.h
@@ -26,6 +26,7 @@ struct ufs_sb_info {
 	unsigned short s_cg_loaded;
 	unsigned s_flavour;
 	unsigned s_on_err;
+	bool s_was_clean;	/* 44bsd: clean when it became read-write */
 	struct super_block *sb;
 	int work_queued; /* non-zero if the delayed work is queued */
 	struct delayed_work sync_work; /* FS sync delayed work */
-- 
2.54.0 (Apple Git-157)

