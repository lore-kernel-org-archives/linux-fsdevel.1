Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788217;
	b=jbUj6t8ZBHPqAn3hYPEFDYOOl6XXplZ8uokOcMOkLA4eRP0WBrNevLygIaL1MStIYtwB
	 EPZ7/3bRHrY8ZeZ7UxjzWkofoeQMMxDySK2b10tnofE4FioFrTt+YegOZ+QQx8yiMnMO3
	 1/7xbmASmK5sElmBPx7MeYXTrooetk3C3h0sfO6EBCmuIAf3oGRLxEBQsyigIhTm4xoqc
	 sikKg1BvHGuMagLaBrDSo/nhyeZiU117PwF3oCkXljl6+s3hoG/cF0fTrxtivCjB7p5Pu
	 snx2FRUtZ3fM79p+RbPsvwpxCFMVt0e774F+BjqdwlaMfh2BcN4g32TscLZLilhnX0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=07ZKGmXrW1HSquKF1PtouZIeBDKiMIG+SFscyU7c6YM=;
	b=WjKLjpkiN8oeM5PSA6x18Zz3fyAivZyPJLKVsVlqZ3xZHboIpzEFkjDMFQiR1XIJWpq4
	 qyXKa2Ed+scRnuJrjpXG8DsTcm9NSGm62VU1lGiqJ0fI1zfWxyGEiF+3xnI6BwPSKhiHW
	 pBRutKzT9P+m4h3IGKaSrooLp4l2xvEy2IhisL4ZPDTIpzVaX/UuJ+KOtmaXHnL+rfmoT
	 CjkJY3UswZjey/PK/zs3bKqvgV82lQzmstZKkkKoVFWfMc4DU8slNGzZHO0L4tdaB5lsp
	 krrX+RlWCFMTp4Eef9WgvdaeybAjAbGGv6WFpUt/YVssdz/9vhvxPCxbiMDPKWgTofQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7eL0wCY;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814EA606A683
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 07:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814EA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7eL0wCY
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3607394a12.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 23:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788216; x=1799393016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07ZKGmXrW1HSquKF1PtouZIeBDKiMIG+SFscyU7c6YM=;
        b=O7eL0wCYpzfvyMrbdrzEWlsJ795AOHTdRKmzSnVtjYnkY7aZe7EqMv61lyZrAh5DN0
         +4jcerfgs5zAL0ZDpjcKAeNNDYaHJ5ma3oORwhl+fNSo9LDtipatpqCI5Jfyd6PKyYJz
         nZ8cTs8ge0XqIEkzf2X6J/gIbcBiRCRzFSpV+a44exuw4vO3p3VCXEjx87zywLUnVj16
         p7dlUEHt5zTi+1bjxgmLSSmQkwe8h/hWUV7oEBOQq+KTBvyiDYp364A173jfNGiv7KMr
         0Ev31BoewFon4YpOs/joPknkjsyhhqCeuO73NII1Hd1TXJHqyAv1eSiNK7Qe2jLWAk8u
         gxMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788216; x=1799393016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=07ZKGmXrW1HSquKF1PtouZIeBDKiMIG+SFscyU7c6YM=;
        b=kyxm00dGvL8xg/EONc26q6w77Wo8nvuogEvC0VUGkQUofLkFWkZ4R+6dX/GoaaD2+T
         K0PHMMVKzqFl1CCIl5Lqr5AVgLkLgirIJ3hYjov5Ov4nqQQkrYLov4TPRIqSrCIRZief
         wpr/oH7n2VDTG+9bfc5tj6ZQxGEMu1f9Rf+yYgNn3fmI91HOp88Ze8R636F+0K/QW1Lv
         c+Xdro9PW+FKzC9KCqC47KdYwtpeWzWtQvINAwvU1N4uq1q/b3+mGIE1Ki2qfZ6ybeQb
         +RHdhbn6fr5DCC6T+TVMTpv/Sp8+QfIL999l+k4V8OAPvAc2U0PYsMBGvbUCZNKnKMtz
         dfwA==
X-Forwarded-Encrypted: i=1; AL+hErHFUdPqleqD4tk9T26IGVTX6WcF7H19y1PdmoZLedF/KqoLAXXRvtcgr27y9RXvPXH6KcwhFEywrih/xJZ4@vger.kernel.org
X-Gm-Message-State: AB4q+uGN3ROzE5KtsdpkfQIkuLdyBJmOr0bmN3HvXY+RpAbUidOexiyl
	G+DSHOoHYecFU8wgU41PUCP1kwGWgmlR/oKBMVKaCE1eh+4i+Bqk61lb
X-Gm-Gg: AZFdTZccFfYX38ocj5KGByMkjsNYqzU7OMYfxTQWTIpKvSgJgIBh5b2TqpXuhrY1atO
	3ftrB5tDxBX4D+V43arAWM7fGjFSLPEt6VWXevj80U51fHhog0n1sQRCosyb3KwTWNzcIxW86Br
	1AyAFGLLvalBsYLQTchMxhg8ggaJIyx1pe7Z5hpOMXlpPMg41295V9fY+1rJs7iAcPJJ/xGnTZw
	HdQUYc/EcyyInKovNY5tCLxtKw6NeiGbz16+CvyQLhyQeauGpCWg+dqEYgXgin5bO7VPfxOSb73
	eq6Yr68PY14kd6SwiEbQUAiMiserLPgczXWTINNGrtQn06YZJ/cl5DDa7vmYcOlw5PjoMKYf7wW
	o3GPR6IgN3HH2ozuotXs9MCIho8vo72pC3Q/XOqHRMK7ShvUCZck/S7iN8gx6U238yWTYBX0Qjd
	R14tugeMyzz1oyIciwCxUb4Tf2fjcvWLT58EzOCVwExoKKgjxMeFxu8ona4I/19CegT7lE0pRZ5
	wibJe8sfWj+Ddh4Rba9QvVt59BhpncsKa8fxj27teEoUtB6WYlnyuBgwOCeg0NFq4nu+ezzv9HH
	uKX7+xzNLesh1bGbjiFA1fKLjol++3lEdCxnTmSf7dtwfxMaNcRCgSmFYGNHzu6Y9uIFaUjzHz9
	oydDRgtM=
X-Received: by 2002:a17:90b:4b89:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3bbbb4a139dmr25540325a91.16.1798788215451;
        Thu, 31 Dec 2026 23:23:35 -0800 (PST)
Received: from ntust.ntust.edu.tw ([150.107.57.68])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm52187373a91.13.2026.12.31.23.23.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:23:35 -0800 (PST)
From: Kun-Yao Lin <alan.lin8901@gmail.com>
To: brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	shuah@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: jack@suse.cz,
	leitao@debian.org,
	Kun-Yao Lin <alan.lin8901@gmail.com>
Subject: [PATCH 1/2] selftests/pipe: add anonymous pipe correctness tests
Date: Fri,  1 Jan 2027 15:23:27 +0800
Message-ID: <20270101072328.1230348-2-alan.lin8901@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101072328.1230348-1-alan.lin8901@gmail.com>
References: <20270101072328.1230348-1-alan.lin8901@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The pipe benchmark measures contention and the watch queue tests
exercise notification pipes. Neither checks how anonymous pipes
behave when a descriptor is closed or a pipe is resized.

Check endpoint flags and access modes, EOF across reopened
(/proc/self/fd) and forked writers, waking multiple blocked readers
on the last writer close, POLLIN/POLLHUP transitions across buffered
data at hangup, and EPIPE/SIGPIPE on the last reopened reader close.
Exercise RWF_NOWAIT on blocking descriptors separately from O_NONBLOCK,
including both EAGAIN and short-write paths and the PIPE_BUF boundary.

Check packet boundaries, zero-length reads, full-pipe EAGAIN, power-of-two
size rounding, EBUSY and post-drain shrink, and data preservation across
wrapped and full-ring resizes with nonzero buffer offsets. Use distinct
data for each page and skip cases that need more space when pipe limits
prevent growth.

Wait for multiple writers to block before growing the pipe or closing
its last reader. Also check the legacy EPOLLET per-write wakeup
(pipe->pseudo_edgetrigger) when writing to a pipe that still contains
unread data.

An AI coding assistant helped draft and review these tests.

Signed-off-by: Kun-Yao Lin <alan.lin8901@gmail.com>
---
 tools/testing/selftests/pipe/.gitignore  |   1 +
 tools/testing/selftests/pipe/Makefile    |   2 +-
 tools/testing/selftests/pipe/config      |   3 +
 tools/testing/selftests/pipe/pipe_test.c | 895 +++++++++++++++++++++++
 4 files changed, 900 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/pipe/pipe_test.c

diff --git a/tools/testing/selftests/pipe/.gitignore b/tools/testing/selftests/pipe/.gitignore
index d1e3060343..d21c91ea1b 100644
--- a/tools/testing/selftests/pipe/.gitignore
+++ b/tools/testing/selftests/pipe/.gitignore
@@ -1,2 +1,3 @@
 pipe_bench
+pipe_test
 watch_queue_test
diff --git a/tools/testing/selftests/pipe/Makefile b/tools/testing/selftests/pipe/Makefile
index 7815c79292..eff90609eb 100644
--- a/tools/testing/selftests/pipe/Makefile
+++ b/tools/testing/selftests/pipe/Makefile
@@ -4,6 +4,6 @@
 
 CFLAGS += -O2 -Wall -Wextra -pthread $(KHDR_INCLUDES)
 
-TEST_GEN_PROGS := pipe_bench watch_queue_test
+TEST_GEN_PROGS := pipe_bench pipe_test watch_queue_test
 
 include ../lib.mk
diff --git a/tools/testing/selftests/pipe/config b/tools/testing/selftests/pipe/config
index b0b12343b1..2544e901b0 100644
--- a/tools/testing/selftests/pipe/config
+++ b/tools/testing/selftests/pipe/config
@@ -1,3 +1,6 @@
 CONFIG_KEYS=y
 CONFIG_KEY_NOTIFICATIONS=y
 CONFIG_WATCH_QUEUE=y
+CONFIG_EPOLL=y
+CONFIG_FUTEX=y
+CONFIG_PROC_FS=y
diff --git a/tools/testing/selftests/pipe/pipe_test.c b/tools/testing/selftests/pipe/pipe_test.c
new file mode 100644
index 0000000000..27f4bb8710
--- /dev/null
+++ b/tools/testing/selftests/pipe/pipe_test.c
@@ -0,0 +1,895 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <poll.h>
+#include <pthread.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/epoll.h>
+#include <sys/ioctl.h>
+#include <sys/uio.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "kselftest_harness.h"
+
+/* Seconds a sleeping waiter gets to wake up. */
+#define WAKE_TIMEOUT 10
+
+enum waiter_type {
+	WAIT_READ,
+	WAIT_WRITE,
+	WAIT_EPOLL,
+};
+
+struct waiter {
+	enum waiter_type type;
+	int fd;
+	void *buf;
+	size_t len;
+	pthread_t thread;
+	pid_t tid;
+	ssize_t ret;
+	int err;
+	struct epoll_event ev;
+};
+
+static ssize_t read_nowait(int fd, void *buf, size_t len)
+{
+	struct iovec iov = { .iov_base = buf, .iov_len = len };
+
+	return preadv2(fd, &iov, 1, -1, RWF_NOWAIT);
+}
+
+static ssize_t write_nowait(int fd, const void *buf, size_t len)
+{
+	struct iovec iov = { .iov_base = (void *)buf, .iov_len = len };
+
+	return pwritev2(fd, &iov, 1, -1, RWF_NOWAIT);
+}
+
+static int set_nonblock(int fd, bool on)
+{
+	int flags = fcntl(fd, F_GETFL);
+
+	if (flags < 0)
+		return -1;
+	if (on)
+		flags |= O_NONBLOCK;
+	else
+		flags &= ~O_NONBLOCK;
+	return fcntl(fd, F_SETFL, flags);
+}
+
+/* Reopen a pipe end as a distinct open file description via /proc/self/fd. */
+static int reopen_pipe_end(int fd, int flags)
+{
+	char path[64];
+
+	snprintf(path, sizeof(path), "/proc/self/fd/%d", fd);
+	return open(path, flags | O_CLOEXEC);
+}
+
+/* Only growth can be denied by pipe-max-size or per-user page limits. */
+static bool set_pipe_size(struct __test_metadata *_metadata, int fd, int size)
+{
+	int old_size = fcntl(fd, F_GETPIPE_SZ);
+	int ret;
+
+	ASSERT_GT(old_size, 0);
+	ret = fcntl(fd, F_SETPIPE_SZ, size);
+	if (ret < 0 && errno == EPERM && size > old_size)
+		SKIP(return false, "Cannot grow pipe from %d to %d bytes",
+		     old_size, size);
+	ASSERT_EQ(ret, size);
+	return true;
+}
+
+static char task_state(struct __test_metadata *_metadata, pid_t tid)
+{
+	char path[64], buf[128], *p;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/stat", tid);
+	f = fopen(path, "r");
+	ASSERT_NE(f, NULL);
+	ASSERT_NE(fgets(buf, sizeof(buf), f), NULL);
+	fclose(f);
+
+	/* pid (comm) state ... */
+	p = strrchr(buf, ')');
+	ASSERT_NE(p, NULL);
+	return p[2];
+}
+
+static void *waiter_fn(void *arg)
+{
+	struct waiter *w = arg;
+
+	__atomic_store_n(&w->tid, gettid(), __ATOMIC_RELEASE);
+
+	errno = 0;
+	switch (w->type) {
+	case WAIT_READ:
+		w->ret = read(w->fd, w->buf, w->len);
+		w->err = errno;
+		break;
+	case WAIT_WRITE:
+		w->ret = write(w->fd, w->buf, w->len);
+		w->err = errno;
+		break;
+	case WAIT_EPOLL:
+		w->ret = epoll_wait(w->fd, &w->ev, 1, -1);
+		w->err = errno;
+		break;
+	}
+	return NULL;
+}
+
+/* Start a waiter thread and return once it enters interruptible sleep. */
+static void waiter_start(struct __test_metadata *_metadata, struct waiter *w)
+{
+	pid_t tid;
+
+	/* Publish the tid in the worker without sleeping on a barrier. */
+	w->tid = 0;
+	ASSERT_EQ(pthread_create(&w->thread, NULL, waiter_fn, w), 0);
+	while (!(tid = __atomic_load_n(&w->tid, __ATOMIC_ACQUIRE)))
+		sched_yield();
+	while (task_state(_metadata, tid) != 'S')
+		sched_yield();
+}
+
+static void waiter_join(struct __test_metadata *_metadata, struct waiter *w)
+{
+	ASSERT_EQ(pthread_join(w->thread, NULL), 0);
+}
+
+/* Encode the absolute word index so that each page is distinct. */
+static unsigned char pattern_byte(size_t offset)
+{
+	uint32_t word = (offset / sizeof(uint32_t)) * 0x9e3779b1U;
+
+	return word >> (8 * (offset % sizeof(word)));
+}
+
+static void fill_pattern(unsigned char *buf, size_t len, size_t offset)
+{
+	size_t i;
+
+	for (i = 0; i < len; i++)
+		buf[i] = pattern_byte(offset + i);
+}
+
+static void write_all(struct __test_metadata *_metadata, int fd,
+		      const void *buf, size_t len)
+{
+	const unsigned char *p = buf;
+	size_t off = 0;
+
+	while (off < len) {
+		ssize_t n = write(fd, p + off, len - off);
+
+		ASSERT_GT(n, 0);
+		off += (size_t)n;
+	}
+}
+
+static void read_all(struct __test_metadata *_metadata, int fd,
+		     void *buf, size_t len)
+{
+	unsigned char *p = buf;
+	size_t off = 0;
+
+	while (off < len) {
+		ssize_t n = read(fd, p + off, len - off);
+
+		ASSERT_GT(n, 0);
+		off += (size_t)n;
+	}
+}
+
+FIXTURE(pipe)
+{
+	int rd;
+	int wr;
+	size_t page_size;
+};
+
+FIXTURE_SETUP(pipe)
+{
+	int fds[2];
+	long ps;
+
+	ps = sysconf(_SC_PAGESIZE);
+	ASSERT_GT(ps, 0);
+	self->page_size = (size_t)ps;
+
+	ASSERT_EQ(pipe2(fds, O_CLOEXEC), 0);
+	self->rd = fds[0];
+	self->wr = fds[1];
+}
+
+FIXTURE_TEARDOWN(pipe)
+{
+	if (self->rd >= 0)
+		EXPECT_EQ(close(self->rd), 0);
+	if (self->wr >= 0)
+		EXPECT_EQ(close(self->wr), 0);
+}
+
+FIXTURE(direct_pipe)
+{
+	int rd;
+	int wr;
+	size_t page_size;
+};
+
+FIXTURE_SETUP(direct_pipe)
+{
+	int fds[2];
+	long ps;
+
+	ps = sysconf(_SC_PAGESIZE);
+	ASSERT_GT(ps, 0);
+	self->page_size = (size_t)ps;
+
+	ASSERT_EQ(pipe2(fds, O_DIRECT | O_CLOEXEC), 0);
+	self->rd = fds[0];
+	self->wr = fds[1];
+}
+
+FIXTURE_TEARDOWN(direct_pipe)
+{
+	if (self->rd >= 0)
+		EXPECT_EQ(close(self->rd), 0);
+	if (self->wr >= 0)
+		EXPECT_EQ(close(self->wr), 0);
+}
+
+static void check_pipe_flags(struct __test_metadata *_metadata, int fd,
+			     int access_mode, int fd_flags, int status_flags)
+{
+	int flags;
+
+	flags = fcntl(fd, F_GETFD);
+	ASSERT_GE(flags, 0);
+	ASSERT_EQ(flags & FD_CLOEXEC, fd_flags);
+
+	flags = fcntl(fd, F_GETFL);
+	ASSERT_GE(flags, 0);
+	ASSERT_EQ(flags & O_ACCMODE, access_mode);
+	ASSERT_EQ(flags & (O_NONBLOCK | O_DIRECT), status_flags);
+}
+
+TEST(pipe2_flags)
+{
+	int fds[2];
+
+	ASSERT_EQ(pipe2(fds, ~0), -1);
+	ASSERT_EQ(errno, EINVAL);
+	ASSERT_EQ(pipe2(fds, O_CREAT), -1);
+	ASSERT_EQ(errno, EINVAL);
+
+	ASSERT_EQ(pipe2(fds, 0), 0);
+	check_pipe_flags(_metadata, fds[0], O_RDONLY, 0, 0);
+	check_pipe_flags(_metadata, fds[1], O_WRONLY, 0, 0);
+	EXPECT_EQ(close(fds[0]), 0);
+	EXPECT_EQ(close(fds[1]), 0);
+
+	/* Only the write end carries O_DIRECT. */
+	ASSERT_EQ(pipe2(fds, O_CLOEXEC | O_NONBLOCK | O_DIRECT), 0);
+	check_pipe_flags(_metadata, fds[0], O_RDONLY, FD_CLOEXEC, O_NONBLOCK);
+	check_pipe_flags(_metadata, fds[1], O_WRONLY, FD_CLOEXEC,
+			 O_NONBLOCK | O_DIRECT);
+	EXPECT_EQ(close(fds[0]), 0);
+	EXPECT_EQ(close(fds[1]), 0);
+}
+
+/*
+ * Reopening the write end via /proc/self/fd increments pipe->writers to 2.
+ * Closing the first write file decrements it to 1 without EOF or POLLHUP;
+ * closing the second drops it to 0 and delivers POLLHUP and EOF.
+ */
+TEST_F(pipe, eof_after_last_writer_reopen)
+{
+	struct pollfd pfd = { .fd = self->rd, .events = POLLIN };
+	int wr2;
+	char buf[8];
+
+	wr2 = reopen_pipe_end(self->wr, O_WRONLY);
+	ASSERT_GE(wr2, 0);
+
+	/* First close enters pipe_release() with one writer still open. */
+	ASSERT_EQ(close(self->wr), 0);
+	self->wr = -1;
+
+	ASSERT_EQ(set_nonblock(self->rd, true), 0);
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_EQ(poll(&pfd, 1, 0), 0);
+
+	ASSERT_EQ(write(wr2, "ok", 2), 2);
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 2);
+	ASSERT_EQ(memcmp(buf, "ok", 2), 0);
+
+	/* Closing the final writer drops pipe->writers to 0. */
+	ASSERT_EQ(close(wr2), 0);
+	ASSERT_EQ(poll(&pfd, 1, 0), 1);
+	ASSERT_EQ(pfd.revents, POLLHUP);
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 0);
+}
+
+/* A forked writer can wake a blocked reader with data and then EOF. */
+TEST_F_TIMEOUT(pipe, eof_after_last_writer_fork, WAKE_TIMEOUT)
+{
+	struct pollfd pfd = { .fd = self->rd, .events = POLLIN };
+	struct waiter w = { .type = WAIT_READ, .fd = self->rd };
+	int ctrl[2], status;
+	char buf[16], cmd;
+	pid_t pid;
+
+	ASSERT_EQ(pipe2(ctrl, O_CLOEXEC), 0);
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (pid == 0) {
+		close(self->rd);
+		close(ctrl[1]);
+		if (read(ctrl[0], &cmd, 1) != 1)
+			_exit(1);
+		if (write(self->wr, "data", 4) != 4)
+			_exit(2);
+		if (read(ctrl[0], &cmd, 1) != 1)
+			_exit(3);
+		close(self->wr);
+		close(ctrl[0]);
+		_exit(0);
+	}
+
+	close(ctrl[0]);
+	ASSERT_EQ(close(self->wr), 0);
+	self->wr = -1;
+
+	w.buf = buf;
+	w.len = sizeof(buf);
+	waiter_start(_metadata, &w);
+
+	/* No EOF while the child still holds the write end. */
+	ASSERT_EQ(poll(&pfd, 1, 0), 0);
+
+	ASSERT_EQ(write(ctrl[1], "w", 1), 1);
+	waiter_join(_metadata, &w);
+	ASSERT_EQ(w.ret, 4);
+	ASSERT_EQ(memcmp(buf, "data", 4), 0);
+
+	/* Block in read() again, then let the child close the final write fd. */
+	waiter_start(_metadata, &w);
+	ASSERT_EQ(write(ctrl[1], "c", 1), 1);
+	waiter_join(_metadata, &w);
+	ASSERT_EQ(w.ret, 0);
+
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status));
+	ASSERT_EQ(WEXITSTATUS(status), 0);
+	EXPECT_EQ(close(ctrl[1]), 0);
+}
+
+/* Close the last writer only after all readers block on an empty pipe. */
+TEST_F_TIMEOUT(pipe, blocked_readers_wake_eof, WAKE_TIMEOUT)
+{
+	struct waiter readers[4] = {};
+	char buf[4];
+	int i;
+
+	for (i = 0; i < 4; i++) {
+		readers[i].type = WAIT_READ;
+		readers[i].fd = self->rd;
+		readers[i].buf = &buf[i];
+		readers[i].len = 1;
+		waiter_start(_metadata, &readers[i]);
+	}
+
+	ASSERT_EQ(close(self->wr), 0);
+	self->wr = -1;
+	for (i = 0; i < 4; i++) {
+		waiter_join(_metadata, &readers[i]);
+		ASSERT_EQ(readers[i].ret, 0);
+	}
+}
+
+/* Buffered bytes drain before EOF, and POLLIN|POLLHUP transitions to POLLHUP. */
+TEST_F(pipe, drain_before_eof)
+{
+	struct pollfd pfd = { .fd = self->rd, .events = POLLIN };
+	char buf[16];
+
+	ASSERT_EQ(write(self->wr, "hello", 5), 5);
+	ASSERT_EQ(poll(&pfd, 1, 0), 1);
+	ASSERT_EQ(pfd.revents, POLLIN);
+
+	ASSERT_EQ(close(self->wr), 0);
+	self->wr = -1;
+
+	ASSERT_EQ(poll(&pfd, 1, 0), 1);
+	ASSERT_EQ(pfd.revents, POLLIN | POLLHUP);
+
+	ASSERT_EQ(read(self->rd, buf, 2), 2);
+	ASSERT_EQ(memcmp(buf, "he", 2), 0);
+	ASSERT_EQ(poll(&pfd, 1, 0), 1);
+	ASSERT_EQ(pfd.revents, POLLIN | POLLHUP);
+
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 3);
+	ASSERT_EQ(memcmp(buf, "llo", 3), 0);
+	ASSERT_EQ(poll(&pfd, 1, 0), 1);
+	ASSERT_EQ(pfd.revents, POLLHUP);
+
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 0);
+}
+
+/* EPIPE, SIGPIPE, and POLLERR occur only after the last reader file closes. */
+TEST_F_TIMEOUT(pipe, epipe_after_last_reader_close, WAKE_TIMEOUT)
+{
+	struct pollfd pfd = { .fd = self->wr, .events = POLLOUT };
+	struct timespec ts = { .tv_sec = 0, .tv_nsec = 0 };
+	sigset_t mask, oldmask;
+	char c = 'x';
+	int rd2;
+
+	sigemptyset(&mask);
+	sigaddset(&mask, SIGPIPE);
+	ASSERT_EQ(pthread_sigmask(SIG_BLOCK, &mask, &oldmask), 0);
+
+	rd2 = reopen_pipe_end(self->rd, O_RDONLY);
+	ASSERT_GE(rd2, 0);
+
+	/* First close enters pipe_release() with one reader still open. */
+	ASSERT_EQ(close(self->rd), 0);
+	self->rd = -1;
+	ASSERT_EQ(poll(&pfd, 1, 0), 1);
+	ASSERT_EQ(pfd.revents, POLLOUT);
+	ASSERT_EQ(write(self->wr, &c, 1), 1);
+	ASSERT_EQ(sigtimedwait(&mask, NULL, &ts), -1);
+	ASSERT_EQ(errno, EAGAIN);
+
+	/* Closing the final reader drops pipe->readers to 0. */
+	ASSERT_EQ(close(rd2), 0);
+	ASSERT_EQ(poll(&pfd, 1, 0), 1);
+	ASSERT_NE(pfd.revents & POLLERR, 0);
+
+	ASSERT_EQ(write(self->wr, &c, 1), -1);
+	ASSERT_EQ(errno, EPIPE);
+	ASSERT_EQ(sigtimedwait(&mask, NULL, &ts), SIGPIPE);
+
+	ASSERT_EQ(pthread_sigmask(SIG_SETMASK, &oldmask, NULL), 0);
+}
+
+/* Writers blocked on a full pipe wake with EPIPE when the last reader closes. */
+TEST_F_TIMEOUT(pipe, blocked_writer_wakes_epipe, WAKE_TIMEOUT)
+{
+	struct waiter writers[4] = {};
+	sigset_t mask, oldmask;
+	unsigned char *page;
+	char c = 'z';
+	int cap, i;
+
+	sigemptyset(&mask);
+	sigaddset(&mask, SIGPIPE);
+	ASSERT_EQ(pthread_sigmask(SIG_BLOCK, &mask, &oldmask), 0);
+
+	cap = fcntl(self->wr, F_SETPIPE_SZ, self->page_size);
+	ASSERT_EQ((size_t)cap, self->page_size);
+
+	page = calloc(1, self->page_size);
+	ASSERT_NE(page, NULL);
+	write_all(_metadata, self->wr, page, self->page_size);
+	free(page);
+
+	for (i = 0; i < 4; i++) {
+		writers[i].type = WAIT_WRITE;
+		writers[i].fd = self->wr;
+		writers[i].buf = &c;
+		writers[i].len = 1;
+		waiter_start(_metadata, &writers[i]);
+	}
+
+	ASSERT_EQ(close(self->rd), 0);
+	self->rd = -1;
+
+	for (i = 0; i < 4; i++) {
+		waiter_join(_metadata, &writers[i]);
+		ASSERT_EQ(writers[i].ret, -1);
+		ASSERT_EQ(writers[i].err, EPIPE);
+	}
+
+	ASSERT_EQ(pthread_sigmask(SIG_SETMASK, &oldmask, NULL), 0);
+}
+
+/*
+ * RWF_NOWAIT and O_NONBLOCK return EAGAIN on empty/full pipes, disallow
+ * partial writes for <= PIPE_BUF, allow short writes for > PIPE_BUF, and
+ * keep FIONREAD accurate.
+ */
+TEST_F_TIMEOUT(pipe, nonblock_and_rwf_nowait, WAKE_TIMEOUT)
+{
+	struct pollfd pfd_wr = { .fd = self->wr, .events = POLLOUT };
+	size_t ps = self->page_size;
+	size_t cap = 2 * ps;
+	unsigned char *buf;
+	int queued = -1;
+	char c = 'a';
+
+	if (!set_pipe_size(_metadata, self->wr, cap))
+		return;
+
+	/* Blocking fd with RWF_NOWAIT fails immediately on empty read. */
+	ASSERT_EQ(read_nowait(self->rd, &c, 1), -1);
+	ASSERT_EQ(errno, EAGAIN);
+
+	buf = malloc(cap);
+	ASSERT_NE(buf, NULL);
+	fill_pattern(buf, cap, 0x33);
+
+	/* Leave 10 bytes free in the second page; <= PIPE_BUF must not partial-write. */
+	ASSERT_EQ(set_nonblock(self->wr, true), 0);
+	ASSERT_EQ(write(self->wr, buf, cap - 10), (ssize_t)(cap - 10));
+	ASSERT_EQ(write(self->wr, buf, 20), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_EQ(write(self->wr, buf, PIPE_BUF), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_EQ(ioctl(self->rd, FIONREAD, &queued), 0);
+	ASSERT_EQ((size_t)queued, cap - 10);
+
+	/* Fill the remaining 10 bytes (merges into the last page). */
+	ASSERT_EQ(write(self->wr, buf + cap - 10, 10), 10);
+	ASSERT_EQ(ioctl(self->rd, FIONREAD, &queued), 0);
+	ASSERT_EQ((size_t)queued, cap);
+
+	/* O_NONBLOCK would mask a missing IOCB_NOWAIT check. */
+	ASSERT_EQ(set_nonblock(self->wr, false), 0);
+	ASSERT_EQ(write_nowait(self->wr, &c, 1), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_EQ(set_nonblock(self->wr, true), 0);
+	ASSERT_EQ(write(self->wr, &c, 1), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_EQ(poll(&pfd_wr, 1, 0), 0);
+
+	/* Freeing one full slot restores POLLOUT and allows a short write (> PIPE_BUF). */
+	read_all(_metadata, self->rd, buf, ps);
+	ASSERT_EQ(poll(&pfd_wr, 1, 0), 1);
+	ASSERT_EQ(pfd_wr.revents, POLLOUT);
+	ASSERT_EQ(write(self->wr, buf, cap), (ssize_t)ps);
+
+	/* Repeat the short write with RWF_NOWAIT on blocking fds. */
+	ASSERT_EQ(set_nonblock(self->wr, false), 0);
+	ASSERT_EQ(read_nowait(self->rd, buf, ps), (ssize_t)ps);
+	ASSERT_EQ(write_nowait(self->wr, buf, cap), (ssize_t)ps);
+	ASSERT_EQ(ioctl(self->rd, FIONREAD, &queued), 0);
+	ASSERT_EQ((size_t)queued, cap);
+
+	free(buf);
+}
+
+/* F_SETPIPE_SZ rounds to power-of-two pages, validates args, and enforces EBUSY. */
+TEST_F(pipe, resize_round_and_ebusy)
+{
+	unsigned char *src, *dst;
+	size_t ps = self->page_size;
+	int devnull, sz;
+
+	sz = fcntl(self->rd, F_GETPIPE_SZ);
+	ASSERT_GE(sz, (int)ps);
+	ASSERT_EQ((size_t)sz & ((size_t)sz - 1), 0U);
+
+	/* Non-pipe descriptors must fail with EBADF. */
+	devnull = open("/dev/null", O_RDONLY | O_CLOEXEC);
+	ASSERT_GE(devnull, 0);
+	ASSERT_EQ(fcntl(devnull, F_GETPIPE_SZ), -1);
+	ASSERT_EQ(errno, EBADF);
+	ASSERT_EQ(fcntl(devnull, F_SETPIPE_SZ, ps), -1);
+	ASSERT_EQ(errno, EBADF);
+	EXPECT_EQ(close(devnull), 0);
+
+	/* Sizes above 2^31 are rejected by round_pipe_size() with EINVAL. */
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, (1U << 31) + 1), -1);
+	ASSERT_EQ(errno, EINVAL);
+
+	/* Distinguish power-of-two rounding from rounding up to whole pages. */
+	if (sz >= (int)(4 * ps)) {
+		ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, 2 * ps + 1),
+			  (int)(4 * ps));
+		ASSERT_EQ(fcntl(self->rd, F_GETPIPE_SZ), (int)(4 * ps));
+	}
+
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, 1), (int)ps);
+	ASSERT_EQ(fcntl(self->rd, F_GETPIPE_SZ), (int)ps);
+
+	sz = fcntl(self->wr, F_SETPIPE_SZ, ps + 1);
+	if (sz < 0 && errno == EPERM)
+		SKIP(return, "Cannot grow pipe to two pages");
+	ASSERT_EQ(sz, (int)(2 * ps));
+	ASSERT_EQ(fcntl(self->rd, F_GETPIPE_SZ), (int)(2 * ps));
+
+	src = malloc(2 * ps);
+	dst = malloc(2 * ps);
+	ASSERT_NE(src, NULL);
+	ASSERT_NE(dst, NULL);
+	fill_pattern(src, 2 * ps, 0);
+	write_all(_metadata, self->wr, src, 2 * ps);
+
+	/* Shrinking below the 2 occupied slots fails with EBUSY and preserves data. */
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, ps), -1);
+	ASSERT_EQ(errno, EBUSY);
+	ASSERT_EQ(fcntl(self->rd, F_GETPIPE_SZ), (int)(2 * ps));
+
+	/* Once only one slot is occupied, the same shrink must succeed. */
+	read_all(_metadata, self->rd, dst, ps);
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, ps), (int)ps);
+	ASSERT_EQ(fcntl(self->rd, F_GETPIPE_SZ), (int)ps);
+	read_all(_metadata, self->rd, dst + ps, ps);
+	ASSERT_EQ(memcmp(src, dst, 2 * ps), 0);
+
+	free(src);
+	free(dst);
+}
+
+/* pipe_resize_ring() preserves queued data across wrapped ring states (grow & shrink). */
+TEST_F(pipe, resize_wrapped_ring)
+{
+	size_t ps = self->page_size;
+	unsigned char *p[5], *tmp;
+	int i;
+
+	if (!set_pipe_size(_metadata, self->wr, 4 * ps))
+		return;
+
+	for (i = 0; i < 5; i++) {
+		p[i] = malloc(ps);
+		ASSERT_NE(p[i], NULL);
+		fill_pattern(p[i], ps, i * ps);
+	}
+	tmp = malloc(ps);
+	ASSERT_NE(tmp, NULL);
+
+	/*
+	 * Case 1: wrapped ring with h > 0 (ring_size = 4, tail = 2, head = 5 ->
+	 * t = 2, h = 1, occupancy = 3), then grow to 8 slots.
+	 */
+	write_all(_metadata, self->wr, p[0], ps);
+	write_all(_metadata, self->wr, p[1], ps);
+	write_all(_metadata, self->wr, p[2], ps);
+	read_all(_metadata, self->rd, tmp, ps);
+	ASSERT_EQ(memcmp(tmp, p[0], ps), 0);
+	read_all(_metadata, self->rd, tmp, ps);
+	ASSERT_EQ(memcmp(tmp, p[1], ps), 0);
+	write_all(_metadata, self->wr, p[3], ps);
+	write_all(_metadata, self->wr, p[4], ps);
+
+	if (!set_pipe_size(_metadata, self->wr, 8 * ps))
+		goto out;
+	for (i = 2; i <= 4; i++) {
+		read_all(_metadata, self->rd, tmp, ps);
+		ASSERT_EQ(memcmp(tmp, p[i], ps), 0);
+	}
+
+	/*
+	 * Case 2: wrapped ring with h == 0 (ring_size = 4, tail = 2, head = 4 ->
+	 * t = 2, h = 0, occupancy = 2), then shrink to 2 slots.
+	 */
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, 4 * ps), (int)(4 * ps));
+	write_all(_metadata, self->wr, p[0], ps);
+	write_all(_metadata, self->wr, p[1], ps);
+	read_all(_metadata, self->rd, tmp, ps);
+	read_all(_metadata, self->rd, tmp, ps);
+	write_all(_metadata, self->wr, p[2], ps);
+	write_all(_metadata, self->wr, p[3], ps);
+
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, 2 * ps), (int)(2 * ps));
+	read_all(_metadata, self->rd, tmp, ps);
+	ASSERT_EQ(memcmp(tmp, p[2], ps), 0);
+	read_all(_metadata, self->rd, tmp, ps);
+	ASSERT_EQ(memcmp(tmp, p[3], ps), 0);
+
+	/* Fill both slots with the oldest buffer in slot 1, then consume one byte. */
+	write_all(_metadata, self->wr, p[0], ps);
+	write_all(_metadata, self->wr, p[1], ps);
+	read_all(_metadata, self->rd, tmp, ps);
+	ASSERT_EQ(memcmp(tmp, p[0], ps), 0);
+	write_all(_metadata, self->wr, p[2], ps);
+	read_all(_metadata, self->rd, tmp, 1);
+	ASSERT_EQ(tmp[0], p[1][0]);
+
+	/* Case 3: grow a full ring (h == t == 1) with a nonzero buffer offset. */
+	if (!set_pipe_size(_metadata, self->wr, 4 * ps))
+		goto out;
+	read_all(_metadata, self->rd, tmp, ps - 1);
+	ASSERT_EQ(memcmp(tmp, p[1] + 1, ps - 1), 0);
+	read_all(_metadata, self->rd, tmp, ps);
+	ASSERT_EQ(memcmp(tmp, p[2], ps), 0);
+
+	/* Case 4: advance the empty ring from slot 2 to 3, then shrink across wrap. */
+	write_all(_metadata, self->wr, p[0], ps);
+	read_all(_metadata, self->rd, tmp, ps);
+	write_all(_metadata, self->wr, p[3], ps);
+	write_all(_metadata, self->wr, p[4], ps);
+
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, 2 * ps), (int)(2 * ps));
+	read_all(_metadata, self->rd, tmp, ps);
+	ASSERT_EQ(memcmp(tmp, p[3], ps), 0);
+	read_all(_metadata, self->rd, tmp, ps);
+	ASSERT_EQ(memcmp(tmp, p[4], ps), 0);
+
+out:
+	for (i = 0; i < 5; i++)
+		free(p[i]);
+	free(tmp);
+}
+
+/* Growing a full pipe via F_SETPIPE_SZ wakes blocked writers. */
+TEST_F_TIMEOUT(pipe, resize_wakes_blocked_writer, WAKE_TIMEOUT)
+{
+	struct waiter writers[3] = {};
+	size_t ps = self->page_size;
+	unsigned char *src, *dst;
+	unsigned int seen = 0;
+	int cap, n, i, j;
+
+	cap = fcntl(self->wr, F_GETPIPE_SZ);
+	ASSERT_GE(cap, (int)ps);
+	n = cap >= (int)(4 * ps) ? 3 : 1;
+	src = malloc((n + 1) * ps);
+	dst = malloc(ps);
+	ASSERT_NE(src, NULL);
+	ASSERT_NE(dst, NULL);
+	fill_pattern(src, (n + 1) * ps, 0);
+
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, ps), (int)ps);
+	write_all(_metadata, self->wr, src, ps);
+
+	for (i = 0; i < n; i++) {
+		writers[i].type = WAIT_WRITE;
+		writers[i].fd = self->wr;
+		writers[i].buf = src + (i + 1) * ps;
+		writers[i].len = ps;
+		waiter_start(_metadata, &writers[i]);
+	}
+
+	if (!set_pipe_size(_metadata, self->wr, (n + 1) * ps)) {
+		for (i = 0; i < n; i++)
+			read_all(_metadata, self->rd, dst, ps);
+		for (i = 0; i < n; i++)
+			waiter_join(_metadata, &writers[i]);
+		goto out;
+	}
+
+	for (i = 0; i < n; i++) {
+		waiter_join(_metadata, &writers[i]);
+		ASSERT_EQ(writers[i].ret, (ssize_t)ps);
+	}
+
+	read_all(_metadata, self->rd, dst, ps);
+	ASSERT_EQ(memcmp(dst, src, ps), 0);
+	for (i = 0; i < n; i++) {
+		read_all(_metadata, self->rd, dst, ps);
+		for (j = 0; j < n; j++) {
+			if (!memcmp(dst, src + (j + 1) * ps, ps))
+				break;
+		}
+		ASSERT_LT(j, n);
+		ASSERT_EQ(seen & (1U << j), 0U);
+		seen |= 1U << j;
+	}
+
+out:
+	free(src);
+	free(dst);
+}
+
+/*
+ * Legacy EPOLLET contract (pseudo_edgetrigger): writing to a non-empty pipe
+ * still wakes a reader sleeping in epoll_wait(EPOLLET).
+ */
+TEST_F_TIMEOUT(pipe, epoll_et_per_write_wakeup, WAKE_TIMEOUT)
+{
+	struct epoll_event ev = { .events = EPOLLIN | EPOLLET };
+	struct waiter w = { .type = WAIT_EPOLL };
+	char buf[4];
+
+	w.fd = epoll_create1(EPOLL_CLOEXEC);
+	ASSERT_GE(w.fd, 0);
+	ASSERT_EQ(epoll_ctl(w.fd, EPOLL_CTL_ADD, self->rd, &ev), 0);
+
+	ASSERT_EQ(write(self->wr, "a", 1), 1);
+	ASSERT_EQ(epoll_wait(w.fd, &ev, 1, 0), 1);
+	ASSERT_EQ(ev.events, (uint32_t)EPOLLIN);
+
+	/* Leave "a" unread, sleep in EPOLLET, then write "b". */
+	waiter_start(_metadata, &w);
+	ASSERT_EQ(write(self->wr, "b", 1), 1);
+
+	waiter_join(_metadata, &w);
+	ASSERT_EQ(w.ret, 1);
+	ASSERT_EQ(w.ev.events, (uint32_t)EPOLLIN);
+
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 2);
+	ASSERT_EQ(memcmp(buf, "ab", 2), 0);
+	EXPECT_EQ(close(w.fd), 0);
+}
+
+/*
+ * O_DIRECT preserves packet boundaries, discards unread tail on short reads,
+ * splits writes > PAGE_SIZE, and accounts ring occupancy by slots.
+ */
+TEST_F(direct_pipe, packet_mode)
+{
+	unsigned char *big_in, *big_out;
+	size_t ps = self->page_size;
+	char buf[32];
+
+	/* Even one-byte packets need separate slots. */
+	if (!set_pipe_size(_metadata, self->wr, 2 * ps))
+		return;
+	ASSERT_EQ(set_nonblock(self->rd, true), 0);
+	ASSERT_EQ(set_nonblock(self->wr, true), 0);
+
+	/* Distinct writes must not merge. */
+	ASSERT_EQ(write(self->wr, "abc", 3), 3);
+	ASSERT_EQ(write(self->wr, "defgh", 5), 5);
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 3);
+	ASSERT_EQ(memcmp(buf, "abc", 3), 0);
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 5);
+	ASSERT_EQ(memcmp(buf, "defgh", 5), 0);
+
+	/* A short read discards the remainder of the current packet. */
+	ASSERT_EQ(write(self->wr, "0123456789", 10), 10);
+	ASSERT_EQ(write(self->wr, "xy", 2), 2);
+	/* A zero-length read must leave the packet intact. */
+	ASSERT_EQ(read(self->rd, buf, 0), 0);
+	ASSERT_EQ(read(self->rd, buf, 4), 4);
+	ASSERT_EQ(memcmp(buf, "0123", 4), 0);
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 2);
+	ASSERT_EQ(memcmp(buf, "xy", 2), 0);
+
+	/* Zero-length write does not queue an empty packet. */
+	ASSERT_EQ(write(self->wr, "z", 0), 0);
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), -1);
+	ASSERT_EQ(errno, EAGAIN);
+
+	/* A write larger than PAGE_SIZE splits into PAGE_SIZE packets. */
+	big_in = malloc(ps + 17);
+	big_out = malloc(ps + 17);
+	ASSERT_NE(big_in, NULL);
+	ASSERT_NE(big_out, NULL);
+	fill_pattern(big_in, ps + 17, 0);
+
+	ASSERT_EQ(write(self->wr, big_in, ps + 17), (ssize_t)(ps + 17));
+	ASSERT_EQ(read(self->rd, big_out, ps + 17), (ssize_t)ps);
+	ASSERT_EQ(memcmp(big_out, big_in, ps), 0);
+	ASSERT_EQ(read(self->rd, big_out, ps + 17), 17);
+	ASSERT_EQ(memcmp(big_out, big_in + ps, 17), 0);
+
+	/* Two 1-byte packets occupy 2 slots; shrink to 1 slot fails with EBUSY. */
+	ASSERT_EQ(write(self->wr, "a", 1), 1);
+	ASSERT_EQ(write(self->wr, "b", 1), 1);
+	ASSERT_EQ(write(self->wr, "c", 1), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, ps), -1);
+	ASSERT_EQ(errno, EBUSY);
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 1);
+	ASSERT_EQ(buf[0], 'a');
+	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, ps), (int)ps);
+	ASSERT_EQ(read(self->rd, buf, sizeof(buf)), 1);
+	ASSERT_EQ(buf[0], 'b');
+
+	free(big_in);
+	free(big_out);
+}
+
+TEST_HARNESS_MAIN
-- 
2.43.0

