Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652606;
	b=XxIIcfR0e7HkSksxdG5QjchAArdlxvr5R5pG4BL6wup2LjkSEF2aTgmmQeaIp2xE9JZW
	 6ywz16RoEUrF7A13NYSE4n3Fx/ag7rrQd9OQDMlD7P4cZClxYMYOPw3jMfZW2+anY3aSW
	 ZdPN8czyUEOHVZLDVOTYTuNzYXf6IhCnqluB3eyLpAFXC3INguaEh5+4dDOZ0sodwe5cK
	 o5v0e00jT6S9WzJ+VKOJnhU9Hiq8np+/82pUMaHUsy2HyKGTWoknU5Ibae48C9NcigS/e
	 WEHxp695kHbKuakLxVfdrovceksI1nP0UQifSCo+as9PnZTmzAlcXMgvlq/EHx1omcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652606;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XdIv2DkXZku8lPKOsmLisBeQ6heGJBSAZBaZ9o2q194=;
	b=jbt9n3o1Q63xJYuYBGJ8kzd7TMeLPxcb27UhJNB4xncwHpaAgWMiAhKQJPK6pCwCDOu9
	 jH715EHQystZLdkZSJ+h1yggmHkQAxWOVUQERUpW0m8NyPJ94JoeRKScO4mMU+Nnk6r7r
	 gKRk8PJPIApHqHBSWn24H2zYn2hpKvHhVpCxq+CVDirjliJziFXkpkdnBjfVkTcOZfkoV
	 ljE5MvUYicTW0TjtqNfoe+RiakvBbjq2VUJ4C3XrZWjeLTBKFwJpE+pELAJ5lzkt+NCsI
	 g/7L0EITvaCJyBn2NGahyybVEEN6Z9isdqAOi0bCIvJ/tsfxsmOZfckke7VBF/kmMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE2z7qPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD5D606A326;
	Mon,  7 Dec 2026 14:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE2z7qPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12F191F00A1F;
	Mon,  7 Dec 2026 14:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652606;
	bh=XdIv2DkXZku8lPKOsmLisBeQ6heGJBSAZBaZ9o2q194=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FE2z7qPsy6tdXEDVbWaKbPK269jWrSBbRwlmy2KiFHZLcBb4oAArPYdK1wWsoKkhb
	 xj4hrqP1Td5CuOHIwltjUYnh7y+CwW3RzuIWl86T/mX7OOJHdkdUJRK8Ie2/nW/L8K
	 DzYtM0iK15fyiMPWy42oD7P6qurfUH0ZWW8HMpKukWZxKQ+uJUrTGbTX9pWuo05lkZ
	 osBxt3UisIDZcpa/i0oedMaXXySB9sn87D1aEESXkz3GIfPsG17rZeym3TuxSMdqiV
	 SfIZXoPBp7jQBFTVIsx2cvi2mB3RobOEcRJ+K5V4+VE1ZXukrqy050jqOdWLgTDwa/
	 m8E4sNnNH4BBA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:09:37 +0100
Subject: [PATCH v2 4/4] selftests/landlock: add a TSYNC test with a sibling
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
Message-Id: <20261207-work-landlock-tsync-v2-4-c81abb696388@kernel.org>
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
In-Reply-To: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
To: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4130; i=brauner@kernel.org;
 h=from:subject:message-id; bh=kr8GljWgdR2bXamYfOnmDkg5FR7PnMF1HQdT52uN8n4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFr4t5StAfiYLet22M8Qis3W7ntccR9u/JuTRq
 NPQtJIsnkuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxa+LQAKCRCOsFbVPuyx
 LfvDEACBDdm+/MCLL3p8hw3EbCRky3tYs5w7HGRV6zGdktvP8JzQNIteK4przXrBnW1ssTyDqQk
 KaPTSto6YaRl3pgBPHPt7niIInbB2KQdfMIT4ap1JDZQ9NdS6yhA+CDVTrK2RZt6LTROFxPvtd2
 ZotZ5O6mxgOeyKULZcgoZc0PJb29chrwMeOsz42TE5m87eaA4OjdYUvx9AAkTtB5WlZ8Joxt2uH
 UsrXfmq/uSGYLH9pvWNxScO6ooe01H/rrZADGuopBlTiEW50DjuZoHao+IHjA2dukzXcexKadX/
 qeb48NhIdoSPGpjJ5WDgiSDXhZPmTPWhED3np0v4nJgG9ZVgcdZpCFzUI7k2nESDSsBrx+C/OFN
 UtwgAtdDGrKxPoPQHk1rSIweDxk+chAgfFcSAxCxv3zwgiOOTemNS0Xa/IuTtFDoZe7L3t3bbOt
 tuWLkidO9EG4mH72tQMu1hcWhvzofYt4R+CRVCnvKfgVUwLP/4EASpfDhpFfXn2otLK+jWwx2f6
 nyajzUwO1a79zGq05RiE9A/9Kfat+9K83W//JbfJ6BDykE+Sum4vSqnWgu/qE2XOY1E96CKPAqG
 f2qhSVU209O/yzfA8ZPTxcBqMpbW3yfdhLA+XxrvDyu8erF/UQm7N+xiibD2C/0MOpxQe148vGk
 sZZYyk85yzVfscQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Add a test where a sibling sleeping in vfork() holds up a TSYNC
operation:

- the operation waits until the vfork() child exits
- another process can read /proc/<pid>/stat in the meantime

The second check fails as long as TSYNC holds exec_update_lock.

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

