Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526805;
	b=twApnMEo4mXkVR/y2DlbTmz4JY2IczHjrutdHfoDZtQn8qn3qXTeCtoC0af4hjeS4N74
	 xc1AfeaRM0WC/fZdDuOZA9t+h76goQPqpo9Gjl4UGUH83t+SVSbaIyfA0Q+os5dfw0sG7
	 O8m7yBk0MhDQsUeFvB6i47W8E4SGIAu6e0WQb41MC75KK/4+Z60Iy8vtnlMMFRaK2k3UE
	 rP43mLQVTMpBuJmiTaDOUavd7p4T90IUha2PLzuuCgQuGNLllY3oQkOtmEU0OSArBDT1B
	 M0T+xkUxRgXJGk1x791V+A6TuJ2YRj++vNzv389ThS1j8bVqvP+o2QV5u8vAvd+A3XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526805;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OvlnKhh161Oau7hV6kHjvuhVAD2LmlWKppDVOMspw0c=;
	b=HrwKB5qDMeijJ+9H6o0ikzBewQ9JeyjNjL3v/JJXqp55eWZvB0tvGixIDcLqjmCzjiif
	 CvTCn4QettxUn4K7wuQfn0LxReDFZSdQcKOY7RB5puk1Z9xRe03y12kSECIvUf5F5dGUk
	 6J4uqUYn3xuXy4VAos3/sZB4IvYXr9GMHlu2Pg68Wq9kXD/IDGk7g5q2U7TH5mDBfJL81
	 /M4cGCF+58Ba3IaW/lg1Prg1Q7lgvrdYv2vpy3QSPyNZglPakpYIgM1tv1nqALiJ8hhZt
	 +xTcpuhhlrfOedXP704wyk5RbXJr6ZcxYmYibW1w+NTSpWiPkIRR2J+oxFvJdN1nxrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E705606A682
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 06:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E705606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 9375db62035311f29a56ed5b684f684d-20261229
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:45fa69bb-cad4-4ac7-a491-dd98c2d17fda,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:3cd552b7a2cc0d182d62f7fcddc3d554,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9375db62035311f29a56ed5b684f684d-20261229
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1449078596; Tue, 29 Dec 2026 14:46:29 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v3 1/3] ntfs: take the runlist lock in the make_non_resident error path
Date: Tue, 29 Dec 2026 14:46:18 +0800
Message-Id: <20261229064620.1342428-2-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229064620.1342428-1-zenghongling@kylinos.cn>
References: <20261229064620.1342428-1-zenghongling@kylinos.cn>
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

The error path of __ntfs_attr_make_non_resident() stores NULL in
ni->runlist.rl once its lock section is over.  The attribute is still
resident on that path and nothing was installed yet, so no reader is
looking at that array, but the store replaces it all the same.

The next patches count runlist changes under the runlist lock, and the
count is only usable if every replacement takes the lock, so take it
where the store is, the way ntfs_non_resident_attr_shrink() already
wraps ntfs_attr_make_resident().

Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/attrib.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9e5e06a3fc7..873f78a0efa1 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2370,7 +2370,9 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
 		ntfs_attr_put_search_ctx(ctx);
 	if (m)
 		unmap_mft_record(base_ni);
+	down_write(&ni->runlist.lock);
 	ni->runlist.rl = NULL;
+	up_write(&ni->runlist.lock);
 
 	if (err == -EINVAL)
 		err = -EIO;
-- 
2.25.1

