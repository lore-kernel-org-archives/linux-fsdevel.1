Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201871;
	b=Dnp0NLSOpdJw8pFigwEr0FuZzK+uAhK8rZRooaOX0cR0FB1PsSwV5V2chSldK7jlV/Ws
	 OKUmTQQXvgECf4uo8QTX1mBuBPCs62Av19h+5uhJhaoYZEhqmZggAm2Cwc4KMhHzizW3k
	 oFhffw0EAaVuZlUj6UXvkZVDxPx4rKcPoPIIFAQ2Dy5WDtrZt8q8BJlfMatRgSZp/3xys
	 nQlGGDl+Wg/7Y5iBvRwuq7Hxwl4l8JGHbyS1CPzo3cBULMaM4Ti/8jFhqiht4/SWO/l12
	 AfCRCi1FtHi1q0J2o5DOjD+3Gu7PenubzGUHRTpqnNtoo3Gm31QB8u2DtpN1lmbmpeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=VuEvd84BN5dyZF/cXwQlSEuLxVx3RlSkFAVYXusvHZM=;
	b=13RP+SrYF9uaYDtsQcQmR+spLcKnMAWHalqosnr/DVh8aslsWbmT0x1aY7cdmvd7vY9I
	 t5RLiUjLtpwdU1d1aP8Kqx5Hv8NfCsbkkpSOogK+RBF91CYxhmjKj1eLoQXuuJGqiEusl
	 CYuHOPwk5YXHrpOXFV1+X6hMoU0UQrtlscTwB6bRxdz3XRkncFpRAvfSmgzB+4whAGRpu
	 yPz18bJxr8OCPY2THYi3tYG12+2tAWzwQ5maHM8IP2QRsrrd17VxrMN8wiglZHn1HLlrN
	 U3796oYNy2omtYULDEQZiXxls1XmVDDPm2cMci6F9cET+4blfDEGyQ8PEpVnQwl96FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VvqkLPa6;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB91606A32E
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 08:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB91606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VvqkLPa6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Vu
	Evd84BN5dyZF/cXwQlSEuLxVx3RlSkFAVYXusvHZM=; b=VvqkLPa6cH23syQnek
	suPgXbv+yiuaKHyBfj+Bpkillms4JcmGKQ8UYtJySulEKrYSFRl/46CoWAgZBGOt
	9cYI7JPsFibgxLVVFLv5ulcy452unVcKoPwuZni6z9dLVxiLLJEK8HwXwZzfKBrf
	kio9+EmqxFNLHMl7uh+wsoHZY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnF61q3Q9rDJOmJQ--.62535S2;
	Wed, 02 Dec 2026 16:57:16 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: dsterba@suse.com,
	jack@suse.cz,
	brauner@kernel.org,
	dlemoal@kernel.org,
	viro@zeniv.linux.org.uk,
	farhad.alemi@berkeley.edu,
	jlayton@kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] affs: Fix inode reference leaks in affs_remove_link()
Date: Wed,  2 Dec 2026 16:57:13 +0800
Message-Id: <20261202085713.4189515-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgDnF61q3Q9rDJOmJQ--.62535S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw4xWryfGF1fCF4kCryDKFg_yoWftrb_Gr
	15Crs5Aws0qryrta18Ar9aqrnayrn3Gr93Aan5tFs3K3sFyw45Xr4q9an3XFykuay7GFyf
	Ar4ktr13Zr129jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRMpBTUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gwxn2sP3WzAmQAA3A

affs_remove_link() gets a directory inode via affs_iget(). If
affs_remove_hash() or affs_insert_hash() fails, it unlocks the
directory and exits without dropping the inode reference.

Call iput() on both error paths to fix the reference leaks.

Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 fs/affs/amigaffs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/affs/amigaffs.c b/fs/affs/amigaffs.c
index affa20d2b73d..0c24ad2208fa 100644
--- a/fs/affs/amigaffs.c
+++ b/fs/affs/amigaffs.c
@@ -178,6 +178,7 @@ affs_remove_link(struct dentry *dentry)
 		retval = affs_remove_hash(dir, link_bh);
 		if (retval) {
 			affs_unlock_dir(dir);
+			iput(dir);
 			goto done;
 		}
 		mark_buffer_dirty(link_bh);
@@ -186,6 +187,7 @@ affs_remove_link(struct dentry *dentry)
 		retval = affs_insert_hash(dir, bh);
 		if (retval) {
 			affs_unlock_dir(dir);
+			iput(dir);
 			goto done;
 		}
 		mark_buffer_dirty(bh);
-- 
2.25.1

