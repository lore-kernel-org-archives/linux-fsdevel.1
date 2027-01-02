Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903844;
	b=pbLSeF7aDTZJm7hxSz4cfBqbm7X8F88W6wnOSQkcBQwUQx/+M5jEIp2PR1L9PsUy7lMd
	 csASahcCn5k5I3VjBv15dYOc+A0RSALTLlY39PZmCdscew14QjNDeOfvCV6zJm4aJQEg1
	 rnGWp2wR2R4FOCgWvIcvnfWUzFPu+kj8HF3iAX88AweS7wOei9JkUfqFA2GHhxF8E1Yyc
	 G574aneOjfwmBFEnDgOTddvyB7XDedC2Usu+VCed1MQSqIUdPRsRPEyQPUTvv9D+kjlj5
	 +TnI9pJIhcP7gRaK67VutvCUwZbxqumMpH4JXniFvNZjAyx3zK/WRGIMTJlNLJ97H1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903844;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RothxYbCpQOicS/kkR+C4IifmBh4/YsTIUnsD9CYsPg=;
	b=yRruEmx51b8MHTJ7a16MctJZ++p2FfsaDGkqfgHQkwxiOuskokA/AB2mO+DrUDBtYn3m
	 0SP7eAygfUpoTQHjK94MnVb+dcYDyh2JtXJYoU1L1p+v/S1+8h+ohmKWLE9fr27KxaI6R
	 VMQdOt3qLozhINEIBIRi1Rk+EfyIlho9rRLJ8mzXUtptQSedTNPZ0135KYcgJ4eYG9VXq
	 lfv7qN3Ljte2B/NUlLMlajrmQMP+jbAj4S2dKs1hs3T2o2GpypdTR7hvMPp/81bN5zSHC
	 /SoA36MGblHtyAxHLR3Aj6XiilGm1PFoOBv43Ardzbv22s20t7ykelQv6wllhVyJSew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsQkIFvv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DFC60A2602;
	Sat,  2 Jan 2027 15:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsQkIFvv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903844;
	b=iAXOGBCrxgUsDwrAxsr3AKKAQm7YDn0+6mKtdpcnEj6FkzINALm5Hm/Did2bIDNsOFBT
	 Pq9iotX7SmS8SzGSMQMHf7Ib8KQk4ntlso3SK9ncogc1zYK49h6ZmVmzIkSmo/3bfOLZh
	 bpJGgOnLOnQHMWkSnMnfKcgRsE23vK16EE2Ex+nlmwIELkgvmQ6xZu3kdxGIi2WAy+9KL
	 YHo52vW+zyBo0cGIZUbBF4iFq3YwiUaa17O7mQKusntof4xE7DWlZ1lfnAa0d+35teT3a
	 n38ttmdD+tJK9xmREEp9GRuODUeMoE4/Cj+CeKq03FNUr1w36d1wep+jDjZKbfT7q2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903844;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RothxYbCpQOicS/kkR+C4IifmBh4/YsTIUnsD9CYsPg=;
	b=hWiKRMVwg5R0Yk8QoK7PBvvDIj4dA5Da3U/ImLRG76PDTxATD/tRbiCf52/fUsxOJvZB
	 PdvpgwNLWG9j6EpUp0Qbb6178KBzkytHhY3ovTJMAlbxz/AUAE02vFc4n0HXCpazUP10Y
	 TzEY4xPQTBrxrA85l22/sGSHRwkLZ+bCvr/C+7Wa2ccTCZTFpATE+SOcoIEB11O2jRN++
	 Kku1I5U3JgOJO1eWSJI+7qlvuM1h3HwTKUcTYldg64Ykz4PNPWxxujWl2bLRDRotvcTxH
	 ABm+TDgmCBPxngL9boL4AiGnhIX6X5Ckfk0dwwBR9tzbLVTSIhwWqQhZKuy/NFHgV4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5BD971F000EC;
	Sat,  2 Jan 2027 15:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903844;
	bh=RothxYbCpQOicS/kkR+C4IifmBh4/YsTIUnsD9CYsPg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QsQkIFvvhi+O+XNovkzkGx3GqtJweQ1+j+xNAEqmZ8n4kZljlK1Cd8rTJnbFMu4YR
	 9t4pSlfJ1ivUGb0YWc2pz2+CUyLRYbtGW01hOSoIzTb+qkT0nUHN7Na8qYHt8+y0Ej
	 wp+EQwrqc0nzq2GPw+zP9QGLeyopnHTg7SxX2xJ4ArVzHBSzuLSTfhJ11VcAlZXid+
	 OIww7shm2wGilNTr7jeEx2dnzaVVNok5lrsYB9sKiszBCCO4Ck4sDu+DJim+X8qdCt
	 +CiQMnKXvcRstRyxIj6Kdg/durzInoyCtdZsRgV3CekK+vdgnj0Cbe5K2v6PRhM9yk
	 oZl2mxxqD5mEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D782D5961A;
	Sat,  2 Jan 2027 15:30:42 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:27:07 +0000
Subject: [PATCH 7.4.y 09/10] exfat: serialize file expansion with mmap
 write faults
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
Message-Id: <20270102-exfat-data-loss-7-4-y-v1-9-baf50db3c0d7@gmail.com>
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
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903838; l=1747;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=5ngDo8tz9pc8xqFZdPqffrddNlA368SPcBkqRY94bvo=;
 b=UHeGnxbHPDUxPx1Boqojd0ntsGNJr2T1CBa7yqTZzfgA58dtzTNpcUypug6ZbEFyUeUvIXlEI
 mthsRLpSvkBDjgTrNqX7ulHJpTVP9MsbIJ5Cq4LzgYVg9BkF2260ZnM
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Namjae Jeon <linkinjeon@kernel.org>

commit 6bc2fae669e3ab45ffdcc6a48865bc16da3018d3 upstream.

File expansion changes allocation and i_size while mmap write faults
can initialize the invalid range. Cleaning only the old EOF folio does
not serialize the whole expansion with those faults.

Wait for direct I/O and hold invalidate_lock exclusively across cluster
allocation, EOF cleanup and the i_size update. Apply this to the common
expansion path used by ftruncate and fallocate.

Fixes: 98431d2cd1eb ("exfat: mark straddling folio RO and zero the post-EOF range")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/file.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index d19c38b78..f82fa55c1 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -81,7 +81,7 @@ static void exfat_pagecache_isize_extended(struct inode *inode, loff_t from,
 	folio_put(folio);
 }
 
-static int exfat_cont_expand(struct inode *inode, loff_t size)
+static int __exfat_cont_expand(struct inode *inode, loff_t size)
 {
 	int ret;
 	unsigned int num_clusters, new_num_clusters, last_clu;
@@ -158,6 +158,17 @@ static int exfat_cont_expand(struct inode *inode, loff_t size)
 	return -EIO;
 }
 
+static int exfat_cont_expand(struct inode *inode, loff_t size)
+{
+	int ret;
+
+	inode_dio_wait(inode);
+	filemap_invalidate_lock(inode->i_mapping);
+	ret = __exfat_cont_expand(inode, size);
+	filemap_invalidate_unlock(inode->i_mapping);
+	return ret;
+}
+
 /*
  * Preallocate space for a file. This implements exfat's fallocate file
  * operation, which gets called from sys_fallocate system call. User space

-- 
2.98.0


