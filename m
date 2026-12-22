Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797919520;
	b=TTdd9Oo4O1iYZgxh23grgGIUSckFQVXF1u412HKJudw2iX//EQz2qKpAdzBOdeAjz8h1
	 PxsO5LSdyHy5NZVrxB6Yg9ShgAG66OcI7oLWLBFZFlqqJduFMPIRRDCCJ/4WiUvsGbVL7
	 Uk9IHWcuIKzc3GR0kUjtzxk0J8DjrIBFjnq3HM9CTZbDqr9jjtIWhnXH/nfJ1GDfgABLk
	 jAzzwPfHe/ssIybnj1Em3MHTGY553fgDEXA4ZnJg1PoDKZz2w+xrQNY/RmKX5zs6sbyhV
	 4ySgQnqtbB9kv0DS49/Ao6A7Lahw1Sc1Ihm4U88Ccj94S4cf44yIaNgYE3hFFxZXj5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797919520;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GWSAWf5+wBwwQs1Nq5ivMxey0pRU4n8i04u93YIyg+U=;
	b=ncIxYOPAfZg9GQZWjUZuToxqrOpUb7TmuAkClapC6IuqdoOXsoG+qLGr5BPNWyYMZUJk
	 xdv04ZaRNinVpkiyUpN9nm8p74Kvp6LKqkMzDO4t4WXDBJZQ0FO2bVlavITCnksP55Fa1
	 uV8l8FdcJVBzmjqgBfylrSbXCjTqIP7zRV9S0c88P7pOhSdPaAqt++ExX8vkDPEU0ubY6
	 0T8B4HJ4O29MQzj0RQ+r9VMgNIN3FXnmv7frdjk3vq0PqOmuLi87++TJa5t6A6447uomA
	 +XcTWyWXGNb8MeH/1nDRxyW+P4IDBOKiYzDLgjrZoyviBDaI48DkdA/Q1xpjyYSMD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827DD606A334
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 06:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827DD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a4849262fdcd11f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:2eb75eaf-b1cd-4f81-bc48-e0658eec5ab3,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:db978aeb6d82f0504a6fee7b18999934,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a4849262fdcd11f19a56ed5b684f684d-20261222
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1946765214; Tue, 22 Dec 2026 14:05:09 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v13 0/6] ntfs: synchronize the in-memory size handling
Date: Tue, 22 Dec 2026 14:04:58 +0800
Message-Id: <20261222060504.1385651-1-zenghongling@kylinos.cn>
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
be protected by size_lock, but the iomap readers and the runtime
writers reach them without the lock in several paths, and the mmap
write fault path extends initialized_size without the MFT record lock
every other caller of ntfs_attr_set_initialized_size() holds.

The first patch fixes a bug found while auditing those paths: a failed
write leaves the attribute extended. The next four close the races: the
iomap paths take a coherent snapshot of initialized_size, the writers
publish the sizes under size_lock, the fault path is serialized with the
MFT record lock, and the mmap prepare path reads initialized_size under
the size lock. The last patch extracts the size trim that the two
write-path rollbacks share, without changing behaviour.

This series is based on ntfs-next.

Tested on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs: no
lockdep or BUG reports, and no data lost on re-read after dropping the
page cache, with and without fault injection. The rollback was also
driven with the attribute lookup failed on purpose, and gives up on the
trim when the page cache of the attribute is still busy. Compile-tested
on x86_64 and um with W=1.

Changes in v13:

- 1/6: drop the page cache at or past the size to keep before freeing the
  clusters, so a folio filled before the shrink is not read back once its
  clusters have been handed to someone else, and let i_size follow
  data_size when the rollback gives up on a named stream.

Changes in v12:

- 1/6: gate the trim on the page cache.  Writeback maps a range under
  mrec_lock but submits the bio after releasing it, so a cluster the trim
  frees can be under I/O when the drain returns.  Take the record lock
  first, and skip the trim when filemap_range_has_writeback() finds a
  dirty, locked or writeback folio at or past the size to keep.  Shorten
  the comment to match.  (sashiko)

- 2/6: init the two initialized_size snapshots to zero.  Both are
  assigned on every path that reads them, but gcc cannot see it through
  container_of() and warns under W=2.  (sashiko)

- 3/6 to 6/6: no change, patch-id verified against v11.

Changes in v11:

- 1/6: no code change.  Correct the locking rationale: the rollback is
  entered with the attribute inode's mrec_lock released, and callers such
  as ntfs_setxattr() do hold the base inode's record lock across the
  write, which writeback of an internal attribute does not take, while
  the resident read and write paths, which do take it with a folio
  locked, cannot be on this attribute while it stays non-resident under
  that lock.

- 3/6: ntfs_enlarge_attribute() dropped the second read of
  initialized_size and the test on it.  The grow in between moves
  allocated_size and data_size only, and the record lock the caller
  holds across the call excludes the other writers, so the test could
  not have been false.  (Baolin Liu)

- Rebased onto the current ntfs-next tip, three commits in, one of them
  rewriting the synchronous attribute write next to the code added here.
  No other change.

Changes in v10:

- 1/6: fix the reason given in the locking comment.  It is the writeback
  path that locks a folio before ni->mrec_lock; the resident readers are
  not an example on a path already limited to non-resident attributes.

- 2/6: take the snapshot of initialized_size only when the head-cluster
  condition reads it, so that an aligned write, which is the common case,
  does not take size_lock twice back to back.  Both write paths had the
  same redundant acquisition.


Hongling Zeng (6):
  ntfs: roll back the size update when the attribute lookup fails
  ntfs: read initialized_size under size_lock in the iomap paths
  ntfs: update the in-memory sizes under the size lock
  ntfs: serialize the mmap write fault initialized size update
  ntfs: read initialized_size under size_lock in the mmap prepare path
  ntfs: share the size trim between the write path rollbacks

 fs/ntfs/aops.c   |  13 +++-
 fs/ntfs/attrib.c | 108 +++++++++++++++++++++++++++------
 fs/ntfs/attrib.h |   3 +-
 fs/ntfs/ea.c     |   3 +
 fs/ntfs/file.c   |  32 +++++-----
 fs/ntfs/index.c  |   5 ++
 fs/ntfs/inode.c  | 154 +++++++++++++++++++++++++++++++++++++++++------
 fs/ntfs/iomap.c  | 118 +++++++++++++++++++++++++++---------
 8 files changed, 351 insertions(+), 85 deletions(-)


base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
-- 
2.25.1

