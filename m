Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797919520;
	b=M/HAMLKD1b0G5HGNvcKcIL0xNPs5e854o5hrlaZs7mMeVbwvSf/mdr+s9Csk5YJufcX2
	 mg2PNe/wJPTbrjL2a4bzAnQD11VHdfAbJ7LCPFLb87ZDy1Z+6+sNXJVrskbRVRmGwbeJk
	 DA/XQlK/jh9749oB+7BeLHA8Npy+PMOCmOu7lHOzhphSdbeuOXu/1LPYw2E3OnWQhARyF
	 KL2PWhtpEhBuN4wRccawRAPWYcfOlE52ecHSaj/3FqkjFto9Y2NXg0ir1pkG7Npt1j4JM
	 th/EeV1ztBNQIqXhnWr3kh/CClof+SeQetJuZs00PNL4Y2N0Ecr+vOPsTCgkISqnszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797919520;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zmyhs6vX8DynjL/61nwugo/888PF2vDFNlUmmB3nWkA=;
	b=u3o4mkj2K4oQCK4WmrxZk/+/ZVbCv+fohU584JGizY06va4Uax/dP9VIe4HNczOc+7LL
	 Dkyujkja9TJMlgqBS4mzzxiH4gUQ62qHFplgmhIIG5u5oTi9HJKr/NlO9iHQ7lEppzrwf
	 IZjXZgNHxf894lwY496Ni41uq/i6bpj5ixrAR9kT1/mFvaabOoVuTAzDtairCj1DZ9N/u
	 30g4jE18FVPptaAwZYW6iIZ3DQ63Tp8zUfi7t9QdsP4V1rkomRqYoLOJH73R2Y7Im7axe
	 wcOc2IpWh3nFreAdECmVDIgZvpl5FXSVntWAXw4Q490E9xILT4+nQAedR3FGXXYVO5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B500606A333;
	Tue, 22 Dec 2026 06:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B500606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a5d6c162fdcd11f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:de349954-9ba0-4723-9fb0-39785d5dea46,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:ae233fe8ef8d46b4d691da09df9462ef,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a5d6c162fdcd11f19a56ed5b684f684d-20261222
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1638100692; Tue, 22 Dec 2026 14:05:11 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v13 4/6] ntfs: serialize the mmap write fault initialized size update
Date: Tue, 22 Dec 2026 14:05:02 +0800
Message-Id: <20261222060504.1385651-5-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261222060504.1385651-1-zenghongling@kylinos.cn>
References: <20261222060504.1385651-1-zenghongling@kylinos.cn>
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
index d0318d67b2a0..b5a0f4114ab7 100644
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
index 3b89f0ba87f9..0afebcb2c54a 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -694,10 +694,29 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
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

