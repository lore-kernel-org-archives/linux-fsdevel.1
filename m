Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577034;
	b=rE+NoAiup0bbOVQ4lH6B+x+k4OijFo4+ekqFAdYghhLCCNHcFTIkFcDcwI24tRIKvExB
	 ULtJw5vtr4HIc3YNVIedPusLB3f4OkZapqJV99ZqtmY3AU3rK1IQOveFZlwYaav8wwHWD
	 DgLmKZSoAJR6yZg8DK0c1TD8/fpAQlMb84cNrsOL9rl4wzwVjbpz+iptDeCgkkqjqtzaY
	 /7sSWAk2EiIXyqcJriJ8B6U9LQGHCXyLA6SOPWB3V2ITXjlA11LULpEFoTdhC5rXnlQ7Z
	 nO1R4y8PHf1m1dQz3nXkLnLjs4zMtayrtxv1PqgErnQ1ifN4iEei4qL3HVPl58j9tpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577034;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/wOQXU4hjvtJ0DRDFyvZvOzIpSQBV/twALOdjLGalBo=;
	b=e6vJ0gq/TyMczxW0BjVwgahVyrHyJK53EvVC631JXCdywWZxxqkeJ8MpfaOYvvyQHxPa
	 TI+6t8Cv5vwHNUOJVDbexExOfossveZDfId9YwtaggoYpI2kVtpsfmoLVS8LWzN8m3sUW
	 rQ4ytoptIQeTJet6i6WxWUUTTC2wGyO+uCv84eFMgbgKtc5esYm1pFkPPb/DRRQDAeUHq
	 IXWSeEq/pBfiQLMAGVh+CJlfzjneQ+x2lqDtbEeSOCV4ZUwQKgKIGrWOqTk16TZ59Tksg
	 JUZ/jErZp5XoM+gp+RyiHEoLWf4v3oCOMkXnFXsQYGIQo7JTSfZVmDrbWP2rch7a1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF95606A32F
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 06:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF95606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3c23357cfab011f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:2a17486c-ce45-489b-9bce-a0803fb0589c,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:75f275dd9b50c2c91989d634b5ea3e31,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3c23357cfab011f19a56ed5b684f684d-20261218
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1375500640; Fri, 18 Dec 2026 14:57:05 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v9 0/6] ntfs: synchronize the in-memory size handling
Date: Fri, 18 Dec 2026 14:56:49 +0800
Message-Id: <20261218065655.2253323-1-zenghongling@kylinos.cn>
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

Changes in v8:

- Drop the patch that marked the base record dirty on a resident write:
  ntfs_map_resident_data_for_write() already marks the record the data is
  copied into, and ntfs_write_inode() marks the record whose standard
  information it syncs itself.

- 1/6: drain the page cache past the size to keep before freeing the
  clusters, since an internal attribute can hold a dirty or
  under-writeback folio there and __ntfs_attr_truncate_vfs() does not
  touch the page cache.

- 2/6: retake the snapshot of initialized_size for the tail-cluster
  decision, which follows a blocking zeroing; read the field once per bio
  rather than once per folio in the completion; and cite the commit that
  added ntfs_iomap_read_end_io().

- 3/6: move the size update in ntfs_non_resident_attr_shrink() into the
  lock where it now runs before the clusters are freed, retarget the
  insert-range window to ntfs_rl_insert_hole(), and update the allocated
  and compressed sizes in one critical section.

- 4/6: check the snapshot before taking mrec_lock, so that a fault
  already covered by the initialized size takes no record lock; the
  decision to update is still made under it.

- Rebase onto ntfs-next, which rewrote the resident write path, the
  insert-range path and the size update in
  ntfs_non_resident_attr_shrink().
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
 fs/ntfs/iomap.c  | 106 ++++++++++++++++++++++++--------
 8 files changed, 345 insertions(+), 79 deletions(-)


base-commit: 5d353714fb45847a841faf7b95bc21eec347249f
-- 
2.25.1

