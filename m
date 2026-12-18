Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564099;
	b=1+fbuk3DTCRgfKDGgdoCj/fuYc2W3nKzMYSWzP0DfN8gUyOm12n9xP+6f7fUfJNTUI9h
	 WlIdrxWr6AzCXYvlVId35pFSPL8GxJzK+WSh/dU5KqjP7DoRCGnSmyXWYGd45ueeTQts6
	 oe70pDrmCOmfbhVaeyx9jHOqZyfm2zEuFJKaGN+b/XazvOCEhiTJ5BpxpJDkFIo9FpDbp
	 eBT8PnCw8mQuxAAAfQ9i3aPP5VLJaNIvfWgaR9EIQYeFlxBGN/HFDbm5YwxMA7OHfBisZ
	 JezFf98IxhMET/GN8lDdlbKDlMSXcssaFsr/o2+KfOTBQyhDHlHVZtJ59A/d6RbBb/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564099;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ebVaoprmnEWbijQ56UooCbGLIZDSrmS6qtyMccMaEuY=;
	b=Lg1tItUUU5b1F3jkxcKQV5iVm7FaoTAqKPJJKz8GuIcaQS9WI/yzGEwV8YksQLPmrZ4h
	 HHo24hZMxyrSdJZFy2OseK4e6SXPbe7F9/KChpnPHw9H9BC1CTs/9mHshYrMfRG0vStzg
	 0uJFnCCJgdhnRC0MdLBXLPaR+pjIQryLHrfUnIIcVqhSkO0oX9Ac/yqa8Z2gtSATuHsVs
	 UPawAoWFbDFAOm+QQIO2UtkwZK12ZzOsOfeklvMjuBXNlgRPIX+orTPZsMTvK985sVSao
	 +q3K3/7kFYED/LAQdsY7BO9ahCWs8w/DKEfxIbKfHLGPXyjGQP0BJsSYI9Gl196bRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE68606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 03:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 1d8c0206fa9211f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:8c066517-401d-4946-a905-d21cf1945fb4,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:410c52b969184353e12a955a1c30595e,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,A
	V:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1d8c0206fa9211f19a56ed5b684f684d-20261218
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 647192269; Fri, 18 Dec 2026 11:21:29 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v8 0/6] ntfs: synchronize the in-memory size handling
Date: Fri, 18 Dec 2026 11:21:19 +0800
Message-Id: <20261218032125.2106955-1-zenghongling@kylinos.cn>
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

Tested on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs, with
slab fault injection: no lockdep or BUG reports, no data lost on re-read.
Compile-tested on x86_64 with W=1.

Changes in v8:

- Drop the patch that marked the base record dirty on a resident write.
  ntfs_map_resident_data_for_write() already marks the record the data is
  copied into, and ntfs_write_inode() marks the record it syncs the
  standard information into itself, so the base record needs no extra
  mark.

- 1/6: drain the page cache past the size to keep before freeing the
  clusters.  An internal attribute can hold a dirty or under-writeback
  folio there, and __ntfs_attr_truncate_vfs() does not touch the page
  cache, so the clusters could be handed to another owner while a bio is
  still writing to them.

- 2/6: retake the snapshot of initialized_size for the tail-cluster
  decision, which follows a blocking zeroing, instead of reusing the
  snapshot of the head decision; read the field once per bio rather than
  once per folio in the completion; and cite the commit that added
  ntfs_iomap_read_end_io() as well.

- 3/6: update the allocated size and the compressed size in one
  critical section, and take i_blocks from the values read under
  size_lock.

- 4/6: check the snapshot before taking mrec_lock, so that a fault
  already covered by the initialized size that mmap() extended takes no
  record lock.  A fault holds the mapping invalidate lock shared, which
  shrinking takes exclusively, so the field can only move forward here;
  the decision to update is still made under the record lock, since
  ntfs_attr_set_initialized_size() stores unconditionally.

- 5/6 and 6/6 are unchanged.

Changes in v7:

- Rebase onto ntfs-next, which rewrote the resident write path, the
  insert-range path and the size update in
  ntfs_non_resident_attr_shrink().

- 1/7: mark the base record dirty on a resident write, since
  ntfs_map_resident_data_for_write() marks only the record holding the
  data.  Dropped in v8.

- 3/7: move the size update in ntfs_non_resident_attr_shrink() into the
  lock at the point where it now runs before the clusters are freed, and
  retarget the insert-range window to ntfs_rl_insert_hole().  Also take
  size_lock in ntfs_attr_set_data_size() and ntfs_new_attr_flags(), the
  two writers pointed out on v6, rather than in a separate follow-up.

- 7/7: extract ntfs_attr_trim_size(), shared by ntfs_write_rollback()
  and ntfs_inode_rollback_enlarge(), instead of sending it as a
  follow-up.  Refactor only.

- Link to v6: https://lore.kernel.org/all/20261202054112.1138977-1-zenghongling@kylinos.cn/

Hongling Zeng (6):
  ntfs: roll back the size update when the attribute lookup fails
  ntfs: read initialized_size under size_lock in the iomap paths
  ntfs: update the in-memory sizes under the size lock
  ntfs: serialize the mmap write fault initialized size update
  ntfs: read initialized_size under size_lock in the mmap prepare path
  ntfs: share the size trim between the write path rollbacks

 fs/ntfs/aops.c   |  17 +++++-
 fs/ntfs/attrib.c |  99 ++++++++++++++++++++++++++------
 fs/ntfs/attrib.h |   2 +
 fs/ntfs/ea.c     |   3 +
 fs/ntfs/file.c   |  31 +++++-----
 fs/ntfs/index.c  |   5 ++
 fs/ntfs/inode.c  | 146 ++++++++++++++++++++++++++++++++++++++++++-----
 fs/ntfs/iomap.c  | 119 +++++++++++++++++++++++++++++---------
 8 files changed, 347 insertions(+), 75 deletions(-)


base-commit: 5d353714fb45847a841faf7b95bc21eec347249f
-- 
2.25.1

