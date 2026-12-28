Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439867;
	b=J8qAJLPWDE6YI6oaqT+v89hzli9Z+A1FaWqWcf9HcUBs/iHwCurGVYqTFgLgMegHF+jF
	 5YIulu4EjaQCie+SPTdQiliHJa551OrvSQBakz9wdD3ZsXAMRS5UqDtEIaWcDrDWZppir
	 AXqSHPsIVecfosXsdnX65JGxhPOnIZE81/YnKvrD3P+m0NoAnW+XA/taixdK9/B1z3OJi
	 2dqKXy/S6upVNMKm7Au2WllqpClKaXnIzBRJJLtWYiNs06foVL83RwFdOegbr7rwGdCCh
	 YC9BWvUMhXDseqllBz6ydE5siUpsMSxN5P626C6QPPtgSuHdiwRLE2RJfrXRnzOhzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439867;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xWWiGDmBYBztSeR7GiDG6TvVG4mZej6tWPcXuTLD6vg=;
	b=1r5kmH/hi7cbC6KSkut39o6jOT1jYsWBA/YEyWaWS4+JJDPgcDvquKi/Ja8QGyw6JAzS
	 iPu0KAoBxhCqIFmyjljlfSG8AniQH3D+OuHg0vnEqnV5V0GOqjs32EHBfedkTi4SdIfxV
	 2N/ul+g8CGMiYBLQRayEUlyViboYr6yeUsTplc/R24KleQqSymvPs3+/D/+KdNSblK4Ur
	 9MsU6qtsyftnonXhCq3plUDUKdI6Qsa94MHze7pmYhEQRjkh4JfNf0tApQ1tPoqek6OPH
	 vh7y5eOBze0nR0gKnTGWXE5kPBI8X1VTUrAZ6m95TpMICxAgKRsA/fNtqrZrWKe4eIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E19606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 06:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 28f0fcd8028911f29a56ed5b684f684d-20261228
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1c1a95ad-7059-4607-a7f9-0d15097af792,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:2a1cafd3b2f1d89a57bd277254dd0bc2,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 28f0fcd8028911f29a56ed5b684f684d-20261228
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1016194582; Mon, 28 Dec 2026 14:37:32 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v2 0/2] ntfs: refresh stale mappings after a runlist change
Date: Mon, 28 Dec 2026 14:37:26 +0800
Message-Id: <20261228063728.482560-1-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

The first patch only routes the replacement of a runlist array through a
helper.  The second adds a change counter to the runlist and lets the
writeback path notice that its cached mapping predates a change.

Changes since the previous posting:
- The metadata read patch is dropped.  Readahead fills the folios that
  the index and $MFT reads ask for and ntfs_readahead() does not look at
  any counter, so those readers took the folio on the lockless path and
  never reached the check.  Clearing the folio and reading it again, the
  first repair I tried, fails as well: iomap tracks uptodate per block in
  folio->private, so the second read submits no bio and the read fails.
  A load of concurrent xattr, write and fallocate crossed a release 4381
  times and all 4381 reads failed that way, where the same load without
  that patch reported no errors and no warnings.
- The writeback patch counts runlist changes instead of cluster releases.
  A cached mapping also goes stale when a runlist is truncated, expanded
  or repacked without a cluster being released, which a release counter
  cannot see.  The counter is per runlist, so a change of one attribute
  no longer disturbs the writeback of another, it is read in the same
  lock section as the mapping, and it stays alone where more of the
  on-disk mapping is only decoded.

Measured on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs, on
the load above: the counter forced 656 remaps where a cached mapping
would have been reused, out of 87818 mapping lookups, and each of the 656
had folios dirty or under writeback beyond the cached offset.  No data
was lost on re-read after dropping the page cache.  The only reports were
four maple_tree RCU notices from the mm side with no ntfs frame in the
backtrace.  Both patches build on their own on the current ntfs-next tip
and were compile-tested on x86_64 and um with W=1.

The patch that rolls back an attribute left extended by a failed lookup,
posted as 1/6 of the size_lock series, builds on 5/5 of that series and
goes out once it is merged.

Hongling Zeng (2):
  ntfs: install runlist arrays through a helper
  ntfs: don't reuse a cached writeback mapping after a runlist change

 fs/ntfs/attrib.c   | 28 ++++++++++++++--------------
 fs/ntfs/attrlist.c |  4 ++--
 fs/ntfs/compress.c |  2 +-
 fs/ntfs/file.c     |  2 +-
 fs/ntfs/inode.c    |  4 ++--
 fs/ntfs/iomap.c    | 10 ++++++++--
 fs/ntfs/mft.c      |  7 +++++--
 fs/ntfs/runlist.c  | 32 +++++++++++++++++++++++++++++---
 fs/ntfs/runlist.h  | 16 ++++++++++++++++
 9 files changed, 78 insertions(+), 27 deletions(-)


base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244
-- 
2.25.1

