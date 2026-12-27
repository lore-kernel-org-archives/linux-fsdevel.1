Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370002;
	b=I+3J5aNjktHghGKrlrLEKSuTbATGbL/HFEyQttfLgSjtEWk00heDv9ElhBbIwUIQxXwB
	 MmIBKOEhl7DiJ00lCLu/ItD6wedhla8dGm4/x31+dYovmghKae6rRivLIy68tLFEhD3Nb
	 +TyJPENXVVmxS6iveB91NUa8UpFTBEKZyhJXIykR0huL8LvMHXKKJlTjMKgF9XB+vliMM
	 GatEtt+GiM9M4L1vmY9IZVkhrZ7KKrCv20fx/T5fjGa4gbMReQ7NbfHKawJMqL4THFsK2
	 6Ii1O33Uen3YCHp9toMtxCDdhKTeaLAwNQLkfZGxEivVNhAGQgNMxyJxw8/xyXVbsKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370002;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=uFoh2sPmJUrJVC5BGlA7w4MrEWvbPnvPv1jESCg0JU4=;
	b=wkRDY3jN8zb0aQQIMFMOFtIYwgvACVflw+bvrYKVtvvR5YAsto5pwmFtV+iKTyqu1gVl
	 TzCnxejeiMqHq+wqMDZ4j7BYszbkdLaUKZSgEjYrF/Cc1Qs9X0/3tNfYtvHp/LhIXs4YN
	 Z8ooGO4Q8lEzgaaYzrtxSPvDWO5Hmh+JrnoX84s3qhLvHsoUvLkFrGjZA2M8xWCJv86ZK
	 Axx64WInpM+xNim7+pIyFxbX/N7AIIXgHsE5fUHzrxwzZ/zA49WL8ja0rn68KgAhYg448
	 Sl08eckGJTylBPCqmM58n1eSjHPdZM3Ioof4FhLASmOmsaqrTRW0Gdc1RRmizRWGOAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=Rra4ery5;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=SL22epMs;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3FB606A31F;
	Sun, 27 Dec 2026 11:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=Rra4ery5;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=SL22epMs
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id 03D552118907;
	Sun, 27 Dec 2026 20:13:12 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1798369992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uFoh2sPmJUrJVC5BGlA7w4MrEWvbPnvPv1jESCg0JU4=;
	b=Rra4ery5DY6ISi6jFwg7hejaM/qfFU/OGXtyR/JQvP0OlwjqhNGLj7VxPZCXWPbSxcFoXP
	QC5aY6bmDkc5R+rVe1H2WNHyEmt9dLYiiJCSxJR9U6s9lYvSMt/+Vqoa+llKnjtXCXnD8T
	q7WXC808vJnZYA2B9O7so3B2FUw7NuNieXzr76YjYy8DWMMbEdznjrz6EW5ZszLD6OTLgD
	N7h+/y1OeeR1OWhLgzuVZwYFarXGN+d/H2W/jjSfXf2wypYwM7vCL/zySGGv5ZMWl9FYlI
	+JidCzsnzzWNQsfWSWfAy7IMlAV2WRXfl60JKIXiYCeN8embxMk+ZOJW6z0r7Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1798369992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uFoh2sPmJUrJVC5BGlA7w4MrEWvbPnvPv1jESCg0JU4=;
	b=SL22epMso/zgavQZwZaKXqZZAEBNhpTICxWtia2d09bBJq3/uTM7otrnYEMRoi2Kr6vych
	K2Gd4zM8VW3MlCCw==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 7BA25E00024;
	Sun, 27 Dec 2026 20:13:11 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 707BD220008A; Sun, 27 Dec 2026 20:13:11 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Zapt Admin <zaptlang@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [FAT] fat_get_cluster returns an unvalidated final cluster
 link; file I/O hits metadata
In-Reply-To: <CAOwZfAaHNrcQMY-0H3JA_+=bv7tPVewxX6vuemdqZN9s1ydadg@mail.gmail.com>
References: <CAOwZfAaHNrcQMY-0H3JA_+=bv7tPVewxX6vuemdqZN9s1ydadg@mail.gmail.com>
Date: Sun, 27 Dec 2026 20:13:11 +0900
Message-ID: <87bj676koo.fsf@mail.parknet.co.jp>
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

Zapt Admin <zaptlang@gmail.com> writes:

> Apologize for sending several emails. This one is the correct one: proper cc and html tag removed.
>
> Hello,
> While auditing the code, I found taht on the FAT filesystem, fat_get_cluster() validates the 
> start cluster and each *intermediate* FAT value (FREE/EOF), but returns the value of the *final* hop
> without a range check. A file whose cluster chain ends in an out-of-range value
> (e.g. 1, a reserved cluster) therefore maps to a block inside the volume metadata,
> and ordinary read/write of the file reads or overwrites metadata sectors, silently.
>
> fat_clus_to_blknr(sbi, 1) = data_start - sec_per_clus, which lands in the
> root-directory region. fat_get_mapped_cluster() turns the unchecked final link into
> that block at fs/fat/cache.c:319 (*bmap = fat_clus_to_blknr(sbi, cluster) + offset).
> The same value in a non-final link is refused as an invalid FAT access, so the
> check is simply missing for the last hop.

Thanks for script to reproduce. This doesn't the cause of crash or
similar though, check is simple.

Well, anyway, can you try this patch?

Thanks.


From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Subject: Add a simple checker to fat_get_cluster for the currupted image
Date: Sun, 27 Dec 2026 19:45:37 +0900

Current code didn't check all clusters in the chain. So this changes a
simple checker to check.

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

