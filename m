Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848993;
	b=ANXrjHMFjcgaYYdXcftDVPGSw26usDXDLshzoIm7okjsPs0+cqHHzk/P8l1ixdMHhPg+
	 STx2pBtZY7SLiphElPKX0R3CW+MM0ACtsc4uVV+XHlHKFn7aJqYhouZrw5ArGgraaD/hP
	 n98GHJBe1FeymLRtZbXHVq/QKWpUg3B6gyfYhi7iRlzdZmXQIY6WLKN0CkWZnLyBUhWOB
	 8TCm5e8TJOGpNVKVyRA6RIRr+Z125unzqWsQXBCylmdIFJzPJ3srVpYNwcFCkIRRYUvan
	 Y5SutlI6HIAhsr7CAK/ZTy5G9GOD1fNtNGMbPWBgq75I1bWY0eLiPEDxghIMrKaoMoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848993;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WP1aexXsj2PB/nBe4W0RjNl5snLTpe+k/8cygQDiZZM=;
	b=gx/zbMl3WuROgSdiTGHULQgSSCBkJfGy9I/1hwfrTfRVJsCZZ4BUeGpqI7BHpO9UynD+
	 Hn/io7AXaP9Sd094AMDqVCckHLFjW3xOSnWi3NjZeoU+y31tfJJ3QDIf2MQtXEoaN+J+3
	 1Q+beCzqg8dbZAcarjlnOQNB/vceFxj0OBxgySbap6TlIXni/fsLvJOMr+bRxu8YS/+s3
	 qAHKOx0DgdELDd/5mSrpjGEGY8lRAUWVfWNP4vvqizfFMrP0Jm4vKJk3SymA6Pmis8g3v
	 BFx6malMnibmt1ToJB7xIWAr9gUy1gMUpm9gTH1dCxLFpqCDp/25xtMpitMExpHNo6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLKsrwEl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38FC606A32F
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 20:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLKsrwEl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EDE21F00A06;
	Wed,  9 Dec 2026 20:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848993;
	bh=WP1aexXsj2PB/nBe4W0RjNl5snLTpe+k/8cygQDiZZM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QLKsrwElHLIR2lks7xY3CqqDIvBcGAnSecl7L4YJkLfiuR9QuBAh+jnLmJSB8UsEN
	 ZbvmFKIRqgXxGfzdfKEBRHX4vvAuesYjaBO4D0gqu3buLOvEh0jSN1e5Nfr0WwY99j
	 rCR9EBFDK07v/162hLtwrCUjNnJ8xc7ccd4riIacMq5Eee06ns77FzS/gJObYYS9L0
	 YjtV6ZzU2XamgSD7rJtWSr8lYJ0w2SpT+TdFIjoGNs5le1W2WEhpbJS50Hwy3GOny3
	 Nv9v4z5RIVB7lwRFbSXfDxfv5uRnkJhOKA9CtIG+f/aNGnemra/YidFxi4AEkFXMvj
	 HoRu2FUYADnkA==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 21:42:53 +0100
Subject: [PATCH 3/3] selftests/pipe: test waiting for a loss notification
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
Message-Id: <20261209-work-pipe-watch-poll-v1-3-2055426633e0@kernel.org>
References: <20261209-work-pipe-watch-poll-v1-0-2055426633e0@kernel.org>
In-Reply-To: <20261209-work-pipe-watch-poll-v1-0-2055426633e0@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 David Howells <dhowells@redhat.com>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=10815; i=brauner@kernel.org;
 h=from:subject:message-id; bh=sTNy+Ur8zEtndvqLo41XBEkEZKA1vMTYaAn3yetpqh4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGb1XgBJbScTDlI5YJ/87TCq6O+LOo5OdC1i62
 iuA46TmLuaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxm9VwAKCRCOsFbVPuyx
 LaiND/9Mij5rXzJxLUgB1QpJkgZDXxAPV7ICr1DJKj4w52v2h5F8u3mYf18ZsCNM+E+jHgu5Pia
 8FOzEFKpyJKRHJ3qdJTB4hzm5ZAjyiiEnElpF650DdB/55fRN1zDDiXB0x1CSxjGuJips0Zs319
 /zaIqnBV5r1CebfA5QVcDnr5LC8Ivrl6ls52MNBzfznRnumCtTN+1mDc36YOjt32csuNyaA62DT
 nVGhWrrf1apdI73SA4LQzd+0XQmhLLucSoXqRFD57jzHBkMuyZTfjcwILIZHSkn1wD6Fkc50x+9
 X/uDafXZAWuSQcbhHGKX6L5H7t2bfBetE870KfIRYhaHWd6ANTJohZP25ClQ2A9+qMIxR9D/v8g
 VOhkPrMca5ph9BHkAI6cRmqzKVnvvyGvjO0L1H+ExOtT1lUJST+nIZag7QuD3tn7+PzEKgdoMX4
 XdsFTpYRbbo4bpUwQ8GzQpORytSKxb7OxQ6HunBhbP6EFiQSQybS7KWemTGTllHZFmFEkPlKlky
 PswHneZqlzEIE4ppSXlnwDJEA+nxg1fxqpM2hT1bgFLteUCVL8U0a6ATNeF3y6CjFXPKEMhbAIJ
 JoRbXgNes3amr+RAyUKKbSMNlbCyJehCh71y5uly1DdFMPwgewdUYqXBatcwoUmjQlePF5h7XCy
 OwSiUD09sI8xorA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Test that a watch queue with a pending loss notification is readable:

- read() returns the loss notification after the queued notifications
- poll() and epoll report the empty queue as readable
- a task sleeping in epoll_wait() with EPOLLET is woken
- a task sleeping in poll() or read() that only gets to look after the
  queue was drained sees the loss notification

The last two keep the woken task off the CPU with SCHED_FIFO and are
skipped without the privileges for that.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/pipe/.gitignore         |   1 +
 tools/testing/selftests/pipe/Makefile           |   4 +-
 tools/testing/selftests/pipe/config             |   3 +
 tools/testing/selftests/pipe/watch_queue_test.c | 317 ++++++++++++++++++++++++
 4 files changed, 323 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/pipe/.gitignore b/tools/testing/selftests/pipe/.gitignore
index 20b549361a15..d1e30603436b 100644
--- a/tools/testing/selftests/pipe/.gitignore
+++ b/tools/testing/selftests/pipe/.gitignore
@@ -1 +1,2 @@
 pipe_bench
+watch_queue_test
diff --git a/tools/testing/selftests/pipe/Makefile b/tools/testing/selftests/pipe/Makefile
index 1810c680117b..7815c79292db 100644
--- a/tools/testing/selftests/pipe/Makefile
+++ b/tools/testing/selftests/pipe/Makefile
@@ -2,8 +2,8 @@
 # Copyright (c) 2026 Meta Platforms, Inc. and affiliates
 # Copyright (c) 2026 Breno Leitao <leitao@debian.org>
 
-CFLAGS += -O2 -Wall -Wextra -pthread
+CFLAGS += -O2 -Wall -Wextra -pthread $(KHDR_INCLUDES)
 
-TEST_GEN_PROGS := pipe_bench
+TEST_GEN_PROGS := pipe_bench watch_queue_test
 
 include ../lib.mk
diff --git a/tools/testing/selftests/pipe/config b/tools/testing/selftests/pipe/config
new file mode 100644
index 000000000000..b0b12343b1df
--- /dev/null
+++ b/tools/testing/selftests/pipe/config
@@ -0,0 +1,3 @@
+CONFIG_KEYS=y
+CONFIG_KEY_NOTIFICATIONS=y
+CONFIG_WATCH_QUEUE=y
diff --git a/tools/testing/selftests/pipe/watch_queue_test.c b/tools/testing/selftests/pipe/watch_queue_test.c
new file mode 100644
index 000000000000..dba1fc6994b2
--- /dev/null
+++ b/tools/testing/selftests/pipe/watch_queue_test.c
@@ -0,0 +1,317 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+#include <errno.h>
+#include <poll.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/epoll.h>
+#include <sys/ioctl.h>
+#include <sys/syscall.h>
+#include <sys/uio.h>
+#include <unistd.h>
+#include <linux/keyctl.h>
+#include <linux/watch_queue.h>
+
+#include "kselftest_harness.h"
+
+/* Seconds a sleeping waiter gets to notice the loss notification. */
+#define WAKE_TIMEOUT 10
+
+enum waiter_type {
+	WAIT_POLL,
+	WAIT_EPOLL,
+	WAIT_READ,
+};
+
+struct waiter {
+	enum waiter_type type;
+	int fd;
+	pthread_t thread;
+	pthread_barrier_t barrier;
+	pid_t tid;
+	ssize_t ret;
+	struct pollfd pfd;
+	struct epoll_event ev;
+	struct watch_notification n[2];
+};
+
+FIXTURE(watch_queue)
+{
+	int fd_rd;
+	int fd_wr;
+	int keyring;
+};
+
+FIXTURE_SETUP(watch_queue)
+{
+	int fds[2];
+	long ret;
+
+	if (pipe2(fds, O_NOTIFICATION_PIPE | O_CLOEXEC)) {
+		ASSERT_EQ(errno, ENOPKG);
+		SKIP(return, "CONFIG_WATCH_QUEUE is not enabled");
+	}
+	self->fd_rd = fds[0];
+	self->fd_wr = fds[1];
+
+	/* The smallest queue holds one page of notifications. */
+	ASSERT_EQ(ioctl(self->fd_rd, IOC_WATCH_QUEUE_SET_SIZE, 1), 0);
+
+	self->keyring = syscall(__NR_add_key, "keyring", "watch_queue_test",
+				NULL, 0, KEY_SPEC_PROCESS_KEYRING);
+	if (self->keyring < 0 && errno == ENOSYS)
+		SKIP(return, "CONFIG_KEYS is not enabled");
+	ASSERT_GT(self->keyring, 0);
+
+	ret = syscall(__NR_keyctl, KEYCTL_WATCH_KEY, self->keyring,
+		      self->fd_rd, 0);
+	if (ret < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "CONFIG_KEY_NOTIFICATIONS is not enabled");
+	ASSERT_EQ(ret, 0);
+}
+
+FIXTURE_TEARDOWN(watch_queue)
+{
+	EXPECT_EQ(close(self->fd_rd), 0);
+	EXPECT_EQ(close(self->fd_wr), 0);
+}
+
+/* Read without waiting, whatever the file flags say. */
+static ssize_t read_nowait(int fd, void *buf, size_t len)
+{
+	struct iovec iov = { .iov_base = buf, .iov_len = len };
+
+	return preadv2(fd, &iov, 1, -1, RWF_NOWAIT);
+}
+
+/* Post notifications until one is lost and return the bytes queued. */
+static int overflow(struct __test_metadata *_metadata, int keyring, int fd)
+{
+	int queued = 0, prev;
+
+	do {
+		prev = queued;
+		ASSERT_EQ(syscall(__NR_keyctl, KEYCTL_CLEAR, keyring), 0);
+		ASSERT_EQ(ioctl(fd, FIONREAD, &queued), 0);
+	} while (queued > prev);
+
+	return queued;
+}
+
+/* Read what is queued, which leaves the loss notification pending. */
+static ssize_t drain(int fd, int queued)
+{
+	ssize_t ret;
+	char *buf;
+
+	buf = malloc(queued);
+	if (!buf)
+		return -1;
+	ret = read_nowait(fd, buf, queued);
+	free(buf);
+	return ret;
+}
+
+static bool is_loss(const struct watch_notification *n, ssize_t len)
+{
+	return len == (ssize_t)sizeof(*n) && n->type == WATCH_TYPE_META &&
+	       n->subtype == WATCH_META_LOSS_NOTIFICATION;
+}
+
+/* The next read returns the loss notification and nothing else. */
+static bool read_loss(int fd)
+{
+	struct watch_notification n[2];
+
+	return is_loss(n, read_nowait(fd, n, sizeof(n)));
+}
+
+static char task_state(struct __test_metadata *_metadata, pid_t tid)
+{
+	char path[64], buf[128], *p;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/stat", tid);
+	f = fopen(path, "r");
+	ASSERT_TRUE(f != NULL);
+	ASSERT_TRUE(fgets(buf, sizeof(buf), f) != NULL);
+	fclose(f);
+
+	/* pid (comm) state ... */
+	p = strrchr(buf, ')');
+	ASSERT_TRUE(p != NULL);
+	return p[2];
+}
+
+static void *waiter_fn(void *arg)
+{
+	struct waiter *w = arg;
+
+	w->tid = gettid();
+	pthread_barrier_wait(&w->barrier);
+
+	switch (w->type) {
+	case WAIT_POLL:
+		w->pfd.fd = w->fd;
+		w->pfd.events = POLLIN;
+		w->ret = poll(&w->pfd, 1, -1);
+		break;
+	case WAIT_EPOLL:
+		w->ret = epoll_wait(w->fd, &w->ev, 1, -1);
+		break;
+	case WAIT_READ:
+		w->ret = read(w->fd, w->n, sizeof(w->n));
+		break;
+	}
+	return NULL;
+}
+
+/* Start a waiter and return once it sleeps. */
+static void waiter_start(struct __test_metadata *_metadata, struct waiter *w)
+{
+	ASSERT_EQ(pthread_barrier_init(&w->barrier, NULL, 2), 0);
+	ASSERT_EQ(pthread_create(&w->thread, NULL, waiter_fn, w), 0);
+	pthread_barrier_wait(&w->barrier);
+
+	while (task_state(_metadata, w->tid) != 'S')
+		sched_yield();
+}
+
+/* Share one CPU with the waiter. */
+static void pin_cpu(struct __test_metadata *_metadata)
+{
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(sched_getcpu(), &set);
+	ASSERT_EQ(sched_setaffinity(0, sizeof(set), &set), 0);
+}
+
+/* A woken waiter on our CPU doesn't get to run while we are realtime. */
+static int set_realtime(bool on)
+{
+	int policy = on ? SCHED_FIFO : SCHED_OTHER;
+	struct sched_param param = {
+		.sched_priority = sched_get_priority_min(policy),
+	};
+
+	return sched_setscheduler(0, policy, &param);
+}
+
+/* The read after the one that emptied the queue reports the loss. */
+TEST_F(watch_queue, loss_read)
+{
+	struct watch_notification n;
+	int queued;
+
+	queued = overflow(_metadata, self->keyring, self->fd_rd);
+	ASSERT_GT(queued, 0);
+	ASSERT_EQ(drain(self->fd_rd, queued), queued);
+
+	ASSERT_TRUE(read_loss(self->fd_rd));
+	ASSERT_EQ(read_nowait(self->fd_rd, &n, sizeof(n)), -1);
+	ASSERT_EQ(errno, EAGAIN);
+}
+
+/* An empty queue with a pending loss notification is readable. */
+TEST_F(watch_queue, loss_poll)
+{
+	struct pollfd pfd = { .fd = self->fd_rd, .events = POLLIN };
+	struct epoll_event ev = { .events = EPOLLIN };
+	int epfd, queued;
+
+	epfd = epoll_create1(EPOLL_CLOEXEC);
+	ASSERT_GE(epfd, 0);
+	ASSERT_EQ(epoll_ctl(epfd, EPOLL_CTL_ADD, self->fd_rd, &ev), 0);
+
+	queued = overflow(_metadata, self->keyring, self->fd_rd);
+	ASSERT_EQ(drain(self->fd_rd, queued), queued);
+
+	ASSERT_EQ(poll(&pfd, 1, 0), 1);
+	ASSERT_EQ(pfd.revents, POLLIN);
+	ASSERT_EQ(epoll_wait(epfd, &ev, 1, 0), 1);
+	ASSERT_EQ(ev.events, EPOLLIN);
+
+	ASSERT_TRUE(read_loss(self->fd_rd));
+
+	ASSERT_EQ(poll(&pfd, 1, 0), 0);
+	ASSERT_EQ(epoll_wait(epfd, &ev, 1, 0), 0);
+	EXPECT_EQ(close(epfd), 0);
+}
+
+/*
+ * An edge-triggered waiter that was told about the queued notifications sleeps
+ * while they are still queued. It is woken when the loss becomes pending.
+ */
+TEST_F_TIMEOUT(watch_queue, loss_wakes_epoll_et, WAKE_TIMEOUT)
+{
+	struct epoll_event ev = { .events = EPOLLIN | EPOLLET };
+	struct waiter w = { .type = WAIT_EPOLL };
+	int queued;
+
+	w.fd = epoll_create1(EPOLL_CLOEXEC);
+	ASSERT_GE(w.fd, 0);
+	ASSERT_EQ(epoll_ctl(w.fd, EPOLL_CTL_ADD, self->fd_rd, &ev), 0);
+
+	queued = overflow(_metadata, self->keyring, self->fd_rd);
+	ASSERT_EQ(epoll_wait(w.fd, &ev, 1, 0), 1);
+
+	waiter_start(_metadata, &w);
+	ASSERT_EQ(drain(self->fd_rd, queued), queued);
+
+	ASSERT_EQ(pthread_join(w.thread, NULL), 0);
+	ASSERT_EQ(w.ret, 1);
+	ASSERT_EQ(w.ev.events, EPOLLIN);
+	ASSERT_TRUE(read_loss(self->fd_rd));
+	EXPECT_EQ(close(w.fd), 0);
+}
+
+/*
+ * A task sleeping in poll() is woken by the first notification. If it only
+ * gets to look once the queue has been drained it has to see the loss.
+ */
+TEST_F_TIMEOUT(watch_queue, loss_wakes_poll, WAKE_TIMEOUT)
+{
+	struct waiter w = { .type = WAIT_POLL, .fd = self->fd_rd };
+	int queued;
+
+	pin_cpu(_metadata);
+	waiter_start(_metadata, &w);
+	if (set_realtime(true))
+		SKIP(return, "Can't keep the waiter off the CPU");
+
+	queued = overflow(_metadata, self->keyring, self->fd_rd);
+	ASSERT_EQ(drain(self->fd_rd, queued), queued);
+	ASSERT_EQ(set_realtime(false), 0);
+
+	ASSERT_EQ(pthread_join(w.thread, NULL), 0);
+	ASSERT_EQ(w.ret, 1);
+	ASSERT_EQ(w.pfd.revents, POLLIN);
+	ASSERT_TRUE(read_loss(self->fd_rd));
+}
+
+/* The same for a task sleeping in read(). */
+TEST_F_TIMEOUT(watch_queue, loss_wakes_read, WAKE_TIMEOUT)
+{
+	struct waiter w = { .type = WAIT_READ, .fd = self->fd_rd };
+	int queued;
+
+	pin_cpu(_metadata);
+	waiter_start(_metadata, &w);
+	if (set_realtime(true))
+		SKIP(return, "Can't keep the waiter off the CPU");
+
+	queued = overflow(_metadata, self->keyring, self->fd_rd);
+	drain(self->fd_rd, queued);
+	ASSERT_EQ(set_realtime(false), 0);
+
+	ASSERT_EQ(pthread_join(w.thread, NULL), 0);
+	if (w.ret > 0 && w.n[0].type != WATCH_TYPE_META)
+		SKIP(return, "The waiter ran before the queue was drained");
+	ASSERT_TRUE(is_loss(w.n, w.ret));
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

