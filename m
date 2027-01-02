Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903843;
	b=NbDELKV9+tu+QbVoEkyqOEeVB4kcsRD6vdbXLRva7QZraShbf1YeFHFQlek/L05sYJky
	 XSguigtBzkGpe6YBhityY891jGoycvNsZP0gVSnU8OUPfVBN/TNjCKLt7Xw2wkwDoMxB8
	 gcXYXJ78EIKHROwvVofFIDxzOe0TDynNSAaLHprwRMAdXZB97y2qM4jOkThylcjCvpgs0
	 5HFsqP4Sfl/36m10hfKp2F2Q7VDgshAptOsaTEnhTiKzUbi+lel6pSW0S9/jtgFEsKhDI
	 Nr3IZjhRVilwwArPBqUv1zpoyqT6/s29XEn4nQfNtjIQTf0PEFHTHfXyfHuTZLeCy5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903843;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4d9CuO2OUQs7+AJNvPjASGFfJysM8tDRU5Tf8sSImeQ=;
	b=Eq4RDCZIeD0YeLOJTWzTwiWFdzlMZ6QxmYJyNsr7eGZFVt248SG/r0bKBHoZh6yJOGJE
	 DM5Bub4A0aERz1ZIoBgaufw64Op3+cYLyLmcOYYaAWAsHv4JB9sL8H00s4Rz/ox3/ws6I
	 cA4WRePKXYXhyChhQXhuZxCWXnYnCruDht2kWsknG7ZZEt6ZVWEKBfI8xeKirPqYdBBpm
	 MMAn3b9Db82OmXKOoU8crQj++m5WbRtwP94Up4SC4TEF97sghcPqkW5QdBB6/3FU2axRz
	 lLY5+Afv+URzvYfIHLADLr9wH1IqQurlevXrRXyhDc9+dRvOM7w0VFgbPZGPu4Xv7sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSTpogXK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA2D606A6B2;
	Sat,  2 Jan 2027 15:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSTpogXK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903843;
	b=D8UOPiuHpOfeClNMLPP8NT1iCvNzU/iBKKCZRLLT6UDuoTjgZEKDHv4cBkYpFa5R697W
	 gVe6FcFGsO8C4JfO8ZxNPJ9imX4yb1863kLcnLwlPZVfNYxEnvUQkg+0ydIJBrpZrlpPZ
	 qJXZ2D47ka6/VP52V689E8rEL5R7WusUJeUF4VIlRdatR5YrgWCIT4kePgW7R7Hmi7fvq
	 RxkemfTKt9M02gOV551f1y/dBb/hW7X/S8uBiIhmmhaCBk7r1jkSlD6QQxxArk1tj/pCz
	 nIU2KZF9ESvwgyS5ILagU5GY/WXiJUVVl3JY39aKQCmvq5FngBkz00p4QCzNrKenUDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903843;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4d9CuO2OUQs7+AJNvPjASGFfJysM8tDRU5Tf8sSImeQ=;
	b=ZJyQmg/Cj45OehkIOkCnTdRZZslqRvCfpBK923KwKZ/z15hf+ObKRAnPmMTxTJ0NKxMB
	 Vt+jdDQ9SYy9l+q9qJ41ksBQQvRDp3ffyXms2f0mziy0z/qpbmpggBo+hb9pAfJIuZFLi
	 zi3Fy+WLoxgWplv4ezUhmobXfWCjJQd/JJ7wouwHd0AXOcxm2XJuiJ0Xi5gquCIhYr3uC
	 PIilfv4TwmPAC0+nuP3xebkEuaIh/qZ0UXnnqWJpD2JzXTOntQzFVHbkNzEhXIeSQd0+l
	 tV9gqNvHK+Y1cXpwmEuJtOO1LjgLfrPnL52e0DgZdZklzfWWA4Q816aERHU2igfaqVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48A621F000E6;
	Sat,  2 Jan 2027 15:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903843;
	bh=4d9CuO2OUQs7+AJNvPjASGFfJysM8tDRU5Tf8sSImeQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WSTpogXKC28CNa823PKHZEkVpy5rN2F7Bd+3Zry5/UDfmUt1E9FqC0F08bYFkJo6U
	 Ftx0dnsIjCj1iihCX10/heXS+c6keSY86Yp6RSdwdJgaV6CvniKLYALrLN+uXDFu0K
	 6x7ytq2tT7LpXkxE+JM/LwYB66Pq14tpaQdeVvgn54FxPqs9ieU4X/MBcBfKcoxbYZ
	 4nbYVvcFc4Nwa7KfVy9ZVMcg09juxJSeW0Flcb5v1EOqmdn0TQvup7a4WnPe/6T91P
	 JrJwgD86AvObAJhgVfNtZu3V8+JElUVaOAoFNLDV0GB8LrRhuW0r0/Amh7ckJ2m3Wd
	 UIvWVNoG/QswQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C27605960C;
	Sat,  2 Jan 2027 15:30:41 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:27:03 +0000
Subject: [PATCH 7.4.y 05/10] exfat: fix iomap mapping when writeback races
 with truncate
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
Message-Id: <20270102-exfat-data-loss-7-4-y-v1-5-baf50db3c0d7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903838; l=1945;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=6Ez8jA6q4rly8bPvroFOcFF9zwhj7l3f0aqzSoi+lJ0=;
 b=0t2tz5v1flw8msV1DvPzRichvFxJz6Rvyxl9vhz1XLc/JoPxolfMK8Gpn2D35y0jbsCuObsOX
 eGrUPmsksDtBZy7tE7SOom4dOaF8Fz+DQgLS3aJQpTC2V2vC6Hd9Okv
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Youling Tang <tangyouling@kylinos.cn>

commit 420dddfcd466fadef632380459f8b1710d221ba9 upstream.

__exfat_iomap_begin() reads i_size twice: once to detect a range that
starts beyond EOF, and once to clamp the mapping to EOF.  A concurrent
truncate can shrink i_size between the two reads, so the clamp can
produce a negative length.  The unsigned cluster index subtraction then
underflows, making exfat_map_cluster() believe it has to allocate a huge
number of clusters and report a hole.

Fix this by reading i_size once for both the EOF check and the
block-aligned clamp.

Fixes: 82a81a7352bc ("exfat: add iomap buffered I/O support")
Cc: stable@vger.kernel.org
Reviewed-by: Chi Zhiling <chizhiling@kylinos.cn>
Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/iomap.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index 72184ba22..e1447967f 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -51,8 +51,10 @@ static int __exfat_iomap_begin(struct inode *inode, loff_t offset, loff_t length
 	bool balloc = false;
 
 	if (!may_alloc) {
+		loff_t isize = i_size_read(inode);
+
 		/* Completely beyond EOF. Treat as hole */
-		if (i_size_read(inode) <= offset) {
+		if (offset >= isize) {
 			iomap->type = IOMAP_HOLE;
 			iomap->addr = IOMAP_NULL_ADDR;
 			iomap->offset = offset;
@@ -61,9 +63,8 @@ static int __exfat_iomap_begin(struct inode *inode, loff_t offset, loff_t length
 		}
 
 		/* Clamp length if the requested range goes beyond i_size */
-		if (offset + length > i_size_read(inode))
-			length = round_up(i_size_read(inode),
-					  i_blocksize(inode)) - offset;
+		if (offset + length > isize)
+			length = round_up(isize, i_blocksize(inode)) - offset;
 	}
 
 	num_clusters = exfat_bytes_to_cluster_round_up(sbi,

-- 
2.98.0


