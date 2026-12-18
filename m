Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589015;
	b=zaxQJUYoYtUE37xBrVa2ZuSuDIqm8qm7ChPMWfvmWz/UdGnRHpiERsbgIY+snhIyQTGC
	 nBssqdm9PhDLFGxzPnuzEm/lvv5/MqW1RL0BF5Kypu6s25xQfyP36Z5z7EyZ4ZcRZrsjf
	 Z6i7aNYLHg8RxV/uDM8deb7vhcRRbo1g2CYdAKb0BkqMy226hibJSaWgzjwxgPTW2Hadv
	 XISJ+K/64WW/eIqXE64N+8o+etMjc/QhrPugLIs5fehL0aipoNN4OgNop9u1ivShvtIvW
	 SxJzZuKsx5288KGTNpEiNeh7E+hzZhBrBPXIC1WhKA+C+BKd0kP4tBzwu4kF9opcGnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
	b=ojh95+FtIfV8vTimAvJgqzFgS0+XONnwiH79D7Fqg+yngSnnfD7HGrow2zXabzlG0x+8
	 B7kRwLG1FhKJoesI1QAkQscoumol2ZCAPhvk3jLIn9QX5rFhpQSXHMl6xTL2TkILxau4P
	 pBjZkxePr/pc0CVeasBjelJkMbzjRBExyWzUU9amJIV+NHWtqvgg75X50zw9J7VZ2n1lB
	 09+tD1m8CdMLHYuxW56DsCNOcWYBq6JbdvfTPzsJeK0uHBmHNLMiHiUO+VB4f4h+aDPkQ
	 aYzGN9tAfDIiJQc4eEK4LUWMlZOPMOTHFEO3hd1W8usAIlNcXMQGa40GGbS8vQro+jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzU7auYZ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9435B606A690
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9435B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzU7auYZ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5147ff0f0so2535405ad.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589015; x=1798193815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=zzU7auYZDR/3zAenMpaoF42XJRHE99xQOlzJ+vzDzb8nG5GD+mcZ67mb3csJ3EgPs6
         4M+FdhHC53TH8lcGTvYWRqr7PeMn/R+zG0dNzx5xbx+y+6jaASsL7+fMX5PKIouFkBKe
         Qdu18Dgvn61K7aRC4wlBtMwD2J8c1pTv5PM4fL19oUqBj+SHSCM5sTTc9YzCdw1201Z5
         1PT3zgY7ZiiXGCtLsIOwPF+3nV9EQSb0dpO3DYyQjhzDefk3YQPd/WNErZ4xpEwov9zO
         ON6ufdPGW3NOxaxgzsB8LPLKqD2DCqtqZd1Mud2KK7lrq8+PIOCcJjX92WGYqe6FAlXJ
         uvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589015; x=1798193815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=y7XaLkYOUvxyyjrv8JsrspMTUNtJ+oUzc8nFsEfQz/M3AGbNr0xUCj0sqV4dQJkUv8
         gBSwC+crYuLAKCcab41wZEZbSxP7rfF4xPe1t9E5YZVVOi5SoCG0xxN8XN0WDWCVHQpB
         +4JzhNf1QJWetUUhFUlAiR8O0vpUFSC7jgj8HFNdPbYIM2dVTJmD5xZYSBTtjeWJIa1m
         SIvcwy1iilW5zrUKtdQM+Hc0K0ny9Pfe1zLGRaF6lwv45K2e9Mdn4OlfaUSaKZP7irAF
         aq1g+VmiAzyF+Cgh8RFypRLbPjcObDO7u1VmIBUOXtmddxKS6xIy9vk2nkwTqjLmnu3E
         GcDA==
X-Forwarded-Encrypted: i=1; AL+hErE3PUfOtz9QrqVVD84Sx14aoNZEXzrunIV19Iee3cvTL+CfNhf5xqCJyUUSyGEUcqMzRN+TOjF7KbggGssP@vger.kernel.org
X-Gm-Message-State: AB4q+uG3lkmJXZMvqLk78rJyg71rxd3feNcS6JV8nWkbCyacDZMBnPE3
	vdZR3k8c+A/Ix6XhLRuu57iJMY5aZEueCAeuZ2vgab9CEdzjvdb3VpuG
X-Gm-Gg: AZFdTZfLor/nfpTngY7QVcaEWa4ba7Nc3XNonbrjlzCugbyDXy+7YgbcSldXBeGF2kz
	xJU0vReiDJ7VfmpzgXjE0/E1yEG09AyXa/2CN85phqxlkMy1mshdV3KiYnBDJUZ1GAfDgRNKoHu
	nW5G7Je3vs25snaLmzueLQS+EmLkiNytTnkwda6OOGGRM6ArAyY+DdosNfVJag6vX1O5hcNmyjD
	qK+HvGPIbfojuAeQMhccFo+Cf0BRrxMdNGITvIwOE57oVuuOXCtyPFNSjOFrcbQf8qBJdWHZ+qb
	BRNnr7Q7ptm5QjwtDENjLm1bS1m9lnz3RUenCTXY/AP/sgLZOPNyiRGFoiytYXhDYZY/AO/rwse
	pDwqUd/mNOylv4AScTUFjBne31Q/rTjcogDEcIRZLbfISJP/+NDL+WLBQ3uoLb1QBamJU7ZqYDe
	UERR9bKWz8wRqACThJgcMXPO5xTs7F9J+hr8aEHFkHXxnXsNO3It1anz1MP+CoZ74q0utC/CkmK
	yE/iei0AXqgA8CM3X/FNH7OayvH8dIwdtKBf5xiNs9Cn0pIy4IniVJWpNL8L6ERe3RZo3BQtL95
	X5z16TqmeHeofb3l7aYZm5xuUdiitm6+bkWOASPO43mWR8n2bnLc49STdHe4uWLQe2agiwLaFT0
	br1FWUGsaOT1DUBo6RP+eSmJtYyuuVarkT3Ad
X-Received: by 2002:a17:90b:5291:b0:3b4:22d:e072 with SMTP id 98e67ed59e1d1-3b96ffe6a65mr7021625a91.5.1797589014890;
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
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
Subject: [PATCH 10/11] ntfs3: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:01 +0800
Message-ID: <20261218101202.241119-11-zwwe1f@gmail.com>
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

ntfs3 does direct I/O only when the file offset, the memory and the
lengths are aligned to ntfs_dio_alignment(), and turns other direct I/O
into buffered I/O.  ntfs_dio_alignment() is the larger of the sector
size in the boot sector and the logical block size of the device, or 0
for a resident file without delayed allocation.  Report it in
ntfs_getattr(), for memory at least the DMA alignment of the device,
which iomap_dio_rw() checks as well.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ntfs3/file.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f72e8483a833..5e6200b10baf 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -297,6 +297,23 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
 				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
 
+	/*
+	 * Direct I/O that ntfs_should_use_dio() turns down goes through the
+	 * page cache, so report the alignment it checks, 0 if it turns down all.
+	 */
+	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
+		u32 align = ntfs_dio_alignment(inode);
+
+		stat->result_mask |= STATX_DIOALIGN;
+		if (align) {
+			struct block_device *bdev = inode->i_sb->s_bdev;
+
+			stat->dio_mem_align = max(align,
+						  bdev_dma_alignment(bdev) + 1);
+			stat->dio_offset_align = align;
+		}
+	}
+
 	generic_fillattr(idmap, request_mask, inode, stat);
 
 	return 0;
-- 
2.53.0

