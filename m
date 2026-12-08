Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709849;
	b=eAQqwanPid0C3shRbumpWqYHNmXtUIs9XuY+FnaxP+MBG6kfgA1UE5vDUEh8HGAJhnNh
	 OR7AhSGIWDa+GQBDv7zukf3LTMP2cMrF+Ub5+95DDAsC5AzP4c9XVdFicyunN8L3mDMyg
	 gmZwsFq0saOADjIDnfH6azprOifS7mCU/DRk1Uxt59m7LhCPbjED3sbY8pVKn9IjcUkEB
	 VwcDDJz3MyrSch+xBB7+0y2/Oo+Jkk7Ax4E+Q/OaqKgPYau+s0sAqK+7Rv9JWVgLJi/Cg
	 5FPCmX+QoIOFNSxfmWfAN5xUquGkwWrhdDNjOYPdjMHHKjsmbPJyPY/4FIdyICNPlDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CO-INDEX;
	bh=DJCHdj7UHe7JkRvl3ZwniIFl8B9rq8253Jj5VOhH+MI=;
	b=vFaMpjlgxcNPm/lLtc3RunyUAYVzGLVKZmTiQGOFidjUIrEwpydQDEF/+6IKITx4zjfr
	 PwFk99oI98ouD0J70c8cr3W3Y/wO59wmfxaHM4RxFNJfQoI/zM01xMCu08EQRm9E8GaJO
	 IC2gWESfdTLartk+wedltcBnqpBJHh/7Q6qD8arBjxt1VNotF84xZaLwWBIAxBtjrqwFO
	 On4VpBNCrz99ozJcmlrrNw3EWPddOhbs/p3/cSIj+6UrGJCq20Zjaj3QVgEd9jLF6R/gs
	 d6MbvyRcE3bTfJofFfBNfF7CD23zlCA7uGyyDh2UM99Wd0HefjxAoSbkXtAsQKSRyDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=jawGkVyS;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A27606A68A;
	Tue,  8 Dec 2026 06:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A27606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=jawGkVyS
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 46C4D665;
	Tue,  8 Dec 2026 07:04:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796709844;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=DJCHdj7UHe7JkRvl3ZwniIFl8B9rq8253Jj5VOhH+MI=;
	b=jawGkVySuQ5iLJSPSi0AoN0t9VBhc3QvbnxH8/WM0F509sAjVN1m7hfFyRIUL3we
	XFFY509sFJLQYJE3IIOMxQy/fAFcKr0LUwemS3QVcuu6Rbgqgp5HKYrIpvZycOt7oCR
	jK7If3xfG8T74g5fan18POb8PRXu4/Ggz8aAmVVw4G01fdJiPZZbyaHZQ7vtXTOrIMH
	jUU4bEheZWn+C/Qvw1EKytYrPpLiThfsS9xHuqAsDEx0Ex+bmj2+do+1sdQKoHVH8o/
	CdxOUoXLM1Oaj/jV5DyZbd94uV7Ibdswg1joDn1GTcEBh8PdkpnAGzxmX7HjNL9gsuE
	/Wz7uGfqZg==
Received: by smtp.mailfence.com with ESMTPSA ; Tue, 8 Dec 2026 07:04:02 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Kees Cook <kees@kernel.org>
Cc: Rik van Riel <riel@surriel.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Jann Horn <jannh@google.com>,
	Helge Deller <deller@gmx.de>,
	Justin Stitt <justinstitt@google.com>,
	Daniel Micay <danielmicay@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] selftests/exec: add an address randomization test
Date: Tue, 8 Dec 2026 07:04:04 +0100 (CET)
Message-ID: <20261208060257.644536-2-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208060257.644536-1-brianwitte@mailfence.com>
References: <20261208060257.644536-1-brianwitte@mailfence.com>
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
X-CO-INDEX: ZASO+55Mc12TWlaEj5v6+lBxGbT/fK8gOrRBIZBYNig=

No selftest checks that exec randomizes the address space. If the
executable, ld.so, the heap or the stack stopped moving, programs would
keep working and nothing would report it.

Add one. A PIE helper, aslr-report, prints AT_ENTRY, AT_BASE, the
distance from the end of its .bss to the heap, and the address of
argv[0]. The heap moves with the executable, so the distance isolates
the heap's own randomization, which only randomize_va_space=2 enables.

For each region the test execs the helper 64 times and counts distinct
placements. Random placement needs at least 16, fixed placement exactly
one. The least entropy a region can have is 5 bits (compat mmap on
powerpc with 256K pages), and 64 samples of 32 values give fewer than 16
distinct with probability 4e-13.

The test expects every region to be random by default and fixed under
ADDR_NO_RANDOMIZE. A set-user-ID copy of the helper clears that flag and
is random again, except on a nosuid mount, under no_new_privs, or in a
user namespace with no mapping for its owner.

Cases that expect randomization skip when randomize_va_space does not
enable it. The executable, ld.so and heap cases also skip on
architectures without ARCH_HAS_ELF_RANDOMIZE, where only the stack is
known to move. The test clears an inherited ADDR_NO_RANDOMIZE, so it
passes under setarch -R.

It runs unprivileged. The nosuid case needs root to mount a nosuid
tmpfs, unless the test directory is on a nosuid mount already, and
skips otherwise.

Suggested-by: Rik van Riel <riel@surriel.com>
Signed-off-by: Brian Witte <brianwitte@mailfence.com>
---
 tools/testing/selftests/exec/.gitignore    |   3 +
 tools/testing/selftests/exec/Makefile      |   7 +
 tools/testing/selftests/exec/aslr-report.c |  27 ++
 tools/testing/selftests/exec/aslr.c        | 328 +++++++++++++++++++++
 4 files changed, 365 insertions(+)
 create mode 100644 tools/testing/selftests/exec/aslr-report.c
 create mode 100644 tools/testing/selftests/exec/aslr.c

diff --git a/tools/testing/selftests/exec/.gitignore b/tools/testing/selftests/exec/.gitignore
index e42ecd4c908d..199028e039fc 100644
--- a/tools/testing/selftests/exec/.gitignore
+++ b/tools/testing/selftests/exec/.gitignore
@@ -9,6 +9,9 @@ execveat.ephemeral
 execveat.denatured
 non-regular
 null-argv
+/aslr
+/aslr-report
+/aslr-tmp.*
 /check-exec
 /false
 /inc
diff --git a/tools/testing/selftests/exec/Makefile b/tools/testing/selftests/exec/Makefile
index 91decfa8ff2c..a77f25888ce1 100644
--- a/tools/testing/selftests/exec/Makefile
+++ b/tools/testing/selftests/exec/Makefile
@@ -21,6 +21,11 @@ TEST_GEN_PROGS += recursion-depth
 TEST_GEN_PROGS += null-argv
 TEST_GEN_PROGS += check-exec
 
+# Each exec places the executable, ld.so, heap and stack at random unless
+# ADDR_NO_RANDOMIZE holds. The helper is PIE so the executable can move.
+TEST_GEN_PROGS += aslr
+TEST_GEN_FILES += aslr-report
+
 # binfmt_misc must not be reachable as an exec source or as a stacking layer,
 # or an 'F' entry can pin the instance that owns it. Unprivileged, no bpf.
 TEST_GEN_PROGS += binfmt_misc_selfpin
@@ -96,6 +101,8 @@ $(OUTPUT)/load_address.0x%: load_address.c
 $(OUTPUT)/load_address.static.0x%: load_address.c
 	$(CC) $(CFLAGS) $(LDFLAGS) -Wl,-z,max-page-size=$(lastword $(subst ., ,$@)) \
 		-fPIE -static-pie $< -o $@
+$(OUTPUT)/aslr-report: aslr-report.c
+	$(CC) $(CFLAGS) $(LDFLAGS) -fPIE -pie $< -o $@
 $(OUTPUT)/false: false.c
 	$(CC) $(CFLAGS) $(LDFLAGS) -static $< -o $@
 $(OUTPUT)/inc: $(CHECK_EXEC_SAMPLES)/inc.c
diff --git a/tools/testing/selftests/exec/aslr-report.c b/tools/testing/selftests/exec/aslr-report.c
new file mode 100644
index 000000000000..415bacc30442
--- /dev/null
+++ b/tools/testing/selftests/exec/aslr-report.c
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Helper for aslr: print where this exec placed the executable, ld.so, the
+ * heap and argv[0].
+ */
+#include <stdio.h>
+#include <sys/auxv.h>
+#include <unistd.h>
+
+/* End of .bss, set by the linker. */
+extern char end[];
+
+int main(int argc, char **argv)
+{
+	/*
+	 * The heap starts a fixed distance past .bss unless the loader
+	 * randomized it, so report that distance: the executable's own
+	 * placement must not count. Read it before anything can call brk().
+	 */
+	char *brk = sbrk(0);
+
+	if (argc < 1)
+		return 1;
+	printf("%lx %lx %lx %lx\n", getauxval(AT_ENTRY), getauxval(AT_BASE),
+	       (unsigned long)(brk - end), (unsigned long)argv[0]);
+	return 0;
+}
diff --git a/tools/testing/selftests/exec/aslr.c b/tools/testing/selftests/exec/aslr.c
new file mode 100644
index 000000000000..8fa5929dc612
--- /dev/null
+++ b/tools/testing/selftests/exec/aslr.c
@@ -0,0 +1,328 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Each exec should place the executable, ld.so, the heap and the stack at
+ * random, unless ADDR_NO_RANDOMIZE is set and the exec is not set-id. Each
+ * case execs aslr-report repeatedly and counts the distinct placements of
+ * one region.
+ *
+ * Runs unprivileged: the set-user-ID copy is owned by the caller. The
+ * nosuid case usually needs root, to mount a nosuid tmpfs.
+ */
+#define _GNU_SOURCE
+#include <sched.h>
+#include <sys/personality.h>
+#include <sys/prctl.h>
+#include <sys/stat.h>
+#include <sys/statvfs.h>
+
+#include "binfmt_misc_common.h"	/* artifact_path(), copy_file() */
+#include "kselftest_harness.h"
+
+/*
+ * Random placement needs RANDOM_MIN distinct values in SAMPLES execs, fixed
+ * placement exactly one. The least entropy a region can have is 5 bits
+ * (compat mmap_rnd_bits on powerpc with 256K pages); 64 samples of 32
+ * values give fewer than 16 distinct with probability 4e-13.
+ */
+#define SAMPLES		64
+#define RANDOM_MIN	16
+
+/* How the helper is exec'd. */
+#define NO_RAND	0x1	/* under ADDR_NO_RANDOMIZE */
+#define NNP	0x2	/* under no_new_privs */
+#define USERNS	0x4	/* in a new user namespace with no mappings */
+
+/*
+ * Architectures that select ARCH_HAS_ELF_RANDOMIZE randomize where the
+ * executable, ld.so and heap go. Elsewhere only the stack is known to move.
+ */
+#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || \
+	defined(__arm__) || defined(__s390__) || defined(__hppa__) || \
+	defined(__powerpc__) || defined(__riscv) || defined(__mips__) || \
+	defined(__loongarch__) || defined(__csky__)
+#define ELF_RANDOMIZE	true
+#else
+#define ELF_RANDOMIZE	false
+#endif
+
+enum region { EXECUTABLE, LDSO, HEAP, ARGV_PAGE };
+
+struct sample {
+	unsigned long entry;	/* AT_ENTRY */
+	unsigned long ldso;	/* AT_BASE */
+	unsigned long heap;	/* heap start minus end of .bss */
+	unsigned long argv0;	/* address of argv[0] */
+};
+
+FIXTURE(aslr) {
+	char report[PATH_MAX];	/* the helper */
+	char dir[32];		/* private directory for the set-id copy */
+	char setid[48];		/* set-user-ID copy of the helper */
+	char nosuid[48];	/* nosuid tmpfs inside dir, if mounted */
+	char nosuid_setid[64];	/* set-user-ID copy on a nosuid mount */
+	bool have_dir, have_setid, dir_nosuid;
+	int randomize_va_space;
+};
+
+FIXTURE_VARIANT(aslr) {
+	enum region region;
+	int min_randomize_va_space;	/* lowest setting that randomizes it */
+	bool elf_randomize;		/* needs ARCH_HAS_ELF_RANDOMIZE */
+};
+
+FIXTURE_VARIANT_ADD(aslr, executable) {
+	.region = EXECUTABLE,
+	.min_randomize_va_space = 1,
+	.elf_randomize = true,
+};
+
+FIXTURE_VARIANT_ADD(aslr, ldso) {
+	.region = LDSO,
+	.min_randomize_va_space = 1,
+	.elf_randomize = true,
+};
+
+/* The heap only moves on its own with randomize_va_space=2. */
+FIXTURE_VARIANT_ADD(aslr, heap) {
+	.region = HEAP,
+	.min_randomize_va_space = 2,
+	.elf_randomize = true,
+};
+
+FIXTURE_VARIANT_ADD(aslr, argv_page) {
+	.region = ARGV_PAGE,
+	.min_randomize_va_space = 1,
+};
+
+static int read_randomize_va_space(void)
+{
+	FILE *f = fopen("/proc/sys/kernel/randomize_va_space", "r");
+	int v = -1;
+
+	if (f) {
+		if (fscanf(f, "%d", &v) != 1)
+			v = -1;
+		fclose(f);
+	}
+	return v;
+}
+
+FIXTURE_SETUP(aslr)
+{
+	struct statvfs sv;
+
+	ASSERT_EQ(artifact_path(self->report, sizeof(self->report),
+				"aslr-report"), 0);
+	self->randomize_va_space = read_randomize_va_space();
+
+	/* A private directory keeps the set-user-ID copy out of reach. */
+	strcpy(self->dir, "aslr-tmp.XXXXXX");
+	self->have_dir = mkdtemp(self->dir);
+	if (!self->have_dir)
+		return;
+	snprintf(self->setid, sizeof(self->setid), "%s/setid", self->dir);
+	self->have_setid = !copy_file(self->report, self->setid) &&
+			   !chmod(self->setid, 04755);
+	self->dir_nosuid = !statvfs(self->dir, &sv) && (sv.f_flag & ST_NOSUID);
+}
+
+FIXTURE_TEARDOWN(aslr)
+{
+	if (!self->have_dir)
+		return;
+	unlink(self->setid);
+	if (self->nosuid[0]) {
+		unlink(self->nosuid_setid);
+		umount2(self->nosuid, MNT_DETACH);
+		rmdir(self->nosuid);
+	}
+	rmdir(self->dir);
+}
+
+/* Does this kernel randomize the variant's region by default? */
+static bool is_randomized(const FIXTURE_VARIANT(aslr) *variant,
+			  int randomize_va_space)
+{
+	if (randomize_va_space < variant->min_randomize_va_space)
+		return false;
+	return ELF_RANDOMIZE || !variant->elf_randomize;
+}
+
+static unsigned long placement(const struct sample *s, enum region region)
+{
+	switch (region) {
+	case EXECUTABLE:
+		return s->entry;
+	case LDSO:
+		return s->ldso;
+	case HEAP:
+		return s->heap;
+	case ARGV_PAGE:
+		return s->argv0 / sysconf(_SC_PAGESIZE);
+	}
+	return 0;
+}
+
+/* Exec @path as @how says and parse what it reports. */
+static int sample(const char *path, int how, struct sample *s)
+{
+	int pfd[2], status;
+	char buf[128];
+	ssize_t n;
+	pid_t pid;
+
+	if (pipe(pfd))
+		return -1;
+	pid = fork();
+	if (pid < 0)
+		return -1;
+	if (pid == 0) {
+		char *argv[] = { (char *)path, NULL };
+		char *envp[] = { NULL };
+		int persona = personality(0xffffffff) & ~ADDR_NO_RANDOMIZE;
+
+		/* Inherited ADDR_NO_RANDOMIZE (setarch -R) must not leak in. */
+		if (how & NO_RAND)
+			persona |= ADDR_NO_RANDOMIZE;
+		if (personality(persona) < 0)
+			_exit(2);
+		if ((how & NNP) && prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0))
+			_exit(2);
+		if ((how & USERNS) && unshare(CLONE_NEWUSER))
+			_exit(2);
+		dup2(pfd[1], STDOUT_FILENO);
+		execve(path, argv, envp);
+		_exit(3);
+	}
+	close(pfd[1]);
+	n = read(pfd[0], buf, sizeof(buf) - 1);
+	close(pfd[0]);
+	waitpid(pid, &status, 0);
+	if (n <= 0 || !WIFEXITED(status) || WEXITSTATUS(status))
+		return -1;
+	buf[n] = '\0';
+	return sscanf(buf, "%lx %lx %lx %lx", &s->entry, &s->ldso, &s->heap,
+		      &s->argv0) == 4 ? 0 : -1;
+}
+
+/* Exec @path SAMPLES times; the variant's region must move iff @random. */
+static void check(struct __test_metadata *_metadata,
+		  const FIXTURE_VARIANT(aslr) *variant, const char *path,
+		  int how, bool random)
+{
+	unsigned long seen[SAMPLES];
+	int i, j, distinct = 0;
+	struct sample s;
+
+	for (i = 0; i < SAMPLES; i++) {
+		ASSERT_EQ(sample(path, how, &s), 0)
+			TH_LOG("exec of %s failed", path);
+		seen[i] = placement(&s, variant->region);
+		for (j = 0; j < i && seen[j] != seen[i]; j++)
+			;
+		distinct += j == i;
+	}
+	if (random) {
+		EXPECT_GE(distinct, RANDOM_MIN)
+			TH_LOG("%d distinct placements in %d execs, expected random",
+			       distinct, SAMPLES);
+	} else {
+		EXPECT_EQ(distinct, 1)
+			TH_LOG("%d distinct placements in %d execs, expected fixed",
+			       distinct, SAMPLES);
+	}
+}
+
+/* Can this process create a user namespace? */
+static bool have_userns(void)
+{
+	int status;
+	pid_t pid = fork();
+
+	if (pid == 0)
+		_exit(unshare(CLONE_NEWUSER) ? 1 : 0);
+	return pid > 0 && waitpid(pid, &status, 0) == pid &&
+	       WIFEXITED(status) && !WEXITSTATUS(status);
+}
+
+/*
+ * Put a set-user-ID copy on a nosuid tmpfs in a private mount namespace,
+ * unless the private directory is on a nosuid mount already. Needs root.
+ */
+static bool setid_on_nosuid(FIXTURE_DATA(aslr) *self)
+{
+	if (self->dir_nosuid) {
+		strcpy(self->nosuid_setid, self->setid);
+		return true;
+	}
+	if (unshare(CLONE_NEWNS) ||
+	    mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL))
+		return false;
+	snprintf(self->nosuid, sizeof(self->nosuid), "%s/nosuid", self->dir);
+	if (mkdir(self->nosuid, 0700) ||
+	    mount("tmpfs", self->nosuid, "tmpfs", MS_NOSUID, NULL)) {
+		rmdir(self->nosuid);
+		self->nosuid[0] = '\0';
+		return false;
+	}
+	snprintf(self->nosuid_setid, sizeof(self->nosuid_setid), "%s/setid",
+		 self->nosuid);
+	return !copy_file(self->report, self->nosuid_setid) &&
+	       !chmod(self->nosuid_setid, 04755);
+}
+
+/* By default the region is random. */
+TEST_F(aslr, random_by_default)
+{
+	if (!is_randomized(variant, self->randomize_va_space))
+		SKIP(return, "not randomized with randomize_va_space=%d",
+		     self->randomize_va_space);
+	check(_metadata, variant, self->report, 0, true);
+}
+
+/* For an exec that is not set-id, ADDR_NO_RANDOMIZE keeps the region fixed. */
+TEST_F(aslr, fixed_under_addr_no_randomize)
+{
+	check(_metadata, variant, self->report, NO_RAND, false);
+}
+
+/* A set-id exec clears ADDR_NO_RANDOMIZE, so the region is random again. */
+TEST_F(aslr, setid_ignores_addr_no_randomize)
+{
+	if (!is_randomized(variant, self->randomize_va_space))
+		SKIP(return, "not randomized with randomize_va_space=%d",
+		     self->randomize_va_space);
+	if (!self->have_setid)
+		SKIP(return, "cannot create a set-user-ID copy");
+	if (self->dir_nosuid)
+		SKIP(return, "set-user-ID copy is on a nosuid mount");
+	check(_metadata, variant, self->setid, NO_RAND, true);
+}
+
+/* On a nosuid mount the exec gains nothing, so the flag holds. */
+TEST_F(aslr, setid_on_nosuid_stays_fixed)
+{
+	if (!self->have_setid || !setid_on_nosuid(self))
+		SKIP(return, "cannot put a set-user-ID copy on a nosuid mount");
+	check(_metadata, variant, self->nosuid_setid, NO_RAND, false);
+}
+
+/* no_new_privs makes the exec ignore the set-id bit. */
+TEST_F(aslr, setid_under_no_new_privs_stays_fixed)
+{
+	if (!self->have_setid)
+		SKIP(return, "cannot create a set-user-ID copy");
+	check(_metadata, variant, self->setid, NO_RAND | NNP, false);
+}
+
+/* The copy's owner has no mapping there, so the set-id bit is ignored. */
+TEST_F(aslr, setid_in_user_namespace_stays_fixed)
+{
+	if (!self->have_setid)
+		SKIP(return, "cannot create a set-user-ID copy");
+	if (!have_userns())
+		SKIP(return, "cannot create a user namespace");
+	check(_metadata, variant, self->setid, NO_RAND | USERNS, false);
+}
+
+TEST_HARNESS_MAIN
-- 
2.47.3

