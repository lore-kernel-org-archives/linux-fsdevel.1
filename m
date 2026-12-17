Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497922;
	b=AtF2d51q6DHApX8+fqhv3ceCfrB59ZtjRQNRBzLQZ3Vg7zOLb4URqkUwaCI098axZRJO
	 BXIziL9qLNtNa2HYvp+QcQhFkcZAOinK5OPxCFJgg+ta7eqQbmyVTjy8cfJggbjkocx7d
	 rxekSybQkudL87pWVMEJmAfR26bQlP6SG4TKQd7aDgzE9OR0vxzKEjGNJQn3emCF0U/vY
	 dv2TtAOKPsy9GOk+Alra1RP5gvNQNu6jdxEPPTCVIqdks5PI68el8MidsBX945+jIcVSu
	 UPwiSUCeddrIaW4v6xsH5v30dA+OG2GGZE0ghG2Z5/eg6MmhQ/wWVlgPN3ACzm3vsBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497922;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gPsJ45yWgrRpCVNt5BDn9WngOFmYbz7nfzL/SyzHauY=;
	b=bWyzr3uHF4ibmpS5bj2031lF0QoxUDf37UbiZPH6v9DwDsAMn86hSzLkA0NkU/R6YTHs
	 16x3kfL+HfZ3H38+zuzAYVLAX9mecub+v6yqnrpT7W49TwAtqckF2KMrlbzyMO7bobT3t
	 B2JOU7yCzXYLMOStlJs0n20Jb8RMr71hs2f9QLVG4OEx3UNwuBpB+qS2pYxPmgnAKz+VO
	 NeRPN3OcykUCjka5KsnVG2Y84f2cLUk8mV7ZKMbfV9I3Bx4ntZC7+wPPaCwtmfhFfZ1YV
	 NFDVVugU+GVCSwEVFKQMUELCY08qf0di7wMWkPkr+0yuyZfpXjQidMQLru3OCy3z0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635AE606A32E
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 08:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635AE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 05b71cdcf9f811f19a56ed5b684f684d-20261217
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:e8645c74-20a2-423a-ae34-f7928ac0be39,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:b53340413b6274d5ae3bc2195a6cc6d0,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,A
	V:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 05b71cdcf9f811f19a56ed5b684f684d-20261217
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 752038256; Thu, 17 Dec 2026 16:58:26 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v7 0/7] ntfs: synchronize the in-memory size handling
Date: Thu, 17 Dec 2026 16:58:15 +0800
Message-Id: <20261217085822.1713956-1-zenghongling@kylinos.cn>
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

The first two patches fix bugs found while auditing those paths: a
resident write whose base record is left unmarked when the attribute
lives in an extent record, and a failed write that leaves the attribute
extended. The next four close the races: the iomap paths take a
coherent snapshot of initialized_size, the writers publish the sizes
under size_lock, the fault path is serialized with the MFT record lock,
and the mmap prepare path reads initialized_size under the size lock.
The last patch extracts the size trim the two write-path rollbacks
share, without changing behaviour.

This series is based on ntfs-next.

Tested on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs, with
slab fault injection: no lockdep or BUG reports, no data lost on re-read.
Compile-tested on x86_64 with W=1.

Changes in v7:

- Rebase onto ntfs-next 28362f5590aa.  2/7, 3/7, 5/7 and 6/7 are
  unchanged.  The series is now seven patches.

- 1/7: ntfs_map_resident_data_for_write() now marks the record the data is
  copied into.  Marking the base record is what is left: for an
  attribute in an extent record, ntfs_write_inode() only writes it when
  it is marked dirty, and the standard information update is lost
  otherwise.

- 4/7: move the size update in ntfs_non_resident_attr_shrink() into the
  lock at the point where it now runs before the clusters are freed,
  and retarget the insert-range window to ntfs_rl_insert_hole().  Also
  take size_lock in ntfs_attr_set_data_size() and
  ntfs_new_attr_flags(), the two writers pointed out on v6, rather than
  in a separate follow-up.

- 7/7: extract ntfs_attr_trim_size(), shared by ntfs_write_rollback()
  and ntfs_inode_rollback_enlarge(), instead of sending it as a
  follow-up.  Refactor only.

- 1/7 was rewritten around the current code, so the reviewed-by it carried
  is dropped.  4/7 keeps it: the changes there are locking and placement
  only, no logic change.

- Link to v6: https://lore.kernel.org/all/20261202054112.1138977-1-zenghongling@kylinos.cn/

Changes in v6:

- 1/6: trim the comments (Hyunchul Lee).

- 2/6: snapshot the old allocation only for a non-resident attribute;
  a resident allocated_size counts bytes, not clusters. The whole
  series carries Hyunchul's reviewed-by.

Hongling Zeng (7):
  ntfs: mark the base record dirty on a resident write
  ntfs: roll back the size update when the attribute lookup fails
  ntfs: read initialized_size under size_lock in the iomap paths
  ntfs: update the in-memory sizes under the size lock
  ntfs: serialize the mmap write fault initialized size update
  ntfs: read initialized_size under size_lock in the mmap prepare path
  ntfs: share the size trim between the write path rollbacks

 fs/ntfs/aops.c   |   3 ++
 fs/ntfs/attrib.c |  79 ++++++++++++++++++++++++---
 fs/ntfs/attrib.h |   2 +
 fs/ntfs/ea.c     |   3 ++
 fs/ntfs/file.c   |  31 +++++------
 fs/ntfs/index.c  |   5 ++
 fs/ntfs/inode.c  | 135 ++++++++++++++++++++++++++++++++++++++++++-----
 fs/ntfs/iomap.c  |  62 +++++++++++++++++-----
 8 files changed, 271 insertions(+), 49 deletions(-)


base-commit: 28362f5590aa5c10ec016da6e61c3b3ce6827aea
-- 
2.25.1

