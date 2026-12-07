Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654260;
	b=rCweVGNmOX/ykQ1d9c0TSfGVjUW7oGQotrNSV5Pxboi54AIio1XaJGeIgXpDvHHagFzQ
	 0WyhkGZ/FtYHqnY0hSTwT9XYVWyyZfTifnaohMBqAW7JTvl8+08rUBvyqyRCCm4Ptwg8N
	 ssCiFXJQ5MgkpDUNU85VR6rage+uzGIwJKVwyncOslgN0SkO/bn0KgZxfUldzG2sXAQbt
	 rxWE6sT8FMWpVbyUqJyzFTSAi1d1JorSJXNv+ZHqsUyD/+GrPzKFfVS2Dg1XUzUWu1YkG
	 3bREHpzUcHQYfA9I+icBl9ALyluFVAS78mg4lPXM8mnlNF2xyyjgkEimjzR6CkxBFOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654260;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yVXjIRdkL/332Iz8qvLry0L+3JRfkjTAf0V/6fCCO4I=;
	b=gfqMAE8JZUVhwzFQbbldiaI5irR+f90dgCQ2fbem0kRrt+56dN48BL7+qv4WH9y8Qu06
	 YGlGIZDVt5f9nYdsp4QglNXpZ/Ik5Bkr3DViQ42eFk0na7FoJ65xSVJLmZ4z7NqvSRGcT
	 i8m5JoTqvoHhsm7VIQjkydQ3Reewc3Wu/GRIKFyztcg3+UnwjhOBbU8MWHYmcap3C808m
	 +GJK9MOEk5TepPsXWxku4HM0EcBJOTOsYmmUKkCeY0tRcL2bYOfCeuA4Uov/o3v8uW2Ro
	 217s1D9kfmm7Tyft3yLEFQZkzMOUWU4NlrezU63b0A8pjc0oPOwYnBY6dNtT4pCw45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUw2sTMK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B082606A686;
	Mon,  7 Dec 2026 14:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUw2sTMK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFC9E1F00A1F;
	Mon,  7 Dec 2026 14:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654259;
	bh=yVXjIRdkL/332Iz8qvLry0L+3JRfkjTAf0V/6fCCO4I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cUw2sTMKzCvJSXm2t8FNIhfz56haWnOEedaimVKcHSRVX8Pg6eEO3ySd8a057dNGw
	 8TCuWiJWVyXDXNU8Enjxuqs3sSIF3QVQK++JdLFrrbls2yRlUEBcVYMLc72ydaMG1R
	 6dZwURAywDCxwXWXC4cDWh7zXeSQhvZzFaaSjQqMyoEM3wfaWMEuJv37ThgvENam6B
	 MHbyP5iJarH4vZYnlzXmCaJ6wdcdb+Ni/MVh21Vmx1OB4tJ9hlkxr86wq1JXIlxkSz
	 N9V43OezzNJRlIdksMLvRtqJPxiLpnqLM6C7ZkKvCAlGyz3zFlG/XUHk6P6OqHtJeU
	 XWgkaTBCj+boA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:36:56 +0100
Subject: [PATCH RFC v5 3/9] selftests/pidfd: add inode ownership and
 permission tests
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
Message-Id: <20261207-work-pidfs-inode-owner-v5-3-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=10627; i=brauner@kernel.org;
 h=from:subject:message-id; bh=aqWFETudX75jAfegr7tsf5RmDAZ3nqwe0PY7QWquqVY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSbGLoBtrMCxBstgT7//0qNw4/nN4dqVx2OG
 6dqMUhzzNuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbEmwAKCRCOsFbVPuyx
 LQVaEACP2vUR7Cn5scofL/ffTFcnzFAwJOPb5G7klycuCjGeEHi4qQC7pnD34sM8T1f6BjuUUUs
 dBdWPVM42nTDZY7aYPG9eaLYG9rDda5FHkk68yVTtYqOtTcBPQAaddbhyvkDDbGZBxMx5oX+1sX
 AwuMAutRtKXqGf++7GjK6WIEOpZde9kILK31pHWslfNEFtXzvBJUfa4tkc3dk/jDDfJMXFf8mzH
 2Ju+Vxq8DamgQiDUNrc/vvXwI4jpkLl5nSMxFWiCZBqm9KmkWfZK/fecWPcBcDDwdEq8p7rKEA/
 HdpHw0DopTzs42WEbpabcmn+NjSrihCbN70hlbcIuQ3rJ2fqPPN+O9xw4zEUu9MZ/+9y+95uCH5
 Q6zHpkWmCsgQsH5d5Kb5vM99v/bpOLmm24PgLxz6n16iItylyTcMn8yohPj80U1mnlCQDlsrMZ/
 b6tfxp8Nz0xZ3pC0iNzBbp2m/8zQMLFzOKqSCeIyjKftgU/9XZ5uN+Mn5YsMoQg0HLxSdNW+daz
 PgLjracy/XFhX89Sr/2rNRT0YYWWWFR2ARZvsSImxQtWQibO5zhDAQ/1nRS4b1+8XAd4OfFIKOf
 PdRgNuTbiWHE613pE2hDPWY7fLj3RI9+U7rW90UWtfI7izZjcdAUs99ifxKL16tB7x6woHJ8i5K
 ltv8WYWtB418e0g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Test the pidfs inode ownership reporting (via fstat) and the permission
model (via user.* xattr operations that trigger pidfs_permission()):

Ownership tests:
- owner_self: own pidfd reports caller's uid/gid
- owner_child: child pidfd reports correct ownership
- owner_child_changed_uid: ownership tracks live credential changes
- owner_exited_child: ownership persists after exit and reap
- owner_exited_child_changed_uid: exit_cred preserves changed credentials
- owner_kthread: kernel thread pidfd reports root ownership

Permission tests:
- permission_same_user: same-user xattr access succeeds (EOPNOTSUPP)
- permission_different_user_denied: cross-user access denied (EACCES)

The user.* xattr namespace is used to exercise pidfs_permission() from
userspace: xattr_permission() calls inode_permission() for user.* on
S_IFREG inodes, so fgetxattr() returns EOPNOTSUPP when permission is
granted (no handler) and EACCES when denied.

Tests requiring root skip gracefully via SKIP().

Signed-off-by: Christian Brauner <brauner@kernel.org>
---
 tools/testing/selftests/pidfd/.gitignore           |   1 +
 tools/testing/selftests/pidfd/Makefile             |   3 +-
 tools/testing/selftests/pidfd/pidfd.h              |  77 +++++++
 .../selftests/pidfd/pidfd_inode_owner_test.c       | 255 +++++++++++++++++++++
 4 files changed, 335 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/pidfd/.gitignore b/tools/testing/selftests/pidfd/.gitignore
index 4cd8ec7fd349..3fe8bbfbc598 100644
--- a/tools/testing/selftests/pidfd/.gitignore
+++ b/tools/testing/selftests/pidfd/.gitignore
@@ -13,3 +13,4 @@ pidfd_exec_helper
 pidfd_xattr_test
 pidfd_setattr_test
 pidfd_autoreap_test
+pidfd_inode_owner_test
diff --git a/tools/testing/selftests/pidfd/Makefile b/tools/testing/selftests/pidfd/Makefile
index 4211f91e9af8..bd3cc8890488 100644
--- a/tools/testing/selftests/pidfd/Makefile
+++ b/tools/testing/selftests/pidfd/Makefile
@@ -4,7 +4,8 @@ CFLAGS += -g $(KHDR_INCLUDES) $(TOOLS_INCLUDES) -pthread -Wall
 TEST_GEN_PROGS := pidfd_test pidfd_fdinfo_test pidfd_open_test \
 	pidfd_poll_test pidfd_wait pidfd_getfd_test pidfd_setns_test \
 	pidfd_file_handle_test pidfd_bind_mount pidfd_info_test \
-	pidfd_xattr_test pidfd_setattr_test pidfd_autoreap_test
+	pidfd_xattr_test pidfd_setattr_test pidfd_autoreap_test \
+	pidfd_inode_owner_test
 
 TEST_GEN_PROGS_EXTENDED := pidfd_exec_helper
 
diff --git a/tools/testing/selftests/pidfd/pidfd.h b/tools/testing/selftests/pidfd/pidfd.h
index cf146d327334..b88d17e495ae 100644
--- a/tools/testing/selftests/pidfd/pidfd.h
+++ b/tools/testing/selftests/pidfd/pidfd.h
@@ -328,4 +328,81 @@ static inline int sys_execveat(int dirfd, const char *pathname,
         return syscall(__NR_execveat, dirfd, pathname, argv, envp, flags);
 }
 
+/*
+ * Create a child that waits in pause() until it is killed. Return its pid
+ * and its pidfd in @pidfd, or -1 on error.
+ */
+static inline pid_t create_paused_child(int *pidfd)
+{
+	int pipe_fds[2];
+	pid_t pid;
+	char c;
+
+	*pidfd = -1;
+	if (pipe(pipe_fds))
+		return -1;
+
+	pid = create_child(pidfd, 0);
+	if (pid == 0) {
+		close(pipe_fds[0]);
+		write_nointr(pipe_fds[1], "c", 1);
+		close(pipe_fds[1]);
+		pause();
+		_exit(EXIT_SUCCESS);
+	}
+
+	/* Wait until the child runs. */
+	close(pipe_fds[1]);
+	if (pid > 0 && read_nointr(pipe_fds[0], &c, 1) != 1)
+		pid = -1;
+	close(pipe_fds[0]);
+	return pid;
+}
+
+/* Kill and reap a child from create_paused_child() and close its pidfd. */
+static inline void destroy_paused_child(pid_t pid, int pidfd)
+{
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		sys_waitid(P_PID, pid, NULL, WEXITED);
+	}
+	if (pidfd >= 0)
+		close(pidfd);
+}
+
+/* pid 2 is kthreadd only in the initial pid namespace. */
+static inline bool pid2_is_kthreadd(void)
+{
+	char comm[16] = {};
+	bool ret;
+	FILE *f;
+
+	f = fopen("/proc/2/comm", "r");
+	if (!f)
+		return false;
+	ret = fgets(comm, sizeof(comm), f) && !strcmp(comm, "kthreadd\n");
+	fclose(f);
+	return ret;
+}
+
+/* Fork a helper with uid and gid @uid and return what @fn returned. */
+static inline int run_as(uid_t uid, int pidfd, int (*fn)(int pidfd))
+{
+	pid_t pid;
+
+	pid = fork();
+	if (pid < 0)
+		return PIDFD_ERROR;
+
+	if (pid == 0) {
+		if (setresgid(uid, uid, uid))
+			_exit(PIDFD_ERROR);
+		if (setresuid(uid, uid, uid))
+			_exit(PIDFD_ERROR);
+		_exit(fn(pidfd));
+	}
+
+	return wait_for_pid(pid);
+}
+
 #endif /* __PIDFD_H */
diff --git a/tools/testing/selftests/pidfd/pidfd_inode_owner_test.c b/tools/testing/selftests/pidfd/pidfd_inode_owner_test.c
new file mode 100644
index 000000000000..e61166569e42
--- /dev/null
+++ b/tools/testing/selftests/pidfd/pidfd_inode_owner_test.c
@@ -0,0 +1,255 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <linux/types.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <syscall.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <sys/xattr.h>
+#include <unistd.h>
+
+#include "pidfd.h"
+#include "kselftest_harness.h"
+
+FIXTURE(pidfs_inode_owner)
+{
+	pid_t child_pid;
+	int child_pidfd;
+};
+
+FIXTURE_SETUP(pidfs_inode_owner)
+{
+	self->child_pid = create_paused_child(&self->child_pidfd);
+	ASSERT_GT(self->child_pid, 0);
+}
+
+FIXTURE_TEARDOWN(pidfs_inode_owner)
+{
+	destroy_paused_child(self->child_pid, self->child_pidfd);
+}
+
+/* Own pidfd reports correct ownership. */
+TEST_F(pidfs_inode_owner, owner_self)
+{
+	int pidfd;
+	struct stat st;
+
+	pidfd = sys_pidfd_open(getpid(), 0);
+	ASSERT_GE(pidfd, 0);
+
+	ASSERT_EQ(fstat(pidfd, &st), 0);
+	EXPECT_EQ(st.st_uid, getuid());
+	EXPECT_EQ(st.st_gid, getgid());
+
+	close(pidfd);
+}
+
+/* Child pidfd reports correct ownership. */
+TEST_F(pidfs_inode_owner, owner_child)
+{
+	struct stat st;
+
+	ASSERT_EQ(fstat(self->child_pidfd, &st), 0);
+	EXPECT_EQ(st.st_uid, getuid());
+	EXPECT_EQ(st.st_gid, getgid());
+}
+
+/* Ownership tracks credential changes in a live task. */
+TEST_F(pidfs_inode_owner, owner_child_changed_uid)
+{
+	pid_t pid;
+	int pidfd, pipe_fds[2];
+	struct stat st;
+	char buf;
+
+	if (getuid() != 0)
+		SKIP(return, "Test requires root");
+
+	ASSERT_EQ(pipe(pipe_fds), 0);
+
+	pid = create_child(&pidfd, 0);
+	ASSERT_GE(pid, 0);
+
+	if (pid == 0) {
+		close(pipe_fds[0]);
+		if (setresgid(65534, 65534, 65534))
+			_exit(PIDFD_ERROR);
+		if (setresuid(65534, 65534, 65534))
+			_exit(PIDFD_ERROR);
+		write_nointr(pipe_fds[1], "c", 1);
+		close(pipe_fds[1]);
+		pause();
+		_exit(EXIT_SUCCESS);
+	}
+
+	close(pipe_fds[1]);
+	ASSERT_EQ(read_nointr(pipe_fds[0], &buf, 1), 1);
+	close(pipe_fds[0]);
+
+	ASSERT_EQ(fstat(pidfd, &st), 0);
+	EXPECT_EQ(st.st_uid, (uid_t)65534);
+	EXPECT_EQ(st.st_gid, (gid_t)65534);
+
+	kill(pid, SIGKILL);
+	sys_waitid(P_PID, pid, NULL, WEXITED);
+	close(pidfd);
+}
+
+/* Ownership persists after the child exits and is reaped. */
+TEST_F(pidfs_inode_owner, owner_exited_child)
+{
+	pid_t pid;
+	int pidfd;
+	struct stat st;
+
+	pid = create_child(&pidfd, 0);
+	ASSERT_GE(pid, 0);
+
+	if (pid == 0)
+		_exit(EXIT_SUCCESS);
+
+	ASSERT_EQ(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+
+	ASSERT_EQ(fstat(pidfd, &st), 0);
+	EXPECT_EQ(st.st_uid, getuid());
+	EXPECT_EQ(st.st_gid, getgid());
+
+	close(pidfd);
+}
+
+/* Exit credentials preserve changed credentials. */
+TEST_F(pidfs_inode_owner, owner_exited_child_changed_uid)
+{
+	pid_t pid;
+	int pidfd;
+	struct stat st;
+
+	if (getuid() != 0)
+		SKIP(return, "Test requires root");
+
+	pid = create_child(&pidfd, 0);
+	ASSERT_GE(pid, 0);
+
+	if (pid == 0) {
+		if (setresgid(65534, 65534, 65534))
+			_exit(PIDFD_ERROR);
+		if (setresuid(65534, 65534, 65534))
+			_exit(PIDFD_ERROR);
+		_exit(EXIT_SUCCESS);
+	}
+
+	ASSERT_EQ(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+
+	ASSERT_EQ(fstat(pidfd, &st), 0);
+	EXPECT_EQ(st.st_uid, (uid_t)65534);
+	EXPECT_EQ(st.st_gid, (gid_t)65534);
+
+	close(pidfd);
+}
+
+/* Same-user cross-process permission check succeeds. */
+TEST_F(pidfs_inode_owner, permission_same_user)
+{
+	pid_t pid;
+	int pidfd;
+	pid_t parent_pid = getpid();
+
+	pid = create_child(&pidfd, 0);
+	ASSERT_GE(pid, 0);
+
+	if (pid == 0) {
+		int fd;
+		char buf;
+
+		fd = sys_pidfd_open(parent_pid, 0);
+		if (fd < 0)
+			_exit(PIDFD_ERROR);
+
+		/*
+		 * user.* xattr access triggers pidfs_permission().
+		 * Same user's FSUID matches target's RUID, so
+		 * generic_permission() passes and we get EOPNOTSUPP
+		 * (no user.* xattr handler) instead of EACCES.
+		 */
+		if (fgetxattr(fd, "user.test", &buf, sizeof(buf)) < 0 &&
+		    errno == EOPNOTSUPP) {
+			close(fd);
+			_exit(PIDFD_PASS);
+		}
+
+		close(fd);
+		_exit(PIDFD_FAIL);
+	}
+
+	ASSERT_EQ(wait_for_pid(pid), PIDFD_PASS);
+	close(pidfd);
+}
+
+static int user_xattr_eacces(int fd)
+{
+	char buf;
+
+	/*
+	 * FSUID 65534 doesn't match target's RUID 0, and
+	 * no CAP_DAC_OVERRIDE, so generic_permission()
+	 * returns -EACCES.
+	 */
+	if (fgetxattr(fd, "user.test", &buf, sizeof(buf)) < 0 &&
+	    errno == EACCES)
+		return PIDFD_PASS;
+	return PIDFD_FAIL;
+}
+
+/* Cross-user access is denied when FSUID doesn't match target's RUID. */
+TEST_F(pidfs_inode_owner, permission_different_user_denied)
+{
+	struct stat init_st;
+	int fd;
+
+	if (getuid() != 0)
+		SKIP(return, "Test requires root");
+
+	/* Open pidfd for init (uid 0). */
+	fd = sys_pidfd_open(1, 0);
+	ASSERT_GE(fd, 0);
+
+	/* Verify init is actually uid 0 (may not be in all namespaces). */
+	ASSERT_EQ(fstat(fd, &init_st), 0);
+	if (init_st.st_uid != 0) {
+		close(fd);
+		SKIP(return, "pid 1 is not uid 0 (not in init PID namespace?)");
+	}
+
+	/* Drop to uid/gid 65534 and lose all capabilities. */
+	EXPECT_EQ(run_as(65534, fd, user_xattr_eacces), PIDFD_PASS);
+	close(fd);
+}
+
+/* Kernel thread pidfd reports root ownership. */
+TEST_F(pidfs_inode_owner, owner_kthread)
+{
+	int pidfd;
+	struct stat st;
+
+	if (!pid2_is_kthreadd())
+		SKIP(return, "pid 2 is not kthreadd (not in init PID namespace?)");
+
+	pidfd = sys_pidfd_open(2, 0);
+	ASSERT_GE(pidfd, 0);
+
+	ASSERT_EQ(fstat(pidfd, &st), 0);
+	EXPECT_EQ(st.st_uid, (uid_t)0);
+	EXPECT_EQ(st.st_gid, (gid_t)0);
+
+	close(pidfd);
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

