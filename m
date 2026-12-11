Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998951;
	b=0JdyD01rbxNaDA1DgytIYrS3bwdfHXRhzsWN/jeErcVl1cauBqji93uFRpSexdM7WQhS
	 KHAIitvRfFp8zvqfpEghHDnBvhvxvPobNK/FMxzP1FRrxZq2PD/wGNTM8NwOpwdr5eqzc
	 nzyLw17+xtIVzybsGMHzFKjbBp+bKaX9PZmbAkPYrtkp2J0vWfPhHb4Ez9ABinwWRSEns
	 YJK2BlSqBA2YTlrsxlVN2K6Wprg/RAYyQMNAxmf29eBGGGhKCXebo7Dny5IgAIui/epCR
	 PuDXRZQ7UhrdEnH5nlqdtlu+o37JP6+3MvXwgtWnxeIJpvZPc6LRMM01Yc6Ae99X7aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ut73UuOMhzy56vsghk0IHra2ZnlNRd9hLloCauOBk5o=;
	b=WvSJRZ8QwoC29EEeW72z5Z+moZJA/aeH9npwy7k/OTEH1NmjPFbOVoHR0ejuc7108TjC
	 Y0YzUDwkTZPP5QvcSsEuWF6rgcV9LlsLW4djguoIszsCjxvtx5TJgYb67w659iIg5VWLI
	 QSd87ZHJ7Z7MkRcVUvjIaqEReru2XgG8k7mIb369QhzzAcKWzMJh3JaEWii4zscvwc1Ok
	 Jwrh3NPeu+m3d1PFb7nsr4ebtQA1StcytSwWRM3jUFMqQzv6XB+6/JS3vTuVzWJOv2Zu+
	 MUwu1i6H2s8kOB/ECjm0ppy52xVs+dBWis0jsRptgDkwsMQHBfVztXS3ZBAnn0DmzcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0zz+csv;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C38F606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 14:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C38F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0zz+csv
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso1160983c88.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 06:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998950; x=1797603750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ut73UuOMhzy56vsghk0IHra2ZnlNRd9hLloCauOBk5o=;
        b=e0zz+csv8mCAp+Mu/Cj3SkqrN1aJTBiSpOqCYOVbKZ2aLNkVx7SkVVM3ntLAPohrLi
         ogOOgUr8fxSd8bMGHsoBczve3sa1+l2+JYCj0+umAWSFVXhrtdRn6yNT49GMqQpgtlFi
         888BUeWS4x1uOxoff90ptwEG8u9aUzq/LZBJ0DAWq4ED3ftOkpK72Lk+neufKouxkzNY
         2o8+YM1b8MEz0vW4WSfDNm/yGe52B0yG3ZTvsprccWci/2yqsMtxkj2HxIVsSb31bkmq
         wPopJ9rgtxPq+KP9Hx6NpalivVeq3aa3JcVOnlT/oXR+ctlh5eVczFzeXUKNdHjs29Hd
         0BJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998950; x=1797603750;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut73UuOMhzy56vsghk0IHra2ZnlNRd9hLloCauOBk5o=;
        b=1lwOM7FkeeGMQI+CMHqapSFRntUpe8BPFJJd8rYUj9Yvv9JXoTSDKGai8Jwo0Rh0lP
         m1GctUGKpsXmmNK1x0mksP2DAYqm5agKlAqPJ7+BI4RQ5IJhqe26Ot4G0XFkuZOZzpmf
         hexu/N33D9izKfons9ilECOCWAaC5Vo1F0ujcPY0qaXhLRrlmLsE/DnlHqmYEzZ8b1Ky
         0kVC1iMLPaKMhqfOCJIWcmvGL+Z/GMlcjHeoWeBZ4snqlUo/ZA+oU8RmmYjUMQiGSsgv
         UgUwiNXm9Oa57BhToqkiE8mFgohYMggtBGqLg9uipM77IWZoojh8we6Kh+yKc0uNYbOP
         7iDw==
X-Forwarded-Encrypted: i=1; AL+hErEvZvXMQFzgL7TMjlxpEMz4hm08aLW6kSpFUfNyqoh3ve8sRjK7KpbevV71p3jxAf7H5AuHNYr+xRy/hV1B@vger.kernel.org
X-Gm-Message-State: APuU4Z/5XM54cwHFco8VCgdDqUFbiMcpwcGwPF8m58p0cL4DZBzj37X5
	qpogDdz+hQQ/ur6ervp0NSjfk1w6pINu8wa5Ib10PDBltc8VemsSzp9u
X-Gm-Gg: AZFdTZcFmpJAkavMGcv3PawlCI711L5YSdkMSZnBdYEdOOJ5QXDVRrVFkhlJA6/MSKl
	MM9+HvcnjhvuQtpUl0ijoBMnWyqPf78GtW3p9YlPpwra4ScEchgwpxub7VyODDMmBHh8DgTSKzW
	9SuuN89qc99KBDvPDGbq0YVM7pMwQrenqByhIwjCBWdL4ZjSLsCAeocLjbgYIy0ZRuEPadgOyeq
	6d7rA0m37omjMDZ41RZwiaG3RWvXD8mjlEg2ibgXW+5mKl1zH6CMJ/deRtiD88AMe5nAXhlUlA7
	kGH8rd86FDSTKV9pPDYbm5IzN8C9G6/WIvTt4KP2RgXw0UPZ9Ejb9UV/GX+PtoF7QE5gFZp32oH
	4tcIFfAVlfxWIOU6Cj6CQCZmlmARIr8fm/JOnCAm8hiTmO+hpOsJ5bTpJILgMUW6JF+p1Kf8EdK
	dGLjgmW1qJ9KUfdqwVSXsMWzCFJS/pKmdmaxW0YUrfzuZbiuuF8mcoTRKzMC76v8jSiK2ulZxJC
	EH2CN4kThCxkaD2XnGO3LEF7Sfcj0zMWbgLfFDFnfeTGzlvjmiDH7JfTd0v3KvZcqyIAzLJlnp+
	6XxIZKrF5Qf/5lnQuR/Uvyx5Oc+KISIZ3RQsTKWECv1jjAl6+KAkBVtSuL9+ayQc+HwFFOFEZHD
	t/c+jtS88YTH6S3SzG98jZk4StQjZzqRtuyUtDCiP9MUy
X-Received: by 2002:a05:7023:ce1:20b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1b614c1a7camr2515807c88.0.1796998950410;
        Fri, 11 Dec 2026 06:22:30 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm7324374c88.13.2026.12.11.06.22.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:22:30 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] fs/ntfs3: check the entry size of the on-disk transaction table
Date: Fri, 11 Dec 2026 11:22:25 -0300
Message-Id: <20261211142226.51573-1-joasantonio108@gmail.com>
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

log_replay() copies the transaction table from the checkpoint with
kmemdup() after check_rstbl(), which only requires a non-zero entry
size. The analysis pass then treats every entry of that table as a
struct TRANSACTION_ENTRY (0x28 bytes):

	tr = Add2Ptr(trtbl, transact_id);
	...
	tr->prev_lsn = tr->undo_next_lsn = cpu_to_le64(rec_lsn);
	...
	tr->undo_next_lsn = frh->client_undo_next_lsn;

With a table whose entries are smaller than that, e.g. size = 4 with a
single allocated entry (a 28 byte table, kmalloc-32), a log record with
transact_id = 24 passes check_log_rec() and the bytes_per_rt() check, and
these two 8 byte stores land at offsets 0x28 and 0x30 of the 28 byte
copy, i.e. outside the allocation, the second one with a value taken
from the log record. The same applies to the other
updates of tr in the analysis pass. This runs before the read-only check
in log_replay(), so it is reachable even when the volume is mounted
read-only.

Reproduced on b3b75d4f18 with a crafted image (only $LogFile changed)
under KASAN, with both read-only and read-write mounts:

  BUG: KASAN: slab-out-of-bounds in log_replay+0x85f8/0xb0b0
  Write of size 8 at addr fff00000094b7cb0 by task mount/67
   log_replay+0x85f8/0xb0b0
   ntfs_loadlog_and_replay
   ntfs_fill_super
  Allocated by task 67:
   kmemdup_noprof
   log_replay+0x2e08/0xb0b0
  The buggy address is located 20 bytes to the right of
   allocated 28-byte region (kmalloc-32)

With this patch the same image mounts read-only without replay and is
refused read-write, with no KASAN report.

Reject transaction tables whose entry size is smaller than
struct TRANSACTION_ENTRY, as is already done for the dirty page table.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Found and fixed with the help of an AI assistant; I reviewed the analysis, the reproducer and the fix.

 fs/ntfs3/fslog.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb58696..68a43c389ed9b 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4294,8 +4294,12 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	rt = Add2Ptr(lrh, t16);
 	t32 = rec_len - t16;
 
-	/* Now check that this is a valid restart table. */
-	if (!check_rstbl(rt, t32)) {
+	/*
+	 * Now check that this is a valid restart table whose entries are
+	 * large enough to be used as transaction entries.
+	 */
+	if (le16_to_cpu(rt->size) < sizeof(struct TRANSACTION_ENTRY) ||
+	    !check_rstbl(rt, t32)) {
 		err = -EINVAL;
 		goto out;
 	}
-- 
2.39.5 (Apple Git-154)

