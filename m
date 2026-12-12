Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095498;
	b=cmGoHUD0TzuSz54OCjWVQwa7769zmgbxRYp1v3gExVKkZuwoRdSQY9z+8U94u638okjx
	 KMo6SbexqUjkTvaoI2g75COr4q9oXrVh7DnWgaAvDP3SZCIDGLi8J6ht1LsCWNAqUyHNL
	 +55jWMAZNADW6nfHRTIFbABLaJ0XNwuWbIcqiE/ZZMxk+zMw2+PyMT4b1LjIwy1EafDfz
	 NdRKMpqlf//6n5H/Dh+RXNmk6us2C1VCqcSk5lTuIi6VDvAWkSgY/OsOwfFB7WblhvoWQ
	 LQ/XvXZkwQgXuqiCUTLrO5Ge1WDBvzFrxjXWqMuX/sYS0pTwLB0ZCHXyMj5tbSFrlrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=njehk9TZSEKr1pC4HJ1adal92ieMtm0Rnl56QvphWjQ=;
	b=Zm/ALo4kSMJNxBatb7hyaKyduwGSmMx+sO8Hyzm/IuZu20qiQwg/5RkysovUz8XOcftR
	 wFWkN3CxTM5M/2JcYkq/gc9Z47YP+pp4l3xdnaaR9TNSSk9Nqqk6+H5HzLCMmx8i2+yf0
	 TVztzqYzRhL7OSN8zU0cng/yG3HNdvOTbFjK6DG1k+v+rZyONRMsDCpYQWyVdzwi6ivjl
	 rTiWV0Yla7tKSqdRkaQD4pXciNhHx4D4Kd+1iSxbghNVaaFFFLzZKnkDffNmaXcvDbGbr
	 gSGlQ/WAT98YgZuRVYwU+5wJ64EcuZVFrRZgL1raNU8Uxfo/1E4UpMj5lBAP4NtsLLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOARxysl;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CD9606A31D
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 17:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOARxysl
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so3031457eec.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 09:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095497; x=1797700297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=njehk9TZSEKr1pC4HJ1adal92ieMtm0Rnl56QvphWjQ=;
        b=GOARxyslnnNZYtChcrJDEYiTcCuc8hxv/2+p5Sm86XtM6FVWUJTBhXBDDl6QOd+tw9
         jADFU+1Th9mhj2CnT1ydflz3b/+ToU2Acr1Fy7T43nsoLvBsPUJCNbS8YQyPJYbGhlOe
         Dl+SnKoGE5iaOq/Y6bSxXVhlW9po1p8FckmUMfXBSXVYjMjtxLt98INx7O8ad9cgwi8k
         xygmg94scCHvlXi4qezSJ7k8qK8dQDxHPjum9R3tBpMGv1Z7rH7cA8l/5miq0IiYu+cI
         onSRHWShypMMd8rG7+nGJTQeIz7VVT/pkasjVTEiw3DLHAPV1bQnMWD08npBBxCYMnDx
         GNiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095497; x=1797700297;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=njehk9TZSEKr1pC4HJ1adal92ieMtm0Rnl56QvphWjQ=;
        b=LmPe5X0JbMF8xKBRNSnN6NOvliDzTS4SRMqILszhufM9DzemAnjUF1x9X+ziDJviVs
         giv0+N4QJ9WQ5g9SI+IBP7x2ssXgxecXXARDIcUY7HJMCyr6osMQzCAJnlYQchJDKE5G
         GtCtlBFAPYuDxwV1Lpj6CpPPR+/URldrYUwnvm91CGMIG2LGnT25RldYT99XQOPbGoeu
         XSZgpBMPi60Xo3e4gp0Ja7p3JQioof1cN+6K4OvLE9XfqUil+eenJruIvLY2yzYJtHnF
         gXLjlAh84ZpBgJZQQAsyZhsDK+8JSASzYheVZvk32jx7Vm4OKdsa10LLpPjoxymAh+Td
         fPxQ==
X-Forwarded-Encrypted: i=1; AL+hErF3GtWRcOx532MKWkW4quHBORF5oQtB+BuzoLcfe5Y30AoYP2iRrxE/To93T+RMWWZN8P9McYe1jU9c1j7r@vger.kernel.org
X-Gm-Message-State: AB4q+uFmDYK21yZaqeJQFxJn/gFmgTG/ijs7Zdr1OMKNPxOXItwKlyER
	Psi43Zl4re388kMIiljIvKyRW/oUoR6w8eti90OYVwtVXYf1vcG4rUwp
X-Gm-Gg: AZFdTZflygr9oTjpchHmIEJS9jzZ7NfxxI6lz1W0kUARcWx8qg96mTJ7TSBRLemthZ/
	jt7phBTJsR4omMdFBAiUA+AfAv86KU3qMfftcGA2f0xmIlkqdc6mJI6zoMKqWQraVZB0KX7uCb1
	ay5wLWdWkLEFNipVkYat3UIKNy9xPThKGFneo5YuO3/Dttw5+up5/O9UVxCVekGZLHr2GeDe4kY
	xvqHsPp8b4iZwTzpzYmalzvy2R8WtXSi8oNDRHrR+CtX/L9uGW8ry4gWAWxxnlnOtFRegdsJCAa
	5+4O+P9bKCMEmQWhEShc+kNzFZ10j4bdomJt5QqAo6Gsax/dw39+CQAzmEBz5WxALFFQVJ/iDUo
	tNDysHQZz0ZQ2qbiULvDxriV9gdAdyPX3yWvBakGd5x5HxryZg0D4H8TuNKF42DDjh3hc9m453g
	BWo+5XMnW0DiJrBn8DUn1DBEpgyaSmOG1WU4pYBteMiez0wADhA7DlDDYGw/7AXrjh/UdX/yFoC
	VuwWWI3S8ApCCq40luL8CyGtswm71DF/mDY4sQUi05MeA61vPQTN6Tlb4hijEVuuxrXzBIoPy+p
	gXoTbxgBPG1z+hEn3L8UM+M+I2l694YZQIwlX+NI6SmP
X-Received: by 2002:a05:7300:8184:b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-389fc92e821mr1651457eec.7.1797095497322;
        Sat, 12 Dec 2026 09:11:37 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm10244515eec.3.2026.12.12.09.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:11:36 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Aditya Prakash Srivastava <aditya.ansh182@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2bf21610eea63cb2ce93@syzkaller.appspotmail.com,
	Song jeonghak <thdwjdgkr123@gmail.com>
Subject: [PATCH v2 0/2] hfs/hfsplus: keep corrupted volumes read-only on remount
Date: Sun, 13 Dec 2026 02:09:13 +0900
Message-ID: <20261212170915.92524-1-thdwjdgkr123@gmail.com>
X-Mailer: git-send-email 2.43.0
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

hfs and hfsplus force a volume read-only when they find a corrupted
b-tree map at mount time, but "mount -o remount,rw" undoes that. Patch 1
fixes hfsplus, which syzbot reported, and patch 2 fixes the same problem
in hfs, where a mkdir on a volume with a damaged catalog map hit a BUG.

The two "MDB is corrupt" cases in hfs are not part of this series. They
are in hfs_mdb_commit(), not in hfs_mdb_get(), so they are hit when
writing to a mounted volume and not at mount time. In linux-next, they
already use sb_set_emergency_ro() since commit a3eace353a20 ("hfs: use
the generic emergency read-only state") from Christian's series, and
reconfigure_super() refuses a read-write remount in that state.

Based on the for-next branch of the hfs tree (6ff40fdfc7e4).

Changes since v1:
- patch 1: use a generic flag name and message, shorten the commit
  message
- patch 2: new, as suggested by Slava

v1: https://lore.kernel.org/all/20261204043815.368179-1-thdwjdgkr123@gmail.com/

Song jeonghak (2):
  hfsplus: keep a corrupted volume read-only on remount
  hfs: keep a corrupted volume read-only on remount

 fs/hfs/btree.c          | 1 +
 fs/hfs/hfs_fs.h         | 1 +
 fs/hfs/mdb.c            | 1 +
 fs/hfs/super.c          | 4 ++++
 fs/hfsplus/btree.c      | 1 +
 fs/hfsplus/hfsplus_fs.h | 1 +
 fs/hfsplus/super.c      | 4 ++++
 7 files changed, 13 insertions(+)

-- 
2.43.0

