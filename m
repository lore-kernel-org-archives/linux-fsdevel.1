Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911387;
	b=v7llqpYPJMBcRRI2OcIY/wj4p46uk4Fm1fmiq8/Ci/yQlDI+gMzXOCyUm/3Bdy/HQuas
	 VobtYo3hvVZnffIU8v9SJNvEaBqaPfkS+R52cJe97KkXBwRnyBBBTVMirQdNdLwhicSjl
	 YuD9KhZWH32qg9ZwxCRadX8BERiUrUlpt9G16V3rn+Dbmb42PV2mKOZj3WZrbC8LUGokX
	 7NuI9TXkJKBJz4k3w91yHKxTIYsHF5sf7m/765gC6RJQHXYth0b8lQSF0GUaeVKBiFHpZ
	 dGSYUqMZDl/zyfD/E7dgDBV7R4EM+BbaD3zUQlhl9a8BFY2vJswafFKh75Ad3EsyQ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911387;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ttnz7zsxAG/ZCl4o0KLdbyq//B9x/SDpXHWTmHgJLwM=;
	b=DTktnqVAhUtV9mgRsXs3gw7EO1qiIA3s80xh75LrPf/di2hAHhmE0lCUsZ7G/R8Krhva
	 Lg8/xJi44G/PtQJZIvGKg/Nc0BdZ9BAGWdBXjm/tuRg7Ap3EvNg9PKqXwvSPi4s48Z+uM
	 17ui7PKA6NcA38PQXLBoZbjH/d9knbYH8MsUGNssiGirw0nHRskF1ixhPr6649q4xhSq2
	 wLDsziQ0Ug2OOeG546qVYo7wG+3be5Pyl8WWREk74BFavHn2yXBg2GDLWY49y2mnlxms+
	 bETXuzwm+o5esjsWwzSs01TNn/YMBevv/0H8Pno/0Yx4MO4u255cqCG8236UMY2RUPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNhCamlD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFA3606A33B
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNhCamlD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65AE1F00A07;
	Thu, 10 Dec 2026 14:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911387;
	bh=Ttnz7zsxAG/ZCl4o0KLdbyq//B9x/SDpXHWTmHgJLwM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fNhCamlDO/nyPj5u8SWcHntALmdEPUW4KF3LR1gGP7oaVbpxbXv59zcWPJumfS6tG
	 0MVTw50yfgnXzC8ap733JHAIxzwnwFwB9t9a3IbAO/98P993eKK2KRPN5QV622iKqy
	 tY/LS3pk1g01+9EEFlXCXI0L2Elcs7a+e1dSPGE0/FMMSDyk6PBO25DAQC56ammoah
	 kjUuqgUjFMcMod4VFEkQrVmq+nCr+Ez1GlPGmmuMwtrMzsheGWhY8xnfZTjgf06r4g
	 Df2wPDppsk0aJ4ZBYeavTAq0F4c1x8t+UqkD3YHoFBssT3eB1Tsbuu7Ys3jW7K3utC
	 fY0SGXvjsdISA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:23 +0100
Subject: [PATCH 09/32] selftests/filesystems: check that a faulting readdir
 stalls nobody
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-9-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5756; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Hbu6sIhtFk1KXfziniZmLNwWfGamYPSxHzUQ5jK39Vs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDeGCzuvia3Q0IxjejFkxQvfvZoIi91Q+fi8
 yN8zxlmG4KJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw3gAKCRCOsFbVPuyx
 LdgnEADPxWh6FWfFeZDSaWbxjxHEdOri4mFbMf5AwTonckTx6jDCvshhKt+Wyu3zAS0N/TkYF3s
 SpVON6N44ZKZxiMWjGtGK+6qfRrHE8PARo3P136TYN0C3Vm8cCK8+gPJI8Hzk/vPHg9WTNkfX7S
 mMIzP98NQWwKDHbCkbAf5bQ9eokRX/xxJVhXvpGAzNuqrOE6pYH92r7boZ08xmqlo/nFBoyWB0i
 tYu8RqQIG2YHdkdJ80Wnl0I2P10K9n4AZ3EU2F/nZGgBV7K2wbCd4oea/ihpNNQJAI8cMq/HDKa
 0yhRVQWskGdSWkeh65prL+G1kOVWGNZPTJXF2oT+NlQSgQjqkCWZIzHEHTw7G4SeIC2m3p9TWPx
 PA/UukA3/+Mk7IBg7DMdYT1heqN+EDoR0K8vLgR9XomENPVrJ4OC66snL1GmPPKwZMDnNpNSB58
 5tcKxdztwIftu3+YyNS5ikTZKPyTFwvV36jQjW5JHHQ/R9SBaQiJ3oI9IsFm0DiAXNRXwdag7u7
 KpacNLHoxvWqDxmCHbqvx9vfg32kfsGwZZlJT923VSleJwsMWlAAbNI1gJnb/PjY6zMzVJIpSSA
 0lee6EeuDO8LUwo46ZzZy56rwtVzQKA4y9UQ7ndIQO9Q/sS0S3xXyDd16gps0eBTP56EXOk+4dx
 79USv7S8tcsiDyA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A readdir that is stuck in the page fault of its buffer must not hold
the directory's i_rwsem. Use the readdir_hold.h helper on a regular
directory:

- with getdents64()

- with getdents() where the architecture has it

- and with old readdir() where the architecture has it.

Let the helper take the syscall to read with for that. A 32-bit build
covers the compat variants on a 64-bit kernel.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/filesystems/.gitignore     |  1 +
 tools/testing/selftests/filesystems/Makefile       |  5 +-
 .../selftests/filesystems/readdir_fault_test.c     | 80 ++++++++++++++++++++++
 tools/testing/selftests/filesystems/readdir_hold.h |  8 ++-
 4 files changed, 90 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/filesystems/.gitignore b/tools/testing/selftests/filesystems/.gitignore
index cf79000e4092..a5a06c8c426f 100644
--- a/tools/testing/selftests/filesystems/.gitignore
+++ b/tools/testing/selftests/filesystems/.gitignore
@@ -7,3 +7,4 @@ kernfs_test
 idmapped_tmpfile
 ustat_test
 rw_hint_test
+readdir_fault_test
diff --git a/tools/testing/selftests/filesystems/Makefile b/tools/testing/selftests/filesystems/Makefile
index fbd5c27505ef..4da7ee163ba1 100644
--- a/tools/testing/selftests/filesystems/Makefile
+++ b/tools/testing/selftests/filesystems/Makefile
@@ -2,10 +2,13 @@
 
 CFLAGS += $(KHDR_INCLUDES)
 TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test
-TEST_GEN_PROGS += idmapped_tmpfile
+TEST_GEN_PROGS += idmapped_tmpfile readdir_fault_test
 TEST_GEN_PROGS_EXTENDED := dnotify_test
 
+LOCAL_HDRS += readdir_hold.h
+
 include ../lib.mk
 
 $(OUTPUT)/idmapped_tmpfile: LDLIBS += -lcap
 $(OUTPUT)/idmapped_tmpfile: utils.c
+$(OUTPUT)/readdir_fault_test: LDLIBS += -pthread
diff --git a/tools/testing/selftests/filesystems/readdir_fault_test.c b/tools/testing/selftests/filesystems/readdir_fault_test.c
new file mode 100644
index 000000000000..9a32370ecee6
--- /dev/null
+++ b/tools/testing/selftests/filesystems/readdir_fault_test.c
@@ -0,0 +1,80 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Reading a directory holds nothing that anybody else waits for while the
+ * entries are copied to the caller: a readdir stuck in the page fault of
+ * its buffer stalls neither a create nor a lookup in that directory.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+
+#include "../kselftest_harness.h"
+#include "readdir_hold.h"
+
+FIXTURE(readdir_fault) {
+	struct readdir_hold hold;
+	char dir[64];
+	int dfd;
+};
+
+FIXTURE_VARIANT(readdir_fault) {
+	long nr;
+};
+
+FIXTURE_VARIANT_ADD(readdir_fault, getdents64) {
+	.nr = __NR_getdents64,
+};
+
+#ifdef __NR_getdents
+FIXTURE_VARIANT_ADD(readdir_fault, getdents) {
+	.nr = __NR_getdents,
+};
+#endif
+
+#ifdef __NR_readdir
+FIXTURE_VARIANT_ADD(readdir_fault, readdir) {
+	.nr = __NR_readdir,
+};
+#endif
+
+FIXTURE_SETUP(readdir_fault)
+{
+	if (geteuid())
+		SKIP(return, "test requires root");
+	if (readdir_hold_init(&self->hold))
+		SKIP(return, "test requires userfaultfd");
+	snprintf(self->dir, sizeof(self->dir), "/tmp/readdir_fault.XXXXXX");
+	ASSERT_TRUE(mkdtemp(self->dir) != NULL) {
+		readdir_hold_destroy(&self->hold);
+	}
+	self->dfd = open(self->dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_GE(self->dfd, 0) {
+		rmdir(self->dir);
+		readdir_hold_destroy(&self->hold);
+	}
+}
+
+FIXTURE_TEARDOWN(readdir_fault)
+{
+	/* the helper's create */
+	unlinkat(self->dfd, "x", AT_REMOVEDIR);
+	close(self->dfd);
+	rmdir(self->dir);
+	readdir_hold_destroy(&self->hold);
+}
+
+TEST_F(readdir_fault, stalls_nobody)
+{
+	bool stalled;
+
+	self->hold.nr = variant->nr;
+	ASSERT_EQ(readdir_hold_check(&self->hold, self->dfd, &stalled), 0);
+	EXPECT_FALSE(stalled);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/filesystems/readdir_hold.h b/tools/testing/selftests/filesystems/readdir_hold.h
index 57eee1bef470..7eac852943cb 100644
--- a/tools/testing/selftests/filesystems/readdir_hold.h
+++ b/tools/testing/selftests/filesystems/readdir_hold.h
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
  * Hold a readdir of a directory in the page fault of its buffer and see
- * whether a create and a lookup in that directory wait for it. For a
- * directory that is permanently empty they must not.
+ * whether a create and a lookup in that directory wait for it. They must
+ * not.
  */
 #ifndef __SELFTESTS_READDIR_HOLD_H
 #define __SELFTESTS_READDIR_HOLD_H
@@ -29,6 +29,7 @@
 struct readdir_hold {
 	int uffd;
 	int taskdir;		/* /proc/self/task, from before any namespace change */
+	long nr;		/* the syscall that reads, getdents64() by default */
 	long page_size;
 	char *page;		/* faults until released */
 	int dfd;
@@ -48,6 +49,7 @@ static inline int readdir_hold_init(struct readdir_hold *h)
 
 	h->page = MAP_FAILED;
 	h->page_size = sysconf(_SC_PAGESIZE);
+	h->nr = __NR_getdents64;
 	h->taskdir = open("/proc/self/task", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
 	h->uffd = syscall(__NR_userfaultfd, O_CLOEXEC | O_NONBLOCK);
 	if (h->uffd < 0 || h->taskdir < 0 || ioctl(h->uffd, UFFDIO_API, &api)) {
@@ -75,7 +77,7 @@ static inline void *readdir_hold_reader(void *arg)
 	struct readdir_hold *h = arg;
 
 	/* the first byte written to the buffer faults until released */
-	syscall(__NR_getdents64, h->dfd, h->page, h->page_size);
+	syscall(h->nr, h->dfd, h->page, h->page_size);
 	return NULL;
 }
 

-- 
2.53.0

