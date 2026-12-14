Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217500;
	b=CDdOM5zPIxOmZ7ndRsONUu+TE66jTBKSHnrqIxXdPaFfnk9b5ncmadwafO12Feq4d1sY
	 hoEHpk/T//KbtmkToxqCICeHF/ITMJbVCmni1Lc3VFu/h9MUX4IHuHKi4lD8UqJaqKrpD
	 4ITgb0rsvdzVqsfjc8WI3X9ECXH/2nnSR+ZZuYiaXL2BSP8pfa8mYWKVJxZhthnSsO67q
	 w38XdmFAjAsTTkAX4Vp88nCMh310qv1AAX22BDDH09kjExlCmcfSWoyEqGDkuuwkPENVU
	 2Cz8/HKwE+jpq1cZxyft5jMuI6yxC0rELZZSRPymcVpg29Wy8I6bnqyESwSVhbn7T+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=O/ddfc0P32atjTMFLobnUqgHqXx9l5erdVH7ln2K8rk=;
	b=14YCzwmRR1xY0MepnUtLfbeiDwVVPe3eKLlLE9zg6jAEr+rtDGTwswpN/HzG/VjpSI8I
	 qew3e3QbtoflI4N7gRaI7vj+hbv8fV76U/pXUxQ2SG602Vs6UxtdIByy80FLqR2Cd3FpT
	 qftpTEOWz5s6oQ4FL/bLBnQmM9xv4MMV/xPWsux/wMWLCpw8PLpugQ1COiE2icAdYkIzZ
	 tQ7hE00lKHWZZwdDdmbp6IgZ+3pENPbkhOYInX3RAGbnmgLhmWQJPs+1fpwPxvYattpqk
	 FDc2pX8ioEmjDF9ldwMuI+dat3w+9fNj6lsgrnHziA8PIDqogy0cljhEvM2dlcUwgDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WfNoBQnp;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A243606A688
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 03:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A243606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WfNoBQnp
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8642a91b400so4760854a34.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 19:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217499; x=1797822299; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/ddfc0P32atjTMFLobnUqgHqXx9l5erdVH7ln2K8rk=;
        b=WfNoBQnphOHQrSVZBTskoMtYXca59pI7qP/p1zog4+eUFf2xM+/DjzkMjJKhloR3vy
         5FsN96jfQFL/mPStGeEVql+Gu7QLW4N+ApgjoSkz9E3PkTP5GkfL4/XagYp11axMtVj2
         0lhGaUmK5xEHR2kVKErOJLSdLwm4ULb9R0k69AvNB2YbgcncTPacb3QxDpueTuw89i+6
         m8dJvgMj3LUwmpzATq8Y5Z4QhOP2t8ZuFMI7nTgNJHKKPqxpqgoCAq1bgACPNEsb83tx
         IlzYDRO+t8i9yIK5o6/6s0LnXiDGpSuWldbgnpdosYkIkEhqCBY5mZt1RSJQlk0hGlB8
         7vvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217499; x=1797822299;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/ddfc0P32atjTMFLobnUqgHqXx9l5erdVH7ln2K8rk=;
        b=bf4ymcZK6xValDQQKXvb/u1Pd3pBqTqpv0J6yNZSaTcM1rYs9MQbFv3RrRtTdlMDWE
         KsmfEPreTHTBukEkV7tgyTGQIE5SVlOgvGbaSIgXFO2wSkGNJRVsXP9OsrAQ86HkzsBT
         v6htTtAFDALGT73/QgEmOKRugBHIJd3ZdM5J34Bw5W+6obHCNosiUw7yGo5HOqAx3sPf
         I362ATW2+VQq7IMTnVbcO1R3B1LjlY7vU8e3g6LSthLs4jsvno19075Km9j9RzgBmWAY
         VDle0RR26VHQ/i1HVO5+JH1UUq7xUGwGslGJ4pg77c0vy23qFpyuYS3kQtFYTMvtSvo8
         ac4g==
X-Forwarded-Encrypted: i=1; AL+hErEuUjGwzJiRdymiczSKLIjmqxn2kXtkm8WisqCY2fNjjAUN52Vja5IpnBtcO1/aW3ye/8X91jpbW62SsDM/@vger.kernel.org
X-Gm-Message-State: APuU4Z+wR0fOcbEXPSl8G1odiAlsRLKX1nx175YcbBP02jPtezpiC6iQ
	jU6mTTosVAbURLSdjsDFPw3jQ3WzFctpOdNiE5KVwR+QK0ukzLktGBok5RXyiYDTSFGr/FK1rGW
	RxHCYCyl0a5tlz/lMYyhcSAdV4Q==
X-Received: from iofi19-n2.prod.google.com ([2002:a05:6602:7053:20b0:9e9:e318:2af9])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:308c:b0:71a:df61:2f8 with SMTP id 006d021491bc7-71c5fc6444fmr5503794eaf.85.1797217498925;
 Sun, 13 Dec 2026 19:04:58 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:48 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-8-souravpanda@google.com>
Subject: [PATCH 7/7] selftests/dax: add devdax_discard tests
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a kselftest for hole punching on device-dax.  It needs a device
whose provider supports discard.

The test overwrites and discards data at the start of the device, so it
only runs when the device is named with DAXDEV=/dev/daxX.Y.  Without
DAXDEV it skips, as it does when the device cannot discard.

The test checks that bad arguments are rejected (unaligned or
out-of-range offsets and lengths, and modes other than PUNCH_HOLE |
KEEP_SIZE), that mmap() refuses an offset that is not aligned to the
device, that fallocate() and madvise(MADV_REMOVE) zero exactly the
requested range and leave its neighbours alone, and that data survives
close() and munmap().

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 tools/testing/selftests/dax/.gitignore       |   2 +
 tools/testing/selftests/dax/Makefile         |   3 +-
 tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
 3 files changed, 263 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/dax/.gitignore
 create mode 100644 tools/testing/selftests/dax/devdax_discard.c

diff --git a/tools/testing/selftests/dax/.gitignore b/tools/testing/selftests/dax/.gitignore
new file mode 100644
index 0000000000000..33e329fbff967
--- /dev/null
+++ b/tools/testing/selftests/dax/.gitignore
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+devdax_discard
diff --git a/tools/testing/selftests/dax/Makefile b/tools/testing/selftests/dax/Makefile
index 25a4f3d73a5ba..e218839319319 100644
--- a/tools/testing/selftests/dax/Makefile
+++ b/tools/testing/selftests/dax/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
-all:
+CFLAGS += -Wall -O2 $(KHDR_INCLUDES)
 
 TEST_PROGS := dax-kmem-hotplug.sh
+TEST_GEN_PROGS := devdax_discard
 
 include ../lib.mk
diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testing/selftests/dax/devdax_discard.c
new file mode 100644
index 0000000000000..42ce10663bb76
--- /dev/null
+++ b/tools/testing/selftests/dax/devdax_discard.c
@@ -0,0 +1,259 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Selftests for device-dax fallocate() discard (drivers/dax/device.c).
+ *
+ * Requires a discard-capable device-dax instance (for example, a virtio-pmem
+ * backed device-dax instance with VIRTIO_PMEM_F_DISCARD negotiated).
+ *
+ * The tests overwrite and discard data at the start of the device, so they
+ * only run when the device is named explicitly with DAXDEV=/dev/daxX.Y.  They
+ * skip when DAXDEV is unset, when the device cannot be opened, or when it
+ * reports discard_granularity == 0.
+ *
+ * Semantics under test:
+ *   fallocate(fd, PUNCH_HOLE|KEEP_SIZE, off, len)  discard
+ *   madvise(MADV_REMOVE)                           discard through a mapping
+ *   close() / munmap()                             preserves data (PMEM)
+ */
+#define _GNU_SOURCE
+#define _FILE_OFFSET_BITS 64
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/falloc.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <sys/sysmacros.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+#define DISCARD		(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE)
+
+static const char *daxdev(void)
+{
+	const char *p = getenv("DAXDEV");
+
+	return p && *p ? p : NULL;
+}
+
+static int sysfs_read(int fd, const char *attr, char *buf, size_t len)
+{
+	struct stat st;
+	char path[256];
+	ssize_t n;
+	int sfd;
+
+	if (fstat(fd, &st) || !S_ISCHR(st.st_mode))
+		return -1;
+	snprintf(path, sizeof(path), "/sys/dev/char/%u:%u/%s",
+		 major(st.st_rdev), minor(st.st_rdev), attr);
+	sfd = open(path, O_RDONLY);
+	if (sfd < 0)
+		return -1;
+	n = read(sfd, buf, len - 1);
+	close(sfd);
+	if (n < 0)
+		return -1;
+	buf[n] = '\0';
+	return 0;
+}
+
+static long long sysfs_num(int fd, const char *attr)
+{
+	char buf[64];
+
+	if (sysfs_read(fd, attr, buf, sizeof(buf)))
+		return -1;
+	return strtoll(buf, NULL, 0);
+}
+
+static int open_dev(void)
+{
+	return open(daxdev(), O_RDWR | O_CLOEXEC);
+}
+
+static int all_bytes(const unsigned char *p, size_t len, unsigned char v)
+{
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+	size_t i;
+
+	for (i = 0; i < len; i += page)
+		if (p[i] != v || p[i + page - 1] != v)
+			return 0;
+	return 1;
+}
+
+FIXTURE(dax)
+{
+	int fd;
+	uint64_t size;		/* device size */
+	size_t align;		/* device mapping alignment */
+	size_t granularity;	/* provider discard granularity */
+	size_t region;		/* test window: >= align and >= 4 * granularity */
+};
+
+FIXTURE_SETUP(dax)
+{
+	long long gran, sz, al;
+	uint64_t region;
+
+	if (!daxdev())
+		SKIP(return, "set DAXDEV=/dev/daxX.Y to opt in (overwrites device data)");
+	self->fd = open_dev();
+	if (self->fd < 0)
+		SKIP(return, "cannot open %s: %s", daxdev(), strerror(errno));
+	gran = sysfs_num(self->fd, "discard_granularity");
+	if (gran <= 0)
+		SKIP(return, "%s: discard_granularity <= 0", daxdev());
+	sz = sysfs_num(self->fd, "size");
+	al = sysfs_num(self->fd, "align");
+	ASSERT_GT(sz, 0LL);
+	ASSERT_GT(al, 0LL);
+	self->size = (uint64_t)sz;
+	if ((uint64_t)gran > self->size / 4 || (uint64_t)al > self->size)
+		SKIP(return, "%s: device too small for the test", daxdev());
+	region = 4 * (uint64_t)gran;
+	if (region < (uint64_t)al)
+		region = al;
+	region = (region + al - 1) / al * al;
+	if (region > self->size || (size_t)region != region)
+		SKIP(return, "%s: device too small for the test", daxdev());
+	self->granularity = (size_t)gran;
+	self->align = (size_t)al;
+	self->region = (size_t)region;
+}
+
+FIXTURE_TEARDOWN(dax)
+{
+	if (self->fd >= 0) {
+		close(self->fd);
+		self->fd = -1;
+	}
+}
+
+TEST_F(dax, invalid_arguments)
+{
+	size_t g = self->granularity;
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+
+	EXPECT_EQ(fallocate(self->fd, 0, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+	if (g > page) {
+		EXPECT_EQ(fallocate(self->fd, DISCARD, page, g), -1);
+		EXPECT_EQ(errno, EINVAL);
+		EXPECT_EQ(fallocate(self->fd, DISCARD, 0, g + page), -1);
+		EXPECT_EQ(errno, EINVAL);
+	}
+	EXPECT_EQ(fallocate(self->fd, DISCARD, self->size, g), -1);
+	EXPECT_EQ(errno, EINVAL);
+	EXPECT_EQ(fallocate(self->fd, DISCARD, self->size - g, 2 * g), -1);
+	EXPECT_EQ(errno, EINVAL);
+	EXPECT_EQ(fallocate(self->fd, FALLOC_FL_ZERO_RANGE, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+	EXPECT_EQ(fallocate(self->fd, FALLOC_FL_PUNCH_HOLE, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+}
+
+TEST_F(dax, mmap_rejects_unaligned_offset)
+{
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+	void *res, *hint, *p;
+
+	if (self->align <= page || self->size < self->align + self->granularity)
+		SKIP(return, "device align/size too small for unaligned offset test");
+
+	/* Obtain an align-aligned VA hint without relying on kernel placement. */
+	res = mmap(NULL, 2 * self->align, PROT_NONE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(res, MAP_FAILED);
+	hint = (void *)(((uintptr_t)res + self->align - 1) &
+			~(self->align - 1));
+	ASSERT_EQ(munmap(res, 2 * self->align), 0);
+
+	/* Page-aligned but sub-align offset must fail even with aligned VA. */
+	p = mmap(hint, self->align, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, page);
+	EXPECT_EQ(p, MAP_FAILED);
+	EXPECT_EQ(errno, EINVAL);
+	if (p != MAP_FAILED)
+		munmap(p, self->align);
+
+	/*
+	 * On align > granularity (e.g. 1 GiB align with 2 MiB discard),
+	 * a granularity-aligned offset is still unaligned for the device's
+	 * compound folio size and must fail.
+	 */
+	if (self->align > self->granularity) {
+		p = mmap(hint, self->align, PROT_READ | PROT_WRITE, MAP_SHARED,
+			 self->fd, self->granularity);
+		EXPECT_EQ(p, MAP_FAILED);
+		EXPECT_EQ(errno, EINVAL);
+		if (p != MAP_FAILED)
+			munmap(p, self->align);
+	}
+}
+
+TEST_F(dax, discard_reads_zero)
+{
+	size_t g = self->granularity;
+	unsigned char *p;
+
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, 0);
+	ASSERT_NE(p, MAP_FAILED);
+
+	memset(p, 0xa5, 3 * g);
+	ASSERT_TRUE(all_bytes(p, 3 * g, 0xa5));
+
+	/* explicit discard of the first granularity unit */
+	ASSERT_EQ(fallocate(self->fd, DISCARD, 0, g), 0);
+	EXPECT_TRUE(all_bytes(p, g, 0));
+	EXPECT_TRUE(all_bytes(p + g, 2 * g, 0xa5));
+
+	/* madvise(MADV_REMOVE) of the second unit goes through the same path */
+	ASSERT_EQ(madvise(p + g, g, MADV_REMOVE), 0);
+	EXPECT_TRUE(all_bytes(p + g, g, 0));
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0xa5));
+
+	/* the discarded range is still usable afterwards */
+	memset(p, 0x3c, g);
+	EXPECT_TRUE(all_bytes(p, g, 0x3c));
+
+	EXPECT_EQ(munmap(p, self->region), 0);
+}
+
+TEST_F(dax, close_preserves_data)
+{
+	size_t g = self->granularity;
+	unsigned char *p;
+	int fd2;
+
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, 0);
+	ASSERT_NE(p, MAP_FAILED);
+	memset(p + 2 * g, 0xee, g);
+
+	ASSERT_EQ(munmap(p, self->region), 0);
+	ASSERT_EQ(close(self->fd), 0);
+	self->fd = -1;
+
+	/* Reopening must observe previously written data until discarded. */
+	fd2 = open_dev();
+	ASSERT_GE(fd2, 0);
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED, fd2,
+		 0);
+	ASSERT_NE(p, MAP_FAILED);
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0xee));
+
+	/* Clean up with an explicit discard. */
+	EXPECT_EQ(fallocate(fd2, DISCARD, 2 * g, g), 0);
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0));
+	EXPECT_EQ(munmap(p, self->region), 0);
+	EXPECT_EQ(close(fd2), 0);
+}
+
+TEST_HARNESS_MAIN
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

