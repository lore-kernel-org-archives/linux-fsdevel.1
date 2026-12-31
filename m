Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700654;
	b=PkR1uGCD3r4eTgGgrSKYCUFFhh9Qd+RYwnYxYsE4h5mYY0XxSEZvK+DPimS4WiScvXk6
	 WC4vR5pPG9J5G8tGrNfc860dQBbD7tKnHRyW1yxtUXVQ1DBp5bsu6WBZ7dtgfeg2eiNH/
	 9PIiGP9ea3KeCQgg15LvjcfeeVuH0NTswrE0yafN1SrIf2Q9gE+9TR4IrD/Um/15pdKiT
	 tpnRtmWkPgNIukhvBQdLQ+mGVsH9F+YnT0lY7m6S+mlzdt4aBt3EpyazPRYP7xdOQcZv6
	 uvWaBCgQ0arZX2z7H93AaZv6mbF2m7IZsto7nfHIMRSf9qSk54fOyC6swr8Ut+j95RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G+Sp0YNlEtBhxBbOGzs8NlYrEPCQfGi1cicDH+rJedg=;
	b=xZNjtDonjdM1/yaZTd7EFSHQLdbZnTF9Oul8KwcZdPwRJDnk8G7rrVplLRAtMR6rU75m
	 GRPhwYjxPKBUA62z15/OpujFPdvP5mJBW/ksmMH/lliTy2eh5qKm9wml4bXhiKw1i/lWl
	 LSd+p5w53LpoZnI91T0XPXT8TfBippOkYcOUNi0a0mm3+pw/JTG/fkhwbyce79M/5tEpO
	 CZ++SIpPa4/sIjng3PAzEJHZJxj4VV6deZO83JBFHG79/8awhyoDpjl34EfRG/h0zqU5S
	 k+vXt21JkPoMaXy8wnS7d3U6KpjE5MhqNhpq7zBhsO4k9gs6jdFXAjBEf840qTcWY5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UmAPxgo1;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B21606A684
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 07:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B21606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UmAPxgo1
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso5368023b3a.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 23:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700653; x=1799305453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+Sp0YNlEtBhxBbOGzs8NlYrEPCQfGi1cicDH+rJedg=;
        b=UmAPxgo1sZZYaBWXDK2ULyqlvEFzHY4gk2Fv8jzseCuK6fg9eAeLo40GUo/Kbb2PTM
         xcyHBVIc5CxfVGFoHh2GWspnUqJk5GV+Shy7q1C1Qe6KlopGkAqvhCUCu5qEk/lYeC3U
         QQdrtzPSa0uukApV5Djbx5TVYxCx5GmDJEN3o8Jviebi7GaN8Hu2ZK5T2xTlVlAicNiA
         ey24YOxigbIaqfVOweZwZ/eCME56/JANMX82SRHsqW5nN1EF1xMiWyrqr7kXOddn+Uqq
         LnK0/gjCwhokASrlYQN1LG3t2fG5q+UHp+Ciw2Lhupg2zECz8ELnh27DiFXMIjGhoNG4
         jT6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700653; x=1799305453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+Sp0YNlEtBhxBbOGzs8NlYrEPCQfGi1cicDH+rJedg=;
        b=oMGhnTmwGbqBmXT94Cyl6shpgnkUrEiyFjKUBZ7a+cQI7g/OKKpo5c6djgKW1OOVMN
         KdOFJwb72flIZ/KNcdeFWa/HhKkq+ZY1umJzn3z22luduwBGLAcOv/bb06q6Nv/+BDqH
         kHFzSa5QWisTtGAvIfcdt151LabRBU+acKCEnsFtaNiEe+HRNuQwNwGx0Te0dOF9WAo9
         0knUaPk+gHPc/BpVQ/8cK/tcDQDvRqLdSMNOvoqBwkr4FQ6ji8NwWgzAKEq+/NfPTJwi
         ak77R5YwvGkj2R5LwdlYaDbreP8Yf6Eaiwxpy/F6dySh2/iVdA2Qy10HywkoxQi0nP5L
         HOtA==
X-Forwarded-Encrypted: i=1; AL+hErEqRgIFSrEYn3xLfGwNjrNmJ5WR83KQvk+d/rxjj7EOnB4wUpRFxjOic0843jva5tWiJMqYGpi7Z/SyBTf1@vger.kernel.org
X-Gm-Message-State: AB4q+uE7BVTICbobwV+KedxFzyLINAFkGO1VR9S4dVK4GYDyyAXajl9t
	ys+sj3HPJBMPZeZiNnE4EHMCl2t6up7w2XiMov+co27cru3UIZai3VDO
X-Gm-Gg: AZFdTZe5FYrJg6IZgoPUfHpigBtzAsOtBhStgMLXemWHhHmZ3gkOWRnPvDRFZD10qXt
	ZwWhmpXRWnfdf0Ef5R7LcUarXQq1GkMFbY8t717+5rg4BUSBmfg+brjrjxOsdEpru6o0/acSLM5
	KuB4tzq6s0Yu8NEBzSQNeA9MZoKDMOmrW5Rzr/Y9HAzpXm1FmSgVxEMZuNFCqSPDyFxejqVwilq
	Gj3n0jXCiQPCeBeOyZrcgAQD3UL+/OzqB1Cw9lehJO6hVcoVhWFyHqXc3IvPq+21wMR62r6BsEP
	WZLU1iAsvFvMdv1eZFYCx792c1uxD0bVBC2kdmeHyHlriCGrDBjvZJ8CSr/TR9sm8OCRL0drYzN
	IRgMszDePSGZbWXG2MSyD/1OJEgQmTNW73ffnV4Rvzko1xGI4cz4s5gV2WcNjHCSm3StOPuc32P
	2Ogfr4QjqX1FWRfhDfu7wqX9qCBTzM1ISMSOTwpcGkdelKCfYMWCwlJhnwHl7kiuUSraE8bUozO
	aK2xT1bN6R2dRWxMx0MIfkfb71NttiFRUejom5TH2x2HZQQqpvAIHPV6rAH+aHwHghMT4Cj2KDP
	/7nzFJHh+2wtPSjThBtSQtdDAaWfp+tt0mpxX5anE1vRCVGfgqrSth6EjMdD/zu/STM+v1/UKrM
	Jgl/gjg0ofK/2EDe4insOQe/ZGJS5zh8QijSR43b8Avo/unHfHFL0srKE/PD9E8SZmg7dFtMWm1
	/rBEf8MhNhTYO7XljI7QnsJw==
X-Received: by 2002:a05:6a00:4144:b0:899:67fe:3c52 with SMTP id d2e1a72fcca58-8f274c6bb79mr22424550b3a.15.1798700653086;
        Wed, 30 Dec 2026 23:04:13 -0800 (PST)
Received: from smallcat ([140.116.191.65])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm26360057b3a.8.2026.12.30.23.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:04:12 -0800 (PST)
From: Chih-Chun Tsai <noiroao@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ufs: refuse a superblock size that cannot hold the superblock
Date: Thu, 31 Dec 2026 15:04:07 +0800
Message-ID: <20261231070407.1549962-1-noiroao@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

ufs_fill_super() reads the superblock again if fs_sbsize or fs_fsize on
the disk differs from what it started with, and then uses all three parts
of it.  With an fs_sbsize of 512 or 1024 ubh_bread_uspi() does not read
the buffers of the last parts, they stay NULL, and mounting such an image
ends in an oops:

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  RIP: 0010:ufs_fill_super (fs/ufs/super.c:973)
  Call Trace:
   get_tree_bdev_flags (fs/super.c:2111)
   vfs_get_tree (fs/super.c:2171)
   path_mount (fs/namespace.c:4521)
   __x64_sys_mount (fs/namespace.c:4738)

Check fs_sbsize before it is used, next to the checks of the block and
fragment sizes.

Found with a coverage-guided fuzzer that mounts generated images in a
virtual machine.  An AI coding assistant (Claude) traced the cause and
wrote the patch and this text.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>
---

Seen on mainline ec4bfec84a86; super.c is the same in linux-next as of
2026-12-29.  It needs no KASAN.

With the patch the mount fails with "superblock size 1024 is too small".
Four UFS1 images made by makefs (both byte orders, fs_sbsize 1536, 2048
and 4096) and a UFS1 and a UFS2 image made by mkfs.ufs still mount, read
back the same as their source and can be written to as before.

"ufs: validate block and fragment shifts" [1], which Al commented on in
November, touches the lines nearby and does not check fs_sbsize.

[1] https://lore.kernel.org/all/20260925043337.87879-1-matheus.aalmeida@inf.ufrgs.br/

I can send the image to the maintainers privately.

 fs/ufs/super.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index ecf422e418f8..13d9e3dd06d6 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -1061,6 +1061,12 @@ static int ufs_fill_super(struct super_block *sb, struct fs_context *fc)
 		       __func__, uspi->s_bsize / uspi->s_fsize);
 		goto failed;
 	}
+	if (uspi->s_sbsize < 2 * UFS_SECTOR_SIZE +
+			     sizeof(struct ufs_super_block_third)) {
+		pr_err("%s(): superblock size %u is too small\n",
+		       __func__, uspi->s_sbsize);
+		goto failed;
+	}
 	if (uspi->s_fsize != block_size || uspi->s_sbsize != super_block_size) {
 		ubh_brelse_uspi(uspi);
 		ubh = NULL;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1.windows.2
