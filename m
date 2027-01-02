Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903845;
	b=O6GDsDLaXBfspOZdcNtdtp2NsB76r5oX49dGfg/9jFGYXCBJvrcyYdKDyKY4uDnrLHEu
	 xpEi5ek7g2knqjIz1nj3fPMSQ7nBlL8nrE5SRkazP1H/inrPEZqu3JNiIYWV4EyPpIE6Y
	 hfkQW/0x6cmEmEems0VNEYRfxP0nRkH9NWTwvSUhObK1/0zWaC73ezA4Ixl0/HS23khpn
	 V88CwIDFubpoV9WetBI+h4oVYm594CjESApSCikgk5tQeorb46/y7M2pYtuWIaHxvPFSl
	 jUBVXvssRZ8R84AjWdvAvDzbvjuz7d/fGG2I1DZCjM8JjEfR+/TMk3Gw1MfUR+LXmBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903845;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xg/oni/LStwkxpSWDReHCW0BgSfWeiQVQCdB+oCvHW4=;
	b=CNqvXyg7z9CxpleCZ/5cuFFryGUkBpj0w2Rvg7+f7AJBuHzNn+SN3NREVNBoyTZ/A/G9
	 GeYpwNqzATCmLm6wjU91M/ECvjnSKUeAKAoRj7foyxqto2LdXtZa4wUcpRiGGx2EglHBl
	 /k8/BgFCJGhApA1Pcn5vUTIlN7/wml8Mi7YrZXi8qv8CJSXn6m2446nYcO75YqbovQkDW
	 HWVjcB3c8Xjx8DpN78JaHRWJG23ZzItI/VqsvQX2iVCApUGMKbK1ZxOclIuNpWR9sobLO
	 aSLYHCkAN7ApMaW2giL7qLtVasa6w4TqTKDb6aU59/D7hct9KeLmQMRW6MvK39G/biQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfw4pAfh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BD6606A6A7;
	Sat,  2 Jan 2027 15:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfw4pAfh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903845;
	b=L3zvPq02lUEAb05oLrwuqUgRFCUfgtaPhdszcEQ6ZKBE6sarkYByhOqwqBpt9w3b6IQQ
	 qfP6nG1iDhqcaihYDm8D/Q4Cd859G/G+KBdDqBWPa6EmsQgpsbuqHB33+pdKH1pX2ZFFC
	 zRMH4kJQMd11kmO9up0Fj8aj4kehqv8s4fq2+hZt79RpmERo4pt/NVgUqu24/S9sqbyBe
	 aSbR7fIhZaQ/kenjNd7hAh8UrhGIIRlhSHCPLDMCQegQe8cMO48pycnjvtL86Xb2BPfJv
	 ZwOliwZuaqxMT9epes3ivB5T8hOeJ+Z42PTXQCIOfAuEdbtZPvOQFTJnblHPcEk322A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903845;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xg/oni/LStwkxpSWDReHCW0BgSfWeiQVQCdB+oCvHW4=;
	b=CYTM6X3NHTj60ET8W1Bx1U/IU6f6I6hoBKIh767k1FixrZhWLw5nCFPiHrVnQwUY8qY2
	 jyNnDRAjRngQaoUwFpR6jbZLdlcJGaiGAya18+trA0688bbx3EtNqPhW1MsY9U9d8Ojft
	 t6kceP3kgLKiTvyOXsuXkIqrfPyJg+J4KJIO9xOtqwBcva4WZFApG22f5ltPWxZuZamLh
	 moMOo5DZTithiV6VWVgb4+i5HjgIQgjb0wIdcQpLMfLmPigS/c2NEhgl7f/0oo9siCfJJ
	 pDmn40dyKo6UPlv3+zuqJoI6NbjKdmeQSJIaN+t/Zs/1VGFv27cKclILHvMc3QwYoZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1721D1F008AE;
	Sat,  2 Jan 2027 15:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903845;
	bh=xg/oni/LStwkxpSWDReHCW0BgSfWeiQVQCdB+oCvHW4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Kfw4pAfhq0bnXIQ+VKBMSeP5DTs8nQVhePfCsxXPPiuW4/QoWzaShvhizBgiN2fii
	 uyknyAaAyhbARXv0G7QDOViZL6B805+bSCtAj0cmGQrgZYNQVFUHFu3L8hcEFAucNZ
	 KaYrBjnh35aAhH5RNLNCC8iAyGoBRzFBDtpfE/nrjBPw3d+24s0PSa6RjOHU/CgWgY
	 VTZvKdV8SOl9wvxuirxcnIdbCM/t+jSqErxBbtNjMYHCrdaoUypxx86PnPGgNoFED6
	 W724Vz/1ATgCUnI/4PANKnYffbRjIejFWQKg3J5pwVX30FZo9kF5HUkc335XqEHdSo
	 EsUKiZL5VQJ2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9688E59617;
	Sat,  2 Jan 2027 15:30:42 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:27:06 +0000
Subject: [PATCH 7.4.y 08/10] exfat: zero invalid VDL tails in buffered and
 direct reads
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-exfat-data-loss-7-4-y-v1-8-baf50db3c0d7@gmail.com>
References: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903838; l=13815;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=FyMysgpQpxQUbCAUIPTu8uZNNSSDnvb63exf8Q+1+Z0=;
 b=XMhtyutJz+wnN/dCZsqzjKLrH+IC6QIfZM1mcWXmtbqw6YpYO2zeY5GvaHmnus6GTBvrJ68oW
 ccKL1QSZ/n2BAIEK3Qq9HA0vP7z3Jr2kJx5RvE3JeagEyZ2TKx9R468
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Chi Zhiling <chizhiling@kylinos.cn>

commit bf135fbe21e2bdf6017b86ade0fa2db9c94e745b upstream.

Reading the block that contains VDL also reads bytes beyond that
boundary. Zero those bytes before the range becomes uptodate, including
when a short user copy leaves part of a write untouched.

Use the same VDL snapshot for mapping lookup and validity checks. After
locking the folio, retry a stale mapping and zero invalid bytes from
read_folio_range before iomap marks the range uptodate. Use
iomap_bio_read_folio_range_sync() for the synchronous read and preserve
the mapping snapshot until asynchronous reads complete as well.

Track initialized block tails under the folio lock and clamp that state
on truncate. Remove the earlier zeroing from iomap_begin and stop using
IOMAP_F_ZERO_TAIL.

Clip direct mappings to the exact VDL boundary. Return -ENOTBLK from
the mapping callback for an unaligned VDL tail and finish a short direct
read with filemap_read(), rather than prechecking VDL in read_iter.
Use the same iomap operations for buffered and direct reads.

Fixes: 9e5711b9cfe3 ("exfat: zero invalid tail on partial overwrites")
Fixes: 867b9c96dc83 ("exfat: add iomap direct I/O support")
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
Co-developed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/exfat_fs.h |   2 +-
 fs/exfat/file.c     |   7 +-
 fs/exfat/iomap.c    | 188 +++++++++++++++++++++++++++++++---------------------
 3 files changed, 120 insertions(+), 77 deletions(-)

diff --git a/fs/exfat/exfat_fs.h b/fs/exfat/exfat_fs.h
index c0e712d90..901ac4ff8 100644
--- a/fs/exfat/exfat_fs.h
+++ b/fs/exfat/exfat_fs.h
@@ -304,7 +304,7 @@ struct exfat_inode_info {
 	 * concurrent update can never regress the value or tear on 32-bit.
 	 */
 	atomic64_t valid_size;
-	/* block-aligned size zeroed in the page cache (>= valid_size) */
+	/* Initialized cache prefix, including block tails; may lag after DIO. */
 	atomic64_t zeroed_size;
 	/* hash by i_location */
 	struct hlist_node i_hash_fat;
diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 51793fb3f..d19c38b78 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -311,10 +311,10 @@ int __exfat_truncate(struct inode *inode)
 		ei->start_clu = EXFAT_EOF_CLUSTER;
 	}
 
-	if (i_size_read(inode) < exfat_get_valid_size(ei)) {
+	if (i_size_read(inode) < exfat_get_valid_size(ei))
 		exfat_set_valid_size(ei, i_size_read(inode));
+	if (i_size_read(inode) < exfat_get_zeroed_size(ei))
 		exfat_set_zeroed_size(ei, i_size_read(inode));
-	}
 
 	if (ei->type == TYPE_FILE)
 		ei->attr |= EXFAT_ATTR_ARCHIVE;
@@ -996,6 +996,9 @@ static ssize_t exfat_file_read_iter(struct kiocb *iocb, struct iov_iter *iter)
 		file_accessed(iocb->ki_filp);
 		ret = iomap_dio_rw(iocb, iter, exfat_iomap_next, NULL, 0,
 				NULL, 0);
+		if (ret >= 0 && iov_iter_count(iter) &&
+		    iocb->ki_pos < i_size_read(inode))
+			ret = filemap_read(iocb, iter, ret);
 	} else {
 		ret = generic_file_read_iter(iocb, iter);
 	}
diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index 44705c847..fccf21ea5 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -7,6 +7,7 @@
 
 #include <linux/iomap.h>
 #include <linux/pagemap.h>
+#include <linux/slab.h>
 
 #include "exfat_raw.h"
 #include "exfat_fs.h"
@@ -39,17 +40,18 @@ const struct iomap_dio_ops exfat_write_dio_ops = {
 };
 
 static int __exfat_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
-		unsigned int flags, struct iomap *iomap, bool may_alloc)
+		unsigned int flags, struct iomap *iomap, bool may_alloc,
+		loff_t valid_size)
 {
 	struct super_block *sb = inode->i_sb;
 	struct exfat_sb_info *sbi = EXFAT_SB(sb);
-	struct exfat_inode_info *ei = EXFAT_I(inode);
 	unsigned int cluster, num_clusters;
 	loff_t cluster_offset, cluster_length;
-	loff_t valid_size = exfat_get_valid_size(ei);
 	int err;
 	bool balloc = false;
 
+	iomap->validity_cookie = valid_size;
+
 	if (!may_alloc) {
 		loff_t isize = i_size_read(inode);
 
@@ -113,17 +115,6 @@ static int __exfat_iomap_begin(struct inode *inode, loff_t offset, loff_t length
 	if (may_alloc || flags & IOMAP_ZERO) {
 		if (balloc)
 			iomap->flags |= IOMAP_F_NEW;
-		else if (iomap->offset + iomap->length >= valid_size) {
-			/*
-			 * This is a write that starts at or extends beyond
-			 * the current valid_size. The region between the old
-			 * valid_size and the end of this write needs to be
-			 * zeroed in the page cache to prevent stale data
-			 * exposure (see IOMAP_F_ZERO_TAIL handling in
-			 * __iomap_write_begin()).
-			 */
-			iomap->flags |= IOMAP_F_ZERO_TAIL;
-		}
 	} else {
 		/*
 		 * valid_size is tracked in byte granularity and
@@ -142,23 +133,24 @@ static int __exfat_iomap_begin(struct inode *inode, loff_t offset, loff_t length
 		if (offset >= valid_size) {
 			iomap->type = flags & IOMAP_REPORT ?
 				IOMAP_HOLE : IOMAP_UNWRITTEN;
+		} else if ((flags & IOMAP_DIRECT) &&
+			   offset + iomap->length >= valid_size &&
+			   !IS_ALIGNED(valid_size, i_blocksize(inode))) {
+			err = -ENOTBLK;
 		} else if (offset + iomap->length > valid_size) {
-			if (flags & IOMAP_REPORT) {
-				/*
-				 * For SEEK_HOLE/SEEK_DATA, clip the length
-				 * to the exact byte boundary (valid_size).
-				 * This ensures the caller gets the precise
-				 * hole position in byte units.
-				 */
+			/*
+			 * Keep SEEK_HOLE/SEEK_DATA and direct I/O mappings
+			 * at the exact valid_size boundary.
+			 */
+			if (flags & (IOMAP_REPORT | IOMAP_DIRECT))
 				iomap->length = valid_size - iomap->offset;
-			} else
+			else
 				iomap->length = round_up(valid_size,
 							 i_blocksize(inode)) -
 								iomap->offset;
 		}
 	}
 
-	iomap->flags |= IOMAP_F_MERGED;
 out:
 	mutex_unlock(&sbi->s_lock);
 	return err;
@@ -167,33 +159,15 @@ static int __exfat_iomap_begin(struct inode *inode, loff_t offset, loff_t length
 static int exfat_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
 {
-	return __exfat_iomap_begin(inode, offset, length, flags, iomap, false);
+	return __exfat_iomap_begin(inode, offset, length, flags, iomap, false,
+				exfat_get_valid_size(EXFAT_I(inode)));
 }
 
 static int exfat_write_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
 {
-	struct exfat_inode_info *ei = EXFAT_I(inode);
-	loff_t valid_size = exfat_get_valid_size(ei);
-	loff_t end;
-	int err;
-
-	err = __exfat_iomap_begin(inode, offset, length, flags, iomap, true);
-	if (err || flags & (IOMAP_DIRECT | IOMAP_FAULT) ||
-	    iomap->flags & IOMAP_F_NEW)
-		return err;
-
-	end = iomap->offset + iomap->length;
-	if (end >= valid_size ||
-	    round_up(end, i_blocksize(inode)) <= valid_size)
-		return 0;
-
-	/*
-	 * Zero the invalid bytes from valid_size to the end of the block
-	 * to prevent stale data from being exposed through the page cache.
-	 */
-	return iomap_truncate_page(inode, valid_size, NULL, exfat_iomap_next,
-				   NULL, NULL);
+	return __exfat_iomap_begin(inode, offset, length, flags, iomap, true,
+				exfat_get_valid_size(EXFAT_I(inode)));
 }
 
 DEFINE_IOMAP_ITER_NEXT(exfat_iomap_next, exfat_iomap_begin);
@@ -208,7 +182,8 @@ static int exfat_swap_iomap_begin(struct inode *inode, loff_t offset,
 	 * ranges. Do not report the VDL tail as a hole.
 	 */
 	return __exfat_iomap_begin(inode, offset, length,
-			flags & ~IOMAP_REPORT, iomap, false);
+				flags & ~IOMAP_REPORT, iomap, false,
+				exfat_get_valid_size(EXFAT_I(inode)));
 }
 
 static DEFINE_IOMAP_ITER_NEXT(exfat_swap_iomap_next,
@@ -236,12 +211,6 @@ static int exfat_write_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 	if (exfat_advance_valid_size(ei, end))
 		dirtied = true;
 
-	/*
-	 * IOMAP_F_ZERO_TAIL zeroes the remainder of the last block. Track that
-	 * block as zeroed so later valid_size extensions do not zero it again.
-	 */
-	if (iomap->flags & IOMAP_F_ZERO_TAIL)
-		end = round_up(end, i_blocksize(inode));
 	exfat_advance_zeroed_size(ei, end);
 
 	if (dirtied || iomap->flags & IOMAP_F_SIZE_CHANGED)
@@ -253,6 +222,60 @@ static int exfat_write_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 DEFINE_IOMAP_ITER_NEXT_END(exfat_write_iomap_next, exfat_write_iomap_begin,
 		exfat_write_iomap_end);
 
+static void exfat_zero_invalid_range(struct folio *folio, loff_t pos,
+				     size_t len, loff_t valid_size)
+{
+	loff_t start = max(pos, valid_size);
+
+	if (start < pos + len)
+		folio_zero_segment(folio, offset_in_folio(folio, start),
+				   offset_in_folio(folio, pos) + len);
+}
+
+static struct folio *exfat_iomap_get_folio(struct iomap_iter *iter, loff_t pos,
+					   unsigned int len)
+{
+	struct folio *folio = iomap_get_folio(iter, pos, len);
+
+	if (!IS_ERR(folio))
+		iter->iomap.private = folio;
+	return folio;
+}
+
+static bool exfat_iomap_valid(struct inode *inode, const struct iomap *iomap)
+{
+	struct folio *folio = iomap->private;
+	loff_t valid_size = exfat_get_valid_size(EXFAT_I(inode));
+	loff_t old_valid_size = iomap->validity_cookie;
+
+	if (valid_size == old_valid_size)
+		return true;
+	if (!folio)
+		return false;
+
+	return old_valid_size >= folio_next_pos(folio) ||
+		valid_size <= folio_pos(folio);
+}
+
+/* Called after iomap_valid(), with the destination folio still locked. */
+static int exfat_iomap_read_folio_range(const struct iomap_iter *iter,
+					struct folio *folio, loff_t pos, size_t len)
+{
+	loff_t valid_size = iter->iomap.validity_cookie;
+	int error = 0;
+
+	if (pos < valid_size)
+		error = iomap_bio_read_folio_range_sync(iter, folio, pos, len);
+
+	/*
+	 * Sanitize all invalid bytes before iomap marks this range uptodate,
+	 * including bytes that a short user copy may leave untouched.
+	 */
+	if (!error)
+		exfat_zero_invalid_range(folio, pos, len, valid_size);
+	return error;
+}
+
 static void exfat_iomap_put_folio(struct inode *inode, loff_t pos,
 				  unsigned int copied, struct folio *folio)
 {
@@ -261,6 +284,8 @@ static void exfat_iomap_put_folio(struct inode *inode, loff_t pos,
 
 		if (exfat_advance_valid_size(ei, pos + copied))
 			mark_inode_dirty(inode);
+		exfat_advance_zeroed_size(ei,
+					  round_up(pos + copied, i_blocksize(inode)));
 	}
 
 	folio_unlock(folio);
@@ -268,7 +293,10 @@ static void exfat_iomap_put_folio(struct inode *inode, loff_t pos,
 }
 
 const struct iomap_write_ops exfat_iomap_write_ops = {
+	.get_folio	= exfat_iomap_get_folio,
 	.put_folio	= exfat_iomap_put_folio,
+	.iomap_valid	= exfat_iomap_valid,
+	.read_folio_range = exfat_iomap_read_folio_range,
 };
 
 /*
@@ -290,7 +318,8 @@ static ssize_t exfat_writeback_range(struct iomap_writepage_ctx *wpc,
 	if (offset < wpc->iomap.offset ||
 	    offset >= wpc->iomap.offset + wpc->iomap.length) {
 		error = __exfat_iomap_begin(inode, offset, len,
-				0, &wpc->iomap, false);
+				0, &wpc->iomap, false,
+				exfat_get_valid_size(EXFAT_I(inode)));
 		if (error)
 			return error;
 	}
@@ -303,41 +332,52 @@ const struct iomap_writeback_ops exfat_writeback_ops = {
 	.writeback_submit	= iomap_ioend_writeback_submit,
 };
 
-/**
- * exfat_iomap_read_end_io - iomap read bio completion handler for exFAT
- * @bio: bio that has completed reading
- *
- * exfat_iomap_begin() rounds up MAPPED extents to the block boundary of
- * valid_size. This ensures that any subsequent blocks are treated as
- * IOMAP_UNWRITTEN, but it also causes the "straddle block" containing
- * valid_size to be read from disk. The disk data beyond valid_size in
- * this block is stale and must be zeroed to prevent data leakage.
- */
-static void exfat_iomap_read_end_io(struct bio *bio)
+struct exfat_iomap_read_ctx {
+	loff_t valid_size;
+};
+
+static void exfat_iomap_finish_read(struct bio *bio, loff_t valid_size, int error)
 {
-	int error = blk_status_to_errno(bio->bi_status);
 	struct folio_iter iter;
 
 	bio_for_each_folio_all(iter, bio) {
 		struct folio *folio = iter.folio;
-		struct exfat_inode_info *ei = EXFAT_I(folio->mapping->host);
-		s64 valid_size;
-		loff_t pos = folio_pos(folio);
-
-		valid_size = exfat_get_valid_size(ei);
-		if (pos + iter.offset < valid_size &&
-		    pos + iter.offset + iter.length > valid_size)
-			folio_zero_segment(folio, offset_in_folio(folio, valid_size),
-					   iter.offset + iter.length);
 
+		exfat_zero_invalid_range(folio, folio_pos(folio) + iter.offset,
+					 iter.length, valid_size);
 		iomap_finish_folio_read(folio, iter.offset, iter.length, error);
 	}
 	bio_put(bio);
 }
 
+static void exfat_iomap_read_end_io(struct bio *bio)
+{
+	struct exfat_iomap_read_ctx *ctx = bio->bi_private;
+	loff_t valid_size = ctx->valid_size;
+
+	kfree(ctx);
+	exfat_iomap_finish_read(bio, valid_size,
+				blk_status_to_errno(bio->bi_status));
+}
+
 static void exfat_iomap_bio_submit_read(const struct iomap_iter *iter,
 		struct iomap_read_folio_ctx *ctx)
 {
+	struct bio *bio = ctx->read_ctx;
+	struct exfat_iomap_read_ctx *read_ctx;
+
+	/* The completion must use the boundary that produced this mapping. */
+	read_ctx = kmalloc_obj(*read_ctx, GFP_NOFS);
+	if (!read_ctx) {
+		int error;
+
+		ctx->read_ctx = NULL;
+		error = submit_bio_wait(bio);
+		exfat_iomap_finish_read(bio, iter->iomap.validity_cookie, error);
+		return;
+	}
+	read_ctx->valid_size = iter->iomap.validity_cookie;
+	bio->bi_private = read_ctx;
 	iomap_bio_submit_read_endio(iter, ctx, exfat_iomap_read_end_io);
 }
 

-- 
2.98.0


