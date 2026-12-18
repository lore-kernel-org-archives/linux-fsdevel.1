Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588958;
	b=1qUoO5wlSU5Mv1PitNuFgOYFZzbOAKkgXbQhImqolonzl5NbHOLZ3M54os5V2uqG4ury
	 skKwGMPwVMcn6RlsQfdv1ldZ+ydEX5N/RywuCURayr3NNY8e2aeb97EyLrOcBGtSNBDM1
	 AcGwlvUbGrnOcB/32nbm65LcmhlPGWZAyAFu0IebiKi3czRuhn/biT5eGh40d3L/tclOm
	 P/8oYnOPcmVrYVgEylIhNPJ7S6QOFv8NtlHDT9o0ulHrdlpO4tvwkl7EXn30MHpg/HWbY
	 cbVE9DvDH2otc4xd1zdmh/JoAG0XDE28SF7WYu29PcJ9jmRi8Z/PAzdSce7rKdcfqAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
	b=gsgDGOXXCRTvGeNYEdrmw9z7ZP85oV7jlKjln3eQhWHrY21dVPUzCi1MxgiSnF1EB/80
	 GUrK/4qur9+EjACNXR8YPW0XmAANJMhp9XAGH0HLYER2xyCLPeawnvscQrwpd+CXCn4P0
	 m4jCAycBSWzjIEU0f8EpfUDSaHNaOHs+ASdrRvwLQsCzogJ/RKKU+XAVlzJXI6gN/YeBi
	 mZV5W35j9OphBXGHPEpM7L+WBcA7ZTSr8TW08GkK11t0PhHbfrZNarbDho7vHSQzgVewo
	 1t9/0efmUpyCFqDvDVAsbnKAYZrUi6Hlrq4gNFdsVvwWRyFkGPMbV7qKCQpJKWxtyxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lS337mQt;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B16E606A332
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B16E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lS337mQt
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso116814a91.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588958; x=1798193758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=lS337mQtk76UHrHe5k0dqDABlJrv1ljLXKKH5RDV2H8Gh0B5z68RkmkH+RvFuBlHMa
         j3lljFT+Jr0mGdWfhn4grkLOvDwmpF7E9YG+5Gk3QTfe9++88/eyvDEai3V6ZP1gU/3t
         VXFmVhnRhpFUjK3hLBwD6tJjyOwW7vBUjyi+vkaPxFFFsnITp4EunodOPJnVPCpBZ34g
         v19A9omBeGctxN3Yxpl4JCyUjryF1kUNeirOy+wNp4tGDRnNQg7CmP4EwBU9Z0Z0cNQ9
         qHPWCfneS0hJJbWTGvw+dUkuCEvamGMleCOFdG6IZZiRddaF0t9FfKuX7OUtkiYg+L8I
         M5Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588958; x=1798193758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=uSBVYGOxwCZdhvC7EeCtuW3gG1ZFdjuQRkNRmftL97qBPjJQOZFR78ooJ7PpWC3r5E
         ZMNmqMnja8vbiWfTKtUUxVr86fJY057vyHTpYFJ26ND3IgEyR8Thb/AgEU+WQVtNd7Mc
         72Cr7Q+6uXStXd7iXRSZ9BoW5F1UHiw+f++dIVW9obX4RZ9BOoQ5Mvn70rHl4p73+vkr
         /ed72o+xQq1IkBHyaRkvuQ3gBByAAOZDjAltsgCaZuvjSERnzISSbNuUu/mY/8SZjus4
         5Le0ootPsN4SQe/U7n0At5FxcCje7KS43VK+jndbzaZdh8WxlBSZDl8qbih4ld+GPjW/
         dcPA==
X-Forwarded-Encrypted: i=1; AL+hErFm6KokB2AzKRMn3PHGpuENZ0agZb/FCA/d/GnzYHeXB1K7ghTRvDQNK/TtA0cfmexLOSBvYNgvSiAgU/m0@vger.kernel.org
X-Gm-Message-State: AB4q+uGe/8kTEegwOy0PFjWOYe3qoAu0aX5bca07iMTIJOI2jj+GDL3A
	RdYg0SUZNDxGqzPU5ZjXEAIYerw8V6/D3TcuvD6l92Pz268npsQfmoZn
X-Gm-Gg: AZFdTZfVsx8cdokxCdxeBZe/9BOP3MPSsuO3UlH5ByqtFzhY/8F7qIOx4Rh0n7Im/hr
	OFI93PFF97MDqXYu8/pa582ej1MWiDkV9NEw+y/Udv1rin7lugcEYG0kPIXC/5pwleycASmG65o
	QEo9aXqPEJ5+Gtku4N0rLCQvRVVAfpFvodP/ka3oLCA/N1qyNqe8v0r5rNLfuXvUpOV+6xSnxDI
	weQWh+LidVs30xo5agfqblm7tqd0X4AQnk2EO0EOgBvf4PrL19nYOc5m92PYXJs68izFxDnwQ9W
	yNz2AZ8Gmk//3ckktjms99qxy60Tc5+E7X4701RDPdNGJUFcuqSQ7Kn/JwvPxIo/MVdwtzq17xR
	H8TRR0Ws03IYttStGLDe2m4eaUNfX9JOOGsYmcIIQ9jrL26pXuwDYsEentyEp4FM5L1uN+HuzDl
	QJdgYqlXmTN2KLagG5Hs2Nb9L1myYsz+xCw3DfQjegyJy8EsjX0iuL8+3z7eRZypxNCgmNm6plg
	nI8/yarsMTqAMkBjrvYy/pTLkxqBamiF3gpbRp4gm0pgwn0glkYfYR5WoFQWxqqagupKpcRmlzu
	WwjUDtdxeg6q17I0oSsyzuJuoPM7H/zlISXgD5vpx7WRnugCdSZgXa1D5qBPSb4gj05Tg78EDFz
	XhRcFfErQxczD7EzfyYXpeIwTCAt6ZMQasNOj
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b970165039mr6161006a91.4.1797588957662;
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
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
Subject: [PATCH 02/11] affs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:53 +0800
Message-ID: <20261218101202.241119-3-zwwe1f@gmail.com>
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

Files on FFS do direct I/O with __blockdev_direct_IO() to the block
device the file system is mounted on.  Files on OFS have no ->direct_IO
and can't do direct I/O.  Add a ->getattr for regular files that reports
the alignment for FFS with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/affs/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..0774cf7401f9 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -1012,6 +1012,20 @@ const struct file_operations affs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int affs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+			struct kstat *stat, u32 request_mask,
+			unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	/* OFS has no ->direct_IO, only FFS can do direct I/O */
+	if (!affs_test_opt(AFFS_SB(inode->i_sb)->s_flags, SF_OFS))
+		generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations affs_file_inode_operations = {
 	.setattr	= affs_setattr,
+	.getattr	= affs_getattr,
 };
-- 
2.53.0

