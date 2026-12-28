Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466800;
	b=xoNZVb88XYoxAPUnGichSDPxnoAJgD74ozo/BVXipSdBoN/uQm8r+N5dMOlFxN4q9jvf
	 +X/Sane5yJHsxROD9TFSNriLvFxKW8dHCtyiR406xlSlw1/D3Ghq2qBP+yGh9WPR2eT8t
	 G8zcGV0RINjJcQCPdLVoUw1jO86R2JQNd9yH0h9/D85od3iM0gwRSdh2Ew42duvuJTTRJ
	 4RSymHdNApr1TAz8Kf+EAfYmdsSwz90K5QLiB6dislfyTYroxo70fwOrXZXTjvyLQqHve
	 R8Frqe6/vuo25S/sdjbV2AQmmAEyf8CFDihN5ceWZp9DQ9nP0aXFxkkqAmaEhY2Wa0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466800;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hocUiEdB6RlyauUw2vTmzkvtYwwznUpOvOOl35QnH5Y=;
	b=L+2fR/NUx4lAfUPKpSCvvyTfcYEPiHHN4fwXNBGz4zGv1CL+THOphn87kVNyLcCszxWj
	 3S1qFksJROjaeUmxWCOQxarpGNMaB3NOJ9Ij70g+kjD0e7Q5uW5tqjLBumSABL34ovS8u
	 CUC8jansJJaN4l3JhhNAh0QziBo/RVtSUMfPvjyNsoLRZBuvz2j4EWXuWHaklIFYDmCvc
	 sy4W+lKVuM6npw5H1YDW+rSuTlqZvawkM8Mc6vGfqE+DToW3cAJ97erObvFAU8HQSyG60
	 3eEfhs386PRX01bcMgKzHsZQAYoUfFd+HqlQxH+rntCD5nm1sZ9OnnC4zC+Bbz04HEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AIdmG8i8;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26BC606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 14:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AIdmG8i8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ho
	cUiEdB6RlyauUw2vTmzkvtYwwznUpOvOOl35QnH5Y=; b=AIdmG8i8LOEXsKpFHW
	c14GGQDs32mEbZCmR2ePvspziB6A/qnF1bOuQkxPMfCZX0azcBTD8skySW1ZE4v8
	M4RwsFH0Y8ZGA0v0Fmv/KLfdnRdr8DVP6zO4KdlnQu/YKAacbO419IYVkmHf4k7w
	B1IGuqPN2GHUrlCxmRzxLpHo8=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgB3wnPhbDJrVVz9OQ--.2475S2;
	Mon, 28 Dec 2026 22:06:26 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: viro@zeniv.linux.org.uk
Cc: brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] vfs: reject truncation of immutable files
Date: Mon, 28 Dec 2026 14:06:25 +0000
Message-Id: <20261228140625.3605808-1-shawnq1@163.com>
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
X-CM-TRANSID:PygvCgB3wnPhbDJrVVz9OQ--.2475S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw48KFy5GryDJw1Uuw1Utrb_yoW8ZFWDpF
	9YkayYg395Gw10gr92qFs2gw4SkF48Wr4UZFyqq348JasxXr90gry3tw1Yga1UJr1fAr1a
	qFW5KFZxuF1xAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8vtAUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwK6yGsybOK92AAA3N

Truncation through a writable file descriptor does not necessarily pass
through the filesystem's setattr implementation.  In particular,
notify_change() only rejects immutable inodes for a subset of attribute
changes, and ATTR_SIZE is not included in that set.  Several filesystems
therefore accept a size change for an immutable inode.

This can be triggered by opening a file for writing, setting
FS_IMMUTABLE_FL while that descriptor remains open, and then calling
ftruncate() on the descriptor.  The append-only check in do_ftruncate()
does not cover this case.

Reject immutable inodes in do_truncate() while holding the inode lock, so
all callers are protected and the check cannot race with attribute
changes.  Also check the real inode in do_ftruncate(), alongside the
append-only check, to preserve the expected early rejection for stacked
filesystems.

The inode lock serializes the check with changes to the immutable flag.
The behavior matches the existing append-only protection and prevents
size changes without affecting truncation of mutable files.


Tested: build of fs/open.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
fs/open.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/open.c b/fs/open.c
index 6c85a78fd5db5..d1068315f63fd 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -64,6 +64,11 @@ int do_truncate(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (ret)
 		return ret;
 
+	if (IS_IMMUTABLE(dentry->d_inode)) {
+		inode_unlock(dentry->d_inode);
+		return -EPERM;
+	}
+
 	/* Note any delegations or leases have already been broken: */
 	ret = notify_change(idmap, dentry, &newattrs, NULL);
 	inode_unlock(dentry->d_inode);
@@ -181,6 +186,8 @@ int do_ftruncate(struct file *file, loff_t length, unsigned int flags)
 	/* Check IS_APPEND on real upper inode */
 	if (IS_APPEND(file_inode(file)))
 		return -EPERM;
+	if (IS_IMMUTABLE(file_inode(file)))
+		return -EPERM;
 
 	error = security_file_truncate(file);
 	if (error)
-- 
2.47.1

