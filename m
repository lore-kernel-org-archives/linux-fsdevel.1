Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839890;
	b=wZTV2WC3s5262hL9UGSnXLBgUA0gkLVXzFp/JiI9TObaMiVWkPwv6NBpcn/kchsKlD6w
	 31w15VYuc2oq3cEkmoaDO6FgPHgB0b+OYwlY0xUbVFH7uTZhpX/6v5M1zsyjOw0dsOdVx
	 r1w96C3cwV5zDVuPVPz6+AnyMpw9Z2u/gu78HHHjBJmgfDAPzmRrhWxJVkFU4hTjHlwMp
	 S2v0Icj9qT3GmhSk4r0wtD0Fijx791xH7KTtfZslu7WB9BF/m2Mm4fpS/WHypzR0/kylP
	 53LdMv9Au0PS2dd1MjqFVFWE2yY3//eoxQyxvk0CGt8tMYrAF3QIzqLbEf6nc+j45hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839890;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vI7FCQ0Juv0xscOMYI2j4LHD2zSzU1Q7xgO4lOTuGRM=;
	b=zgpwL98DrQ+Dc2H7U9TQIBll89mxw+dUcjvksuPtXxL9NXfH2by66YQ/bcJM/6i78YfX
	 f51APHzleuCbdv4ZFCeX4+Mjv/imOmmWzIsjaCnedIbQnbfix5eJ/oasw8KYLw9bm56K5
	 mZ7IkOfOit1t5zvNr5mf36ZvAo3GHoB32M230dT1jWukVJsCUGW9wEu82KIE4ow3H0kOK
	 CYJcS5F4B9xecvr8Yy6mtqFwbbM3EvajtvMFG2Ue6sGC6WZE3+eoAn740Ces0dCSGY/8I
	 CtKqm51z7jX2c4sIEaFARdl1v0bl8yOhM+Vm2o9zrWhbdrdg49Vhy6f+SUzwfc1LM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TyGHQNIW;
	arc=none smtp.remote-ip=91.218.175.135
Received: from mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8206D606A327
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 18:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8206D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TyGHQNIW
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gXNpexhw27dkFsA0k3n0zgwrVp7wzH8ycPWqXu+9EVc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796839887; v=1; x=1797444687;
 b=TyGHQNIWMfqb9NkYKAK7mdw3hBuM32gNiGmCMz0WoVd0+kIwPtrKT9st96VcvYXkJh/ye920
 dIOLjXcJzVlrMeH1V8M3QojyuvJ8c1VkbqR6MzvlFAdSX4fFAoDSUy6diqSCqCa/CdIMJ27RXIC
 mfAU46x2peldc4vH1SL5yzSU=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id ec83e019a4f4c309;
	Wed, 09 Dec 2026 18:11:27 +0000
X-Mizu-Trace-ID: ec83e019a4f4c309
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Joel Granados <joel.granados@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	Kees Cook <kees@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/6] sysctl: test poll wakeups with test_sysctl
Date: Thu, 10 Dec 2026 02:10:46 +0800
Message-Id: <be1b93c53f6824949a0cc377e69b27469a6f189d.1796838508.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796838508.git.wen.yang@linux.dev>
References: <cover.1796838508.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

Add two entries to test_sysctl that are registered with
register_sysctl_poll() and whose write handler calls
proc_sys_poll_notify(), and a selftest that polls them.  It checks
that a write wakes the pollers of that entry only, that a wakeup is
reported once, that a blocked poll() is woken by a later write, that
an entry registered without poll slots is never woken, and that a new
open does not inherit an old wakeup.  sysctl.sh runs it as
test_poll_wakeup.

test_sysctl can be built as a module, so export register_sysctl_poll_sz()
and proc_sys_poll_notify() to it.

Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 fs/proc/proc_sysctl.c                        |  2 +
 lib/test_sysctl.c                            | 47 +++++++++-
 tools/testing/selftests/sysctl/.gitignore    |  2 +
 tools/testing/selftests/sysctl/Makefile      |  7 +-
 tools/testing/selftests/sysctl/sysctl.sh     | 19 ++++
 tools/testing/selftests/sysctl/sysctl_poll.c | 99 ++++++++++++++++++++
 6 files changed, 169 insertions(+), 7 deletions(-)
 create mode 100644 tools/testing/selftests/sysctl/.gitignore
 create mode 100644 tools/testing/selftests/sysctl/sysctl_poll.c

diff --git a/fs/proc/proc_sysctl.c b/fs/proc/proc_sysctl.c
index b3f9a50f983d..bd808f5cca82 100644
--- a/fs/proc/proc_sysctl.c
+++ b/fs/proc/proc_sysctl.c
@@ -115,6 +115,7 @@ void proc_sys_poll_notify(struct ctl_table_header *head,
 	atomic_inc(&poll->event);
 	wake_up_interruptible(&poll->wait);
 }
+EXPORT_SYMBOL_FOR_MODULES(proc_sys_poll_notify, "test_sysctl");
 
 static const struct ctl_table root_table[] = {
 	{
@@ -1529,6 +1530,7 @@ struct ctl_table_header *register_sysctl_poll_sz(const char *path,
 	return __register_sysctl(&sysctl_table_root.default_set,
 				 path, table, table_size, true);
 }
+EXPORT_SYMBOL_FOR_MODULES(register_sysctl_poll_sz, "test_sysctl");
 
 /**
  * __register_sysctl_init() - register sysctl table to path
diff --git a/lib/test_sysctl.c b/lib/test_sysctl.c
index 65ce42346170..864a62d99002 100644
--- a/lib/test_sysctl.c
+++ b/lib/test_sysctl.c
@@ -26,6 +26,7 @@
 #include <linux/async.h>
 #include <linux/delay.h>
 #include <linux/vmalloc.h>
+#include <linux/sysctl.h>
 
 static int i_zero;
 static int i_one_hundred = 100;
@@ -38,6 +39,7 @@ enum {
 	TEST_H_EMPTY_ADD,
 	TEST_H_EMPTY,
 	TEST_H_U8,
+	TEST_H_POLL,
 	TEST_H_SIZE /* Always at the end */
 };
 
@@ -49,6 +51,9 @@ struct test_sysctl_data {
 
 	int boot_int;
 
+	int poll_0001;
+	int poll_0002;
+
 	int int_jiffies;
 	int int_ms_jiffies;
 	int int_userhz_jiffies;
@@ -331,6 +336,45 @@ static int test_sysctl_register_u8_extra(void)
 	return 0;
 }
 
+static int proc_do_poll_int(const struct ctl_table *table, int write,
+			    void *buffer, size_t *lenp, loff_t *ppos)
+{
+	int ret = proc_dointvec(table, write, buffer, lenp, ppos);
+
+	if (write && !ret)
+		proc_sys_poll_notify(ctl_headers[TEST_H_POLL], table);
+
+	return ret;
+}
+
+/* A write to either entry wakes the pollers of that entry only */
+static const struct ctl_table test_table_poll[] = {
+	{
+		.procname	= "poll_0001",
+		.data		= &test_data.poll_0001,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_do_poll_int,
+	},
+	{
+		.procname	= "poll_0002",
+		.data		= &test_data.poll_0002,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_do_poll_int,
+	},
+};
+
+static int test_sysctl_register_poll(void)
+{
+	ctl_headers[TEST_H_POLL] =
+		register_sysctl_poll("debug/test_sysctl", test_table_poll);
+	if (!ctl_headers[TEST_H_POLL])
+		return -ENOMEM;
+
+	return 0;
+}
+
 static int __init test_sysctl_init(void)
 {
 	int err = 0;
@@ -340,7 +384,8 @@ static int __init test_sysctl_init(void)
 		test_sysctl_run_unregister_nested,
 		test_sysctl_run_register_mount_point,
 		test_sysctl_run_register_empty,
-		test_sysctl_register_u8_extra
+		test_sysctl_register_u8_extra,
+		test_sysctl_register_poll
 	};
 
 	for (int i = 0; !err && i < ARRAY_SIZE(func_array); i++)
diff --git a/tools/testing/selftests/sysctl/.gitignore b/tools/testing/selftests/sysctl/.gitignore
new file mode 100644
index 000000000000..0d6db30cb561
--- /dev/null
+++ b/tools/testing/selftests/sysctl/.gitignore
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+sysctl_poll
diff --git a/tools/testing/selftests/sysctl/Makefile b/tools/testing/selftests/sysctl/Makefile
index 110301f9f5be..265d4d9eb789 100644
--- a/tools/testing/selftests/sysctl/Makefile
+++ b/tools/testing/selftests/sysctl/Makefile
@@ -2,12 +2,7 @@
 # Makefile for sysctl selftests.
 # Expects kernel.sysctl_writes_strict=1.
 
-# No binaries, but make sure arg-less "make" doesn't trigger "run_tests".
-all:
-
 TEST_PROGS := sysctl.sh
+TEST_GEN_FILES := sysctl_poll
 
 include ../lib.mk
-
-# Nothing to clean up.
-clean:
diff --git a/tools/testing/selftests/sysctl/sysctl.sh b/tools/testing/selftests/sysctl/sysctl.sh
index ad1ee0fccd7c..483e62eeb57f 100755
--- a/tools/testing/selftests/sysctl/sysctl.sh
+++ b/tools/testing/selftests/sysctl/sysctl.sh
@@ -554,6 +554,25 @@ test_sysctl_macro_match()
 	assert_content "$t" "1" || RET=$KSFT_FAIL
 }
 
+test_poll_wakeup()
+{
+	local prog="${DIR}/sysctl_poll"
+
+	[[ -f "${SYSCTL}/poll_0001" ]] || { RET=$KSFT_SKIP; return; }
+	if [[ ! -x "$prog" ]]; then
+		ktap_print_msg "$prog: not built"
+		RET=$KSFT_SKIP
+		return
+	fi
+
+	"$prog" "${SYSCTL}"
+	case $? in
+	0) ;;
+	"$KSFT_SKIP") RET=$KSFT_SKIP ;;
+	*) RET=$KSFT_FAIL ;;
+	esac
+}
+
 run_one()
 {
 	local name=$1
diff --git a/tools/testing/selftests/sysctl/sysctl_poll.c b/tools/testing/selftests/sysctl/sysctl_poll.c
new file mode 100644
index 000000000000..c3a21768efea
--- /dev/null
+++ b/tools/testing/selftests/sysctl/sysctl_poll.c
@@ -0,0 +1,99 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * poll() wakeups on the files of test_sysctl: a write to a pollable entry
+ * wakes the pollers of that entry only, and an entry registered without
+ * poll slots is never woken.  Diagnostics go to stderr so the KTAP output
+ * of the caller stays intact.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "../kselftest.h"
+
+#define EVENTS (POLLPRI | POLLERR)
+
+static int failed;
+
+static void check(int ok, const char *what)
+{
+	if (!ok) {
+		fprintf(stderr, "# not ok: %s\n", what);
+		failed++;
+	}
+}
+
+static int open_entry(const char *dir, const char *name, int flags)
+{
+	char path[256];
+	int fd;
+
+	snprintf(path, sizeof(path), "%s/%s", dir, name);
+	fd = open(path, flags);
+	if (fd < 0) {
+		fprintf(stderr, "# %s: %s\n", path, strerror(errno));
+		exit(errno == ENOENT ? KSFT_SKIP : KSFT_FAIL);
+	}
+	return fd;
+}
+
+static int woken(int fd, int timeout_ms)
+{
+	struct pollfd p = { .fd = fd, .events = EVENTS };
+
+	if (poll(&p, 1, timeout_ms) <= 0)
+		return 0;
+	return !!(p.revents & EVENTS);
+}
+
+static void write_entry(const char *dir, const char *name)
+{
+	int fd = open_entry(dir, name, O_WRONLY);
+
+	if (write(fd, "1\n", 2) != 2)
+		check(0, "write to sysctl file");
+	close(fd);
+}
+
+int main(int argc, char **argv)
+{
+	const char *dir = argc > 1 ? argv[1] : "/proc/sys/debug/test_sysctl";
+	int a = open_entry(dir, "poll_0001", O_RDONLY);
+	int b = open_entry(dir, "poll_0002", O_RDONLY);
+	int plain = open_entry(dir, "int_0001", O_RDONLY);
+	int fresh;
+
+	check(!woken(a, 0) && !woken(b, 0) && !woken(plain, 0),
+	      "no wakeup before any write");
+
+	write_entry(dir, "poll_0001");
+	check(woken(a, 1000), "write wakes the poller of the entry");
+	check(!woken(b, 0), "write does not wake the other pollable entry");
+	check(!woken(a, 0), "wakeup is reported once");
+
+	write_entry(dir, "poll_0002");
+	check(woken(b, 1000), "write wakes the poller of the second entry");
+	check(!woken(a, 0), "write does not wake the first entry");
+
+	write_entry(dir, "int_0001");
+	check(!woken(plain, 200), "entry without poll slot is never woken");
+
+	if (fork() == 0) {
+		usleep(200 * 1000);
+		write_entry(dir, "poll_0001");
+		_exit(0);
+	}
+	check(woken(a, 5000), "blocked poll() is woken by a later write");
+	wait(NULL);
+
+	fresh = open_entry(dir, "poll_0001", O_RDONLY);
+	check(!woken(fresh, 0), "new open does not inherit an old wakeup");
+
+	return failed ? KSFT_FAIL : KSFT_PASS;
+}
-- 
2.25.1

