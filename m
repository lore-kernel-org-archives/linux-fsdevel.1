Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119526;
	b=mqxMHQPIFt+Wd9+ZBqxCrWgYV9Lm6EjB4UmEuP8SQLu4VbaMidRm0YEEMGEIiIUqNnck
	 3U8kcTFq/4xcELSzrLeDdeH/SDHmmgP0U/RgZoiFkpBGZKpoUAP9LSt2fPQPsJlcpmPf0
	 C8Cjz67NOKOJUUAu+rkWElaDj+6T259Lli3pNwAYsf8QCl/Cy8juewVY1N+FP6+eHlP1w
	 rRRsY1CmR/Cd8C5YpEIG/9jSrmjo/vJRP4A1nUEAcavhJRM5aeAaaIF0agHPSw3FbhCe8
	 7iXl39bPej4xVZu+gb8j6+n0A6xEW4p1QfGNGI/DBTkuSqPw03/MerD+ThUyOtlahrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119526;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ch0Idel/3yHrPCD4aV0XF25Ba/EZAFLsBpMMFUjhVHE=;
	b=xhHC9QBmBoYCYg+biUtQUOSTmq6barZnkIXy2o93I9tHD73br7noqyPmDn18oC4//l+s
	 jwyCW5sJkxQUQqMOgFs4aUYz+5U+KyBY6nIh0IxzHi1eBVfOTJf2zF6oMTvKt8vwaA+K+
	 BtKswtKg0VeEvDOUi8KWd4fNpnwGf0WWqqTNeFmF9r7gyeDXaEu+2MzKg1BouYqcTDN9f
	 WerBjeLZQH1w+GOqiN2XUXBl2BXxmzMxEa4DQCM/+9gBe0yCVAbrVjLcAYDYYfx1Q0r3J
	 c6Sxoa7KctCuO8pEDs31QYRPAU4tLKvOLaELIgzEApYfKdYYH8puiX2yPXx7y8RmSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=NUnwxuid;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801D4606A690;
	Thu, 24 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801D4606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=NUnwxuid
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 1D5681D4D;
	Thu, 24 Dec 2026 13:39:20 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=NUnwxuid;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id A84B01CC;
	Thu, 24 Dec 2026 13:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119523;
	bh=ch0Idel/3yHrPCD4aV0XF25Ba/EZAFLsBpMMFUjhVHE=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=NUnwxuid1XLHjJo1aQVfY/Kv/kUArJQBrWgNLgV5VVKy5tGlHWAn4efmK8Bhyvi/S
	 JkSfOGIX0hYc/cXIaTNzYETwuR8lGzvspUckLpuKeOAUNfFLr8ud+tUUK/9QLzU2yH
	 uyg8N01VM4kpXgCx3Nlt9UjFDIt7/E0aqRp9Af1g=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:42 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 03/10] fs/ntfs3: call generic_fillattr() before setting ntfs3-specific fields
Date: Thu, 24 Dec 2026 14:38:18 +0100
Message-ID: <20261224133825.4748-4-almaz.alexandrovich@paragon-software.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224133825.4748-1-almaz.alexandrovich@paragon-software.com>
References: <20261224133825.4748-1-almaz.alexandrovich@paragon-software.com>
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
Content-Type: text/plain
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

ntfs_getattr() sets several ntfs3-specific stat fields and then calls
generic_fillattr() at the end. generic_fillattr() fills all basic
fields from the VFS inode, including st_blksize, which it sets to
i_blocksize(inode). As a result, it overwrites the value ntfs3 had just
set:

	stat->blksize = ni->mi.sbi->cluster_size; /* 512, 1K, ..., 2M */

Call generic_fillattr() first to get the default values, then adjust
the fields ntfs3 knows better. Fields that generic_fillattr() does not
touch (btime, attributes, attributes_mask) behave as before.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/file.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 146cf656854e..e1357f190df0 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -275,6 +275,10 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	if (unlikely(is_bad_ni(ni)))
 		return -EINVAL;
 
+	/* Step 1: get the default stat. */
+	generic_fillattr(idmap, request_mask, inode, stat);
+
+	/* Step 2: correct stat. */
 	stat->result_mask |= STATX_BTIME;
 	stat->btime = ni->i_crtime;
 	stat->blksize = ni->mi.sbi->cluster_size; /* 512, 1K, ..., 2M */
@@ -288,8 +292,11 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	if (ni->nodump)
 		stat->attributes |= STATX_ATTR_NODUMP;
 
-	if (is_compressed(ni))
+	if (is_compressed(ni)) {
+		/* 16 clusters per compressed frame. */
 		stat->attributes |= STATX_ATTR_COMPRESSED;
+		stat->blksize <<= NTFS_LZNT_CUNIT;
+	}
 
 	if (is_encrypted(ni))
 		stat->attributes |= STATX_ATTR_ENCRYPTED;
@@ -297,8 +304,6 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
 				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND | STATX_ATTR_NODUMP;
 
-	generic_fillattr(idmap, request_mask, inode, stat);
-
 	return 0;
 }
 
-- 
2.43.0

