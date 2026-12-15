Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304630;
	b=T7XBhlRP8VCe7cjBd2ScJGjukbyhCeFljWWi+I1IbX2N88FDDDTpw4s/2Wd+BgCw9GF0
	 V9Kl71A1NnW/vaYzTpjJEX2wVAbqs6xH/53wCUpYHXAED4XvAGMzkDV4+9upmBLdudKff
	 D4eOdYq9kbn8ybSB9O81xrUZIN0aCbWo55ztm8m902ryO+S7iOEGgsnRkdz7w5bS9z82N
	 CjoDVS1YGdQAEH7kSX2eimnTt0fGEZtvxCInfL+8O6boelGEnJL6DF0IFgZApnRsp3oRT
	 9pwPX+tp2N+ZKJFxLz4mo1cL7O0Q8z0H8Nz2HA5Yk3muQGa3vt2PFxSJ1dXM0O7fU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qpQxZDUTKUKpIIhgttLQ/YfsmvjTkOFXNNoQu3n0+/I=;
	b=XDLa3OO2QT0c/uUlIpW88X/iP5X+s7otR0rcJgyIVSMaN8yBEWGkwE6fEZdz2Q3xZ1vL
	 MmkZbM4wrr14Swf2sy6mmmbRC2w4MrIvWRSsxm17VLTuQRIRfk+XgtkrDixxqiwZoJgFV
	 HN9FYaJeZjbCPlqjUuZSc461ZeNruOZyPsd4AD7YBz+gdabaAoBp5wqFeLovQr7ZPc9I2
	 hh3CF15EbM2w9F11falQH3IMMSUguLGmC1t83cIdHqXkWoMBsMIgTvh0wXSUDZ2zjzgod
	 snDl5I3HAwy/wEecVnbWn/jxky7aOzLsSTJ9toENCndVb0mYuC1Mq//B5lN3elzSK9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irl8P7sq;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576B4606A322
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 03:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irl8P7sq
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a43c0b706so167126eec.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 19:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797304629; x=1797909429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpQxZDUTKUKpIIhgttLQ/YfsmvjTkOFXNNoQu3n0+/I=;
        b=irl8P7squVlbE/Kj8J4ElLVYMCk8bPy3XPxlzzTrA3An9+jOqTmWzlLVOEdjOimSy1
         czMaPdv6naJUqqbSWpGxEZ6IzT5TNPhKVgwnIZPVChn1sFmouhQhw7Vapnz1xSpMiOQH
         3JzFxpjdTj9fyU8l1+U5NoMr4k/TWmq9P5qefW1qSAasO9JDLWjwiLvQZQmPqt2ztVsj
         hhMiqO4O+Xea+N/GH0vsMa0eq2Ax1+MvnRnlMWMO1eKYGrSTqV+CZlXmzV4GcSVh0bfq
         ClamzIK1aD61q9SWs/BfaKdEnbS3zNp6GLf2EfqTRqFh3COWqWgRmXGKHJr6GYH9UehP
         ysoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304629; x=1797909429;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpQxZDUTKUKpIIhgttLQ/YfsmvjTkOFXNNoQu3n0+/I=;
        b=fiHW+gKmlPMm/yAro51SVrYClnyZ/+U2B5asNZijsX/4YSDhvRPN6jqVS+Xu35g7r5
         ls2zvepTy5hmLv06r8ZQQjhrGlFAnYnSlkPYQZ9BahOFG5L9kd5uCKhszMH5i4OqFdS0
         YgEEKtygrZsDZvAHqrGMnvUZlj/c1a1ArRNyUIPu7RF7k6TBASY4G1+qOg2finsTsYTD
         AUyLEKAZ+hdJDjOvvjFM74uqSC5cVjT8bvZMEaGY4qhQKbBEevMb6ysm92fBGo158RAD
         9Kyg4giok23BiefpKswAFrcGXlSDd/gfNtI7fk1gYueFXipr5BA02FXFYrUhJpQbnH8M
         3lGQ==
X-Forwarded-Encrypted: i=1; AL+hErGJsnL5yrz8FcF1invCuDoYmI+Xg2aWwttLcGlXvM3Fz85802Vr4Uc1spz8d5IvXxzrVRLcn7V0k03RNTsh@vger.kernel.org
X-Gm-Message-State: AB4q+uFsCaPUi03IjvSjOwVrfwztnVBKca2Sg1UoA3B8FCTTA7idY3vN
	vjn+lzNZ+L5FGuJ4HhM2z1esOxUDnS3Wgf8991Wrl36lWXQ2Rrc9vrVP
X-Gm-Gg: AZFdTZePBhpAKchQ04KENpflmYP34FxW1sDbdfJ0pk1Opzgi3EW50lcDMGPBL1tXHDU
	bSttfFfgj/EQyFiPJZXwkfx4b1qR/G6ZR9UmCsHMHjPOw3jLYQzclov+iMtYZTTQAiz/KjUz8gm
	JA1gT29fGR1j5qoeCfYlr6D05BAP4POM1xGNzpw29SIsMX7V2ol7FHoqSjob1k4A3yEcg8Rxk9z
	D1cpRlVqmlmTAShPv/Eo+0MIKOaQVGH8suRRGFBKZktfQr9N1VN6JPXjvHPKbHiT0E82uvqFjby
	JekLrL+ZU75fDsOhGMeAqk9xTA+FelMb7nnEw+gqzmS4U2dzQMbHMcEQq1H73JuywSdSPVzPzKl
	ba/4I0pSkgpz9KWyCTrXI5AWpbV8hzt42bKUgriJxDYhjXTg6LMOc5ypHbCB8YrRHj1lpnIqaOB
	serquUOL8M95NEFdfmsJ1LimgYZK+OX4gYDieAwbTK6VM37AEkQ3s+rSzox44SQ+LfoGjbb6T18
	rvbO1FR0K4EZ2xS2ohBzXOSMZY3lYMvCa0a2SZVi7+Op87xSjCM7/oNhzFLNIZfWBFdHl4qYG5m
	kYDnbY7axnazIjLnYzXW54BYXbbZ37QqTRbLDrRYyDFa8kvjJdMM7CtmQZMlnPE0OyZZOh6uyx8
	hiCLTNsCnYQ815EiKKX/d+163oTTrraUQ6/eG5JytbMajnH8yzfBHOIPFcNVvPPQHJWnmzb3O
X-Received: by 2002:a05:7300:f694:b0:386:bc40:1508 with SMTP id 5a478bee46e88-389fc9394b1mr9981410eec.14.1797304629355;
        Mon, 14 Dec 2026 19:17:09 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm1412288eec.3.2026.12.14.19.17.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 19:17:08 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Damien Le Moal <dlemoal@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>
Cc: Johannes Thumshirn <jth@kernel.org>,
	Bill O'Donnell <bodonnel@redhat.com>,
	Ian Kent <raven@themaw.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] zonefs: keep the current mount options on remount
Date: Mon, 14 Dec 2026 19:17:05 -0800
Message-Id: <20261215031705.57066-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

zonefs_init_fs_context() sets the default options in every new context,
and zonefs_reconfigure() installs them as they are.  So a remount that
does not repeat errors= and explicit-open resets them:

  # mount -t zonefs -o errors=zone-ro /dev/nullb0 /mnt
  # findmnt -no OPTIONS /mnt
  rw,relatime,errors=zone-ro
  # mount -o remount,noatime /dev/nullb0 /mnt
  # findmnt -no OPTIONS /mnt
  rw,noatime,errors=remount-ro

A write error on one file then makes the whole file system read-only
instead of that file only.  explicit-open is not shown in the mount
options, so mount(8) cannot pass it again and every remount switches it
off.

Before the conversion to the mount API a remount changed only the
options that it named.

For a remount, start from the options in use.

Fixes: 567e629fd296 ("zonefs: convert zonefs to use the new mount api")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On v7.4-rc5. Tested in QEMU (arm64) on a zoned null_blk device with mount(2), mount(8), fspick()/fsconfig() and sysrq u; for explicit-open the explicitly open zones were counted with blkzone before and after each remount.
Found and written with the help of an AI coding assistant.

 fs/zonefs/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/zonefs/super.c b/fs/zonefs/super.c
index 0fe2d277dcda..ef48b8d65763 100644
--- a/fs/zonefs/super.c
+++ b/fs/zonefs/super.c
@@ -1395,7 +1395,10 @@ static int zonefs_init_fs_context(struct fs_context *fc)
 	ctx = kzalloc_obj(struct zonefs_context);
 	if (!ctx)
 		return -ENOMEM;
-	ctx->s_mount_opts = ZONEFS_MNTOPT_ERRORS_RO;
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+		ctx->s_mount_opts = ZONEFS_SB(fc->root->d_sb)->s_mount_opts;
+	else
+		ctx->s_mount_opts = ZONEFS_MNTOPT_ERRORS_RO;
 	fc->ops = &zonefs_context_ops;
 	fc->fs_private = ctx;
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

