Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998954;
	b=l9iPFXryr+BoZA3jjtiMtW6cwUzjTuYZ9HwnOJFKTqiEVsY268RAJ+jLO699QcbaAqst
	 CEqkzaFzZ/IteO2bBcaSQF4jRCkcJDBjxR71iY3MQOTRqfPb1fUQ+VHyzZ6RgG5uQghlP
	 HL4ojcGi4Ej5rJrZfNRWLtWL1KfUwaw4S1Iv0unG6UsDt8OaxPxrGXJik6afDrX11fvH7
	 CANFVzj/FW3+gNzUGrtAjwi4x3TT6pBg3nGUQDK3ZRD7ob0uXBABoBvW1bZD7RSVOP1Fd
	 HBi5AkA9wN/Rl++KuWIfGGtFc5UlXfvDjxCXlBdMtv+IVHEArl6gnyiGBqu9eretW9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nqj0/EIc9wWaSBVtSOVcMK/X+1pIrMlO23DAKzTO+1c=;
	b=SqgrM6X9+CfnE8CCYI2UDf+7NcTjmPJ6ChP6Xmm8PWsv6n5nLWuVqtN8gWx13hA6iz7M
	 11ryKPAjZ0rqIW3dbyR+nBAvS9O/CuNqUHGWNjnlNw2s8hs2teGtXvQf0XlK6zYjDGt3x
	 vx+PMELe+LqUhVZz1/J8V3N3oW5nkn7UfkfFrOiCvAaGbmEEKfy2buY8B0H0N/8KhELYQ
	 YKAJ7bV3t1j8SDnRD+ScGlXR1Yzuq2ESJUZhIrds4j43amFkslcqRHiH8cZ1Q2UjkRina
	 0nWtWEiqqRj9AOG9+U4p9TNy8Wk7JD5TBabCLa1xDRxxtoieL42OLif0qDGJ0Tw/Dkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiM1Q5+1;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C168606A327
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C168606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiM1Q5+1
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so1590475c88.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 06:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998953; x=1797603753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqj0/EIc9wWaSBVtSOVcMK/X+1pIrMlO23DAKzTO+1c=;
        b=YiM1Q5+1Ccwz3/UjBsnI5Iuzmx8TpeR47QGBs4AG/t49xZJdyN2QUymJYsKSBDxNnX
         wpVaRqBDiVjb5aRcKMwqXF6zbaN+e0L/y75EF+EefWcb5VOcgdUgKiW3S+0KE01uKvXJ
         sfnxN4x3ecMjTCR1dIJUvKd9MVaX82wE+0+/F1Q1u/8xX5t4KY4mHIIL6EOEkRimAElU
         gssmWmYrr7fkDnhx3zJlgQjpzk4KE+TP5bFNIl0x1Lqs7/yzqOvIk2YXm0H5BUX87gs6
         ERz9eCc3NPqe/MA020Ra5v5qUcpb0DoXicB+VOZPf71ZXF+z7Egp+KzP469M24fWGJrV
         ANCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998953; x=1797603753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqj0/EIc9wWaSBVtSOVcMK/X+1pIrMlO23DAKzTO+1c=;
        b=nK9jbnGE2DpsvlVYtpfolImsvD9wgUOILP85DiIRhjDQiUIYIyWlaFH1lVUTV78Pm8
         jEsU8V3ckezZrJE4CNYDgEZaepPbr88KdfgD/v4CAQSbXlHnD0jkHSaBeq/PSFPf9c7m
         i5o6qHnCXjevU8daEpBeRXjHevf3ucWrXg9aFF4qKQ8lvGnFxOisjKsptZlyFT1ioxjD
         wVs7tHf+f3LC03Z2U8zLSRVxix+SYVVOOfKOT5075/7V/DOAFFnqHLEOJlfa4QH/HGW3
         kAaWu3kv1mNleG0cC/SDYYVxcyLjTaG8aiWhyraJ+Le3q1RUDe3MH6pejrp4Q+mrZDgs
         IUNQ==
X-Forwarded-Encrypted: i=1; AL+hErGuIaaGv3U3HXuiv0OhlcL1W+TYH26S3VMVMiSnUT037heJEYOJgu9E8qWwiuRSaQXiOHVeVI0HOCbmZLNc@vger.kernel.org
X-Gm-Message-State: APuU4Z8hsxnvKdZv/Qxjoygxa3wbCY61841cYWIW8yXB1SqSjCwOk70r
	3RoeDPBU/fEAb7FvxtEysLNxeE2OKTol9QGYcARuX3tuYxDFRnbaE7rZ
X-Gm-Gg: AZFdTZdVvs4lpodIcpfie4d+51YIKHw6L/VHhpBKMZ5+Q8l37571Qvrj33rcuqYPMO+
	Hg38YQvSJyN0M6oeMqibRzVr2WpTLDh/KmXXAwTGNSgyAuq7sjMpVjr/hATUtKgIOkQeQL+ljKA
	ohrv+zB8yLXJYX3tggZ0TdFYR3pK62xmRs4VJ0f6qafTkN492Nm+fSPQFAjnB6jZkWwweZhOYrR
	4vukUNZ1D6YQNPDVtMdlK5enDxTSt8OxGQAHJQW3rUilupCJvhX15Us/ZIhYp7vHK8QWsoV9/VY
	Tv+IfQ/qJ0Z/OuvBqzgoBSRpi9svcoMGetpVtrxFrEnTUFCtMf89i6a2vjj8rxFFrfY6+v+LdeK
	6cvOepbl0zGRJR0fAvmZDrII59g7W4Zdh6Xe+P6lFdMOflAnSpV3hCyHhQUMAayLF1PkBmmI4TH
	eCgK7EV+NT2/ypb+5kgrLK7gsCYUhgZPxbDA4UoYQZjVsCEeCE6KexnMI2NuwJnKVevitNc6BFN
	O6C19IYscPeKsddsfYOEHz7KsXtD9+vaXwrrMIQUaPxbX1thqb6FdrGpekkQ+3Gs9XLJSmNm2Ku
	a1rGprfi4lGZT5LAC7SLOmZx2dxXXBhxZvzx95XF5meTFhFs76G34Aws7WkEXC6lUzcib7XUoSn
	P+Nqy9WeKpr4Spw1fbAgqkpg=
X-Received: by 2002:a05:701a:cc91:20b0:1b5:c931:c2e with SMTP id a92af1059eb24-1b614ec2d06mr2312339c88.17.1796998952214;
        Fri, 11 Dec 2026 06:22:32 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm7324374c88.13.2026.12.11.06.22.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:22:31 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] fs/ntfs3: reject restart table offsets inside the table header
Date: Fri, 11 Dec 2026 11:22:26 -0300
Message-Id: <20261211142226.51573-2-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261211142226.51573-1-joasantonio108@gmail.com>
References: <20261211142226.51573-1-joasantonio108@gmail.com>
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

check_log_rec() validates transact_id and target_attr, which are byte
offsets of entries in the transaction and open attribute tables, with

	(off - sizeof(struct RESTART_TABLE)) % entry_size

The subtraction is done in size_t, so for an offset below the 24 byte
table header it wraps around. For 8, 2^64 - 16 is a multiple of 40, so
transact_id = 8 (and target_attr = 8 with 40 byte attribute entries) is
accepted. The offset then points into the RESTART_TABLE header itself:
with an on-disk table that header is treated as an allocated entry and
overwritten through tr, and with the default table
alloc_rsttbl_from_idx() walks the free list starting from a header word.

transact_id = 0 was already rejected; reject every offset below the
header.

Found by code review; build-tested only.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Found and fixed with the help of an AI assistant; I reviewed the analysis, the reproducer and the fix.

 fs/ntfs3/fslog.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index 68a43c389ed9b..0a9a3357af4b1 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -699,10 +699,8 @@ static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
 
 	if (bytes < sizeof(struct LOG_REC_HDR))
 		return false;
-	if (!tr)
-		return false;
-
-	if ((tr - sizeof(struct RESTART_TABLE)) %
+	if (tr < sizeof(struct RESTART_TABLE) ||
+	    (tr - sizeof(struct RESTART_TABLE)) %
 	    sizeof(struct TRANSACTION_ENTRY))
 		return false;
 
@@ -726,7 +724,8 @@ static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
 		goto check_length;
 
 	t16 = le16_to_cpu(lr->target_attr);
-	if ((t16 - sizeof(struct RESTART_TABLE)) % bytes_per_attr_entry)
+	if (t16 < sizeof(struct RESTART_TABLE) ||
+	    (t16 - sizeof(struct RESTART_TABLE)) % bytes_per_attr_entry)
 		return false;
 
 check_length:
-- 
2.39.5 (Apple Git-154)

