Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.94.85.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906987;
	b=KtAR/+2ChM/al7DPVjUuProSBTiaP7oZQ6uXjjqj3QE9fS/L1dwZVQnqQPU4Mrjdi/nQ
	 Jy8E8lqXNYTBYCBjOpisS0qDZ6YlQnWH7YGBNyHS75mkUG4accQtMmJDWl8LClBLU7raQ
	 djWP+DwFJ6llmuRiqwQNNfjoQ3GPBIzwRnYVsY//E8DuUNP61fdtJV6//5TzI0Y1Hegrn
	 /Ha4yxuWGYd6ej6vmaCoIXjZSKQ+l/TRKL7YjRBWrG6/f4mbHSbeMmCdhR03QMa8DPD2D
	 incQAROjfqcDQgH1P8IILqicaMfffa/HTyGVjnq5mvpWvERGAW2D3WRnBBw7S+HQWhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906987;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Synology-Spam-Status:X-Synology-Spam-Flag:
	 X-Synology-Virus-Status;
	bh=CvPq0PTIO7IeUnu+fmi9+r3WjYLzDFflPKg6XzbrcPs=;
	b=DsYHtJ00jlhDdD7ceb/BetpcrdVLV11VGXHHf5ZnPRn2D0KTir52o3/6F5eb8lTMr0WD
	 5j6uJK2lYs84ZJKJJ2vQDq73uFtXnr12zAg/a2XnVpN7TLD2rvJzqlMLMHwbfC2ILxwWm
	 V7AHJYokcE8OJLunicMdrjabQCal9i8P3yb5s+FPHRbBeOEQHrYZ8AcJ1r3I9TXsPdVio
	 ng1F8UEdGoyFCG+71d1SyUuoSB28D/xXo9GmoY8buDNWbBtFJVx/2Xka4IhBV03TvzscK
	 abfEYs0jOqpyGiVAjBp1lnOij18KBJzwxqejIuwCBIlBTMyP7JQspf/0MoViVKujWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedsolutions.hr;
	spf=pass smtp.mailfrom=embeddedsolutions.hr;
	dkim=pass header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=Z14IMC0r;
	arc=none smtp.remote-ip=85.94.85.137
Received: from embeddedsolutions.hr (mail.embeddedsolutions.hr [85.94.85.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D7B606A31F;
	Sat,  2 Jan 2027 16:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=Z14IMC0r
Received: from Minowboard.voljatel.hr (unknown [192.168.1.66])
	by embeddedsolutions.hr (Postfix) with ESMTP id 57F1D456695D;
	Sat,  2 Jan 2027 17:23:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=embeddedsolutions.hr;
	s=default; t=1798906982;
	bh=bRIGiyo8xgUPnoLAWHAjoItE1iEVgSZW5/KFt6oUh5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z14IMC0ra1yQs16GLWH1f2vS+Nvz2V6h5V30N+mlynXSxQPQbmv3Z6utzunnntbzv
	 DgIIjhPDNTVW3MlNHhDtsI1HvIdm6+NWHZhB1PF+BSH/QUZNgyuiirwmDAvy18DiBv
	 mSmk04OZmHtPAQey/93eIN8J+YEs7Dc3oyM5bUA0=
From: Darko Tominac <darko@embeddedsolutions.hr>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	zhengzongmin <zhengzongmin8@gmail.com>,
	26031212468@stu.xidian.edu.cn,
	Szymon Wilczek <swilczek.lx@gmail.com>,
	Kyle Zeng <kylebot@openai.com>,
	Tristan Madani <tristmd@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] jfs: take an inode's extent address from the inode map
Date: Sat,  2 Jan 2027 17:22:59 +0100
Message-Id: <20270102162301.2078213-2-darko@embeddedsolutions.hr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270102162301.2078213-1-darko@embeddedsolutions.hr>
References: <20270102162301.2078213-1-darko@embeddedsolutions.hr>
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
X-Synology-Spam-Status: score=3.409, required 8, ARC_NA 0, FREEMAIL_CC 0, FROM_HAS_DN 0, TO_DN_SOME 0, FREEMAIL_ENVRCPT 0, R_MISSING_CHARSET 0.5, TAGGED_RCPT 0, __THREADED 0, BROKEN_CONTENT_TYPE 0, MIME_GOOD -0.1, TO_MATCH_ENVRCPT_ALL 0, RCPT_COUNT_SEVEN 0, MID_CONTAINS_FROM 0.5, RCVD_COUNT_ZERO 0, FROM_EQ_ENVFROM 0, MIME_TRACE 0, __NOT_SPOOFED 0, __BODY_URI_ONLY 0, SUSPICIOUS_RECIPS 2.51, NO_RECEIVED -0.001
X-Synology-Spam-Flag: no
X-Synology-Virus-Status: no

diRead() finds the page of an inode through the inode map, but then
keeps the address of the extent that is stored in the inode itself.
diWrite() uses that copy to find the page again. If the copy is wrong,
the inode can be read, but it is written to some other block, or the
commit fails.

All images that reproduced the two reports below have such an inode.
A commit that fails leaves pages pinned, or unpins them twice, which
ends in a hang in lmLogClose() or a BUG in txUnlock().

Keep the address that the inode was read from. The next write of the
inode also repairs its copy on disk.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Link: https://syzkaller.appspot.com/bug?extid=c824290332add8067111
Link: https://syzkaller.appspot.com/bug?extid=a63afa301d1258d09267
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Darko Tominac <darko@embeddedsolutions.hr>
---
 fs/jfs/jfs_imap.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/jfs_imap.c b/fs/jfs/jfs_imap.c
index b84ba4d7d..5f13b6286 100644
--- a/fs/jfs/jfs_imap.c
+++ b/fs/jfs/jfs_imap.c
@@ -296,6 +296,7 @@ int diRead(struct inode *ip)
 	struct iag *iagp;
 	struct metapage *mp;
 	s64 blkno, agstart;
+	pxd_t ixpxd;
 	struct inomap *imap;
 	int block_offset;
 	int inodes_left;
@@ -335,7 +336,8 @@ int diRead(struct inode *ip)
 	/* get disk block number of the page within the inode extent
 	 * that holds the disk inode.
 	 */
-	blkno = INOPBLK(&iagp->inoext[extno], ino, sbi->l2nbperpage);
+	ixpxd = iagp->inoext[extno];
+	blkno = INOPBLK(&ixpxd, ino, sbi->l2nbperpage);
 
 	/* get the ag for the iag */
 	agstart = le64_to_cpu(iagp->agstart);
@@ -383,6 +385,9 @@ int diRead(struct inode *ip)
 		/* copy the disk inode to the in-memory inode */
 		rc = copy_from_dinode(dp, ip);
 
+	/* diWrite() has to find the page that the inode was read from */
+	JFS_IP(ip)->ixpxd = ixpxd;
+
 	release_metapage(mp);
 
 	/* set the ag for the inode */
-- 
2.34.1

