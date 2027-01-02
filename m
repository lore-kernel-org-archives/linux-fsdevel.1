Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903843;
	b=I4dYKWGZA2R8B//rm85EGoVMwUXpMbeyU4GGnpX29Z6A5pSeh0pUpwtpBPKLHN2qVKF1
	 lRC9+aoz/NXJMNJ/X3Nw8rH13UEzEZbIuYU7y7KSHPKpUYB8w/1+RZnW7XXGWwKepF+sW
	 OurJpGgHBs3ckpWiEVA407S8gf+7mOkY3/SK5dgWmxDgUW89tTN0qMX/g5w5b2EAx/EX1
	 /jGWItRm0nKc8XIbMjDmjFp+73UvTr1NW08UmBOKFJ0RTIYjSbdSHKqD3WDZdi6RpQRFH
	 8K2ycTdxLWfc9tZ4Jo6W8WLH1TwhrHgLk5llBlk/17sdCtL33pwxCzKLs0sYXD59p/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903843;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=v+YWOWbeR1ZJCzYbWh69Y/9qPcDuZpRP3eLBBhIVZvc=;
	b=3Y9Q4D3GKSlTvk33jIh9A9bkn/roJqaXAGK+5aoPp4QtUmEuOZgDrmuWzHVr5ASTXSbE
	 HXb1d6MLBGv5++c5vBwnBw8wY6A7u6Yg/xDr+syqpqqjxN4JI9qUxq9ieLg3oP9+AByxy
	 schPYFSd/AF271GI2EYVAREFaNaQvOewI0C0hYWOm8cQZEH8Rz2L2zd0A3wQOVXhRRvgS
	 qauKgq8IS1a+WxxeBeNW34fHJYCADg2mIjHtDl1Qs7jh+3D0T4erVK+wrmtwTJZvUzAm9
	 v2vQXDwyTtbNMQSD+NzduXMtP7v2jbtcSlSCBIhs0+ZsmZ5E0fB0EFFJ4Vx5Io84kGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVZz2OnM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C4A606A69C;
	Sat,  2 Jan 2027 15:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVZz2OnM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903842;
	b=uggt6wvU9VTutNN7UN1cu/Qo1jCVoezTFHSWKczDGRbYzVTa4dkxj6fzBbFiIzZmERxm
	 4prxFtgdymQm+1ye1y9rHJN1n0LZWbReTi5I2F3Y6nSCzVX3K5B9J8vJP3tbYGYo6CGOf
	 HFZ/io1o09seuCSx5/JUQd0lEXoEm7H6UNTz77OoQdZIgatfHl/rcKc6mpPHibmBkuUco
	 WD9ntOHmJQ9bi31/2YKodm8NjowzYQSEwc8jh0yqCVCv1cCpTcAF7+6cfs6Z8HX/pcgr9
	 fWqJbTUd+nlVg8whyhKiGU075v/mB5jWq/Klcs8McFBP0yL3yAkRe7uhID3sMQQTRiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903842;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=v+YWOWbeR1ZJCzYbWh69Y/9qPcDuZpRP3eLBBhIVZvc=;
	b=xvk6oSV738EGjsgz4WkRWqtyldmt99QfmI6VMsh66Ec7iro85fL6aQr+/R+eh0uL+zLN
	 9F0O4AboeYWJ/j9fg0U9SvrtT+ulqhNeAzJE4PxTvzUNCjkjislGHmg7WuLLQYmwyF45Y
	 OQZ+hS83LWWCrn7ztZKDjlG1oWiNXSR7ZK3rwq8OPxPVTJB6/w93H6jx7vnh6mx7zmO3Z
	 8oAjrYQetf97AsFbzeRDS6vqLOfMQYyofb06TOhT9LtBkApiorVjqKRhZ412CFDptYVVo
	 1mYyFBsf1/vZM6s4LFj0aq1TesqBgrHttQTvP4fqQ5ZH86Q0/fELkmSlx/CYWcMUrcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B33051F000E1;
	Sat,  2 Jan 2027 15:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903842;
	bh=v+YWOWbeR1ZJCzYbWh69Y/9qPcDuZpRP3eLBBhIVZvc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PVZz2OnM9hIAWubIxIGl1ba6oFfSxPza76SwdDmQauFJLHwg8kY5X/SPV+WBBk0yJ
	 jRWT8fYT7TbReczxoOzt7f43GhDzJttTsmNvZRkgFVXt3yvOuVHF+0O0ZWhnncgYuK
	 mkJCJWAP0feO1uuYqwHrse06Ls6gtbyBU9e5vKmJgWzfdP6ZlBLynXSqXtoa27UQsE
	 /zjTAt824UG+Gs4NcRaVrtWn+sjE/RK0w7ac7WuSd5XoO/r8/RIDBcGSC5ziKoiQUU
	 QMjATCM3OT7e3gzWWsHJpiQLtItfPkMBQI2TyiBxxMkuhjxiHMwGZePYbVZ2MT3mME
	 dbcLPEqmgM7ZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3ACF159604;
	Sat,  2 Jan 2027 15:30:41 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:27:01 +0000
Subject: [PATCH 7.4.y 03/10] iomap: export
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
Message-Id: <20270102-exfat-data-loss-7-4-y-v1-3-baf50db3c0d7@gmail.com>
References: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903838; l=3226;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=DbGhibUyHfrp+XRGzfy4YosbnX0RfX24zdk2vNP/9Yk=;
 b=hBGl6PGDgKR8yg+Exa6TwGEJIgK0TP7w7YFKxZASTtZf75xMXTkDc+grKCan6yLXTOgh9BPwc
 WdfL8AmwY4KBw3VuqpItt2HYdfqPn7xpe6GtSNxeOkBh91YLEz7b3ID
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
index 256564ebe..659697406 100644
--- a/fs/iomap/bio.c
+++ b/fs/iomap/bio.c
@@ -147,3 +147,4 @@ int iomap_bio_read_folio_range_sync(const struct iomap_iter *iter,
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
index 78a1b7603..066128c88 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -802,6 +802,8 @@ extern struct bio_set iomap_ioend_bioset;
 #ifdef CONFIG_BLOCK
 int iomap_bio_read_folio_range(const struct iomap_iter *iter,
 		struct iomap_read_folio_ctx *ctx, size_t plen);
+int iomap_bio_read_folio_range_sync(const struct iomap_iter *iter,
+		struct folio *folio, loff_t pos, size_t len);
 void iomap_bio_submit_read_endio(const struct iomap_iter *iter,
 		struct iomap_read_folio_ctx *ctx, bio_end_io_t end_io);
 
@@ -828,6 +830,13 @@ static inline void iomap_bio_readahead(struct readahead_control *rac,
 
 	iomap_readahead(next, &ctx, NULL);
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


