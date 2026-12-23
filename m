Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007475;
	b=mYlJOu0IoRobhCNW48Ak0bGlYdazjVcFi5wRCNZu2THINRS/SAHwhrcdJlNh9FJr0Vdj
	 lcAY2Q9S/tFajgJmLEAWMf837KHc89jWSTU2rR6Gof6emrcw+5BKg7Ns2CMa9VYcrhJxO
	 cs1OKaknU6YnwnHe5ALcgca3Zc1W6lGbkH60ScElIWjmWNxKkbMm47ZFmtHg7Zma3gXk+
	 NFvrQHFFozFyxkPIkiiuV92ScvLVphs8jL0GgIMs8bhv28LA0EeuQTSnNofgHFVAm1T8X
	 88u+TxI1JMkEJX7S4WMGWLLvh46Hce1cIr8xd8RbF6dhCnBBB5WxGhTkSUOIj1jNUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007475;
	h=DMARC-Filter:X-UUID:X-CID-CACHE:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BM/wELZ/M1nkdSVCYfp1Vrax9fmNTp5nIONNd1xTwro=;
	b=0pBkwZK9FT5QFgL6xCgQoatSM2XrVNj66hZ42C3UDXrOHJD+tSYfzSzwFS0KE0VLGxle
	 wlZIipjHJjOu9yXWhaWmIBHacmKe+0BEU08kCDfV9zuSvyNbmXSasWdelYiQgjxxlfvyL
	 ywqD6FDXFrEglvg6qsZYupwQClW10pgICc7FxrdDGa3T/GZMT3aKdyUYzgEK8ypHFatCe
	 Bc3hucJbDiNFwXUZlSSbIpX6HnuwDsEMelcTQ+pxs9/u8hupr6x4A+913EasgwUcrDCMg
	 A9nuui0GQS2v2146rtZ48a7db8mjOYhISPF2jgU1kcOAw+KlHvKhLvu/aoeo0dU6bzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73987606A334
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 06:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73987606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 706f87acfe9a11f19a56ed5b684f684d-20261223
X-CID-CACHE: Type:Local,Time:202612231421+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:586f1ae0-15a3-4bbc-832a-b435fa4363f8,IP:0,U
	RL:0,TC:0,Content:38,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:38
X-CID-META: VersionHash:7db8b62,CLOUDID:44e96fa5ad1afa6fd37b06b208be2034,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:4|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 706f87acfe9a11f19a56ed5b684f684d-20261223
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 792643444; Wed, 23 Dec 2026 14:31:08 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH 0/5] ntfs: publish the in-memory sizes under size_lock
Date: Wed, 23 Dec 2026 14:30:59 +0800
Message-Id: <20261223063104.1954641-1-zenghongling@kylinos.cn>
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

The in-memory size fields of an ntfs inode - data_size, initialized_size,
allocated_size and the compressed size - are meant to be protected by
size_lock, but the iomap readers and the runtime writers reach them without
the lock in several paths, and the mmap write fault path extends
initialized_size without the MFT record lock every other caller of
ntfs_attr_set_initialized_size() holds.

This is that protocol work, split out of the previous series, "ntfs:
synchronize the in-memory size handling".  The patch that rolled back an
attribute left extended by a failed write, which was 1/6 there, is not
included: it needs work on the attribute page cache and on the extent a
writeback pass caches across folios, and keeping four reviewed patches
waiting on it gained nothing.  It will be posted as a series of its own on
top of this one.

Patches 1, 3 and 4 are byte for byte what was reviewed before, so their
Reviewed-by tags carry over.  Patch 2 drops the hunks inside
ntfs_enlarge_attribute(), which belonged to that rollback; removing them
only shrinks what that patch does, but say the word if you would rather
look at it again.  Patch 5 extracts the size trim ntfs_write_rollback()
performs and states what its caller must hold and have already dropped,
without changing behaviour.

Tested on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs: no
lockdep or BUG reports, and no data lost on re-read after dropping the page
cache.  Compile-tested on x86_64 and um with W=1.

Hongling Zeng (5):
  ntfs: read initialized_size under size_lock in the iomap paths
  ntfs: update the in-memory sizes under the size lock
  ntfs: serialize the mmap write fault initialized size update
  ntfs: read initialized_size under size_lock in the mmap prepare path
  ntfs: factor the size trim out of ntfs_write_rollback()

 fs/ntfs/aops.c   |  13 ++++--
 fs/ntfs/attrib.c | 108 +++++++++++++++++++++++++++++++++++--------
 fs/ntfs/attrib.h |   3 +-
 fs/ntfs/ea.c     |   3 ++
 fs/ntfs/file.c   |  32 ++++++-------
 fs/ntfs/index.c  |   5 ++
 fs/ntfs/iomap.c  | 118 ++++++++++++++++++++++++++++++++++++-----------
 7 files changed, 214 insertions(+), 68 deletions(-)


base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244
-- 
2.25.1

