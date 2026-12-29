Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526805;
	b=H7mPJ7MPzw22A+ha0b8Q+zCWTcJyHzC1qOOvDpzCO/PONc+M5N8lEz9Hgov4ahMv2wNp
	 lQrYFLWSQDw2bsNvW+CDr8b5p67pKDSIsGvgwQmG+LV/HJVPQZgTmbP7+yNUjrU117Jmn
	 2GXbUrConZa/6y/g52SEryXh7b4eWxeubD4+honAwPDxOSJaIE/KJopkAgci5h0rJPgQs
	 OMhm3M7q4Ai+u1ofDf5JSG0gLsj9G4trww6mL46wUsYcOBYHFHvXNvCY2NrWPR4iH0bYb
	 cpd1DflgqOQ1w0owVX4403jLqosa+bhXz4sNzi+2y1Q0n9+D1sh0YgfnsozAgBfhVCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526805;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pXq5aC3/8zK761RrBd0iGuwszMCjlZg4I1Eyro2NkzY=;
	b=q3CAmFmFRnNMmjxU+zWrN8BxVYVbigsUsAVoBGf19Pnv7ZzB77Tja0Vig9KVALB1AH1Z
	 3fuO8gKwy879hqO0dlAYZj2m3ku+86cI/TqsO/oB20F1i5ANSqRKN7WbUafQ2+329h5Jz
	 RqFpBYHGS/2Iuzdbefj4Pkhd5lnjdUhF9oij3CyqwEFMC8D3Fd6Bklba6edL9zcULzVJ0
	 vgzYdsoSHG/fyovAVjRm4BsKTZKg6BaExnQgBMIxlGaMfa0rHaI7bPK0AdNARFwGz4pOl
	 3EOwt1kTbDcDoJewzCWli/0K88a1F25/l8IsydAY+G5MiMJt9a9ibKc6M/1RV4gHfAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E61F606A330
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 06:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E61F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 932aa822035311f29a56ed5b684f684d-20261229
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5aafc30c-4e9e-45d8-8f1c-ea45cd159211,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:2ffbf2a13129c390b86c76be4ca595e2,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 932aa822035311f29a56ed5b684f684d-20261229
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 106953881; Tue, 29 Dec 2026 14:46:28 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v3 0/3] ntfs: refresh stale mappings after a runlist change
Date: Tue, 29 Dec 2026 14:46:17 +0800
Message-Id: <20261229064620.1342428-1-zenghongling@kylinos.cn>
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

The first patch takes the runlist lock at the last place which stores a
new runlist array without holding it: the error path of
__ntfs_attr_make_non_resident() stores NULL after its lock section is
over.

The second patch only routes the replacement of a runlist array through
a helper.  The third adds a change counter to the runlist and lets the
writeback path notice that its cached mapping predates a change.

Changes since the previous posting:
- Rebased onto the current ntfs-next tip.  A collapse now keeps the
  runlist lock across ntfs_attr_make_resident() on its own and removes
  the other extents when it frees all clusters, so the locking prep is
  down to the error path of __ntfs_attr_make_non_resident(), which is
  the one replacement still left outside the lock.
- The writeback patch no longer treats ntfs_attr_map_cluster() as a
  decode.  That site installs clusters which were just allocated, and a
  writeback pass holding a cached hole mapping over them would end
  their folios without a bio.  It keeps the plain install, where the
  counter bumps, and only the two decoding sites leave it alone.
- The helper comment names the init and clear sites as the callers
  which need no lock.

Changes since v1, for the record: the metadata read patch was dropped,
as readahead serves those readers on the lockless path and a re-read of
a cleared folio submits no bio; and the writeback patch counts runlist
changes instead of cluster releases, because truncation, expansion and
repack go stale a cached mapping without releasing a cluster.

Measured on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs:
truncate, whole-file collapse and a concurrent load of mmap readers ran
with no lockdep report, and a lockdep assertion at the head of
ntfs_attr_make_resident() stayed silent, which it cannot if an array is
replaced without the lock.
All three patches build on their own on the current ntfs-next tip and
were compile-tested on x86_64 and um with W=1.

Hongling Zeng (3):
  ntfs: take the runlist lock in the make_non_resident error path
  ntfs: install runlist arrays through a helper
  ntfs: don't reuse a cached writeback mapping after a runlist change

 fs/ntfs/attrib.c   | 30 ++++++++++++++++--------------
 fs/ntfs/attrlist.c |  4 ++--
 fs/ntfs/compress.c |  2 +-
 fs/ntfs/file.c     |  2 +-
 fs/ntfs/inode.c    |  4 ++--
 fs/ntfs/iomap.c    | 10 ++++++++--
 fs/ntfs/mft.c      |  7 +++++--
 fs/ntfs/runlist.c  | 32 +++++++++++++++++++++++++++++---
 fs/ntfs/runlist.h  | 16 ++++++++++++++++
 9 files changed, 80 insertions(+), 27 deletions(-)

base-commit: 2e776dbff0f60554ee49924e7b1937578d0b31a9
--
2.25.1
