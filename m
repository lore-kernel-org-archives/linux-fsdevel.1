Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273097;
	b=c+sRrP/GUrouTFDpcN3uIuQ8/IuY8HdU9hkdTLzXEA89prwEkIyIMZIFNtdlo33BoiGQ
	 /s2Wk0clEQ6P7ZOoCkXwtBvlq9vPK636Xgfaf84Myg6BW4RyN3IZSgBkr00NBc9s8ktJO
	 HAvVpiPXMT01dzJiylSKqpRbKmzVtmbTGu27p7tODunP3QnA9LPDJVj+4GGOiGPNFy8ua
	 JVTi5aICuAdxDUFRY3reyoWoaqpJ3eb+CskYNr8Q1+CmOw0M3LpmBdLgI95WPEA/0esLQ
	 zpHhe9KAXmYaPo8OerLCKBJ46poJ6uZ5bhmksuDpP06Wl2pt7b2TUQ2ZdKtGi3MWKnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/+B6HgNz8gDScQMFpFH3qRJaY7CrNb/XX7wyi/nJpcc=;
	b=4uvBrWD3c6q/LANmKTkTFNMA09FrLL9qCjXL+b1xnRUEE830BBIu7cOsU4dSGOtDb6Pf
	 Gs/jytvLK7KpUmR9y+Dc4elErEiwLob2VmbWLC6LBQvv50kBpY+FSoeqWGdu4qlRsLMO8
	 ltqDpkvpJOMo+0lY7JbjxbUxmmmut1pv0eAt23aqgJ1tG6U52YkMEUzQJJyXdnsJu4mF4
	 AjTFpbbNdElfJ4hDYBSr18bDOofL8qTarnegvzs1H3UdHTqXx1Ct6B8k/46GcucEh14mQ
	 5QWCXBE4OeOH5q3+UYP5GOjQfgZf13ze2o0ln/QGNZR2EbA3vbafkUacB913rhri5jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUtRk8bb;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED42606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 18:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUtRk8bb
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4e8cea62795so79285f8f.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273095; x=1797877895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/+B6HgNz8gDScQMFpFH3qRJaY7CrNb/XX7wyi/nJpcc=;
        b=lUtRk8bbBTm7H3tC+p/Z9XcYcs6gRd1a9nkxUUlRZOkEycXlhZZwWamNxld/lbX7Fs
         KcrPeNlyosF9Z9xTOpuV9WcWM8wz5mFuzBt2jCLXBQeavpTdo57fCDav6YhgezErWj3C
         0mjeuQY074JK06fZZCqeUSI5Gh7lfCXXfpRYsuK8l7boEVq7cNKn63Whb5VgSN5WFMJ3
         89J0DrQGUSpv7cn9AADVvoTWefUgsRjy/C8HE+mef+5v9sIcqL7mY+yWCaAbgHEcMJL1
         PqGs8wdVUdN/ipzqFVsQU7DeFlUT2G9NfJS6C9ELN+OLrN8x+5r/ZbXSyULkh1Cs/cR0
         cyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273095; x=1797877895;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/+B6HgNz8gDScQMFpFH3qRJaY7CrNb/XX7wyi/nJpcc=;
        b=HTUu2LreOIlWCj306grLzjZAuW2J63D/T+lAktb671j2pF2T7LzJ7aoJzBK5Z40EEe
         OsuRJ/jTvm1rC4XYtknoGoCdqfNnvZxb12/IxVKdEhSblfP33zbAzqRYZ/d8ewkce3Y+
         vmmULjCa7dYlpxebtZTbbUTv03NaWeb2l1O7pcSGNMQUas+IwRhmJEXFeVlpI11zoUSX
         JcjkdSDsVUJ+ztQVmNmkSwHpGvKDK2cQs+nHF8SJ8FHqzHEKJTe18wwwkSDydrn6wbK8
         muHlYQnPDRZd7EVK9Oqm7EqiRLvOpKT+taw7FmH/cd4PVE383U3AvM1lS/uL9roVFUM+
         THUg==
X-Forwarded-Encrypted: i=1; AL+hErFPUpy0xPyfRB7Trn9cp3dCCaXB9uPQ3fAmADALnvbftya1dY/c/CX4k8SqPWMF35aiU8GWXhWygpmwXlSI@vger.kernel.org
X-Gm-Message-State: AB4q+uHNjtmbhoKCi37iR7hs6DZsxPsSUAhrfJi/OoRE+UsMSAwz5oem
	EiBW3CjeEmxAXd3nCj3Kx41DdCfITmuaAPJz7fLnegmVAMss14yfZbWp
X-Gm-Gg: AZFdTZd0I+lkrP66LQRCiRFs84ABQsFdBX2hm2VwUCmzTmJ58ELwxueDaH+OqVk79QQ
	GdgLscSHj77JdA+IltGVbeFfXd7187RRdFfMgXBJMbJtKTOrXPb+fg+U4WTYXPlha75h7YoGLSd
	W7m9BNX7/qkCbiOyPdeRULDAMEk9CmoAjy7vEYTbuJQV+lKui1qorcnfxlgAQmhOjmiDLS1otrd
	V06PBk5wpytN3ro16ixxppZ2Fje8tyi9aHPQuO7drX8Wzc/KwCMJuo5OCONbmo+nqXAEL57s9Fj
	9a/aljneVGgxUxW+AXXDwNrBmGF/0A8cr3InOYXIiaFDsiAhncF0GoxGCTYD6DLeY23FtD4Bjn/
	QxpWB+C6ANPhnKjvbN3fDvPOS5YaFD1R0SzmZ/z3PR1iLHsiSz9ztGqHQzaWy5SHa0oLj+F4HNm
	rsOJGsACjtGUVFCF67GU4TFfrd7DQgsDllXdejl6chRwmiPdOq4kyV67D/Bg2nHVsyH8OMAEoN8
	0KPHc4bcwHc2adc8QkD4HlV0Evxj8T3JsQM5BQTujMqla7kZ8x5GSkp2ZSlrQ1l/kwhZJ5TePzh
	TT/arGv2p6Vewu3FsFXIskGBKFUXlNlg5PFjXb93OfBYkA==
X-Received: by 2002:a05:6000:4a1d:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4e8a4ee80a8mr2321888f8f.4.1797273095143;
        Mon, 14 Dec 2026 10:31:35 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97c4sm10917642f8f.29.2026.12.14.10.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:31:34 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
Subject: [PATCH] buffer: use READ_ONCE()/WRITE_ONCE() for concurrent bh->b_mmb accesses
Date: Mon, 14 Dec 2026 21:31:31 +0300
Message-ID: <20261214183131.1314-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

Syzbot reported a KCSAN data race on bh->b_mmb between mmb_sync()
(calling __remove_assoc_queue()) and mmb_mark_buffer_dirty():

  BUG: KCSAN: data-race in mmb_mark_buffer_dirty / mmb_sync

  write to 0xffff888105e1c350 of 8 bytes by task 3644 on cpu 0:
   __remove_assoc_queue fs/buffer.c:473 [inline]
   mmb_sync+0x14d/0x5f0 fs/buffer.c:544
   fat_file_fsync+0xa0/0x100 fs/fat/file.c:197

  read to 0xffff888105e1c350 of 8 bytes by task 3643 on cpu 1:
   mmb_mark_buffer_dirty+0x2d/0x140 fs/buffer.c:625
   fat12_ent_put+0x118/0x180 fs/fat/fatent.c:173

  value changed: 0xffff8881181c8f18 -> 0x0000000000000000

A similar race also occurs between mmb_mark_buffer_dirty()'s lockless
check of bh->b_mmb and a concurrent cmpxchg(&bh->b_mmb, NULL, mmb) from
another task calling mmb_mark_buffer_dirty().

While remove_assoc_queue() and mark_buffer_write_io_error() already use
READ_ONCE(bh->b_mmb) when reading bh->b_mmb locklessly, plain reads
remain in mmb_mark_buffer_dirty() and remove_assoc_queue(), and plain
writes remain in __remove_assoc_queue() and mmb_sync().

Use WRITE_ONCE() when updating bh->b_mmb in __remove_assoc_queue() and
mmb_sync(), and READ_ONCE() for the lockless/racy reads in
mmb_mark_buffer_dirty() and remove_assoc_queue().

Reported-by: syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fcf9c67a6e09a80570cc
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Reproduced locally on linux-next (b9e6e5246) in QEMU/KVM (-smp 4) with
CONFIG_KCSAN=y using the syzbot C reproducer (3 rounds x 5s):
- Before fix: 24x KCSAN data-race in mmb_mark_buffer_dirty / mmb_sync
  and 1x in mmb_mark_buffer_dirty / mmb_mark_buffer_dirty.
- After fix:  0 mmb_* KCSAN data-race reports across all 3 rounds.

 fs/buffer.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/buffer.c b/fs/buffer.c
index 5b8d488a2..4eb232c08 100644
--- a/fs/buffer.c
+++ b/fs/buffer.c
@@ -469,7 +469,7 @@ static void __remove_assoc_queue(struct mapping_metadata_bhs *mmb,
 	lockdep_assert_held(&mmb->lock);
 	list_del_init(&bh->b_assoc_buffers);
 	WARN_ON(!bh->b_mmb);
-	bh->b_mmb = NULL;
+	WRITE_ONCE(bh->b_mmb, NULL);
 }
 
 static void remove_assoc_queue(struct buffer_head *bh)
@@ -484,12 +484,12 @@ static void remove_assoc_queue(struct buffer_head *bh)
 	 * opportunistically acquire the lock and then recheck the bh
 	 * didn't move under us.
 	 */
-	while (bh->b_mmb) {
+	while (READ_ONCE(bh->b_mmb)) {
 		rcu_read_lock();
 		mmb = READ_ONCE(bh->b_mmb);
 		if (mmb) {
 			spin_lock(&mmb->lock);
-			if (bh->b_mmb == mmb)
+			if (READ_ONCE(bh->b_mmb) == mmb)
 				__remove_assoc_queue(mmb, bh);
 			spin_unlock(&mmb->lock);
 		}
@@ -546,7 +546,7 @@ int mmb_sync(struct mapping_metadata_bhs *mmb)
 		smp_mb();
 		if (buffer_dirty(bh) || buffer_locked(bh)) {
 			list_add(&bh->b_assoc_buffers, &tmp);
-			bh->b_mmb = mmb;
+			WRITE_ONCE(bh->b_mmb, mmb);
 			if (buffer_dirty(bh)) {
 				get_bh(bh);
 				spin_unlock(&mmb->lock);
@@ -584,7 +584,7 @@ int mmb_sync(struct mapping_metadata_bhs *mmb)
 		smp_mb();
 		if (buffer_dirty(bh)) {
 			list_add(&bh->b_assoc_buffers, &mmb->list);
-			bh->b_mmb = mmb;
+			WRITE_ONCE(bh->b_mmb, mmb);
 		}
 		spin_unlock(&mmb->lock);
 		wait_on_buffer(bh);
@@ -632,7 +632,7 @@ void mmb_mark_buffer_dirty(struct buffer_head *bh,
 	struct inode *inode = mmb->mapping->host;
 
 	mark_buffer_dirty(bh);
-	if (!bh->b_mmb) {
+	if (!READ_ONCE(bh->b_mmb)) {
 		spin_lock(&mmb->lock);
 		/*
 		 * For a corrupted filesystem with multiply claimed blocks this
-- 
2.53.0.windows.1

