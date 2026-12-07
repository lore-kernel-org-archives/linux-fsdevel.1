Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654271;
	b=UA/nR0yOJ9UIGbroigE37BX5MisTBwmertKwspUQSgAnEG7Mum9D3MRZ85A7j/alDd8I
	 EE7hQHqQEu1T60pRuQah7Krkvs1Z1QFgqIJzPwjNXYtW4ytOVvbW9HlXGZ3fkXi6JQy0f
	 NWrS6zUK+8A1CQDyIsocRV+SqRybdDQENs1rc+/OK2Bb8aa1+YrHSMSLrZN1elGpMvahE
	 HBm+IZTeYl5RV/JH1+yHVx1fS3ETnuEL0wFXKElzv8c0q65WoZtmWQEE7ugO0maIR99jA
	 oAiHwp0bCu6EsCqbMTNyIu4854jSGECLa5B3rkiqFLZ/NV6A1N4ysAxn736uxbmI9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654271;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4bv4tBjLxFPOduDt8S3Mu/bix0/BhDcDfQzeyBU2qKk=;
	b=2e9tguU9A58dWY0/VLvMZfs9X92sfcykgUWjq9+98V7up37MxLRAJcEO2MdKwFA781hE
	 7eJd+KjscQ1j1LeZsCfdWiv3ZC38acHCR4tfv5aQA4q049j1AkTfmt5b6yxJwyZleMCQQ
	 lPx5cr14OFCQ2qODRoPDrpnSONR9S10S9qURcynZ/B1Kk82EoJKXVGue8wAx0yEE/FEfh
	 nTJl08nBkznvG6kh2/mbgm+NeTXbHHreiCV0nL8gKH5DjaHVcbSdvQMFKmftsjnVQdmGx
	 DDCy3kj9RCqYrRdAZQht/QC5RhRtsuNFFOBq8kq/fsOL1/devEYwTbP+jh5Y0BQvdMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kz8T8BsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8CA606A6B5;
	Mon,  7 Dec 2026 14:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kz8T8BsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921851F00A22;
	Mon,  7 Dec 2026 14:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654271;
	bh=4bv4tBjLxFPOduDt8S3Mu/bix0/BhDcDfQzeyBU2qKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kz8T8BsWr+N3coc5ahj92Y2X/cIickAqwuRWBEeulGKtmpi1hs4tNK3w7+cel3PwR
	 supRVCR4LzIGNG1sfp++5F3L5dg1sjQhnhHNDU3nUwylK2HycFkGhrzbSlTUg/bCu4
	 X6H6i4gan/dcb13+0F86TxoFwY3BihxLqKdQFo5jvnVJoX5sE6xqO3GwN7ia/vuD23
	 mlTeiMVONMYbk1nJ5vVUz/FUI+DgOZbKuZFgv6QxcNO6Fr5337/rd2H4u5o5t7i/9C
	 giK4JJ1SCGLCxr51Y9IsXzDo3vr+a+YeobNVcdaySpTFWHnKOIWnYVqQvBHnu1RiO8
	 NoJ5NnvlvlVFg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:37:01 +0100
Subject: [PATCH RFC v5 8/9] selftests/pidfd: test user.* xattrs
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
Message-Id: <20261207-work-pidfs-inode-owner-v5-8-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=10252; i=brauner@kernel.org;
 h=from:subject:message-id; bh=u4I6Cv3Lxonvc1EWfd3+0EgyL+GuiHNFpJQx7NgrbiU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSjYH9lFl8ClLdJbm7fWmetggwGuXVmNK+Z7
 DmBR2GPno+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbEowAKCRCOsFbVPuyx
 LcEtD/sGsePcHICIXu8Yi5hDBSShBNt3TbsmF7zDj9j1huDpK0NyE3JO77Lq8WaDFTAxwcvkV3Z
 2Y6SqHnTFcf0jNE8vTPNx4wBo5zZQH9DljmFbS0awE1O6DmK2kt3GyR0XVO3OOXCApX7UHVibHm
 WeH1BMNwbj45Tv1ISJEr/LbwtSBq7HEPGybLeZ+QEObr24S6+YAYgNdAmdm60AIgVEY3yZJZ/Gq
 JVr0neOsxT2Jo1pbuZC4X4zJoI8vqGr7vDq9vtXY0GeZUigBFuHJWmWxFZ6pAb6XJVwFz+GF4qE
 RPwVvO68DBZqyybdjqMcR/tDkPUo2tffasMsB58YlCvaZRHw4OcpdJYiu4s+dk0VwoWAdnGh3yK
 L1HCyZaHT8Kd5PjT2AnZWSlk07gTq4+7LhptnQitBHPOmD3zw+IvhpP6T1oOHO5coC75kvUDB57
 +/jq205Zc0Td2MjbKVqaIqA9bHpE7sgIyz1AnRYnN05Lc/3oyDakOuroVycQKKPKM9g7Ke4Fzmc
 NCRLx55Xx0v4Bku9t29TZPanRSVAzzPLESorGYpdeXFyrcwefHyTovgLOnTMk7cCTNkrn8raJYp
 t5C4K9EUSyOaZeSqW7Qf6W0c+GyLqnmTyu0Su7cSwcQQ6RdFVxcmwWmR8Yh/vT1suLCXBC4daDO
 b6fSGh7gxIcIZ8A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Add tests for user.* xattrs on pidfds:

- set, get, list and remove as the owner
- owner keeps access after the process has been reaped
- per-inode limit on the number and size of user.* xattrs
- other users can list the names but can't read, write or remove them
- values survive an owner change, the new owner gets access and the
  old owner loses it
- no user.* xattrs on kernel threads while trusted.* xattrs still work
- the per-user budget is shared between processes and removing an
  xattr gives back its charge

Also update permission_same_user since user.* xattrs are supported now
and we get ENODATA instead of EOPNOTSUPP.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 .../selftests/pidfd/pidfd_inode_owner_test.c       |   6 +-
 tools/testing/selftests/pidfd/pidfd_xattr_test.c   | 290 +++++++++++++++++++++
 2 files changed, 293 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/pidfd/pidfd_inode_owner_test.c b/tools/testing/selftests/pidfd/pidfd_inode_owner_test.c
index e61166569e42..6e5504750aeb 100644
--- a/tools/testing/selftests/pidfd/pidfd_inode_owner_test.c
+++ b/tools/testing/selftests/pidfd/pidfd_inode_owner_test.c
@@ -176,11 +176,11 @@ TEST_F(pidfs_inode_owner, permission_same_user)
 		/*
 		 * user.* xattr access triggers pidfs_permission().
 		 * Same user's FSUID matches target's RUID, so
-		 * generic_permission() passes and we get EOPNOTSUPP
-		 * (no user.* xattr handler) instead of EACCES.
+		 * generic_permission() passes and we get ENODATA
+		 * (no user.test xattr set) instead of EACCES.
 		 */
 		if (fgetxattr(fd, "user.test", &buf, sizeof(buf)) < 0 &&
-		    errno == EOPNOTSUPP) {
+		    errno == ENODATA) {
 			close(fd);
 			_exit(PIDFD_PASS);
 		}
diff --git a/tools/testing/selftests/pidfd/pidfd_xattr_test.c b/tools/testing/selftests/pidfd/pidfd_xattr_test.c
index fd57511af7e4..08a65285cabf 100644
--- a/tools/testing/selftests/pidfd/pidfd_xattr_test.c
+++ b/tools/testing/selftests/pidfd/pidfd_xattr_test.c
@@ -129,4 +129,294 @@ TEST_F(pidfs_xattr, set_get_list_xattr_persistent)
 	ASSERT_EQ(strcmp(list, "trusted.persistent"), 0);
 }
 
+FIXTURE(pidfs_user_xattr)
+{
+	pid_t child_pid;
+	int child_pidfd;
+};
+
+FIXTURE_SETUP(pidfs_user_xattr)
+{
+	self->child_pid = create_paused_child(&self->child_pidfd);
+	ASSERT_GT(self->child_pid, 0);
+}
+
+FIXTURE_TEARDOWN(pidfs_user_xattr)
+{
+	destroy_paused_child(self->child_pid, self->child_pidfd);
+}
+
+static bool xattr_list_has(const char *list, ssize_t len, const char *name)
+{
+	for (const char *it = list; it < list + len; it += strlen(it) + 1) {
+		if (!strcmp(it, name))
+			return true;
+	}
+	return false;
+}
+
+static int user_xattr_set(int pidfd)
+{
+	if (fsetxattr(pidfd, "user.foo", "bar", 3, 0))
+		return PIDFD_FAIL;
+	return PIDFD_PASS;
+}
+
+static int user_xattr_get(int pidfd)
+{
+	char buf[32] = {};
+
+	if (fgetxattr(pidfd, "user.foo", buf, sizeof(buf)) != 3)
+		return PIDFD_FAIL;
+	if (memcmp(buf, "bar", 3))
+		return PIDFD_FAIL;
+	return PIDFD_PASS;
+}
+
+static int user_xattr_denied(int pidfd)
+{
+	char buf[32];
+	ssize_t len;
+
+	if (fgetxattr(pidfd, "user.foo", buf, sizeof(buf)) != -1 || errno != EACCES)
+		return PIDFD_FAIL;
+	if (fsetxattr(pidfd, "user.foo", "baz", 3, 0) != -1 || errno != EACCES)
+		return PIDFD_FAIL;
+	if (fremovexattr(pidfd, "user.foo") != -1 || errno != EACCES)
+		return PIDFD_FAIL;
+	/* Only values are protected, names are visible to everyone. */
+	len = flistxattr(pidfd, buf, sizeof(buf));
+	if (len < 0 || !xattr_list_has(buf, len, "user.foo"))
+		return PIDFD_FAIL;
+	return PIDFD_PASS;
+}
+
+TEST_F(pidfs_user_xattr, set_get_list_remove)
+{
+	char buf[32] = {};
+	char list[PATH_MAX] = {};
+	ssize_t ret;
+
+	ASSERT_EQ(fsetxattr(self->child_pidfd, "user.foo", "bar", 3, 0), 0);
+
+	ret = fgetxattr(self->child_pidfd, "user.foo", buf, sizeof(buf));
+	ASSERT_EQ(ret, 3);
+	ASSERT_EQ(memcmp(buf, "bar", 3), 0);
+
+	ret = flistxattr(self->child_pidfd, list, sizeof(list));
+	ASSERT_GT(ret, 0);
+	ASSERT_TRUE(xattr_list_has(list, ret, "user.foo"));
+
+	ASSERT_EQ(fremovexattr(self->child_pidfd, "user.foo"), 0);
+	ASSERT_EQ(fgetxattr(self->child_pidfd, "user.foo", buf, sizeof(buf)), -1);
+	ASSERT_EQ(errno, ENODATA);
+}
+
+TEST_F(pidfs_user_xattr, persist_after_reap)
+{
+	char buf[32] = {};
+
+	ASSERT_EQ(fsetxattr(self->child_pidfd, "user.foo", "bar", 3, 0), 0);
+
+	ASSERT_EQ(kill(self->child_pid, SIGKILL), 0);
+	ASSERT_EQ(sys_waitid(P_PID, self->child_pid, NULL, WEXITED), 0);
+	self->child_pid = -1;
+
+	/* The owner at exit time keeps access. */
+	ASSERT_EQ(fgetxattr(self->child_pidfd, "user.foo", buf, sizeof(buf)), 3);
+	ASSERT_EQ(memcmp(buf, "bar", 3), 0);
+	ASSERT_EQ(fsetxattr(self->child_pidfd, "user.bar", "baz", 3, 0), 0);
+}
+
+TEST_F(pidfs_user_xattr, limits)
+{
+	char name[32];
+	char *value;
+	int i;
+
+	for (i = 0; i < 128; i++) {
+		snprintf(name, sizeof(name), "user.attr%d", i);
+		ASSERT_EQ(fsetxattr(self->child_pidfd, name, "x", 1, 0), 0);
+	}
+	ASSERT_EQ(fsetxattr(self->child_pidfd, "user.attr128", "x", 1, 0), -1);
+	ASSERT_EQ(errno, ENOSPC);
+
+	for (i = 0; i < 128; i++) {
+		snprintf(name, sizeof(name), "user.attr%d", i);
+		ASSERT_EQ(fremovexattr(self->child_pidfd, name), 0);
+	}
+
+	value = calloc(1, XATTR_SIZE_MAX);
+	ASSERT_NE(value, NULL);
+	ASSERT_EQ(fsetxattr(self->child_pidfd, "user.big1", value, XATTR_SIZE_MAX, 0), 0);
+	ASSERT_EQ(fsetxattr(self->child_pidfd, "user.big2", value, XATTR_SIZE_MAX, 0), 0);
+	ASSERT_EQ(fsetxattr(self->child_pidfd, "user.big3", value, 1, 0), -1);
+	ASSERT_EQ(errno, ENOSPC);
+	free(value);
+}
+
+TEST_F(pidfs_user_xattr, other_user)
+{
+	if (getuid() != 0)
+		SKIP(return, "Test requires root");
+
+	ASSERT_EQ(fsetxattr(self->child_pidfd, "user.foo", "bar", 3, 0), 0);
+	ASSERT_EQ(run_as(65534, self->child_pidfd, user_xattr_denied), PIDFD_PASS);
+}
+
+/* Values survive an owner change and the new owner gets access to them. */
+TEST_F(pidfs_user_xattr, owner_change)
+{
+	int pidfd, sync_fds[2], ack_fds[2];
+	pid_t pid;
+	char c;
+
+	if (getuid() != 0)
+		SKIP(return, "Test requires root");
+
+	ASSERT_EQ(pipe(sync_fds), 0);
+	ASSERT_EQ(pipe(ack_fds), 0);
+
+	pid = create_child(&pidfd, 0);
+	ASSERT_GE(pid, 0);
+
+	if (pid == 0) {
+		close(sync_fds[1]);
+		close(ack_fds[0]);
+		/* Keep 65534 as saved uid so we can switch to it later. */
+		if (setresgid(65534, 65534, 65534))
+			_exit(PIDFD_ERROR);
+		if (setresuid(65533, 65533, 65534))
+			_exit(PIDFD_ERROR);
+		write_nointr(ack_fds[1], "c", 1);
+		if (read_nointr(sync_fds[0], &c, 1) != 1)
+			_exit(PIDFD_ERROR);
+		if (setresuid(65534, 65534, 65534))
+			_exit(PIDFD_ERROR);
+		write_nointr(ack_fds[1], "c", 1);
+		pause();
+		_exit(EXIT_SUCCESS);
+	}
+
+	close(sync_fds[0]);
+	close(ack_fds[1]);
+
+	ASSERT_EQ(read_nointr(ack_fds[0], &c, 1), 1);
+	EXPECT_EQ(run_as(65533, pidfd, user_xattr_set), PIDFD_PASS);
+	EXPECT_EQ(run_as(65534, pidfd, user_xattr_denied), PIDFD_PASS);
+
+	ASSERT_EQ(write_nointr(sync_fds[1], "c", 1), 1);
+	ASSERT_EQ(read_nointr(ack_fds[0], &c, 1), 1);
+	EXPECT_EQ(run_as(65533, pidfd, user_xattr_denied), PIDFD_PASS);
+	EXPECT_EQ(run_as(65534, pidfd, user_xattr_get), PIDFD_PASS);
+
+	kill(pid, SIGKILL);
+	sys_waitid(P_PID, pid, NULL, WEXITED);
+	close(sync_fds[1]);
+	close(ack_fds[0]);
+	close(pidfd);
+}
+
+/*
+ * Kernel threads don't have an owner so there are no user.* xattrs. The
+ * owner doesn't matter for trusted.* xattrs.
+ */
+TEST(pidfs_user_xattr_kthread)
+{
+	char buf[32];
+	int pidfd;
+
+	if (!pid2_is_kthreadd())
+		SKIP(return, "pid 2 is not kthreadd (not in init PID namespace?)");
+
+	pidfd = sys_pidfd_open(2, 0);
+	ASSERT_GE(pidfd, 0);
+
+	ASSERT_EQ(fsetxattr(pidfd, "user.foo", "bar", 3, 0), -1);
+	ASSERT_EQ(errno, EPERM);
+	ASSERT_EQ(fgetxattr(pidfd, "user.foo", buf, sizeof(buf)), -1);
+	ASSERT_EQ(errno, EPERM);
+
+	if (getuid() == 0) {
+		ASSERT_EQ(fsetxattr(pidfd, "trusted.foo", "bar", 3, 0), 0);
+		EXPECT_EQ(fgetxattr(pidfd, "trusted.foo", buf, sizeof(buf)), 3);
+		EXPECT_EQ(memcmp(buf, "bar", 3), 0);
+		ASSERT_EQ(fremovexattr(pidfd, "trusted.foo"), 0);
+	}
+
+	close(pidfd);
+}
+
+/*
+ * user.* xattrs are charged to a per-user budget. Lower it in a new user
+ * namespace so the test doesn't need privileges and doesn't affect the
+ * rest of the system. Each xattr below is charged a bit more than its 1000
+ * byte value so three of them fit into 4096 bytes but four don't.
+ */
+static int user_xattr_budget(void)
+{
+	char value[1000] = {};
+	int fd, pidfd_a, pidfd_b;
+	pid_t pid;
+
+	if (unshare(CLONE_NEWUSER))
+		return PIDFD_SKIP;
+
+	fd = open("/proc/sys/user/max_xattr_bytes", O_WRONLY);
+	if (fd < 0)
+		return PIDFD_SKIP;
+	if (write(fd, "4096", 4) != 4)
+		return PIDFD_ERROR;
+	close(fd);
+
+	pidfd_a = sys_pidfd_open(getpid(), 0);
+	if (pidfd_a < 0)
+		return PIDFD_ERROR;
+
+	pid = create_child(&pidfd_b, 0);
+	if (pid < 0)
+		return PIDFD_ERROR;
+
+	if (pid == 0) {
+		prctl(PR_SET_PDEATHSIG, SIGKILL);
+		pause();
+		_exit(EXIT_SUCCESS);
+	}
+
+	if (fsetxattr(pidfd_a, "user.a", value, sizeof(value), 0) ||
+	    fsetxattr(pidfd_a, "user.b", value, sizeof(value), 0) ||
+	    fsetxattr(pidfd_b, "user.c", value, sizeof(value), 0))
+		return PIDFD_FAIL;
+
+	/* The budget is per user, not per process. */
+	if (fsetxattr(pidfd_b, "user.d", value, sizeof(value), 0) != -1 ||
+	    errno != EDQUOT)
+		return PIDFD_FAIL;
+
+	/* Removing an xattr gives back its charge right away. */
+	if (fremovexattr(pidfd_a, "user.a"))
+		return PIDFD_FAIL;
+	if (fsetxattr(pidfd_b, "user.d", value, sizeof(value), 0))
+		return PIDFD_FAIL;
+
+	return PIDFD_PASS;
+}
+
+TEST(pidfs_user_xattr_budget)
+{
+	pid_t pid;
+	int ret;
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+
+	if (pid == 0)
+		_exit(user_xattr_budget());
+
+	ret = wait_for_pid(pid);
+	if (ret == PIDFD_SKIP)
+		SKIP(return, "No user namespaces or max_xattr_bytes");
+	ASSERT_EQ(ret, PIDFD_PASS);
+}
+
 TEST_HARNESS_MAIN

-- 
2.53.0

