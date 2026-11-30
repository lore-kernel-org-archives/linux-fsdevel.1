Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053930;
	b=4+sk9HU0r5vSkiyqdRGjAyuYRKc+Q19BD+u/KdY9ZRCp+Nrclcht4cyzILet3vaYk+Lc
	 tQEhRi8qdYzMHjfrzIj91ALgEOEyOUzt4gYpv2wJA8z6WEa+3jj6pLT+2p00Dx0pmMQUx
	 77FZlCNXZfRft5urR8ee9NWWpNlzco7X//ZRGhWBa+5wpnLJyUi7hMxNIQwHNLIc5ODgf
	 PvIsp3hg1CvaLkKPL1yMywfIf3IwZLf1mJU5VOQVE91hyHSWztsC84iTfG6QYmVTyMsz2
	 3FWPJ21zSVcp8B/r73nWI5bnABwWS/6L/TD1PcmOmW/7yvf6LyieH2e+HWecwhDLZ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053930;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/OyuCinDCyDxVbV6TEKChSy8twf63jdqQKkuYcmAmzw=;
	b=2ko+PnJ5PbI7pFN6+X5DUPDrRjyshFbMhZ6zd/O6fzdj0RaE8/bka4vuMgn8FkY4BS2t
	 6C2cjfUVA0xcpLAsp5L4zAmjskdcKpV8YDT86pTCgIPcywHmvypTqflkaRHF1ueQ2GBma
	 RXSsZh7uYUKm2KldFDkuDHwxds2EdA/IumCF0g54aLeqrhtupYJn0iN3iLYDyBhzj7awR
	 hO7GIub58PLMyxooTeQV88vqC6Y7LwcsVsGx9GvSG5DUWHS7cnOo9JmKe0pbCqamkXvhV
	 hJTvLQI7qrz26j/SJIVfEiZpldtpaIsp5xpdbhgBF7ExwfpkPmnUk2gKcim6IsIo1/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REjyRggw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905EE606A327;
	Mon, 30 Nov 2026 15:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REjyRggw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259F31F0092C;
	Mon, 30 Nov 2026 15:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053930;
	bh=/OyuCinDCyDxVbV6TEKChSy8twf63jdqQKkuYcmAmzw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=REjyRggw86XU8Ufou5YRE67KP29YVdzltV7EJEmpMzYLfMoiS+Ozu13hlGlYSIsoz
	 EApDn6NdsQKH2Yf7dLdkr4MZCVKBwg4TVZOxMHv/r9g5YkXIkVS2rtrppoXrlNWPej
	 NwWFYW8FpTAb0enIy/sg0YMPVrPzlFy+S5mCtaX+Jw9iptFadwAXIjJ/anjs43Vc0r
	 yV2P1dxWfNZcrtVQXCnYMOPvQu19fz6XkqnWcQrjtIlKrWqLdoxScsyc+e4+xceEOL
	 H2Sdxj/DUrmHWnuRWnhg0+a+XjSu9Q4QOxSb7JZ7lmEklsdS0VZ5QUxhbDXn/EosKf
	 0FZkc1yyIK1Xg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 30 Nov 2026 16:51:39 +0100
Subject: [PATCH 3/4] selftests/xattr: add AT_FDCWD tests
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
Message-Id: <20261130-work-xattr-at_fdcwd-misc-v1-3-ab8a1727f992@kernel.org>
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Andreas Gruenbacher <agruenba@redhat.com>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 =?utf-8?q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=9393; i=brauner@kernel.org;
 h=from:subject:message-id; bh=TDDlCN4VUDxoDR/Nb4DoBspNoONlpKDn1dj13mZiZ0c=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzzp4tsy1QSuDb5xkLzl+7NfHxn9RekcR/t/2EK/h+m
 vrOavx8oaOUhUGMi0FWTJHFod0kXG45T8Vmo0wNmDmsTCBDGLg4BWAiF4sY/gdazEjj+BOZOvn+
 pT+vlp8vuDpL73DM/foni7lz58U+fV/M8N9Vcf1C2eLg7T9mfXxQVGC+lleX08WPQ0cg6sjhHK3
 YVDYA
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Add tests for the AT_FDCWD handling of the xattr system calls:

- f*xattr() with AT_FDCWD fail with EBADF and leave the cwd alone
- *xattrat() with AT_FDCWD, an empty or NULL path and AT_EMPTY_PATH
  operate on the cwd
- *xattrat() with any other negative dfd still fail with EBADF

Without the fixes fsetxattr() and fgetxattr() operate on the cwd and
listxattrat() and removexattrat() fail with EBADF.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 .../testing/selftests/filesystems/xattr/.gitignore |   1 +
 tools/testing/selftests/filesystems/xattr/Makefile |   3 +-
 .../selftests/filesystems/xattr/xattr_fdcwd_test.c | 265 +++++++++++++++++++++
 3 files changed, 268 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/filesystems/xattr/.gitignore b/tools/testing/selftests/filesystems/xattr/.gitignore
index 092d14094c0f6..fb7ef25ef077b 100644
--- a/tools/testing/selftests/filesystems/xattr/.gitignore
+++ b/tools/testing/selftests/filesystems/xattr/.gitignore
@@ -1,3 +1,4 @@
 xattr_socket_test
 xattr_sockfs_test
 xattr_socket_types_test
+xattr_fdcwd_test
diff --git a/tools/testing/selftests/filesystems/xattr/Makefile b/tools/testing/selftests/filesystems/xattr/Makefile
index 95364ffb10e91..3b466c13d5811 100644
--- a/tools/testing/selftests/filesystems/xattr/Makefile
+++ b/tools/testing/selftests/filesystems/xattr/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 
 CFLAGS += $(KHDR_INCLUDES)
-TEST_GEN_PROGS := xattr_socket_test xattr_sockfs_test xattr_socket_types_test
+TEST_GEN_PROGS := xattr_socket_test xattr_sockfs_test xattr_socket_types_test \
+		  xattr_fdcwd_test
 
 include ../../lib.mk
diff --git a/tools/testing/selftests/filesystems/xattr/xattr_fdcwd_test.c b/tools/testing/selftests/filesystems/xattr/xattr_fdcwd_test.c
new file mode 100644
index 0000000000000..c782c057b6650
--- /dev/null
+++ b/tools/testing/selftests/filesystems/xattr/xattr_fdcwd_test.c
@@ -0,0 +1,265 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (c) 2026 Christian Brauner <brauner@kernel.org>
+/*
+ * Test AT_FDCWD handling of the f*xattr() and *xattrat() system calls.
+ *
+ * f*xattr() only take file descriptors and must fail with EBADF for
+ * AT_FDCWD. *xattrat() with AT_FDCWD, an empty or NULL path and
+ * AT_EMPTY_PATH operate on the current working directory.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+/* Must come before <sys/xattr.h> or struct xattr_args is hidden. */
+#include <linux/xattr.h>
+#include <sys/xattr.h>
+#include <unistd.h>
+
+#include "../../kselftest_harness.h"
+
+#define TEST_XATTR_NAME		"user.testattr"
+#define TEST_XATTR_VALUE	"testvalue"
+
+static const char *const empty_paths[] = { "", NULL };
+
+static int sys_setxattrat(int dfd, const char *path, unsigned int at_flags,
+			  const char *name, const void *value, size_t size,
+			  int flags)
+{
+	struct xattr_args args = {
+		.value	= (uintptr_t)value,
+		.size	= size,
+		.flags	= flags,
+	};
+
+	return syscall(__NR_setxattrat, dfd, path, at_flags, name, &args,
+		       sizeof(args));
+}
+
+static ssize_t sys_getxattrat(int dfd, const char *path,
+			      unsigned int at_flags, const char *name,
+			      void *value, size_t size)
+{
+	struct xattr_args args = {
+		.value	= (uintptr_t)value,
+		.size	= size,
+	};
+
+	return syscall(__NR_getxattrat, dfd, path, at_flags, name, &args,
+		       sizeof(args));
+}
+
+static ssize_t sys_listxattrat(int dfd, const char *path,
+			       unsigned int at_flags, char *list, size_t size)
+{
+	return syscall(__NR_listxattrat, dfd, path, at_flags, list, size);
+}
+
+static int sys_removexattrat(int dfd, const char *path,
+			     unsigned int at_flags, const char *name)
+{
+	return syscall(__NR_removexattrat, dfd, path, at_flags, name);
+}
+
+static bool list_has_name(const char *list, ssize_t len, const char *name)
+{
+	for (const char *p = list; p < list + len; p += strlen(p) + 1) {
+		if (!strcmp(p, name))
+			return true;
+	}
+	return false;
+}
+
+/* Each test runs in a fresh directory in /tmp that is its cwd. */
+FIXTURE(xattr_fdcwd)
+{
+	char dir[PATH_MAX];
+	int cwd_fd;
+};
+
+FIXTURE_SETUP(xattr_fdcwd)
+{
+	int ret;
+
+	self->cwd_fd = open(".", O_PATH | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_GE(self->cwd_fd, 0);
+
+	snprintf(self->dir, sizeof(self->dir), "/tmp/xattr_fdcwd_test.XXXXXX");
+	ASSERT_NE(mkdtemp(self->dir), NULL);
+
+	ret = setxattr(self->dir, TEST_XATTR_NAME, TEST_XATTR_VALUE,
+		       strlen(TEST_XATTR_VALUE), 0);
+	if (ret < 0 && errno == EOPNOTSUPP) {
+		rmdir(self->dir);
+		SKIP(return, "user.* xattrs not supported in /tmp");
+	}
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(removexattr(self->dir, TEST_XATTR_NAME), 0);
+
+	ASSERT_EQ(chdir(self->dir), 0);
+}
+
+FIXTURE_TEARDOWN(xattr_fdcwd)
+{
+	EXPECT_EQ(fchdir(self->cwd_fd), 0);
+	EXPECT_EQ(rmdir(self->dir), 0);
+	close(self->cwd_fd);
+}
+
+TEST_F(xattr_fdcwd, fsetxattr)
+{
+	char buf[64];
+
+	ASSERT_EQ(fsetxattr(AT_FDCWD, TEST_XATTR_NAME, TEST_XATTR_VALUE,
+			    strlen(TEST_XATTR_VALUE), 0), -1);
+	ASSERT_EQ(errno, EBADF);
+
+	/* The cwd must not have been touched. */
+	ASSERT_EQ(getxattr(".", TEST_XATTR_NAME, buf, sizeof(buf)), -1);
+	ASSERT_EQ(errno, ENODATA);
+}
+
+TEST_F(xattr_fdcwd, fgetxattr)
+{
+	char buf[64];
+
+	ASSERT_EQ(setxattr(".", TEST_XATTR_NAME, TEST_XATTR_VALUE,
+			   strlen(TEST_XATTR_VALUE), 0), 0);
+
+	ASSERT_EQ(fgetxattr(AT_FDCWD, TEST_XATTR_NAME, buf, sizeof(buf)), -1);
+	ASSERT_EQ(errno, EBADF);
+}
+
+TEST_F(xattr_fdcwd, flistxattr)
+{
+	char list[256];
+
+	ASSERT_EQ(setxattr(".", TEST_XATTR_NAME, TEST_XATTR_VALUE,
+			   strlen(TEST_XATTR_VALUE), 0), 0);
+
+	ASSERT_EQ(flistxattr(AT_FDCWD, list, sizeof(list)), -1);
+	ASSERT_EQ(errno, EBADF);
+}
+
+TEST_F(xattr_fdcwd, fremovexattr)
+{
+	char buf[64];
+
+	ASSERT_EQ(setxattr(".", TEST_XATTR_NAME, TEST_XATTR_VALUE,
+			   strlen(TEST_XATTR_VALUE), 0), 0);
+
+	ASSERT_EQ(fremovexattr(AT_FDCWD, TEST_XATTR_NAME), -1);
+	ASSERT_EQ(errno, EBADF);
+
+	/* The cwd must not have been touched. */
+	ASSERT_EQ(getxattr(".", TEST_XATTR_NAME, buf, sizeof(buf)),
+		  (ssize_t)strlen(TEST_XATTR_VALUE));
+}
+
+TEST_F(xattr_fdcwd, setxattrat)
+{
+	char buf[64];
+
+	for (size_t i = 0; i < ARRAY_SIZE(empty_paths); i++) {
+		ASSERT_EQ(sys_setxattrat(AT_FDCWD, empty_paths[i],
+					 AT_EMPTY_PATH, TEST_XATTR_NAME,
+					 TEST_XATTR_VALUE,
+					 strlen(TEST_XATTR_VALUE), 0), 0);
+
+		ASSERT_EQ(getxattr(".", TEST_XATTR_NAME, buf, sizeof(buf)),
+			  (ssize_t)strlen(TEST_XATTR_VALUE));
+		ASSERT_EQ(memcmp(buf, TEST_XATTR_VALUE,
+				 strlen(TEST_XATTR_VALUE)), 0);
+		ASSERT_EQ(removexattr(".", TEST_XATTR_NAME), 0);
+	}
+}
+
+TEST_F(xattr_fdcwd, getxattrat)
+{
+	char buf[64];
+
+	ASSERT_EQ(setxattr(".", TEST_XATTR_NAME, TEST_XATTR_VALUE,
+			   strlen(TEST_XATTR_VALUE), 0), 0);
+
+	for (size_t i = 0; i < ARRAY_SIZE(empty_paths); i++) {
+		memset(buf, 0, sizeof(buf));
+		ASSERT_EQ(sys_getxattrat(AT_FDCWD, empty_paths[i],
+					 AT_EMPTY_PATH, TEST_XATTR_NAME,
+					 buf, sizeof(buf)),
+			  (ssize_t)strlen(TEST_XATTR_VALUE));
+		ASSERT_EQ(memcmp(buf, TEST_XATTR_VALUE,
+				 strlen(TEST_XATTR_VALUE)), 0);
+	}
+}
+
+TEST_F(xattr_fdcwd, listxattrat)
+{
+	char list[256];
+	ssize_t len;
+
+	ASSERT_EQ(setxattr(".", TEST_XATTR_NAME, TEST_XATTR_VALUE,
+			   strlen(TEST_XATTR_VALUE), 0), 0);
+
+	for (size_t i = 0; i < ARRAY_SIZE(empty_paths); i++) {
+		len = sys_listxattrat(AT_FDCWD, empty_paths[i], AT_EMPTY_PATH,
+				      list, sizeof(list));
+		ASSERT_GT(len, 0) {
+			TH_LOG("listxattrat() failed: %s", strerror(errno));
+		}
+		ASSERT_TRUE(list_has_name(list, len, TEST_XATTR_NAME));
+	}
+}
+
+TEST_F(xattr_fdcwd, removexattrat)
+{
+	char buf[64];
+
+	for (size_t i = 0; i < ARRAY_SIZE(empty_paths); i++) {
+		ASSERT_EQ(setxattr(".", TEST_XATTR_NAME, TEST_XATTR_VALUE,
+				   strlen(TEST_XATTR_VALUE), 0), 0);
+
+		ASSERT_EQ(sys_removexattrat(AT_FDCWD, empty_paths[i],
+					    AT_EMPTY_PATH, TEST_XATTR_NAME), 0) {
+			TH_LOG("removexattrat() failed: %s", strerror(errno));
+		}
+
+		ASSERT_EQ(getxattr(".", TEST_XATTR_NAME, buf, sizeof(buf)), -1);
+		ASSERT_EQ(errno, ENODATA);
+	}
+}
+
+/* AT_FDCWD is special, any other negative dfd is still a bad fd. */
+TEST_F(xattr_fdcwd, xattrat_bad_dfd)
+{
+	char buf[256];
+
+	for (size_t i = 0; i < ARRAY_SIZE(empty_paths); i++) {
+		ASSERT_EQ(sys_setxattrat(-1, empty_paths[i], AT_EMPTY_PATH,
+					 TEST_XATTR_NAME, TEST_XATTR_VALUE,
+					 strlen(TEST_XATTR_VALUE), 0), -1);
+		ASSERT_EQ(errno, EBADF);
+
+		ASSERT_EQ(sys_getxattrat(-1, empty_paths[i], AT_EMPTY_PATH,
+					 TEST_XATTR_NAME, buf, sizeof(buf)), -1);
+		ASSERT_EQ(errno, EBADF);
+
+		ASSERT_EQ(sys_listxattrat(-1, empty_paths[i], AT_EMPTY_PATH,
+					  buf, sizeof(buf)), -1);
+		ASSERT_EQ(errno, EBADF);
+
+		ASSERT_EQ(sys_removexattrat(-1, empty_paths[i], AT_EMPTY_PATH,
+					    TEST_XATTR_NAME), -1);
+		ASSERT_EQ(errno, EBADF);
+	}
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

