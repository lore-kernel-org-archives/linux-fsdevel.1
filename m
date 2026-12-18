Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590653;
	b=3dZVLx//hhou4VuTGAZE26dSfWeEHC9jt6exE0vZtRXeRpa11xikIBFb7ke95iBsj2dS
	 e33mqpnM9OQRVm1HC67i74gFIK7es/k54KU04/5Oi8DGVHMl76ObH8j1EJLVnSXrE1YSF
	 afuVanGWUyik0ZHkAMsfZfOq/bnCwlR14kQpoXOUgPEjZTmRAPeMN9dzZ1QtxMztNgxfs
	 YbDpHsD4dlEml0H5IvLL8UAicoL99CHwG+5j0af3KY0SPN6jFnxbn/3dQc4gQSQ/oIN8W
	 0e/ZXIZ2tzTHLTNiGdS7G2O3PulZtxHpYCjsFvv1Ru02azW3AkzQDKYUSCfmecbD7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=23I9VxJfzM8ydzHy9R2fhzc/FSKAGp7GPrYleSmwZqQrgwRsdQ8kjLcOcs3cZP8JnbcQ
	 KormKlYBvd4ICTyR+qnkwlbnOuO9RV6pgxW6lL0KaOX9xuxciwgxukfpX9DcRZZslGzLj
	 cxbkqBk4Yrv3x/Mb89cExJmCHrvtJh0HqVtNIE7OmieIxIbgQ2WvTSWMqMrMbah7U8A6z
	 mYhIjtCsn9c9t46XMr2tAndFyVlPS7dqo4xQEgFqUcEKG41W1cqJTL5zaXKQG/67L6RyD
	 bqzrHEN65vb/3LTRsvckV4HWlTxaZta5LmHN9HmBqhxaC6emL6Ug6jFR1Q4G/FcKGqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8B060A263D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E8B060A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so472028eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590652; x=1798195452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=uBrSeVhDzADdoPnaoIBjnGqkWwbhkWGsniChQoyTLVeHv5XXJRDXQ1IW6J11jdJeVC
         DKYH4u01eLq2vwSrJnTL3qwZLD5Ew+P2y1f9+OAbF/pDVCGTbXfOJqxg2d5nhVOdoABH
         hpcLPrs6O4SWR4NHvb3BYBjNEvB9y3aaFkzgOlX0MwuCcog+CNtoqwGM7S13QXq5okGG
         mZtd5CmIlrF4whpgPBzyETxVPDWQnGr5r5cp6e53DQ0WSufzVoSaD2DM1kRf9TyLWY0M
         7UgQuiCLo8djxyHWvBDn7LpKGci7qdKti11eUmT2cp3hYV5Tj8YsJwDvIlE1ebiT1tFv
         irHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590652; x=1798195452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=b4lF2IZEoestQMzNk5x8AXGrKoPkf7hrnIJvgIctbfihR6aVWy6qtsOguzDVE46wU7
         SqU3pjvtLCaCEY5rQSsZwemzKa9gdl4y625krVLFGXcCXnkqN9xDGD3LrfOqs6ODlXKm
         q64OTKtRGoHDwYo+AsbS/56woe4vFl4J4Avv0oS0l0rG8ApAwkX51RZOuTKAfVwKHjGN
         zQL1MoACFf6xzJW/oJyTTZO3Sj+Uz5/vbrqR74PZhO0sBGxaqZIbL9axgSqrujuOdbzY
         6B9qA3sZRSc6G2hiyvDhIgJwRX6/ytHrRcWLFUgrgby1r2sqsKf4jfvCdHoduNmaSFWc
         f+Bg==
X-Forwarded-Encrypted: i=1; AL+hErGcDyTwXFRnM9fqcgQ74K99CXgW4M2/O3J/bxhg75Z+jE34FSbEJReiWZpy3XxyJYUaX0fVFVXb9ZL+h2Zb@vger.kernel.org
X-Gm-Message-State: AB4q+uHawKMLCd4cCJSEnVX8+Bm5em7YKZw4/AvdJRBYXRcP4oAcex/Z
	08EM50Z3XWgNHQITlliSLgXrY5e8pGpi6UrIasHg9YzjEQO6xODp0azE
X-Gm-Gg: AZFdTZeFyrG8AjPAOyK2qN51/FYpEEY1ortBGoesb7XfN4v7LwCeT/3JK5RxKCsX8SU
	+/cRy/Qp7xOYDfVmQot120wlwHjw1JySXrSGgH8oU2Kx8osY1ideFT/fZdCq0M+bnNXuQdFzLJW
	p2mPmx3NspRMKgII5kp6ZEu7Mkud0WCDiVaQallUIvgG4qFalMTndDJNldDlGvO3AtNQp1YpJBI
	TCtyhbbRm1QUi8+L0f1NmI4280+uL9l9DHP2KSvfioPMBEIfKv3fh2H6y/p11xsQGarhEecxv+l
	zShdbItRDD2HDAlETGNueWbcVjnWw1qO4oSzBJt1o9GJXNQFDPWU64X1O9SAfjg7qTjnfKxFXlc
	AaGILqZznDS2SO0s7ck/4RzOGQavmNihMpAi9TkvzOGFM7DxNj7N7xBnsX4JZZRLYmI+awGuTTf
	1KzADZFwZmqLX45IeD0Z2Xdqd8T5wecZx24wFsQE3LTlNWYqvJN1BmEREQDmeTMepVaMNOCISJn
	2w34dkMzuzdQtC7b83Xa7eU4qEenn0pu17daU1HkA3nktOxTtWEueoMmKOO2DfChXoibvLKDeg/
	sTXnlyBI2GzKU34SoXoTf//8f8XjKxbZK/EiBSv4V9QmB4+OeXbrgfodyTMcYws+0mfHuwSnyFs
	XoSyUub85x3/XaCYXhUki0KphZp8KgzLvJ3Sqg/WWANEKRDK4XT/fLIGtrQ8=
X-Received: by 2002:a05:7300:a59a:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a725ca4c7mr5505992eec.12.1797590652096;
        Fri, 18 Dec 2026 02:44:12 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:11 -0800 (PST)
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
Subject: [PATCH v7 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:52 +0000
Message-ID: <20261218104355.47010-8-dennylin0707@gmail.com>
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

EXT2_IOC_SETVERSION lets the owner of a file change i_generation, which
is part of the key of the delegation bloom filters. Set it with
inode_set_generation(), so that an inode that is blocked from new
delegations after a recall stays blocked under its new generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext2/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
index f2218455fa47..13011533399e 100644
--- a/fs/ext2/ioctl.c
+++ b/fs/ext2/ioctl.c
@@ -17,6 +17,7 @@
 #include <asm/current.h>
 #include <linux/uaccess.h>
 #include <linux/fileattr.h>
+#include <linux/filelock.h>
 
 int ext2_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
@@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		inode_lock(inode);
 		inode_set_ctime_current(inode);
-		inode->i_generation = generation;
+		inode_set_generation(inode, generation);
 		inode_unlock(inode);
 
 		mark_inode_dirty(inode);
-- 
2.43.0

