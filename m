Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322376;
	b=U8Ucp/mpniNB5eoNL9rW845DPudoQR4U82PZKABbz0SX6oOyqxqmCsBlFb36LfzHEcBj
	 79cXo6qqUH5OIRyBf30VRttGrMB4Xz/t/1m5GokpRa5D7uIldFPvk3//7cinv96x3sAIe
	 udmEZjDzVBO5alBOd8cNgbRy7tdL3Bw5+QsjVkHb0/qyRYa9AZDvg0jlv40PZ+EDT/2IZ
	 0ySPE95vXdSUnNS1PDdAzjdaDYZxt7h8UHOL17oukNzg1zTbtm4eOX+9ou0j+/YYXSB0g
	 AKZRV0InHORNMF3FIrGSUsjr9sRj3pdlOTxOxyF5u21PHHkEYmjWH40s2l/puHXk4IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=Lylmkep2ajVwDbZgrr+iXZTe8eFcQd+wKF/KW0tJYfHh/LREWQ2aceKS5LW6SKjHov9K
	 UDEAt29/wcjJ3WUu4lDlL8wHzGonNLHPNFf+DNEhHUKwd2Z25dd2gWH9u0wzznW+2bqgz
	 LdG8oDQ2yRw/GTRJIUxvsLr+wLDnRgd+2gLxZZ5rFOdXB49ErEXIWPUN6+4Js/Vvom7Cb
	 c8dixsGGaRcxTUcsv1u9A5LcPpQkv6VDR7Xe3VYpBu80UQ7pP1m0n9Zt6MLswZKBXah23
	 JxjU6zp52z/stfC6CYVnJpZ8vmrCDVNMYLHPOlNoGZgDByM3vE0jP1I88rFpzogBNnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75C060A381E
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75C060A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so89336eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322375; x=1797927175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=sNPImUIc2g/UoUWfdQdst6puw53VYrpL0/XhDQ2OMvOk5E+aj37VQwfECiSo+l2zzs
         kCilgLKXvcEfY0RZawfZMlT7VJB06v8/bvfbrmIrPI0BBSJ63H+vA/31sAneKFsbvfAH
         7jY5KM/YmLgOHj9PrSpWxi2kzSwOiYDFEgcr0oEaNgOE9MLPpCAFllfC8yyG34+0AF+w
         IXAPvOgbmjJV0Dx59WaUM7No2IHvPHAkMKeqS2ghXNI+kRZPiIyY5aDGYXidB4MaextG
         u3nd6bJpTTKqHjQcrZHHNcxQA1j5V3rntdPgsw874hn2g8KVXCQniDqvBYSnxg6VgzgP
         Nn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322375; x=1797927175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=eqiBUEegJQZz002DR8Buw/oyEJzByn97cudW3K5qOG/g23zoeVsyWyxNQk7psLnQQN
         GoxrDozhHXIc0YUq33dJjh9xcVGU/z9OTCT13LRXc3xYu2VtoXVFDjrmSfpry2/K79We
         ki/Gg7TrC7ljBrX7jAzi5qR0jzkZxhtKsRiQZr1GmIdHPvHDFAbwsEMRpF19UfuMWJKF
         cU4FlsWTRfqSGjgmt5fkYfornuL0CQpAjavcQSyCwJ5t4IUtfhmic554b9fBRh3vCjhY
         aK64V1CUqlereGLBeIFQzCk/5/3AqFskjCpGcZYHXYE29DA1DS1dGo1ibGnUYxaVBcws
         Ld9A==
X-Forwarded-Encrypted: i=1; AL+hErEnkxNmYsCtAN1Ta1bu+j8bn+CHfBOSE45t++BL3rlRdhj5cj1rZUxBOrTxtNXe76CkljT6Kf6joorGFnFn@vger.kernel.org
X-Gm-Message-State: AB4q+uEjZi7Pbp1ZmUPq/rxvybT4fGqqwWgL4L2YCNA7HxTitP1VusKp
	4/n8+ysg4R4hwkleuawZ+GhABIEZG78P//yMzxaHXOMJwtudSkcHM8mf
X-Gm-Gg: AZFdTZeYFTIc4wFw7yPLsjtIPLBYUIoEoNGPEGP0MgtB/C717ZEW7fpzsRRFh11bc6c
	eogUKaayDZurEd7/UeLuisrUKW6OiWJVibaVAJFscrQKivWFu2EogYrqoCk9vnrnlO1sLRPGA/q
	rRoKsSrsyMEhXvb6KdEnyODzx4n94d+sWW8dVcfJFUukWmWNGHWW6zDYNHt7Fuu3QZ9wND0Iszo
	2AjLpUJ/NadL/7bD8TeblBz/hpTNfB2vLxyOYI6anIhpGfvi0XgD0/DTKoZUh87hjSnepfvABRl
	gCgJqSKUCV1oMS/V0W9l2vSZO5l583KgByWdy5iNgUAtk5UhdxDMLErhDFSdRqnZDMeSU6Ds+nG
	8e6rarG+ehMrCuRt46PHR7qj4JwxrxFL/89VdvtlahluT/j/YFHnU/TPF3DgYRAFH8rOOJGxFb1
	bKQaRBeQiQWdhCugMdlf+LMEa6F+WhWqpkMKKpNWoTMETuIxJdB0TMk+28c/Ot8vckQBMwEOPR+
	vuSms9m7guw9gpNlfCWMGvIaOitsUqY3NMRJzUuTamAwnT3lMCTIYr+qyzkUKIhFCkuz7ivbjWH
	N0UjhbVzpzmQ8Hu8iQ8xOO4WLwegnbJMgA7JLsgIYiMfQHtvRRGnSrKJADbT6W1QOrsilszKPFc
	/oIxBATYSY+zz6MSwdvq3+dTFXYbaKRX5Fw/g4Q8rmRpbzWlDD4e8P5Enp7g=
X-Received: by 2002:a05:7300:ec0c:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a40adea6emr2103262eec.9.1797322374823;
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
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
Subject: [PATCH v5 8/9] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:30 +0000
Message-ID: <20261215081231.96219-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

