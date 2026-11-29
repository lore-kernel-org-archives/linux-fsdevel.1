Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960393;
	b=A0pzOOP2Bt66X6g/C0lGkhTyxu9jgw99j2gMFzgopYBUHB4/a7OuWre+sEoIfJWz77zY
	 8t4G8pmJb5TqNCqkPAb5Jyx/Fl+e1+nDYd/jvRJYQBhF31Y6PwZH4jo1n2cDtOPUyypZD
	 lmzmEZaa7Iux6/lNKl7VW9k3ubEgcBnBMDJJXR0HlJMH6jPLvKPmquKeheyj/YkR+Z8Hz
	 t0pRvGBMaO59fx8FQNeAtlfgBk9yvoH4VvXVJ+C1A/OJZv6Rx1CLdRtGxFInWHL2t44s7
	 /ha4FbCbc/Nk5vbiIQKi4ysXa+1s5n9J+X4U+VqPM6uuWsUDfAMv87sLsluUrrodKlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hd886ewhcIGblN5lqGEujwhE7FiCd/dwRdIaN1TtJ+U=;
	b=Rg9nvUTAny94RjnSKRBB1mF/Y3sJSA9CsIl5ZeCpptMqfIYtcI6cELgEDneB1eux2wxN
	 yj2JXM2WTalzYpUN8BwLqug6RKhdOlO5PzRDdZV6rx4CRSjleCLfu6R87Ucif3di1ejyg
	 hJ3fmBlMneyEdgwV8z2pE5znrq8TS8z28Fzn0NkwVnju2sJ9sJn63ubkq93HYn3wOT7A0
	 K2Nfiamwl0dKA4Nr1s6oWI9hV73fdF1efVWKCYS2FUxX2KQaaVdb3fYhdX+mbQibiAcHu
	 EKSJcw9zFOnT7FGp1xgffNV7iju0hB1GWog4TgxOnXqYvK1VwqSimhVIl8e0a5kwbzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q+zaHmaY;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA49606A31C
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 13:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA49606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q+zaHmaY
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94961d90b79so973810185a.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 05:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795960391; x=1796565191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hd886ewhcIGblN5lqGEujwhE7FiCd/dwRdIaN1TtJ+U=;
        b=q+zaHmaYUIMPtW3upcg7wmbfS3lVAmL1L1FI1nfth92IjE7ffPBvAAlvpqjQH1tf2w
         7r68uLKyeoJR4z7aOfdlrkjv6lFUyXmBsFzQJ3KI1vh4vy/mapekVHV3YT7twPbg6/A/
         eJEaXleFoYJaDpyDn27PXVXPRG/LZjQQ1AxZ8Pm17AO9T+TlXJJazTajLfCaMUz6DUeM
         on8PTlwv+SAZ3pyapMNfw85UEcyOjDrBs9mQhmMgvjVOcH7ZeJk+FIC7BuydXVIQnrD2
         /qu5QIUh7TgAiS0CNlKEQqM7JBpxrqx36RHvoTkIq+IvM7e90c6Y65zJpreouKme9jzC
         Bd4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960391; x=1796565191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hd886ewhcIGblN5lqGEujwhE7FiCd/dwRdIaN1TtJ+U=;
        b=cZcmI4TGsQkttn6HqiRlkYJA1RJzhuxyG5qcT4Vrp7m+LSGHr0GsZg7F7jUB++bKJu
         P5pJYMujgSOr7w2yJiM883fGnmBC9an3Jo2avYJ32xuPmBaEs+4wJlSLRxYmaVvuy3FV
         roY8pPMe5vEGMVb+uV4N41jewVKG0W5mt4cwbr6evj+nbovV0LJmv6I5vJ1WbeCs7AmI
         o6ifAanBfnvkRx0umr3jyWzxq1bXKKaq8nUZcJExx2jLBkHreEZt4ENhpS3jJfERpnRj
         WvFskjdcVaq2sml47xeNHKBLItqkiqZakbLsH1dKsHqNlojKV2D1hwarl6wCFkJLNlyK
         Qa3Q==
X-Forwarded-Encrypted: i=1; AL+hErEothWwDjNTnA4wcUpREmbDN4Rk3MhWzBnFqMhpoYplk1FJ9668vNRXcR4m5G6tCq2A7znGzGvQWyZGIDAW@vger.kernel.org
X-Gm-Message-State: APuU4Z+P1mi8ZKqpSfCeC2U2h6q1U7E1N/mHNA1AwG7MhVjbd0bY+dGQ
	oWyFjuQvrisDQslgza2x5sCeoVQP9JQ6lMPkPbehwpa5IqokCIhXGpB3N2XCA8IcCP8=
X-Gm-Gg: AZFdTZf0DJsXqtNTtL2LDD/lKz5HNZciNXMOeon7YBO+9xd3BrWgnK9TxQJapCRma6H
	MCuLKQQtj+OE5w22d4HW9yohuitLBIrQ5i0EWpT1JNHc+OwcnRqkYDTEjI5BaI7A3Pk5Bq+Dtvx
	qLIf6yBbNZhgSsKnd/IM6U8Rtyy1u2SxSpY/KI34scIsR/1c0pkFDZuVWb58PmgqlQLMHtMlNu4
	/3A/bOd3lqdkYzWSnhkZCjid12TjeiJopxMwNB6vNvdu/OZCMAGWmv0dvhByMBNQ9nahMv6VLyX
	3EE1QaKXPQLKFT9wOvdYL/AehlaU2X6kFyyD4ErETwNgvY9+ppJFuFbO+F6TjKj/59ESZ4BNjLv
	uGAiSSZQ0Hn0Pvi6oY3iTOPmiKITnQbNjV+pbcfJa5KZu2jhAu9TSugikdncLojb3TPFnliNCqa
	RVvYqLUlXD5TPeP1waIWSxc86bVBj7uvoBlEH4BCVKHsXsHyQS6lHFsHO248cH9jPPNcLQVJmAS
	RYoi71cEu5aRmHYY9fI0i1lmc1hdYEQ+RUBMzMcbmXMCYqJBP33TOfpbZjH449xBOFt1oEb61uJ
	MoFR2FscWFcBjYxq5qTwmYOfU6MU8V1UtpUdWyA6TTAZZ9HLmqKKPhQzq6BVAzQEcbCHn63PPoH
	CIr8=
X-Received: by 2002:a05:620a:4146:b0:949:6841:60d4 with SMTP id af79cd13be357-949ba95e5eamr5414257185a.24.1795960391365;
        Sun, 29 Nov 2026 05:53:11 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca6a0693sm2064327785a.20.2026.11.29.05.53.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:53:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] exfat: reject cluster counts above the exFAT maximum
Date: Sun, 29 Nov 2026 08:53:09 -0500
Message-ID: <20261129135309.80871-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

exfat_read_boot_sector() adds the two reserved clusters to the on-disk
ClusterCount without a range check, so a ClusterCount of 0xffffffff
wraps num_clusters to 1, and the FAT length check that follows uses the
wrapped value. With a crafted 64 MiB image, a read-only mount got as
far as the allocation bitmap size check, which reported a required size
of 536870912 bytes, before failing.

Reject a ClusterCount above EXFAT_MAX_NUM_CLUSTER before adding the
reserved clusters. This changes behavior for images with a
ClusterCount above that limit: the mount is now rejected at boot-sector
validation.

Tested in an arm64 QEMU guest with KASAN: the crafted image now fails
with "bogus cluster count", and an ordinary image mounts with and
without the patch.

The issue was found by Claude running Quality Playbook, an LLM-driven
code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: 719c1e182916 ("exfat: add super block operations")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 fs/exfat/super.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index 4943cef977418..762ebd14cb43a 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -444,6 +444,7 @@ static int exfat_read_boot_sector(struct super_block *sb)
 {
 	struct boot_sector *p_boot;
 	struct exfat_sb_info *sbi = EXFAT_SB(sb);
+	u32 clu_count;
 
 	/* set block size to read super block */
 	if (!sb_min_blocksize(sb, 512)) {
@@ -514,9 +515,13 @@ static int exfat_read_boot_sector(struct super_block *sb)
 	sbi->data_start_sector = le32_to_cpu(p_boot->clu_offset);
 	sbi->data_start_bytes = sbi->data_start_sector << p_boot->sect_size_bits;
 	sbi->num_sectors = le64_to_cpu(p_boot->vol_length);
+	clu_count = le32_to_cpu(p_boot->clu_count);
+	if (clu_count > EXFAT_MAX_NUM_CLUSTER) {
+		exfat_err(sb, "bogus cluster count : %u", clu_count);
+		return -EINVAL;
+	}
 	/* because the cluster index starts with 2 */
-	sbi->num_clusters = le32_to_cpu(p_boot->clu_count) +
-		EXFAT_RESERVED_CLUSTERS;
+	sbi->num_clusters = clu_count + EXFAT_RESERVED_CLUSTERS;
 
 	sbi->root_dir = le32_to_cpu(p_boot->root_cluster);
 	sbi->dentries_per_clu_bits = sbi->cluster_size_bits - DENTRY_SIZE_BITS;

base-commit: bb13fcd7f4385fdf64340e5561a26bd951bc3d78
-- 
2.53.0

