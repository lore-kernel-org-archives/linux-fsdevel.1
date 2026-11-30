Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053924;
	b=ulK9Wops4+vSq2dXIux/VPsMJZTlOjbVMns5oaNh9jzxxxw4XQuDry+3kh2JeeHtGWBe
	 KRXRWbN724JGNxuEuRAyXylBM6WyQzLn+pFQXl8kUrC5k5sCpXFF0s52RLeiX2/YEADOc
	 T/OlN6/2zWhhn1w+vjK8yjloqsUIQr7OptXEOHJnbJ/JDTKODRusXs3rmSBAb58CGP4sW
	 j3742uGhfrQL3i70fWV9wS8tOCfAFymkMOgIRzFUoaomyijrtapK8ke1XozhfZpZUg0/O
	 1zlDSaR2u4CyHw46LzxeOS+PB3sqBX8BQV8Z2prK6e7Z8dM3VcJBP/IgDJHDZ+FOXMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053924;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VxhC1RE+0yqSLF6Kc6OZ7SbKicG7eb/fx1jiUarR29w=;
	b=r5uCHe4ZGKFG7RjniUk2NicW0RJ1SG+b1s7SVPbhinEpaw8lgtZZVJZBv4DBMSc1ay6Z
	 LLV5IMsrBYT5uuvvGI/68uZy8okG1fW1q7Dv2VCjcv/GiLKxeBmLw+w79kiR7+j/OOh+A
	 zF+nNZgkN0LT5FYUt9bZgcOV86nF8DnRjVOYcsShx5bROVDX9PHUrr5u6tcpTfwPSSIwk
	 6dAJkL4Pin9378W8CeoDHs0sUI4+5ZFdewcJ4JpkGn0FIek7Dac9GhV9J1b/qkhO7IafL
	 Rdrb5QdHSG7lwEj/tdIzeUo5Jc49oakst15nnpp7Sc0UUXFRP/oK/JUVLAhtwJz6Yjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX74IPSb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6DE606A320;
	Mon, 30 Nov 2026 15:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX74IPSb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D1AA1F00896;
	Mon, 30 Nov 2026 15:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053924;
	bh=VxhC1RE+0yqSLF6Kc6OZ7SbKicG7eb/fx1jiUarR29w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZX74IPSbm7aBXlkfZjxfH5xvAusl2ikTc1OCMwVuQwJK7xxz2AvYyKB2pW73MKKe4
	 skG5D62UtPPZfMN4yV3vnI2lppsbCQgEw+jQGra0lQmeigrNOe79FruFQWxQxHlUrT
	 +vFUajTrYV+CJNj8p7MKIMruj7NEJY2vDx/xnOBPkiKUGIKgArs+i5BkYYcKd4DNhE
	 tS7C8/oF39P/JEsdNeY05si5oBaMzcdVGa/CCJ7WSOXmhW2Lr9UeRrrtQ1s3Jr3zeh
	 nuyiENQaJR8xFapmV7lbyw+E2ZvKFo/x0lEWuTPQJosbqQ3DIWxzTmJrx4w7HraWwp
	 881P/FkjSqPWA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 30 Nov 2026 16:51:37 +0100
Subject: [PATCH 1/4] xattr: don't route f*xattr() through the *xattrat()
 helpers
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-work-xattr-at_fdcwd-misc-v1-1-ab8a1727f992@kernel.org>
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Andreas Gruenbacher <agruenba@redhat.com>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 =?utf-8?q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=3423; i=brauner@kernel.org;
 h=from:subject:message-id; bh=184H8Nq7EvGEOaoi/oHQ+zWTETM9mOKsaKzF4krhcvE=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzzp4xdeVEPYcCxrU5m0JFF39P2rTqSPiLO2vkGWIfp
 M04uTnyd0cpC4MYF4OsmCKLQ7tJuNxynorNRpkaMHNYmUCGMHBxCsBEKncyMryZ67gmxkHRhK0x
 5GfJ8jpT1SOejzZyyrF8qLx+8s/inV8ZGb5PzHf4ckyvhsv/9c+rPk/iuiZb32lNY3fZ/eXDjAs
 B+9kB
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Commit 6140be90ec70 ("fs/xattr: add *at family syscalls") turned the
f*xattr() system calls into *xattrat() calls with a NULL path and
AT_EMPTY_PATH. Commit f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD
in setxattrat(2) and getxattrat(2)") then made the helpers resolve
AT_FDCWD with an empty path to the current working directory. So
fsetxattr(AT_FDCWD, ...) and fgetxattr(AT_FDCWD, ...) now operate on
the current working directory instead of failing with EBADF.

Do what fchmod() and fchown() do and let the f*xattr() system calls
resolve the file descriptor themselves. They never need a path lookup
and the *xattrat() helpers are left to the path based system calls.

Fixes: f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in setxattrat(2) and getxattrat(2)")
Cc: stable@vger.kernel.org # v6.15+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/xattr.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 56 insertions(+), 5 deletions(-)

diff --git a/fs/xattr.c b/fs/xattr.c
index 0705801a62cc5..8e7cceeb0d23c 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -779,8 +779,27 @@ SYSCALL_DEFINE5(lsetxattr, const char __user *, pathname,
 SYSCALL_DEFINE5(fsetxattr, int, fd, const char __user *, name,
 		const void __user *,value, size_t, size, int, flags)
 {
-	return path_setxattrat(fd, NULL, AT_EMPTY_PATH, name,
-			       value, size, flags);
+	struct xattr_name kname;
+	struct kernel_xattr_ctx ctx = {
+		.cvalue	= value,
+		.kvalue	= NULL,
+		.size	= size,
+		.kname	= &kname,
+		.flags	= flags,
+	};
+	int error;
+
+	CLASS(fd, f)(fd);
+	if (fd_empty(f))
+		return -EBADF;
+
+	error = setxattr_copy(name, &ctx);
+	if (error)
+		return error;
+
+	error = file_setxattr(fd_file(f), &ctx);
+	kvfree(ctx.kvalue);
+	return error;
 }
 
 /*
@@ -918,7 +937,24 @@ SYSCALL_DEFINE4(lgetxattr, const char __user *, pathname,
 SYSCALL_DEFINE4(fgetxattr, int, fd, const char __user *, name,
 		void __user *, value, size_t, size)
 {
-	return path_getxattrat(fd, NULL, AT_EMPTY_PATH, name, value, size);
+	struct xattr_name kname;
+	struct kernel_xattr_ctx ctx = {
+		.value    = value,
+		.size     = size,
+		.kname    = &kname,
+		.flags    = 0,
+	};
+	ssize_t error;
+
+	CLASS(fd, f)(fd);
+	if (fd_empty(f))
+		return -EBADF;
+
+	error = import_xattr_name(&kname, name);
+	if (error)
+		return error;
+
+	return file_getxattr(fd_file(f), &ctx);
 }
 
 /*
@@ -1022,7 +1058,11 @@ SYSCALL_DEFINE3(llistxattr, const char __user *, pathname, char __user *, list,
 
 SYSCALL_DEFINE3(flistxattr, int, fd, char __user *, list, size_t, size)
 {
-	return path_listxattrat(fd, NULL, AT_EMPTY_PATH, list, size);
+	CLASS(fd, f)(fd);
+	if (fd_empty(f))
+		return -EBADF;
+
+	return file_listxattr(fd_file(f), list, size);
 }
 
 /*
@@ -1117,7 +1157,18 @@ SYSCALL_DEFINE2(lremovexattr, const char __user *, pathname,
 
 SYSCALL_DEFINE2(fremovexattr, int, fd, const char __user *, name)
 {
-	return path_removexattrat(fd, NULL, AT_EMPTY_PATH, name);
+	struct xattr_name kname;
+	int error;
+
+	CLASS(fd, f)(fd);
+	if (fd_empty(f))
+		return -EBADF;
+
+	error = import_xattr_name(&kname, name);
+	if (error)
+		return error;
+
+	return file_removexattr(fd_file(f), &kname);
 }
 
 int xattr_list_one(char **buffer, ssize_t *remaining_size, const char *name)

-- 
2.53.0

