Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589009;
	b=J7oPCZuSZNzofFyiaxpv8hRi7e4ipKLHf3sgE9Z8Hy+Fuc2cVuQsaFKupr3xF1IMkYfz
	 8qZTAfDqdbzWxqV2AM3u/GbxEoONSC2NND9GpAVCzrc403yxN3q3BGq77OlErJJKnDGU9
	 iLCxlLW+PJq4EWyXqhEPJjWOcRLLiSMqYtKWObizGtFLfmvlV7h1zWrLYi7EwVPTyJU7Q
	 qLvRY4L/bZAwQVSec2ylj7cKm1tN/KQ8bBnTpnj2V4yuXuUg/Rm4kS/4lU2f3j04ORht7
	 Uvwmt2XoJb6pMmXQELys0N6/jL7lvh5LR91p2PdsnprhJNG9T4bSdnMtkCzoiHXzOag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
	b=ntNG8h2+kK0wWdcSHCSlN/4dQ2cHE8hMr66x6vutVhivybAdUVXDR/4RlXhD9xxu2Nkr
	 sM2QelC76Buaqej1SdQWDMwdgrVBzd8gTbpcSAhTGvgNLHHrACODzQrEwRrnvlyMe/J6i
	 3BmoqcMO6yGVXmyme4bZ0Nvq/nf5OzZl8SHcJjibRAoBaa4cbI4CxQ7YnZOMAye2nDq9T
	 dfD4arz0OsKDeutyezwSVuqJ2+6sOrRuWjOSDJ3Lr292jFO3BRyxT8UxZG0A9oJEl2F40
	 j8ywTnp2xLIvgUsFh1gkzSpRp62iyzQl0P0OPLDIrHRJtVhPXaFAlkNxZJWF1IhQl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CDQ25/xR";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EC0606A337
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EC0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDQ25/xR
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f09190e85fso1296415ad.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589008; x=1798193808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=CDQ25/xR6tZo2ad8qyd8VFnkx3rRiuvCL4vbAF/Jm9zEU1M6Ii0aAE3C79aVZdUXj9
         9qL/KjnntRe7+Ktm0ktQn7lhtKgU9x2CqyLJ7PoBSQUJat6wAIPE5myqFAdy9ba/+zcl
         smJ6zAUPTAQzz+hwB9lbjfykhv8RSQ8K0GUOLnBmzpoaE2LYN0nT8buFBp3HTRgk02Xb
         TPzBubcFmDV4smZxJiqhIlerefy72XYtFIQsG8JZaXQeUxN/5nKLvN3zBcQlfBR2D5j5
         XwalzCNT/rhToTYVqzBP3TUvpDjv3N2Q1jKzgUCQMmI9oFsQGpnw2reJXiN4rZi4WOZ0
         wCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589008; x=1798193808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=MlUJPRw3xTD4VJYZI1PGYfIm9WRtTHLagZV9lxEl6rqjyHY4bV+26kcWYATDy5Rj/r
         8cHpcaOaJUSydPi+P4H2N9kOZ8bQnMGTyAYgWx3HmsdDbD+AsBisSGRV1sK1hIhkb6/v
         cC08Wgz1TuBs2O13Cqy2YtpNHH+IiZA/GDh+yz+zzL/jhMI9Yx+q6snPeG3Whnxxfdo6
         c9krRC9+n4arvJDy+h2b96qxaCnHtBOmnr6CqvV6jl8c4XvrkaHAz0JzbYcabbWabi6S
         zGXMIWr+Nhb7A2gvuBzuv90b+TKfqRKmO43btvFLGFqBSd8IOGmJfmgTilLfk1qZRaNL
         1kaw==
X-Forwarded-Encrypted: i=1; AL+hErG0oDp9YCFWysy4Chec4Ybqrp+PuM1508UPhXwDyni8ktkHDVukZWF8Nd/PE7M0bmMN0pc6JalHw/Pl5D0s@vger.kernel.org
X-Gm-Message-State: AB4q+uEWXejD4pfmj+QkKJ09xLEpiME5FptT88fr3EKz8OqanunEp5Gu
	K7V5OY+ZwQQok0TzRQhhSEPHrsKgtI8CjoI6B5eTa8L+tsQdG/YxgVwj
X-Gm-Gg: AZFdTZfThmqmKrdd9ZAoSVNSyuwp0Cie/K4vyBbrKo6QA7+mL8vCIGcCSusj5ieHrcy
	tp0X/Jn2xGo4ODGol9hF9vu/zb8DUZHOzmLAJaqJX53xJEz8B9VrahgaXTs03uqzZLJ68Jxd3Tj
	7ZhIgmP8uET0N8+2gTvmCuGjFPYKrG7VTg809QOZYmZ50TYnrVU+N0bI0ATs9CXxEizdWS0YVMs
	on2+kSCU19paoELUxuxYz6kbM84NAbw2EI3bHxpw4HR4UcrH5bB0S78Tlbz9D4Kj6cDxyYQHkbG
	6uQLzSBckVHbNsqRc+oRK1zBq/ojPNFXO9r/C/xHlbEXAiUuUHMNKHPL27obZTWBUiBUKs7MNsf
	LHOwcpQKD8hY/XdqXgC4+iteQsByAKKvb1Sg64o2liXvRhJ4hUyOszhU4zBpDjW2Y25tWUmt50P
	g2AGrbtYshGACekCYYCUIPnMfFLXMx2+mfs9Rc59TDymWB8+R4olh8FP9dtGEzuCIfufvnQRyF0
	Ro8i7B+NKKT6lGPtt5i822+7S7AMaoYZFdnmy1YsZp+r1Y6SbegvqHLimiaUjmwh8DVpJ2kCZnV
	Nad8s9mLIubhyTVa+7u1lChjv4xMOrShb987t6gjMdwhleUsTV/v7C11HT7gRCym/ZiVwN/Qy26
	xNGqRYMrPQb4uwmrtMnTl6wbN7/VGYB5k5Hr1YDw=
X-Received: by 2002:a17:90b:2d8e:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b96f5b7220mr6649371a91.2.1797589008261;
        Fri, 18 Dec 2026 02:16:48 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:47 -0800 (PST)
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
Subject: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:00 +0800
Message-ID: <20261218101202.241119-10-zwwe1f@gmail.com>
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

nilfs2 does direct reads with iomap to the block device it is mounted
on, and turns direct writes into buffered writes.  Add a ->getattr for
regular files that reports the alignment of the reads with
generic_fill_statx_dioalign(): the DMA alignment of the device for
memory, and its logical block size for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/nilfs2/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
index d1bf52b00349..9baad1b8654f 100644
--- a/fs/nilfs2/file.c
+++ b/fs/nilfs2/file.c
@@ -190,8 +190,20 @@ const struct file_operations nilfs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int nilfs_getattr(const struct mnt_idmap *idmap,
+			 const struct path *path, struct kstat *stat,
+			 u32 request_mask, unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations nilfs_file_inode_operations = {
 	.setattr	= nilfs_setattr,
+	.getattr	= nilfs_getattr,
 	.permission     = nilfs_permission,
 	.fiemap		= nilfs_fiemap,
 	.fileattr_get	= nilfs_fileattr_get,
-- 
2.53.0

