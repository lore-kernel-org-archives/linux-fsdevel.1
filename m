Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679004;
	b=FptQaluUyevivuE1x8G2SYaLcLKalvHP5yi8iqEbAbZBTm+RgfglKi4A3AT9OOJhxsQF
	 Jq/W/TGBorLOUj4zhMdkm2l6KOEONN8W955hqzTlh9fmuDcC0WAh/xMU024jIxDJ+9uLu
	 +3wAMN8Jo2W8pcEZcYMeCzNL6AMErmSYBdkT0oUzv1zpvYLZl00Ls/CaWCkUwR0XWttfJ
	 Udlw+lfaLuezuKNp10tekzbyehbwPLCXq11HGEhqmd0ZJIhahzDe7JcwSDomoevAenV9M
	 C9Y7zbkh5i8SHh1juL8r9DvOKyrQN/skcmL2LzNzSqbKC149T9HqosC4dbQwIkCWeMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GZEwbsW29OsJ5HqZbW9MXnUQfWv+xNaW1aWmJl5SJ1c=;
	b=P5ED+0MwfnZEDqpvqzcxfIbIeSEKnWDvgjes3Wo4fzNl1/wsT1eTv/lPi/W4L1IHB+mc
	 TuE1UEUv5OKRMZvYt/TAIYU4OpDxfTV+cIDIHGJKQMdKdmMYre0Hs2tu5nV1XVLC/OJIi
	 THAvaMIgVZzXFRKpCxKzwGDiRsIZbE74U/hG/Xm5OVxYCJJoNgD47Xf3laJrc0KQ3lqHM
	 lzRdRXIpgZzgiayRm/MuG9NLTY1JM9aI2hO59K/anRmIoqUwjC2Y+EV4wgp6tdzZBuAot
	 JeRLLqi5wz0fbzG2HIZo/Q/Z4jyl1P+X0pPDhRl1/dP/JIdnmDgq/vcCH8Tl8EEArQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zT/yhoZA";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AE4606A683
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 01:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34AE4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zT/yhoZA
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f79ad9e321so49359575ad.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 17:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798679003; x=1799283803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZEwbsW29OsJ5HqZbW9MXnUQfWv+xNaW1aWmJl5SJ1c=;
        b=zT/yhoZA+x5PYOjS9efdUpHrxr7WWK+L+4JaG+33N/HfpQOw/jIluiHZtsTmSpsnO8
         WqvuoMs6VyKmuj2PIGQEMJysABLqr9TKMzSAtIDpMZPv+u9Psi8CMBjbwvg6PQQa0FAk
         vqr/cMNGpjFh8n5SD8KWpg/jTs/YGB/SO4w1WpPJ5u5/D3xm67zZ36WhX3LXGj2/eEsx
         G0CHvcediFajVdIpHF1MXBlZv5QE04ncPD1t9fvE0l5xr1eXyUy1MfVgHF7nM5rtyS+/
         sI/azoX5FDaZ7DedrPwwyz7pD96KzuqIcuCigKrWRj/pDurZFsL/VaypPYc10QsY3Cfx
         zvBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798679003; x=1799283803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZEwbsW29OsJ5HqZbW9MXnUQfWv+xNaW1aWmJl5SJ1c=;
        b=AbueIQq44AHTgF8fM2+TUFQSnObfP3GrSsMhsTDqiAh70TRfHQI2bguYzXbaVNFdOG
         aEWC+1nVxA1xNNHyKzxfS6XVlteO3LrkFcAixVNvSoillzi1t4MwnDJLqHJ6e5njZCuy
         vQBssBd4BgJWFObiD6HLV5SJQWFQv0P08VLYPOaSEWrOFYNesm6Z8MqMH8hJVil9VAgl
         B+ZVIZ/M3vRmOjDkjJiKtzzql88oM1hRM2LFpKMqOfJR1aq0gfezVRbVrbRFV76IR0qg
         U1OeOKBH3Eb/7PS9kczG9Kszqzo1S3Eq9biQHgyIek5deMvCdZqV1WyjXAzjJ/ZMJuvM
         w4vA==
X-Forwarded-Encrypted: i=1; AL+hErEGUPsLKMkSdabOigkJTaLCWGQk3ZoKMWXu2laSPyKV5We6n2KIv1LRKYd3WiQyUHC/qEyHT6LSKBtgGO56@vger.kernel.org
X-Gm-Message-State: AB4q+uGO5qYOyhfEy9SPuRa0ftGKxPOwSwCBEQTcqWeLh2KCnf+21n+u
	vAr6zuFbfUdG/lDKjXO4NRcn2/0Z5LJ7pkuvVuPZun3lgj0IPsdu2dS2
X-Gm-Gg: AZFdTZfgubv/k6UI79SVE4OBMkwPdRFRFmHfXQ9WLI9dvhy1jQOMmQ2mAv9NUB2rYe2
	tx1ZS4ryLkLnhPy2STw54uiKn9xk4mUa0QbUwbLGqKng9XTsZEwSAy5mYDsTn5vg2l34u0ExgNC
	e8xdufeqKKrzRtGIxk7OA0og6tEsbDX1iQJ+kMfV5V9lbZGofFz8y+aP9kKZvFM0tUAt3Da7yj+
	sG6d/3k4irvnmlmmyLfD9rWyudRRqCEbn4/Xvz1LL05Aiu+gotZlkOzCmI1sYbUCM7ltXPWAXAt
	s5gUEjyc+p8DykUIKeJxdTqaprM+TAmobdunUIfTQKUapV9VwR6LfiO6wK8MHXxSlb8hn/7wF8P
	b4mBvboOmIC5UFmjDtNLV+a0BUqC3H1recpHCqNNdUHYSkFGXeOM1bUJTzo9CV+AtL5HY3FiKtt
	8sTkhJL6ZOQId4rM2qoRRYzORh3DQyG041nYuri98CBGDmEUOW93dWstVUwfdrY9MHUkLPyXBtQ
	qHWBHH+IO9VdL10X9ekvhLhBTHuJWpy02nFp1AHIXRemwnLnBfIl9+fDwultp+OY3WYgSifrPBC
	vmXWMOuj7kBcrqfV7PtioIQGje3CMeMgsGUPU/LrRa73g9r0b6NwbKLsUN7SlMLH
X-Received: by 2002:a17:902:cec3:b0:2f7:5d3d:43b8 with SMTP id d9443c01a7336-2f772127291mr217544515ad.28.1798679003350;
        Wed, 30 Dec 2026 17:03:23 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm26107793b3a.38.2026.12.30.17.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 17:03:23 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	hch@lst.de,
	preichl@redhat.com
Subject: [PATCH] exfat: support FIEMAP for regular files
Date: Thu, 31 Dec 2026 01:03:18 +0000
Message-ID: <20261231010318.257832-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Allow tools such as filefrag to query the physical layout of exFAT
files with FS_IOC_FIEMAP. Use iomap_fiemap() as suggested in the
discussion of the earlier generic_block_fiemap() proposal.

The seek mapping reports a hole at the exact valid data length, even
when the rest of the file is allocated. FIEMAP would skip that space.
Clear IOMAP_REPORT for the lookup, as swap activation does, so that
fully unwritten blocks are reported as FIEMAP_EXTENT_UNWRITTEN.

Round the lookup out to filesystem block boundaries since exFAT can
return mappings trimmed to the requested byte range. Take the inode
lock shared for each lookup and drop it before copying extents to
userspace.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/YPao+CL6Cm1ZetBs@infradead.org
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Based on the exfat dev branch. Tested under x86-64 QEMU with lockdep
on six sector/cluster size combinations. Checked filefrag output and
compared the reported physical offsets of a fragmented file against
the unmounted image. Also checked unaligned requests, preallocated
tails, SEEK_DATA/SEEK_HOLE, concurrent truncation and swap activation.

 fs/exfat/file.c  |  1 +
 fs/exfat/iomap.c | 29 +++++++++++++++++++++++++++++
 fs/exfat/iomap.h |  2 ++
 3 files changed, 32 insertions(+)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 302e404ba..4ef5bde10 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -1381,5 +1381,6 @@ const struct file_operations exfat_file_operations = {
 const struct inode_operations exfat_file_inode_operations = {
 	.setattr	= exfat_setattr,
 	.getattr	= exfat_getattr,
+	.fiemap		= exfat_fiemap,
 	.fileattr_get	= exfat_fileattr_get,
 };
diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index 2479840c6..191761400 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -192,6 +192,35 @@ static int exfat_write_iomap_begin(struct inode *inode, loff_t offset, loff_t le
 	return ret;
 }
 
+static int exfat_fiemap_begin(struct inode *inode, loff_t offset,
+			      loff_t length, unsigned int flags,
+			      struct iomap *iomap, struct iomap *srcmap)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t start = round_down(offset, blocksize);
+	loff_t end = round_up(offset + length, blocksize);
+	int ret;
+
+	/*
+	 * Unlike SEEK_HOLE, FIEMAP needs whole blocks and must report
+	 * allocated blocks beyond the valid data length as unwritten.
+	 */
+	inode_lock_shared(inode);
+	ret = __exfat_iomap_begin(inode, start, end - start,
+				  flags & ~IOMAP_REPORT, iomap, false,
+				  exfat_get_valid_size(EXFAT_I(inode)));
+	inode_unlock_shared(inode);
+	return ret;
+}
+
+static DEFINE_IOMAP_ITER_NEXT(exfat_fiemap_next, exfat_fiemap_begin);
+
+int exfat_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
+		 u64 start, u64 len)
+{
+	return iomap_fiemap(inode, fieinfo, start, len, exfat_fiemap_next);
+}
+
 #ifdef CONFIG_SWAP
 static int exfat_swap_iomap_begin(struct inode *inode, loff_t offset,
 		loff_t length, unsigned int flags, struct iomap *iomap,
diff --git a/fs/exfat/iomap.h b/fs/exfat/iomap.h
index 4b3cadf40..cae9e521f 100644
--- a/fs/exfat/iomap.h
+++ b/fs/exfat/iomap.h
@@ -22,6 +22,8 @@ extern const struct iomap_write_ops exfat_dio_gap_write_ops;
 extern const struct iomap_writeback_ops exfat_writeback_ops;
 extern const struct iomap_read_ops exfat_iomap_bio_read_ops;
 
+int exfat_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
+		 u64 start, u64 len);
 int exfat_iomap_swap_activate(struct swap_info_struct *sis,
 			       struct file *file, sector_t *span);
 

base-commit: 5dc3ce679ee3f4328953a3c9cb9ecdb6220adddb
-- 
2.47.3

