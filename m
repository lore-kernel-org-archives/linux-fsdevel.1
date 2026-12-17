Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497922;
	b=1hQohu3yNFEqBXUPaAPA6yMDCgccgjwowAmuwlCnB9L27kJE0rHE54xfxvkQQSGolitM
	 0pvdRQ4M1eIFiqD7ypzIQfbNi2NClRc0kiQsoc0sd3X9Ww8MaBOptRJUJn2Ur1cyg+CLB
	 VfbcK9tEvURyxxLsTxFCLjKPYx8SBJ7bCmPDlrElf3hUEvadXUY+4EM6CguoZh2N4djSH
	 csBwdoQeXUhZ06pxSwJjv7YaQ7mDmXFhk8RUUvfqbm0R9VwlD4Hf4WeKmcbI0Wwjm4xmi
	 2Ii0h8E2qr1JXDY5Vns2m7H6b9e9efmSVjVMfeYe939ZLLoVxnBpZ5fODzO4Lilnjgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497922;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3sqEo6fWdIZQCmEzQeb/dTpEak5QeQTK5zUgYLN7Jks=;
	b=qNitELHR//Aj1erwZ4pd/yV4XJ2bvQQBmyGy96J7UAKihrOwF8OQHSs03J6FqFjBfwSa
	 5fxSy6jQT0SQUByOw/K/HGTO11Qz82nFRGf+BVARrj0buAUNi3xop27TgcjvGPL+cf05C
	 6NeQOyA46LUslhMQ86C2M4AD8WGU9H2g7aPnSN16RQ/wCllZVVDfJ0JhcE7iM2iS7+wLg
	 Z18h+fG59iYAi/xcMowlPFzLo8ALD7CkO75mDrtfL7utFUkO77j0XwTcTDAadTnYevHVz
	 7TmkspV+tJ5xEP6ZJvZnBza2h0WbVlbTTg4Lmph2d4atdgexUdKuoTcbl+w5KWqwAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5B3606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 08:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5B3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 06025864f9f811f19a56ed5b684f684d-20261217
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c623f6d4-0089-491b-ac3f-64bccec8d4f2,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:cea36e3431850d6e6f3294ad840a97e6,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 06025864f9f811f19a56ed5b684f684d-20261217
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1558755691; Thu, 17 Dec 2026 16:58:27 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v7 1/7] ntfs: mark the base record dirty on a resident write
Date: Thu, 17 Dec 2026 16:58:16 +0800
Message-Id: <20261217085822.1713956-2-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217085822.1713956-1-zenghongling@kylinos.cn>
References: <20261217085822.1713956-1-zenghongling@kylinos.cn>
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

A buffered write marks the mft record holding the attribute value.  When
that record is an extent record, the base record is left unmarked:
__mark_mft_record_dirty() only marks the base inode dirty in the inode
cache, and ntfs_write_inode() writes the base record only when its dirty
flag is set, so the standard information it syncs there is lost.

Mark the base record once data has been copied, under the mrec_lock the
mapping takes.

Suggested-by: Hyunchul Lee <hyc.lee@gmail.com>
Fixes: 5aec1efb11ab ("ntfs: use direct pointer for inline data to avoid redundant allocation")
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/iomap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 616a40a7925a..263527853519 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -742,6 +742,14 @@ static void ntfs_resident_write_put_folio(struct inode *inode, loff_t pos,
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(NTFS_I(inode));
 
+	/*
+	 * The record holding the data is marked when it is mapped.  Mark the
+	 * base record as well, or ntfs_write_inode() skips it and loses the
+	 * standard information update.
+	 */
+	if (copied)
+		mark_mft_record_dirty(base_ni);
+
 	mutex_unlock(&base_ni->mrec_lock);
 	folio_unlock(folio);
 	folio_put(folio);

base-commit: 28362f5590aa5c10ec016da6e61c3b3ce6827aea
-- 
2.25.1

