Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590654;
	b=kuHiHxDXnXnckSv/QlhRqp3D+wgHNkGkz4i9WaKgW4+Bs2lX2VnVF3yqK3/9iNqBuXwf
	 MN87g07kRsw+kzYtIdAoJNiJlBSRtS81Dp/KVRdBtBTkCkWlBlSFewpJKEp7WKr+jMNmb
	 qcI9+LrXQ2q/GqNntCUoSSKynk9YpF5mtwwxOGwxuBSiMkGRMDHXBs1vFf87xG+1wTibx
	 HT0WKxB7lGXbC7bwcmUn65OXWmKZo/QHwPb4p55lOP9LVRAwKMn7tXpyUIBoUXlwsFOgI
	 3iQ10sQomy7C/8ST+nhwVzo2V19jhaeJeYdyqYSW2dGlhGmFXUMRt1LW9LpEUnt1P+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=wEUY0MICcxCP921gKpvD56GWFjSYrOfO+rqbbyk38vPKLs45Dcj/MN1UdXrrO4rsmqtu
	 nL2H4qMDBA7UaeKgURK4jbQ+XCzEq4BS0X1eNOL8AOaBsI34lw2YQj8Pu8/cHsCF2D8dd
	 Wxe68uurThr/NRCjY6W6dJpq2DjUSQ/D/jRRXSPs91o5c9v3SyUL4RM6rWPWJTm8Ux3UI
	 r2TlqpzQn32/T+ggPcafZpW9KrY7hTrvfaetFRC2hK6/5Yb5YtEaPtrzMHM4Bt3Nm6gxT
	 k8ZTUsxV+rE5VXHPBf2GYiMWQZWZAdKi0MAYOcAlcY7tu/+PvfYsH3gWqVBE8DhSI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4746560A381A
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4746560A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so472037eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590653; x=1798195453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=oFFxBuwfffRcK8NGR2C9pYHwfSL/uAzAwPI73UEtdZvcWuQUuBBI4cfFIy+lS0sxUS
         Ih4p5m+X2qnpS246moHOBmN3P25V/i9qanhRr6ifjALYHMIVIury6G8dz9VG/a8UTE5y
         w2cylheOTx+pzP84ILzV0NGcXj/y4n4+R/amil8Z9SCV5pZSrE3GJMotkIjMj0+sj7zr
         nIU4In6KvKWczTJ4VhUmHaI90npfZo0wd2G9fH/1d5bpk3vkwk48ZegUMKhgp6WkWme5
         53dhIeUxsf3yiOLh4RlIQsH7joVNQsOpCuSY0jyD1dYfJ1TlSgU07HvAsyChdJYgbIRw
         VjlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590653; x=1798195453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=Xhi1y4GARK+qr8Gm4kubLZJ7uu2f4V/RWZ5HOEGkMz9xdbBlOJWTYy3iJgLJeyaAC+
         HkxJ96PO9Dzaf/tlXWBt3T19k5oY9b8HhdO2GxQCNubmUsZtxFA3JP07Pcb0pGe4Cg3h
         41eypb3JDRCsgY4PVJoeKwOf2jrmOac58jKRLvkrlYzxSebwunJNnGVuAwXzORg6fS0h
         udtUub28Y+wk+eqqWey7yIOSO9wOpzQ9sYHQ7V3GWBOm/+CG10idYWcFXBgE8rAaRYOp
         ExHmZm8j//X/wFpCksxEzZKyZXbuWnNqqVotz5y+KE1czzCYMCWze16cnNfh4kuTynce
         1y2g==
X-Forwarded-Encrypted: i=1; AL+hErE/44bfYJr861mxXWQBshetIWd/0nm7EV9QXfP40R8JKqWW0UksIefeZQ/K8gDOM+b556kZlwxVniDX96Qi@vger.kernel.org
X-Gm-Message-State: AB4q+uGNqVCW8N8Q0xnpqFTi6pFXoW5vYCorYkWbRNqSqf3wugYx/fOu
	VfiesSTAZ7YYMb/aSkiNdD8AsfXpHJyZBSHdBvR07TQh5b3r8ROT8zZc
X-Gm-Gg: AZFdTZdpY1Uvbkp1eLV+0RkdaXhzf8oucs+V+TJg/77JX13RQkL2LNq1ZM+b4Fxq2lv
	3qHPx/oqmp5ZGZ9b5XeqMgvRR0PJvmt+StA9euwYygKSBfeNz6tzAhAQKptYdj1+9QnMwbVlj8A
	+aTC++qcI3WElvevbJzhPVvmzdsWJuMOmu1CwW355Mfd0eyDgDQD26+CdcreIDBTHxomd+Kco1v
	xrsus0WlZyxFVeIpqz6qgnicKvqVpHDZTvKeS7R+7lLmjZQHxjU0fx+QEGK2rf0hoPKUA8SMNsW
	h1BMsscNlw/StKW8qI+/OfjJZ3LslyAxUYQYz8qbX+ustAslrzeNX0joxfXhiki+h8OVpvMFgoL
	PWupYkjSRIm67jCM7Z5ZB8qHLXcJNcBHVxSqOShcMnm92G1LpZtdw6o0v2gT9b66Zxn1N7F5vIx
	4IhY6gdCgcs5J1Ml88u1YRvmSlGpf2+DIQIC74KPYK7VRc8050GrB9vZnHncXRpnW8j9KT+iLHp
	H4M/2EQNQYWv5Hg19FN1iOeHnmc/DsQXtWd5GJh31Y8IcplEAfMuc1yKdhxbKTWTJqweheWX20i
	ZU2cqPMX8+2ymA0Mxfrjv98QVktuiNQbVDNTfweLlPtwPKOAOI4TwZs+IqRqKd11iI7amcW5BG9
	cTK12GWuL4PgnpNqkgWiYCuKdz9XcDfUayERFEmcwOX0qgwBR22emLt4KbpM=
X-Received: by 2002:a05:7300:cd93:b0:389:9662:df38 with SMTP id 5a478bee46e88-38a725a0768mr6730100eec.5.1797590653293;
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:53 +0000
Message-ID: <20261218104355.47010-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

Without metadata_csum, EXT4_IOC_SETVERSION lets the owner of a file
change i_generation, which is part of the key of the delegation bloom
filters. Set it with inode_set_generation(), so that an inode that is
blocked from new delegations after a recall stays blocked under its new
generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext4/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..86870fbcd216 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -14,6 +14,7 @@
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/file.h>
+#include <linux/filelock.h>
 #include <linux/quotaops.h>
 #include <linux/random.h>
 #include <linux/uaccess.h>
@@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (err == 0) {
 			inode_set_ctime_current(inode);
 			inode_inc_iversion(inode);
-			inode->i_generation = generation;
+			inode_set_generation(inode, generation);
 			err = ext4_mark_iloc_dirty(handle, inode, &iloc);
 		}
 		ext4_journal_stop(handle);
-- 
2.43.0

