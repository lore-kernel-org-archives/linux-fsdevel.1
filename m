Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618117;
	b=w6l369Q9FjbXSlSDfa6h136e83oorG2119tk6RWoiqFKfVkdpKvI/SDG7g9LQ1n1ZeMY
	 P4K/mHwjgJJWofEszRYoNs+QWoPlZFOH470b/d2mU3/qsa/GZ6KS6/z6Fz6cjxWCJN5Vy
	 08CFIm12sPLwuBfIFJ1aFEYySq/+P+b/2BCFMhtty1KRsEHUhGgvtUyCoVHoKctdOXHnN
	 OS+2uZWbEuOFo809i+0i9eTo1+s8+i4iF7qhomGxhLpVWDqJP9tIVpOUOn2Bx4XnuMhqv
	 rNHRPdBa5Et9dPgKM62MaeO9WAYD50hdfAFXU1hrfkanMmGwsf1YJ0s23sjrqbibG+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618117;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LWFk/nJYmq1L7/sERnbcA0ZKGnVhR9GoMbUC/cJvo64=;
	b=JAEVtO4gFls/Q7nXMF9NLc01zQB4mRhzp8QdRH6xBRihw9wuZZoNfazMHY2mdVXGel/5
	 1p25UeztzpbaZxathdjmyduMixAGQWX4utuMu7f9eym2pJqSvCzstZGObGu8qDHmdG6i0
	 RYV95LIIdlsVWqOg/HSXxiJDjqzWPm4ESp+Gre790WNVCq5Kd9oi5YclHbNmPOEvJPXLl
	 DXNgHTNN7jybGsVDQtTEFYEC2Hlfo5Zg0VrQT0Vl69Y/ehaWCrHOJsH36O5Fs021mDkoA
	 2NSKbf1SMjDx/IKrXbQCflMG+QeSf2aiQj/Z6j5WBqVt5B1usM/jCbScHfXyLXu4seQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A248F606A68C
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 08:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A248F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 32821a5c042811f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:bc6fd160-6e75-4c15-b855-fd6f3505d315,IP:0,U
	RL:0,TC:0,Content:29,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:29
X-CID-META: VersionHash:7db8b62,CLOUDID:65f22c60117bd791c774919a84caf21b,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:4|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 32821a5c042811f29a56ed5b684f684d-20261230
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2091416442; Wed, 30 Dec 2026 16:08:29 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v3 0/5] ntfs: publish the in-memory sizes under size_lock
Date: Wed, 30 Dec 2026 16:08:19 +0800
Message-Id: <20261230080824.95984-1-zenghongling@kylinos.cn>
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

Changes in v3:

- No semantic change.  1/5, 3/5, 4/5 and 5/5 are byte for byte v2.

- Rebased onto the current ntfs-next tip.  2/5 lost the allocated_size
  snapshot in ntfs_non_resident_attr_collapse_range(): the mapping pairs
  update there is no longer guarded by the allocated size, since it is
  now done also when no clusters are left, as it removes the other
  extents of the attribute.  The site is now the size_lock wrap the
  other sites in the patch use.

- 5/5 takes Baolin Liu's Reviewed-by and Tested-by.  The tags of the
  other patches are unchanged.

Changes in v2, for the record:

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
 fs/ntfs/attrib.c | 105 ++++++++++++++++++++++++++++++++++-------
 fs/ntfs/attrib.h |   3 +-
 fs/ntfs/ea.c     |   3 ++
 fs/ntfs/file.c   |  32 ++++++-------
 fs/ntfs/index.c  |   5 ++
 fs/ntfs/inode.c  |   7 ++-
 fs/ntfs/iomap.c  | 118 ++++++++++++++++++++++++++++++++++++-----------
 8 files changed, 217 insertions(+), 69 deletions(-)


base-commit: 13d932dbc21119703cfaaa79a6829880738c23d4
--
2.25.1
