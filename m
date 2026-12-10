Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874494;
	b=0mdIgGU2zKmO5silTcCj+WDZfL7nwL9tD7nmk551wqi35kBOcK1K4wCB4xkrwQIk7aHv
	 ci9S/4CQIz1wHO00f/Uqf/XUTNzNERwwT9zI8bDgOJO01/Xb0esVaMr7pyJM6KfSHJGqf
	 L97aWfrGlZ1UGSeDPBapSp0Rq7EtW+VLYYUFWDd0QzUbJ+D7UkBzh1Wi6tBCHooI0ri7g
	 EIKB7XTBpqAL286B/YcXcBRZLdzITp0pHpnNFE30EDGeTG5neiZ5AsR7XOwT+LGqBIU2n
	 LvavFEm+bKpm3hu2TWytA/yIK75kFOJdStgvPiV2AESLF5YyiQlYe4syWmyWpz+MvNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874494;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=LKKm9PIW7sdFWs3ijqWHI9R2lBkjwctPRXZGrW84HHY=;
	b=ZVMTnX4X6JHNf9Tcw63i8lbnJ8tM+YGlG5f/1gSP4bfmDzXi3c/C5oon0pIo8QXlK4b2
	 XvzY1ZTwzrlbNIlRBz9oFPJssgC8zMfXBHgBcjUyucTjsGhj96evv0bEBdQeNOPpq4kL1
	 6FzZ7QQVs80K+MuvqCwcPu2vO+/zDtuw/2X2k/PebA4h8naw4ZLPs3b1wV8ZssNErCaLC
	 ubVqQ759l6b2/0+f8MCMNpOlXg9gg1hf4ATFOx3PxgTVeeaZMcmaBvp8F5UznqWi9nalv
	 41/W4RYP8HPUschnnMHdMwMTx4bwON4J/aZmkSNch0CY9pODsR3vKr1cVpEj61ktwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DRGZXVdD;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EBE606A327;
	Thu, 10 Dec 2026 03:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EBE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DRGZXVdD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=LK
	Km9PIW7sdFWs3ijqWHI9R2lBkjwctPRXZGrW84HHY=; b=DRGZXVdDvYvLiD0HEw
	4Z/oAGyj7T/0M9z52oUypFnOw35LoPufHZw2Rc5A9cmz+fWD9B/BgRc1AXLs2d02
	VnTBFPDBXdiXXbXAgsgEgpEcIJGeKsFjG8R+CFeK26SC5/dX1+yqRdLTxF1zw7ev
	0jnD/JqXNryASHJCqZ7lypzys=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H4btIBprHdudNg--.41985S3;
	Thu, 10 Dec 2026 11:47:58 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH 1/3] fs/ntfs3: validate redo/undo ranges in log records
Date: Thu, 10 Dec 2026 11:47:53 +0800
Message-ID: <20261210034755.18-2-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210034755.18-1-shxzhaosr@163.com>
References: <20261210034755.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3H4btIBprHdudNg--.41985S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxAry7ZFyUCw4rCFWDZF18Krg_yoW5tFW3pF
	Zakry7JrZ5GFn7ZwsxCF4kZ3409rW5uF45Krs3J3W3u3y5try0gFyUKryY93WUXr9akr4I
	gr45ta42kry7uaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEpBT7UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7g6k4msaIO6B1QAA3N

check_log_rec() verifies that redo_off and undo_off are 8-byte aligned
and that the record is large enough for the LOG_REC_HDR and the LCN
array, but it never checks that the redo and undo descriptors fit in
the client data.  The replay code then uses redo_off/redo_len and
undo_off/undo_len as ranges into the client data buffer.

The restart table lookup in log_replay() shows the problem:

	t16 = le16_to_cpu(lrh->redo_off);
	rt = Add2Ptr(lrh, t16);
	t32 = rec_len - t16;
	check_rstbl(rt, t32);

A crafted $LogFile record with client_data_len == 0x28 and
redo_off == 0xfff8 passes check_log_rec() today.  The subtraction
wraps to 0xffff0030 and check_rstbl() reads rt->size about 64 KiB past
the record.  For LOG_RECORD_MULTI_PAGE records lcb->log_rec is a
kmalloc(client_data_len) buffer, so this is a slab out-of-bounds read;
for single-page records it reads past the log page buffer.  The dirty
page table lookup uses the same pattern.

Paths that consume redo_len/undo_len bytes have the same issue:
DeleteDirtyClusters walks LCN_RANGEs, the undo name copy in
OpenNonresidentAttribute copies undo_len bytes, and redo/undo data is
passed to do_action().  do_action() bounds only the destination, so
out-of-bounds source bytes can be copied into MFT records and
nonresident attribute data and written back to disk, leaking kernel
memory and corrupting metadata.

Reject records whose redo or undo range does not fit into the client
data.  The sums are computed in u32 and cannot overflow, and a range
that ends exactly at client_data_len is still accepted.  Bounding the
offsets also makes the "rec_len - redo_off" subtraction safe.

This is checked in check_log_rec(), which the analyze, redo and undo
passes as well as the restart and dirty page table lookups call with
bytes == client_data_len before using these fields.

This patch does not cover consumers that read a fixed-size structure
at redo_off without looking at redo_len; the follow-up patches do.

Reachable by mounting a crafted NTFS image that needs log replay.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 fs/ntfs3/fslog.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40b..7b02ed6 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -695,6 +695,10 @@ static inline u32 norm_file_page(u32 page_size, u32 *l_size, bool use_default)
 static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
 			  u32 bytes_per_attr_entry)
 {
+	u32 redo_off = le16_to_cpu(lr->redo_off);
+	u32 redo_len = le16_to_cpu(lr->redo_len);
+	u32 undo_off = le16_to_cpu(lr->undo_off);
+	u32 undo_len = le16_to_cpu(lr->undo_len);
 	u16 t16;
 
 	if (bytes < sizeof(struct LOG_REC_HDR))
@@ -706,10 +710,18 @@ static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
 	    sizeof(struct TRANSACTION_ENTRY))
 		return false;
 
-	if (le16_to_cpu(lr->redo_off) & 7)
+	if ((redo_off & 7) || (undo_off & 7))
 		return false;
 
-	if (le16_to_cpu(lr->undo_off) & 7)
+	/*
+	 * Redo and undo data lives in the client data area.  log_replay()
+	 * and do_action() use both as source ranges and do not bound them
+	 * against the record size again.
+	 */
+	if (redo_off + redo_len > bytes)
+		return false;
+
+	if (undo_off + undo_len > bytes)
 		return false;
 
 	if (lr->target_attr)
-- 
2.53.0

