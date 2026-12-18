Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588752;
	b=MUTvsluSVrTA2gQ3bJbkkumVif2r3K02tuVVtMyo0ZXm2lrU+oVN9pvpwQurIn4dwxIq
	 HF4krBqrswLXDjkauGMZMOAGtbBm7GQk/jACaEUxgev5MUSF4/Tey56O6HDfjti659SoL
	 kSypFoTGqT/BfF7yaQcObisgp9GGaikDfZsjIa5ajv6yuH5Scax60y9YyGanZN6ehpRi0
	 y+DnxECH3CJBmvTX4ZqPGlxwl+Ml7JFZ6cALA1uF0QUssbyzUJWb1lpxJNM1YZV2DqMS3
	 zgeky5V1Y0wFeo1EF+8bHPirG7TFK5mtOD3c6kg1wTR53r8VF/BFLkeqUG0+51ACSEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
	b=BCHOdzYpbM8w6owexJRbwePGcb9uIRN1SFqwCv9uV/B32hMDUaK48B/ll/9mlvIoBe0a
	 Kdmpk30MwVfgO1otDZ9pHnj2FC3W+96ky6pgUpme6dhI45pXKuhLvOmQ1JDfIcNFctW07
	 iCXEmyFLho5sMbgsXMWUVqW0av3EJlijca0a+0lb9odbZll9KgxMY5l3APkXg+x+UW57e
	 5zuoiGAP3ozI82l2Wj7rOAC2IaSCXFdavQvM7eXdY26xtuKuSY6ynRfuq/3DPdJiwhbUH
	 FXwH0E5YQLChZq0qdAzrA+5ncE1KU7haIPoaN1/hxwGcIKNntl1EQ6QTgDlutOG+xYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R98UdSgA;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533B3606A332
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533B3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R98UdSgA
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce13ae177a4so168146a12.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588752; x=1798193552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
        b=R98UdSgAbbLA0MjChuDvQwYWPQp5KMAo1CZzuUshwAir2q8U/bswXLSpke3qbVfob4
         +co2h3/vQWmQpDlpM4bpbK80RYCju4BeuETTPU5aVLlUyP6pH3iukp2a7bv/tM/lDr3Q
         YbmhpU0COtVnu5S3Ghi774xtiGWvEd2K0jk8M3b8XBazNgbQKhq4ipVIXBLTja6ypxaB
         AFM5Ih5UFrCydOjb3kUDlNk/yS28AonXSLehvzTFbN6hJ6LQM+lP1OfV1D/KkUqkOjfT
         yFkd8QomAhgV54jOoB7VCvt6BInFHZZ1HF2vl3JOk1jb3ernp5+jkq+8Fuz8x0mb55Tt
         3cJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588752; x=1798193552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
        b=m0cTgAAQ2pRAUjHbC4BySZpvMe+rV0VrKmzk7MSJsCdjh4Mpugkdl6Dcr0KKuTZMla
         cTVr+DoDVleRSjBbRbIX+qr7Xc7tUUKzA530u23FJ3MbrALZSnOozMhJoPb4ptecBfKJ
         C3ubF9hz1SJjLCpdkewVYKzSoy+MHf1ewMbBS+i81Fbxgfwyx/P/7qT4XJ65Y2LNLKpI
         DqwzFPYHLG/HjdXq0zAdlJcrksN8BnOOt2UCPCCWci2yFrbeAeGtg2JI4FUBKg+buioE
         YR8SJkTqXIVvTET0btlhla9cwYuDeRzJ4JEK4y0pZ10QWbTtRR44N9r6HMfHtjawq7ga
         8J0Q==
X-Forwarded-Encrypted: i=1; AL+hErHPPAu5FpNxiv6HoQZBSRSmq7wsUV0IZ6jOssYc3ylnLBCmRdTZlXrknQXpBSVyH2cBSl5vYwY/g5+/txCL@vger.kernel.org
X-Gm-Message-State: AB4q+uGwTpUvlpavBex7ApE1fyCCpIQQj6YQ8wYbmXn5wGn64lVi71wC
	P3tpvg6m7fz46MGGXojkKR+tVmR1daKGX+n2pW7z96oo1Rq1Mp3Q52su
X-Gm-Gg: AZFdTZc9ep8mkM5g8kaQSWsHx2N8VpmUX0T07lUFppxBclBu6whnUa1a/k0uTwpesn8
	qFby0IuSyoSQfWcIXAIHGKp/JYJm5I0/80KhOTPq0yAxkvP/S/ip9Kt4pgX14ToIfMGyDqRl3LP
	+5TYZgrVsDE42+761vS18PWldKeQe8iVsSCG3J3KWAQS+YZ2pisjWgIJoxgOdxsex3fnMcaj6VF
	SnQBk/Ykw64zGFZ4Vn47ddd0Wc0CyYrENUzHwxVv8StzJsYlnwc00XOsBsns7B+XYErKZ2TfzEo
	3/Rg5tc15gPGtORoXfBeGxynQPrCSaefa43XiZ0NK2evMKHrsDtR9aa66oWHHR9mSe9YTl++FYu
	M42ECbFv9/o/iV1vDk32WTJpEQXS5d0KVCulpEMyWCamBgZnZQ+rV82EXpzxLGemvi/ezpEb5or
	9uuBSzcHoCXrTwkz6Q+4DxzP7Piips+/SEJ5gaBiHQ4763oVVAhdduQAkIKoloywTDoYKUGXJWN
	/Ib5PPO2P8lWBmnSK8+KURshQ47ypY4IopExv4Zg/iP8fBoi+Cth07YdLlEblxUROu3/MLLThMH
	4k7LVUOA4HUIrBMpL0mZQMgGyhxglRiwYf1hkd8Jjg6UBN/fxHu+DyPQ6lzPg6Eg5950k+lzJvh
	fgo0vXFs3M6djP43uF2wiikVPOT1W08cTFgwEGqQ=
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6794320a91.2.1797588751647;
        Fri, 18 Dec 2026 02:12:31 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:12:31 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Fri, 18 Dec 2026 18:11:52 +0800
Message-ID: <20261218101202.241119-2-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

Kernel users that do direct I/O to a file need its alignment: loop and
zloop set their dma_alignment from it, and the NVMe target needs it to
use direct I/O only for commands that meet it.  Only a few file systems
report STATX_DIOALIGN, so loop and zloop fall back to the limits of
sb->s_bdev for the others.

Add a helper that reports the alignment for a file system that does
direct I/O straight to the block device it is mounted on.
iomap_dio_rw() needs memory aligned to the DMA alignment of the device,
and file offsets and lengths aligned to its logical block size.
__blockdev_direct_IO(), which file systems call from ->direct_IO, also
checks memory against the logical block size, so report that for files
with ->direct_IO.

Suggested-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/stat.c          | 30 ++++++++++++++++++++++++++++++
 include/linux/fs.h |  2 ++
 2 files changed, 32 insertions(+)

diff --git a/fs/stat.c b/fs/stat.c
index 8662eac8375e..4427b3967ace 100644
--- a/fs/stat.c
+++ b/fs/stat.c
@@ -165,6 +165,36 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
 }
 EXPORT_SYMBOL_GPL(generic_fill_statx_atomic_writes);
 
+/**
+ * generic_fill_statx_dioalign - Fill in the direct I/O alignment of a file
+ * @inode:		Inode of the file
+ * @stat:		Where to fill in the alignment
+ * @request_mask:	STATX_xxx flags requested
+ *
+ * Fill in STATX_DIOALIGN for a regular file on a file system that does direct
+ * I/O straight to the block device it is mounted on, with no constraints of
+ * its own.  iomap_dio_rw() needs memory aligned to the DMA alignment of the
+ * device, and file offsets and lengths aligned to its logical block size.
+ * File systems that do direct I/O through ->direct_IO use
+ * __blockdev_direct_IO(), which needs the logical block size for memory too.
+ */
+void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
+				 u32 request_mask)
+{
+	struct block_device *bdev = inode->i_sb->s_bdev;
+
+	if (!(request_mask & STATX_DIOALIGN) || !S_ISREG(inode->i_mode))
+		return;
+
+	stat->result_mask |= STATX_DIOALIGN;
+	stat->dio_offset_align = bdev_logical_block_size(bdev);
+	stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
+	if (inode->i_mapping->a_ops->direct_IO)
+		stat->dio_mem_align = max(stat->dio_mem_align,
+					  stat->dio_offset_align);
+}
+EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
+
 /**
  * vfs_getattr_nosec - getattr without security checks
  * @path: file to get attributes from
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..7dbffcabc963 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -3224,6 +3224,8 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
 				      unsigned int unit_min,
 				      unsigned int unit_max,
 				      unsigned int unit_max_opt);
+void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
+				 u32 request_mask);
 extern int vfs_getattr_nosec(const struct path *, struct kstat *, u32, unsigned int);
 extern int vfs_getattr(const struct path *, struct kstat *, u32, unsigned int);
 void __inode_add_bytes(struct inode *inode, loff_t bytes);
-- 
2.53.0

