Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687662;
	b=KtsFH267PFGM0fKgs4UR+Tk5zECVG5YvkV9ygDiUTDX7ppeysXRyfm2oeMfY2niSEv8n
	 JzN4NEAaZMU1rqCvf+lA0j6b1B1Xe+msg9mbXTSfTFw4oxgrgIgyXEUUf12RQa9iLtRsZ
	 1Xc3UzR2GuMvgpeFoVPY7uhaluIJBNUHPry8ttgslMEIkulSkndGoYf0JhwMzNiGDpYxZ
	 vss+NsQGP0uW9gvjLzI3DtBhtUqdZI72KRNo21O6yFuTCzDvg2gSm1LbYlZjbDGVWACud
	 CTuCANBv4AQ3FoJRj6g5yJOyMzZAmZ5g34B1vyJlB5zfb8rHKDK7Ta4ZOOCnD5CN7rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vuHLFmmu1SBX5yUh0UniN5mv4wNZlQGyiQ/zyjxqg3M=;
	b=fxlyxpWCdmDqoz9Pk3dubp/gc8oGm7nKiMGN6wMLDxheYRWfrbEWox6ECQBGT15vdRDw
	 8i/c5JwQtHEovIm2vAmXTAdWwYOlmHkK7qSz2J4TT3u+ta3s2fqx3MBw7yXLBE3kvTrZI
	 oA5ysNsuA3sqiVG7p4Jti7wvvt55YtRu634NTbkc5mM43c5VnDSr6AD0fBDxk8PZBXuRt
	 e0kb//NiZS6ye+qc0tZP4g9tzgeXbX8eUtXr68kXSOf5bv1UZ6Hiq+I/TLHCM8VTg4c2M
	 YyKMsYIBQw+RK7t9k4Czxd78l013R5pF6/mPM8oxecnbK5RnR7+DMJ9CXWrzNTnI0WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X83fFy1q;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC60606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 13:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC60606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X83fFy1q
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f47a86637fso15806735ad.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 05:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687662; x=1798292462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vuHLFmmu1SBX5yUh0UniN5mv4wNZlQGyiQ/zyjxqg3M=;
        b=X83fFy1qzKyUQVtzbVKV2dRyjL4MWRIgc4+8sLYzPMGX3igdlrVQXzSnMVyvPvZBJB
         MadksBxfK69efpY2U/DA/i3ZaauGL03nUGcQgrFRTdctSsg6DO9otuPzFQs9nfbQ9zdg
         p4t460TyJeFfWqPjuWMaN7xA13akXMFN3Br69RiMN0Y8QIGzHb0ClMSFwkajh2R2jdeY
         1bn8nkydRWFoWRNYMDpaAhUgekpyzs2zgrPaRhi+QPogZgHaVOShN1fI3WSw8UsEOI9h
         qczGA85lxCsF7uMd7+3Vil14C7RF7XZDXokzTg0XXMOgvOCAZahTdU0ZZYH+stk93ccx
         2TLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687662; x=1798292462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vuHLFmmu1SBX5yUh0UniN5mv4wNZlQGyiQ/zyjxqg3M=;
        b=toZ+y2JN+yRN3LnpMpvhZNxLyJuy/Neqxrtn/Ou1kCeJofqIF6ueknb4PYfBbOgx06
         QLhGfUW93vY7bvh46uU11R4OxBaIxP9pnYB7VLeCObx46jckSuRBoidsrpdNcG8fo1hi
         +6vG+S5Kzkbcr4NA2M3CAAPCDCywzZt3rLgatmM7eN26RLtQBdXFuaO+OgzAld3akv24
         pEyA4jTqUMKJzEC6YyD1h6PD4+7dMAWpKeEpu/Ou0MJMIvcWwgO1OR+xrbtidkHFe5WQ
         7cAzDRiIE1mxMzo07vOpx56MytwdM4SxeK9629kVToWIpzd4r4R/pndJzZ3tuf8+LDrm
         Yhww==
X-Forwarded-Encrypted: i=1; AL+hErHX3F7iOSE9/xgndZs5R1THhF2roh5kSM26rTJfB8bJ4st9Kqno46J8g2D5jKR/fIPBzhMMgEooXb11gqDy@vger.kernel.org
X-Gm-Message-State: AB4q+uF0q4UEVArvOYtLZ494kIrq4eM30z8ghHPnf9KqINvH7hmkoC50
	1jf6IHso506r/xv5ccq/3n3NDOU/iPCeXfK3/QaWnEd1vvyK1zpRpybG
X-Gm-Gg: AZFdTZdICem2Go4cuoXzjleK3t721+gTUFh1DxBpVb33/Js9xZNBg5Xw0r1HBuIB4Ng
	vVx2Ii1Hh/TzHHXecbY6iahRJXwssuULXQnGiBGAFTKTBteVF98rF6tj7AMKWqn2PWNTfnj99ZX
	btovZtF6/FN0uECOBd34rEvcopJrpqowFAGvbfFbfmuTgZf/B79Tr06x1SrMs0lL1rhUdKDa2X3
	AdaTQsR1yHePxRzXlxgiIgBaaj8sqz0pc0DcButwjfUHz1AxseR4ds3DdYMLV9TJt+U2roMq5Sh
	3pLMHi4eiu5Te66FS1aG88A6ddJsNtQajQSosOkGRuwIdsi98RXl1UqCqSwQQGV4KM++LOzPcfO
	lFDBwItq1BShXr0nQwP5MoR32QjmZmN2qyBYNRMX9CHIx5SEZfRYseUIJic88ZfncQ6Cskic/5K
	TSQStp3BCbLLYYsa9qQ/EF6wXbkfFqFHFKUop9BSqEEDSB1Xjw0b2W07XlSw2ejd7Ck09EdkMz8
	DBUf5JnjLfEHDYSXaedUYk0NNJVtJIUTiQwezFf38SUdaVUTtv80oCZgqjADQC7kjtoWF/AuB25
	olYK4+HEGKLQ26Pi0isrkEDCRrjfSGT1Rfj+wNBHJi/Pi/NDXGekmSxVywzCpflubSqVYenqhix
	N
X-Received: by 2002:a17:902:dacf:b0:2ed:107a:4f5d with SMTP id d9443c01a7336-2f58f94698emr13449535ad.1.1797687661654;
        Sat, 19 Dec 2026 05:41:01 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19de81sm11969845ad.5.2026.12.19.05.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:41:01 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 3/5] orangefs: handle dirty folios without private data in writeback
Date: Sat, 19 Dec 2026 21:40:49 +0800
Message-ID: <20261219134051.3863686-4-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219134051.3863686-1-zong.carry@gmail.com>
References: <20261219134051.3863686-1-zong.carry@gmail.com>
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

orangefs_address_operations uses .dirty_folio = filemap_dirty_folio,
which marks folios dirty without attaching a struct
orangefs_write_range to folio->private.  If a MAP_SHARED mapping of an
OrangeFS file is used as the target buffer of a GUP write (such as an
O_DIRECT read from another file or process_vm_writev()) concurrently
with fsync():

1. pin_user_pages_fast(..., FOLL_WRITE) faults in the folio through
   orangefs_page_mkwrite() (attaching folio->private) and pins it.
2. Concurrent fsync() runs orangefs_writepages_work(), which writes out
   the folio and detaches and frees folio->private while the folio is
   still pinned.
3. When the GUP write finishes, unpin_user_pages_dirty_lock() calls
   folio_mark_dirty() -> filemap_dirty_folio(), re-dirtying the folio
   with folio->private == NULL.
4. Subsequent orangefs_page_mkwrite() -> orangefs_launder_folio() hits
   WARN_ON(1) in orangefs_writepage_locked(), and subsequent fsync() or
   background writeback enters orangefs_writepages_callback() where !wr
   crashes the kernel with BUG().

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN) with
normal server responses by running O_DIRECT pread() into an OrangeFS
MAP_SHARED buffer concurrently with fsync():

  writepages_callback not private!
  kernel BUG at fs/orangefs/inode.c:134!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:orangefs_writepages+0xb1f/0xd80
  Call Trace:
   do_writepages+0x26a/0x5c0
   filemap_writeback+0x1fc/0x290
   filemap_write_and_wait_range+0xa6/0x130
   orangefs_fsync+0x6d/0x300
   do_fsync+0xbf/0x220

Instead of calling BUG() in orangefs_writepages_callback() when !wr,
fall back to orangefs_writepage_locked() via the existing ret = -1
single-folio path so the whole dirty folio (clamped to i_size) is
written out.  Remove the reachable WARN_ON(1) on !folio->private in
orangefs_writepage_locked() and update the stale comments in
orangefs_write_begin() and orangefs_page_mkwrite().

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1): 400 runs
without a warning or BUG, and the filesystem unmounts normally.

An AI assistant was used to help draft this patch and changelog.

Fixes: 8f04e1be7848 ("orangefs: add orangefs_revalidate_mapping")
Fixes: 52e2d0a3804c ("orangefs: write range tracking")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/inode.c | 29 ++++++++++++++---------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/fs/orangefs/inode.c b/fs/orangefs/inode.c
index d5776c1d4964..33a68354dd97 100644
--- a/fs/orangefs/inode.c
+++ b/fs/orangefs/inode.c
@@ -45,7 +45,11 @@ static int orangefs_writepage_locked(struct folio *folio,
 		else
 			wlen = wr->len;
 	} else {
-		WARN_ON(1);
+		/*
+		 * A folio can be dirtied without a write range, e.g. when
+		 * unpin_user_pages_dirty_lock() re-dirties a pinned folio
+		 * after writeback.  Write the whole folio up to i_size.
+		 */
 		off = folio_pos(folio);
 		wlen = folio_size(folio);
 		if (off >= len)
@@ -159,15 +163,10 @@ static int orangefs_writepages_callback(struct folio *folio,
 	struct orangefs_write_range *wr = folio->private;
 	int ret;
 
-	if (!wr) {
-		folio_unlock(folio);
-		/* It's not private so there's nothing to write, right? */
-		printk("writepages_callback not private!\n");
-		BUG();
-		return 0;
-	}
-
 	ret = -1;
+	/* No write range: write the whole folio by itself. */
+	if (!wr)
+		goto done;
 	if (ow->nfolios == 0) {
 		/*
 		 * One folio may already be larger than a slot. Let
@@ -418,9 +417,9 @@ static int orangefs_write_begin(const struct kiocb *iocb,
 
 	if (folio_test_dirty(folio) && !folio_test_private(folio)) {
 		/*
-		 * Should be impossible.  If it happens, launder the page
-		 * since we don't know what's dirty.  This will WARN in
-		 * orangefs_writepage_locked.
+		 * A folio can be dirtied without a write range (for example
+		 * via GUP unpin after writeback).  Launder the whole folio
+		 * since we do not know which bytes are dirty.
 		 */
 		ret = orangefs_launder_folio(folio);
 		if (ret)
@@ -773,9 +772,9 @@ vm_fault_t orangefs_page_mkwrite(struct vm_fault *vmf)
 	folio_lock(folio);
 	if (folio_test_dirty(folio) && !folio_test_private(folio)) {
 		/*
-		 * Should be impossible.  If it happens, launder the folio
-		 * since we don't know what's dirty.  This will WARN in
-		 * orangefs_writepage_locked.
+		 * A folio can be dirtied without a write range (for example
+		 * via GUP unpin after writeback).  Launder the whole folio
+		 * since we do not know which bytes are dirty.
 		 */
 		if (orangefs_launder_folio(folio)) {
 			ret = VM_FAULT_LOCKED|VM_FAULT_RETRY;
-- 
2.49.0

