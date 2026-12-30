Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614888;
	b=4GTU+MOjRb4REeQ59GGXy8tKGVLkuzzefe/DQxPeyVCDZLW5+JzAnvSiyqfnaKhNFwie
	 +eVZJsuxq2TTc2HIPPrVc1qn4dUArLsMjynaV+RxFHRgGidrj8aWR37yKbyl55xbVUId8
	 edW5h40aiuxblSdHwldYCxiD/8WCKUIJYGaBjx6h6JlvikFAsxCgeNWrCPyHrWICdZCg1
	 7LCyYNiUS8HLI2dW07+zqWWjrJArE0EnTDx2uL8dbEoRcemHcDkONfLYh5FIj7vG/Oqve
	 84F4VPItSgOVTpPo17QjvQqoVBHiQmkY0NeIXqd4F94RjnQN/x1NQtIUQiOmK11RZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614888;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0NJugPK/EHp4WZ3M8tSvkra2lZDdcHpTL5tX0JsSHwI=;
	b=zqcLmibat9190hpotgUfyE/VdaQnZgyM/NegLnpgSIVCJ86p4E5xm8lOLQ12ASrA0jlv
	 lLefFjt/v+n8+Ln7XFpVHbILb/7kk2dYShhtShNiEk6TkEybEERADd/W3gCmvl48QF1IV
	 ZXl5ffIwx7sUvfGH9lF5d1q8k2K05RAy+Rb2Vcsi4aH90VEwLXNfHCH3r4auPg4+zpfqs
	 ieB/UD7NOvE/abj/amOm1LyRz84ZyocVm9makUWdm3LsNLsETPUndkGUsDpgVtwZC4ROF
	 04yyB1XQE3zpPnJgGn592b2P5JFoNhCpZJxK7hjoEAxVGk8Sv4gHUF8QATQyyUsKbgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776D5606A682
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 07:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776D5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: ab25f3aa042011f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c5720490-2ab4-429e-8439-696126ecf315,IP:0,U
	RL:0,TC:0,Content:23,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:23
X-CID-META: VersionHash:7db8b62,CLOUDID:98de84e92d8c3d0f5c8c82013cbd9e50,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:4|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ab25f3aa042011f29a56ed5b684f684d-20261230
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 174277802; Wed, 30 Dec 2026 15:14:35 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v4 0/3] ntfs: refresh stale mappings after a runlist change
Date: Wed, 30 Dec 2026 15:14:27 +0800
Message-Id: <20261230071430.3255566-1-zenghongling@kylinos.cn>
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

The first patch drops a dead runlist store in the error path of
__ntfs_attr_make_non_resident().  The second routes the replacement of a
runlist array through a helper.  The third adds a change counter to the
runlist and lets the writeback path notice that its cached mapping
predates a change.

Changes in v4:
- The locking prep became a removal.  Every error path reaches the
  store with the attribute still resident and the array never
  installed, so writing NULL there is dead code.  Wrapping it in the
  runlist lock, as v3 did, took a lock on every failed conversion and
  bumped the counter of the third patch where nothing changed.

Changes in v3:
- Rebased onto the current ntfs-next tip.  A collapse now keeps the
  runlist lock across ntfs_attr_make_resident() on its own and removes
  the other extents when it frees all clusters, so nothing is left of
  the locking prep but the dead store above.
- The writeback patch no longer treats ntfs_attr_map_cluster() as a
  decode.  That site installs clusters which were just allocated, and a
  writeback pass holding a cached hole mapping over them would end
  their folios without a bio.  It keeps the plain install, where the
  counter bumps, and only the two decoding sites leave it alone.
- The helper comment names the init and clear sites as the callers
  which need no lock.

Measured on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs:
truncate, whole-file collapse and a concurrent load of mmap readers ran
with no lockdep report, and a lockdep assertion at the head of
ntfs_attr_make_resident() stayed silent, which it cannot if an array is
replaced without the lock.
All three patches build on their own on the current ntfs-next tip and
were compile-tested on x86_64 and um with W=1.

Hongling Zeng (3):
  ntfs: drop the dead runlist store in the make_non_resident error path
  ntfs: install runlist arrays through a helper
  ntfs: don't reuse a cached writeback mapping after a runlist change

 fs/ntfs/attrib.c   | 27 +++++++++++++--------------
 fs/ntfs/attrlist.c |  4 ++--
 fs/ntfs/compress.c |  2 +-
 fs/ntfs/file.c     |  2 +-
 fs/ntfs/inode.c    |  4 ++--
 fs/ntfs/iomap.c    | 10 ++++++++--
 fs/ntfs/mft.c      |  7 +++++--
 fs/ntfs/runlist.c  | 32 +++++++++++++++++++++++++++++---
 fs/ntfs/runlist.h  | 16 ++++++++++++++++
 9 files changed, 77 insertions(+), 27 deletions(-)

base-commit: 13d932dbc21119703cfaaa79a6829880738c23d4
--
2.25.1
