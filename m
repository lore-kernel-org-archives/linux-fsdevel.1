Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874495;
	b=MtZd9wl49rq4gLngwlYT7vJTsT1rYGVPzsB/qADzGDGipdLbWnlbI0rHyZSUlIxWOX2C
	 AeRI7r1milFsThZ3O6ln66CAUeilvH9LUCSOAw5jucAus574fwvabnGzebszLcT0velFp
	 hfllqbsYM8YatKK4HdRXwtcLTrn2vp9GZYO+A75ArbnWFDSj+DsnRHGarb93l99fzFJXQ
	 VSFClbDjwerzz3dgWMrRLIL9KA7QOadIiSY7/9rDAWPSoGnaOUxoeHTlGEzzXynM042nH
	 V1FxgCxFrvwEn8BtDEwuhqpL3LWa9iGXuCYAmWNUISv+dYvK/jmBT6IiqPQ7ekSPrmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874495;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=FtC9iheZkEWoDetgD0RsMseeAuZWllAKAyBAw+8XgDI=;
	b=malzrU8PqffaI6MDLaNVe8nHfomJquCOGLGlcQeT23B4bnolDcPkd7Dih4O5bG1/SUeV
	 EdiQ89mdsRUjMl5wrQznQ5UNi6ZYOfiv8frTM5QEFnw8igIe1+P1X9LLJx7ZEyCtGQwVu
	 6Jm9o+uCVXLr1SzDTax5mLidEmT8lLMI/HUHcT8giNHwJ7Fzjboyy1WK6bCNGwB2kkLEd
	 Y/rsJ9eS4FgVkqkOaQza3x8wtSdArsCtgsmH8MyMaWgfMgElZ7vWXkNNY5GCFkpdmmOub
	 e5oRcH150qSKMSmhH4Wv4v+6jzDBFhDYGqZiQCV7it1cNhY7+Pcrv4hPdtQ0Yvn8Uxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p6ZO72JT;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE957606A32D;
	Thu, 10 Dec 2026 03:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE957606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p6ZO72JT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ft
	C9iheZkEWoDetgD0RsMseeAuZWllAKAyBAw+8XgDI=; b=p6ZO72JTggr/LsDkg5
	mKP7V/nV4q4Y3Qt8ney/YX/Hp4g2Y6e9xFoZyOceLgmstbqDJWcNb8fEDJ/RYg8/
	CbmwzKRj+52eun7KA37YLXnWL2AuNHWpvVzZ8nxJ2FA43q7HxcImQKN22FuoLDwu
	WsULI8RBLiFUNOhaM42d7Z2vU=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H4btIBprHdudNg--.41985S5;
	Thu, 10 Dec 2026 11:47:59 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH 3/3] fs/ntfs3: reject short redo/undo data for fixed-size operations
Date: Thu, 10 Dec 2026 11:47:55 +0800
Message-ID: <20261210034755.18-4-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3H4btIBprHdudNg--.41985S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw1kJw47Wry7Jr4kAFWkJFb_yoWrXF1rpF
	Z8uFW5Jr4fJw12gwn3Jws5u39a9Fn7AF1Ut34jvw12yrW3Kr1fu3s0qFyFva4jyrZ8Gwn7
	JrWqqa17GFnxuaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UOFxbUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7g+k4msaIO+CHQAA3G

The first patch bounds redo_off + redo_len and undo_off + undo_len
against the client data, but several operations in do_action() do not
consume their data as a byte range: they read a fixed-size structure
at the start of the redo/undo buffer and can still cross the end of
the record when the writer supplied a short length.  For example
SetNewAttributeSizes reads three sizes from the buffer before checking
dlen, and UpdateFileNameRoot copies sizeof(fname->dup) bytes
unconditionally.  A crafted $LogFile with redo_off == client_data_len
and redo_len == 0 passes check_log_rec() and do_action() reads past
the kmalloc()ed multi-page record buffer (or past the log page for a
single-page record).

Reject data that is too short for the fixed-size structure that each
operation consumes:

 - CreateAttribute: the size field (8 bytes)
 - AddIndexEntryRoot/AddIndexEntryAllocation: the NTFS_DE size field
 - SetIndexEntryVcnRoot/SetIndexEntryVcnAllocation: the 8-byte VCN
 - UpdateFileNameRoot/UpdateFileNameAllocation: sizeof(dup)
 - SetNewAttributeSizes: the three size fields; total_size stays
   guarded by its existing check
 - SetBitsInNonresidentBitMap/ClearBitsInNonresidentBitMap:
   struct BITMAP_RANGE

The minimum for each operation matches the on-disk layout of its
redo/undo data, so valid records are unaffected.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 fs/ntfs3/fslog.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index 3dae638..a397bbe 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -3326,6 +3326,9 @@ skip_load_parent:
 		break;
 
 	case CreateAttribute:
+		if (dlen < offsetof(struct ATTRIB, non_res))
+			goto dirty_vol;
+
 		attr2 = (struct ATTRIB *)data;
 		asize = le32_to_cpu(attr2->size);
 		used = le32_to_cpu(rec->used);
@@ -3479,6 +3482,9 @@ move_data:
 		break;
 
 	case SetNewAttributeSizes:
+		if (dlen < offsetof(struct NEW_ATTRIBUTE_SIZES, total_size))
+			goto dirty_vol;
+
 		new_sz = data;
 		if (!check_if_attr(rec, lrh) || !attr->non_res)
 			goto dirty_vol;
@@ -3498,6 +3504,9 @@ move_data:
 		break;
 
 	case AddIndexEntryRoot:
+		if (dlen < sizeof(e->size))
+			goto dirty_vol;
+
 		e = (struct NTFS_DE *)data;
 		esize = le16_to_cpu(e->size);
 		root = resident_data(attr);
@@ -3555,6 +3564,9 @@ move_data:
 		break;
 
 	case SetIndexEntryVcnRoot:
+		if (dlen < sizeof(__le64))
+			goto dirty_vol;
+
 		root = resident_data(attr);
 		hdr = &root->ihdr;
 
@@ -3570,6 +3582,9 @@ move_data:
 		break;
 
 	case UpdateFileNameRoot:
+		if (dlen < sizeof(fname->dup))
+			goto dirty_vol;
+
 		root = resident_data(attr);
 		hdr = &root->ihdr;
 
@@ -3631,6 +3646,9 @@ move_data:
 		break;
 
 	case AddIndexEntryAllocation:
+		if (dlen < sizeof(e->size))
+			goto dirty_vol;
+
 		ib = Add2Ptr(buffer_le, roff);
 		hdr = &ib->ihdr;
 		e = data;
@@ -3729,6 +3747,9 @@ move_data:
 		break;
 
 	case SetIndexEntryVcnAllocation:
+		if (dlen < sizeof(__le64))
+			goto dirty_vol;
+
 		ib = Add2Ptr(buffer_le, roff);
 		hdr = &ib->ihdr;
 		e = Add2Ptr(ib, aoff);
@@ -3750,6 +3771,9 @@ move_data:
 		break;
 
 	case UpdateFileNameAllocation:
+		if (dlen < sizeof(fname->dup))
+			goto dirty_vol;
+
 		ib = Add2Ptr(buffer_le, roff);
 		hdr = &ib->ihdr;
 		e = Add2Ptr(ib, aoff);
@@ -3772,6 +3796,9 @@ move_data:
 		break;
 
 	case SetBitsInNonresidentBitMap:
+		if (dlen < sizeof(struct BITMAP_RANGE))
+			goto dirty_vol;
+
 		off = le32_to_cpu(((struct BITMAP_RANGE *)data)->bitmap_off);
 		bits = le32_to_cpu(((struct BITMAP_RANGE *)data)->bits);
 
@@ -3785,6 +3812,9 @@ move_data:
 		break;
 
 	case ClearBitsInNonresidentBitMap:
+		if (dlen < sizeof(struct BITMAP_RANGE))
+			goto dirty_vol;
+
 		off = le32_to_cpu(((struct BITMAP_RANGE *)data)->bitmap_off);
 		bits = le32_to_cpu(((struct BITMAP_RANGE *)data)->bits);
 
-- 
2.53.0

