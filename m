Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433672;
	b=qDq3pCmjySP1r9S9Y5WzCiBuFaUGcQeQHOqQ8DiVViJ4Lh8Z+2s4bJIJ+KjMWkRWQN0H
	 YWvbtVq3S6nFd6JBYkb0BTiOdmADSyo4maKQuWjjVTBGJS1DNA8wPVLEcSwD5fFRWXDYX
	 0xCjM/f0A8c0kJBNScJyAlOaqQ4TqV8kH4rj/WXmzTeC2OuDmaAFdv7N6odtc/nf2+fBS
	 Krnw2nNWpg4gZ/LgAQ4dZSLIPBd7//jlgOCE4ROYwlmPGLtOWVYSTu7fkT75KeB3H6Qb/
	 4HZt9a1q6onTsC1c0Y3kGLRpA+X+YVxQh1WGYXzlcIARzSaQ/IlvyvyQfnwj7It/nIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=gr8kUeFZcXWCXxXNyiGa7G+/T2UWYwRdt2QdkOahhxKYC6ph+pFX7fHYUF/tGPi0WUHv
	 /h/yds2w0xuX7Qst/MmB1o0uW7KoN9AGpsuxZt58u5/gjB9cBFK6DQb/0Ioqdky+kWewm
	 sui7gDM+9hQXrm8XilyhdFNAkbXe6eHQMrZkXWe7b7sexCV05+GFB3YjdEKHqxnyqf7EU
	 mAKC+XKpowsUsjeguy662qfi2WI8h82JtQdtd+/ewzYii4YzahCe6wxL/nmaimhRCCF9Y
	 wZXVfuzw2it3HkuESCnPdy7zRi24EEzaGK+wm5nDCwPpPWUA38FEOQc77Udk+cKZzkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21B460A3811
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21B460A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38752b8f3c5so964533eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433671; x=1798038471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=LP2Ik8RCGbJJoTNp/MXFEuyEeYDfO2e3CJVLfNL2+2LIjZ1JXawut8/9CWX9KDOT/2
         8sEpMlztDgKTjDiwlgSYg3SA3FyW84f3XnJTAEwBr0Mw6QECOg5JBRvYQnIesUoSCllo
         PFOd9K6sWuP/HdDijd7saBAl9jmzHdyyt/UM4x3DY3R5sofWTQaPcMrOuSve/T9qcxPT
         YymWy6hbMn79xeIJ6QhmVSUEgyAOrX6n5/LR5frwKxUNiijACBDrsK896YLfpvWlILIK
         QxY55e4Qn2wCrPMe3vzfD6olYNCF+wBkUatqb1fsJTwAO0yXBcbkNxpnIbNcYiw4AFIG
         kvjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433671; x=1798038471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=QeC6rYpyBEg06fyj2M/OngVW73ZR4OyAtQHJlvhxZFX2vb9qRSN9t0+AkfcoTSkbYY
         VYetRMUMoyZqbhiUIbVbkUIvqkl20Avq6aejocnBOjJbB7aSjx4eAluBWkbPAC3v8REr
         7daPBEj4GQzdKv5lRTb4RwCJc5qhnsqcETz4YJq6iTO/syYJEbhqxIil5vbn5x/J7ywE
         Dd+o8Io39jTuj5/Akm91NcMiYc1g9qxBZCuR0q87KxshrQW8zZnllxiOYk+t+XyrxcvL
         ZdJqpI6wnSQZKSSqvW2okWTQZBi0Nh212/7sa0tybwpCrwSAp+NRRQ2Vd1dCPD/Il1kA
         VFEA==
X-Forwarded-Encrypted: i=1; AL+hErG6YQIXWhS/qG3fNJEHnkPLLTK8w2/ymOlfuMvQgTIg9qJ8N/hzsfBOcmQuwK2z8v6VIgApOW5LfqHgbDf5@vger.kernel.org
X-Gm-Message-State: AB4q+uHR0rTaNqYuwpJgzB2vmXOUcM6Dz4+fuj3+XzYTc4r9Nf7e85MU
	8rjqQVAjguq2aR9+VodZ/X3mS9OTQsUoQpaYO9Jl1f7Yt5m2bDEPuvF0
X-Gm-Gg: AZFdTZfHsAnf8MK023Psmf9NbMsHE39EgJcYTbBnjlo+zRjlRYBsdAf4G+6e3bvV2cq
	SAm6PHXEhZ0RcIZIOuNpQHftRDF7vGgCZxUejang8qKfJZjlikx5Pbmw28E+f18eNjzxfNgrVi7
	BIxhw9z+RS2X/R3XxGEPKUm2xZQwSwSJ8+lNagBTWDWrI7kt4Lm7l4s2uBFyjJO4bJ03mJ5pZ7D
	sJn9K9P82+eBEJw30zI5Ob4zv1UqOLP62LbvxlpR2NkbFNefYhA+H85hXUhY2WDyiqSrJYHoNLo
	SQEqVC/7zhyoAs75G88EH80o9AF9Pcd189/VtHdS9EcHhE/yVBWFxk5Um5Xc/chf+1W299kHanJ
	LHf6xsHdAiqJn8/nAokm2Qj6tY7MgpYfkdSzV3XCFfcOrMZiQGII9H4iOVwVtrJMXBdaMJSx+Yc
	TeSo3fOA/wfZEcHVzP/Ml1Ku3qpnrQOLHzeGzuTGCWrJq4PgRDXzYaxFeaCmZm6l0i0PxocERkz
	NrlCLl8NNwVsnf9mPDVtEYNB+4iLF+/nzLVXrPJpOYEZ7serzVJ7QJgbkCqnZnA8JZ7l7jER43J
	Xknw9+fAjo/Q75wh/muhClcAUQE18VW0C+vy8zSoAg8m5O+LW2EfvT9E8pvwm4n+Q9+lldKX6QP
	irH492LMkIUb1BMdZFN4q/6OdFV32WePeR+yzrYOPLBlWdqM7YQwWy0+MoqE=
X-Received: by 2002:a05:693c:65c5:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a576638c2mr2373563eec.15.1797433671020;
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:50 -0800 (PST)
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
Subject: [PATCH v6 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:28 +0000
Message-ID: <20261216150730.96063-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

