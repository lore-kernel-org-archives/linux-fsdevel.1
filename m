Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119529;
	b=vHaYncoSJxFAiOAHRA0gCWURVu+RvLai2IAx7zp9ZC439gy5a6m/lU8s2Pi3FlspGXw+
	 P512BVAD72cINnMYfMTeYT8HxhoAr5wyJzv18WJLT8S4hkcidZhyScMvg1CDSgHfdmBgl
	 aKZyF40mHYyIzOtPHRNKGADCbMTR20sZVq3PdU7B3+PStH+EBPeUfjfODJftACW+lsJi4
	 GXs7Hju4xGie0xS47F2sv6UK4PT9h+KkL4MneFlWIhAt6ENz88A5ic4Wh0Gp6ANttIxSm
	 SwueJMiNAvFL3vKi6R5+PmWc2Xnf6DNzLHxsjm0dUtSow1L0+id3C3KFkSpYGrsD08g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119529;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3B82zAhVSzkuD+XgQ8InndOtkCjb/2qjvHec04Z80Rw=;
	b=IIh/QIRdzPis3PcFQxyqLefPj/CTCVf0eJhw1b4bDYWmMxu2O5v/YJbFLpMgT+4mdBz2
	 1U6vPXZhwSZr3gXHVCOn/Sig9FLQmiCYVAYpTmWro12Bn4oDjTPkJzY4Z4uKZc5a3J2rI
	 a2XYlsCY5Vdx5rdHdUsQcggMwg985UF/LGr7fzcX1jjb4YcSASgC097fY2ob43eVmOska
	 mFnjm9hq3NwanzULcd9JT98nISR/7xGC4UJXhb3L6P3mlq1B+ceNesQYLtmoFN0QgIaSH
	 UbgnIUM38jMdl/tUYvCpkSpq9sAy3+hNGJh07e29JaNemx/2jSB4GipMqNqcSv8wnlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=NJTx+86r;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5139A606A327;
	Thu, 24 Dec 2026 13:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5139A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=NJTx+86r
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id DDDE51D24;
	Thu, 24 Dec 2026 13:39:23 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=NJTx+86r;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 8644F1CC;
	Thu, 24 Dec 2026 13:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119527;
	bh=3B82zAhVSzkuD+XgQ8InndOtkCjb/2qjvHec04Z80Rw=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=NJTx+86rq0y87OS3AsSQ+C/fApSdISO5Ziylr01WB19BMwJSo2cbX8ErqYTEa9kd0
	 /4tIVpz1oKKwpB2tlntdFrdKEfjzuDMR6EH4HSNElJ4q2qBfbaCfb+VPHKFygalkXC
	 SMrd7EYl1akkdmsVBmZ3bl30x7qvZSEvYZ74Sog8=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:46 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 05/10] fs/ntfs3: mi_pack_runs: check available space before moving the tail
Date: Thu, 24 Dec 2026 14:38:20 +0100
Message-ID: <20261224133825.4748-6-almaz.alexandrovich@paragon-software.com>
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

mi_pack_runs() repacks the run list of a non-resident attribute in
place inside its MFT record. It works in three steps:

  1. Move the tail of the record (the attributes after @attr) to the
     end of the record. This opens the largest possible gap for the
     packed runs.
  2. Pack as many runs as fit into the gap with run_pack().
  3. Move the tail back so that it directly follows the new run list.

If packing cannot proceed, step 1 must be undone by moving the tail
back to its original position.

The function computes the available space (rounded down to 8 bytes, so
the later ALIGN() cannot write past the record) only after step 1.
When no space is available, it moves the tail out and immediately back
again for nothing. Each failure path also has its own copy of the undo
memmove().

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/record.c | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index d7785f9e8e09..ac510b53a4fc 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -665,32 +665,26 @@ int mi_pack_runs(struct mft_inode *mi, struct ATTRIB *attr,
 	u32 run_size = asize - run_off;
 	u32 tail = used - aoff - asize;
 	u32 dsize = sbi->record_size - used;
-	u32 avail;
+	/* Leave room for the 8-byte ALIGN() to avoid OOB write */
+	u32 avail = (run_size + dsize) & ~7u;
+
+	if (!avail)
+		return -ENOSPC;
 
 	/* Make a maximum gap in current record. */
 	memmove(next + dsize, next, tail);
 
-	/* Leave room for the 8-byte ALIGN() to avoid OOB write */
-	avail = (run_size + dsize) & ~7u;
+	/* Pack as much as possible. */
+	err = run_pack(run, svcn, len, Add2Ptr(attr, run_off), avail, &plen);
 
-	if (!avail) {
-		memmove(next, next + dsize, tail);
-		return -ENOSPC;
-	}
+	if (err >= 0 && !plen)
+		err = -ENOSPC;
 
-	/* Pack as much as possible. */
-	err = run_pack(run, svcn, len, Add2Ptr(attr, run_off), avail,
-		       &plen);
 	if (err < 0) {
 		memmove(next, next + dsize, tail);
 		return err;
 	}
 
-	if (!plen) {
-		memmove(next, next + dsize, tail);
-		return -ENOSPC;
-	}
-
 	new_run_size = ALIGN(err, 8);
 
 	memmove(next + new_run_size - run_size, next + dsize, tail);
-- 
2.43.0

