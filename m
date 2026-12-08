Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731504;
	b=2VcXcBCw9xk8kHcdR9lNphqUqxD558GNrkxka06tDo2wdVEcTaI5UAdfhoQurybZ+YAU
	 /45i6H3vjSeDZQMOW+VzkCUkDGT3d5wlfO5MKD7WZ1uXlx63KJqaQhjgdBKYjbZk+MeoT
	 PLHCoEPnD/miPWUo3LvaBgFCPZ3BUwzSdrtjZ3vBzM9L1DNO7BmafjvI56qAljidtzcYx
	 yXEqjn1uNRAsN7KTG6qmXceE5F7f3xNXjW8LRmWars1nGzCdppytLDCCvh7hLvywkYhVu
	 9+YaaDqMDUKPCpbls4A0Ebiw2N7yBaYg6ZgYT8V+hWHIXnFmQ5rDlnZ5wUKQPMLJAJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731504;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gzaG48L+QkLahBZyqqB+gooKVsVuTOmVqdhFrJTvzd4=;
	b=Ke4OPpBWOGRE/0iwJstcsCwJGL5SxIbtC6JZeacKsc7ArpBZsL8Dpu1bJl74Pdu0dt8K
	 59G6iGXNDntPJMmy0pDoB+eQAkEHsp6HsqDNlhWbXX6nGeYMqFIhX3t8HuQ3WD3DyA9xC
	 hmhwFWKQ+0pAcDXPt1Ms0Xtsy30PCtkRPnmj66IWvmiZXzGSbmhHyyf+4SH85fbXpKsJ5
	 UwOEF8c6zsKBNSflg5uhcLIHNI8BqwoodrfybMgXeaH22KDoOKNBiMl2T3b8qILXAU3/3
	 Ug+NwCdNbj6F4J52vSFsVnBddsQNvRXRBoBT98DJkwul8xJYlmuytFgpLoiIUSqBNOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7tNZXWc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E449C606A68C;
	Tue,  8 Dec 2026 12:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7tNZXWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866541F00A15;
	Tue,  8 Dec 2026 12:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731503;
	bh=gzaG48L+QkLahBZyqqB+gooKVsVuTOmVqdhFrJTvzd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=O7tNZXWcL6MYedFjA40MsFPUDYiIJXy33tYgwrglBWi5D+GlSiUv52SsswlwxHh4m
	 QLaRcYExvBJg0rzgbtGqeoH1trcda5teYG5GslxgK8bXv0GA0qMrTgau/1Emotqgud
	 KbOe+9IpsYNq7Ak7Vrd5Mtq4Xmggfr0Vq1rDVhP0ycn7WynRW2jMN38BD6B5/krM7W
	 c9dz4N0UCgzLq4tf1r28BAJo7JlzH8GsoKQ+g5MuoPCfNbcSWoQn1VJKaZEq9PSqfE
	 8bllOJj0W8qNA31fHKFrqMAGRDO2RWT8jFHSIHrldVIu90H9DhDS/nflCOsWN0EhU7
	 Zdx60muh8im/Q==
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 08 Dec 2026 13:04:30 +0100
Subject: [PATCH v3 4/4] selftests/landlock: add a TSYNC test with a sibling
 in vfork()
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
Message-Id: <20261208-work-landlock-tsync-v3-4-1ae3f5699eff@kernel.org>
References: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
In-Reply-To: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
To: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, 
 Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4179; i=brauner@kernel.org;
 h=from:subject:message-id; bh=BjY7Sx+HY6nnugzx+fZxlnY4K5Bn7MgRuHGX1wBSAM0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrF/Jej1ycidZu38oQMXJP3rEaqPYBx+rhSyDkD
 wM02LWoLrqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxfyXgAKCRCOsFbVPuyx
 LZKbD/9msivhXwvee7c2Aao1E/Cko1UlVnToonxK8+7nCFrGbqVyRABsJVqf+TQ7V2ddTpcovzr
 vypqjyLwQq7Rg9Q1zalZkwz3dezkE/mXuX/Ao2w0ZEEObqzeSiIB8+j3q7YgETKzcav9aMDayl6
 4++umF8W2Q1CcH6820WZ6u5kk3qf9qrLb780ci2RguuqPrPYcj0LCnxBqymP36mGr56edFydgQe
 oYZj/K7E1vIfnmHWU1BJjaC4o0ZmJ1454+WyyzGCxk/1d150I77ZqNuR5H0YVum2jEEBHnn1KWy
 g5WSkV71siBvbO5ctJRHdTSufkzGw7rE6TCAldC48A3aKM2G15FoM70niDNy0297LW/z5OJ4/Hf
 zcMj4Q+siAo6WbyKWjy+bz0uiBmcxhgPTbqv4SPJgqnKZOFSu3WXTWHygdbYWpzfJEEwS3CV5er
 bj4PPDAWmD5uPZ/5gWhdx0I8sg/eK9sT895OJh+ML19H04oqEM5iohYbGIDa8B0tgo0R6acVhci
 DvXKw/P/vpRNe/EtKnzQ8msQoYWD9HRxg9ipIAomSo91KZs9BhjlXe4IhZUWZzk9fiB4tjP3uPc
 rpsONSoKi+z+LFS3rtQNhRapdZ+gZyBsqablhsRnNdA0zbXm2tmoevhvposf5u9JLR/T07yLjjD
 AOFf3oZTTwufHJA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Add a test where a sibling sleeping in vfork() holds up a TSYNC
operation:

- the operation waits until the vfork() child exits
- another process can read /proc/<pid>/stat in the meantime

The second check fails as long as TSYNC holds exec_update_lock.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/landlock/tsync_test.c | 110 ++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/tools/testing/selftests/landlock/tsync_test.c b/tools/testing/selftests/landlock/tsync_test.c
index 2b53596c986e..7d05fcf27acd 100644
--- a/tools/testing/selftests/landlock/tsync_test.c
+++ b/tools/testing/selftests/landlock/tsync_test.c
@@ -6,10 +6,12 @@
  */
 
 #define _GNU_SOURCE
+#include <fcntl.h>
 #include <linux/landlock.h>
 #include <pthread.h>
 #include <signal.h>
 #include <sys/prctl.h>
+#include <time.h>
 
 #include "common.h"
 
@@ -319,6 +321,114 @@ TEST(tsync_interrupt)
 	EXPECT_EQ(0, close(ruleset_fd));
 }
 
+/* How long a sibling in vfork() holds up a TSYNC operation, in ms. */
+#define VFORK_STALL_MS 2000
+
+static long long now_ms(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec * 1000LL + ts.tv_nsec / 1000000;
+}
+
+/*
+ * Sleeps in vfork() until the child exits; the child signals @data first.
+ * Closes @data afterwards, so the readers see EOF instead of blocking if
+ * vfork() or the child's write failed.
+ */
+static void *vfork_sibling(void *data)
+{
+	const int *ready_fd = data;
+	const struct timespec stall = {
+		.tv_sec = VFORK_STALL_MS / 1000,
+	};
+	pid_t child;
+
+	child = vfork();
+	if (child == 0) {
+		/* One for the TSYNC caller and one for the reader. */
+		if (write(*ready_fd, "..", 2) != 2)
+			_exit(1);
+		nanosleep(&stall, NULL);
+		_exit(0);
+	}
+	close(*ready_fd);
+	if (child > 0)
+		waitpid(child, NULL, 0);
+	return NULL;
+}
+
+/*
+ * A sibling in vfork() holds up a TSYNC operation until its child exits.
+ * Readers of the process must not have to wait for that.
+ */
+TEST(sibling_in_vfork)
+{
+	const int ruleset_fd = create_ruleset(_metadata);
+	long long start, tsync_ms, read_ms;
+	int ready[2], result[2], status;
+	pthread_t sibling;
+	pid_t reader;
+	char c;
+
+	disable_caps(_metadata);
+
+	ASSERT_EQ(0, prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0));
+	ASSERT_EQ(0, pipe2(ready, O_CLOEXEC));
+	ASSERT_EQ(0, pipe2(result, O_CLOEXEC));
+
+	reader = fork();
+	ASSERT_LE(0, reader);
+	if (reader == 0) {
+		char path[64], buf[4096];
+		int fd;
+
+		close(ready[1]);
+		close(result[0]);
+
+		/* Waits for the vfork() child and for the TSYNC call to start. */
+		if (read(ready[0], &c, 1) != 1)
+			_exit(1);
+		usleep(200 * 1000);
+
+		snprintf(path, sizeof(path), "/proc/%d/stat", getppid());
+		start = now_ms();
+		fd = open(path, O_RDONLY | O_CLOEXEC);
+		if (fd < 0 || read(fd, buf, sizeof(buf)) <= 0)
+			_exit(1);
+		read_ms = now_ms() - start;
+		if (write(result[1], &read_ms, sizeof(read_ms)) !=
+		    sizeof(read_ms))
+			_exit(1);
+		_exit(0);
+	}
+	ASSERT_EQ(0, close(result[1]));
+
+	ASSERT_EQ(0, pthread_create(&sibling, NULL, vfork_sibling, &ready[1]));
+	ASSERT_EQ(1, read(ready[0], &c, 1));
+
+	start = now_ms();
+	EXPECT_EQ(0, landlock_restrict_self(ruleset_fd,
+					    LANDLOCK_RESTRICT_SELF_TSYNC));
+	tsync_ms = now_ms() - start;
+
+	ASSERT_EQ(sizeof(read_ms), read(result[0], &read_ms, sizeof(read_ms)));
+	ASSERT_EQ(reader, waitpid(reader, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
+	ASSERT_EQ(0, pthread_join(sibling, NULL));
+
+	/* The TSYNC operation waited for the sibling... */
+	EXPECT_LE(VFORK_STALL_MS / 2, tsync_ms);
+	/* ...but reading /proc/<pid>/stat didn't wait for the operation. */
+	EXPECT_GT(VFORK_STALL_MS / 2, read_ms);
+
+	EXPECT_EQ(0, close(ready[0]));
+	EXPECT_EQ(0, close(result[0]));
+	EXPECT_EQ(0, close(ruleset_fd));
+}
+
 /* clang-format off */
 FIXTURE(tsync_without_ruleset) {};
 /* clang-format on */

-- 
2.53.0

