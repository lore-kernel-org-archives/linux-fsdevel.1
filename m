Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903853;
	b=bwwLkNaSNSFqlwMXu93Y2wmgFtE5goZM+rq5y7NIS+Q+IRoSRVzZe+R3KQ7snNGFRS/L
	 UjXrdwxHwf92PxLZ4Y3G4zuLIsIFRsK2gfz9JHTkO8e0CthMLDBHMxN5QZoexmjanUXSx
	 ANjP0qYEqDdQ1BMRs7shuO1vFig5kkLipGgWpr7kXBKWOyt8Wbvq1qwz9zEbLdqN6wS/3
	 Np5Hj2MV4x8H/N57jVnY6NJwszo9I2phJf5WlAUDBj4k5nIfc9tdIaTwZiAkVM0vG4mFS
	 kxxpclFcSWoj1SyqTBjmlKasUEPGoXZv43KrORx9ydOQu/Hk4O/n74eBkDMBCD33n6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+fTgFNPJ3ZbjpREPLYxpUJYywLYJHple4EF0dauCvpo=;
	b=U1vj9B9vGGeGuKdC/ogqfsD/yzljPHU6jP4h9GNbf62oNyY/ccZcJ0Wfl0UkykbInTy7
	 gh2aiU2k49lPzhrcCPvu/UCpZqDsNu3EO167wi9byQWtu3KtFnjCOwlOOIhEudLLyqtGz
	 B6vaewa/DgDGPR/cNy9HrX43C4gmWxJWuqKASBE++QcRcd+A8b3KKUm572O37ivdI9phM
	 QsHQrU0WUpD6ZjU4uDWTD1LftzoWKUkoHaspXZWSgguJZlGr1NRKiA1eaL7qW9SfI1hNW
	 eR/HsIKQKrgqx2kns8X+Lt932DwH0vUGCti9jIVrJYMsunrlCt4tCVXaw9fd2wfJlzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8wRLMcJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C95160A262D;
	Sat,  2 Jan 2027 15:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8wRLMcJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903853;
	b=0eHcKADvbDi2FKXSDU8mXx14MxmrQ2ylJ61Q2JqnIS802Dcp2vgDBtaxoNT3Ga2NcSsG
	 LOj96UjrUWoRRdiJciUmXcqBzVeTF1XOhKE4bwKQMaWYuHPXORbas30Y981HcNoK8cWvA
	 obuzhoRJCdmct38p/gq6eIz1Hku00c3vAYlCmAUD/VPdE1eTf/hy5/AXIkupmjT2wqLAa
	 Mqwx2n4p+VQRKATdbOy0l/tc6BY18BnpVR24xB+4MzVbDhxvYZ5KCWF/BUyhMFrLq5sCQ
	 N6WobQErK2c6parqVJwKCh0EFyJ5VgzGlmOAuP+mUEfPb8sy20IkyrP3k+LF/Bk+18A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+fTgFNPJ3ZbjpREPLYxpUJYywLYJHple4EF0dauCvpo=;
	b=ogemQmaFokdEv2Ro2JxmMPfsNqXQp0KkGVD+qes3HZ8yIqrvJXQGhnmoQrvSHWD5OKZS
	 B2ms8zM/8EE+bTBoASROn8XjWWiA1OaX1UFre0192Eak6G8hQifRkJxeQhxjFHFxFShEl
	 lbd92AynDfiugGhygHjP9e9XMIrd68zrVycq6EFMVlQ4G/UD6mbkg6YAqIvlhtP/ZeO1m
	 vcqBLtRzUIoZqKZA5yXIH3ZLph68Xttvl2UBjbl/Nl/Mcwkpc2/L2cdjYA/+HPEFn4OIx
	 I2iTXZUqXaDAg8SWi+bJVihCyPrJpEMtCdjH2saF2WaxFljykueYPsuxbhma7jRZPqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB3E91F000D3;
	Sat,  2 Jan 2027 15:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903853;
	bh=+fTgFNPJ3ZbjpREPLYxpUJYywLYJHple4EF0dauCvpo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M8wRLMcJwMAIkdaAgjVLZ7XDOo3Ti+Rt3i6yBy+oaxQNrSGQHTwRQDbP23ILGJ2cV
	 V/NyBlvRmTT2rsPhVb3ZcQPxZ0orcBX0okctiNJDpHLbXns541eQSNuPB6QCAqQVnv
	 4khAFWyxxFKE89pDE+O2x7EnyTKAGmvlQpvYY/EB9iHWwUnv6bC3Pb5yAWrSbkdUWu
	 GUnx+KobbnC6ZbCxQTObsKDZ1WZcpGcZVfolihi1YGlD6LN4N6YmdataBTg0tzK+o+
	 s+/yYZQQtxMU3OLyusOit1yyIXtg38GJhy2B8IMVa6PiJV1GuIKhbs0IDO0UA44u0F
	 Pv3CvB1HB9wlw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 43F3A59631;
	Sat,  2 Jan 2027 15:30:51 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:30:51 +0000
Subject: [PATCH 7.3.y 06/11] exfat: fix iomap mapping when writeback races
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
Message-Id: <20270102-exfat-data-loss-7-3-y-v1-6-8acfe1496b50@gmail.com>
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
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903848; l=1945;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=p4Iu8faTXHntb7BFeMRf650GuBVRvVvNybVI3D1pOeU=;
 b=R1akE6fBMkBDZXJWkVLZRIVKqgJGxY1oOaCoNVHDbs63fX5fOWxwgFMvGwLpdZ2X/j7DWOR3d
 zID7ttgPcLsCMJBUGA52P/HMGi8A+Rq/6+LdGO96UKs3hADfoefUqeS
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
index f07037c33..55d6819e2 100644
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


