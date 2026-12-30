Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671368;
	b=xa6/GB9kPHYsG+jZcBqfZtEkl/UN6zHQTseMoSFItnHQEDi6xCZjGU8wXvTn3pmtzsFl
	 9bnufWrJ2CzmWVF1ygF2Fusztw2m8f/MVMZVHGkyTQK5GOPiJA9hzRgFFNWTpNIY3aYLX
	 Yp9k6BYCuocBmAZoYZH98dxE8eOuKImoBNLEjXUiC144CqsdLs4pXGfnhIbERWSZU/1lb
	 jbGdbKjJyvGmWWXnzKupXeqXJEIoRV3ZkU2yg3sth3Cneco/MJGF6GKL4ED8nGnMzvEk5
	 nnfUVNvbUqEoBv/EieLOYEXpS7Yqp1LVfgjaAXyYViike2ZZh5gUS5WpQx/3cU7d0mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=AunEnwIe/ltm+Eypqu2VCSfIImoVI+Yf3R0BqACEQSs=;
	b=Pz5UG/3Y9FvChl2U4xzlGyL1UqEAjo5NNdz3Iu1NHFiepbu2B3an7sCTlzpdsNgoJRAF
	 qKS+xGpdTxZHJ7RHN+Xiw3KldQddJcbAsqmrjz/nxaQ7RxfK47BmuxbLqzth5XTT0dIr/
	 81cIA3FPRIzVYOddzkzgX/bDF8hTdzSbrBzWmgk7dLiJ8e8qPqHJAw8H0saXb3rxhRB+0
	 5+RmwSCgb6etCU+rUialXHkB/zk1HY/loP/CQX2ltdArTdMImmjiCEqBzsV4IGycYCqk7
	 I2fLNopOeKnCP2IKwlCNAnrI+lnuc5yCAF0DKL+7XI0Nf2Fc9uISifpUrbaVLvMFelw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tbnUASh1;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5C2606A31F;
	Wed, 30 Dec 2026 22:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tbnUASh1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798671368; x=1830207368;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AunEnwIe/ltm+Eypqu2VCSfIImoVI+Yf3R0BqACEQSs=;
  b=tbnUASh1dDQrsPptjxpSCbZaEiL9QSVYREU3te8KCjAtjq5rdbAouV2S
   lzy9syS5CKboLZufIpg/2fqahCpFOxYb+d93EU3dkiFU3C/MZDwO6d9ii
   XO5sTA1gwUTFFjgqtFHTBiWTM+sBS7jX1oaF/Vj2eL96WHmaKFWOAqRsZ
   4EP/B75e75m5H0T19NlvUcQzgr162uZQR2t9mmNj8FTy+FVqL+H58ZGus
   oon1vvJjvsEr5uGaIZgZdJPEakQUuJBeMdM5iWaag+B2flkeZa3QQbWoB
   gT+hfX0KHlQ21l6bh2tbHaO/d1l77qp47Pn8bUIxAkm12Op/vGcviDlin
   Q==;
X-CSE-ConnectionGUID: 1DFro74qQ0OWtl2fmy8feg==
X-CSE-MsgGUID: 0e0uJDz3Ql+S+ebxhkdjCQ==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38420208"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:56:07 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:15205]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.24:2525] with esmtp (Farcaster)
 id 0f541297-9b61-476b-adaa-44630433b4aa; Wed, 30 Dec 2026 22:56:07 +0000 (UTC)
X-Farcaster-Flow-ID: 0f541297-9b61-476b-adaa-44630433b4aa
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 22:56:07 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 22:56:07 +0000
From: Jay Wang <wanjay@amazon.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>, John Paul Adrian Glaubitz
	<glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>,
	<linux-fsdevel@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>
Subject: [PATCH] hfs: mount read-only when the next CNID is below the first user CNID
Date: Wed, 30 Dec 2026 22:56:00 +0000
Message-ID: <20261230225600.27990-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

hfs_mdb_get() copies drNxtCNID from the MDB into sbi->next_id, and
is_hfs_cnid_counts_valid() only checks it against the upper limit.
A volume whose drNxtCNID is below HFS_FIRSTUSER_CNID (16) is therefore
accepted read-write.

hfs_new_inode() then gives the next created file or directory
i_ino = next_id - 1, which is a CNID in the range reserved for the root
directory, the extents and catalog B-trees and the other special
files. When that inode is written back, hfs_write_inode() takes the
reserved-CNID path and hits BUG() in the default case of its switch:

  kernel BUG at fs/hfs/inode.c:638!
  RIP: 0010:hfs_write_inode+0x92b/0x960
  Call Trace:
   __writeback_single_inode
   writeback_sb_inodes
   wb_writeback
   wb_workfn

Mounting a volume with such an MDB needs privileges, but the result is
a kernel crash that fsck.hfs would have flagged, not an error for the
caller.

The 16 is not a heuristic. Every CNID below it belongs to a special
file, and a valid volume never has a next CNID that low. Reject the
value the same way as the other out-of-range counters: warn, mount
read-only and mark the volume corrupted. A read-only volume cannot
create files, and hfs_remove() already refuses to remove files on a
volume that fails this check.

Reported-by: syzbot+f03f7fb4b26088ca7b7c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f03f7fb4b26088ca7b7c
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Jay Wang <wanjay@amazon.com>
---
 fs/hfs/mdb.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/hfs/mdb.c b/fs/hfs/mdb.c
index d438b9db7eed..e4b24c28055f 100644
--- a/fs/hfs/mdb.c
+++ b/fs/hfs/mdb.c
@@ -73,6 +73,10 @@ bool is_hfs_cnid_counts_valid(struct super_block *sb)
 		pr_warn("next CNID exceeds limit\n");
 		corrupted = true;
 	}
+	if (unlikely(atomic64_read(&sbi->next_id) < HFS_FIRSTUSER_CNID)) {
+		pr_warn("next CNID is below the first user CNID\n");
+		corrupted = true;
+	}
 	if (unlikely(atomic64_read(&sbi->file_count) > U32_MAX)) {
 		pr_warn("file count exceeds limit\n");
 		corrupted = true;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

