Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654267;
	b=av+lb7BrABN3SpAS80WUjLHTpJa7v8VfCvi6Nm/HBUp6Td3znaBU828p8+1PrpovLstO
	 E/BXHwwfFF0RC1Kit3OKU0SflRI6I8oXGSEyxvlUBY3UqB4i67OWCuuB2CPFobaFQRJbY
	 UrgfqvKwRm76eTZ7vAyG6Fc2z20LwgDPAS63ZQhRAbtTke4U9Hz2FlVInjKtdvyPunGG7
	 mafJnMVk0EK0pKxy3GeeokNQjVk3A3XTrhIBMLUI2Bks8hkdB5UEEeHRLbCBIU3ZGJlUA
	 hSQyGyg0yPm1slOzLJcwtz8JSspFvPYIvxVcMeygPoaz6/kU8Xa4l6PvNQwY4N9YuYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654267;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ee1XF2Zq9gMOjigAjtJfEragBQyJP4k46tLvYQw0Gts=;
	b=q5lH4rhnES1CQMPB+gHngUagkgCrFAkSKHVcDUVEXqYcVGdXDUG+2SYsuz6urr8nJAzq
	 TAYkUSopZBkAlkM6u/9znv6pTLLhwqsiR/jG4Tl1Goq0jmd5iFq85VUn/W8nPkPKM/sr3
	 jBTP789Z3zQiAug3e7PCZgvk8IwGcmsVuCX5xvXiWJKaQjt7gHSWLme+1Q+3x8FYZPzCl
	 EDuuCpn1KtdcotQ2Myb71/L/1wGQ/Bl1tqyaAZ+b64pgJ+lMt2HV+ab/ZB4N3nalZ34m6
	 vMPPewFy7aXyDV6YlPbVk4bqYGAZaW/cqRPiff6z3vKAt/HzIdGAqZBX+6vYfKtvXTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9Omx2Up;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D949606A6A5;
	Mon,  7 Dec 2026 14:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9Omx2Up
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9E21F00A18;
	Mon,  7 Dec 2026 14:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654266;
	bh=ee1XF2Zq9gMOjigAjtJfEragBQyJP4k46tLvYQw0Gts=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Z9Omx2Up8eVH3hDLH8VCS4lWbhGiezOaNKOxCwizMwmUo6TFSKJAdEwIbLH8HDOs/
	 t94QOyicGWixgMgajr0nsrzAlhm529FdIpVYaQ/sI+qT2+1H4ISVY3V8Cr7Cj3SmzI
	 UyFF7J+xQ0mOqgsPXYF2ntn1Fa/8dQRok+zkgO3hb3zhGGM685QXUbayu19J6bA3Ii
	 CiQd5swvKKBDqfywLbOEjgoYwX0f/KXAip/UJhgysWu0eSLyKlcfhU1ITZzGQWp3Yg
	 Cc2btGqkxdrfxwkBEgJvKvr7TO6RVOHYFvLspSn6iA7GZx0K44D2c2Ig1RxSRDnNUh
	 YS1Fzi2afrmQw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:36:59 +0100
Subject: [PATCH RFC v5 6/9] selftests/xattr: test the per-user xattr budget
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
Message-Id: <20261207-work-pidfs-inode-owner-v5-6-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2949; i=brauner@kernel.org;
 h=from:subject:message-id; bh=e/BgjxMI4cR6v/hj766Drvhqvl1JrtC3hvYQPMKOe84=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSgAlsBl49XcQ6NPUTTvmFlzOC7mGTuIzkvA
 emLTTaTHPeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbEoAAKCRCOsFbVPuyx
 LS59EACHp7UMWqAC6M8VVINfq0BnWo7igU9hdnUo1DrSA3Nn2QYLfHgkwijw3uiNvIS1MRjSOaK
 rGaosYXOw8A+K2R4X7zBFTo/w0KIGfQipBv3lWpA48dWsn3I6kJuJvnszIR4ILVWAR3xC0M9s/7
 RZK9TKIJOP+Bh2iJWTaW7rH5R3I8dVWf3YKMx8AJOD5JLErnKPXR4HZkH/sxW2GVdZc1hGdoW3D
 yIkvFC/xWSVxVYAbRkQ7cJU0rVLlVRmXkn55Cn5WQN9OLzMl7SFGrbOUClV+mnh2bf+0zxoRgAP
 2GmJWIkFfLOn2TbEEVFaQeRjDjgr683u3lbFP+tvxURU3WsXpcCFxchXFvT2wUTACqlkIQDZm1K
 Gg5JMQcP/LrX8dnkppAvmz0JhnB1MregIckHOHNkaGoAsB8DvvFbMzyYGm3w2HtmXpdx2A8RmhM
 bJ3OEKYIGqTPVBngeHLbCTBYEnOx1D74EZq/qgd5IwWAoIc6uMP7Qb9DGd3wPBtalFlB85dX4NB
 +mSZMApYGdX6mnHaLpYwQBT/vPmjDbdqMp+b9h/vIP6ZGIyTdpBDHP5xlqoZQ/jDIBbZjpj0XRw
 Lk5V3/ALrQ4EkpDoMSXoEi6pDKI/QzNejp1pEQZY2CGnn/IJVLtzrzp5IK9dA9QaQ5rHKJIBgCc
 OZTEBGpwSBJddzQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Add a test for the per-user budget of user.* xattrs on sockets:

- lower max_xattr_bytes in a new user namespace
- the budget is shared between sockets
- setting an xattr fails with EDQUOT once it is used up
- closing a socket gives back what its xattrs were charged

The test doesn't need any privileges.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 .../filesystems/xattr/xattr_sockfs_test.c          | 64 ++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c b/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c
index b4824b01a86d..a84fccd38ee5 100644
--- a/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c
+++ b/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c
@@ -11,11 +11,14 @@
 
 #define _GNU_SOURCE
 #include <errno.h>
+#include <fcntl.h>
+#include <sched.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
 #include <sys/socket.h>
 #include <sys/types.h>
+#include <sys/wait.h>
 #include <sys/xattr.h>
 #include <unistd.h>
 
@@ -360,4 +363,65 @@ TEST_F(xattr_sockfs, limits_per_inode)
 	close(sock2);
 }
 
+/*
+ * user.* xattrs on sockets are charged to a per-user budget. Lower it in a
+ * new user namespace so the test doesn't need privileges and doesn't affect
+ * the rest of the system. Each xattr below is charged a bit more than its
+ * 1000 byte value so three of them fit into 4096 bytes but four don't.
+ */
+static int sockfs_budget(void)
+{
+	char value[1000] = {};
+	int fd, sk1, sk2;
+
+	if (unshare(CLONE_NEWUSER))
+		return KSFT_SKIP;
+
+	fd = open("/proc/sys/user/max_xattr_bytes", O_WRONLY);
+	if (fd < 0)
+		return KSFT_SKIP;
+	if (write(fd, "4096", 4) != 4)
+		return KSFT_FAIL;
+	close(fd);
+
+	sk1 = socket(AF_UNIX, SOCK_STREAM, 0);
+	sk2 = socket(AF_UNIX, SOCK_STREAM, 0);
+	if (sk1 < 0 || sk2 < 0)
+		return KSFT_FAIL;
+
+	if (fsetxattr(sk1, "user.a", value, sizeof(value), 0) ||
+	    fsetxattr(sk1, "user.b", value, sizeof(value), 0) ||
+	    fsetxattr(sk2, "user.c", value, sizeof(value), 0))
+		return KSFT_FAIL;
+
+	/* The budget is per user, not per socket. */
+	if (fsetxattr(sk2, "user.d", value, sizeof(value), 0) != -1 ||
+	    errno != EDQUOT)
+		return KSFT_FAIL;
+
+	/* Closing a socket gives back what its xattrs were charged. */
+	close(sk1);
+	if (fsetxattr(sk2, "user.d", value, sizeof(value), 0))
+		return KSFT_FAIL;
+
+	return KSFT_PASS;
+}
+
+TEST(per_user_budget)
+{
+	int status;
+	pid_t pid;
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (pid == 0)
+		_exit(sockfs_budget());
+
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status));
+	if (WEXITSTATUS(status) == KSFT_SKIP)
+		SKIP(return, "No user namespaces or max_xattr_bytes");
+	ASSERT_EQ(WEXITSTATUS(status), KSFT_PASS);
+}
+
 TEST_HARNESS_MAIN

-- 
2.53.0

