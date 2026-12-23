Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048763;
	b=WAwvW5Df3t4qJg12ax2czST9bs61NCTO8NYFejqXb3H2dZ+P9CvQ6eZH7yyKrAhiNnI8
	 iSyMcvHS74XuIqVJke+mV3+zefsci5CHvV/N5Jc7mVEPK/yvWy1fwG5jSaltHdeSqy7zR
	 7DXsWMUa2Njf5rTWc2SYGpgQlaOLBKhlfz/aX0ORTKILeEs6hJAbPU7kRoPGKgmp2VvoH
	 V6OwyFnJ+eNTelpgR/4p0wO0WX9ptbrwjRjUIT+FJ+mQCDLAwF/5jQqeE/4YEogr12SZn
	 IS0Ktu2QqBWo766cNx/wmuwxdXC5nSJkzEdKsIOZBzjIspYsOtJ5GsXwROKuQoFPNgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5hrGmANOCZzKGQccthGiKpO2jcxtg2zRYbgh3kxEZfA=;
	b=AZdCuNtFbwZjMrPcJP+OpeFfvJCOR3rAlIkj7N3YII5VQUFC0YwvmScRzmF5HAtDQe6v
	 NqV9DTZxLeafd2jQeT8HvMq8xJqdA8DvFqVVhYbyCxrdq/8GgOMpMBk724yrwXaf8T1qi
	 QG24uF564xmrZnd1semotwVDV82aonSoAUhuoN87a/Cte60oVCS1X4cjiT+fiYlTX+NBH
	 NPWb1yCilYKb10b/CVyuF3meP5djEB+DseUcC9mihpKDf0VLyyYuhxK/tIhRnKyJX/fFG
	 0rbwlEf7rjQw7N6LnpwnLJO690J0LYraaZa9WS+YyNOFsiOyc1+LNlquCPp7VTM7MlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c/Cb4QEr";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C9F606A33A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C9F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/Cb4QEr
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2852020c88.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048762; x=1798653562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hrGmANOCZzKGQccthGiKpO2jcxtg2zRYbgh3kxEZfA=;
        b=c/Cb4QErGn2KNjAwt53UwArkpBFVZCx1Zw92MacwEQ5GFovxk8LjJd9M/CllhpKKTj
         A75t/WJHDS/UmIc7/iS6741vOC/asp4+ZahnQ/oTE+L8B6JpYEFlq+omogsM6jF89z9T
         Ng6EmvWmYrVMHec1X5Vjh5JU80wqZ8EHxo2fNhI9fqO0MI5snuukdiSgspWAzYBdgJO2
         KsB09oUF4/TK0PzNkICJO1wHKR/iYqh5Z5EbQBMrChH7N7Zr4MLWCL1+vLo4Gj09ido7
         kksTNlXyt9uDbkjxx5PEP+CqIy9DAvBijc5xmdmkg1c4gYrqp6VgtEDFk0XRxD/07Oj/
         8L6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048762; x=1798653562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hrGmANOCZzKGQccthGiKpO2jcxtg2zRYbgh3kxEZfA=;
        b=kHBFV5U5hMT4Is8/1GWrCIHWHICE3eTF0CTIRbeml6MPqoRlxMewr8d10psoeK7LwA
         infC6rrBWuZy5TMXWA1tuHUZwbz6ZXdtPuzUadn25pWrmPsupjEO3JmBymD2Xtm6uYXo
         2M1pajhoLgwL3skVpN+dF7Jh6n2pRZmTcwjMsrEIkOpZl61ggcGkc4bra2ksynNs5qIR
         ZqaFysrUXCOJMRvN/o99b3CDWNR6w+vDXpPtUuVFQutyf82f2jDNs75g5z/LRoLWRiPJ
         XCVDou15sfpWZPYG6TjjKJnNMWLEIzNrwO61aeH0tS35uylwrIC/w7ffgQQF9eWwwnVy
         k2mg==
X-Forwarded-Encrypted: i=1; AL+hErFQJIKWsGc0YwZExj0JTz5PHp0pEgNtMuGSTKv4w1iOpEbU8oNg4G5Q5m54HhSvoCBb7xDzIcO5nEw2tz0v@vger.kernel.org
X-Gm-Message-State: AB4q+uHbEiyUV5Q7yL0BakxfjFKMbffO9fqWV11UEiDOD2qX+Y9lss6P
	93c7Gh90kgsoDD8uvWnFk5g8vERXXkc6DkrZd5RSUbEiTtfr2yJqkWSr
X-Gm-Gg: AZFdTZdxbNPma3QC/xqj1rQqVxDkNJfN5vpL4g6aSlh/7UG89QWkugoe1H+qyXiPz08
	sYhBZk97fAH3peEMZO6q3THvh4RepdojQ618Tdp1D/bsV30UUPAEtxkSL6589jvlKAr4f/0XxCy
	GhxZY5uLEgNdZMFNJ167RWyh4H3IzfT0M1INWNsZQmQHmzUMTYb83il6cwza7jM7J9qgko0JtxL
	EFi9bolw1JuIhlHvq+kkWwuvkD6KUNS28BLlO9yvyqyTWNjPbM8M4S2X4O5qBjEvQMk05hcR8u2
	ASizsyhzFnAKvV/5GMAAzDFujTSsWnWODmbxR8k81s/dqnrg6cmDp785cjWWQED2HeBBUaLWVd6
	CrWHhokvrijRS7bxYOq4fkDJdZwpv52xT42pd0VCxxUWGdxTaJUImSfV6LgETOITtIOa7FfBjHr
	RTE71AogyNYwMLF0ovfbN4Fy/ozwRAo4Kj/1avMPySGP7VTyKd5kz/QRUCauZJUMMxf5hcHxkmx
	XUSxqTsCbKI4Heu8eM4JhJxHTZezvsSJacJ0CwjRLGFCIwSNJWkl7Lb4pXMschVuz2uLLoX0yaK
	1qi3MmPw94A5OPsQeV+24uembqz6pUG6Ot3QT5VQq/Cy1vO6y0rliIa7aN2J6qShHE560PKfimB
	6B0emJ2NClQFwhdo=
X-Received: by 2002:a05:701a:cc05:10b0:1bc:def4:fde0 with SMTP id a92af1059eb24-1c9b98bd919mr5665751c88.24.1798048762208;
        Wed, 23 Dec 2026 09:59:22 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm43159179c88.1.2026.12.23.09.59.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:21 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ext4: keep disksize grow pending until zeroed EOF write succeeds
Date: Thu, 24 Dec 2026 01:59:19 +0800
Message-ID: <20261223175919.94167-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

Only clear the pending state when the write succeeds, and record a
persistent failure state when it fails or the folio is discarded.
Wake up waiters immediately so deferred ioends and the single-thread
rsv_conversion_wq cannot deadlock, while keeping all i_disksize growth
checks blocked until a later pending zeroed EOF write succeeds or the
pending range is truncated or evicted.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/ext4.h    | 12 +++++++++---
 fs/ext4/inode.c   | 39 ++++++++++++++++++++++++++++++---------
 fs/ext4/page-io.c | 19 ++++++++++++++-----
 3 files changed, 53 insertions(+), 17 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181..5b6ff67 100644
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
@@ -3312,6 +3314,7 @@ extern int ext4_chunk_trans_extent(struct inode *inode, int nrblocks);
 extern int ext4_meta_trans_blocks(struct inode *inode, int lblocks,
 				  int pextents, int alloc_extents);
 void ext4_iomap_clear_disksize_pending(struct inode *inode);
+void ext4_iomap_fail_disksize_pending(struct inode *inode);
 void ext4_iomap_wait_disksize_pending(struct inode *inode);
 unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 						   loff_t *start);
@@ -3846,7 +3849,8 @@ static inline void ext4_update_i_disksize(struct inode *inode, loff_t newsize)
 		     !inode_is_locked(inode));
 	down_write(&EXT4_I(inode)->i_data_sem);
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
@@ -3856,7 +3860,8 @@ static inline void __ext4_set_i_disksize(struct inode *inode, loff_t newsize)
 	WARN_ON_ONCE(!rwsem_is_locked(&EXT4_I(inode)->i_data_sem));
 
 	if (newsize < EXT4_I(inode)->i_disksize ||
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	     !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 }
 
@@ -3887,7 +3892,8 @@ static inline int ext4_update_inode_size(struct inode *inode, loff_t newsize)
 		changed = 1;
 	}
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING)) {
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 		changed |= 2;
 	}
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..998e623 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -128,12 +128,7 @@ void ext4_inode_csum_set(struct inode *inode, struct ext4_inode *raw,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_csum_set);
 
-/*
- * Clear the disksize-grow-pending state and wake up all waiters.
- * Called when the pending zeroed EOF block which straddles i_disksize
- * has completed writeback or its folio is discarded.
- */
-void ext4_iomap_clear_disksize_pending(struct inode *inode)
+static void __ext4_iomap_clear_disksize_pending(struct inode *inode)
 {
 	if (!test_and_clear_wake_up_bit(
 		ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING),
@@ -143,6 +138,28 @@ void ext4_iomap_clear_disksize_pending(struct inode *inode)
 	trace_ext4_iomap_clear_disksize_pending(inode);
 }
 
+/*
+ * Clear the disksize-grow-pending state and wake up all waiters.
+ * Called when the pending zeroed EOF block which straddles i_disksize
+ * has completed writeback successfully or its range is discarded.
+ */
+void ext4_iomap_clear_disksize_pending(struct inode *inode)
+{
+	ext4_clear_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
+	__ext4_iomap_clear_disksize_pending(inode);
+}
+
+/*
+ * Record that the pending zeroed EOF block failed to persist and wake
+ * up waiters.  Keep the failed state until the block is zeroed and
+ * written again or the pending range is truncated/evicted.
+ */
+void ext4_iomap_fail_disksize_pending(struct inode *inode)
+{
+	ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
+	__ext4_iomap_clear_disksize_pending(inode);
+}
+
 /*
  * Wait for the disksize-grow-pending zeroed EOF block which straddles
  * i_disksize to be written back or cleared.
@@ -4453,12 +4470,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
 
 	/*
-	 * Clear the disksize-grow-pending state if the zeroed EOF block
-	 * fails to write back and is discarded.
+	 * The zeroed EOF block failed to write back and was discarded:
+	 * keep disksize growth blocked until it is zeroed and written
+	 * again.
 	 */
 	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
 	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
+		ext4_iomap_fail_disksize_pending(inode);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
@@ -5053,6 +5071,9 @@ int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
 	if (!ext4_inode_buffered_iomap(inode))
 		return 0;
 
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
+		return -EIO;
+
 	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
 	if (!plen || offset > pstart || end < pstart + plen)
 		return 0;
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..b9a4e02 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -605,6 +605,10 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * i_data_sem.
 	 */
 	down_write(&ei->i_data_sem);
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
+		up_write(&ei->i_data_sem);
+		return -EIO;
+	}
 	i_size = i_size_read(inode);
 
 	/*
@@ -747,12 +751,17 @@ void ext4_iomap_end_bio(struct bio *bio)
 	unsigned long flags;
 
 	/*
-	 * This is a disksize-pending I/O: clear the disksize-pending
-	 * state set in ext4_block_zero_eof() and wake up all waiters
-	 * that will update the inode i_disksize.
+	 * This is a disksize-pending I/O.  On success, clear the
+	 * disksize-pending state and wake up all waiters; on failure,
+	 * remember the failure and keep i_disksize growth blocked until
+	 * the zeroed EOF block is written again.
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

