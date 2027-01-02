Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874567;
	b=5KIIz2/5z0T2XtQIKXWvxg9BVRouX5Ws2iWkWeLe4zEU9ES60RbicLecOw4hgpgdoIjf
	 8/qK/lpcTRXlKQvUmFdyhQuGy1qz7vnZJNca+4nehPovmGqeCc73zC6YnuSFJOZ7zF3no
	 NsGuIbIOc4IXNWAlthC54TbYaUDbPmb6yE7ujRKLX+KWyyHs7mA8Bwbni5mKmU11rWFqa
	 btuE1v9EdYJZ0d+/6uEeMSek2IU/ntEUyS5HLDQfHZ4q66PJy4/WvmPwJo7JtHdRT015T
	 YO2bNQZS3D91ntvGcVMlU+ICiwI/Cu6PWBm3m2+D1hn3+NP+YsHfadAqMpRRPJPoZyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sOVp3J10EFqSMcs9wrErnesbRJoO1faq6a9ZABvwcKE=;
	b=GUD59WRGrUDIcfd4+0B7xkRK3WORaGHhGq22VOxpQTU5J8YZb/e0GirpLGAr3ti8kcEF
	 7J1PXcB1u0wDXiBKAxDVeSF5XxqAatR8j8KMCDBSFAIhxELZSRLxKG7UggFigC2qD2JJe
	 nYXkWO4azT19Vlt+YVSdCVr5QFGh1LdLX/X8TXFGL1j6KF/5SClOVMB3+5mK4nrwjimov
	 iBNPXL7KNGAhxSBfRK6pInAo9+WMj8P+IMksU/T/eld1sm+lasu0YUKMoWTRk3yJPXYji
	 ZA3nJe0vEE8wGO1Y6/WZN4ho5BtE36bMLHlu+PdsWyFVzIARS5Vg4YIMGuVILCIJfIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnwvgzV6;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3152606A683
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 07:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3152606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnwvgzV6
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2f59de176so6475558b3a.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 23:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798874566; x=1799479366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sOVp3J10EFqSMcs9wrErnesbRJoO1faq6a9ZABvwcKE=;
        b=qnwvgzV6OjfctRD15uIBcm637CjT1GwM+wd1u0wx3y8nTm+Z6QInTPbgg00sWTBbBZ
         n63D75T3zvVhlIRuWrb7r7iey8Od/rXwmj9KgP5yJdM+XVr8CPOnPwP53iSdnOoS4mXq
         rP02rO1tRxXmxm/1jIj8RCipsJWZWW91ofY5VZAWziTOU7p1ZwYVYRw8bFiaWiSA38VT
         bNOk4TAOQE+qr9IAwzVkXIbnEQY5fYg0oqmSQphukzX3eLDAxM36Cle1d1PmDETactxu
         ieWNgx1itM3KmLS6z+YljdqdGFfR1Nb2agbk/hgoZNSMmdxfeebVNZoj7qn8cVdyGJGr
         ZTGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874566; x=1799479366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOVp3J10EFqSMcs9wrErnesbRJoO1faq6a9ZABvwcKE=;
        b=dvR+Xb7o9mu1Fa6dJ5LowGA6Qc1tAB4eRv46Bp38Rzr8PD6r0p8Fnn3ybyl/cE/v84
         nTdh5Tq3JB8tEoI8Uxuk6TYjUlW0BkbqKEE+RXXAioCFcK3WZyyviaDe1l9vIi/REEyW
         as8eLVmBcmzigcCrjfCJnIQyn5n9Po8gDHScMQIrLa7NKOlfmr2JWY91aMazIFj3hWe6
         86z+1abcCzoc1clWJFNFqMYYlOqsE0RoBAjoJfgZ0NBF0ZhDTksafXnYDZakSx14ZVVP
         iT7/sa9qIC/9VUS6TpjLiWssLIbe2XEFkIMkLlWeJmdxEil1y1gmhKvCbCLoso9qy0Qw
         vYfg==
X-Gm-Message-State: AB4q+uFTpgATqqGYIgpLxbWsKlPEQhFRoM96VtehYXuWBLMg65rYJxOa
	ZkyECyI19Co33fHK332UiNsGeuAtOiFwvkrnoyWbRMHxTDPp5sm4cXgbuNFm8IDNWq4=
X-Gm-Gg: AZFdTZfzXmUw7ZoJkM3drG5jA950OrYbgpIXm1ahyPpoNcgRANrjZJxxOqqcxI0e57U
	rpClzMQSwQgQI3WQ+QeSlFkcl4JXyRZdZBhF6AdrrnPH7arJo3lZedBux4/IagxliOMICM73pLm
	kxCUsz0EJHsBc9fZ5IDad07rwBDPXPhHBVOboH9Fh1M0i1huBQpbV9OfGLIyt/VxjexdYt22D0K
	d8j9s8SzO52EqSEuigocTYKM0RtyLzo7usy78N+0L3tAFjubXU8BGfcojFvT4i3u4DCbSo6YgRl
	oHVp636ohp7KXZYFGawQ1TeMkDbMIrqdNqUzRJS/C7zm8JyGqh4q/SkteP/Ojb6XCHtCZ8Y74wy
	q81N7LTGbLLxACXjxR5YAJefo2KIDw1mn2GcewDqM4/5H4GWoI0gHHr9n6BgIadrNe8KHd+MLCn
	s3ckb1cyKSGiKl3gyy7vEf3RpaZO08l+okLARr+TEaVgrb5jG4ZIiezuAFhq+IAXE+W+fkI9kBs
	MuUczmNqM2xBPwImyk4VfN8rqp/cPpO9b9AhCqzPdxLaHllrNegbLgjzDfNBVr+G4Dpzx6fiC9f
	wTLgCx0oQ3F5l+5D++Lzta4Eeav8ju2xn+mVWhtouOE4vADBsvo2+d95IWhg6BvaIwMqbFVCZ9/
	SMNa4MDteiDT4HTqYjEdunpuqhKE9KQ+1xVEiOOHkfw==
X-Received: by 2002:a05:6a00:408e:b0:8f2:3ad8:43d8 with SMTP id d2e1a72fcca58-8f274e269f4mr25987020b3a.41.1798874566009;
        Fri, 01 Jan 2027 23:22:46 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b0e0sm29451377b3a.17.2027.01.01.23.22.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:22:45 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] udf: detect loops in the extent list of a file
Date: Sat,  2 Jan 2027 15:22:42 +0800
Message-Id: <20270102072242.28988-1-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

An extent list can continue in an allocation extent. udf_next_aext()
follows at most UDF_MAX_INDIR_EXTS of them in a row, but this is counted
for each call. If an allocation extent holds at least one extent and then
leads back to itself or to an earlier one, each call succeeds, and callers
which walk to the end of the list never finish. udf_discard_prealloc()
and udf_insert_aext() do this when a file is extended or written to. The
task can not be killed and keeps the inode locked.

Commit e614c3e35a66 ("udf: check the unallocated space table when it is
loaded") detects such a loop in the unallocated space table. Do the same
for all users of udf_next_aext(): remember an allocation extent in struct
extent_position, at doubling intervals, and fail if the walk comes back to
it. This does not limit the length of valid lists. The new fields have to
be initialized, so clear the positions which were only partly set.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI assistant,
was used to analyze it and to write this fix and changelog.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Chiachih Wu <wuchiachih@gmail.com>
---
Reproduced, and the fix tested, on mainline at 4282ca8931bb (x86_64 in
QEMU, 2 CPUs). Not tested on real hardware. A file with 2000 extents
gives the same content in about the same time without and with the patch.

xfstests on the same kernel (also in QEMU, 3 GB devices, mkudffs
--media-type=hd), 632 generic tests: 148 pass, 475 do not apply to udf or
this setup, 7 fail. generic/113 and generic/346 do not finish in this
emulated setup, and 21 slow tests were left out.
The results are the same without and with the patch. The volumes were not
checked after the tests.

A reproducer is available on request.

 fs/udf/balloc.c |  6 +++---
 fs/udf/inode.c  | 31 +++++++++++++++++++++++++++----
 fs/udf/namei.c  |  2 +-
 fs/udf/super.c  |  2 +-
 fs/udf/udf_i.h  |  3 +++
 5 files changed, 35 insertions(+), 9 deletions(-)

diff --git a/fs/udf/balloc.c b/fs/udf/balloc.c
index 94baaa8fc7..65740e7386 100644
--- a/fs/udf/balloc.c
+++ b/fs/udf/balloc.c
@@ -376,7 +376,7 @@ static void udf_table_free_blocks(struct super_block *sb,
 	uint32_t start, end;
 	uint32_t elen;
 	struct kernel_lb_addr eloc;
-	struct extent_position oepos, epos;
+	struct extent_position oepos = {}, epos = {};
 	int8_t etype;
 	struct udf_inode_info *iinfo;
 	int ret = 0;
@@ -507,7 +507,7 @@ static int udf_table_prealloc_blocks(struct super_block *sb,
 	int alloc_count = 0;
 	uint32_t elen, adsize;
 	struct kernel_lb_addr eloc;
-	struct extent_position epos;
+	struct extent_position epos = {};
 	int8_t etype = -1;
 	struct udf_inode_info *iinfo;
 	int ret = 0;
@@ -572,7 +572,7 @@ static udf_pblk_t udf_table_new_block(struct super_block *sb,
 	uint32_t adsize;
 	uint32_t elen, goal_elen = 0;
 	struct kernel_lb_addr eloc, goal_eloc;
-	struct extent_position epos, goal_epos;
+	struct extent_position epos = {}, goal_epos = {};
 	int8_t etype, goal_etype = 0;
 	struct udf_inode_info *iinfo = UDF_I(table);
 	int ret = 0;
diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index e9de5560d3..494c5f6085 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -735,7 +735,7 @@ static int udf_extend_file(struct inode *inode, loff_t newsize)
 static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 {
 	struct kernel_long_ad laarr[EXTENT_MERGE_SIZE];
-	struct extent_position prev_epos, cur_epos, next_epos;
+	struct extent_position prev_epos = {}, cur_epos, next_epos;
 	int count = 0, startnum = 0, endnum = 0;
 	uint32_t elen = 0, tmpelen;
 	struct kernel_lb_addr eloc, tmpeloc;
@@ -2050,7 +2050,7 @@ int udf_setup_indirect_aext(struct inode *inode, udf_pblk_t block,
 	struct super_block *sb = inode->i_sb;
 	struct buffer_head *bh;
 	struct allocExtDesc *aed;
-	struct extent_position nepos;
+	struct extent_position nepos = {};
 	struct kernel_lb_addr neloc;
 	int ver, adsize;
 	int err = 0;
@@ -2266,6 +2266,24 @@ void udf_write_aext(struct inode *inode, struct extent_position *epos,
  */
 #define UDF_MAX_INDIR_EXTS 16
 
+/*
+ * An allocation extent of a corrupted file can lead back to an earlier one.
+ * Compare each one with a marked one, and move the mark when the number of
+ * allocation extents seen is a power of two. A loop is then always found,
+ * while a valid list can have any length.
+ */
+static bool udf_check_extent_loop(struct extent_position *epos,
+				  const struct kernel_lb_addr *next)
+{
+	if (epos->indirects &&
+	    epos->mark.logicalBlockNum == next->logicalBlockNum &&
+	    epos->mark.partitionReferenceNum == next->partitionReferenceNum)
+		return true;
+	if (is_power_of_2(++epos->indirects))
+		epos->mark = *next;
+	return false;
+}
+
 /*
  * Returns 1 on success, -errno on error, 0 on hit EOF.
  */
@@ -2291,6 +2309,12 @@ int udf_next_aext(struct inode *inode, struct extent_position *epos,
 				inode->i_ino);
 			return -EFSCORRUPTED;
 		}
+		if (udf_check_extent_loop(epos, eloc)) {
+			udf_err(inode->i_sb,
+				"loop in the extent list of inode %llu\n",
+				inode->i_ino);
+			return -EFSCORRUPTED;
+		}
 
 		epos->block = *eloc;
 		epos->offset = sizeof(struct allocExtDesc);
@@ -2520,9 +2544,8 @@ int inode_bmap(struct inode *inode, sector_t block, struct extent_position *pos,
 
 	iinfo = UDF_I(inode);
 	if (!udf_read_extent_cache(inode, bcount, &lbcount, pos)) {
-		pos->offset = 0;
+		memset(pos, 0, sizeof(*pos));
 		pos->block = iinfo->i_location;
-		pos->bh = NULL;
 	}
 	*elen = 0;
 	do {
diff --git a/fs/udf/namei.c b/fs/udf/namei.c
index c6c0f1c55d..ab5ad309e6 100644
--- a/fs/udf/namei.c
+++ b/fs/udf/namei.c
@@ -135,7 +135,7 @@ static int udf_expand_dir_adinicb(struct inode *inode, udf_pblk_t *block)
 	udf_pblk_t newblock;
 	struct buffer_head *dbh = NULL;
 	struct kernel_lb_addr eloc;
-	struct extent_position epos;
+	struct extent_position epos = {};
 	uint8_t alloctype;
 	struct udf_inode_info *iinfo = UDF_I(inode);
 	struct udf_fileident_iter iter;
diff --git a/fs/udf/super.c b/fs/udf/super.c
index 075d76bd6c..7e816d2733 100644
--- a/fs/udf/super.c
+++ b/fs/udf/super.c
@@ -2631,7 +2631,7 @@ static unsigned int udf_count_free_table(struct super_block *sb,
 	unsigned int accum = 0;
 	uint32_t elen;
 	struct kernel_lb_addr eloc;
-	struct extent_position epos;
+	struct extent_position epos = {};
 	int8_t etype;
 
 	mutex_lock(&UDF_SB(sb)->s_alloc_mutex);
diff --git a/fs/udf/udf_i.h b/fs/udf/udf_i.h
index fdaa88c49c..8f78eddb85 100644
--- a/fs/udf/udf_i.h
+++ b/fs/udf/udf_i.h
@@ -6,6 +6,9 @@ struct extent_position {
 	struct buffer_head *bh;
 	uint32_t offset;
 	struct kernel_lb_addr block;
+	/* Loop detection, see udf_check_extent_loop() */
+	uint32_t indirects;
+	struct kernel_lb_addr mark;
 };
 
 struct udf_ext_cache {

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0

