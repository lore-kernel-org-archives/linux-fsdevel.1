Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798895923;
	b=rVZFNa4jz8s4V3+8lLWTzbOY4qA1z/nXy40uzRyA50RV52MmF0d6wclKxSImZqB0IhS1
	 y6agl7i2eOPHSEs3q0RcVPm1HX5qRb3UwHgK1wU7Tstsi+VomhDNETp6ptak6oYCZtXh4
	 MaH8s5NWaR/0MMcHoJVEI6KAv5AVmi2SluiXLbrANiOw5sY4cm26vNOjpI4h/L8B9p/ZQ
	 g35uUHFpzHZJfLRhkgLL++dZEaJkqDhGeWjGFDp8zJ7S/zn3tS6w7iQ6aRsJpVXzQOFQm
	 koiz4yP4PFlJCBLkQX9wncdHCl7xJJfP8Qop028mPhMOAHMxV2vi1RghGbU9wdlsntA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895923;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E47RuwrPAsZPl5cSm3xvT7v1ieHKvhUdZAgqw7Z0br4=;
	b=REUwT9ZrwAmYw4g9ryIM4GZUP6OL0iBjTthO82t6x0UyjUFXolATjXitvHSU0yKtPfzM
	 DARlnkpDJ6toGUAV9bHWuZcdQBdDuI8ipWS4wHqgxJJGPOQD/tPEzLYM+QOpyHHiI6mP2
	 FfIUkvXFufLVKcwVOD3/I0jICmE+LMwphAYCPMEYfoyQe0/WQuDJcJLBWX+/i5m4XFIka
	 CqMN8A6x2uCXiBWDlXD27xzGfkNEOIAyYRyKOfcOBxFDP3Fq6OK6xGWZe2gnM6QyXFgNE
	 bvTa9YSrbRavHZfW1+e3XX+AaLw2i0G+k/xLggiHxwpE6R/Ab0scH0VBuvbkwrij9wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWl8ArRC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C91C606A685;
	Sat,  2 Jan 2027 13:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWl8ArRC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798895923;
	b=ukV9tlB1nEyR3ntna5K8A7ebE5EFcSI0FtPErjzQcbbdM4Gl+1SlC9EQo1A8C4hizVta
	 tuu0axryAAgwrbcckWEoHVSUlbKJdfAi4z7LRgRtTqJmsQwJJCLln1WbbJeoPKVn1TIXv
	 2CGX093ue3rpYf2qHXqJ4lGUImG9kL4TaJgLwoaOK3CS/Ps8zBVvX0sVzwSzBRvr2ue/s
	 1wTQL0QEwHzPwRP0IB456ysSdtdKKRRgOx+Bit7DM8TXUIrd3W6avAzhvjdiy6GGK7ay6
	 Q9kx0soAX4Tyl/8eklW72KAUsCY6qlsMYN5ndUYoCgwh6P0S0sRUFQHXilC9mE4gf8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798895923;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E47RuwrPAsZPl5cSm3xvT7v1ieHKvhUdZAgqw7Z0br4=;
	b=ODBMUK6G1sJ7F5DRHBXJX/PvhbYuUruBhiyq27+Une7Gm122H8j1Bi/Ep7jhNNzOwmyH
	 LG2qJgtjMchnMjqQ0ZcbELHf31xE6Unvkeg0vbOds/rZ55icDcMWkQUPiZAZFtE2OWb3i
	 dxmJQRiIQjt7hrmBxYu7LT3SRN8gtS0Xs4vSpSUc/LbJ5W8bdEk5AArrBJy9zVuTszRba
	 9RyX//BCuujPsiOqRvyizntXJxvp0225FXBeKJQk9qZQI/DZKvCOVND8K8MVegWtREvnR
	 sRMZed1ibT7zzb3iRfKU7+gRoIIz9KqHRw2pCB2faB7gtJIFTldq4HlWD1eCp9nQAJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EA191F000EE;
	Sat,  2 Jan 2027 13:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895923;
	bh=E47RuwrPAsZPl5cSm3xvT7v1ieHKvhUdZAgqw7Z0br4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JWl8ArRCwr/Rb6rQJAn0K7QdcBjbiDhzOuQUbqqUo5dy6/hHd9T72UNJmTWSNFb9g
	 eKkf7aDUeWoYqZ+DskHPCCH8ApqueswK8O0OVv3bmhKMLgIVUhGC0qu34lNZtrUM6r
	 5Soh0lFGZ+N78CI8hPWXxogsJ2VsSWB+V8hzxRN8+8EViwb5oOWBhjYmT2AfpPTe9d
	 1lAHq7W9nAX5aQumkSHUV9TCTxAsTGsEGBzDLQfM1TzYEt5H3SYctdpnophX9WmqEo
	 6KEp/32GoKBZ+qiwT9pJcx62nAjlzSIDRlH74UcMIkrGhXYMEycUa4OEtJtX9+K8jL
	 8KbPEGOc9kFqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F26C595BE;
	Sat,  2 Jan 2027 13:18:42 +0000 (UTC)
From: Thomas Meng via B4 Relay <devnull+txm20.cantab.ac.uk@kernel.org>
Date: Sat, 02 Jan 2027 13:18:39 +0000
Subject: [PATCH 7/9] xfs: wait for page cache reads before CoW replaces
 their blocks
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-xfs-cow-freed-blocks-v1-7-19cd3a306c5c@cantab.ac.uk>
References: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
In-Reply-To: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 John Garry <john.garry@linux.dev>, Eddie Susalla <ejsusalla@gmail.com>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Willy Tarreau <w@1wt.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798895918; l=4045;
 i=txm20@cantab.ac.uk; s=xfs-series; h=from:subject:message-id;
 bh=Ddm2hQ7oeK4t3lHkweasU253NxDnQY5fFmdrYQoop/E=;
 b=WqBnai6I6i9fHWxVZUb4evhYrOxkGYlvJ3kiRfp10kkszdLBpoR9xqROIP0lAuVNtb0HiPCxY
 GiqVmRfEID5AgkZZhOUtir8h3H/fXV2HInC2iUnayF96XbePKmCrdzX
X-Developer-Key: i=txm20@cantab.ac.uk; a=ed25519;
 pk=o3aPPy28tuG4WyITSANXyCc/wwDcWQ5hSlgPJwdntVk=
X-Endpoint-Received: by B4 Relay for txm20@cantab.ac.uk/xfs-series with
 auth_id=2094
X-Original-From: Thomas Meng <txm20@cantab.ac.uk>
Reply-To: txm20@cantab.ac.uk
Content-Transfer-Encoding: 7bit

From: Thomas Meng <txm20@cantab.ac.uk>

Reads into the page cache have the same problem as direct reads, if it is
a direct write that does the CoW. A direct write waits for the reads that
are already in flight when it invalidates the page cache. But reads that
start after that, while the direct write is in flight, still go to the old
blocks.

The same is true for the read that fills the rest of a block when a
buffered write only covers a part of it.

Keep track of these reads, too. The blocks are always looked up in the
data fork. That is right for the rest of a block as well, because it is
zeroed instead of read if the block only exists in the CoW fork, see "xfs:
zero the rest of blocks that only exist in the CoW fork".

Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork after copy-write")
Cc: <stable@vger.kernel.org> # v4.9
Signed-off-by: Thomas Meng <txm20@cantab.ac.uk>
---
 fs/xfs/xfs_aops.c  |  3 ++-
 fs/xfs/xfs_ioend.c | 40 ++++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_ioend.h |  2 ++
 fs/xfs/xfs_iomap.c |  2 ++
 4 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
index 856ab6f01..68b1692d7 100644
--- a/fs/xfs/xfs_aops.c
+++ b/fs/xfs/xfs_aops.c
@@ -615,7 +615,8 @@ xfs_get_iomap_read_ops(
 {
 	struct xfs_inode		*ip = XFS_I(mapping->host);
 
-	if (bdev_has_integrity_csum(xfs_inode_buftarg(ip)->bt_bdev))
+	if (bdev_has_integrity_csum(xfs_inode_buftarg(ip)->bt_bdev) ||
+	    xfs_reflink_tracks_reads(ip))
 		return &xfs_iomap_read_ops;
 	return &iomap_bio_read_ops;
 }
diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
index 392bb2c3c..709d34faf 100644
--- a/fs/xfs/xfs_ioend.c
+++ b/fs/xfs/xfs_ioend.c
@@ -376,6 +376,46 @@ xfs_ioend_submit_read(
 		xfs_ioend_submit_read_bio(ioend);
 }
 
+/*
+ * Read the part of a block that a buffered write doesn't overwrite.
+ */
+int
+xfs_ioend_read_folio_range(
+	const struct iomap_iter	*iter,
+	struct folio		*folio,
+	loff_t			pos,
+	size_t			len)
+{
+	const struct iomap	*srcmap = iomap_iter_srcmap(iter);
+	struct xfs_inode	*ip = XFS_I(iter->inode);
+	struct iomap_ioend	ioend = {
+		.io_list	= LIST_HEAD_INIT(ioend.io_list),
+		.io_flags	= iomap_ioend_flags(srcmap),
+		.io_inode	= iter->inode,
+		.io_offset	= pos,
+		.io_size	= len,
+	};
+	struct bio_vec		bvec;
+	unsigned int		nofs_flag;
+	int			error;
+
+	if (!xfs_reflink_tracks_reads(ip))
+		return iomap_bio_read_folio_range_sync(iter, folio, pos, len);
+
+	bio_init(&ioend.io_bio, srcmap->bdev, &bvec, 1, REQ_OP_READ);
+	bio_add_folio_nofail(&ioend.io_bio, folio, len,
+			offset_in_folio(folio, pos));
+
+	xfs_reflink_read_start(ip, &ioend, false);
+	nofs_flag = memalloc_nofs_save();
+	error = xfs_ioend_read_extents(&ioend);
+	memalloc_nofs_restore(nofs_flag);
+	xfs_reflink_read_done(ip, &ioend);
+
+	bio_uninit(&ioend.io_bio);
+	return error;
+}
+
 static void
 xfs_end_ioend_write_zoned(
 	struct iomap_ioend	*ioend)
diff --git a/fs/xfs/xfs_ioend.h b/fs/xfs/xfs_ioend.h
index df2675d12..fbdb5eb6c 100644
--- a/fs/xfs/xfs_ioend.h
+++ b/fs/xfs/xfs_ioend.h
@@ -13,5 +13,7 @@ static inline bool xfs_ioend_is_append(struct iomap_ioend *ioend)
 
 void xfs_end_bio(struct bio *bio);
 void xfs_ioend_submit_read(const struct iomap_iter *iter, struct bio *bio);
+int xfs_ioend_read_folio_range(const struct iomap_iter *iter,
+		struct folio *folio, loff_t pos, size_t len);
 
 #endif /* __XFS_IOEND_H */
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 74eacabb6..451004032 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -32,6 +32,7 @@
 #include "xfs_rtbitmap.h"
 #include "xfs_icache.h"
 #include "xfs_zone_alloc.h"
+#include "xfs_ioend.h"
 
 #define XFS_ALLOC_ALIGN(mp, off) \
 	(((off) >> mp->m_allocsize_log) << mp->m_allocsize_log)
@@ -94,6 +95,7 @@ xfs_iomap_valid(
 
 const struct iomap_write_ops xfs_iomap_write_ops = {
 	.iomap_valid		= xfs_iomap_valid,
+	.read_folio_range	= xfs_ioend_read_folio_range,
 };
 
 int

-- 
2.51.0


