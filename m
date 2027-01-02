Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903852;
	b=r/ax3nF7JT9zCQyECt+l9MORVHMggLqTSXByvNifo2GGCsGRHZE/gCzk+0LJ493Q2oUB
	 WusO40vwZMmDMp3/Phm2KykKYHyhQpsaC6ao1gE7z3X9CS/YOF94ZbANrJwliuo1J4cK6
	 L5YP+q53484ZUK+J6u0KpgfkwJF9dJCkq6R6QmzEW3GLwYcD3uMzxBB4If+XGG8AZBLDd
	 ELNkQIeq2i5wQ3TzVQihlf6o1xnW6iZpHHV1NpvOLgmuY4N/xTNX4G63j6Yio0iMZB+1W
	 Cw3Of+yrbScIo3lOZl+broatBEo90LSyTUNLQUCHActxCpzBdBM5nTvI/eXlU7sjkKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903852;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=3fi3t7twFykgZzUd1fceuYvLPS90o/XZuhA4XqEfYiU=;
	b=goj0xPuSl6nmrDhWShNpXsZAbv1t4GDlSuPh2x8torYPZgaWze17snbYoUJTcwjfhUQL
	 XXQ8+n0ailN81T9hczFF3uB1n6Rxog++k13EFwGhq66yefIScbxusVpSmukLhbzStMC+1
	 jZnLhHSDhXlSTSFdz2Wy7TYmp+wIBmb0B4MWMgsqmvhq1n356B3RfdDd4fIIMWuG71O+D
	 aPgwDDJRM6dPvovtKvNycW3nvVfh7dYe8hs7Fo5E04k4kWmqgAGZNeSQrIlIalZ5IvDLQ
	 EaosnlqqBxFJN56UpqjDjsfdfjgYWumPn+sOWZfBulckp+Zhv6jWsiMSDRMy0jinDAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/oa+Rkw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB7560A2622;
	Sat,  2 Jan 2027 15:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/oa+Rkw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903852;
	b=pO0e75Ssq74X4xwq/j9+dtSFkFfPyRaHlPIs2cxsanK68oRbITFws3R3ZZ9YwihOEYlM
	 cxoasphIsXxcaTOADAqxO7JdGV2BtV5ef27aZt62yFCA1nV4K307AvE4V5wJKt+Gea8Cn
	 vuOqWYknUcmGXOxDNTZVV1Xa8zbAQnbxCf5A3GlTiKeVVXcDtn9OX8RWW5jbz2f2XVckE
	 GvmnMaoOqyvFNObnOETz4eENrmedI81qwlBpAFIaFTbYRG8rkcoHEUkMWB14kmaoMcmUN
	 2hKb9HjrmAv7ZBEQXYtxtk30tDpbJtonHVEAwrOMwaA4NeCQDyb25solv8m95ZkdnNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3fi3t7twFykgZzUd1fceuYvLPS90o/XZuhA4XqEfYiU=;
	b=r2zvPHlGIjBXDCbm9zxi19xngDQTefL5IB6/mYw3AheNRa+0myJXb2hjgwIa2SHHtqKN
	 //iklddlDjk/jb2e4+gfwtcLZ9ma7EvMR9yPH35dgPViw3hgu1KtnjlL1HGWnyoYbNRdQ
	 cuVVo2EALSq2wG3epGSJoxQVYZwUHkDUOKQtx8sNX3Solag/Z89VqVtcWUyjcYz33t7Z9
	 6bPCXjACWJg4augC+JUvavSvxWx/ljGVUDv/RV+XeehgTFVctdmib8jTgdfL9ui6ZLFMK
	 bk1KXc1Iw/6ELYXcLjpY15rqjBDgDcOi5UXsUce4BFHbPergwBaoxtG9VtovuuFCcXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E1011F031E3;
	Sat,  2 Jan 2027 15:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903852;
	bh=3fi3t7twFykgZzUd1fceuYvLPS90o/XZuhA4XqEfYiU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W/oa+RkwVsL6Wm+DMRvGB5FoLsGu7cIo+ySu2hJjEmTuK2nVRhhph5SrjuT8NVbaW
	 kS718O5UpVP/oaF8XMdZY7lnFGX6pDghE9AA2TLWAIDUSZUcYxe2pCbsEzzSrbdhgz
	 t4tfYlQrEaRcQkP4mmo8f7rmhH0cxV/BiLJXI7Xdv9j5J4e+Xa/E3Vao0OrSmQIoQa
	 g+ubans0WYxtvQjWnoAfD+7qe41ShVMCmkNmtyPdUJtlxE8u4BYKOWhdb2R5PUJUDU
	 F6pfvJMsZM3AI6JR7vCpZpSVnw7WjHR+r6hxl+WW+sY+xG4/3SMd0erx159R70o3R/
	 f7IX8jpub9cnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A874E5962A;
	Sat,  2 Jan 2027 15:30:50 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:30:49 +0000
Subject: [PATCH 7.3.y 04/11] iomap: export
 iomap_bio_read_folio_range_sync()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-exfat-data-loss-7-3-y-v1-4-8acfe1496b50@gmail.com>
References: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
 Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903848; l=3225;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=dzIUj8g/95sfsDCJsZQr6enrVdMrm9xBcVyai2mBFI8=;
 b=8jaJ4A8mSMzjpf3lbv75iE0W4HJdt6ijMNLUUxOQS2DplCi1jqkxlCB0as/09b2KUEwaxkXGh
 Zj9tpdMuQhVAuBNQgbmTWS4RlzFgpWyQGR6V/ihyYyxUvRIzqn2vEgl
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Chi Zhiling <chizhiling@kylinos.cn>

commit f9966914f69aa7ac14dd953a71b2b58ebc3b34f3 upstream.

Filesystems that provide a buffered write ->read_folio_range handler
need to perform the same synchronous bio read as the default handler.
Move the declaration of iomap_bio_read_folio_range_sync() from the
internal header to <linux/iomap.h>, together with the !CONFIG_BLOCK
fallback, and export it so that modular filesystems can call it.

exfat will call it from its own ->read_folio_range handler to zero
the stale bytes between valid_size and the end of the block under
the folio lock during buffered writes.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Link: https://patch.msgid.link/20261116085752.3908082-2-chizhiling@163.com
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/iomap/bio.c        |  1 +
 fs/iomap/internal.h   | 12 ------------
 include/linux/iomap.h |  9 +++++++++
 3 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/fs/iomap/bio.c b/fs/iomap/bio.c
index eed19277f..a79534e96 100644
--- a/fs/iomap/bio.c
+++ b/fs/iomap/bio.c
@@ -189,3 +189,4 @@ int iomap_bio_read_folio_range_sync(const struct iomap_iter *iter,
 	bio_uninit(&bio);
 	return error;
 }
+EXPORT_SYMBOL_GPL(iomap_bio_read_folio_range_sync);
diff --git a/fs/iomap/internal.h b/fs/iomap/internal.h
index e69b3ac02..4c9a720e8 100644
--- a/fs/iomap/internal.h
+++ b/fs/iomap/internal.h
@@ -29,16 +29,4 @@ static inline bool iomap_bio_has_room(const struct iomap *iomap,
 u32 iomap_finish_ioend_buffered_read(struct iomap_ioend *ioend);
 u32 iomap_finish_ioend_direct(struct iomap_ioend *ioend);
 
-#ifdef CONFIG_BLOCK
-int iomap_bio_read_folio_range_sync(const struct iomap_iter *iter,
-		struct folio *folio, loff_t pos, size_t len);
-#else
-static inline int iomap_bio_read_folio_range_sync(const struct iomap_iter *iter,
-		struct folio *folio, loff_t pos, size_t len)
-{
-	WARN_ON_ONCE(1);
-	return -EIO;
-}
-#endif /* CONFIG_BLOCK */
-
 #endif /* _IOMAP_INTERNAL_H */
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index e9b766477..3b68c1783 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -772,6 +772,8 @@ extern struct bio_set iomap_ioend_bioset;
 #ifdef CONFIG_BLOCK
 int iomap_bio_read_folio_range(const struct iomap_iter *iter,
 		struct iomap_read_folio_ctx *ctx, size_t plen);
+int iomap_bio_read_folio_range_sync(const struct iomap_iter *iter,
+		struct folio *folio, loff_t pos, size_t len);
 void iomap_bio_submit_read_endio(const struct iomap_iter *iter,
 		struct iomap_read_folio_ctx *ctx, bio_end_io_t end_io);
 
@@ -798,6 +800,13 @@ static inline void iomap_bio_readahead(struct readahead_control *rac,
 
 	iomap_readahead(ops, &ctx, NULL);
 }
+#else /* !CONFIG_BLOCK */
+static inline int iomap_bio_read_folio_range_sync(const struct iomap_iter *iter,
+		struct folio *folio, loff_t pos, size_t len)
+{
+	WARN_ON_ONCE(1);
+	return -EIO;
+}
 #endif /* CONFIG_BLOCK */
 
 #endif /* LINUX_IOMAP_H */

-- 
2.98.0


