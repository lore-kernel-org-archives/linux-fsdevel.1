Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911426;
	b=HfDB/hdM3YTK/09yW6v7Ba/Pms4tAbvos0TzOIwjE/KoBGhkb8cjYXX7fxmwcSddGWbI
	 qJ5u8s9UYqanAXny9PPTuB1Sa+hIjmSNvgz6AfAzl8fNkLrLn23TI/7Qxf15efwZW+BhC
	 AlE60nef2xXJ0/4Qx5tE+au1KMdZ1mJ9d3MDvPQZRCFRK/RgQQW+ZOLFYHgd0lt+N1z4R
	 CNwvaiKWsNVdMPmB5UMwPWV+hhvHNceoh2zwcQI6uAMLPYWHw94QalzWqFvgEbJsOVUpS
	 kxv0r+RNDv9L2jNnHtAHd7VpTsnujjCp8H+AFxq+RwbKwxgCHrL9AH/7jxjRsKEmkJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911426;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WeZtTYPmUfKWwWlzUkRP0seQ+3FlKmaY/6rStce+XX8=;
	b=GLxqv0/qxo7iIWZwFC6mSdveE6RsrwPeVtDaHGS334j67McwToDSD8bl5ndf7955V9N3
	 cx0w75o8PIkKxV1qfhaqdnBihNEEOMMXHFl6KESP+gDJvVmL8LCzPFfiQMasavOMCFroR
	 bllw/4fDr6q2TFhsvoS/krFJEjZ0uD0bKVFZ3X8WciFatD0go+9RI72C+MlRsWgh7MVry
	 zZeFeKqFEY/vJNGJw4HCVut6GQ0/dzA57okt/1vsVA3kmWOtiEEJzc39D62n0Z8ATh5pw
	 1rc+ZLAiYIE3zUTmMBr3xnqJI4u0jFILbU56T1DKRF4ZD0su+qjjvUkU2yAP74MIT6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJNXQz33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4FF606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJNXQz33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EFAB1F00A12;
	Thu, 10 Dec 2026 14:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911426;
	bh=WeZtTYPmUfKWwWlzUkRP0seQ+3FlKmaY/6rStce+XX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AJNXQz33mor/nHbeaZibWJmWN15hM45qifsxGzz+1NXW5rhsH7yu2junpPHqlPBbu
	 6CgG7KmyCIiqA7f6FvjTlh2DTjNLcUyCjLG+HsdvhM0a+QWWyPULb9ENAp6WCuQ6Mp
	 Kr1b0++ddsU810wit9hDkv9s3c67F26g65yWmxC6XG9TWBTCke3bkxpywoYlxEGX5V
	 Ek0UVZO5GXntx4ApaCML9cW8ohAQbuOAs6lGkG17urVKlKvgArfIcvQYcEgRlnZ6FZ
	 kpew37lV6JftRmsDZ+S3DlUaOfnQoKXlImq1UIaaYfAkJRo2o+3fWvNS/TftHodV3Z
	 U852K2LJ+iWEg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:45 +0100
Subject: [PATCH 31/32] selftests/filesystems: check that a rewind brings a
 listing back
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-31-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=7583; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rs4tRlkmsddgskczvz0p0ZmkiU+NxiJu2lG2sZvJcDs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrECaj5NPpqR7A+TYli8xZI9U8wutTwI3wJSN
 isuX1HX1xKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqxAgAKCRCOsFbVPuyx
 LeS7EADn8cVmzu4NNCSn/oX4Vtq0Wt+UzlH1VUdCrwFlFY5JdyHhebq3VhjzkokQrZT9n3V/eQ9
 8fmezqldOVUMuaY+2LuLr7lFolV4VKa9GU7LrcH0R6FEb/pErQj8VoTNZ72aiqrLKwJc+BbYhtf
 1j7/g6ILrRHTwTCt2I/aTcO9d9WYcbDbMgdXFX7QfVrstuHsBzRwUF6Qoe2fS0ckfTe+CRFxu+s
 VELwIVQDYTt7OK/LYpFc7kD40kzUIMYgpcX3vZLoXT/n3QCQsdkBYAtKsmRuk0hSi5KPADOqdKr
 AurhNfQsPTx7Xxb2qo9Mly/LSPjYUPveLh/n9b5l51QaJl6aAfQwod/CvADdz46bvCaKvsWP3jo
 hw43UnP/sr/ItrzyGJ3O5OeGZm+LGdxiCZElac8uWRxRcPmU2nob86wSyqNmQYSE5G5NriI1ST4
 DAZB8hcIV252KxVQPWuhi+0HlG2IYOg5M4O09j4aV8B3An+dysoQYJtRe1ZdES4n2nKovZAT8k6
 60T8U/1MYdhOCXO09DtJZcfoapmUh/73j1gQTpo0OsWsLQ8KwfQDzDEJEj8nRHJ9mb8deVYKPqG
 S1oaZwdwz+GgpGQxspLVsUTdoNoI2lKjpZ+RFmG8485FKskaX8T4Pa6HlrMfcuuHfhduFSI3VgD
 wWtNQpqiEFp0beA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Once a directory has been read to its end getdents64() doesn't ask the
filesystem again until the position is moved. Read a directory on tmpfs
to its end and check:

- that the calls after that return 0

- that a rewind lists everything again and a new entry with it

- that a seek to an entry's d_off goes on behind that entry

- that the end is still the end after a telldir()

- that a dup shares all of that

- and that a removed directory gives ENOENT.

Do that with a 2k, a 32k and a 1M buffer.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/filesystems/.gitignore     |   1 +
 tools/testing/selftests/filesystems/Makefile       |   2 +-
 .../selftests/filesystems/readdir_eof_test.c       | 211 +++++++++++++++++++++
 3 files changed, 213 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/filesystems/.gitignore b/tools/testing/selftests/filesystems/.gitignore
index a5a06c8c426f..04c6d3a818db 100644
--- a/tools/testing/selftests/filesystems/.gitignore
+++ b/tools/testing/selftests/filesystems/.gitignore
@@ -8,3 +8,4 @@ idmapped_tmpfile
 ustat_test
 rw_hint_test
 readdir_fault_test
+readdir_eof_test
diff --git a/tools/testing/selftests/filesystems/Makefile b/tools/testing/selftests/filesystems/Makefile
index 4da7ee163ba1..e0ad1df6a297 100644
--- a/tools/testing/selftests/filesystems/Makefile
+++ b/tools/testing/selftests/filesystems/Makefile
@@ -2,7 +2,7 @@
 
 CFLAGS += $(KHDR_INCLUDES)
 TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test
-TEST_GEN_PROGS += idmapped_tmpfile readdir_fault_test
+TEST_GEN_PROGS += idmapped_tmpfile readdir_fault_test readdir_eof_test
 TEST_GEN_PROGS_EXTENDED := dnotify_test
 
 LOCAL_HDRS += readdir_hold.h
diff --git a/tools/testing/selftests/filesystems/readdir_eof_test.c b/tools/testing/selftests/filesystems/readdir_eof_test.c
new file mode 100644
index 000000000000..babfd998a95a
--- /dev/null
+++ b/tools/testing/selftests/filesystems/readdir_eof_test.c
@@ -0,0 +1,211 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Once a directory has been read to its end getdents64() says so without
+ * asking the filesystem again until the position is moved. Moving it has
+ * to bring the listing back.
+ */
+#define _GNU_SOURCE
+#include <dirent.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <sys/mount.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+
+#include "../kselftest_harness.h"
+
+/* enough for a read with a small buffer to need many calls */
+#define NR_FILES	600
+
+struct listing {
+	int nr;
+	char names[NR_FILES + 8][24];
+	off_t offs[NR_FILES + 8];
+};
+
+FIXTURE(readdir_eof) {
+	char dir[64];
+	bool mounted;
+	int dfd;
+	char *buf;
+	struct listing first, again;
+};
+
+FIXTURE_VARIANT(readdir_eof) {
+	size_t bufsz;
+};
+
+/* what musl reads with */
+FIXTURE_VARIANT_ADD(readdir_eof, buf_2k) {
+	.bufsz = 2048,
+};
+
+/* what glibc reads with */
+FIXTURE_VARIANT_ADD(readdir_eof, buf_32k) {
+	.bufsz = 32768,
+};
+
+FIXTURE_VARIANT_ADD(readdir_eof, buf_1m) {
+	.bufsz = 1048576,
+};
+
+FIXTURE_SETUP(readdir_eof)
+{
+	char name[32];
+	int i, fd;
+
+	self->dfd = -1;
+	if (geteuid())
+		SKIP(return, "test requires root");
+	ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+	ASSERT_EQ(mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL), 0);
+	snprintf(self->dir, sizeof(self->dir), "/tmp/readdir_eof.XXXXXX");
+	ASSERT_TRUE(mkdtemp(self->dir) != NULL);
+	ASSERT_EQ(mount("tmpfs", self->dir, "tmpfs", 0, NULL), 0);
+	self->mounted = true;
+	self->dfd = open(self->dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_GE(self->dfd, 0);
+	for (i = 0; i < NR_FILES; i++) {
+		snprintf(name, sizeof(name), "file-%04d", i);
+		fd = openat(self->dfd, name, O_CREAT | O_WRONLY | O_CLOEXEC, 0600);
+		ASSERT_GE(fd, 0);
+		close(fd);
+	}
+	self->buf = malloc(variant->bufsz);
+	ASSERT_TRUE(self->buf != NULL);
+}
+
+FIXTURE_TEARDOWN(readdir_eof)
+{
+	free(self->buf);
+	if (self->dfd >= 0)
+		close(self->dfd);
+	if (self->mounted)
+		umount2(self->dir, MNT_DETACH);
+	rmdir(self->dir);
+}
+
+/* Read from where @fd is to the end. Returns 0 once getdents64() did. */
+static int list(int fd, char *buf, size_t bufsz, struct listing *l)
+{
+	struct dirent64 *d;
+	long ret, pos;
+
+	l->nr = 0;
+	for (;;) {
+		ret = syscall(__NR_getdents64, fd, buf, bufsz);
+		if (ret <= 0)
+			return ret;
+		for (pos = 0; pos < ret; pos += d->d_reclen) {
+			d = (struct dirent64 *)(buf + pos);
+			if (l->nr == NR_FILES + 8)
+				return -E2BIG;
+			snprintf(l->names[l->nr], sizeof(l->names[0]), "%.*s",
+				 (int)sizeof(l->names[0]) - 1, d->d_name);
+			l->offs[l->nr] = d->d_off;
+			l->nr++;
+		}
+	}
+}
+
+#define LIST(fd, l) list(fd, self->buf, variant->bufsz, l)
+#define GETDENTS(fd) syscall(__NR_getdents64, fd, self->buf, variant->bufsz)
+
+TEST_F(readdir_eof, stays_at_the_end)
+{
+	ASSERT_EQ(LIST(self->dfd, &self->first), 0);
+	EXPECT_EQ(self->first.nr, NR_FILES + 2);
+	EXPECT_EQ(GETDENTS(self->dfd), 0);
+	EXPECT_EQ(GETDENTS(self->dfd), 0);
+}
+
+TEST_F(readdir_eof, rewind)
+{
+	int fd;
+
+	ASSERT_EQ(LIST(self->dfd, &self->first), 0);
+	ASSERT_EQ(GETDENTS(self->dfd), 0);
+
+	fd = openat(self->dfd, "new", O_CREAT | O_WRONLY | O_CLOEXEC, 0600);
+	ASSERT_GE(fd, 0);
+	close(fd);
+
+	ASSERT_EQ(lseek(self->dfd, 0, SEEK_SET), 0);
+	ASSERT_EQ(LIST(self->dfd, &self->again), 0);
+	EXPECT_EQ(self->again.nr, self->first.nr + 1);
+}
+
+TEST_F(readdir_eof, seek_to_an_entry)
+{
+	int i, from = NR_FILES / 2;
+
+	ASSERT_EQ(LIST(self->dfd, &self->first), 0);
+	ASSERT_EQ(self->first.nr, NR_FILES + 2);
+	ASSERT_EQ(GETDENTS(self->dfd), 0);
+
+	/* the listing goes on behind the entry whose d_off this is */
+	ASSERT_EQ(lseek(self->dfd, self->first.offs[from], SEEK_SET),
+		  self->first.offs[from]);
+	ASSERT_EQ(LIST(self->dfd, &self->again), 0);
+	ASSERT_EQ(self->again.nr, self->first.nr - from - 1);
+	for (i = 0; i < self->again.nr; i++)
+		ASSERT_STREQ(self->again.names[i],
+			     self->first.names[from + 1 + i]);
+}
+
+TEST_F(readdir_eof, tell_at_the_end)
+{
+	ASSERT_EQ(LIST(self->dfd, &self->first), 0);
+	ASSERT_EQ(GETDENTS(self->dfd), 0);
+
+	/* telldir() */
+	ASSERT_GE(lseek(self->dfd, 0, SEEK_CUR), 0);
+	EXPECT_EQ(GETDENTS(self->dfd), 0);
+	EXPECT_EQ(GETDENTS(self->dfd), 0);
+
+	ASSERT_EQ(lseek(self->dfd, 0, SEEK_SET), 0);
+	ASSERT_EQ(LIST(self->dfd, &self->again), 0);
+	EXPECT_EQ(self->again.nr, self->first.nr);
+}
+
+TEST_F(readdir_eof, shared_with_a_dup)
+{
+	int fd;
+
+	fd = dup(self->dfd);
+	ASSERT_GE(fd, 0);
+
+	ASSERT_EQ(LIST(self->dfd, &self->first), 0);
+	EXPECT_EQ(GETDENTS(fd), 0);
+
+	ASSERT_EQ(lseek(fd, 0, SEEK_SET), 0);
+	ASSERT_EQ(LIST(self->dfd, &self->again), 0);
+	EXPECT_EQ(self->again.nr, self->first.nr);
+	EXPECT_EQ(GETDENTS(fd), 0);
+	close(fd);
+}
+
+TEST_F(readdir_eof, removed_directory)
+{
+	int fd;
+
+	ASSERT_EQ(mkdirat(self->dfd, "sub", 0700), 0);
+	fd = openat(self->dfd, "sub", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_GE(fd, 0);
+
+	ASSERT_EQ(LIST(fd, &self->first), 0);
+	EXPECT_EQ(self->first.nr, 2);
+	EXPECT_EQ(GETDENTS(fd), 0);
+
+	ASSERT_EQ(unlinkat(self->dfd, "sub", AT_REMOVEDIR), 0);
+	EXPECT_EQ(GETDENTS(fd), -1);
+	EXPECT_EQ(errno, ENOENT);
+	close(fd);
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

