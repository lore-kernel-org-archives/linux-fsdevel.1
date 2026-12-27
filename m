Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398067;
	b=ujBT/gReMHaltHItaPYJA8GMrTZbQ4Ihg6VeyJJE8gwGQiXvQFnf15SBknXFQwT8lip8
	 rCRfL/rBna56Un9qfcbvsDJnO2XF2YifMD8biBhbNUs4d5MzhOrjojicgZImAp1l+tH9a
	 QclGFXbFb4vup8NbNE/LR+PWRoB3dTJDnQwCkod43OW+ocxYVFwqrul4dFeeBZWSzcbeF
	 pxGO+j9xAyRNhj8eRK05udgVokVEcT9FOJ0t4rDpGMb+c7xLxjHVIJ5MU14zIovowgFzG
	 rS46wOijsuG4bvwVzgR+1+xI1RCMI3GpNNAm7u8LBz3nq1vXyzPouaK6u2hsP58varg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398067;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=g/e4ch+QRmgZxNLGf7cL3PX7fdFhIcUnJ/tAuU5/1lg=;
	b=4eiKZNSvayF5NrWl3KwgyWkZ8K2ETbcwNCfIp0wcyJS7q1MlVBSiAMUKFoObu9xA5fl/
	 rF4AwrNZ1b3TqJnMS1D57dHwQxI2BO9dhEMvqlOE46u3+AEwYqvV6qocI843yzjdjcbf8
	 4zKxDGDySk0sgSVZ7RE7NBkj3lo86OdVOeJDb2uHpiuVs6Z2xGQQWmVQ2zGOOPUf2c8+E
	 tOeeLyRQJysUyJIDUah2yt6NTWDZab0dhmfNE7Z67O6tFC1JqbZocDSJBcwPP/9sQZEC8
	 WWaUhmpQ0HuliYjHSbNlxfwX1ZhKEmzmicZpnWwECLDYNOdcvgaAn8w77etWwgkVtGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b="Ka0bqf5/";
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=l5V3GKXY;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A600606A31A;
	Sun, 27 Dec 2026 19:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A600606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=Ka0bqf5/;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=l5V3GKXY
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id 009362118904;
	Mon, 28 Dec 2026 04:01:04 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1798398064;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=g/e4ch+QRmgZxNLGf7cL3PX7fdFhIcUnJ/tAuU5/1lg=;
	b=Ka0bqf5/aOZfjaBkMqY/ejeIyqkUllBThZxxFz98F1plcmnA84HZidvU3mlHeJBPQ4MdF/
	DA1n4ItzdEFcc6sUE7OPwmdaYIWilmLJq+0frF4CL148C4EpRH7E70FK0ZJ3Np6sAlnj4N
	oYwpL+i741wadxHZGAXTAhEuWn36ffIuQMUaZH4i6SbGxJiFNKiuMEUm9itrlnkwGBEwOg
	F9LXD77H1FtoVPwsva43V9SrIhC0Ur+YI6Ks4U+atxw8RxWEA/9HYXffrdfLsPbg9AyEfl
	dK1NItDk8iiipYP5EyVe4dqdHOTxY2UROxEWio1UYGmBLLw4Rfxl9GPchO6/uA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1798398064;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=g/e4ch+QRmgZxNLGf7cL3PX7fdFhIcUnJ/tAuU5/1lg=;
	b=l5V3GKXYCE9q7ujM2uf9bUJtyFeCfcPYJFFEiwTAuSWwxSZIRaKLduOeWuLLmEmn+csLxl
	KH6318n0wEiCUABw==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 7DF58E008C3;
	Mon, 28 Dec 2026 04:01:03 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 6F17B220012C; Mon, 28 Dec 2026 04:01:03 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lintao Zhang <zaptlang@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] fat: Add a simple checker to fat_get_cluster for the
 currupted image
In-Reply-To: <CAOwZfAZkhj+4kFHxOaEmU6suwBNVchGGv-L+5XqGwCxLY5_Zhw@mail.gmail.com>
References: <CAOwZfAaHNrcQMY-0H3JA_+=bv7tPVewxX6vuemdqZN9s1ydadg@mail.gmail.com>
	<87bj676koo.fsf@mail.parknet.co.jp>
	<CAOwZfAZkhj+4kFHxOaEmU6suwBNVchGGv-L+5XqGwCxLY5_Zhw@mail.gmail.com>
Date: Mon, 28 Dec 2026 04:01:03 +0900
Message-ID: <87zetq5z0w.fsf_-_@mail.parknet.co.jp>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Current code didn't check all clusters in the chain. So this changes a
simple checker to check.

Reported-by: Zapt Lang <zaptlang@gmail.com>
Tested-by: Zapt Lang <zaptlang@gmail.com>
Signed-off-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
---
 fs/fat/cache.c  |    8 +++++++-
 fs/fat/fat.h    |    1 +
 fs/fat/fatent.c |   21 ++++++++++++++-------
 3 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/fs/fat/cache.c b/fs/fat/cache.c
index 1b87354..f42e522 100644
--- a/fs/fat/cache.c	2026-12-27 19:24:42.934384365 +0900
+++ b/fs/fat/cache.c	2026-12-27 19:25:53.800122234 +0900
@@ -258,7 +258,7 @@ int fat_get_cluster(struct inode *inode,
 			goto out;
 		}
 
-		nr = fat_ent_read(inode, &fatent, *dclus);
+		nr = __fat_ent_read(inode, &fatent, *dclus);
 		if (nr < 0)
 			goto out;
 		else if (nr == FAT_ENT_FREE) {
@@ -270,6 +270,12 @@ int fat_get_cluster(struct inode *inode,
 		} else if (nr == FAT_ENT_EOF) {
 			fat_cache_add(inode, &cid);
 			goto out;
+		} else if (!fat_valid_entry(sbi, nr)) {
+			fat_fs_error_ratelimit(sb,
+				"%s: invalid cluster entry (i_pos %lld, entry %08x)",
+				__func__, MSDOS_I(inode)->i_pos, nr);
+			nr = -EIO;
+			goto out;
 		}
 		(*fclus)++;
 		*dclus = nr;
diff --git a/fs/fat/fat.h b/fs/fat/fat.h
index cc706d8..3bebef1 100644
--- a/fs/fat/fat.h	2026-12-27 19:24:42.934384365 +0900
+++ b/fs/fat/fat.h	2026-12-27 19:25:53.800195061 +0900
@@ -390,6 +390,7 @@ static inline bool fat_valid_entry(struc
 }
 
 extern void fat_ent_access_init(struct super_block *sb);
+int __fat_ent_read(struct inode *inode, struct fat_entry *fatent, int entry);
 extern int fat_ent_read(struct inode *inode, struct fat_entry *fatent,
 			int entry);
 extern int fat_ent_write(struct inode *inode, struct fat_entry *fatent,
diff --git a/fs/fat/fatent.c b/fs/fat/fatent.c
index acb77bc..061f001 100644
--- a/fs/fat/fatent.c	2026-12-27 19:24:42.934384365 +0900
+++ b/fs/fat/fatent.c	2026-12-27 19:26:59.715483906 +0900
@@ -350,7 +350,7 @@ static inline int fat_ent_update_ptr(str
 	return 1;
 }
 
-int fat_ent_read(struct inode *inode, struct fat_entry *fatent, int entry)
+int __fat_ent_read(struct inode *inode, struct fat_entry *fatent, int entry)
 {
 	struct super_block *sb = inode->i_sb;
 	struct msdos_sb_info *sbi = MSDOS_SB(inode->i_sb);
@@ -358,12 +358,6 @@ int fat_ent_read(struct inode *inode, st
 	int err, offset;
 	sector_t blocknr;
 
-	if (!fat_valid_entry(sbi, entry)) {
-		fatent_brelse(fatent);
-		fat_fs_error_ratelimit(sb, "invalid access to FAT (entry 0x%08x)", entry);
-		return -EIO;
-	}
-
 	fatent_set_entry(fatent, entry);
 	ops->ent_blocknr(sb, entry, &offset, &blocknr);
 
@@ -376,6 +370,19 @@ int fat_ent_read(struct inode *inode, st
 	return ops->ent_get(fatent);
 }
 
+int fat_ent_read(struct inode *inode, struct fat_entry *fatent, int entry)
+{
+	struct super_block *sb = inode->i_sb;
+
+	if (!fat_valid_entry(MSDOS_SB(sb), entry)) {
+		fatent_brelse(fatent);
+		fat_fs_error_ratelimit(sb, "invalid access to FAT (entry 0x%08x)", entry);
+		return -EIO;
+	}
+
+	return __fat_ent_read(inode, fatent, entry);
+}
+
 /* FIXME: We can write the blocks as a bigger chunk. */
 static int fat_mirror_bhs(struct super_block *sb, struct buffer_head **bhs,
 			  int nr_bhs)
_

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
