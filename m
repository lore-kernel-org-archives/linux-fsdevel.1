Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678942;
	b=2o2VFOY6e5DCyDtYEC4LE0Z5axptQTFmE/+rVf2xhQcSMFim288cUCG0hZtr/uLJA/sx
	 a9jInDydPI+ywaX0Ob8Xu28X+C0e4htgRj4RQntZZyznkhBhGVrxX/wn5/9i76OthfNz5
	 UFWygvk84lw5+tEWn4e2wIFIe3EeSBp5ANvQWF2UCumFV3hwEiei5K6j7qNWLYdJTRw+h
	 aPBhKWDpwFOMBaEMEisdoIshO4f9kS4MBHyEofqNbU75BTVIUu37k6tSkVpggY0t66Cg4
	 L8D6SbNPRaWIMbZgkA2W6b8vGHpqJFR/idTuYRUeK0Y8HH0mNZ/DmOFr7UykdBpu2uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sI67EGGUAvQpSlp/v+6/XMa85NKkaM+nnnTdS7L4B4o=;
	b=IFrpWvY4SFeFavkJa4MuYXU0uo/mcFefpORXHcKcBymdi1XSB3HumruVMykep0T9VEZ7
	 RUhUY9/IasF3r3Twg2yyhjKCSGFFeKQEwRQUAJgdxdsx285745HT64MGTnytqkHD53Zi1
	 KyCiV8tZ+zp48avlgXSVhlqjXXExauIUbYSyTqilxmokz0ymMW4W8rt4wBuV8S8wMnWNZ
	 ua36fNpZF2PBH1FTyFCbijH8V3ku8nzfkRBV2V5OztCXfmadZnjXH87DcbZ/losuEwauJ
	 u/Cw8UgP0ha9dBcg2M6zktwfP0yvS7kjUrOgEw0Sno4khhzfocF1Hs0UFYQk1uzyH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nujyzhH9;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C323A606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 01:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C323A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nujyzhH9
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3473635a91.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 17:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678941; x=1799283741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sI67EGGUAvQpSlp/v+6/XMa85NKkaM+nnnTdS7L4B4o=;
        b=nujyzhH96k17/ar2Cj9/DxOPzkMuv5U3DkzRmWOBSMg+x3wqvxnjWpCf9iDms3xV33
         5bZSVg2aC7HTPubhKZ+5d+iQ3kz+n9lz4V+mXjLcmaIy9Gowbzai9pMI7kcCsU4ZgiQr
         z/HzG+mFwYvWGZ1WbiVH50Pq5aSU3yVQyXoTCtr75vX900ZkEvmTs5CUS3xBO6+aNaHU
         pvjpKMLPQrt5kQ1c9/iyHDmO3eGymingjCDQckbZo2/2KH3MiyDBZS1+jmQX0Rh/ax/v
         wbYYmpOTtjOrmtbRYsqa+bXTcdPghLp0UigBnALqHfaTIOpySMOHGDz12JNzxTUGKoBg
         /U8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678941; x=1799283741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sI67EGGUAvQpSlp/v+6/XMa85NKkaM+nnnTdS7L4B4o=;
        b=c6/uHzJcYgeQNTNVM256xHaYvOD17ytIn+4+ouyeIWNeK7Cip4RTY5MFjVCn1i/rtR
         8MYmFmgKBd31rM7AYuEsgfzLq/yPavtyogP20F5meavXPVrM286Vd6K1Gfr6qZN3e9c+
         6V8AldU0szJfzP3J0+MlAYhPYaykam/U5g0ulsIcnJbG++MwqdncnPJhPI2wgNHIMMmr
         P5DuOyU1JPiG7wCnl/r32+aqIA66RyFak7/kmxwgn38IJCHK3XZANXSRfDc92YzmQPwv
         5UiIQgofBLOl5BLczYoI+YtdUVcVIkRNcKXNFvGGFG/iRs3Y+UKy9dY4weYl2zX7hR0s
         0SZQ==
X-Forwarded-Encrypted: i=1; AL+hErE5iqHaG2vv43inIoy94kYD12GWPvF3f22Ep3fxJeOuJ2LLqmVmYHfJK5SLfpCJfjYuxba/JvAnsV3wOoOb@vger.kernel.org
X-Gm-Message-State: AB4q+uHfOhw2OhZR6ANgU5HV6yH5z0F3BWMvRAPIe39l1FbPLQzQzyQU
	bFNttckKndWjfIFmyLJDGM9luDB1EChorHr8LFrqiBqqe3LZ4rMBw1Ny
X-Gm-Gg: AZFdTZe5gZW+nfQSC0DUyeE11nIPuBt6hawJJxXqkTpOYbG7T4D40WD49CrOxYzPbSC
	jyPcg1vARWNAxsTbB48KS2H70LcyQtj1CwvudZtV/Qw0OR1IV90Hze4XIg8+Kgm3DbMGOFjjAgB
	lWg6iZLkRpvNmthmsC9ZzdPEFJOVBNyxiyAPya23O2K/JJECSxkxGu639g8A8ir9gptQeGtqVY2
	+9eqQdrTzhfwgg8qRt5eBxGBTMJYFhpqUl02LwY7leFUnQH9LR6Zcyld1dCITDX98wO1DnML3wt
	4Ydvs9JHErn/LjCg9fCltalYS7XhYsCWNHJH3K+qF1x0OmCjNcpPL4hgfEyd+/S1hWlEaKaBzdg
	bMhn9M2tRXUAaFuhqPz9BbkfKdo3Cdy7TTqErxlv1MKB6BYFB5hFzEjO6mhFeW6rQIzTUnxrtna
	jO7wKbzaKF56OrzOvpbGb6ZlUV0o2CJJq+uoJCxM718QX9EwKMVQMbK9p6sTaIuozKhVljdsG3G
	wwOhqjFoNmHVN3eUX8dLm+CHNiQcv15vsABX9atysab2nBA4ZAhBytNly9OU4jZ9MOvxntWrU8V
	BfwZ0htPzoQ41dVpBm9iO/t2nfW9XPtniZ/nBRrQhpUArfAnzfa0v5q/k+8q4FjL
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr21198793a91.34.1798678940921;
        Wed, 30 Dec 2026 17:02:20 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm7067715a91.3.2026.12.30.17.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 17:02:20 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] exfat: support FS_IOC_GETFSUUID
Date: Thu, 31 Dec 2026 01:02:16 +0000
Message-ID: <20261231010216.255199-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

FS_IOC_GETFSUUID returns ENOTTY on exFAT because the superblock UUID
is not set. Use the volume serial number from the boot sector, which
is also the identifier that libblkid reports as the filesystem UUID.

As on FAT, register the four bytes in on-disk order so the generic
ioctl returns the same identifier regardless of host endianness.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with lockdep. On seven exFAT images with
512 to 4096-byte sectors, FS_IOC_GETFSUUID on files and directories
returned ENOTTY before the change and the four on-disk serial bytes
afterwards. The cases included a zero serial and a volume with a
Volume GUID entry. The result persisted across read-only remounts
and fresh mounts, and statfs reported the same f_fsid as before.

 fs/exfat/super.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index b6e826e4a..052f88e45 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -565,6 +565,9 @@ static int exfat_read_boot_sector(struct super_block *sb)
 	sb->s_maxbytes = min(MAX_LFS_FILESIZE,
 			     exfat_cluster_to_bytes(sbi, (loff_t)EXFAT_MAX_NUM_CLUSTER));
 
+	super_set_uuid(sb, (const u8 *)&p_boot->vol_serial,
+		       sizeof(p_boot->vol_serial));
+
 	/* check logical sector size */
 	if (exfat_calibrate_blocksize(sb, 1 << p_boot->sect_size_bits))
 		return -EIO;
