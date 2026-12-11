Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993523;
	b=NSUL2QqluDLA7vozX+3fDGS2tTrPDnqO98wAzZy1kmHxpCw58QcXY8c58U3CXszCeSYd
	 1oSfPh4k4ZhfC/OXDCrdPdmN3YFHxz2d7jtmyHXfJv/TCjoNOJPR35T5f44YASTFgeZX9
	 FJeNnMhsMZ0OysXyPs10XfWslWJQxVLiKroLHqXvzAzgexKJueZh97kN6aptPonLFXF/V
	 OL/0KAF/iaacXd8ck9NXRZReLEtYfuNu0dAN/v4Kg6NTBoHfaPwoSf530BYdpdx01ZhNv
	 QRUSQXkj7c2PYWqFHwkUojZc6dUgeRAMO5PDRyGP/lm9zaqu5KWdIcUf6tfrCbdhXdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D0jZXP557l5GImrc57MzQbdlEFNrMtSBu2liOURPD4E=;
	b=MdDUiEFOTJCEKVTODGDpFTfRTfRrflJ+WdmEfTZ1Kg/HoRcSXeLNQwGC9PAXYuJmOXvi
	 +bLz1iPvw+Rc/JerAtChTShWTTsCKq1soBA0LpoY0hB+bTnwbFaw4LMXAAVn4e3TFXm0Z
	 kxtEcVDbLfvhyPwPiUtWc4rYVqCnR32CyfY3qJtNPLfpmqQKAdpOeRD+X3Pz3ysskMBOL
	 gf18YNY1Xs9JV/EgDPuRKtfsalVMQaX80m+eeK3SOpLLerU0CqyozdzMf4bbTaOk1I3cn
	 9rJfhnpFs6CUaXUwUVUXpp11USRRxOMO6scnTdYvDziXL1DsPkD3gHrwu3vnaSbLtzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zu0L9PDh;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93953606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 12:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93953606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zu0L9PDh
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38747f42472so1276239eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 04:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993523; x=1797598323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0jZXP557l5GImrc57MzQbdlEFNrMtSBu2liOURPD4E=;
        b=zu0L9PDhd0D/QRMq1NcztE65O8TJCSZ74ytBGjMm0/vHQpzUSYK26qw0QqSAFf/JW/
         LmwId/4mNW2GTz9CF2m2ZSpKElL3IYZH3lKpP5hL8T2KMmdDv8upc/oUYNCp2s76aU74
         ain3NfZuJKNULxqmP7VihsS378jsQZlOXLWNsJ4Va+UXNiTHFBUo7S7WRenUGE9Wez3F
         sw2ELxS/l7J1Fv8CHiMy9Jz8u9DtVx1ByHrAM3qZlLrRjD8GsDsuc12fxgID6jCPlQzw
         R1dZN0Mi5NpOHHVHihZw9f2rp7nEbphFjLmzlEgQmsyZO1OWPNHMQj6uvyNQBAoeF1lU
         kzvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993523; x=1797598323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0jZXP557l5GImrc57MzQbdlEFNrMtSBu2liOURPD4E=;
        b=PyNr4NCcX2OePBnEOS6oww8yeFT0WzboI65rAOQzfjXHXoNVORK6Oe1WelT0vdOEOh
         p7xtPqDrnXBpokSW+oMPnauGtEKdR+9p3Jgt8OHpOB/SKzEeciV/Kbtreizs4Lk/+v+i
         2ppCak7Anbw8n2S2ckL1Pu1z8D+rsoPculjmhdUKw3wFft65mzrT+X4gIOCWmRZnqPV1
         jWocKfdJhaYvITvaAHwH8KUEr1E/uNmNmU8KySazt48hcGoRB25bbgKq6UhWIMma5P5d
         gpt60EMK7ykSOjiZZvpUP61ERxtCoPaQ4lNcTvpYb5l4/F4DQRjXANY5xqhmqJBIsfJI
         FLXA==
X-Forwarded-Encrypted: i=1; AL+hErE2NSMPI3IzAFJz4fpSWpWszIHRpFQkC9xHhDOp/ZGD3Z1oSx3/GWiI3XGYz0Sv9AVbTuEzuOBobRJOkzoD@vger.kernel.org
X-Gm-Message-State: AB4q+uGd0AJM+xPGvYVMa9ckdvkgYjJ8zzpJ2+bj3lJg/q35MPFcGy5I
	80TcHdgzAOSigSDOGV+bSSh2rhw5kBoRw4Sv5uOOyQIDiTQ+0jSv32rlFAZXscZT88k=
X-Gm-Gg: AZFdTZddjIgwZnlsMHkcFlzfyi4cTOZcSPIlJTgvnMNcgRU3dB/PqRBeMSyw0qy2pQE
	5u9clWKj6PPZXqR3QdcBDxj66Hdlg510+xCdalpAhOZaWCOya6KU2pGwb4i34mi0Lbq8ZC+8TSr
	R067+jle6mxui9uWJb5sEsy0dHP126giJfDpvZy257RDnBK8Nownt4Pwr4mte3oi+Rcb48mxisc
	vPkSpu+vNnzOIqCxhW6lXe+13/fDCtsuwhtF08lW6WF61re0nYaklyy4ZfPcL8wIZDAf7MGoNrK
	L3hPlfAvt+tbtHRJss7VnRL/8F8tx4WqOrZbvSB+69DIbD2qW1m5P3xwCgmjxkxGdadGsE3wkWF
	9m2D2xGe9zeoz9FgPVRt6heQu+diBJjLdMOCbC30doslfsS5veOA4m6jZpUaOAPUvwNOMRWiRU7
	GzzfMdQGBO5Cc5fqx1HwZ+Efxolq/Q14T60iPqbXN8VGgsLbZiIAQbU2UNZh0hVc/qPWLyD03Wv
	JHnjxcDqFSPxT1Fs22mBDUWwlTMipwZ9WVd6MMF4WYQ4TWa23e7QUsPDbMgigZojZXcN32uQr5o
	Ch9xg9wuAZUyKHTQFweoVvOgIbpwSgZYdCXjRfOBv0uT/oa6skQluVsgEhpLDO3hwpvN12VmbTI
	tt4ova0HO8sQo3phSYSWTDcY=
X-Received: by 2002:a05:7300:a888:b0:389:b54f:f1d6 with SMTP id 5a478bee46e88-389e36bbdfemr2637015eec.39.1796993522382;
        Fri, 11 Dec 2026 04:52:02 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef63dsm6073406c88.3.2026.12.11.04.52.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:52:02 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fs/ntfs3: reject ATTR_END as the target of attribute updates in log replay
Date: Fri, 11 Dec 2026 09:51:58 -0300
Message-Id: <20261211125158.13961-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

check_if_attr() walks the attributes of the MFT record up to
lrh->record_off and returns true when the walk lands exactly on it. The
walk stops at ATTR_END, so a record_off that points at the end marker is
accepted too. That is intended for CreateAttribute, which appends a new
attribute there, and DeleteAttribute was already taught to bound it in
commit 408216b66afd ("fs/ntfs3: bound DeleteAttribute asize against
rec->used in do_action").

The other users of check_if_attr() treat the bytes at
record_off as an existing attribute, although check_file_record() never
validated anything past the END marker:

 - UpdateResidentValue takes asize from attr->size and, when redo_len ==
   undo_len, only checks aoff + dlen <= asize before
   memmove(attr + aoff, data, dlen). With END near the end of the record
   and an arbitrary value in the 4 bytes after it, this writes up to 64K
   of log data at an attacker-chosen offset past the record buffer
   (kmalloc(record_size)).
 - UpdateMappingPairs reads attr->size and moves record contents with
   lengths derived from it; it even reads attr before calling
   check_if_attr().
 - SetNewAttributeSizes writes the nres size fields of the "attribute",
   past the end of the record when END is close to it.

For example, a 1K record with attr_off = 0x3e8 pointing at ATTR_END,
used = 0x3f0, 0xfffffff8 at 0x3ec, and an UpdateResidentValue log record
with record_off = 0x3e8, attr_off = 0x18 and redo_len = undo_len = 0x200
writes 512 bytes from the log directly after the record buffer while the
volume is mounted read-write and the log is replayed.

Reproduced on b3b75d4f18 with a crafted image (record 15 changed as above,
$LogFile with one such record) mounted read-write under KASAN:

  BUG: KASAN: slab-out-of-bounds in do_action.isra.0+0x2b20/0x7304
  Write of size 512 at addr fff0000007e75c00 by task mount/67
   memmove+0x58/0x9c
   do_action.isra.0+0x2b20/0x7304
   log_replay+0x6a44/0xb0b0
   ntfs_loadlog_and_replay+0x34c/0x448
   ntfs_fill_super+0x1798/0x35ac
  The buggy address is located 0 bytes to the right of
   allocated 1024-byte region [fff0000007e75800, fff0000007e75c00)

With this patch the same image is rejected and the volume is marked dirty.

Add check_if_attr_exist(), which additionally refuses the END marker,
and use it for the operations that update an existing attribute. Do the
check in UpdateMappingPairs before the attribute is read.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---
 fs/ntfs3/fslog.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb58696..31519be85ffe0 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -2920,6 +2920,20 @@ static inline bool check_if_attr(const struct MFT_REC *rec,
 	return o == ro;
 }
 
+/*
+ * check_if_attr() also accepts a record_off that points at the ATTR_END
+ * marker, which is how CreateAttribute appends.  Operations that modify an
+ * existing attribute must not accept that: the bytes after the marker are
+ * not an attribute and check_attr() never validated them.
+ */
+static inline bool check_if_attr_exist(const struct MFT_REC *rec,
+				       const struct LOG_REC_HDR *lrh)
+{
+	const struct ATTRIB *attr = Add2Ptr(rec, le16_to_cpu(lrh->record_off));
+
+	return check_if_attr(rec, lrh) && attr->type != ATTR_END;
+}
+
 static inline bool check_if_index_root(const struct MFT_REC *rec,
 				       const struct LOG_REC_HDR *lrh)
 {
@@ -3378,7 +3392,7 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 	case UpdateResidentValue:
 		nsize = aoff + dlen;
 
-		if (!check_if_attr(rec, lrh))
+		if (!check_if_attr_exist(rec, lrh))
 			goto dirty_vol;
 
 		asize = le32_to_cpu(attr->size);
@@ -3431,11 +3445,14 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 		break;
 
 	case UpdateMappingPairs:
+		if (!check_if_attr_exist(rec, lrh))
+			goto dirty_vol;
+
 		nsize = aoff + dlen;
 		asize = le32_to_cpu(attr->size);
 		used = le32_to_cpu(rec->used);
 
-		if (!check_if_attr(rec, lrh) || !attr->non_res ||
+		if (!attr->non_res ||
 		    aoff < le16_to_cpu(attr->nres.run_off) || aoff > asize ||
 		    (nsize > asize &&
 		     ALIGN(nsize, 8) - asize > record_size - used)) {
@@ -3468,7 +3485,7 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 
 	case SetNewAttributeSizes:
 		new_sz = data;
-		if (!check_if_attr(rec, lrh) || !attr->non_res)
+		if (!check_if_attr_exist(rec, lrh) || !attr->non_res)
 			goto dirty_vol;
 
 		attr->nres.alloc_size = new_sz->alloc_size;
-- 
2.39.5 (Apple Git-154)

