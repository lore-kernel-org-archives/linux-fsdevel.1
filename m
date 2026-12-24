Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119539;
	b=fSJC4vzC8SQ02l3Tdiw7mzOc+/SO/xkLsrTAa7dZrkK6tftk13L4dy4xbNTY+oJCZ3KR
	 ys2T/aw1BPB3j9MZeVo3lfNXSYrU0stixdKVez2NembbohjO95iG6eFtYO6CQHnZYh7Qh
	 btpPAtrdmEGtJQ0YsnZwcmN2ottv+2QznAyWIejRORWvKUzIwxgcLWDGTg47pRimUWNtL
	 OqbP1fnRSEQb9tJmlxN7AxjkfIqfS/TiB7rMXnNsLFZjjtH6M2oxJKYkOVkK4czibEld3
	 C+Yi5ygsvQZpuwuBZ43odM/ArryQFQMhM/Af+JEaKvAsguWlkaW3e74AJCZBIRXcfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119539;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TwRtsiANNRjaNOk51cwKAUAJhBhW5AVBtS0CvtixtFw=;
	b=MsJU6mlBdTuiBzYGOoaeETbacZt9zv4mmEAnNIBXuRvXWm8D6vzAIVfyQUuGfhaod3pe
	 9ysLtdZfVjn9dHU9af/hPIXFOBfQeZmx5YfxXXnMChfwRV9tRKStWeLkPL/6cP/9CBP+g
	 o7jaLrb6glDtgJjjGDNE+ENJC3cYeqzYADJbXOobz22P9FuvhIHEE5328R4DU0nTKKMcq
	 qng+A+CHEfbc9ABfHi31iD3HJl5mfcbUrZGC/obKzHAyl6MQPEVeFw1cl/nWnT0n4JVsK
	 86fHzZ2v5SAhZjQlfnEPQ2qu8ekMVlIiPh1+TY+qM2KhkOqDAz84JlJVW3KZypG5bsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=OPB3F+7a;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D030606A69E;
	Thu, 24 Dec 2026 13:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D030606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=OPB3F+7a
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id D5B991D06;
	Thu, 24 Dec 2026 13:39:32 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=OPB3F+7a;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 536A41CC;
	Thu, 24 Dec 2026 13:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119536;
	bh=TwRtsiANNRjaNOk51cwKAUAJhBhW5AVBtS0CvtixtFw=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=OPB3F+7arD51OFtEga0EGtsyNoJf7ws1tIgvugDHq0s6DCcv1W8IEXmWbhFMBLgFU
	 DSc1T5NrS73OdiyjZBDA0yKljPfWZT5KWdY9akD50jUBkKlAR13MGA4cEEO5mcXRW5
	 dLsqqtM2UcOsYH6r7+aTQy6TxE0ypmVnUITbzNqk=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:55 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 10/10] fs/ntfs3: handle zero-filled redo and undo data during log replay
Date: Thu, 24 Dec 2026 14:38:25 +0100
Message-ID: <20261224133825.4748-11-almaz.alexandrovich@paragon-software.com>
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

NTFS can omit a zero-filled redo or undo buffer from a $LogFile
record. The record header flags indicate which buffer is implicit.
Using the data offset in that case would copy unrelated bytes into
the replay target.

Pass the record header to check_log_rec() so it can distinguish
implicit zeros from data stored in the record. Check the operation
codes, target attribute offsets and payload bounds. Reject zero-fill
flags for operations that require an explicit buffer.

Pass NULL to do_action() for an omitted buffer and zero the target
range in the affected replay handlers. Keep the stricter length
checks enabled by default, even though some older journals fail them.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/fslog.c | 251 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 201 insertions(+), 50 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index a181cb339b4b..da5c4523dce8 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -256,6 +256,9 @@ struct LFS_RECORD_HDR {
 };
 
 #define LOG_RECORD_MULTI_PAGE cpu_to_le16(1)
+/* Optimization of zero filled buffers. */
+#define LOG_RECORD_ZERO_REDO  cpu_to_le16(2)
+#define LOG_RECORD_ZERO_UNDO  cpu_to_le16(4)
 
 static_assert(sizeof(struct LFS_RECORD_HDR) == 0x30);
 
@@ -297,7 +300,6 @@ static_assert(offsetof(struct RECORD_PAGE_HDR, file_off) == 0x3c);
 #define INITIAL_NUMBER_TRANSACTIONS 5
 
 enum NTFS_LOG_OPERATION {
-
 	Noop = 0x00,
 	CompensationLogRecord = 0x01,
 	InitializeFileRecordSegment = 0x02,
@@ -333,27 +335,92 @@ enum NTFS_LOG_OPERATION {
 	TransactionTableDump = 0x20,
 	UpdateRecordDataRoot = 0x21,
 	UpdateRecordDataAllocation = 0x22,
-
-	UpdateRelativeDataInIndex =
-		0x23, // NtOfsRestartUpdateRelativeDataInIndex
+	UpdateRelativeDataInIndex = 0x23,
 	UpdateRelativeDataInIndex2 = 0x24,
 	ZeroEndOfFileRecord = 0x25,
+	LogOperationLast = 0x26,
 };
 
-/*
- * Array for log records which require a target attribute.
- * A true indicates that the corresponding restart operation
- * requires a target attribute.
- */
-static const u8 AttributeRequired[] = {
-	0xFC, 0xFB, 0xFF, 0x10, 0x06,
-};
 
-static inline bool is_target_required(u16 op)
+static inline bool is_target_required(enum NTFS_LOG_OPERATION op)
 {
-	bool ret = op <= UpdateRecordDataAllocation &&
-		   (AttributeRequired[op >> 3] >> (op & 7) & 1);
-	return ret;
+	switch (op) {
+	case InitializeFileRecordSegment:
+	case DeallocateFileRecordSegment:
+	case WriteEndOfFileRecordSegment:
+	case CreateAttribute:
+	case DeleteAttribute:
+	case UpdateResidentValue:
+	case UpdateNonresidentValue:
+	case UpdateMappingPairs:
+	case SetNewAttributeSizes:
+	case AddIndexEntryRoot:
+	case DeleteIndexEntryRoot:
+	case AddIndexEntryAllocation:
+	case DeleteIndexEntryAllocation:
+	case WriteEndOfIndexBuffer:
+	case SetIndexEntryVcnRoot:
+	case SetIndexEntryVcnAllocation:
+	case UpdateFileNameRoot:
+	case UpdateFileNameAllocation:
+	case SetBitsInNonresidentBitMap:
+	case ClearBitsInNonresidentBitMap:
+	case HotFix:
+	case OpenNonresidentAttribute:
+	case UpdateRecordDataRoot:
+	case UpdateRecordDataAllocation:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static inline bool is_buf_required(enum NTFS_LOG_OPERATION op)
+{
+	switch (op) {
+	case InitializeFileRecordSegment:
+	case WriteEndOfFileRecordSegment:
+	case CreateAttribute:
+	case UpdateMappingPairs:
+	case SetNewAttributeSizes:
+	case AddIndexEntryRoot:
+	case AddIndexEntryAllocation:
+	case WriteEndOfIndexBuffer:
+	case SetIndexEntryVcnRoot:
+	case SetIndexEntryVcnAllocation:
+	case UpdateFileNameRoot:
+	case UpdateFileNameAllocation:
+	case SetBitsInNonresidentBitMap:
+	case ClearBitsInNonresidentBitMap:
+	case OpenNonresidentAttribute:
+	case OpenAttributeTableDump:
+	case AttributeNamesDump:
+	case DirtyPageTableDump:
+	case TransactionTableDump:
+	case UpdateRecordDataRoot:
+	case UpdateRecordDataAllocation:
+	case UpdateRelativeDataInIndex:
+	case UpdateRelativeDataInIndex2:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static inline bool is_len_required(enum NTFS_LOG_OPERATION op)
+{
+	switch (op) {
+	case CompensationLogRecord:
+	case WriteEndOfFileRecordSegment:
+	case CreateAttribute:
+	case UpdateResidentValue:
+	case UpdateNonresidentValue:
+	case SetNewAttributeSizes:
+	case ZeroEndOfFileRecord:
+		return true;
+	default:
+		return false;
+	}
 }
 
 static inline bool can_skip_action(enum NTFS_LOG_OPERATION op)
@@ -693,13 +760,20 @@ static inline u32 norm_file_page(u32 page_size, u32 *l_size, bool use_default)
 	return page_size;
 }
 
-static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
-			  u32 bytes_per_attr_entry)
+static noinline bool check_log_rec(const struct LFS_RECORD_HDR *frh,
+				   const struct LOG_REC_HDR *lr, u32 bytes,
+				   u32 tr, u32 bytes_per_attr_entry)
 {
-	u16 t16;
+	u16 redo_op, undo_op, redo_off, undo_off;
+	/*
+	 * Unfortunately the latest ntfs.sys rejects a lot of journals before 2016.
+	 * Activate 'ntfs_2016_compatible' to replay journals before 2016.
+	 */
+	const int ntfs_2016_compatible = 0;
 
 	if (bytes < sizeof(struct LOG_REC_HDR))
 		return false;
+
 	if (!tr)
 		return false;
 
@@ -707,30 +781,65 @@ static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
 	    sizeof(struct TRANSACTION_ENTRY))
 		return false;
 
-	if (le16_to_cpu(lr->redo_off) & 7)
+	redo_op = le16_to_cpu(lr->redo_op);
+	if (redo_op >= LogOperationLast)
 		return false;
 
-	if (le16_to_cpu(lr->undo_off) & 7)
+	undo_op = le16_to_cpu(lr->undo_op);
+	if (undo_op >= LogOperationLast)
 		return false;
 
-	if (lr->target_attr)
-		goto check_lcns;
-
-	if (is_target_required(le16_to_cpu(lr->redo_op)))
+	redo_off = le16_to_cpu(lr->redo_off);
+	if (redo_off & 7)
 		return false;
 
-	if (is_target_required(le16_to_cpu(lr->undo_op)))
+	undo_off = le16_to_cpu(lr->undo_off);
+	if (undo_off & 7)
 		return false;
 
-check_lcns:
-	if (!lr->lcns_follow)
-		goto check_length;
+	if (frh->flags & LOG_RECORD_ZERO_REDO) {
+		if (is_buf_required(redo_op))
+			return false;
 
-	t16 = le16_to_cpu(lr->target_attr);
-	if ((t16 - sizeof(struct RESTART_TABLE)) % bytes_per_attr_entry)
+		if (!is_len_required(redo_op) && lr->redo_len)
+			return false;
+	} else if (le16_to_cpu(lr->redo_len) + redo_off > bytes) {
+		return false;
+	} else if (!ntfs_2016_compatible && !is_len_required(redo_op) &&
+		   !lr->redo_len) {
 		return false;
+	}
+
+	if (frh->flags & LOG_RECORD_ZERO_UNDO) {
+		if (is_buf_required(undo_op))
+			return false;
+
+		if (!is_len_required(undo_op) && lr->undo_len)
+			return false;
+	} else if (undo_op != CompensationLogRecord) {
+		if (le16_to_cpu(lr->undo_len) + undo_off > bytes)
+			return false;
+
+		if (!ntfs_2016_compatible && !is_len_required(undo_op) &&
+		    !lr->undo_len) {
+			return false;
+		}
+	}
+
+	if (!lr->target_attr) {
+		if (is_target_required(redo_op))
+			return false;
+
+		if (is_target_required(undo_op))
+			return false;
+	} else if (redo_op != ForgetTransaction) {
+		if ((le16_to_cpu(lr->target_attr) -
+		     sizeof(struct RESTART_TABLE)) %
+		    bytes_per_attr_entry) {
+			return false;
+		}
+	}
 
-check_length:
 	if (bytes < lrh_length(lr))
 		return false;
 
@@ -3218,6 +3327,7 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 	void *buffer_le = NULL;
 	u32 bytes = 0;
 	bool a_dirty = false;
+	void *dst;
 	u16 data_off;
 
 	oa = oe->ptr;
@@ -3361,7 +3471,12 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 		if (roff + dlen > record_size)
 			goto dirty_vol;
 
-		memcpy(Add2Ptr(rec, roff), data, dlen);
+		dst = Add2Ptr(rec, roff);
+		if (data)
+			memcpy(dst, data, dlen);
+		else
+			memset(dst, 0, dlen);
+
 		mi->dirty = true;
 		break;
 
@@ -3477,7 +3592,11 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 			goto dirty_vol;
 
 		if (nsize < asize) {
-			memmove(Add2Ptr(attr, aoff), data, dlen);
+			dst = Add2Ptr(attr, aoff);
+			if (data)
+				memmove(dst, data, dlen);
+			else
+				memset(dst, 0, dlen);
 			data = NULL; // To skip below memmove().
 		}
 
@@ -3517,7 +3636,11 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 			used - le16_to_cpu(lrh->record_off) - asize);
 		rec->used = cpu_to_le32(used + nsize - asize);
 		attr->size = cpu_to_le32(nsize);
-		memmove(Add2Ptr(attr, aoff), data, dlen);
+		dst = Add2Ptr(attr, aoff);
+		if (data)
+			memmove(dst, data, dlen);
+		else
+			memset(dst, 0, dlen);
 
 		if (run_get_highest_vcn(le64_to_cpu(attr->nres.svcn),
 					attr_run(attr),
@@ -3667,7 +3790,10 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 		fname = de_get_fname(e);
 		if (!fname)
 			goto dirty_vol;
-		memmove(&fname->dup, data, sizeof(fname->dup)); //
+		if (data)
+			memmove(&fname->dup, data, sizeof(fname->dup));
+		else
+			memset(&fname->dup, 0, sizeof(fname->dup));
 		mi->dirty = true;
 		break;
 
@@ -3694,7 +3820,11 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 		    le16_to_cpu(e->view.data_off) + dlen > le16_to_cpu(e->size))
 			goto dirty_vol;
 
-		memmove(Add2Ptr(e, le16_to_cpu(e->view.data_off)), data, dlen);
+		dst = Add2Ptr(e, le16_to_cpu(e->view.data_off));
+		if (data)
+			memmove(dst, data, dlen);
+		else
+			memset(dst, 0, dlen);
 
 		mi->dirty = true;
 		break;
@@ -3711,7 +3841,11 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 		if (lco < cbo + roff + dlen)
 			goto dirty_vol;
 
-		memcpy(Add2Ptr(buffer_le, roff), data, dlen);
+		dst = Add2Ptr(buffer_le, roff);
+		if (data)
+			memcpy(dst, data, dlen);
+		else
+			memset(dst, 0, dlen);
 
 		a_dirty = true;
 		if (attr->type == ATTR_ALLOC)
@@ -3810,7 +3944,10 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 		}
 
 		hdr->used = cpu_to_le32(dlen + PtrOffset(hdr, e));
-		memmove(e, data, dlen);
+		if (data)
+			memmove(e, data, dlen);
+		else
+			memset(e, 0, dlen);
 
 		a_dirty = true;
 		ntfs_fix_pre_write(&ib->rhdr, bytes - roff);
@@ -3863,7 +4000,10 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 		fname = de_get_fname(e);
 		if (!fname)
 			goto dirty_vol;
-		memmove(&fname->dup, data, sizeof(fname->dup));
+		if (data)
+			memmove(&fname->dup, data, sizeof(fname->dup));
+		else
+			memset(&fname->dup, 0, sizeof(fname->dup));
 
 		a_dirty = true;
 		ntfs_fix_pre_write(&ib->rhdr, bytes - roff);
@@ -3911,7 +4051,11 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 		    le16_to_cpu(e->view.data_off) + dlen > le16_to_cpu(e->size))
 			goto dirty_vol;
 
-		memmove(Add2Ptr(e, le16_to_cpu(e->view.data_off)), data, dlen);
+		dst = Add2Ptr(e, le16_to_cpu(e->view.data_off));
+		if (data)
+			memmove(dst, data, dlen);
+		else
+			memset(dst, 0, dlen);
 
 		a_dirty = true;
 		ntfs_fix_pre_write(&ib->rhdr, bytes - roff);
@@ -4389,7 +4533,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	frh = lcb->lrh;
 	rec_len = le32_to_cpu(frh->client_data_len);
 
-	if (!check_log_rec(lrh, rec_len, le32_to_cpu(frh->transact_id),
+	if (!check_log_rec(frh, lrh, rec_len, le32_to_cpu(frh->transact_id),
 			   bytes_per_attr_entry)) {
 		err = -EINVAL;
 		goto out;
@@ -4429,7 +4573,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	frh = lcb->lrh;
 	rec_len = le32_to_cpu(frh->client_data_len);
 
-	if (!check_log_rec(lrh, rec_len, le32_to_cpu(frh->transact_id),
+	if (!check_log_rec(frh, lrh, rec_len, le32_to_cpu(frh->transact_id),
 			   bytes_per_attr_entry)) {
 		err = -EINVAL;
 		goto out;
@@ -4524,7 +4668,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	frh = lcb->lrh;
 	rec_len = le32_to_cpu(frh->client_data_len);
 
-	if (!check_log_rec(lrh, rec_len, le32_to_cpu(frh->transact_id),
+	if (!check_log_rec(frh, lrh, rec_len, le32_to_cpu(frh->transact_id),
 			   bytes_per_attr_entry)) {
 		err = -EINVAL;
 		goto out;
@@ -4556,7 +4700,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	frh = lcb->lrh;
 	rec_len = le32_to_cpu(frh->client_data_len);
 
-	if (!check_log_rec(lrh, rec_len, le32_to_cpu(frh->transact_id),
+	if (!check_log_rec(frh, lrh, rec_len, le32_to_cpu(frh->transact_id),
 			   bytes_per_attr_entry)) {
 		err = -EINVAL;
 		goto out;
@@ -4685,7 +4829,8 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	rec_len = le32_to_cpu(frh->client_data_len);
 	lrh = lcb->log_rec;
 
-	if (!check_log_rec(lrh, rec_len, transact_id, bytes_per_attr_entry)) {
+	if (!check_log_rec(frh, lrh, rec_len, transact_id,
+			   bytes_per_attr_entry)) {
 		err = -EINVAL;
 		goto out;
 	}
@@ -5189,7 +5334,8 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	rec_len = le32_to_cpu(frh->client_data_len);
 	lrh = lcb->log_rec;
 
-	if (!check_log_rec(lrh, rec_len, transact_id, bytes_per_attr_entry)) {
+	if (!check_log_rec(frh, lrh, rec_len, transact_id,
+			   bytes_per_attr_entry)) {
 		err = -EINVAL;
 		goto out;
 	}
@@ -5240,7 +5386,9 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	}
 
 	/* Point to the Redo data and get its length. */
-	data = Add2Ptr(lrh, le16_to_cpu(lrh->redo_off));
+	data = (frh->flags & LOG_RECORD_ZERO_REDO) ?
+		       NULL :
+		       Add2Ptr(lrh, le16_to_cpu(lrh->redo_off));
 	dlen = le16_to_cpu(lrh->redo_len);
 
 	/* Shorten length by any Lcns which were deleted. */
@@ -5349,7 +5497,8 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	transact_id = le32_to_cpu(frh->transact_id);
 	rec_len = le32_to_cpu(frh->client_data_len);
 
-	if (!check_log_rec(lrh, rec_len, transact_id, bytes_per_attr_entry)) {
+	if (!check_log_rec(frh, lrh, rec_len, transact_id,
+			   bytes_per_attr_entry)) {
 		err = -EINVAL;
 		goto out;
 	}
@@ -5399,7 +5548,9 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 		goto read_next_log_undo_action;
 
 	/* Point to the Redo data and get its length. */
-	data = Add2Ptr(lrh, le16_to_cpu(lrh->undo_off));
+	data = (frh->flags & LOG_RECORD_ZERO_UNDO) ?
+		       NULL :
+		       Add2Ptr(lrh, le16_to_cpu(lrh->undo_off));
 	dlen = le16_to_cpu(lrh->undo_len);
 
 	/* It is time to apply the undo action. */
-- 
2.43.0

