Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796883678;
	b=DT0cbWeMdMEux9jwX6eoJaWwL0ZB+62J4NcfiGycJCz4pI/lbhJQeKQUGSirNceHffL/
	 J0gIZx7OlsMJmdQM9IzPt5v16rUZ0TDNBOnLWRT4klA0VQSgBcyHzhc/S148+KUSVYHxU
	 T/EKFElx815fdrKXa8etLfwNBpceafsyz/JLtjR8RoapWHf8c51l/BlDi9Rx2kzO83iiE
	 GjTO7HDvMITDCm6c8Bep+jJmVLeA75Nm9Jr5RJXYLm4VGIZ9itMg+4PPVMbR9mIMWA0Sr
	 5wPAmwYgDSerCHIY5VCGV+rD8du5BJQHeE8oUDNv8y3ckgbdiLsiNgkfXI+qvhKvmbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883678;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NpP+pVbOCH5vzZ2ICWyMVzt7Lo7rpn5JZqOBjwNTwzM=;
	b=atPL2t//swgtGtlXxcpuaZ76kNzCqLdR2DhbII4mcT6iIFfg9x1pukhM7qrqJ0ppks41
	 2x2rJMM6f8F0YFBzDt64cZCFNkhdn2tNy5sS2VFTkD8fEgfh81AmLQMQLCLUyM8EMaTdN
	 99DOfLakpiLpofAp5JYafPrS5KCe6nOmPL0+qsbZ7HSh1Te1mQba4vCDXCiFctGxGJBfR
	 YSHtS/vblOrmspz9tdGxomXnwMcupZ6AO6WEMpvos33j140Vukq3rjtCjhC+/UjP6vVPz
	 FCgFWem2ggcRxbj/vNU0GNyZ2Grgy2Jtv6QMJP8ThhXT+nqS6hHU7V7NDOvQNvMR9tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bHgk/uJj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC52F606A33E;
	Thu, 10 Dec 2026 06:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHgk/uJj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796883678;
	b=u9+3/WVIUp0YxVfICb6uCZ073o0928aDppGz2ianKm1VrE/W8SkGqwrGCvT+0fjqE7ym
	 UDzf1RoGyN/r+LRykWTTvKjkr342u1gfow5ZOziyYb7B35AOdHV03/73BlSh2rKXRWuGh
	 xxmD4KtDd4/bLzXeiI/EmbAIjWk6US0Q2YOLxguVXFYOJ/FIIaS+bZ/kG7d8CYeuBVJ2u
	 Sx21ioJXSIijStK9glQHPdBFfGgaHxOa1t72nNijF/9olS6KcJna/5IxfTWXQ68TQ2aRB
	 8CXrIhvVudKQyoabwHMOgBz0e6cUdL1lNvamvYulal/uRdLDb+CXdmDmvzfs9Kq5VcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796883678;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NpP+pVbOCH5vzZ2ICWyMVzt7Lo7rpn5JZqOBjwNTwzM=;
	b=qstn10K9WMD5qXmGYoa7p+rPTNtpgHBMQL7GmhaXBnrwQhBK8Yxu3/Avz6w1ch/K1OLm
	 OeuresXKckFZnFjGMXFTrFKzBtaUrh9hktpCnmk3IBGKQnWdQJaD0m4b84ztud3+4P7R/
	 CJj1ZcEkN/1yki1AoYmFG1JNcKAiapESFyvTO09Qb8SlMOv4sGovW9irkWJLKBx0WPvbO
	 6DMkEoBxr7GcTykiH+1OOtmCTlA7h+rzxvyj+52nbX72O11Klnb9uvXHAPKnKCAJtl/F0
	 9mVYTMDSfXk4o+5j4Eh7iG9g+l1/ZoFWddYDreJ8d+diDK6o7LV3e4oOOXO5y0r78Qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B64571F00A04;
	Thu, 10 Dec 2026 06:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796883678;
	bh=NpP+pVbOCH5vzZ2ICWyMVzt7Lo7rpn5JZqOBjwNTwzM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bHgk/uJj0SSJsleIxPEPDo3DIyRPQ/VRHu3XEClCxbKdX/A4HGtT4OmzBSeRdaqXT
	 FxTuuS1H0lsxmmhid1OnXl0vl957rPCcOyt2xr2sZ+9JB6rsOQQtEs6fbKUaVTD41S
	 8trucsBaE4SlgOmRGxkFQ9PB/ezoD+G5SiXrRC2PLbQ6dFJvW88vXFYVJNUtGqw+e8
	 SRrpI4T5uxVdKOYuxEfu95QU0fQsVEihHwHgYYjyVxPy0WDdM+r2APOn4tnVItY2c2
	 qDDoVC0qNFKq5kVFIblV1G7OLfJQTAjb7a/FqwwMehqol3E46ejFaiuTNs30JrazJt
	 JLS9GLoRz34zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4366A51E11;
	Thu, 10 Dec 2026 06:21:17 +0000 (UTC)
From: David Crawshaw via B4 Relay <devnull+david.exe.dev@kernel.org>
Date: Thu, 10 Dec 2026 06:21:12 +0000
Subject: [PATCH v2 3/3] selftests/fuse: test a multi-page write extending
 the file beside writeback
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
Message-Id: <20261210-b4-fuse-wt-eof-v2-3-9d4e15c43dae@exe.dev>
References: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
In-Reply-To: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 "Darrick J. Wong" <djwong@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 Joanne Koong <joannelkoong@gmail.com>, Shuah Khan <shuah@kernel.org>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, regressions@lists.linux.dev, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, 
 David Crawshaw <david@exe.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796883676; l=5092;
 i=david@exe.dev; s=20261127; h=from:subject:message-id;
 bh=idnkL3bjpijJKKPo/3QT1GYuXdEiP/mBWGWivSeDnzI=;
 b=nchq20CYBVKQ8VU1DgftF+SD+PxZYd7QObYIyJsXLdUba+uP7bgIy0M+lwWieD5bkCYtRu8ps
 KF0r1Jju9BiAwvKzR2ldqpA3qoHoxfuzHHtWok4Gg27n7tZKwwAl4rS
X-Developer-Key: i=david@exe.dev; a=ed25519;
 pk=eQfKiR9S2peqiHuuNGCAaWlxwP+RerhKT2wVxakCrjQ=
X-Endpoint-Received: by B4 Relay for david@exe.dev/20261127 with
 auth_id=1661
X-Original-From: David Crawshaw <david@exe.dev>
Reply-To: david@exe.dev
Content-Transfer-Encoding: 7bit

From: David Crawshaw <david@exe.dev>

Have the test server answer FUSE_INIT with FUSE_BIG_WRITES, as libfuse
and most servers do, so that a write spanning several pages is sent as
one FUSE_WRITE, and add a case that hammers such a write: both pages of
a two-page range are dirtied through a shared mapping and written back
with sync_file_range() in one thread, while another thread writes the
range in a way that extends the file inside its second page and
truncates it back.

This is the shape that deadlocked an earlier version of the fix.
The server data is checked afterwards, so the case also covers a
multi-page write being split around the EOF page.

The case is based on the reproducer Eric Yun Lin Chiang described.

Suggested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Link: https://lore.kernel.org/all/20261210033339.501928-1-ericyunlinchiang@gmail.com/
Signed-off-by: David Crawshaw <david@exe.dev>
---
 .../filesystems/fuse/write_extend_eof_test.c       | 106 ++++++++++++++++++++-
 1 file changed, 105 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c b/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
index cdefe459359..fbc5b773dd3 100644
--- a/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
+++ b/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
@@ -19,6 +19,7 @@
 #include <fcntl.h>
 #include <linux/falloc.h>
 #include <pthread.h>
+#include <signal.h>
 #include <stdint.h>
 #include <string.h>
 #include <unistd.h>
@@ -27,6 +28,7 @@
 #include <sys/stat.h>
 #include <sys/syscall.h>
 #include <sys/uio.h>
+#include <sys/wait.h>
 #include <linux/fuse.h>
 
 #include "../../kselftest_harness.h"
@@ -121,7 +123,7 @@ static void *server_thread(void *arg)
 			out.max_write = MAX_WRITE;
 			out.max_background = 16;
 			out.congestion_threshold = 12;
-			out.flags = FUSE_MAX_PAGES;
+			out.flags = FUSE_MAX_PAGES | FUSE_BIG_WRITES;
 			out.max_pages = MAX_WRITE / sysconf(_SC_PAGESIZE);
 			reply(s->fd, ih->unique, 0, &out, sizeof(out));
 			break;
@@ -543,4 +545,106 @@ TEST_F(fuse, extend_beside_writeback)
 	ASSERT_EQ(0, memcmp(self->srv->file[0].data + wr, "data", 4));
 }
 
+struct hammer_args {
+	int fd;
+	char *map;		/* the page before the EOF page, and the EOF page */
+	long page;
+	off_t base;		/* start of the page before the EOF page */
+	int stop;
+};
+
+static void *hammer_writeback(void *arg)
+{
+	struct hammer_args *a = arg;
+
+	while (!__atomic_load_n(&a->stop, __ATOMIC_SEQ_CST)) {
+		a->map[0] = 1;
+		a->map[a->page] = 1;
+		sync_file_range(a->fd, a->base, 2 * a->page,
+				SYNC_FILE_RANGE_WRITE);
+	}
+	return NULL;
+}
+
+/*
+ * A multi-page write that extends the file inside the EOF page, beside
+ * writeback of both pages, must not deadlock: the write may keep the EOF
+ * page locked over the request while writeback holds the preceding page
+ * under writeback and waits for the EOF page's lock.
+ */
+TEST_F(fuse, extend_beside_writeback_multipage)
+{
+	struct hammer_args a;
+	off_t base, eof, len;
+	char *buf;
+	pid_t pid;
+	int status, i;
+
+	pollute_eof_tail(_metadata, self);
+	eof = self->eof;
+	base = (eof & ~(self->page - 1)) - self->page;
+	len = self->page + self->page / 4;	/* ends in the EOF page */
+	ASSERT_LT(eof, base + 100 + len);
+	ASSERT_LT(base + 100 + len, base + 2 * self->page);
+
+	buf = malloc(len);
+	ASSERT_NE(NULL, buf);
+	memset(buf, 'B', len);
+
+	a.fd = self->fd;
+	a.page = self->page;
+	a.base = base;
+	a.stop = 0;
+	a.map = mmap(NULL, 2 * self->page, PROT_READ | PROT_WRITE, MAP_SHARED,
+		     self->fd, base);
+	ASSERT_NE(MAP_FAILED, a.map);
+
+	/*
+	 * In a child, so that a deadlock (tasks stuck in D state) leaves
+	 * the child behind and fails this test instead of hanging it.
+	 */
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (pid == 0) {
+		pthread_t t;
+
+		if (pthread_create(&t, NULL, hammer_writeback, &a))
+			_exit(2);
+		for (i = 0; i < 4000; i++) {
+			a.map[1] = 2;
+			a.map[a.page + 1] = 2;
+			if (pwrite(a.fd, buf, len, base + 100) != len)
+				_exit(3);
+			if (ftruncate(a.fd, eof))
+				_exit(4);
+		}
+		__atomic_store_n(&a.stop, 1, __ATOMIC_SEQ_CST);
+		pthread_join(t, NULL);
+		_exit(0);
+	}
+
+	for (i = 0; i < 3000; i++) {	/* 30 s */
+		if (waitpid(pid, &status, WNOHANG) == pid)
+			break;
+		usleep(10 * 1000);
+	}
+	munmap(a.map, 2 * self->page);
+	free(buf);
+	if (i == 3000) {
+		kill(pid, SIGKILL);
+		ASSERT_TRUE(0) TH_LOG("write beside writeback did not finish in 30 s (deadlock?)");
+	}
+	ASSERT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(0, WEXITSTATUS(status));
+
+	/* The last write's data, but for the two bytes the stores race on. */
+	ASSERT_EQ(0, fsync(self->fd));
+	ASSERT_EQ(eof, self->srv->file[0].size);
+	for (i = base + 100; i < eof; i++) {
+		if (i == base + self->page || i == base + self->page + 1)
+			continue;
+		ASSERT_EQ('B', self->srv->file[0].data[i]) TH_LOG("at %d", i);
+	}
+}
+
 TEST_HARNESS_MAIN

-- 
2.43.0


