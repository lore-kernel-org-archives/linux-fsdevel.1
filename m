Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934004;
	b=t9XBld3bR3rXsGV6PNHIZZtB1R0IhyFjwINKSvcRm6wz9P9wiUxuMjWEs35m76yBBOGi
	 aMF58K2hb9SAxKQWH1rRQiR3s21LStsXZAmQMjF5Oz3KbxroEsK4w1G2Y0sRkX9Xc5GpR
	 0tzbdkE0tXpXuXUVbHsErjFwAoKCqQ3/zhc+LXAH5seRYxT7H22mQiEOkwqo5t/PaS2+G
	 rdzuEVANj1FmBIxoM2oIcBbw506L12TrzCJXumuA1ufjIgZ1zvys3cVU3XlqImx3Qg0Yb
	 sPyWGEhTAW5WcnYDxHb2sxbbyPzpf3LjHYnXDmqAXMvgD7R3l1tp4O6kE4CyN0LizOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
	b=lUAnFnc2ciFW5WR6b3iPt07nNav0tzihpxzS3uwjGlhnfeb8ZyFMw8P93CLsxRVQm+FF
	 lxKbngg51m4c+UJFnxIcmQ7ZkOcwHNqwsH79BliBimj4RMqJfpDfM4AjwJCNfrSC+xmM/
	 J98PEcj02ey/HiOzgz6hKIZS45wWcmFflrA89Q82FV1qYh7e02aMrdpEPnWBE1mGMqot4
	 YkQ2A4f87WSlG2NYsjOp0vY9kcGBRaBov7zIXs3kTBVj9iOOGvKKg7aJcZFdXI1b0qyFG
	 fqwR4lQwJzMlGFfUOohUENOoBiZgDKCsjpZ7Z7dgRXqjdVJilr8rrBdmLo9UJ4iuxKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wG5WakJW;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525CA606A337
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 10:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525CA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wG5WakJW
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso326219f8f.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 02:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934003; x=1798538803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=wG5WakJWFE3Fvc7IXN0wrma9Uoh5kGc1cir+xN9ofT3onMsrmKme6cZk8YLAmgZNPo
         aQzwZPtOWenbmWHinXpGoX/SdS1TOq6a3hzns0mKdf2LOU34hDDVRfPbhPTiirmaSv1w
         5nFfJX4/yc2dGBw593E7+CrUHHEiTMnTHZoBKeXkvKwBoLuWuaTiN5llH/ToJVyujcI+
         TSNjA38RDSge+l78OaApqQH6+I1EPblKiwLXpbk1HZa0Z60cy3Z+jCJu7VJR+x2gAOwu
         0KAovTtaYmwqp+71HVh8poF6kTYcFPdSOF+Vx8Gnd9zA0nEBRDtenJ1vNEkVq0E19z9Y
         UkRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934003; x=1798538803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=nOHy0LZdoabaqfK0QAXuVH3Ic3fCt4Sx8FNAIj9SEBsuGfeyhrcPqIECRKDtDApCuZ
         SnUc9EKAxrRdEvQH63Xo+Fz5eEdJ4dEjkyZS5sKurXGt7YNZOnjbzGp8MMC+DZOrEMWK
         ZrsVW9nokEoE5j26Lz0boW79WW2iAUiTUwaFDB5fyMFqcIROMYQAlurkUzFwceCPAMN3
         kzpnqzK3tpbb9a59cuby1pn/Hne+BEjhXlbZlD1AOg8xHkopcMytunTxNc9ebUDjOKrX
         KPrfk8nOzmXIOVSbwl+9k80L4gNMNqOCGEC+45AO8cfAO/BpX1z/bEubhz3pHGdV+m6N
         JxJw==
X-Forwarded-Encrypted: i=1; AL+hErGv0VW9CGSMIHd9VP+ROhcDCT/VFjegDRrLWb/GXHkXzGjeGuVWo2cQbMksHBoeV8S2jgwBAjB6lIBaVScF@vger.kernel.org
X-Gm-Message-State: AB4q+uHN91DwKm/wn4l6XwwjuQaXYfzUFXUHIbS4v5CGnp1KEaXntlaT
	m3TX28QFB2o9gDtw+POO8VQNwK5LXmv4B7sWFc0SMyaV9qADuGQghyBv
X-Gm-Gg: AZFdTZfkh8dKwcW0b0rtpUqVFNKZw7QNuqlL+0rlRqCTQfuZ9D4gRqnja/J0myvf6Jy
	Ud0eQfVSfVSBLklW5FZP/UVWKXjt7KQ/oT7QIe6ml/wx1zZiD3HeW40iMoufc6zN4idCjxrAYZQ
	PQJB0zZn/5Q1VJgJ1yfRgzz3OURKK6oKKcvBTHdgnbfHdsqDKITV9YGBTQVgO5QTIWpwsJFXbiw
	2YKDYpVmMk4A4feKKqJp5PnbrstI2PFSKHrGpMvYn7L128x2sAphrv/wEjbg03BLOE0cpkpyW9Z
	hghRFPL30ajPbRoLN6fjy2Jhd0Qb6gphJ5CFEjS9++hTZzEkdwIr4kUqTbAZRCBTbGDQ3FcDMRX
	MZ/sm3wZ77Bt9Ib/GTA7kIrhGenscHB7tMnoFquNaHjSM3JI2rRUG+NQlxVVTI2fxThKYafEZ5y
	LIfvyw0HP/ItN6SGV1BLoD0fnpJOE1YuiNOnvA9vHSpVrGx1qdjl5H6MQ05yoRr7tvciA+aMlO1
	ArcTsf4zgm3nED+MZ+miTnv38XapVO8ts2jEZwOYHgnLQB0/e2eara0Wg+aEFZuwGZdioIKn/n+
	bpmiMMgE4yMu7/HeSC6zjKRaNNmRk2CEiPPnQFlto6/KVvtNt5jKjXXLGRk2J5pEeKO8FWT8wWT
	KV/U=
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bdcf80a2f5mr29464085e9.0.1797934002575;
        Tue, 22 Dec 2026 02:06:42 -0800 (PST)
Received: from DESKTOP-V28CTA4.localdomain ([37.111.138.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm288139995e9.5.2026.12.22.02.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:42 -0800 (PST)
From: Arbab Haider <arbabhaider649@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arbab Haider <arbabhaider649@gmail.com>
Subject: [PATCH 6.1] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 15:06:00 +0500
Message-ID: <20261222100558.87636-5-arbabhaider649@gmail.com>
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

commit c882cfcb917c5e203207821297cd920a83bd39bd upstream.

syzbot reported a divide error in qnx6_mmi_fill_super() when mounting an
all-zero block device with MS_SILENT and the "mmi_fs" mount option:

  Oops: divide error: 0000 [#1] SMP KASAN PTI
  RIP: 0010:qnx6_mmi_fill_super+0x228/0x870 fs/qnx6/super_mmi.c:68

Two issues combine to trigger this crash:

1. When sb1->sb_magic does not match QNX6_SUPER_MAGIC, "goto out;" is
   nested inside "if (!silent)", so mounting with MS_SILENT falls
   through instead of aborting. An all-zero superblock then passes the
   crc32_be() check because crc32_be(0, zeros, 504) == 0.

2. The second superblock offset divides QNX6_SUPERBLOCK_AREA by
   fs32_to_cpu(sbi, sb1->sb_blocksize) before sb_set_blocksize()
   validates the blocksize, causing a divide-by-zero when
   sb_blocksize is 0.

Fix both by moving "goto out;" outside "if (!silent)" (matching the sb2
magic check) and validating sb1->sb_blocksize against
QNX6_SUPERBLOCK_AREA and sb_set_blocksize() before computing the second
superblock offset using a 64-bit addition and s->s_blocksize_bits,
matching qnx6_fill_super().

Reported-by: syzbot+6a0633f11d3fb88860bf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6a0633f11d3fb88860bf
Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Arbab Haider <arbabhaider649@gmail.com>
Link: https://patch.msgid.link/20261120220355.137600-1-arbabhaider649@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/qnx6/super_mmi.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/fs/qnx6/super_mmi.c b/fs/qnx6/super_mmi.c
index d282c2c734..cab02d61c7 100644
--- a/fs/qnx6/super_mmi.c
+++ b/fs/qnx6/super_mmi.c
@@ -51,10 +51,9 @@ struct qnx6_super_block *qnx6_mmi_fill_super(struct super_block *s, int silent)
 	sb1 = (struct qnx6_mmi_super_block *)bh1->b_data;
 	sbi = QNX6_SB(s);
 	if (fs32_to_cpu(sbi, sb1->sb_magic) != QNX6_SUPER_MAGIC) {
-		if (!silent) {
+		if (!silent)
 			pr_err("wrong signature (magic) in superblock #1.\n");
-			goto out;
-		}
+		goto out;
 	}
 
 	/* checksum check - start at byte 8 and end at byte 512 */
@@ -64,12 +63,9 @@ struct qnx6_super_block *qnx6_mmi_fill_super(struct super_block *s, int silent)
 		goto out;
 	}
 
-	/* calculate second superblock blocknumber */
-	offset = fs32_to_cpu(sbi, sb1->sb_num_blocks) + QNX6_SUPERBLOCK_AREA /
-					fs32_to_cpu(sbi, sb1->sb_blocksize);
-
 	/* set new blocksize */
-	if (!sb_set_blocksize(s, fs32_to_cpu(sbi, sb1->sb_blocksize))) {
+	if (fs32_to_cpu(sbi, sb1->sb_blocksize) > QNX6_SUPERBLOCK_AREA ||
+	    !sb_set_blocksize(s, fs32_to_cpu(sbi, sb1->sb_blocksize))) {
 		pr_err("unable to set blocksize\n");
 		goto out;
 	}
@@ -80,6 +76,10 @@ struct qnx6_super_block *qnx6_mmi_fill_super(struct super_block *s, int silent)
 		goto out;
 	sb1 = (struct qnx6_mmi_super_block *)bh1->b_data;
 
+	/* calculate second superblock blocknumber */
+	offset = (u64)fs32_to_cpu(sbi, sb1->sb_num_blocks) +
+		(QNX6_SUPERBLOCK_AREA >> s->s_blocksize_bits);
+
 	/* read second superblock */
 	bh2 = sb_bread(s, offset);
 	if (!bh2) {
-- 
2.53.0

