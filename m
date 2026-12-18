Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581080;
	b=DQd5MZqD9q7ljycxH1DLWANKb1YfOm/T5HE/2lWtfku5VO16L6CoMZX/1Di4SnQjoQVg
	 Ksx77CmiZ6UZh0dF8w7ww53sMCmKCkRAtQMpcOgr2QhKPAmyhfFD2iIy8G6rKxb586ePv
	 LojKi5/N99IhPx0IE+Esvzj9aF686Jbx20dW0Y/1k815dy2iCxYf3umSsmu31YHE5Ae+4
	 IVsRxebUn42/G/BrsJDjYNcwc8C+zLRdk0NaBVFExgVv7LbTFh4nxi91QkIMN8FmeNDKz
	 /phggbfSdIO1AkzJhz5FsyPVAIZ/9d9xR8LirpqEmhJrSLZXPwrG+h/zeFCEpimp2OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581080;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j/CctlniM2qdC2kCm59lbBXYlWoCoAGAbCTIpn8VWp0=;
	b=kVVZGA5VD+gkzP3CuQF1qvETtAOpzCfmX/i788EqQFoeWgI9jpLJr6glVOwB1OKmb0O6
	 B7X52xb0vSLPpvGcBUNe3pdlruk7YfmsqdfmCNKzmkRYMmKrLn9C6dBZBGkz/HO9GiwSi
	 IUXwRDjcVj9g1m7066QNKKiTsgIxacsmqMJf4PFHenNJjGTWYpySSLuxrITFHZK4ZJoKZ
	 En8+loYIoaIQIDKZu/2NL/hiCn8UzgkmHgzKMnqabScpRJVYb11uX+tCkYj7d0N71oXEa
	 vvlSYJclzNYepWh3IwXT2c2MkQbu2N0NGnqZytvwjlgS7lx8qaxbyc2gxm8TNBGQC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F44606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 08:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F44606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a7eb9700fab911f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:98a24231-ff65-4440-b891-d0d47385a7db,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:e074bc146a8bfe40b8af1a6b7d752791,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,A
	V:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a7eb9700fab911f19a56ed5b684f684d-20261218
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 232414866; Fri, 18 Dec 2026 16:04:31 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v10 0/6] ntfs: synchronize the in-memory size handling
Date: Fri, 18 Dec 2026 16:04:16 +0800
Message-Id: <20261218080422.2282795-1-zenghongling@kylinos.cn>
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
page cache, with and without fault injection. The rollback also gives up
safely when the drain fails, reproduced by running the device on a
size-limited tmpfs. Compile-tested on x86_64 with W=1.

Changes in v10:

- 1/6: fix the reason given in the locking comment.  It is the writeback
  path that locks a folio before ni->mrec_lock; the resident readers are
  not an example on a path already limited to non-resident attributes.

- 2/6: take the snapshot of initialized_size only when the head-cluster
  condition reads it, so that an aligned write, which is the common case,
  does not take size_lock twice back to back.  Both write paths had the
  same redundant acquisition.

- Link to v6: https://lore.kernel.org/all/20261202054112.1138977-1-zenghongling@kylinos.cn/

Changes in v9:

- 1/6: the page cache drain added in v8 was a no-op: passing -1 as the end
  makes filemap_write_and_wait_range() return at its lend < lstart test, so
  the clusters were still freed with folios active past them.  Pass
  LLONG_MAX, and give up on the rollback when the drain fails, as the
  folios are then still active.  Treat a concurrent write that advanced the
  initialized size as a takeover as well, which keeps its data and avoids
  the -EINVAL that ntfs_attr_set_data_size() returns for a size below the
  initialized one.  And move the i_size updates inside the record lock, as
  i_size_write() needs its caller serialized.

- 6/6: spell out what ntfs_attr_trim_size() expects of its caller, which
  mft record lock it wants held, and that the caller owns the folios
  beyond the new data size.  Make ntfs_attr_set_data_size() static, as
  the helper is its only user now.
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
 fs/ntfs/inode.c  | 154 +++++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs/iomap.c  | 118 +++++++++++++++++++++++++++---------
 8 files changed, 355 insertions(+), 81 deletions(-)


base-commit: 5d353714fb45847a841faf7b95bc21eec347249f
-- 
2.25.1

