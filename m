Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081214;
	b=S8cstqGL+CHOPq2VS5og2ip+AolOWPQ0g9B9EoTMfJfbMSWvwEZ32bHACgrXwi2RKpZQ
	 /+fEZhiA5DV/4vMyT1ascl8EVJj4TFC1RZ6oHPxOaNre7JlR7OMjJdkBIR1+yAk2Ogkjw
	 SrDdRHEHuHGQu4Qoh+LpCPwnY5zmL7Bdc8FEq4Bz5FMRXSghmVYDa1LeBfCayBMdeFi2D
	 AcMkFquL+MpBy9fmt/loWh3pVlIRXdLs0zkImCKjq9yX63Y1Rzwb+3FuRhtuQ8lE9smX8
	 l0ObvSHc6GFGtySP5OYUy+pL9A3e/z5bg+m9vAehGs40xK5w/2DpBOmaeKJv+zkOSnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dedAJxK7CAq5p8kTYLqdGBfqvg7leJ2rSJSyt1ni7qc=;
	b=HD+Ztteli9l2Mr1J3xXn4f/kAiDskPsTHemyAfe4yS0SSHJMS1n/P9+o/TFldOFDCU7d
	 Bo0jT+8yV7DrbNlfwMHyf+VcTn12FRvt0VepeDOLLm9rUcdKsYOCb4Nxgu1iva6zkD7EW
	 ZbP2j9nSJbhSRluRB+BM5zBE95rtuFl7kw/5ncW0yMSXcd9qTgHQK9Qxf9xFRmHtHVNLh
	 0OEbx4mFp9TJFtmWiuOhuVehDVoMkvaoSXvJ+GoTApEqBfwyU77bUQLpPSFRPbxDAZNmk
	 0bzQVvzTZezcBzM/cNoWKKlYG6HnhosgYe25chANmexFKFPxSH0Lb2DTbKcUTZWZucQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiUVC0UT;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47716606A685
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 03:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47716606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiUVC0UT
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1640606c88.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 19:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081213; x=1798686013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dedAJxK7CAq5p8kTYLqdGBfqvg7leJ2rSJSyt1ni7qc=;
        b=uiUVC0UTZsfQbwxqvMIEA4YDopHTFPeiCx5y2inOGOm6bE2vm+9QE2HpYIsPGSwlyG
         KUU++u3qJPmujrgIH/zNeYyoBx1OuNaiu4jzcaFLZSodYREbp3dYCVKu0hp/JbenN5NO
         eNRvBuQAd2j+c/06Oo/NH0/9mRQCTPl7dqMFYcZlE7xAJjqhxNuqhCvfUsNpGZBBIrJ7
         0UeSPfr6f4KFCKLd6pBjhqJvUdn6U4AGfdbX8sWToCDqONBf+PwXZyIikrTybFoOkqVQ
         mFblQTVtpnhR9wNnipemG/wsuBUmgrnTsPwZzZ7CKTOS4dhc2/CE6HvFGJ/CJPZnPyJp
         n1fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081213; x=1798686013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dedAJxK7CAq5p8kTYLqdGBfqvg7leJ2rSJSyt1ni7qc=;
        b=Lh8ScQX0HjrHeGmDwIqjnhpUxWQx72faA41G1A5aeUQMAHqFh/efJ/C8l2eLi4gRlS
         x2itEokFxb7Q5EptvyaZh77AVOeQJPopv6tgTbMl12clA/hn+AFhQ/ugt7+O7PqrsYn3
         TIEicAgWc84kTvJluyWBSmLIsR6cFmOHS098XwMDV77N/3St88Hdx6xZAENhUx5FeKQp
         i55locy+tQkcd1W7feMWNqEofTpPrGCWodWRViXZSoa0IU7Qe0gYg6zjlKRjRSqU3eE1
         H9gqQR3yr8CvSrjpEVaJ1s+kLNrpWgsrfakawZl2Cn4FqBAICxJQ7nLMa+gWMNj3YakG
         Pkwg==
X-Forwarded-Encrypted: i=1; AL+hErF/+RHn6UFcr1e02hlCjuoYuiul2aU/JtZGLueXVK5ut+eK8wiy68NFOtvGAwZ3eEX/42I8QAEyHLvXjki8@vger.kernel.org
X-Gm-Message-State: AB4q+uEk6Xxsc+Luet5MQTg/nfcusU3PDWZC35WjhTVMKEBCWtTXy3oB
	r3+ihHcVL1FhpF+PmqBx+5TMcPihsqraDr1DV8ZR5kP3YH3c8XRjy5KG
X-Gm-Gg: AZFdTZc61q+YYM5AoMyKEmkyBLR1K671NDVqXZUvav2VLs1Rt1CKyKH8trZj/Mqv7tG
	dPhsvhktutl6WscB5Iiwdb6vp+E5Hs9WHcd7xHmcYINJ+ZImIsFYVi1vQtg5AlathtyadsAteK+
	prl13e0n8tEM9I6EfBPsLOoTiySeX7GpC3SCIE6FU47JJWPI1H06EJWzf1ijOQ2bSrXn2569cM+
	Jkgh+9Zb4uxs6yVzEGF9zSWSjqbuGtvJryO6BBvwIaMV/ekEaoF+yFKNpgpgjn1miQlV37N8ydm
	M8qZbhgOxXLNOBmDno6LYoXVd5CduaaMMGwHjiCoPv1MCsxeSOkKuVnKlP3ydLHPd7OVfnR4XUb
	aMn3H2eNYbC0FGClFdtuHLy/cgtyF4/5NSFqMjuzyCYQpb2Cbei1TLBd5Qa9YSyzCZ44453ktFS
	CbzZDNKh7j/m2WAHmVJ0nWjrbt3XfFl95FR93ovXRCpytsuYXY5LosxkWx/xEOSW8XEKQDJwNMv
	he2AueAtdkxp80r1XOC2W8CrDxvG5LAnX7mTDXJ0qYS/Dte5w+YUvFXrwz6ynZnXPovJXSJyvaO
	R11QtkWJ6nAx2AjJ7JmbfuIeCYrbLarRW6yFmVmDtrzwFVO/hImeVHEg+iyt9GzXLGOoDA1g3fy
	82u7KUGOGeScb5EBYY8K9NOlUK4CEZqs1G5g3
X-Received: by 2002:a05:7300:2302:b0:38a:9ce4:6aa with SMTP id 5a478bee46e88-38b278af0c0mr9234111eec.32.1798081212749;
        Wed, 23 Dec 2026 19:00:12 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm49954874eec.6.2026.12.23.19.00.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:00:12 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] ext4: keep disksize grow blocked on failed zeroed EOF writeback
Date: Thu, 24 Dec 2026 11:00:07 +0800
Message-ID: <20261224030007.47168-2-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>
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

ext4_iomap_end_bio() clears EXT4_STATE_DISKSIZE_GROW_PENDING before
checking the bio status, and ext4_iomap_discard_folio() clears it when
the zeroed folio is discarded.  If the write of the zeroed EOF block
fails, i_disksize can subsequently be extended and crash recovery
exposes the stale contents of the block.

Keep disksize growth blocked after a failed zeroed EOF writeback and
wake up pending waiters by atomically moving the inode from the pending
state to a failed state.  The pending block folio is redirtied so later
writeback retries the current page cache contents instead of re-zeroing
the range, which preserves data written beyond i_disksize and handles
hole or clean unwritten EOF blocks.  A successful writeback of the
blocked range clears both states, so recovery is driven by normal
writeback without holding i_rwsem or adding another synchronous wait.

Operations that would advance i_disksize, remove the orphan entry, or
punch past the frozen boundary sync the blocked range first while
holding i_rwsem or fail with -EIO.  Non-extending overwrites below
i_disksize and KEEP_SIZE fallocate operations do not sync or upgrade
locks.  Unwritten extent conversion past a still-blocked i_disksize is
skipped, fsync reports -EIO while the inode stays blocked, journal flag
changes and bootloader inode swaps reject the blocked inode, and
truncate down below i_disksize invalidates the blocked range.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/ext4.h    |  27 ++++++-
 fs/ext4/extents.c |   5 ++
 fs/ext4/file.c    |  13 ++++
 fs/ext4/fsync.c   |   5 ++
 fs/ext4/inode.c   | 183 +++++++++++++++++++++++++++++++++++++---------
 fs/ext4/ioctl.c   |   6 ++
 fs/ext4/page-io.c |  21 +++++-
 7 files changed, 221 insertions(+), 39 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181..db08e63 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2072,6 +2072,8 @@ enum {
 	EXT4_STATE_DISKSIZE_GROW_PENDING,
 					/* Has zeroed EOF block straddles
 					 * i_disksize awaiting writeback */
+	EXT4_STATE_DISKSIZE_GROW_FAILED,
+					/* Zeroed EOF block writeback failed */
 };
 
 #define EXT4_INODE_BIT_FNS(name, field, offset)				\
@@ -3312,6 +3314,8 @@ extern int ext4_chunk_trans_extent(struct inode *inode, int nrblocks);
 extern int ext4_meta_trans_blocks(struct inode *inode, int lblocks,
 				  int pextents, int alloc_extents);
 void ext4_iomap_clear_disksize_pending(struct inode *inode);
+void ext4_iomap_fail_disksize_pending(struct inode *inode);
+void ext4_iomap_redirty_disksize_pending(struct inode *inode);
 void ext4_iomap_wait_disksize_pending(struct inode *inode);
 unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 						   loff_t *start);
@@ -3831,6 +3835,23 @@ do {								\
 #define EXT4_FREECLUSTERS_WATERMARK 0
 #endif
 
+static inline bool ext4_state_disksize_grow_blocked(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+
+	return READ_ONCE(*word) & ((1UL << pbit) | (1UL << fbit));
+}
+
+static inline bool ext4_state_disksize_failed(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+
+	return READ_ONCE(*word) & (1UL << fbit);
+}
+
 /*
  * Update i_disksize. Requires i_rwsem to avoid races with truncate.
  *
@@ -3846,7 +3867,7 @@ static inline void ext4_update_i_disksize(struct inode *inode, loff_t newsize)
 		     !inode_is_locked(inode));
 	down_write(&EXT4_I(inode)->i_data_sem);
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
@@ -3856,7 +3877,7 @@ static inline void __ext4_set_i_disksize(struct inode *inode, loff_t newsize)
 	WARN_ON_ONCE(!rwsem_is_locked(&EXT4_I(inode)->i_data_sem));
 
 	if (newsize < EXT4_I(inode)->i_disksize ||
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 }
 
@@ -3887,7 +3908,7 @@ static inline int ext4_update_inode_size(struct inode *inode, loff_t newsize)
 		changed = 1;
 	}
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING)) {
+	    !ext4_state_disksize_grow_blocked(inode)) {
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 		changed |= 2;
 	}
diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b026..590f957 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4684,6 +4684,11 @@ static int ext4_alloc_file_blocks(struct file *file, loff_t offset, loff_t len,
 		if (ret)
 			return ret;
 	}
+	if (new_size && ext4_state_disksize_grow_blocked(inode)) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
 
 retry:
 	while (len_lblk) {
diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index fbe5572..994e7cf 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -311,6 +311,13 @@ static ssize_t ext4_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (count <= 0)
 		return count;
 
+	if (ext4_state_disksize_grow_blocked(inode) &&
+	    iocb->ki_pos + count > READ_ONCE(EXT4_I(inode)->i_disksize)) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret)
 		return ret;
@@ -587,6 +594,12 @@ restart:
 		*dio_flags = IOMAP_DIO_FORCE_WAIT;
 	}
 
+	if (*extend) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			goto out;
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret < 0)
 		goto out;
diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
index 2999c2c..86afca5 100644
--- a/fs/ext4/fsync.c
+++ b/fs/ext4/fsync.c
@@ -145,6 +145,11 @@ int ext4_sync_file(struct file *file, loff_t start, loff_t end, int datasync)
 	ret = file_write_and_wait_range(file, start, end);
 	if (ret)
 		goto out;
+	if (ext4_inode_buffered_iomap(inode) &&
+	    ext4_state_disksize_grow_blocked(inode)) {
+		ret = -EIO;
+		goto out;
+	}
 
 	if (!EXT4_SB(inode->i_sb)->s_journal) {
 		ret = ext4_fsync_nojournal(file, start, end, datasync,
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..d6872f8 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -128,18 +128,77 @@ void ext4_inode_csum_set(struct inode *inode, struct ext4_inode *raw,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_csum_set);
 
+static inline unsigned long ext4_iomap_disksize_state_mask(void)
+{
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+
+	return (1UL << pbit) | (1UL << fbit);
+}
+
+static bool ext4_iomap_set_disksize_pending(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	unsigned long mask = ext4_iomap_disksize_state_mask();
+	unsigned long old, new;
+
+	do {
+		old = READ_ONCE(*word);
+		if (old & mask)
+			return false;
+		new = old | (1UL << pbit);
+	} while (cmpxchg(word, old, new) != old);
+
+	return true;
+}
+
 /*
- * Clear the disksize-grow-pending state and wake up all waiters.
- * Called when the pending zeroed EOF block which straddles i_disksize
- * has completed writeback or its folio is discarded.
+ * Clear the disksize-grow-pending and disksize-grow-failed states and
+ * wake up waiters.  Called after the pending zeroed EOF block has been
+ * written back successfully or its pending range was invalidated.
  */
 void ext4_iomap_clear_disksize_pending(struct inode *inode)
 {
-	if (!test_and_clear_wake_up_bit(
-		ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING),
-		ext4_inode_state_wait_word(inode)))
-		return;
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	unsigned long mask = ext4_iomap_disksize_state_mask();
+	unsigned long old;
+
+	for (;;) {
+		old = READ_ONCE(*word);
+		if (!(old & mask))
+			return;
+		if (cmpxchg(word, old, old & ~mask) == old)
+			break;
+	}
 
+	if (old & (1UL << pbit)) {
+		wake_up_bit(word, pbit);
+		trace_ext4_iomap_clear_disksize_pending(inode);
+	}
+}
+
+/*
+ * Atomically transition the pending state to the failed state and wake up
+ * waiters.  If the pending state was already cleared, for example by a
+ * concurrent truncate, do not mark the inode as failed.
+ */
+void ext4_iomap_fail_disksize_pending(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	unsigned long old, new;
+
+	do {
+		old = READ_ONCE(*word);
+		if (!(old & (1UL << pbit)) || (old & (1UL << fbit)))
+			return;
+		new = (old & ~(1UL << pbit)) | (1UL << fbit);
+	} while (cmpxchg(word, old, new) != old);
+
+	wake_up_bit(word, pbit);
 	trace_ext4_iomap_clear_disksize_pending(inode);
 }
 
@@ -192,6 +251,50 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 	return blocksize - (disksize & (blocksize - 1));
 }
 
+static unsigned int ext4_iomap_get_disksize_blocked_range(struct inode *inode,
+							  loff_t *start)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t disksize;
+
+	if (!ext4_state_disksize_grow_blocked(inode))
+		return 0;
+
+	down_read(&EXT4_I(inode)->i_data_sem);
+	disksize = READ_ONCE(EXT4_I(inode)->i_disksize);
+	if (!ext4_state_disksize_grow_blocked(inode) ||
+	    WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize))) {
+		up_read(&EXT4_I(inode)->i_data_sem);
+		return 0;
+	}
+	up_read(&EXT4_I(inode)->i_data_sem);
+	*start = disksize;
+	return blocksize - (disksize & (blocksize - 1));
+}
+
+void ext4_iomap_redirty_disksize_pending(struct inode *inode)
+{
+	loff_t pstart;
+	unsigned int plen;
+	struct folio *folio;
+
+	if (!ext4_inode_buffered_iomap(inode))
+		return;
+	plen = ext4_iomap_get_disksize_blocked_range(inode, &pstart);
+	if (!plen)
+		return;
+
+	folio = filemap_lock_folio(inode->i_mapping, pstart >> PAGE_SHIFT);
+	if (IS_ERR(folio))
+		return;
+	folio_wait_writeback(folio);
+	if (ext4_state_disksize_grow_blocked(inode) &&
+	    !folio_test_dirty(folio))
+		folio_mark_dirty(folio);
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
 static inline int ext4_begin_ordered_truncate(struct inode *inode,
 					      loff_t new_size)
 {
@@ -4453,12 +4556,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
 
 	/*
-	 * Clear the disksize-grow-pending state if the zeroed EOF block
-	 * fails to write back and is discarded.
+	 * The zeroed EOF block failed to write back and was discarded: keep
+	 * disksize growth blocked and the page cache folio dirty so that a
+	 * later writeback retries it.
 	 */
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+	plen = ext4_iomap_get_disksize_blocked_range(inode, &pstart);
 	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
+		ext4_iomap_fail_disksize_pending(inode);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
@@ -4497,11 +4601,12 @@ static int ext4_iomap_writeback_submit(struct iomap_writepage_ctx *wpc,
 
 	/*
 	 * Mark the I/O as DISKSIZE_GROW_IO by setting io_private to
-	 * EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO if it covers the pending range.
-	 * Such I/O will allow or trigger i_disksize advancement in the
-	 * ioend worker.
+	 * EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO if it covers the pending or
+	 * failed range.  A successful I/O of a failed block recovers the
+	 * inode; such I/O will also allow or trigger i_disksize advancement
+	 * in the ioend worker.
 	 */
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+	plen = ext4_iomap_get_disksize_blocked_range(inode, &pstart);
 	if (plen &&
 	    round_down(ioend->io_offset, blocksize) <= pstart &&
 	    round_up(ioend->io_offset + ioend->io_size, blocksize) >=
@@ -4596,6 +4701,8 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 
 	trace_ext4_writepages(inode, wbc);
 	ret = iomap_writepages(&wpc);
+	if (ret && ext4_state_disksize_failed(inode))
+		ext4_iomap_redirty_disksize_pending(inode);
 	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
 	ext4_writepages_up_read(sb, alloc_ctx);
 
@@ -5028,11 +5135,9 @@ static int ext4_iomap_mark_disksize_pending(struct inode *inode, loff_t from)
 	 * zeroed pending block has been written back or the dirty folio
 	 * has been discarded.
 	 */
-	if (likely(folio_test_dirty(folio) &&
-		   !ext4_test_inode_state(inode,
-					  EXT4_STATE_DISKSIZE_GROW_PENDING))) {
-		trace_ext4_iomap_mark_disksize_pending(inode);
-		ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING);
+	if (likely(folio_test_dirty(folio))) {
+		if (ext4_iomap_set_disksize_pending(inode))
+			trace_ext4_iomap_mark_disksize_pending(inode);
 	}
 out:
 	folio_unlock(folio);
@@ -5053,23 +5158,17 @@ int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
 	if (!ext4_inode_buffered_iomap(inode))
 		return 0;
 
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+	plen = ext4_iomap_get_disksize_blocked_range(inode, &pstart);
 	if (!plen || offset > pstart || end < pstart + plen)
 		return 0;
 
+	if (ext4_state_disksize_failed(inode))
+		ext4_iomap_redirty_disksize_pending(inode);
+
 	ret = filemap_write_and_wait_range(inode->i_mapping, pstart,
 					   pstart + plen - 1);
-	if (ret)
-		return ret;
-
-	/*
-	 * The pending bit should have been cleared by the ioend worker,
-	 * which runs before the folio writeback flag is cleared.  The
-	 * caller holds i_rwsem, so no concurrent ext4_block_zero_eof()
-	 * can re-set it.
-	 */
-	WARN_ON_ONCE(ext4_test_inode_state(inode,
-				EXT4_STATE_DISKSIZE_GROW_PENDING));
+	if (ext4_state_disksize_grow_blocked(inode))
+		return ret ? ret : -EIO;
 	return 0;
 }
 
@@ -5246,6 +5345,8 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
 		size = offset + len;
 	if (EXT4_I(inode)->i_disksize >= size)
 		return 0;
+	if (ext4_state_disksize_grow_blocked(inode))
+		return -EIO;
 
 	handle = ext4_journal_start(inode, EXT4_HT_MISC, 1);
 	if (IS_ERR(handle))
@@ -7023,6 +7124,12 @@ static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
 	handle_t *handle;
 	int ret;
 
+	if (ext4_state_disksize_failed(inode)) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
+
 	if (!IS_ALIGNED(oldsize | newsize, i_blocksize(inode))) {
 		ret = ext4_inode_attach_jinode(inode);
 		if (ret)
@@ -7070,6 +7177,12 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	if (newsize == oldsize)
 		goto truncate;
 
+	if (ext4_state_disksize_failed(inode)) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
+
 	/* Shrink. */
 	handle = ext4_journal_start(inode, EXT4_HT_INODE, 3);
 	if (IS_ERR(handle))
@@ -7092,7 +7205,7 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	 * Truncate the zeroed EOF block invalidates the pending disksize
 	 * update, so clear the disksize-grow-pending state.
 	 */
-	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	if (ext4_state_disksize_grow_blocked(inode) &&
 	    (newsize <= EXT4_I(inode)->i_disksize))
 		ext4_iomap_clear_disksize_pending(inode);
 
@@ -7847,6 +7960,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
 		filemap_invalidate_unlock(inode->i_mapping);
 		return err;
 	}
+	if (ext4_state_disksize_grow_blocked(inode)) {
+		filemap_invalidate_unlock(inode->i_mapping);
+		return -EIO;
+	}
 	/* Before switch the inode journalling mode evict all the page cache. */
 	truncate_pagecache(inode, 0);
 
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd..8d34424 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -431,6 +431,12 @@ static long swap_inode_boot_loader(struct super_block *sb,
 	inode_dio_wait(inode);
 	inode_dio_wait(inode_bl);
 
+	if (ext4_state_disksize_grow_blocked(inode) ||
+	    ext4_state_disksize_grow_blocked(inode_bl)) {
+		err = -EIO;
+		goto err_out;
+	}
+
 	truncate_inode_pages(&inode->i_data, 0);
 	truncate_inode_pages(&inode_bl->i_data, 0);
 
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..d660372 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -605,6 +605,10 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * i_data_sem.
 	 */
 	down_write(&ei->i_data_sem);
+	if (ext4_state_disksize_grow_blocked(inode)) {
+		up_write(&ei->i_data_sem);
+		return 0;
+	}
 	i_size = i_size_read(inode);
 
 	/*
@@ -655,11 +659,14 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 	loff_t end = pos + size;
 	unsigned long io_mode = (unsigned long)ioend->io_private;
 	bool is_disksize_grow = (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO);
+	bool redirty_pending = false;
 	handle_t *handle;
 	int credits;
 	int ret, err;
 
 	ret = blk_status_to_errno(ioend->io_bio.bi_status);
+	if (unlikely(ret) && is_disksize_grow)
+		redirty_pending = true;
 	if (is_disksize_grow)
 		trace_ext4_iomap_wb_disksize_pending_complete(ioend->io_inode,
 				ioend->io_offset, ioend->io_size, ret);
@@ -696,7 +703,9 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 			goto out_journal;
 	}
 
-	if (ioend->io_flags & IOMAP_IOEND_UNWRITTEN)
+	if ((ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
+	    !(ext4_state_disksize_grow_blocked(inode) &&
+	      end > READ_ONCE(EXT4_I(inode)->i_disksize)))
 		ret = ext4_convert_unwritten_extents(handle, inode, pos,
 						     size, NULL);
 
@@ -712,6 +721,8 @@ out_err:
 	}
 out:
 	iomap_finish_ioends(ioend, ret);
+	if (redirty_pending)
+		ext4_iomap_redirty_disksize_pending(inode);
 }
 
 /*
@@ -751,8 +762,12 @@ void ext4_iomap_end_bio(struct bio *bio)
 	 * state set in ext4_block_zero_eof() and wake up all waiters
 	 * that will update the inode i_disksize.
 	 */
-	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
-		ext4_iomap_clear_disksize_pending(ioend->io_inode);
+	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO) {
+		if (ioend->io_bio.bi_status)
+			ext4_iomap_fail_disksize_pending(ioend->io_inode);
+		else
+			ext4_iomap_clear_disksize_pending(ioend->io_inode);
+	}
 
 	spin_lock_irqsave(&ei->i_completed_io_lock, flags);
 	if (list_empty(&ei->i_rsv_conversion_list))
-- 
2.50.1 (Apple Git-155)

