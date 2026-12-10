Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911408;
	b=pg60RclXTiNVBunGwezbZW2OnMBe2kwREwYoLVd0K6O/ORZS9xaXaE8IshaiwhSlyZWb
	 QGnyCkv+OTCNhjNfoxe/T6hGhQGdRRX5C3We91IP5CJ14ziCc5TsabMTAH99S8P6pDjeM
	 QeOoELLogA+vYHhPI0lecviQaaxwVzeNcW6QpBscHIudORDH0DqAApmCMqXdlJ85PyAZv
	 ByyeDYqRHe27pWuszwnlP332ZzD0RYPcVPC/d+rumirXUwfWn4w5Zrc+vFYFOo/7m2rHt
	 qJQXqElM1zpinLo4A0fLBfn9nrMYpk2+6z1f5kk4Dk9T7KLdOcCVSjQVcAG1gypsDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911408;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RTFpQhpMQKjLKP41kzpusmlvIJQmu0X8qbwPw5ve1zQ=;
	b=lpyBvptagdZ0/6mI0cfbO1PJ3fEFgbev50tvyWYwiITBrp8Z4zWAPQ39iXjRpZcQwu+2
	 7fHE89uHMxdg+k0mc0b6dHnqRZ/N1Q7xz0AmeFUGyDjYIlzwrc9Bflnmx0lBiKKw1EX40
	 L5kr5lSFRKwimXDoYjch4HmLe4Azd5iaiOIe7L5B4ewgixRUZUDtU31A0JraiYUzxlu+V
	 z7QGceOwx+sr/6KGaOw61WzEliZlXER1uXmRQ3amZALQBWNdpa64pdHx/4GqwDiezYXAh
	 rzg5wHPozTibK6q9VR3QwKtEI5e1d/LUTBOQShhBAoD7LXbmz/txpEvSMpJu2OMuhDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyWcth9Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AAB606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyWcth9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D57E1F00A11;
	Thu, 10 Dec 2026 14:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911408;
	bh=RTFpQhpMQKjLKP41kzpusmlvIJQmu0X8qbwPw5ve1zQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YyWcth9ZR2/u/GDpFE9InrGLYJZHxX6eR73QGl+ljRX/jXSYdfvn966JIWgOFKrcd
	 wDLUkLT9b7tDneEhB+/a7P67Uk0kYzcIPB/kJFUJ/Q+2f9vpmvEpM9mXvmWlkht1Zz
	 zEmebqOkqcCjPm6I85c9aedvR30SIknCJVwLKBw/JpIjdh1QGeDQqofOoztFvZyJ5+
	 kiHe1s1Us9tx5YAY1lbQTrr1HyxByRYP/Y4wA63YGkhRojo/rQ4kb3UY3SqyfpuYuA
	 UTITVurNihZ+YXFVWZ0gbebl9rxfPoNhUz7iB8J63JbBkzNqQMsF24RlcMf/qIw91f
	 5+OAE7OZ7U0IQ==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:35 +0100
Subject: [PATCH 21/32] nfs: use dir_pos_is_32bit()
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-21-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=984; i=brauner@kernel.org;
 h=from:subject:message-id; bh=njtHYIBB0Hw/toqPF7Mum+dXSLUJRqRvo+cc2ClUd4c=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDyd7UHzS/5lhNuyWpF6TRvrIHs+fw1O1+O4
 570hCpb3ZaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw8gAKCRCOsFbVPuyx
 LYmDD/9xkgOZ2JjCg8NR4Hwkes4p9dpN4+tjX14RZFHEqwbWVMV4kOnI2jeTx6ikpBhzXrtx3tR
 EcjFK5xCGfeyHtnjJXHMLB0vSp4qoe8Cc4pm9TSvOK/Qd36ho7gsd3C61ubaZIQPRoURwu60ntS
 AboIuQn2b1rVOegRyLMskBUWCdj3ClFsrWD7A1I0/1MaVcndsPTD3rp6/Oi27+rh9ZWUbJITS9P
 6Cw8iBUucVY1wJ0D2IjJYe8jXVOiO44S68LTNfgJRiTn3PZfqykhGV6pBZU4KN23DB8TJtnQWwM
 bRXBR8WMdWeXSFbNv2Y/2FSIeQpMS/vmU6TXUEq2OsbkLHnLI3d7+tGAe43bz18DeMw+rXDkVUJ
 DZQ75lDu1TVlj4FJKZid8AOh45O+Q/kAtO1B0/QPEQMTv5A12yKWZ8vhJpoz29Jm6H539MJPhE8
 Afzs/pqU0o0YmGO3V6msDrKiP/4jUAP+BvaXDFBR/XkhDjNGr2JHQVlcAQNQSbK35iDRl7t3nkT
 RWXYQ/XvOcLUtRkbwJyvGpcYT/a8WIaEia5qX5B5JrfDQAJMVgE5xsyj+HeXxLiHJfVZYr1OKUe
 3QA+ARV33RexrW2s2ArUdVWFcSiKfYJpiPTBGiuRv1hwXi1U1vaRJvMFIyZvl4+KWo+nN0n2U1f
 xE/thIed7dBo2Fw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Use the helper instead of the private is_32bit_api().

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/nfs/dir.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948..8ea0cbec6aa9 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -457,23 +457,10 @@ static struct folio *nfs_readdir_folio_get_next(struct address_space *mapping,
 	return folio;
 }
 
-static inline
-int is_32bit_api(void)
-{
-#ifdef CONFIG_COMPAT
-	return in_compat_syscall();
-#else
-	return (BITS_PER_LONG == 32);
-#endif
-}
-
 static
 bool nfs_readdir_use_cookie(const struct file *filp)
 {
-	if ((filp->f_mode & FMODE_32BITHASH) ||
-	    (!(filp->f_mode & FMODE_64BITHASH) && is_32bit_api()))
-		return false;
-	return true;
+	return !dir_pos_is_32bit(filp);
 }
 
 static void nfs_readdir_seek_next_array(struct nfs_cache_array *array,

-- 
2.53.0

