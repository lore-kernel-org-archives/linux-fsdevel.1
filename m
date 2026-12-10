Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911428;
	b=2yqybdBTyvW/g7QUibHZtDFOK86aEK3TJF9ZsclCwNOtHU7X0jsi+1adCBrTS101ZwTZ
	 GwMwqBHdd6XqPst+5DW4fuLjKMxI1cMBjT3vBTqiGHBMMLWbGNsowfzCpjiU4zwVPu4Nb
	 lg8tHu7KKQbYq+na+7y4NmgjntaFhXjQN2O61+Nsqq9yBfa52vfCC3W1S21dKZos8Ay/n
	 q2U4ttY5+BbD2WIjx7n3WLhUj1byFE/pqElZPbi7kUNztMJrT3d0tYFC2Okp9+rnvX8+w
	 461j8UouNB6NA2QTozUeDxLAIsLAkCqindw3LjaYWDkfglNFDz2qu1x8ZbaXPzPy7oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911428;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lgOmYm78JCH31bYPenPSDU344hOvvRnJZxZuSX/HrwA=;
	b=KKuAY8XVip510mrOyQMzXjz2yU5W7rvqTzjfJk7z9EKgPUN/Xeeqw22siGJv9yqPLiMZ
	 FRfBF8pQIav/5a/RGsQ1Z7CNmytBiDpUTbRQCxXmS8TvyLDsu5Od6UFd5M7hh3fWSAYBW
	 o+/MNrtoc/rN9ABWhz8OReAgIVSEe8lx3GPIIUQS1JAqh1k0brGN26ie5AFnrRZsKwEwO
	 YbTHPLwaZ6icwjuhJ5E6f/tCHELu/MTkzQQ30X2vGQ7dPSmK/PHKwJ+KdNone4ExSpHLH
	 mvI4WhnFI3gEpDs5cMNn+ySmA0duYQXsE/tWGAU1zYts6+Hy6VerslDNRB3JxzhEfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyCvoPi7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F230606A32F
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyCvoPi7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19991F00A04;
	Thu, 10 Dec 2026 14:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911428;
	bh=lgOmYm78JCH31bYPenPSDU344hOvvRnJZxZuSX/HrwA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TyCvoPi7g0Vvv1MhqBcSjDCUVNA/SijzKoa52BwuGjPaWguEg99nzZqJ4Vf/bviaU
	 OP/S5DAk7s9+mlU8ScAGJiMgCtAWMCIDftycWCCPavUR8j4ccJcQVbT8Wmth2Lq/Te
	 0aUpLROT4l998spmGSWk6jk08xn/fas3EoKGiewmuzNGf3ARnPkCcrMohW00SHTvFK
	 tyJZ6BdcMZ6QxNElTdnajINJ9gVBCGKjknuwGOwZXfArv06PpXgTyWZeD12wPaAz3e
	 ZouvjyHYNLAgCLX8HONw2SxFTqrRMKhYDEODsb0SCxSIQt81etQNrAEJxs5ZplNW0X
	 5OX+unHpCo4ZQ==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:46 +0100
Subject: [PATCH 32/32] selftests/filesystems: check where a directory read
 to its end is parked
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-32-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5959; i=brauner@kernel.org;
 h=from:subject:message-id; bh=KKNRVnbZde0YjyrJVcAHgzyd5efF1S/S3z17zvkEqFE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrEDJEfz8n7cTcDHEJ3eKYv3tEturTr/tUPkg
 j4yc+eV6ROJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqxAwAKCRCOsFbVPuyx
 LWQlD/9hJ5QQheVMwEe15YZVk47uCQniIT6dxL3ySLt9Xv3ELOVA02Nf3CGkU06UHmssxomjXdp
 5X0Da/HWnpO4MGjv4vtJVnI+EnmrLxG9DsCEvB+yPu0wOR46MX75xDXvfp41ZU1j2WEwPTVLo89
 UeMOVA+O0ts5u78B3mbTE9pAvsm2Yq+fFLvGNfgeC9lo3tkPqxRq/FJfCXk1p1jXyAgr2kyYaeZ
 HZ9ordDBQPQ3uqKooJxEkWq8HgsmWIpOp+U5/2fXycv9eLWDe1Msb/lC+zILwKTPSrTpRXuCVL8
 slD6HmcZhrCFqJb0nzkpjQFOSyWsbEzEUWVBrc6JyXitj/cFO0yM8UHOJLLon3WoDis4aCvrocd
 a3jU2EgQIgrqtejldOrHYf2T0asdYdJo5ktidhbni3tFc7SLkeoH6hNGhOKVzfLxr21b/EfoeAb
 zSBGqwpqwd2dE4atGC8cytVuC5i3ufj88fMPyqcseUkMSpZX9JUlui7gp3J7d5iEzVYmOlstE+C
 nbu8GTNfVKRtgJzipcpich6AIWUPWhhWR4+q+zszgzPJF2BxVpAaBVbQau5CgAksVED9Ea/sSWy
 83eszKt4ATlXSgw4TtnIcMcSRLGGpdrHR8hLsnR0R7ndVwy0bt8ig4YUkTMenqjUPcvIvPxBGRq
 DlfLTJz2dAisFIw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A directory that was read to its end is parked at dir_eof_pos(). Check:

- that the last entry and telldir() say INT_MAX on tmpfs, procfs and
  sysfs

- that a seek to it from the start ends the listing and a rewind brings
  it back

- that seekdir() to what telldir() said at the end works through a
  directory stream

- and that /proc goes on with the pids from a position between its
  entries and its pids.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 .../selftests/filesystems/readdir_eof_test.c       | 167 +++++++++++++++++++++
 1 file changed, 167 insertions(+)

diff --git a/tools/testing/selftests/filesystems/readdir_eof_test.c b/tools/testing/selftests/filesystems/readdir_eof_test.c
index babfd998a95a..f67c18f49ec9 100644
--- a/tools/testing/selftests/filesystems/readdir_eof_test.c
+++ b/tools/testing/selftests/filesystems/readdir_eof_test.c
@@ -8,10 +8,12 @@
 #include <dirent.h>
 #include <errno.h>
 #include <fcntl.h>
+#include <limits.h>
 #include <sched.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #include <unistd.h>
 #include <sys/mount.h>
 #include <sys/stat.h>
@@ -22,6 +24,9 @@
 /* enough for a read with a small buffer to need many calls */
 #define NR_FILES	600
 
+/* where tmpfs, procfs and sysfs park a directory read to its end */
+#define END_POS		((off_t)INT_MAX)
+
 struct listing {
 	int nr;
 	char names[NR_FILES + 8][24];
@@ -173,6 +178,63 @@ TEST_F(readdir_eof, tell_at_the_end)
 	EXPECT_EQ(self->again.nr, self->first.nr);
 }
 
+TEST_F(readdir_eof, end_position)
+{
+	ASSERT_EQ(LIST(self->dfd, &self->first), 0);
+	ASSERT_EQ(self->first.nr, NR_FILES + 2);
+
+	/* the last entry and telldir() say where the end is */
+	EXPECT_EQ(self->first.offs[self->first.nr - 1], END_POS);
+	EXPECT_EQ(lseek(self->dfd, 0, SEEK_CUR), END_POS);
+}
+
+TEST_F(readdir_eof, seek_to_the_end)
+{
+	ASSERT_EQ(LIST(self->dfd, &self->first), 0);
+
+	/* seekdir() to the end from the start */
+	ASSERT_EQ(lseek(self->dfd, 0, SEEK_SET), 0);
+	ASSERT_EQ(lseek(self->dfd, END_POS, SEEK_SET), END_POS);
+	EXPECT_EQ(GETDENTS(self->dfd), 0);
+	EXPECT_EQ(GETDENTS(self->dfd), 0);
+	EXPECT_EQ(lseek(self->dfd, 0, SEEK_CUR), END_POS);
+
+	ASSERT_EQ(lseek(self->dfd, 0, SEEK_SET), 0);
+	ASSERT_EQ(LIST(self->dfd, &self->again), 0);
+	EXPECT_EQ(self->again.nr, NR_FILES + 2);
+}
+
+TEST_F(readdir_eof, dir_stream)
+{
+	struct dirent *d;
+	long end;
+	DIR *dir;
+	int fd, nr = 0;
+
+	fd = dup(self->dfd);
+	ASSERT_GE(fd, 0);
+	dir = fdopendir(fd);
+	ASSERT_TRUE(dir != NULL);
+
+	errno = 0;
+	while (readdir(dir))
+		nr++;
+	ASSERT_EQ(errno, 0);
+	ASSERT_EQ(nr, NR_FILES + 2);
+	end = telldir(dir);
+
+	/* seekdir() to what telldir() said at the end, after a rewind */
+	rewinddir(dir);
+	ASSERT_TRUE(readdir(dir) != NULL);
+	seekdir(dir, end);
+	errno = 0;
+	d = readdir(dir);
+	EXPECT_TRUE(d == NULL);
+	EXPECT_EQ(errno, 0);
+	EXPECT_EQ(lseek(fd, 0, SEEK_CUR), END_POS);
+	closedir(dir);
+}
+
 TEST_F(readdir_eof, shared_with_a_dup)
 {
 	int fd;
@@ -208,4 +270,109 @@ TEST_F(readdir_eof, removed_directory)
 	close(fd);
 }
 
+/* Read @fd to its end. Returns the number of entries, looks for @name. */
+static long read_to_end(int fd, char *buf, size_t bufsz, off_t *last,
+			const char *name, bool *found)
+{
+	struct dirent64 *d;
+	long ret, pos, nr = 0;
+
+	for (;;) {
+		ret = syscall(__NR_getdents64, fd, buf, bufsz);
+		if (ret < 0)
+			return ret;
+		if (!ret)
+			return nr;
+		for (pos = 0; pos < ret; pos += d->d_reclen) {
+			d = (struct dirent64 *)(buf + pos);
+			if (name && !strcmp(d->d_name, name))
+				*found = true;
+			*last = d->d_off;
+			nr++;
+		}
+	}
+}
+
+/* directories that had no end position of their own */
+FIXTURE(readdir_eof_pseudo) {
+	int dfd;
+	char buf[32768];
+};
+
+FIXTURE_VARIANT(readdir_eof_pseudo) {
+	const char *path;
+};
+
+/* procfs, a generic directory */
+FIXTURE_VARIANT_ADD(readdir_eof_pseudo, proc_net) {
+	.path = "/proc/self/net",
+};
+
+/* procfs, its entries and then the pids */
+FIXTURE_VARIANT_ADD(readdir_eof_pseudo, proc) {
+	.path = "/proc",
+};
+
+/* kernfs */
+FIXTURE_VARIANT_ADD(readdir_eof_pseudo, sysfs) {
+	.path = "/sys/kernel",
+};
+
+FIXTURE_SETUP(readdir_eof_pseudo)
+{
+	self->dfd = open(variant->path, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	if (self->dfd < 0)
+		SKIP(return, "%s: %s", variant->path, strerror(errno));
+}
+
+FIXTURE_TEARDOWN(readdir_eof_pseudo)
+{
+	if (self->dfd >= 0)
+		close(self->dfd);
+}
+
+TEST_F(readdir_eof_pseudo, end_position)
+{
+	off_t last = 0;
+
+	ASSERT_GT(read_to_end(self->dfd, self->buf, sizeof(self->buf), &last,
+			      NULL, NULL), 2);
+	EXPECT_EQ(last, END_POS);
+	EXPECT_EQ(lseek(self->dfd, 0, SEEK_CUR), END_POS);
+}
+
+TEST_F(readdir_eof_pseudo, seek_to_the_end)
+{
+	off_t last = 0;
+
+	ASSERT_EQ(lseek(self->dfd, END_POS, SEEK_SET), END_POS);
+	EXPECT_EQ(read_to_end(self->dfd, self->buf, sizeof(self->buf), &last,
+			      NULL, NULL), 0);
+	EXPECT_EQ(lseek(self->dfd, 0, SEEK_CUR), END_POS);
+
+	ASSERT_EQ(lseek(self->dfd, 0, SEEK_SET), 0);
+	EXPECT_GT(read_to_end(self->dfd, self->buf, sizeof(self->buf), &last,
+			      NULL, NULL), 2);
+}
+
+/* /proc lists its pids from 256 on, after its own entries */
+TEST(proc_pids_behind_the_entries)
+{
+	char buf[32768], pid[16];
+	bool found = false;
+	off_t last = 0;
+	int fd;
+
+	fd = open("/proc", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	if (fd < 0)
+		SKIP(return, "/proc: %s", strerror(errno));
+	snprintf(pid, sizeof(pid), "%d", getpid());
+
+	/* a position between the two still gets the pids */
+	ASSERT_EQ(lseek(fd, 255, SEEK_SET), 255);
+	EXPECT_GT(read_to_end(fd, buf, sizeof(buf), &last, pid, &found), 0);
+	EXPECT_TRUE(found);
+	close(fd);
+}
+
 TEST_HARNESS_MAIN

-- 
2.53.0

