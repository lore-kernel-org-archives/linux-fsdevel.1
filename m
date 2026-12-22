Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933970;
	b=rJ96dDyjAdG4CuEnd6hk64NVW9UdsW6cF6twRVSQPo0g3DRBlBYMtsFXl6sVQa2dZ30I
	 tPZJ+hfKgbE/A0LJvmq7+KIv4iABt3blVbPTzoX6yajcsYIVjrHEQrtihmyWnGOmlVNmZ
	 fGeRtUBg9Fl2xKgcAcmuURE7yzmrPKxFKFiAbmmWVrFwTj4vGI7cOEiDLZBm+gAdOMKz6
	 CWcNV8y4M2tx25l+eadFfAuBZfA79IliztKeTr037RoGAfRf+keAd1JS/LRBEQPJHFaId
	 9LW2fD3voTK4QVUdcYYh/wzXdV2RI5NEcm+eLjPqp13c+nNlkW7BXgHhoRSsUSO+XXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
	b=oi5XfFBqAmeBYuFtRTgkBC1rdnhpDYem+6PlkknOAX/FZ/P4ZUW+gQamxlLi4Nzvr/6I
	 JOBY/4A9XiKuQ4WCFvElac3oJcSP3VbmloCp8QpNXk1AbA7RRhLfCFgIK1P7fiy7QmUC1
	 aXU+mksIvuZvxShioW1HMFWO1rvcXchx7SHZO0L+/3uEEb68mwx6fnhqKMDftuLCjZxHa
	 cWB/CgRvLw1aZdvMPoV/C0OM7VEk3TK18ZO+RS88GSDRL6cczFi8d4kjGx+cauKOMYDD4
	 x+zmLKrAnQU5lCTRk5wKK6ytRSZ5Dj903um2HuOiAa/IqJaRFzhBi6/qfBNN6tdh/bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiFmV7V0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB235606A336
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 10:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB235606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiFmV7V0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso4925025e9.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 02:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933968; x=1798538768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=qiFmV7V0QxKfoUpGsWs3oAXi1z5Qf3Qc5KtnPVXn0RS7w0KlTTk1LpVTMXYzuSkSO/
         A60Paosbpt2om0X+uWwf1r6GkIGOi/AUrQ74+HzzRr3JqRA3CCB7tx3Nws/qTdRlsFJV
         NAh6TLc1pNJ/8w2Std50JumP3yUhnRQTai2hxCAkst7mmuA6hvgIMAKrPYq095TuWrKt
         zivyRWMbxmxmROXchWQDjwKBESoHCmKswIIIu62xIWOwfH5mwH33lA1jViwcHwyhpRum
         PHPVe2WaUc0Avf2Yn+utyT+3AaN8fLsdbM9T/2wNW5tpUcGCiVcbwgYuD0ywRAB1jhoq
         uCQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933968; x=1798538768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=worWCV+o98UkHkFRHAXhxw/PafnX6o4ZCOoYb7UArssNkrWxPUrDmjPc2QL+ihwDon
         KGIn1mqI6F8Qz7IWT5pK6qNZfUX0tFOL+3ASFgKvyVdzgd0bKtJQXoJulIF7RIQ7mGA8
         8xmIipu3EAqf1vhawg3sTnb+vd0QK1u3VHyAgj96dHR10IWmmU3lc5T382cKY8ByYkG+
         /cJJzV/y4vPZBXeu/k+xFpZX2DrGYjz41lIN4vKMOIyJAJW4WY+OXF+YR5iN7sdXYEwq
         sQl959QkdrxJJI9M0OT5b0746GdI9F5O4OANOjLWGXrApLVtw52AIhHrbEaProZ1YzYo
         my/g==
X-Forwarded-Encrypted: i=1; AL+hErFxG8QLqC4+vKUqVpp+w64OKfPrW/yppQtoPKqILAEZZjIxU/oZe9AeNOa+CYp+yNYpre9kM6wJLX45k6UR@vger.kernel.org
X-Gm-Message-State: AB4q+uFG6OsC4HAbFrwozABcKgFeVIfWHBFKOGAZvTvXnuXh27yxRFWL
	6Y88BVpCeVv+YYlzYtMeRi/2rzenO/ahnO4DSF5BJkEYftAWB7autK9M
X-Gm-Gg: AZFdTZdL5nzhKgkKpZVPR07HjKezZdhUcleGexWumalL6sq4wAWc/+9lGT+aIhkPUIn
	6pztbHDSWQX93K2j7mMi13+j8jQzQaC3J9mv8xBywPbNhDz3CLxPk792GaS6Qi9iWeRIloihXKJ
	OnhWUK/U60UECEUEwzoB+wHgMgZ4HQOnrLa2Uqts42xoj2vn0YWvFSsdqmaRs1hKeTehM2wJve+
	SxC6Xencuq+N1Nto0ZVpAowwpOUmEWMUBzjPNO9ICaRgTv9fB2plcHtj/KL8c0zTLdAfAGwRv+y
	Yz20wJVGQ6oMK2BwTcuuEREnbuT6a33kVFt9ruWKvGZIQfk9NuCV0RS+AYu5EoLMgjhyZnPFZMR
	ncAeJ2SsYuWJielHqswF8Ig2WnTKLnRYHo/V6Sjihe4rOKyuLqTp1lfCktgVmH597uuYPHvzuuK
	un5OmaXJM3Su/3Y/82W0V0yBLe+znmL0He8/vKDyZ3RtmpHyWHHCXCOn7JzF3kdXKOYNsfOKMI0
	+eFDR6R7RSrRqgy8ywL1eDiGNrwy8KSHvJDeGXGHZ3hQ4Wfw0uOAIfxkOWnukA6dBY6QO7+Whgj
	5UxpDKEwJ29JhD+8/Ad94NlXbR/YKBLSsDqdeXf6yuzPNlG/ESquSwCeyVdIctS5yuQYzE/AUb7
	Q5Wk=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr29882915e9.22.1797933967894;
        Tue, 22 Dec 2026 02:06:07 -0800 (PST)
Received: from DESKTOP-V28CTA4.localdomain ([37.111.138.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm288139995e9.5.2026.12.22.02.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:07 -0800 (PST)
From: Arbab Haider <arbabhaider649@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arbab Haider <arbabhaider649@gmail.com>
Subject: [PATCH 6.12] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 15:05:56 +0500
Message-ID: <20261222100558.87636-1-arbabhaider649@gmail.com>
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

