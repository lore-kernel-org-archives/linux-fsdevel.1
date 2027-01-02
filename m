Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903851;
	b=Ox6kdD4YXAtYpDHqseWdBuxlsTRYuuUKtWeZqADXc+bzXBTrGp7m6jA/wBmt0FbUUv0K
	 hNDIgsOsZ1fZPSqVLfq6KMCuKgK/PY3BWefcl5dbO7kdn46ZyHmlr6dwFsWJIGykKmEW7
	 0u67zfQ+8yengjax2t+WnxmoZ/rkT8X5MoPHxmjqO7MPvYPx8rzPwtMXz5TfQr+rNCLiE
	 hltKEYzZ1ZKBZQZTOT/KYYKUMp9X2VAwck2hi0T9gBVWCxT1FrbB5hI9edyTlNTvlyME+
	 eXSDln9jUiCbiu27cG5Ck95cqKA5MII2zVOQ3XtrRWgbPukqGqVOKM5gT7TgluBJKsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903851;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0TIYpJGgp7Z+hWwk7GnvxhXSAVP3TqT1VtAkB9N9JVY=;
	b=IChKnTk58upCw0wcy8M32O8UutCMiJ3Jcm/AhPDImoRTZN6j9ihfrc6AEOcR1AOYHWAN
	 guS7IeT3q9sqPeDdTvdq7MHz2kxjdZJjre9/xi0NI4iG7G1zv29GoW8j88SWXbkOb/kCL
	 +OVId956fv5XjKKL+Qir7E/EBylvm5uOjJ/vysursdgUI5GntP57Fr6yn6zeDy5v4aL+V
	 etWoZn6vOmLF3i0gTi9yjNZRdcq1PMhzCPE2IRjGeLF8hpH7PrRIslBUl0a6dWQKTlPLu
	 9PIc0b/TOQXY4XqgT2cIjBCfX1rpuvxtIzcVHMcfexfMsaakSYFVnfVD6qSpRhPFkAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itoGz3MZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3358660A2617;
	Sat,  2 Jan 2027 15:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itoGz3MZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903851;
	b=AoADXnzeeylzvm8eWIlHhHh8vraOUP4zSIFh7/vRttsoSGpyYAPv8HMFKnj4pibTdOru
	 nPq/LWZGhMeb6t4Pp8wRKjqpfkF/TjuzOGXqEs8KYJl/LOBw91/EUkXAGn3DU7ZWy8qwy
	 asOlfNO/pycpncNefJ6CSj7J/vdjbjPGsUi6rNEAQU6vem757pR9oQpsrr0mW6IVI+GHU
	 iIXwxEvWOhfsNRdPZmH6wmykMpEvcR0dF+/t4WU9DFLy5JPHRFeoJFyGBxvh+rCFEJKKZ
	 wHL45HxuvpScAozsRHIcAvlTsMsEYe3YoaXcaj1CN4N08KhVO3rL857klTls7beetVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903851;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0TIYpJGgp7Z+hWwk7GnvxhXSAVP3TqT1VtAkB9N9JVY=;
	b=T5PH10KMS8BnPTwYQwWdZb3jDM+kmKBu7Qj9R9Zv4rUzV/T7Dq2ZyRReBXNN8mIc2qwQ
	 jpLwaWExDkE2f1wkqRWW/YEiJm0wwXGzXQEyXqMuDlc+Kwa6SdLXtupAnB3f3cagYN37g
	 sq2E96PKngkGHOubqvYbSU0iByLogmM3Gs9d+P7JUBdsl6der7BZDPlac3SicZJRbq6tP
	 Xv9S3DigYSYZBLzmbHkn7scrUCzDNXPLMlJaouf47ktcOTJ83y4RtLpastKKGLamuSHe2
	 olXupZHgqGmope5Ww2xiUxk9/kFOxlff/4FzAwqlhxXo7lYqZ/7h82O9Kf51Ew19NOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F56D1F031EA;
	Sat,  2 Jan 2027 15:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903851;
	bh=0TIYpJGgp7Z+hWwk7GnvxhXSAVP3TqT1VtAkB9N9JVY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=itoGz3MZvEg17gc6PY6bomf+T/0Ge4vVyJ6hJTFro8LDDJHHtpqztpUxzaE8B9PP+
	 lAJjPQl/LiVW1O+7VbUik+hqCCYjNns1HPAgp60Fzg8xtONzwm7Ln5pvoQqx1VaECn
	 lB13Bn8ow2PyoMf6Y1p/8+j1Jni7DHK8FiAKC2txirb4tKKxaTUto6j/sQVF/nyw+U
	 Yefwpsofgh/z5tr9d3ezoH5c3D7Ol85Q2K9heCdAd+0X2P0Z73PfMEM8/QOn++f8nS
	 OqG/4haDIliPRe42XsyNShJcHV43+ekCCu80wldwBDz5qEunc/SszL3WIssmicFJL+
	 zeu0dqczck0ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C408559620;
	Sat,  2 Jan 2027 15:30:49 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:30:46 +0000
Subject: [PATCH 7.3.y 01/11] exfat: map allocated extents for swap
 activation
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
Message-Id: <20270102-exfat-data-loss-7-3-y-v1-1-8acfe1496b50@gmail.com>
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
 linux-kernel@vger.kernel.org, Petr Vorel <pvorel@suse.cz>, 
 Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903848; l=2272;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=AUz14izCUqGg69W8R7iAWGq7euXq7VGxi5wH0YJz2yQ=;
 b=s84ZhDuW3Jh9bTVlkok6CZtM4e4c75RLqu+13ATM+s+UsmEY7RkwPVx+9MwyxqoWaMhCAvLi9
 /yx886jU+TaA6nLhPhnd60KxlFbf9+VkxPb/cTSWcnqCb1RH4E9km1S
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Namjae Jeon <linkinjeon@kernel.org>

commit 4483ab85d1e0d934dfc827a828c8b265e82cdb4f upstream.

exFAT reports allocated ranges beyond valid_size as IOMAP_HOLE when
IOMAP_REPORT is set. iomap_swapfile_activate() also uses IOMAP_REPORT
while collecting physical extents for a swap file, so it treats the
preallocated tail as unallocated and rejects the file with -EINVAL.

Use swap-specific iomap operations that suppress IOMAP_REPORT before
mapping the file. This reports physically allocated ranges as
IOMAP_UNWRITTEN during swap activation without changing the
byte-accurate SEEK_HOLE and SEEK_DATA behavior of the regular iomap
operations.

Tested-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/iomap.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index f734d13d3..e50ecbfbf 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -189,6 +189,27 @@ const struct iomap_ops exfat_iomap_ops = {
 	.iomap_next = exfat_iomap_next,
 };
 
+#ifdef CONFIG_SWAP
+static int exfat_swap_iomap_begin(struct inode *inode, loff_t offset,
+		loff_t length, unsigned int flags, struct iomap *iomap,
+		struct iomap *srcmap)
+{
+	/*
+	 * Swap activation needs the physical mappings of preallocated
+	 * ranges. Do not report the VDL tail as a hole.
+	 */
+	return __exfat_iomap_begin(inode, offset, length,
+			flags & ~IOMAP_REPORT, iomap, false);
+}
+
+static DEFINE_IOMAP_ITER_NEXT(exfat_swap_iomap_next,
+		exfat_swap_iomap_begin);
+
+static const struct iomap_ops exfat_swap_iomap_ops = {
+	.iomap_next = exfat_swap_iomap_next,
+};
+#endif
+
 /*
  * exfat_write_iomap_end - Update the state after write
  *
@@ -304,5 +325,10 @@ const struct iomap_read_ops exfat_iomap_bio_read_ops = {
 int exfat_iomap_swap_activate(struct swap_info_struct *sis,
 			       struct file *file, sector_t *span)
 {
-	return iomap_swapfile_activate(sis, file, span, &exfat_iomap_ops);
+#ifdef CONFIG_SWAP
+	return iomap_swapfile_activate(sis, file, span,
+				       &exfat_swap_iomap_ops);
+#else
+	return -EIO;
+#endif
 }

-- 
2.98.0


