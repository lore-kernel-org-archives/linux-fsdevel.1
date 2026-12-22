Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957765;
	b=1FwH1mMlEmYimQ767fCigf00jy7bNvAdvewHDMQV3630s04ILnsoXGSmNDx3I18Yn7fK
	 C8zyuVBG/uGsiayK+ku+NsIGte9aHVjrR5MNtj8cMOsLDbrR27LGFAJ+WzSx79rFBLfEI
	 6HarxLg83g25F3ORa52Yz81gnKF672tm1YtGhYwv2boPEGsCVkZaam8FhdNEvPem1J5XW
	 dBA5ZXrnCN9/oTyn+nuMuYaVNyImSj6z5CSig3Jh+CMZaEHvyJZEdc6E6pUZ2LW0GxVWs
	 JkAzSOHPoWKxECmvhh5iPWjnucKzpo/Gnhij1yl5jxVxe6JJFSRPKEl6fecOoNosUtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957765;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:To:Cc:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PIbTvMiZvYd1plQRXAlbUC8cPkEGtWsPzFP2bNRnLWA=;
	b=qNvgIHF2QUXC0ezB7u84cbYk90ALZ+xCdsctomuJld5f2SDkrgip/W0UlAPwmimtO4rg
	 8hx2/ZtMZL1IxcMj/uNX58DZuCh0F49+9srawXhcyV0Al9buqia3beZjiJdzDpuyscmY+
	 NF694t+8FjHzGEzUruz7q0RnkJSideDT1eqdzarpfzc7Z4X+pMml6fGw9d1bNFJu+RsmU
	 BE9ixoCZF1cSDpOWdT+ziosUIAgegY/mIXQ+Dy7Vb4h0olR0F5Q8tFDNSy2lavq6+UG3P
	 sneTR7MM/bSnfiSRUg7lPcM2BUCEfqKR+hxlCyON6zyQ01SiUTAGRoiAkXYPBSFOOuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=SeBDylR1;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAA94606A685;
	Tue, 22 Dec 2026 16:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA94606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=SeBDylR1
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 04196C935B; Wed, 23 Dec 2026 01:42:44 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797957764;
	bh=iB3fgKP2mQnQBPyHM8ltME4YqVdj2iiUSseq7quzY20=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References:From;
	b=SeBDylR15mZ4y3lK9cWH5QYfHD63bSJqEu7AEz4rhhe7cfDlftCZBM70klxm9byIw
	 s5fDGZOQgoXIdq+KZCjPPFPMeMsZ2vANo2bdR0gHcZxVzYhmf9ieRq0F20NG5Qaofd
	 Ov10T9vUF3/Y42z/zIZAf/J+nmHS2vbRl1RpNMWjooLzuZQfsUqPSPXRJ63W0qYk30
	 64VKJ0CfwnFi8FZ06CVT2GfGouHjxeWprH3biCL+QyXam2insyFqwVPq4flTNOcIah
	 QFa1GHkd2meHqojPdEI2w1zDnlfnleMOQUDnVPcKVpLlBWns7ZBRKYiEUK4ichn20o
	 +tOD4tArr4ecg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Wed, 23 Dec 2026 01:32:49 +0900
Subject: [PATCH v2 4/5] ufs: let FreeBSD see that its soft updates journal is
 out of date
To: Alexander Viro <viro@zeniv.linux.org.uk>,
    Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
    Ali Ahmet Memis <ali@iusegentoo.com>,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Message-ID: <20261223-ufs-suj-4-v2@snowrabbit.org>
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

fsck on FreeBSD uses the journal of a filesystem with journaled soft
updates when the time stored with the journal is fs_mtime, and then does
not do the full check.  FreeBSD sets fs_mtime at each read-write mount.
ufs does not, so after a crash of Linux fsck recovers from a journal
that has nothing of what Linux wrote, and marks the filesystem clean.

Set fs_mtime when the filesystem becomes read-write.

With only fs_clean cleared, fsck_ffs -p of FreeBSD 15.0 used the journal
and marked clean all eight of the copies from the second patch, and
fsck_ffs -fn then found 154 to 225 errors in each.  With this it says

  Journal timestamp does not match fs mount time

goes on to the full check, and asks for a manual fsck.  This is about
fsck_ffs -p; I did not look at the background fsck of a filesystem with
soft updates only, or at gjournal.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: "the copies from the second patch", which was the first.

 fs/ufs/super.c  | 26 ++++++++++++++++++++++++++
 fs/ufs/ufs_fs.h |  4 +++-
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index fc4e462488..0a9a1abd5f 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -599,6 +599,31 @@ out:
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
+	if (now == fs64_to_cpu(sb, mtime))
+		now++;
+	mtime = cpu_to_fs64(sb, now);
+	memcpy(usb3->fs_un2.fs_44.fs_mtime, &mtime, sizeof(mtime));
+}
+
 /*
  * FreeBSD keeps fs_clean at 0 and NetBSD at 2 or 0 while a filesystem is
  * mounted read-write, and at 1 otherwise, so that their fsck checks it after
@@ -613,6 +638,7 @@ static void ufs_44bsd_set_active(struct super_block *sb)
 		return;
 	sbi->s_was_clean = usb1->fs_clean == UFS_FSCLEAN;
 	usb1->fs_clean = UFS_FSACTIVE;
+	ufs_44bsd_set_mtime(sb);
 	ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
 	ubh_sync_block(USPI_UBH(sbi->s_uspi));
 }
diff --git a/fs/ufs/ufs_fs.h b/fs/ufs/ufs_fs.h
index b8dc354ae9..c5e9c6aab5 100644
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

