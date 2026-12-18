Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564101;
	b=p6WaLS/w4+7VTjOctD6j3s12VRBsCK7R6WOEH+/8t9wem3+f8YKlPWfVFqwFSStE59mq
	 XMtWAdoasrb2fI4ifs3Elrv/IjiPGaaDsVykzSnFJw8LzxLsqgRqem7fnh9hoQr2PJ2Tz
	 2pVSrfDIckLCMznHbdgLB34UtpKi+QsA2cJMBXwe/q9CiIrik3QHtzjiTDZi9AxUtTrQn
	 do7NwJtB3wVzZeMZMzJ5sTL31rc8Piheg1nTB362ISZQ3B6onKtpJps2bwyRHPuQJbJq3
	 am+5sqJ/zU0mku0vLnS+uaTSfYoWM7LXjXXXIz4P296+vXyN1+py/zGvVGcDhohwn2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564101;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q7h8XqciHhqpW1XjHqO0sMqhg/f+H6Xl4k/+nXtE33g=;
	b=zwgIdXD7baz9IrGIWKORZuEH6Karl+hZ6B7PgLs42rMvKVxUzJUvWtYj6pApOHtAj9qX
	 U4wPpVEpLNyd022GHkMpO677RFw29iqzpxCSr8mOAoPR9+LzIhN4enF69uPwm7rFjM2B0
	 FGjflQ/JTwe0qEyTl0G3TOxKduCGeZV1AhzHObRXrLeHqlNFhYCEvH9Mg/8LAJmmic8jh
	 zpfkthLJN8evwxVuKDdlfHmtzaV3CoGs+6OKMrPw0c5Bg/b4mHINAYjW47OBZV4DX8sBp
	 giddda+v+as1sJmZFU0grLxnp2crcvzM40RBoMRBL2Ou1dJs2DX6fXZH85HrUbUe2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9F3606A68D;
	Fri, 18 Dec 2026 03:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F9F3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 1f950368fa9211f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b4cc8612-a40e-46f2-8e54-b6a0f03eb5dd,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:e0d5defc874597873b6f4dd3d3b88fba,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1f950368fa9211f19a56ed5b684f684d-20261218
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 319392851; Fri, 18 Dec 2026 11:21:32 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v8 4/6] ntfs: serialize the mmap write fault initialized size update
Date: Fri, 18 Dec 2026 11:21:23 +0800
Message-Id: <20261218032125.2106955-5-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218032125.2106955-1-zenghongling@kylinos.cn>
References: <20261218032125.2106955-1-zenghongling@kylinos.cn>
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

The mmap write fault path checks whether the faulting range extends
past ni->initialized_size with an unlocked read and then calls
ntfs_attr_set_initialized_size(), which rewrites the field and the
MFT record with its argument unconditionally. The call is made
without the MFT record lock that every other caller of the function
holds, and a buffered write or a second fault extending the
initialized size between the read and the rewrite can make the
rewrite shrink the field again, which exposes initialized data as
uninitialized.

Take the snapshot under size_lock, and hold the MFT record lock across
the check and the update, so the decision is made on the value that is
current for the record and the field can no longer regress through the
fault path.  A fault holds the mapping invalidate lock shared, which
shrinking takes exclusively, so the field can only move forward here: a
snapshot that already covers the fault can skip the record lock, which is
the steady state once ntfs_file_mmap_prepare() has extended the
initialized size.  Skipping is the only use of that outer snapshot, since
the update itself is decided again under the record lock.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/attrib.c |  1 +
 fs/ntfs/iomap.c  | 31 +++++++++++++++++++++++++++----
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 4416cbf2f002..169627138eb0 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2431,6 +2431,7 @@ int ntfs_attr_set(struct ntfs_inode *ni, s64 ofs, s64 cnt, const u8 val)
 	return ret;
 }
 
+/* The caller must hold the base inode's mft record lock. */
 int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
 {
 	struct ntfs_attr_search_ctx *ctx;
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index df6f3869469b..df2ef97982d9 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -695,10 +695,33 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 			return err;
 	}
 
-	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
-	    iomap->offset + iomap->length > ni->initialized_size) {
-		err = ntfs_attr_set_initialized_size(ni,
-				iomap->offset + iomap->length);
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
+		loff_t end = iomap->offset + iomap->length;
+		loff_t initialized_size;
+
+		/*
+		 * A write fault holds the mapping invalidate lock shared, which
+		 * shrinking takes exclusively, so the initialized size can only
+		 * move forward here.  A snapshot that already covers the fault
+		 * needs neither the record lock nor an update, and that is the
+		 * common case.  The same snapshot cannot be used the other way
+		 * round: ntfs_attr_set_initialized_size() stores
+		 * unconditionally, so the decision to update is retaken under
+		 * mrec_lock.
+		 */
+		read_lock_irqsave(&ni->size_lock, irqflags);
+		initialized_size = ni->initialized_size;
+		read_unlock_irqrestore(&ni->size_lock, irqflags);
+
+		if (end > initialized_size) {
+			mutex_lock(&mrec_ni->mrec_lock);
+			read_lock_irqsave(&ni->size_lock, irqflags);
+			initialized_size = ni->initialized_size;
+			read_unlock_irqrestore(&ni->size_lock, irqflags);
+			if (end > initialized_size)
+				err = ntfs_attr_set_initialized_size(ni, end);
+			mutex_unlock(&mrec_ni->mrec_lock);
+		}
 	}
 
 	return err;
-- 
2.25.1

