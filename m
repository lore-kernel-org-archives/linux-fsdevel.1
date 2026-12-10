Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911406;
	b=CBhIPCKGTCrz9KcbQFCuUG2k18FGXEiCZSJuG36gZ2gwdMbaAouY4hfuq02knRnOwEV/
	 +4sNS+VzlMMd4oRYSgczZoGPNWzGsqeBcnQ1JY74Tf7KeSAEYmqF7xqkzSv/dcXNVB5Kq
	 gCF2gWfXouzckh/lnxNmZwVST3T6Lunv374n0O9PrVLgnskp7sws2CMn7GnL3JhojFAgF
	 FmU9xN33muvx9ZlhGM3rctkqyt5oB5oqmG/LvjHXt7fc5ZSFdCwC/2Gy3mnib1wFBIiuh
	 1cgOsN/5rLZv/nQVnhvA2Fnw0zv42DlSuxZWsZGPyv/K8dcaLOjtRI5caR4WkLR9jdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911406;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=C2/HUk+4L3cZM6pVPxTdM+pBqCLEZqAzebHvIh2mxPc=;
	b=D5hBYvCMnl/YIJWECn2K6cZIULH0pqpKF5OPorRaHq6cSoF2i4vIMmIAye+PDc6bmwpw
	 mBg282zpzRdexZBz6FhBeNN6hW8Uix6F3dmpJO0HnRNCAgBfTIwCW8o52L3ZX2UPgcIq9
	 TmgS3le1CEoJih/7OT8Eudv0Mz4y2hHQ5GfrOtLE0RTHPeFjAUprCHyXMmnjVBjPUfzrY
	 CZkJdJwRD8FMm+E7I1NjjnoOIWt3EoSkHAzkSva2qzpd0D4pZHvhK/TV12LXABsT0flUN
	 mieAfNbc9fHZAZ7izMZopS0MPqpgwnxr9bWpB2eQpVPNoAX//8IkNBGc04TXGgeTrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f0bni/j4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BEF606A32F
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0bni/j4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51AE31F00A06;
	Thu, 10 Dec 2026 14:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911406;
	bh=C2/HUk+4L3cZM6pVPxTdM+pBqCLEZqAzebHvIh2mxPc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f0bni/j4bG7BOnBYrsLorbl42srJuroI5Z+gScSLaJ0Njeb2sBM31/QwaUQMQSt5U
	 PZAleR3DB9apxNn+0QSBAAbQPcW+GTWJN2+vQ2q8o2r4OQinot7OTC3AFbs+S+GJc9
	 vmFPReEUWb8BLLdO1bOtWR+yfe5pPsls096IwytLoyvTaEO/UrI8ui6u90ux7EHhSK
	 NoIaNvP2csYORmoun5MXgvDdn7/z0EdXKP9EELx2bB5egMd/L6TQGoBLMr+L5jPtmV
	 tTAGn9kpAqsJ2rjWwcxXKH+giJ3QxzF45Q8D/ivGpZ1+4cuNpkw5BvY/H2SpSBJK4M
	 9TjQ1J1NWqs7A==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:34 +0100
Subject: [PATCH 20/32] ext4: use dir_pos_is_32bit()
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-20-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2274; i=brauner@kernel.org;
 h=from:subject:message-id; bh=r7qIyBViTtCbmaC8k0t53AP0dLc9laIPgyrylUinP2I=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDwgHZeyu5VryrjctPzmDfg2VNg1RLQ0ycjA
 ZEYe2An6wOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw8AAKCRCOsFbVPuyx
 LXCCD/9tRZv08wzjUS8V1yDOJS1nC84XtjJhnGmE5kHYZEyOWbVL3sGbK0JCuZWaT6Cqq77hbCg
 clAT7Zh/QcKwAWOwj5PajZcg2GgAvob2ipg+LdD9sl4rX+KCO1e3oFUZ2UOJvqDEjWE+XWUZKVU
 jik6h+cv0BbtLwgwEVQPMBy/hXeXceyyGNSOpzq4XLu7sCwWdujliHFvxbROXXHX2IkmWYPLxfb
 B1cktIjJZLW/kn9ruXWcD+5mhdRWYtJJpWB+UMJ3BNo/4/jJK1Pyw+kfJfxIEDkicgWxXOHGNIc
 kW86X+6CjS39ZbEBgPXE9lefCssnTAhk6Hnc8/Vy+jwD35PEOBC85ux/I8tOLtI+ubTR84HFOxY
 jznoh6w89e+ogpJm/41Rt11D5YFF6kU2uWDJjGR8n8Ck8TAMBkAp4vB8rFmfagqVsoR3org6xSw
 NUgIl3Ug4CGHX1saLtQEmsS0HFZjWQq+TbQtY0ZE1m+CPoJToDmvICFJy2AIActLoUnBjmL6GoD
 cnbwaQmfF0uZyZL/pnaBkHxL1Y+dPAvk5B158lfi6TQ3uY36Inp2led+nTzgmafu1cahOE1AnLC
 sR5tyUyjjue5noLnPOQGXbH3oIcMExIZBuG6bmA+s5scwROyakWw49Q29YvIpB6VvbyK/7LCbPM
 BLQhbK0B4om2PVQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Use the helper instead of the private is_32bit_api() and the same check
spelled out four times.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext4/dir.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/fs/ext4/dir.c b/fs/ext4/dir.c
index 43f4f2d451aa..c82e8e6da2b7 100644
--- a/fs/ext4/dir.c
+++ b/fs/ext4/dir.c
@@ -342,15 +342,6 @@ static int ext4_readdir(struct file *file, struct dir_context *ctx)
 	return err;
 }
 
-static inline int is_32bit_api(void)
-{
-#ifdef CONFIG_COMPAT
-	return in_compat_syscall();
-#else
-	return (BITS_PER_LONG == 32);
-#endif
-}
-
 /*
  * These functions convert from the major/minor hash to an f_pos
  * value for dx directories
@@ -362,8 +353,7 @@ static inline int is_32bit_api(void)
  */
 static inline loff_t hash2pos(struct file *filp, __u32 major, __u32 minor)
 {
-	if ((filp->f_mode & FMODE_32BITHASH) ||
-	    (!(filp->f_mode & FMODE_64BITHASH) && is_32bit_api()))
+	if (dir_pos_is_32bit(filp))
 		return major >> 1;
 	else
 		return ((__u64)(major >> 1) << 32) | (__u64)minor;
@@ -371,8 +361,7 @@ static inline loff_t hash2pos(struct file *filp, __u32 major, __u32 minor)
 
 static inline __u32 pos2maj_hash(struct file *filp, loff_t pos)
 {
-	if ((filp->f_mode & FMODE_32BITHASH) ||
-	    (!(filp->f_mode & FMODE_64BITHASH) && is_32bit_api()))
+	if (dir_pos_is_32bit(filp))
 		return (pos << 1) & 0xffffffff;
 	else
 		return ((pos >> 32) << 1) & 0xffffffff;
@@ -380,8 +369,7 @@ static inline __u32 pos2maj_hash(struct file *filp, loff_t pos)
 
 static inline __u32 pos2min_hash(struct file *filp, loff_t pos)
 {
-	if ((filp->f_mode & FMODE_32BITHASH) ||
-	    (!(filp->f_mode & FMODE_64BITHASH) && is_32bit_api()))
+	if (dir_pos_is_32bit(filp))
 		return 0;
 	else
 		return pos & 0xffffffff;
@@ -392,8 +380,7 @@ static inline __u32 pos2min_hash(struct file *filp, loff_t pos)
  */
 static inline loff_t ext4_get_htree_eof(struct file *filp)
 {
-	if ((filp->f_mode & FMODE_32BITHASH) ||
-	    (!(filp->f_mode & FMODE_64BITHASH) && is_32bit_api()))
+	if (dir_pos_is_32bit(filp))
 		return EXT4_HTREE_EOF_32BIT;
 	else
 		return EXT4_HTREE_EOF_64BIT;

-- 
2.53.0

