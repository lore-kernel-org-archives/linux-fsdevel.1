Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466800;
	b=No+SldOy+hCcojOG5Dm0RpyS9NiIMSuCe7DQrEEyqYxoNH/+gfEhd+RQKCIuWXXIg46a
	 s5MpyCdpdw+5rbTB2Jjy8rshZBM32xPupWX4WvOca/xJexgZ8ESzf3q/41C0x7lS+Ml/G
	 9voxPA/UZi9MLXJn9rVO7Nv3wF3vC2LdBoRkgqVSOEIduTDMihktYGtxt6LGfDq9FVqsp
	 iG4S6JpiP96uHdvzP1iO0zDrBXAG6XLS87ztZCRacDyq151LBAq0z2J+M5ZYamoK8SfKB
	 oeJ6F1WAZ5nNT+QKi1jgimRfAjO6G+XEKzTzNCTM0f8Zh8VKycI+MxDfKy7soNn8y0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466800;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yjHhXaeTFi4yAebl2c8K2cZt6/5X0w7lgUDuBWRLLOY=;
	b=SYNbh01l0ORdcgEHiY23wlt2gTBH4HOHQBt2Ac2YQ2gQ0lfHFebI1bSQLfSlTnFkbRpN
	 5QxJr8GKz/Hk/rY4RMYWyc/KAQftEdbl8KGzC0NKkG2cjfofN09bCzB3563dJVKSoVOpx
	 Li6/cOZpkB1T3b3YsEw+SdCNX7zdz/TLhCfrTQkTCAtGqol3kvoQlQm/9TpqwqJK1aNHN
	 Z1EFFL+lLsp4/ejc4Nbym71+v4WKCcZrpLpCoGRu+wnvuLYLuirkpSjZkVM2EDbCiJxY4
	 C2KRlxdtY0WO7YUWDpn3T18x7JaEqC0Gq5rqyHQBo1URHIOpJVPxwhRBeS6Jkx/SjaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Qw6ieskO;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC27606A682;
	Mon, 28 Dec 2026 14:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC27606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Qw6ieskO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yj
	HhXaeTFi4yAebl2c8K2cZt6/5X0w7lgUDuBWRLLOY=; b=Qw6ieskOWyK4JE5xa0
	vFTaX+3On8U4upy9efidUV42SG1rkTAfwFPfcWr+PC3hz3n6834Kuwc3OGwPBjc2
	n4F6b/eQwl/7OvO73sx58PT1W3q8GcHzZXp9WTzCFL7VZd9ip1+bLGTshxSfdxn+
	7Pe025f1GvwB+BnncGP9dFmjU=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnxSLgbDJr996GRw--.21907S2;
	Mon, 28 Dec 2026 22:06:25 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: brauner@kernel.org
Cc: viro@zeniv.linux.org.uk,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] fs: check the mapping host for active swap in fallocate
Date: Mon, 28 Dec 2026 14:06:24 +0000
Message-Id: <20261228140624.3605790-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDnxSLgbDJr996GRw--.21907S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrtFyrZr48CrWfCr1kJFy8Grg_yoW8JF15pF
	4rGF43tr4vgry7G3ykZw4kua4ru3ykJFWUuF1kXw10krnrCas5Kayqv3yjq34SqrnYyF4U
	tFWqg3yjgF48CaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jrPE-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwG6yGsybOG9wQAA3U

vfs_fallocate() checks S_SWAPFILE on file_inode(file). For a
block-device swap partition, swapon() marks the mapping host inode
instead, and blkdev_fallocate() uses that same mapping. The current
check therefore misses active block-device swap.

Check S_SWAPFILE on file->f_mapping->host so the existing guard covers
block-device swap as well as regular swapfiles.

Fixes: 0790b31b6937 ("fs: disallow all fallocate operation on active swapfile")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: The supplied QEMU reproducer reports that ZERO_RANGE succeeded on
        an active /dev/loop0 swap device on the baseline. In the patched-
        kernel run, fallocate returned ETXTBSY. The QEMU log identifies
        Linux 7.4.0-rc7+ but does not record the source commit.

fs/open.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index 56371de4d2..742b543bc2 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -300,6 +300,6 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	 * We cannot allow any fallocate operation on an active swapfile
 	 */
-	if (IS_SWAPFILE(inode))
+	if (IS_SWAPFILE(file->f_mapping->host))
 		return -ETXTBSY;
 
 	/*
-- 
2.43.0

