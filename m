Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020101;
	b=dS63SzMjXBSCaLGiPDVy0HSdgUK+6T0gon51TLFlAwznYtQeYeQEohr1jBbIUHXMR4Y2
	 yKfsFdrB7wAdbxxGBYCjiwcXTOi78OY7j8M4l/Hur2mQfU5lMSezLL9ZGPoDE6RqB1fHw
	 +ZquWqwcW9EzAa1o3iDuk025vxt4iY+P2lzpAbyNh/ABA9AbGDjoKSGLQPjQBMbHAgUh6
	 dN9fgpsHN+iP190mmw8LwWkF9HfY1x3ZWy9fu5YLKP2wSJdQw1C2BxTJj8TWrsV2AMxIT
	 DLsWIZTVuievtdBzHq8WMRioIy8KLfwPmHxX6H5rxT3RPpcFHxAmvaFTJLePSQy9Yog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020101;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M6rAoeAz6u6OvPauFXNG/4f3gtgbPoSrXnDI+MP0RiQ=;
	b=v/mkk9bGe8hO5xZycYpYpQo734wgOn3EC6SeTatDkzKZoJEekKfFPnbwP1GVHBz0e5aj
	 mXMNdqC6e07le4CWUgKKwgld2Xtc4/1CMsz/f8Lgh895jlZ0RwTnEeMMfkuZbURodQwAs
	 W5eo8f8NZrB1FPK2yyaSafkSPluLwDxUCozqlWQ5ZtVP1wqXFn4jS6L5cCoFVRTlGagSA
	 XlGEukadeu1baESeyiP+wTePr27qUf5RObCdBBsowRcbUUYC2L+iCzOO6WuBcnpOB8nM8
	 NCZppOLs3yOZlhcCpkzChquHj8dZfqwAHrV+MV7N4y/x60S2CVoOKbXfUkLNcaaidIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CEF606A689
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 10:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CEF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: d4a2d6d0feb711f19a56ed5b684f684d-20261223
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:94581c5f-5a7a-44a6-81a4-9e5a1412dbf3,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:62e755598dee6ab4c2b5fa0cbd1ca789,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d4a2d6d0feb711f19a56ed5b684f684d-20261223
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 505396042; Wed, 23 Dec 2026 18:01:32 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH 0/2] ntfs: refresh stale mappings across releases
Date: Wed, 23 Dec 2026 18:01:24 +0800
Message-Id: <20261223100126.2087574-1-zenghongling@kylinos.cn>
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

ntfs_writeback_range() maps a range once and keeps using that mapping
for the folios inside it, and ntfs_read_metadata_folio() accepts a folio
as uptodate after a read mapped before a cluster release. Neither checks
whether the clusters behind the mapping are still the attribute's own,
so a release that runs while a pass is in flight can leave data being
written to, or cached from, clusters the volume has already handed out.

1/2 counts cluster releases on the volume and keeps that count with the
cached mapping, so that writeback remaps instead of reusing a stale one.
2/2 uses the same count so that a metadata read which crossed a release
is retried rather than left in the cache. The writeback side keeps the
count in iomap->validity_cookie, which iomap reserves for this, and
neither patch adds a lock.

Measured on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs: 60s
of concurrent xattr, write and fallocate load released clusters 7551
times, remapped 1868 writeback ranges that a release had invalidated,
and retried 3073 metadata reads that crossed a release, none of them
reaching the retry bound. No data was lost on re-read after dropping the
page cache and there were no lockdep or BUG reports. Each patch applies
and builds on its own on the current ntfs-next tip, and both were
compile-tested on x86_64 and um with W=1.

These two stand on their own. A third change, rolling back an attribute
left extended by a failed lookup, builds on 5/5 of the size_lock series,
so it goes out once that series is merged.

Hongling Zeng (2):
  ntfs: don't reuse a cached writeback mapping across releases
  ntfs: retry a metadata folio read that crossed a release

 fs/ntfs/aops.c     | 14 ++++++++++++++
 fs/ntfs/iomap.c    |  7 ++++++-
 fs/ntfs/lcnalloc.c |  4 ++++
 fs/ntfs/mft.c      |  1 +
 fs/ntfs/volume.h   |  3 +++
 5 files changed, 28 insertions(+), 1 deletion(-)


base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244
-- 
2.25.1

