Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790915;
	b=YnpXQJj3W37iDL9ZsDzX0/AaFXfuBc/uK4rmJQdrowA3CfT3PjthTvNFBeJTvrIWHFmg
	 B4I7MMRBXISoZyc15k9jdvYiOT+4LNfPXlnQT6qv1HoVIxHxTEjyIp0iX8bw7yofeIePz
	 LSX3b8L+HBVEZrUIW78rXz+fXlQorTh9V7L+zKiAqFkOtEwa7Z2K0iHsGUH7KZtUoAQbK
	 WUl4FWDDZZDPKz77URwG95ZrffTrtl9CXBt13R7UF4KjV0V72iphVmFArcjhX7EvGjfAk
	 FHC/KusuWxXwSzxpTAFpLSWsONSrTCzvx46iQjdHS1j7JNef9tN50Ziv+FtDNejb4lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790915;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0SOSVqKFeIfBJKJ59IMTwNHRc71aoNWbb90brbOiWv4=;
	b=h64ywqj0MlgbnQShFMGFQdEfkEDByG50lOs7ivOST6CvntLWKfkh7Nx6HIKu8FpQSXQq
	 IQGkhabp7NwcnbdJbZh3dtm0uyH//Ihnqfgu/Q6kbWvKx/q/Qjn7Me/F1Ai4862bQ9UzK
	 DHpekqDj9BnESSZ/3+oN3DGQR9mSOGTQgRvCXgZYIrNInHcZ4ifK8jEGBrI8G1t+Pf78t
	 WoX/n75bVrcOXu7fChLMi/la4YrvF3kpB60xbugnH6+x/Zt93UAQpAIP6BUJpnv07vuGt
	 x3Agp/7W8jHa69H+6AJ0OndOpehG5/kCKMeJRKKt/gzytnqP54N5PnGgMw7cNTo3sMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95BC606A683;
	Fri,  1 Jan 2027 08:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95BC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 8520885005ba11f29a56ed5b684f684d-20270101
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:486b9bd2-00e3-4e21-9699-51c754a55e4f,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:64a34984296e1224aadf1dd3373e012e,BulkI
	D:nil,BulkQuantity:0,SF:102|160|850|865|898,TC:nil,Content:0|15|50|99,EDM:
	5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,A
	V:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8520885005ba11f29a56ed5b684f684d-20270101
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1770180174; Fri, 01 Jan 2027 16:08:25 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: read the allocated size under size_lock in the writeback mapping
Date: Fri,  1 Jan 2027 16:08:21 +0800
Message-Id: <20270101080821.1084959-1-zenghongling@kylinos.cn>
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

ntfs_writeback_range() asks for a mapping up to the end of the allocation
and reads ni->allocated_size without size_lock.  On 32-bit SMP a 64-bit
load can be torn, which is why i_size_read() keeps a sequence counter
there, and at any width a reader can pair a value from before an
expansion with an offset past it.  The difference is then negative,
round_up() turns it into a cluster count that ntfs_attr_map_cluster()
takes as a request, the cluster allocator rejects the count, and the
mapping fails after folio_start_writeback(): iomap_writeback_folio()
clears the dirty range without submitting any I/O, so the data is lost
and neither sync(2) nor umount reports it.  The same negative value ends
up in iomap->length, which also makes every folio of the pass remap.

Take the read side of size_lock for the snapshot and floor the length at
one cluster.  The length only bounds how much of the mapping is asked
for, and the request is clamped to the run that is found, so the floor
changes nothing for a positive length.  Appending writes, punch hole,
mmap faults and xattr growth never reached the negative case on their
own; it was reproduced by replacing the snapshot with a stale value,
which lost the pending data in the first pass.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/iomap.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 5a1a51e1c795..e94cfdf905d5 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -858,14 +858,25 @@ DEFINE_IOMAP_ITER_NEXT_END(ntfs_dio_iomap_next, ntfs_dio_iomap_begin,
 static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
 		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
 {
+	struct ntfs_inode *ni = NTFS_I(wpc->inode);
+
 	if (offset < wpc->iomap.offset ||
 	    offset >= wpc->iomap.offset + wpc->iomap.length) {
+		unsigned long flags;
+		loff_t length;
 		int error;
 
-		error = __ntfs_write_iomap_begin(wpc->inode, offset,
-				NTFS_I(wpc->inode)->allocated_size - offset,
-				IOMAP_WRITE, &wpc->iomap,
-				NTFS_IOMAP_FLAGS_WRITEBACK);
+		read_lock_irqsave(&ni->size_lock, flags);
+		length = ni->allocated_size - offset;
+		read_unlock_irqrestore(&ni->size_lock, flags);
+
+		/* The request is clamped to the run found, one cluster is enough. */
+		if (length < ni->vol->cluster_size)
+			length = ni->vol->cluster_size;
+
+		error = __ntfs_write_iomap_begin(wpc->inode, offset, length,
+						 IOMAP_WRITE, &wpc->iomap,
+						 NTFS_IOMAP_FLAGS_WRITEBACK);
 		if (error)
 			return error;
 	}

base-commit: 8f2594c03330da34064cffa0a205336c72921feb
-- 
2.25.1

