Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951219;
	b=GJVZiyUuQDG93DiTWzzjm7CdY92LqCWHF9r/narEx8gYnzboA6gbc8zHrEfPupMDvLIb
	 WwVitkKGftSOV2H6SjkZ1bbmvNubIWqNqZ/f9LjpBqnGv9rWpjK+G1f43jJi6zd45iDoW
	 A6svgbMkpk8/21dZcEDNehjn0NiYouaoQujLgfEnWOM8LxviHc/r2eOVcoc0EuhHzfagv
	 +iQTCi2relq3mvmYFUb4yZR3P3BaU25NYnGUAJr4Z3pdXKVTnyjeJ1M2aVFRW1cSA8ihG
	 9iCtibZSY9FKKjpOwlSlw8QeH5K5DngFylh0OmxZvrPD0fWAbuAAhU3g92hfHglyJGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3+7RYTTVeHXQ7xattJic/tsrYop9AxmlJHYD0bPGRKU=;
	b=qN1mW683HJooGX7bvzkAffaTWbYGs5vO7nWwLebH3MP0KJ4ksGZjcSbPQMAbFe4lbRoH
	 knRcRJ3kYtIZ216f0NfkUaamNPpi6fEu6tl0+MoL5u6QtEcvTn4E0vPoQX6sH+OWEbQsT
	 H5Td53jNSYpJXdus4qqdRuVJh6Yz1p2OnkeKZe/+2Fyw8q91ynHqEBjiU3NcB8T3TicSC
	 P4phLsh3Hz1pWcS4Crcl/YiK7vBarKMciWLgdiVm/VtoXIhMtxmcDoTUbprRcGWM+0CrY
	 wJ+yaVQ6b8Sf1+n0Hy17JiX3Htv7i68jR4IL5Q/yRlfjXys6rmw4iVEi4Qaru1dMwow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nsTjCaLY;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3368660A2606
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 01:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3368660A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nsTjCaLY
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5f67966adso3619177b3.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 17:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951218; x=1797556018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3+7RYTTVeHXQ7xattJic/tsrYop9AxmlJHYD0bPGRKU=;
        b=nsTjCaLYCZOdakhcjBVjf2NwKlQuxVA1NTY2kxXH28QmdmOQP63w2C+Z8k7oQ47+Pq
         GCaAZu+utrQREm0b5mkZx/URcUtTBn/FU7T6+eGsmpv/rVbrc7yqUkYCetD4PhVBGOrG
         Z4CQ028iAuQJkXORNuK/6GNLPcsVEYYX2EaaDD6QDuUnVdk5GFI3H3ib697j+uUDVK1O
         ieKruU464t+oFb8fsihK2Lixw4SXrzrMv4SAiGnNHl1b4gVoV/wytSw1aoi1232FxNER
         zinMylJfsxdeeEwklZMcsYrZHBk+WHd9vSLlvCo41/D0hXYCZnxS3m3Sc/DyF59n8sMT
         gUJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951218; x=1797556018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+7RYTTVeHXQ7xattJic/tsrYop9AxmlJHYD0bPGRKU=;
        b=NXLYO9sInwaQQUBSDJqmZe0ctzzEr/u+r2PfAR5R75Ltz6JnChVCn90ue7d4tMUqW/
         H0E//93Nw95jEnrX7mxtFxEOqkQAM1tE9Sb8rqPDeewABrs6mwRvBlJqF4RwdKSYmMH9
         Ys+lTHMnW9hctUqqZwlcyiC0+XQ06LOwJSrouf1Lg2dZyxFoSo9MSafw+/6Iqvw8ahhn
         +8kAzINQi8UZFNYtAKrm0D83kOBGNHSExj3x8JDRkXNmfkb22eETXhiZTjYQZx1P/ZR5
         us8nF+HUm7rnDaUBsXbj/5YiUokxX9oNS2S+cR2xItejR2OBZJOPNjzcFgs1okEZWqNd
         mo5Q==
X-Gm-Message-State: APuU4Z/N7+AFmfzgz3nFjVv4IbtlVl69R2yV8nx15/F9B2GpAoUpqyKA
	OvWHpe/ozT6NTIymbcUDuBksYWBTm+FTUJbEpKtDXDV7I9NOTrIYUjh98LOKU5xwvks=
X-Gm-Gg: AZFdTZd4/nrGEnl43P88raWsnM5lg6NpuZv5M8bQ16/ZiJvRG1ajhrWT2oBwVmuLGmt
	UasD8lSxpOTLIjc77PDGT9q8GGcvj5HR7opU+j7iaPMlxhmFtXAOsgUrJs2pbb58ZYhohCKtpPL
	HFD2dYuD6I0wYKmnZE00Ndjbq7z/LowZSq6vmP97q+iz5tSPaoHoGmZHrOg0l44thfV8eX62f3l
	nQszMFJ4uP6jhKDhuUdHP6JMuggp+Y2P3E2mouxUaUEip+tB59qeVAbDyGcFdqplRHe4k4wKHJs
	gl5CyWKOmTxLjdnZdPFJSDd77iWosLjA24zB8v7FCRjVwwUUAMeluVO6zgx8qWohNGqSZUmsNrP
	CKXpmtx9TxQXYEpqUgYB1NhhT0iAmh4UmH/NA39FXUHU9ofyzzPNzmWtoveDb4KD8zh2cmzR3uj
	RAG8Jexeg+eY7KPGVkeaO3/rzt+02hUKPre114EnE5sgOIZG8oprviu3JK/KC+NjP2QVISsQAiO
	jvBdbYKzTVVfS7fK1t5ijzYXJQtpMMLkZHvhekpbBEJd3uRF7I+rACq7nzP7rjnPt5xCbHHlhtd
	xcKwXp6p8dOmxJJAvCtrdijaiXKWUONRb/Kfbm/v7qd4O71jhtMwk6thOEDcDOjtPD/K7ShgfHP
	32oTbBxp5soI5g51wO2WQkugT9kbhu2SqD9pqKTzKWNRkfgyAViXjXFvy3LiprfpFBGPklwJ9m8
	bfqCOL3HW1sfFHC2pg
X-Received: by 2002:a05:690c:102:b0:8b5:8ce1:2321 with SMTP id 00721157ae682-8b75eab6943mr5649957b3.32.1796951218277;
        Thu, 10 Dec 2026 17:06:58 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:57 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH v6 08/11] hfs: move file related operations to file.c
Date: Thu, 10 Dec 2026 17:06:30 -0800
Message-ID: <20261211010633.502503-9-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Introduce fs/hfs/file.c and moves file related operations
(hfs_file_open(), hfs_file_release(), hfs_file_fsync() and
hfs_file_operations) from fs/hfs/inode.c into the new file,
without functional changes. It prepares the place for
the iomap-based file operations.

cc: Christoph Hellwig <hch@lst.de>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfs/Makefile |  2 +-
 fs/hfs/file.c   | 87 +++++++++++++++++++++++++++++++++++++++++++++++++
 fs/hfs/hfs_fs.h |  5 +++
 fs/hfs/inode.c  | 75 ------------------------------------------
 4 files changed, 93 insertions(+), 76 deletions(-)
 create mode 100644 fs/hfs/file.c

diff --git a/fs/hfs/Makefile b/fs/hfs/Makefile
index 3e57d9f269b2..b23b007655c6 100644
--- a/fs/hfs/Makefile
+++ b/fs/hfs/Makefile
@@ -6,7 +6,7 @@
 obj-$(CONFIG_HFS_FS) += hfs.o
 
 hfs-objs := bitmap.o bfind.o bnode.o brec.o btree.o \
-	    catalog.o dir.o extent.o inode.o attr.o mdb.o \
+	    catalog.o dir.o extent.o file.o inode.o attr.o mdb.o \
             part_tbl.o string.o super.o sysdep.o trans.o
 
 # KUnit tests
diff --git a/fs/hfs/file.c b/fs/hfs/file.c
new file mode 100644
index 000000000000..0017e4425fad
--- /dev/null
+++ b/fs/hfs/file.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 1995-1997  Paul H. Hargrove
+ * (C) 2003 Ardis Technologies <roman@ardistech.com>
+ *
+ * This file contains the file related operations.
+ */
+
+#include <linux/fs.h>
+#include <linux/uio.h>
+#include <linux/blkdev.h>
+
+#include "hfs_fs.h"
+
+static int hfs_file_open(struct inode *inode, struct file *file)
+{
+	if (HFS_IS_RSRC(inode))
+		inode = HFS_I(inode)->rsrc_inode;
+	atomic_inc(&HFS_I(inode)->opencnt);
+	return 0;
+}
+
+static int hfs_file_release(struct inode *inode, struct file *file)
+{
+	//struct super_block *sb = inode->i_sb;
+
+	if (HFS_IS_RSRC(inode))
+		inode = HFS_I(inode)->rsrc_inode;
+	if (atomic_dec_and_test(&HFS_I(inode)->opencnt)) {
+		inode_lock(inode);
+		hfs_file_truncate(inode);
+		//if (inode->i_flags & S_DEAD) {
+		//	hfs_delete_cat(inode->i_ino, HFSPLUS_SB(sb).hidden_dir, NULL);
+		//	hfs_delete_inode(inode);
+		//}
+		inode_unlock(inode);
+	}
+	return 0;
+}
+
+int hfs_file_fsync(struct file *filp, loff_t start, loff_t end,
+		   int datasync)
+{
+	struct inode *inode = filp->f_mapping->host;
+	struct super_block *sb;
+	int ret, err;
+
+	ret = file_write_and_wait_range(filp, start, end);
+	if (ret)
+		return ret;
+
+	/* sync the inode to buffers */
+	ret = write_inode_now(inode, 0);
+
+	/*
+	 * Sync the superblock to buffers. Commit the MDB directly instead of
+	 * flushing mdb_work: fsync can be called from a WQ_MEM_RECLAIM
+	 * workqueue (e.g. the direct I/O completion of an O_DSYNC AIO write),
+	 * which must not flush the !WQ_MEM_RECLAIM work. If mdb_work is still
+	 * queued, it will find nothing to commit.
+	 */
+	sb = inode->i_sb;
+	mutex_lock(&HFS_SB(sb)->mdb_lock);
+	is_hfs_cnid_counts_valid(sb);
+	err = hfs_mdb_commit(sb);
+	mutex_unlock(&HFS_SB(sb)->mdb_lock);
+	if (!ret)
+		ret = err;
+
+	/* .. finally sync the buffers to disk */
+	err = sync_blockdev(sb->s_bdev);
+	if (!ret)
+		ret = err;
+	return ret;
+}
+
+const struct file_operations hfs_file_operations = {
+	.llseek		= generic_file_llseek,
+	.read_iter	= generic_file_read_iter,
+	.write_iter	= generic_file_write_iter,
+	.mmap_prepare	= generic_file_mmap_prepare,
+	.splice_read	= filemap_splice_read,
+	.splice_write	= iter_file_splice_write,
+	.fsync		= hfs_file_fsync,
+	.open		= hfs_file_open,
+	.release	= hfs_file_release,
+};
diff --git a/fs/hfs/hfs_fs.h b/fs/hfs/hfs_fs.h
index a07675e29fe6..3173043a6135 100644
--- a/fs/hfs/hfs_fs.h
+++ b/fs/hfs/hfs_fs.h
@@ -191,6 +191,11 @@ static inline bool hfs_is_valid_cnid(u32 cnid, u8 type)
 extern const struct file_operations hfs_dir_operations;
 extern const struct inode_operations hfs_dir_inode_operations;
 
+/* file.c */
+extern const struct file_operations hfs_file_operations;
+int hfs_file_fsync(struct file *filp, loff_t start, loff_t end,
+		   int datasync);
+
 /* extent.c */
 extern int hfs_ext_keycmp(const btree_key *key1, const btree_key *key2);
 extern u16 hfs_ext_find_block(struct hfs_extent *ext, u16 off);
diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index d0a404f05fb9..af2896c64587 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -25,7 +25,6 @@
 #include "hfs_fs.h"
 #include "btree.h"
 
-static const struct file_operations hfs_file_operations;
 static const struct inode_operations hfs_file_inode_operations;
 
 /*================ Variable-like macros ================*/
@@ -758,32 +757,6 @@ void hfs_evict_inode(struct inode *inode)
 	}
 }
 
-static int hfs_file_open(struct inode *inode, struct file *file)
-{
-	if (HFS_IS_RSRC(inode))
-		inode = HFS_I(inode)->rsrc_inode;
-	atomic_inc(&HFS_I(inode)->opencnt);
-	return 0;
-}
-
-static int hfs_file_release(struct inode *inode, struct file *file)
-{
-	//struct super_block *sb = inode->i_sb;
-
-	if (HFS_IS_RSRC(inode))
-		inode = HFS_I(inode)->rsrc_inode;
-	if (atomic_dec_and_test(&HFS_I(inode)->opencnt)) {
-		inode_lock(inode);
-		hfs_file_truncate(inode);
-		//if (inode->i_flags & S_DEAD) {
-		//	hfs_delete_cat(inode->i_ino, HFSPLUS_SB(sb).hidden_dir, NULL);
-		//	hfs_delete_inode(inode);
-		//}
-		inode_unlock(inode);
-	}
-	return 0;
-}
-
 int hfs_inode_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		      struct iattr *attr)
 {
@@ -841,42 +814,6 @@ int hfs_inode_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return 0;
 }
 
-static int hfs_file_fsync(struct file *filp, loff_t start, loff_t end,
-			  int datasync)
-{
-	struct inode *inode = filp->f_mapping->host;
-	struct super_block * sb;
-	int ret, err;
-
-	ret = file_write_and_wait_range(filp, start, end);
-	if (ret)
-		return ret;
-
-	/* sync the inode to buffers */
-	ret = write_inode_now(inode, 0);
-
-	/*
-	 * Sync the superblock to buffers. Commit the MDB directly instead of
-	 * flushing mdb_work: fsync can be called from a WQ_MEM_RECLAIM
-	 * workqueue (e.g. the direct I/O completion of an O_DSYNC AIO write),
-	 * which must not flush the !WQ_MEM_RECLAIM work. If mdb_work is still
-	 * queued, it will find nothing to commit.
-	 */
-	sb = inode->i_sb;
-	mutex_lock(&HFS_SB(sb)->mdb_lock);
-	is_hfs_cnid_counts_valid(sb);
-	err = hfs_mdb_commit(sb);
-	mutex_unlock(&HFS_SB(sb)->mdb_lock);
-	if (!ret)
-		ret = err;
-
-	/* .. finally sync the buffers to disk */
-	err = sync_blockdev(sb->s_bdev);
-	if (!ret)
-		ret = err;
-	return ret;
-}
-
 int hfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
 	/*
@@ -889,18 +826,6 @@ int hfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	return 0;
 }
 
-static const struct file_operations hfs_file_operations = {
-	.llseek		= generic_file_llseek,
-	.read_iter	= generic_file_read_iter,
-	.write_iter	= generic_file_write_iter,
-	.mmap_prepare	= generic_file_mmap_prepare,
-	.splice_read	= filemap_splice_read,
-	.splice_write	= iter_file_splice_write,
-	.fsync		= hfs_file_fsync,
-	.open		= hfs_file_open,
-	.release	= hfs_file_release,
-};
-
 static const struct inode_operations hfs_file_inode_operations = {
 	.lookup		= hfs_file_lookup,
 	.setattr	= hfs_inode_setattr,
-- 
2.53.0

