Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433670;
	b=RJYXERAOfmxv0aWaIeHByPDVHHE1f463fi954hhtrYYy2c7LO9bAWWvEG+KHWbIoJ5Ed
	 iJkSyG6L+e5yFMAdD9XlODDw2PCm4kdFGC/phAl+AoUcJeproRqqRPqEyTPFORXJMOdE+
	 NQ4Y6CcihvP7U8gIvA0hk0tZDy6pF8yCCMC2ogz+I85T9550jsFmR7Tspttl5YNtsmoiT
	 n1Lnqbu9lT498o4wOr+sLfZJG8BAkhMtc/Ws6uGCE6NYXXTmJkVw/qjrTo9RWlJ27d+Zm
	 yXpwPsNY4gBtpoBJ9PF+nKzkZPb05mATvRWSlMjDK1nIp2oHF+NtT9rqieLm5AVJbOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=rDh98fYW4CWdfXs9jcW1Ec+7iVDmWTOmdvJLSz+Q5E+77E08dPgxVlBR1HkNGVcichwo
	 CVeOjNs/qSFOMv819TGSyVfujBmCADq0MpA7GIticjwncqMHOZs1EFSxzLetNN4WtbVE8
	 EbiKkaQj21kkRyWxwx8sAkZdIdSnmv+3k3ImTRYTNojrODGrzVxvRizTSutEnBzwEfRFv
	 xetxxxsB6eaV59KMivhDMS5rTMImLhiIWYZwgKHNCitzIOwl2SYIojS3GpW2DafE6N/i+
	 YwHwmhZtIqZGa3A3zn106KeVt9PFHeWZHWBvHsQRffnZCmmiCAO/mUXLU/OKfDTDAmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B0560A380B
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B0560A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389ac2a1c91so265653eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433670; x=1798038470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=FfTTTxCb8wK37GPLfIY/aoPFbBySuho4fuWr5Q35OmnkkYL+BZY1RonrCzjyypB1BG
         R8imAqEGEYPLMr2+qEl907pomfBSTpUV4jW0x+TCDRsRmApCUUm1UnFv4K7ay9SSzneC
         xLiskT+wZkxMoQmEMcjnCVoLsgm71HbqM1rD4XGyFkVwToLxi0ityXDDnwnAdyFODvkq
         BWuWXHEkM87SpXmcYDpb2QxJLNdKe5yvdeUwgP1q4vh4pwHJDB/zXXgfj/EzmwJCiL+b
         IFT6b5oelDEGhb3GR3pSUOSgXKy6NkcEnkfO2zUjivYRGViz53tkmMXupqu5n9Bgrdyp
         ig6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433670; x=1798038470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=DZgJi/+jHqVDURcjAHykPHsiOifHvZThESWjJzZiybnw1+gO2MAEvFEWYNyGE50ASw
         iSCgLFUVG8LnxwMLXPzcJAEgX3zyMoO3nbTH10E72Wt0Q/6sT5taaA9AnuW39KgEy5gi
         XRldEdnxUDvoDYe0RWpG0UuPd3PIpiiExTvoLRZpuuvCaw3F+hdtWyWQwAdjlRmEPWGk
         4t+e93GtN8yk+zMmSoiEO+xDg/zGf4l1EGgPBpJV9hmC40DpqfQXphRom+0Efa1aekBz
         ALPYMfY4/EW3KEMoGK1eVdflVg1F4XrvdjJAeDh939uQZQLIso7XSEqrxm4F1e2UU4ak
         a5JQ==
X-Forwarded-Encrypted: i=1; AL+hErFtxY9BkE7+DKZ0hwLBMTFvCDkAk3VxNfOxs3GyKc4MyixN2dHLPZpZq4n127uezxyPDxsyDIr4feOmU4uG@vger.kernel.org
X-Gm-Message-State: AB4q+uHi/ak2XJeG3ek+fWgEYYd1eMzaakmHFz39qXKkJEHU6plV4PXe
	7vOnwf1wn8fiHRlVi7WyqGbrIDZ9LNLl/0+jZAFCGGJaJgy3ieWuo7qy
X-Gm-Gg: AZFdTZfjmHqNL3IUjmLZCNvF9zR/0WWRC8qL1tync5vEW0r3LdgyhKXPztdtQLjfzre
	//ev/wW84JmxlrybO6mAVaVug14UdmZZzBwXNq3bYoCAUyoTeZfkN/xzNw8r4qTWe9vmuc5pZTm
	YoLAC3jFFAYzVROei3ukWBGQNNIJtf8f4Rh4dK5Wkb+9g4t68OCcQrmaKkto+M1rdIdPaLX9wX5
	qVmScH7aLnC9AUViqxO0g8AYILMjG6GNDqBt+12q5W7LfzXRjVp96z5RAQfFrg4rE8banRqnnGs
	ImvYuCNgCHxMuQfRguvYBC1c9J/o1+gJbkF28JCVmDR32v8AjLLn1s2okO4LM6t45ppRO9Z2nH9
	9dDsKV3fB1M0PMx54ZO8IflblMC247zn8FA0NArrXr+1KXkfK0q/GJJd01x7u//nucfJqZPzsev
	hnlvcLB4ZXvwjo62lCJGzp8/kO6KK7IYb9rz2vCL00kdXGqfvEB35pSARMQWl5hSYW5rax7xmYj
	wwPcm2CSZ3OBsB8VJXDp1fgguTH6xJpeyOEInn+z08ePcyEbKdvEMhKCFjbxoB5SgiQxG1IJhqQ
	sBHMjBx3A+qwF6sgLLw+LUcEn1ASKRrwU+SZM3swwLdEqihk7aF7VAbCUZ2Utjn88LUdbpAF6Rn
	zz+NWSVfkdiUW+hVrh/r2WHx3/161hVsLcxwF94flf6Hy6z27627LjuxYXJM2
X-Received: by 2002:a05:7300:72cd:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38a542e7b44mr4916948eec.20.1797433669644;
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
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
Subject: [PATCH v6 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:27 +0000
Message-ID: <20261216150730.96063-8-dennylin0707@gmail.com>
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

