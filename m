Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588986;
	b=liH5Vs6uX6WkwlNX3iorj675rH3HcceTTr0gCd9JjaFYOTQJryuvPiVWKSE8454d58t0
	 U27prbjk8cqAzny68Cajqv4lwd2633LchJvMM497CC6HIDM2uFlPrWZuuTdPgYR/zZQrC
	 UFGd6jHbEfmG+6IUnVtL1YZau9aqjWz8pvzT+qMn/boPgNRVS53CVR5QfH7wCnuEWmXim
	 vunwiHJuaJCR9P4wr0118dnBDTEDWkGUgWMZZSCsKYI37ZNjWU4VR6WZ8cQsGJEqpRR/z
	 eZ5V38BkO+4jm6xmyoRtGwQuUnw2ZOkczOeQ8sAAxo4kAk6KgxQ1MuaPngMO/MQWTWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
	b=3ru9pxSu2p0dp4dncrkzHD/mncRsBwK3E8CEs3L5x6Qoj0tNfEGBD/R3YsZgGqnk4Psq
	 +FxPKh7U300boOS8ulH9SfGWJw6489yoWESA17jrJeO24VOLNd9nF/CdJx9hVjWcdNLK2
	 R3/Cw/qNEewqUY/9KUipK+KGk2rD4YYbKC/4yMv+oWN0TJz4ZFOXmoaO/rsGKoXEjqL+v
	 g1SjRH3boQNjXuLp5PYdtp/FnDX6n5R80SHkDjLgjcW+I4XSOe2Aw5QuXPW3U9maICDBB
	 rwpZ+yDDxq1wHMD+AvZy9KCckQktGA3jWDr2RQC8VmGJRJ6BQTOTUkasCzS/jwaLTcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANcTs2Hm;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18056606A331
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18056606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANcTs2Hm
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so254050a91.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588985; x=1798193785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=ANcTs2Hmd1JYstds9c4FAbc081kf+CqKA411L5MRi3pvsnT9ZEmbZAiNf5kT7zW9U2
         74VwUH78dAkA+QJp56hpI6IIQ0PEL3Ae25IgW/A+F+x5Vl5FvAcli6FdQL0uOxIuZzLs
         0p5U+CjBlsk5PEvPjRcFSJTyzpfANqKKZLKXdqcX2wc3tFWYF+RQryNo1HpkR/Jz6mlb
         Rwr9PBt0eaNNKM9m75ABEVO8WGNjY9RspeSAv66t1jh43kryKLcqrZK2bRuYnIQiFsf4
         wSFtRNMCVaLvttc6XN77OTgyNkbpYdGA4JoPhV3vTagOhqo8WXmCaykwD/jIOTiyznXQ
         05Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588985; x=1798193785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=dYeMqwvFKHt4XLBqLmNoMp4VdJU9yDjqBf1afpIZBcrlhIyXDC0bSOV98l3YV02Wrl
         1EfGiblx2272h8UwGWIRLG+bBaqvLC+rP+x7eQ79jRalAVq44h/UsgwsNcRlfrCLEGAc
         h8Y/ATqPojmlJIe+mPEYkEQU+ki/f24RbTb2TPg4wMIxp5JEb0m3QHgrKhIXbP6zIUTU
         68ftrDkD/YrT+4VZcbeGdmNPwqJmp8l9Za9voMXPEUo0xJ7OJ9L7MxLs4tl7EJmAKkUp
         M+q38U1Utjoe5TFf317aBlaRBqj/g5NYIZrF+55LAA39gr2f/dNB7jmLGaQtg6qPNmrT
         rqkA==
X-Forwarded-Encrypted: i=1; AL+hErFZXPyS/PVpGWHXDtONR0IrMAlxtOlFr8LNlNNzpe1HdpCqefkjCVZJwHlHITDmV0MayM2bta+cvvBBvaCy@vger.kernel.org
X-Gm-Message-State: AB4q+uHTYZpJROpGktf1ChbXus3ctAvGl/WTU7r5eVFk31zOWYX1QeYT
	9qLiLh7kEWO4H+Dkg7rtfP2VIv12+BWf+clpc/PAl7fuLwACaAOG3VoL
X-Gm-Gg: AZFdTZeXaX4F55GcvDDZeQ+nRTozYgPGemPgPbI03c+pGZpg2ROtJEcnrEu+/0t057i
	wLEX8UKljKmCcq2n5vxUh/wvJWWj6Bxip4uhcr2A15Dy7FO5wN1WzhEZHo9E7I/aILkGl4EqmJ6
	ZIGoltbkgRVZs4JQfmS0e/7s7mu9VFUEMkHBkxpFlIqKnKKSAnm0/YjpvXynhkYzU/8uelPtT4g
	dMKqJXcQXiKHa7wtksk8uXrLYyu9C/QN0a80jq8gTnjcmGxLUMe34x3syeHC2EEWEWFA4B5cJ/h
	LA55ck46GyiBPgjezEMxxxn1bVfwF5JbNj8aKYmwFrLi45qqrX+lmmNwCmQH+i4eyY4BF63Iy7n
	B1ir9k7AEUzJ2cwhSI/wkHdfCbTBafRmlz7eeTDH19lw1lh/3jjvbh36gDdrAHN9qIr4G8lv8Rd
	oIfIPC4frAnWdnX5NxoQlT3R4nXbyRp6e70ubiaioi3xwNE0NniVCQnTbNUbf0AUvyE0lixkplU
	DIxOxMKxvy1XlrnMaxmAo1q1Qrvwv655Cumj7csbNY39aWz1Qs4AsgKofXUPvWdY8P797TTJr0C
	00EMNoceYtuzh2XK+BAmyw64wWQDQNJ6iB75dPshbADH/GhTmQH2nkXqgIIAXth3zqfzj8hWGS3
	imF4L0EH3P+neUsVzaba66cJJaq6RKitycTe3
X-Received: by 2002:a17:90b:35c7:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b970027898mr5907397a91.6.1797588985346;
        Fri, 18 Dec 2026 02:16:25 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:24 -0800 (PST)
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
Subject: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:57 +0800
Message-ID: <20261218101202.241119-7-zwwe1f@gmail.com>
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

hfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 40c169d67664..8e3ad35cafe7 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -744,9 +744,21 @@ static const struct file_operations hfs_file_operations = {
 	.release	= hfs_file_release,
 };
 
+static int hfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 static const struct inode_operations hfs_file_inode_operations = {
 	.lookup		= hfs_file_lookup,
 	.setattr	= hfs_inode_setattr,
+	.getattr	= hfs_getattr,
 	.listxattr	= generic_listxattr,
 	.fileattr_get	= hfs_fileattr_get,
 };
-- 
2.53.0

