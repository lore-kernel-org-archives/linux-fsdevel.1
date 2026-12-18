Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577036;
	b=Apptet40DEJtQ6KoruWgcpDJtzmDaJJnn9OuGGoY1TfZ08koLycluiQkbjgb/HKk4git
	 TPU9iFxaiQUMzGZ9vQJcuWD/I5SnGt1CXZddYjsiQVZ8Q+wbIYRHYAygZ0RVFK3oDMs5J
	 8CceM8bWmFdgCS3/110jVVfp9a0OmKUM/PEVb2efIuoOEJ3BNKhJBQI+DIjV0AAdXXpQk
	 uG+w1kR7kVOpGYks7Eff7hy+/GaZCjgtZh/GvSq8wxvSzACnBcD802yulWoJ4VatY0zEz
	 zWfMp3zwAl/B19GMrCn4BNRhf4Ay29WUxy5Hjwm6jsAyiRpRImF41rudbmhoiRZ3Utg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577036;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xESPRQLiTkt0uyq4kWkpaycYRSp8ocD1xWIVBK6pr28=;
	b=0JHvjJ9YO1Nli0QntPCNQMGdSW4cYSMhmc0bwFQAqwW2pOKDNT8dqcwxngBsBLxfmP+i
	 1z5qrtKZAzDQJKMQtTmKdBcnBEg+ejMo76zjm9xfP97A0q6t9knySjO7UJ9Bz3gCC2JJI
	 Wi69NVXByLeZbRIzOvdQLirQrdOD0ypsSXifOjm16/F9nPgoLjxgNHzkQeedfencur/cb
	 UuBJu3S3UHWzrXnENiaC/v53bVdRhywdzfvscB6AgBA5cn2tLrAkNRnrjjW8N166fjkLw
	 GYpkDnlI0qXJpdCkUE2WxMMyer3kftNNVK5u/Hnw4FDg0Lp168HmfpUr+zu1/OE0SEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D66606A336;
	Fri, 18 Dec 2026 06:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D66606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3dcd7d9cfab011f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b4e1f136-122e-4eee-a6ad-5cd6f4788d2e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:9595da0add7f3abbfe16234cefc59ff4,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3dcd7d9cfab011f19a56ed5b684f684d-20261218
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 894825301; Fri, 18 Dec 2026 14:57:08 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v9 4/6] ntfs: serialize the mmap write fault initialized size update
Date: Fri, 18 Dec 2026 14:56:53 +0800
Message-Id: <20261218065655.2253323-5-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218065655.2253323-1-zenghongling@kylinos.cn>
References: <20261218065655.2253323-1-zenghongling@kylinos.cn>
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
 fs/ntfs/iomap.c  | 27 +++++++++++++++++++++++----
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 5d161f48c686..e4db3aa290c5 100644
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
index ad562f916933..5bf91688a344 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -686,10 +686,29 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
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
+		 * A fault holds the invalidate lock shared, which shrinking
+		 * takes exclusively, so the field can only move forward: a
+		 * snapshot covering the fault needs no update.  Decide under
+		 * mrec_lock, as the store is unconditional.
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

