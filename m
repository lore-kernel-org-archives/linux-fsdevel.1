Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951222;
	b=MbnHHFWeSSOYB/IXYpoyQJ62AptckBZVyvg25jyy4fBLDqMoWGcz9lThmGpI3427bYtB
	 fIprgCS4Rwf8OiWdb1+Sg60U72baMVSG6dT+8+FntyMyxYuwAFyCWdGzFnGP/YPBv6P1k
	 rQn4f0FzgaoHFHH5zfx9ZGIDTZ8eXWAyHmnullnJGQQjiwjhzYcMLqmyHDKKTH4D3mEyR
	 161mnYbeafe/Dy1b54SgJW2gGRm/HvTAfzOT8BkrubNrlzx/XtuOu+HrpfMePE6PtBte1
	 YfG0QsoCtSSDyCLW8qqdMbO9rRWMsFUFH/EonwoUKCQlY5gyVU+JV6IDklkbrnQu6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+HPGHgMcpnBb3sQS/hemehFiXuU3F9HIhPTTGBrwgE4=;
	b=lcgCm17EGacjnA+FWqUtt1uttzFDJ7mpoxJ9P9rKUx7DRLEcCEC0Ga3BKSC/xdyDtbgo
	 W5sU4oIzRkGOmt6dqBAihWF84/u27WlszaKg7N9zIu46pXaCwajT5p1SCoUMfHOK+FzgZ
	 0S2CvdnzMEvIpppfd/ktfZAU2uiRO6OJxmDmq/YeTEysxP+5/OZToNir7e207SmfSkFS0
	 +n2S0fe6CWfncllNqOghkJz9Zk2BcqrOH8264DWw4qTCVRATJn6INQg35pr1/khDUfBmi
	 MDTB4nQQxLZCYUowsPYaPHT3h7qnJi+RI0Qzx55/q/hRpkq5vY2TspDRJnfKVIvUfzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="LA/JVS10";
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5954606A696
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 01:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5954606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LA/JVS10
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b360828905so3269247b3.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951220; x=1797556020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HPGHgMcpnBb3sQS/hemehFiXuU3F9HIhPTTGBrwgE4=;
        b=LA/JVS10aiBqGAuw5hOAsfZsbSzjYjzh9sehofLoIOGgmxpKB3xyDPVD+O3SL91kZP
         +Pr7/D6v6cQMnECrtpsRXO8OiP2F2dbdarJVRk4kAV48EN77xxEAj9wbIB9XsaviJehh
         eKSf649LuMBz5mUJFFDmfcjDqogVEXtDB4xSzNNg/T/xjGsgR22J7DewlaI5Q2gP1LL2
         UGV1VsrefKZ5ABaajFUGmABU+10qZoJ27YK6JJu/4R+9gYtQ9NXQ304PxmnDc7abCz+8
         +h0ebgiUgUQWwqkXMbvlAUmYM0V7mawr3GeBihvFSASN4wCVKwznyNHzxgV5/HR+7iMr
         I2bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951220; x=1797556020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HPGHgMcpnBb3sQS/hemehFiXuU3F9HIhPTTGBrwgE4=;
        b=Ki8fz7+eV8k5owNFq6Q9b1ZYJiK7rnVER4L1oVTmudJrS9L5KmW1s4k4XTssvxEHoQ
         3TlUqI/2ZPU9VOcbHgW7PH76ZPPIkiv9SMwpMUeRmj6aQUFCAWZ39e1ihiyXjHAZLX8W
         TrzFnTG034vYxhmvvO79sNjaT4/wksgqTrj7neM7gOVMKAdBZ6P1ltdOrZgfjAP05i2J
         6Oz1MmhjHYrjaD2CS9U/Ljvm1XoBzikDTm4+h4qHMMe+UYZSncoELCX/Xh8FSunGOxTx
         o0Umn549S0Lhdl/dDyYaqaLUfk7WzVFpHtPTYiNIVceUsmVCQSlivNuPW+38ULY9BRx0
         LoJQ==
X-Gm-Message-State: APuU4Z/MgPD07fbRP8f6ey0T2c8EpOerL6b2GMcWH1l0VsAoRlQ31Dl+
	VQzqFWUw1p37kA+Ak7bOP3t7z1kRK064XdL+82uiKNPYzpGkdXKhs4vCtOpjH3irMA4=
X-Gm-Gg: AZFdTZc/Zo5wlr2p22ogyzMoK++aHOSU9vTaqBx0EG1nZ0YvJYFq4Oe3o8HLiAba6Gr
	3dTqA+mLJWRW5I8YAejLAsl+8qX8VJ4j/z28JBuuMbxG1hThzgFRHPBPq0mlMOgYYlx6/jJTtQ7
	fXl/WIoztwXdbVItcXNTCyWVS+qw2f/Y2UdkBfE/gesXdgYX+EijCxXGGQShFsI41SrmSYUceH7
	Wcs/BMa9amK3UvyHlBhAXfkkuhTnM2XPL70VuxPCtpGBUsRw4C4tacHItpTW7rm0e9FnNq1NOPN
	vwqrVOczddI26OvuiIYC0aF6uQ2uerIpIMCsIPPIUanjuX4PDMEoaBLcFzUFelCZDpq8AWBGCHq
	h6wpVIC9tNdg4qjxbSZxItZrY9KQAaVmf3kL+AQ0a4kzERCZwh0DsZYcA5TGSAoMqpBPXcW9UOi
	96LmQu6dD+fgNCOPZ6CmSRrRtvSZojelqCYJyKlj7SbDqiSj+pmtM/BsGPn9V1YURyCgUL8Of3O
	U0NdSalaUmmlOy0uv8zrEoQbmWuuMFLNQcRJ2zTwNlxnhJ9tmRy2F5vFYtnRAJQrOAeSYRngD60
	ILuKka86+OxZI/w7SCYQTdH+oRtx3hEIu4dtR8vEt8ggybfDTlIqmRK1bxdLkl9yWNdDIZIDxzh
	+Jqnm4omOzBSKfSLrrT12zLvKHInjVl7NxHaPLWgepi0a1pIUQwhwNy0bu3Ayv/IhNYwzBcg=
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr4415207b3.12.1796951220014;
        Thu, 10 Dec 2026 17:07:00 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:59 -0800 (PST)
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
Subject: [PATCH v6 09/11] hfs: rework hfs_get_block() logic
Date: Thu, 10 Dec 2026 17:06:31 -0800
Message-ID: <20261211010633.502503-10-slava@dubeyko.com>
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

Split the extent-lookup/allocate logic out of hfs_get_block() into
a new hfs_map_extent(), which reports the mapping as
(dblock, max_blocks, balloc) instead of filling in a buffer_head.
hfs_get_block() becomes a thin wrapper around it for the
buffer_head-based callers (B-tree metadata).

hfs_ext_find_block() now also reports the number of further
allocation blocks contiguous with the one found, which is needed by
hfs_map_extent(). Its other caller, hfs_btree_open(), is updated
for the new signature and only uses the dblock it already needed.

No functional change to the existing buffer_head path. This is
preparation for the iomap-based regular file I/O path, which
will call hfs_map_extent() directly.

cc: Christoph Hellwig <hch@lst.de>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfs/btree.c  |   2 +-
 fs/hfs/extent.c | 110 +++++++++++++++++++++++++++++++++---------------
 fs/hfs/hfs_fs.h |   4 +-
 3 files changed, 80 insertions(+), 36 deletions(-)

diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
index 21ab54585889..3482b41c7177 100644
--- a/fs/hfs/btree.c
+++ b/fs/hfs/btree.c
@@ -187,7 +187,7 @@ struct hfs_btree *hfs_btree_open(struct super_block *sb, u32 id, btree_keycmp ke
 
 	folio_zero_range(folio, 0, folio_size(folio));
 
-	dblock = hfs_ext_find_block(HFS_I(tree->inode)->first_extents, 0);
+	hfs_ext_find_block(HFS_I(tree->inode)->first_extents, 0, &dblock);
 	start_block = HFS_SB(sb)->fs_start + (dblock * HFS_SB(sb)->fs_div);
 
 	size = folio_size(folio);
diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
index 42231618f3f1..6d8b9ac9a279 100644
--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -67,22 +67,27 @@ int hfs_ext_keycmp(const btree_key *key1, const btree_key *key2)
 }
 
 /*
- * hfs_ext_find_block
+ * hfs_ext_find_block() - find contiguous sequence of blocks
  *
- * Find a block within an extent record
+ * Find the disk allocation block for 'off' within a 3-entry extent
+ * record, and the number of further allocation blocks that are
+ * contiguous with it in the same extent entry.
  */
-u16 hfs_ext_find_block(struct hfs_extent *ext, u16 off)
+u16 hfs_ext_find_block(struct hfs_extent *ext, u16 off, u16 *dblock)
 {
 	int i;
 	u16 count;
 
-	for (i = 0; i < 3; ext++, i++) {
+	for (i = 0; i < HFS_FORK_EXTENT_COUNT; ext++, i++) {
 		count = be16_to_cpu(ext->count);
-		if (off < count)
-			return be16_to_cpu(ext->block) + off;
+		if (off < count) {
+			*dblock = be16_to_cpu(ext->block) + off;
+			return count - off;
+		}
 		off -= count;
 	}
 	/* panic? */
+	*dblock = 0;
 	return 0;
 }
 
@@ -336,58 +341,95 @@ int hfs_free_fork(struct super_block *sb, struct hfs_cat_file *file, int type)
 	return res;
 }
 
+/*
+ * hfs_map_extent() - find or allocate a sequence of allocation blocks
+ *
+ * Looks up the allocation block at 'ablock' for inode, extending the
+ * file (via hfs_extend_file(), in clump_blocks-sized chunks) when
+ * 'create' is set and 'ablock' lies beyond the current allocation.
+ *
+ * On success, *dblock is the disk allocation block backing 'ablock',
+ * and *max_blocks is the number of further allocation blocks that are
+ * contiguous with it (i.e. the remaining length of the extent entry
+ * that contains 'ablock'), which may be smaller than the whole file's
+ * remaining allocation when the fork is fragmented across several
+ * extent entries. If a new extent had to be allocated to satisfy the
+ * request, *balloc (when non-NULL) is set to true.
+ */
+int hfs_map_extent(struct inode *inode, u16 ablock, int create,
+		   u16 *dblock, u16 *max_blocks, bool *balloc)
+{
+	struct hfs_inode_info *hip = HFS_I(inode);
+	int res;
+
+	if (balloc)
+		*balloc = false;
+
+	if (ablock >= hip->alloc_blocks) {
+		if (!create)
+			return -EIO;
+		res = hfs_extend_file(inode);
+		if (res)
+			return res;
+		if (balloc)
+			*balloc = true;
+	}
+
+	if (ablock < hip->first_blocks) {
+		*max_blocks = hfs_ext_find_block(hip->first_extents, ablock,
+						 dblock);
+		return 0;
+	}
+
+	mutex_lock(&hip->extents_lock);
+	res = hfs_ext_read_extent(inode, ablock);
+	if (res) {
+		mutex_unlock(&hip->extents_lock);
+		return -EIO;
+	}
+	*max_blocks = hfs_ext_find_block(hip->cached_extents,
+					 ablock - hip->cached_start,
+					 dblock);
+	mutex_unlock(&hip->extents_lock);
+
+	return 0;
+}
+
 /*
  * hfs_get_block
  */
 int hfs_get_block(struct inode *inode, sector_t block,
 		  struct buffer_head *bh_result, int create)
 {
-	struct super_block *sb;
-	u16 dblock, ablock;
+	struct super_block *sb = inode->i_sb;
+	struct hfs_inode_info *hip = HFS_I(inode);
+	u16 dblock, ablock, max_blocks;
 	int res;
 
-	sb = inode->i_sb;
 	/* Convert inode block to disk allocation block */
 	ablock = (u32)block / HFS_SB(sb)->fs_div;
 
-	if (block >= HFS_I(inode)->fs_blocks) {
+	if (block >= hip->fs_blocks) {
 		if (!create)
 			return 0;
-		if (block > HFS_I(inode)->fs_blocks)
+		if (block > hip->fs_blocks)
 			return -EIO;
-		if (ablock >= HFS_I(inode)->alloc_blocks) {
-			res = hfs_extend_file(inode);
-			if (res)
-				return res;
-		}
 	} else
 		create = 0;
 
-	if (ablock < HFS_I(inode)->first_blocks) {
-		dblock = hfs_ext_find_block(HFS_I(inode)->first_extents, ablock);
-		goto done;
-	}
-
-	mutex_lock(&HFS_I(inode)->extents_lock);
-	res = hfs_ext_read_extent(inode, ablock);
-	if (!res)
-		dblock = hfs_ext_find_block(HFS_I(inode)->cached_extents,
-					    ablock - HFS_I(inode)->cached_start);
-	else {
-		mutex_unlock(&HFS_I(inode)->extents_lock);
-		return -EIO;
-	}
-	mutex_unlock(&HFS_I(inode)->extents_lock);
+	res = hfs_map_extent(inode, ablock, create, &dblock, &max_blocks,
+			     NULL);
+	if (res)
+		return res;
 
-done:
 	map_bh(bh_result, sb, HFS_SB(sb)->fs_start +
 	       dblock * HFS_SB(sb)->fs_div +
 	       (u32)block % HFS_SB(sb)->fs_div);
 
 	if (create) {
 		set_buffer_new(bh_result);
-		HFS_I(inode)->phys_size += sb->s_blocksize;
-		HFS_I(inode)->fs_blocks++;
+		hip->phys_size += sb->s_blocksize;
+		hip->fs_blocks++;
 		inode_add_bytes(inode, sb->s_blocksize);
 		mark_inode_dirty(inode);
 	}
diff --git a/fs/hfs/hfs_fs.h b/fs/hfs/hfs_fs.h
index 3173043a6135..ec40cad86291 100644
--- a/fs/hfs/hfs_fs.h
+++ b/fs/hfs/hfs_fs.h
@@ -198,12 +198,14 @@ int hfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 
 /* extent.c */
 extern int hfs_ext_keycmp(const btree_key *key1, const btree_key *key2);
-extern u16 hfs_ext_find_block(struct hfs_extent *ext, u16 off);
+extern u16 hfs_ext_find_block(struct hfs_extent *ext, u16 off, u16 *dblock);
 extern int hfs_free_fork(struct super_block *sb,
 			 struct hfs_cat_file *file, int type);
 extern int hfs_ext_write_extent(struct inode *inode);
 extern int hfs_extend_file(struct inode *inode);
 extern void hfs_file_truncate(struct inode *inode);
+int hfs_map_extent(struct inode *inode, u16 ablock, int create,
+		   u16 *dblock, u16 *max_blocks, bool *balloc);
 
 extern int hfs_get_block(struct inode *inode, sector_t block,
 			 struct buffer_head *bh_result, int create);
-- 
2.53.0

