Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045328;
	b=X43bM7bf8DJWba9anOG6pHHDjhdHI+x/6aRKuTwDBBL9UMbN521z/WQCWj3fcgNLxIFY
	 xJuOCDsGOdC+uKjnmXQ+OVeNztotRyqC9Sp1I+bQuCS6ocwsEqomsFCo/3CGDHX+dKMBS
	 DCCcDyphvFW7X+iQK4wOyAoTgEyChCX3aD6zqITjkuMtFH14ih11c4v+WuTd5fC5WPH5i
	 6Fc4NYrVpX89/7m43utwXaEv8HjbDMC1kBuUrlsZrU910nh3EU2k5mfb4gv2Bpukfobwm
	 3yKRiTDR45CW+cMvfCm2/vq6ZNAGHRKMjQ7Q52KVc6tmY35C5mr3BKuuL1qUZK8CEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HxN8//CZDxQmtXxslT4uKC+lift61LVDt/gi622gewA=;
	b=n0A986tOJ0/l4sOpm2WftyKMRJF7PqR2eetrgG3zpfbrw1qOUN+hieqotEcdUIV+pUXg
	 CqgyDZ2mIUqfLY8blMf0qOwNQVHBJRmESthi2eXen19T97iYiAvhzuA72tGpXwpbpALzT
	 o9/SiTRHWAQIG+SPiIAGmAXyahpdkB9DuS64x1xAu6R3/I+GAn+CbG8RO9bJg/c9eBjsY
	 UwuhLT6KjQ2F+D1CPSpYN1k+JyzgvYBoPHSMvmlMzqBhByI9Rjz0+oOSMsfn+XAofPgF/
	 TIowrj/A60DItuo2RepnuGS0nLJMaPBoyLmCRHwnkkCcqmw2v4Gs+PhknaCPHbR++6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSRJDLPg;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A48606A681
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A48606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSRJDLPg
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so2428296eec.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045327; x=1798650127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HxN8//CZDxQmtXxslT4uKC+lift61LVDt/gi622gewA=;
        b=JSRJDLPgDjugvSA1b+TVwO/P+RPboq4e+lqbRS4CSk6ae6M/06FauP4wI8QJKqiyYi
         RvIOQ+53a01mKObyhAzH417b4gwa9ndiUQgU4MpDi2SPHkegiwHpp7iO1SpgRsXx/n0l
         vtOqT6Dt+v4HruOjjUikH8uflRCx3Z/MsILdIAM0kJ/wr7BAKWZ9MMT1swfh0O970hxX
         OvZdEtyIE5LHZEE2Drbze7Fv2X0afTXJdC3CHA+HHQRmv7L5voVQUokv2tdYyOC+nlQj
         /eEKzpljfm/0BRIU9QWtmtgAJwedke/j5RrDk7VZj1IPxaSYxz9sk6MrGJGga7ZNrVSW
         ZJ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045327; x=1798650127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HxN8//CZDxQmtXxslT4uKC+lift61LVDt/gi622gewA=;
        b=sSTNyIsknF5CI7z0ZoE6CdXRglHWVnAHciUc3MYaiqq0C560odNRcemN79G3IzSYfO
         Xs+sTAjp4zrN0CdPe9HJMdWUwUF3k+jHNySPHm6mauWkQecpIjBCwuz+halITqSb3aZ8
         b1d+BFSSw+y84/zntJSqGGsWSWc2Xeo0qyMlZZqOuBah1Yg8izuoyuMEY4Lw34ZCmoeB
         KNq5rerPWI7z0KWYDlPGGFE6+is9JRS+m9PlGX4wXH7ZJbkS6Y/C0teNKDYePF1lU7FL
         XJM1rBG/fW7Rdcs0AZUPHZIYS3JcjmH89AxxBN+GjoxPz3CCGzRaUx9xmAxaoA7AgG8z
         ntFQ==
X-Forwarded-Encrypted: i=1; AL+hErGMA9m7xjaYOJrN+GGj4FEcL1Z3D+tdr0EnOjCe0XDgfjsxGS56OY5ird6kb8v0g42P/E8P67BnK6PHcQE/@vger.kernel.org
X-Gm-Message-State: AB4q+uE0zd/1uKLB+INwlEGmGxr3cPLgNjgOZeQLQff2J3Rh9xvGjDXf
	DrVBdfOMVu/jak6yMZ27eOnmsZdBEKZul+cDYYpqCVkSqfVm3W4ej6imJ5PqkWsz7vROJQDh
X-Gm-Gg: AZFdTZfRiHoojGRL0acMZkU3KCTUQr9/KU6Z0EDgZpYlrj41PXurOiYyegIC0cfzWHq
	9aq4ICM9l+1qUWL3eBZ9GqvvbPWnNFQaMSmIYnCZer4ByoorPSlrRDeNQ6wNLdulxKweGNDJKyj
	jH2CJ2CxpwcVGCbjZ/Hu3sm9wGPWsGn7b2ylDDFJax6Z2czNX6xeTefMUh9vPqMH07BE/boL/aR
	TmKRI3gMTtB8FuH0fExQfBD0u2Mh19PHu1eX+z5Zl/jDvdEN0EWFup4nKdEUTMxaOuSh7OdxlgO
	Vha1q/aoc7x2htr3TetVVbbEL09eMLUfpfVM2AQ4zY82ozhFfKJu1rWSfPcyFGTkBnvXv47D+Mx
	MZEL16mjmxUAZ+3t3ClLNfB5mJz3BXzLjuDiAt/tpnDRwbVCjv+RjzGV9744g7Z9HL8Nc9c2LHD
	EHtPwb0F+x1lMStbRXL4xIDr/HplGIvVSCrKGXul3hiTmDwfNVUERClXQuw5O1g6L/oqzJmOxLi
	UKpLjnjWLaiu2IsRWvjTMSUn9rcsvcEnhxgehOSOe6AA1FFiBDkS9fA6ikv6GCJJS2umiPZqSF7
	dRbAdWaePVN8/FGyrdOzpQYLg/auyBJVTJV7iRuBY2L37ibXBZ72bYGBc1ldX3p3NbsqPEaBxGZ
	QFDodR0EzkNd+9wY=
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr5425664eec.31.1798045327240;
        Wed, 23 Dec 2026 09:02:07 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm4576333eec.1.2026.12.23.09.02.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:07 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: keep disksize grow pending until zeroed EOF write succeeds
Date: Thu, 24 Dec 2026 01:02:04 +0800
Message-ID: <20261223170204.76176-1-zhuruofan.zrf@alibaba-inc.com>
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

Only clear the pending state in the ioend worker after confirming the
write succeeded, and leave it armed when a folio is discarded.  This
keeps disksize growth blocked until the zeroed block has actually been
persisted.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/inode.c   |  9 ---------
 fs/ext4/page-io.c | 13 ++++---------
 2 files changed, 4 insertions(+), 18 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..0ac5260 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4448,17 +4448,8 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 {
 	struct inode *inode = folio->mapping->host;
 	loff_t length = folio_pos(folio) + folio_size(folio) - pos;
-	loff_t pstart, plen;
 
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
-
-	/*
-	 * Clear the disksize-grow-pending state if the zeroed EOF block
-	 * fails to write back and is discarded.
-	 */
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
-	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..30eea5b 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -669,6 +669,10 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 		goto out;
 	}
 
+	/* Keep disksize-grow-pending armed until the zeroed block is on disk. */
+	if (is_disksize_grow)
+		ext4_iomap_clear_disksize_pending(inode);
+
 	if (!(ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
 	    end <= READ_ONCE(EXT4_I(inode)->i_disksize) && !is_disksize_grow)
 		goto out;
@@ -743,17 +747,8 @@ void ext4_iomap_end_bio(struct bio *bio)
 {
 	struct iomap_ioend *ioend = iomap_ioend_from_bio(bio);
 	struct ext4_inode_info *ei = EXT4_I(ioend->io_inode);
-	unsigned long io_mode = (unsigned long)ioend->io_private;
 	unsigned long flags;
 
-	/*
-	 * This is a disksize-pending I/O: clear the disksize-pending
-	 * state set in ext4_block_zero_eof() and wake up all waiters
-	 * that will update the inode i_disksize.
-	 */
-	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
-		ext4_iomap_clear_disksize_pending(ioend->io_inode);
-
 	spin_lock_irqsave(&ei->i_completed_io_lock, flags);
 	if (list_empty(&ei->i_rsv_conversion_list))
 		queue_work(EXT4_SB(ioend->io_inode->i_sb)->rsv_conversion_wq,
-- 
2.50.1 (Apple Git-155)

