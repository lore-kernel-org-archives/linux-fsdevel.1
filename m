Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020047;
	b=SQA+NscBZJxPjX/DRNGt3xiIZ3zTkNwoPeaWl8k42fb25uxpjq79WzZFnx+IeJo2Y09z
	 i6qJ9o8AzBgH9mNASOHMkmpgvnIar1NKTBmLsUCUbUtL4KbQgrMFlRatVTLwg8xXYK0E7
	 gX1NOYP8z0/1xjuvE+XhUI5UW+FZN1gFQWpkV86SpTmMvpDdKuzIjxxqWDJjOeAOl1hkd
	 aqCo7OK79JVd74k8EMhlSJffkBv+PVa7wcHxqBgZ5hkNGqgYQBRlLM1mt9v7Crn4at1r5
	 EZKEOoHam3th3ktYe1pSghTYQE6hPdUpkLYu4QybN2efSU5Q3gIxOItlh2eudMS8DZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020047;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YEoRcL7UO/nuAheq4qMOGElrME2kPc48Myo9bEe/eGU=;
	b=aDogVqWQO3NofQOl/2KvJw9KCV7lHI5ikBm/HHDGUeqx58uyaOdACb3968i8SZJbkno5
	 UAUmOqXFh8Jcm7d2iEhYNxa4dQ/UwHzehwAjGm8O87rybMSUUcPx+D6vdQNZHbzINBwag
	 Kiv1SLLglaGuoEttfdab7Mc0F54s124CzxSsRj1rRYaZgJ9eNl7mSRNr1kBGzswbX6rKj
	 5V20hurO8axyCjZYzJCXFHeyul9ezp3vSAUpJJaTl4TiPYQK0BTwe4eHty0aPi8ZJQojW
	 GjoEmq4gubniDsQ1MoraM+t2ZXxrH74Rv+RSD5FQMih0n3QSYUVpybs5MNxATxt9gXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E736D606A33A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 10:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E736D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b4650c44feb711f19a56ed5b684f684d-20261223
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f4af4197-8bc2-4eda-9aee-10893a640d66,IP:0,U
	RL:0,TC:0,Content:33,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:33
X-CID-META: VersionHash:7db8b62,CLOUDID:eab801e640a8f10ccfe738c086da1d54,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:4|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b4650c44feb711f19a56ed5b684f684d-20261223
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 844744783; Wed, 23 Dec 2026 18:00:38 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v2 0/5] ntfs: publish the in-memory sizes under size_lock
Date: Wed, 23 Dec 2026 18:00:29 +0800
Message-Id: <20261223100034.2087236-1-zenghongling@kylinos.cn>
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

The in-memory size fields of an ntfs inode - data_size,
initialized_size, allocated_size and the compressed size - are meant to
be protected by size_lock, but the iomap readers and the runtime writers
reach them without the lock in several paths, and the mmap write fault
path extends initialized_size without the MFT record lock every other
caller of ntfs_attr_set_initialized_size() holds.

This is the protocol work from the previous six-patch series. Patches 1,
3 and 4 are byte for byte what was reviewed there, so their tags carry
over. Patch 2 now also locks the update of the initialized size in
ntfs_enlarge_attribute(), which was dropped when the series was split.
Patch 5 extracts the size trim ntfs_write_rollback() performs and states
what its caller must hold and must not hold. The rollback of an
attribute left extended by a failed lookup will be posted as a series of
its own on top of this one.

Tested on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs: no
lockdep or BUG reports, and no data lost on re-read after dropping the
page cache. Compile-tested on x86_64 and um with W=1.

Changes in v2:

- 2/5: lock the update of the initialized size in
  ntfs_enlarge_attribute() again; it was dropped with the rollback
  hunks when this series was split off. Add the Fixes tags and Cc
  stable. (Baolin Liu)

- 5/5: state what the caller of ntfs_attr_trim_size() must hold and must
  not hold.

- The first posting of this series was labelled v15, after the series it
  was split from.

Hongling Zeng (5):
  ntfs: read initialized_size under size_lock in the iomap paths
  ntfs: update the in-memory sizes under the size lock
  ntfs: serialize the mmap write fault initialized size update
  ntfs: read initialized_size under size_lock in the mmap prepare path
  ntfs: factor the size trim out of ntfs_write_rollback()

 fs/ntfs/aops.c   |  13 ++++--
 fs/ntfs/attrib.c | 109 +++++++++++++++++++++++++++++++++++--------
 fs/ntfs/attrib.h |   3 +-
 fs/ntfs/ea.c     |   3 ++
 fs/ntfs/file.c   |  32 ++++++-------
 fs/ntfs/index.c  |   5 ++
 fs/ntfs/inode.c  |   7 ++-
 fs/ntfs/iomap.c  | 118 ++++++++++++++++++++++++++++++++++++-----------
 8 files changed, 220 insertions(+), 70 deletions(-)


base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244
-- 
2.25.1

