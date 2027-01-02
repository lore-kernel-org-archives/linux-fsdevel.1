Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903844;
	b=38n2vzdpISmJKA1K/QtuGKBLw23bOx473e6uehm2BJ19NiUip+GC050A2phOAyHyPZOv
	 w51uqOrQ38fzZ+7DeRPck9+Hc5r3Esl9tw0NrYp/65ErTMIKLjuerLyLDrLgOrlCc7Dj0
	 cOC5x19K4Ne+cKrYsBroJxzDJBDis1ea2QWHwRcBK5nHmKGUPbbpbe/Mxwk6zxY4w3yf0
	 Hampf9RaNRG4jERcKZkckFEFeXi7mvwju6ePEpE1N0Xq8S6OEyBTWxQpDhPLdAAmiud3j
	 ktYDgoqCnUPIcesxBK7DjEtRItAGK50UXbSvnYTR18zzZQmSWyTV4BFwli3G0ibGWbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903844;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fYgpviykBbwrbKA0D04lT/sP9YhgUqhoH651jdQ3dKU=;
	b=i0vmcSc/+WnZR7+EHL0v8hHK22BmM4ZRGm8VgTK9iFVoCL3a0xevhaJSygwlF4ERrRUB
	 Tu6xkCw9pvyg9eBTMCmydP5/xY6wuaVW0mqdIPkv5OfKNj0qNU98seCrn5dv6GI8OllCs
	 ZIqx6doxcVc737HS7ydcqopGtppBcSSfjUfbGPR7TY3yU8uRJwc+yplt5hkIZc+VjniH4
	 OUAUKDAWduwBZrL4XUZcWr2IBDznp2oZAUvybAe+q5qJMuYzphKZbFL+qNts3Qg48bMOc
	 10V7Ooz5l6vtiw6h6tIJ7OOSQWi7Z2z+5tgTAHM4uB9e9+IgEU4wjFUswZR9fBy72dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDJi4VNa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2E5606A69A;
	Sat,  2 Jan 2027 15:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDJi4VNa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903844;
	b=UjvwTp+bNELIT0822Px4OD4R0ytgpwUCZMzRElwZHi3GU4plLxT+nRH9Rfd0r8IWz1zO
	 q2KQTbO1Fx67lo9YDYiztXHTs9GeID+Y0vXTVSVbSuL+R+vcHgF5QY98zBbMqfW9kC/qQ
	 oEpggGBpOUXtGArl6drBqhpZbHke4efq+Ns3cn07vERBYhdMt1VWIxVqu/Ayr9HBG5cQZ
	 8CSorscQMjdUy0Q6WN28rdJvUqjbYLF+HNECAkOjb7wdelU6GW248vaxOG0XYDRruB73B
	 d8EsfMQTgsoChwuxhEt9rBJIKDGyioT45VRQlvYB2wCvJEtpj6Ygl/mHhACcEJcWspw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903844;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fYgpviykBbwrbKA0D04lT/sP9YhgUqhoH651jdQ3dKU=;
	b=tsSWTALMHKZ4byXOV8+RcjGMr6JhTjRe6OWNLuHjHALkmDnwbPvRka+bNaJJqROE38BT
	 ZXIMg+t+M05JC8qjyFo+knW1t5L7EUQzS2mLBwAkIjQup4HWs+FAUZJbmyenkne85wZFU
	 xVtg8LA4Z5Mqp7eSXOHt67wt4xn1GDrHeuhMpT3jrPYdSQhEBlSJmgQuV71zN+Kk5NNuA
	 5R87IuNlJez2TaLyhOKnKjlfqLXM3UVX6ATJq7Jk/RlmfWbUKHhkrM7H/aiOUNaFtbuuf
	 KM+Qo8MQ3F+ZD13WlrhrgHIeSTkhJ0tfodw6YpdxX2lZdJNhT/XhPE889X6JCPFwZng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CCD031F000EB;
	Sat,  2 Jan 2027 15:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903844;
	bh=fYgpviykBbwrbKA0D04lT/sP9YhgUqhoH651jdQ3dKU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WDJi4VNauvzGmLqA/icIucqRsP3+NbPrWxJ538IQVxLSmRYwNnwP4vafpvaZgJ/nn
	 Z0oOOk6tfMW1HAiK8t8pYMMSUi88mr6TzYKLeeRcPYRZRu5wHPSSN3C/h7alZlYCEg
	 GWCrUjIqd5p28JbXkxqpg6VfpWUaV+JbLyUhjTrHuNoiTLVtZEJEuZfPgvVnkvm45D
	 eTEyIXNcWz2nYsBelGr8xV0CaaYFq1j9biKnyb2H5BuMeEbT2bzlcQxzp6h93vVhcA
	 1/+/NRFYHcgRZ8BCpDCXd34Cpq2RI2VWf7+jdHXWtDxVfrjx7LJXN/DI5tUIsUUX8I
	 KIQ8fcPdPG6CA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5196359613;
	Sat,  2 Jan 2027 15:30:42 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:27:05 +0000
Subject: [PATCH 7.4.y 07/10] exfat: increase VDL before unlocking
 initialized folios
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
Message-Id: <20270102-exfat-data-loss-7-4-y-v1-7-baf50db3c0d7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903838; l=9962;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=YefMk2fbuxHYFWdDgtEGN8k9zm1w3a9H6nQamdug5Wk=;
 b=zoNxl4+tOHmtrk8MIB3iuL3xIugR23HxqyroWJTMzQfQ1AcoEnY/DpMN9DNe02coMTD4GF5fg
 oZ4K7SPMC2dAcTfN4cpN+aRyuwuVJIe7tK4NX+DLvqMhsHQLQCqvil7
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Chi Zhiling <chizhiling@kylinos.cn>

commit 8247b1392048c8f45d705ac5b0e82e78a753006c upstream.

Buffered writes and gap initialization can unlock initialized folios
before increasing valid_size. Racing read can then treat their data
as unwritten and cache zeroes instead.

Increase VDL and dirty the inode before unlocking each initialized folio.
Use put_folio for ordinary buffered writes and direct-I/O buffered
fallback, and increase VDL after initializing each gap folio.

Recheck the gap boundary after taking invalidate_lock and preserve the
previous file size and completed initialization if a later folio fails.
Increase VDL for the faulting folio only after iomap_page_mkwrite succeeds,
using the current file size.

Fixes: 82a81a7352bc ("exfat: add iomap buffered I/O support")
Fixes: 90f4264e8b01 ("exfat: dirty all new pages when extending valid_size")
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
Co-developed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/file.c  | 109 +++++++++++++++++++++++++++++++------------------------
 fs/exfat/iomap.c |  18 +++++++++
 fs/exfat/iomap.h |   1 +
 3 files changed, 80 insertions(+), 48 deletions(-)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index b985f4e9b..51793fb3f 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -739,12 +739,14 @@ int exfat_file_fsync(struct file *filp, loff_t start, loff_t end, int datasync)
  * beyond the current valid_size and skips uptodate blocks.
  * Mark entire folios dirty so the newly valid range is written back.
  *
- * Call before advancing valid_size.
+ * Increase valid_size for each newly initialized range before unlocking
+ * its folio.
  */
 static int exfat_prepare_valid_range(struct inode *inode, loff_t start,
 				    loff_t end)
 {
 	struct address_space *mapping = inode->i_mapping;
+	struct exfat_inode_info *ei = EXFAT_I(inode);
 	loff_t next, pos = start;
 	struct folio *folio;
 	pgoff_t index;
@@ -754,8 +756,6 @@ static int exfat_prepare_valid_range(struct inode *inode, loff_t start,
 
 	while (pos < end) {
 		index = pos >> PAGE_SHIFT;
-		next = min(((loff_t)index + 1) << PAGE_SHIFT, end);
-
 		balance_dirty_pages_ratelimited(mapping);
 
 		folio = read_mapping_folio(mapping, index, NULL);
@@ -764,7 +764,14 @@ static int exfat_prepare_valid_range(struct inode *inode, loff_t start,
 
 		folio_lock(folio);
 		if (folio->mapping == mapping) {
-			folio_mark_dirty(folio);
+			next = min(folio_next_pos(folio), end);
+			if (next > exfat_get_valid_size(ei)) {
+				folio_mark_dirty(folio);
+				if (exfat_advance_valid_size(ei, next))
+					mark_inode_dirty(inode);
+			}
+			exfat_advance_zeroed_size(ei,
+						  round_up(next, i_blocksize(inode)));
 			pos = next;
 		}
 		folio_unlock(folio);
@@ -778,13 +785,12 @@ static int exfat_extend_valid_size(struct inode *inode, loff_t new_valid_size)
 {
 	struct exfat_inode_info *ei = EXFAT_I(inode);
 	loff_t old_valid_size = exfat_get_valid_size(ei);
+	loff_t old_size, gap_start;
 	int ret = 0;
 
 	if (old_valid_size < new_valid_size) {
 		inode_dio_wait(inode);
-
-		/* Do not re-zero blocks already covered by zeroed_size. */
-		loff_t gap_start = max(old_valid_size, exfat_get_zeroed_size(ei));
+		old_size = i_size_read(inode);
 
 		if (i_size_read(inode) < new_valid_size) {
 			/*
@@ -803,23 +809,31 @@ static int exfat_extend_valid_size(struct inode *inode, loff_t new_valid_size)
 		 * is updated.
 		 */
 		filemap_invalidate_lock(inode->i_mapping);
+		/* Fault may have initialized more of the gap while we waited. */
+		gap_start = max(exfat_get_valid_size(ei),
+				exfat_get_zeroed_size(ei));
 		if (gap_start < new_valid_size)
 			unmap_mapping_range(inode->i_mapping, gap_start,
 					new_valid_size - gap_start, 0);
 		ret = exfat_prepare_valid_range(inode, gap_start, new_valid_size);
-		filemap_invalidate_unlock(inode->i_mapping);
 		if (ret) {
-			filemap_invalidate_lock(inode->i_mapping);
-			truncate_setsize(inode, old_valid_size);
-			exfat_truncate(inode);
+			/* Preserve initialized data, including stores through mmap. */
+			loff_t size = max(old_size, exfat_get_valid_size(ei));
+
+			if (size < i_size_read(inode)) {
+				truncate_setsize(inode, size);
+				exfat_truncate(inode);
+			}
 			filemap_invalidate_unlock(inode->i_mapping);
 			return ret;
 		}
 
-		exfat_set_valid_size(ei, new_valid_size);
+		/* The requested gap can already be covered by zeroed_size. */
+		if (exfat_advance_valid_size(ei, new_valid_size))
+			mark_inode_dirty(inode);
 		exfat_advance_zeroed_size(ei,
 				round_up(new_valid_size, i_blocksize(inode)));
-		mark_inode_dirty(inode);
+		filemap_invalidate_unlock(inode->i_mapping);
 	}
 
 	return ret;
@@ -850,7 +864,7 @@ static ssize_t exfat_fallback_buffered_write(struct kiocb *iocb,
 	inode_dio_wait(file_inode(iocb->ki_filp));
 
 	written = iomap_file_buffered_write(iocb, from, exfat_write_iomap_next,
-			NULL, NULL);
+			&exfat_iomap_write_ops, NULL);
 	if (written < 0)
 		return written;
 
@@ -943,7 +957,8 @@ static ssize_t exfat_file_write_iter(struct kiocb *iocb, struct iov_iter *iter)
 		 */
 		inode_dio_wait(inode);
 		ret = iomap_file_buffered_write(iocb, iter,
-				exfat_write_iomap_next, NULL, NULL);
+				exfat_write_iomap_next, &exfat_iomap_write_ops,
+				NULL);
 	}
 	if (ret != -EIOCBQUEUED && end > i_size_read(inode))
 		exfat_write_failed(inode);
@@ -993,9 +1008,12 @@ static ssize_t exfat_file_read_iter(struct kiocb *iocb, struct iov_iter *iter)
 static vm_fault_t exfat_page_mkwrite(struct vm_fault *vmf)
 {
 	struct inode *inode = file_inode(vmf->vma->vm_file);
+	struct address_space *mapping = inode->i_mapping;
 	struct exfat_inode_info *ei = EXFAT_I(inode);
+	struct folio *folio = page_folio(vmf->page);
+	loff_t fault_start = folio_pos(folio);
+	loff_t new_valid_size, gap_start;
 	vm_fault_t ret;
-	loff_t new_valid_size, mmap_valid_size, fault_page_start;
 	int err;
 
 	err = exfat_emergency_state(inode->i_sb);
@@ -1005,44 +1023,39 @@ static vm_fault_t exfat_page_mkwrite(struct vm_fault *vmf)
 	if (!inode_trylock(inode))
 		return VM_FAULT_RETRY;
 
-	mmap_valid_size = ((loff_t)vmf->pgoff + 1) << PAGE_SHIFT;
-	fault_page_start = ((loff_t)vmf->pgoff) << PAGE_SHIFT;
-	new_valid_size = min(mmap_valid_size, i_size_read(inode));
+	sb_start_pagefault(inode->i_sb);
+	err = file_update_time(vmf->vma->vm_file);
+	if (err) {
+		ret = vmf_fs_error(err);
+		goto out_pagefault;
+	}
+	filemap_invalidate_lock_shared(mapping);
 
-	if (exfat_get_valid_size(ei) < new_valid_size) {
-		loff_t zeroed_size = exfat_get_zeroed_size(ei);
+	if (folio->mapping != mapping || fault_start >= i_size_read(inode)) {
+		ret = VM_FAULT_NOPAGE;
+		goto out_unlock;
+	}
 
-		if (zeroed_size < fault_page_start) {
-			/*
-			 * Zero only the gap below the faulting page. The read
-			 * fault populated its folio and iomap_page_mkwrite()
-			 * will dirty it.
-			 */
-			err = exfat_prepare_valid_range(inode, zeroed_size,
-					fault_page_start);
-			if (err < 0) {
-				inode_unlock(inode);
-				return vmf_fs_error(err);
-			}
-		}
+	/* The faulting folio is already populated; initialize only its gap. */
+	gap_start = max(exfat_get_valid_size(ei), exfat_get_zeroed_size(ei));
+	err = exfat_prepare_valid_range(inode, gap_start, fault_start);
+	if (err) {
+		ret = vmf_fs_error(err);
+		goto out_unlock;
+	}
 
-		/*
-		 * Track zeroed_size by block, not page, because writeback stops
-		 * at i_size recording blocks wholly beyond it could skip a
-		 * later required zeroing.
-		 */
+	ret = iomap_page_mkwrite(vmf, exfat_iomap_next, NULL);
+	if (ret == VM_FAULT_LOCKED) {
+		/* Buffered write may have grown EOF before we locked the folio. */
+		new_valid_size = min(folio_next_pos(folio), i_size_read(inode));
 		exfat_advance_zeroed_size(ei,
 				round_up(new_valid_size, i_blocksize(inode)));
-		exfat_set_valid_size(ei, new_valid_size);
-		mark_inode_dirty(inode);
+		if (exfat_advance_valid_size(ei, new_valid_size))
+			mark_inode_dirty(inode);
 	}
-
-	sb_start_pagefault(inode->i_sb);
-	file_update_time(vmf->vma->vm_file);
-
-	filemap_invalidate_lock_shared(inode->i_mapping);
-	ret = iomap_page_mkwrite(vmf, exfat_iomap_next, NULL);
-	filemap_invalidate_unlock_shared(inode->i_mapping);
+out_unlock:
+	filemap_invalidate_unlock_shared(mapping);
+out_pagefault:
 	sb_end_pagefault(inode->i_sb);
 	inode_unlock(inode);
 
diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index 82df760bb..44705c847 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -253,6 +253,24 @@ static int exfat_write_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 DEFINE_IOMAP_ITER_NEXT_END(exfat_write_iomap_next, exfat_write_iomap_begin,
 		exfat_write_iomap_end);
 
+static void exfat_iomap_put_folio(struct inode *inode, loff_t pos,
+				  unsigned int copied, struct folio *folio)
+{
+	if (copied) {
+		struct exfat_inode_info *ei = EXFAT_I(inode);
+
+		if (exfat_advance_valid_size(ei, pos + copied))
+			mark_inode_dirty(inode);
+	}
+
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
+const struct iomap_write_ops exfat_iomap_write_ops = {
+	.put_folio	= exfat_iomap_put_folio,
+};
+
 /*
  * exfat_writeback_range - Map folio during writeback
  *
diff --git a/fs/exfat/iomap.h b/fs/exfat/iomap.h
index 519132367..9ac865cb0 100644
--- a/fs/exfat/iomap.h
+++ b/fs/exfat/iomap.h
@@ -11,6 +11,7 @@
 extern const struct iomap_dio_ops exfat_write_dio_ops;
 DECLARE_IOMAP_ITER_NEXT(exfat_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(exfat_write_iomap_next);
+extern const struct iomap_write_ops exfat_iomap_write_ops;
 extern const struct iomap_writeback_ops exfat_writeback_ops;
 extern const struct iomap_read_ops exfat_iomap_bio_read_ops;
 

-- 
2.98.0


