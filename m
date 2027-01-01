Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806032;
	b=XLOIS4gGN8tsay7qZ32Pd8H6rktEE6iALZm+Vp3BdTQONK3nXNMMmb1qnrtrFm+7gVpI
	 B9UHypJv3363EbfaiG2ajEcmnpRmGRzgdDZHd4TvqLB2dqS7dZ37sxusBgW3XxgL17MD9
	 AIjJx/OHXfszGg/AKCh/5IFgbsswx9r0mAYXbRNq+E3ImRMQgGn8C60x+GKcCB2N4nO9k
	 40ocEkQvpGWL7V/rul/l+nhbNLhTfjbinEkmdmo4HIFJ8cMpMfK3iyhrGitdReOVc6Gck
	 rfXCK9yezkDer/y76gJEmzcj96WmPSTSfgZeRrzvFW41rHXXs7l55jKPFtkLhY8ONpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=s6+S8u4LNg5wq791Y6R/3bsCOrtfnVegqRPOopEpdtI=;
	b=2F6Rb3M6Fss0K0RMTSsVJuJg3BbakpVcroZx21KEh/sd53k5y5gGiZ+C7pWJoYKgm7JQ
	 z4YL92iZMqtuBDJptJIFKnlpG8Nplya1SdgkyuskCAaNAXAD5O5FVMiAIprQCaKjXmPJ0
	 H284B1h/2re1Za4kujAATHaZFAF9sOOM5W8JTELhdIDkzKMeM8RHr/2DLBzaW63jm7o4j
	 KCmOeWBTv6IQw+roFfN6NYyjdPN7skbi66OCljYJQqa7HK6Mc67tb8Sz2RPzQRdZtkaEK
	 6H6LV/yJdiAFP8O4Joy/UOrmxY/iueMnkcmEhE1vcZz4PiFjqhUHKFsjoh21VF12CBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVHK5fUw;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79B9606A685
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 12:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B79B9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVHK5fUw
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f77259413aso45214895ad.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 04:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806031; x=1799410831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s6+S8u4LNg5wq791Y6R/3bsCOrtfnVegqRPOopEpdtI=;
        b=fVHK5fUwZAZZtqtQLlcM9/sANCpCuV41PJijhawxVGHwXkCw0glzHGKRgvHh+nMOUf
         24y8pVf43MyhL3OAH3NwCqqaXc90GROzn2vCEwVLxpCyExq97jv6z0QipxI68mudbohm
         Rf6+oeYsCMtjjeiDbkTFWx9sJrQAQAUEZ49nhWnKKkc6VH1SYKIpaENH5p7ywV4USyZt
         H7bcDst/lXOiNJklIZtfI8MHvp/SDq+tccUzSH48LIzIwO3epODCZdpWNAj5RBBBczJk
         skdcF+ExxftH9ae9N1Qn8QKaUK96RShMmz/dfA6RDXSIeR/NBpf6XKGql3pAZzHqxpVf
         oXoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806031; x=1799410831;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s6+S8u4LNg5wq791Y6R/3bsCOrtfnVegqRPOopEpdtI=;
        b=0jyrSDTPh0lDnc8rxRBlCNkb+wMTr5xRgsPzFabgybIbian4Me6VAKFzzdVNPbQGsG
         FRtFU+73ZjgFG1SjRht6fflzYeek5n3yHp1GlJ3nGBLdKCTO31DQAH4L/ZDwB4XUrfrn
         aSSpL1qCCobDtfQkMd1NjjDlTSixmN5jWyJD3J84t6twq3FQ0keiI+yVMSmJSSHPduWS
         1yi1U7pQ59Qlxdvnp+3Mw0Ydxl1TjXhFafItd4Ra88R4VP8iCdJMxvqXV6SN5FcsNZTC
         0oScA/eSlDYYm1MjZl8HZ/LqoCAo0mlZdDBNF2jmF16neSIoz3bXijaTZpL4m7HsynVP
         qLrg==
X-Forwarded-Encrypted: i=1; AL+hErHx8uzacLMsa2sNE1MerdI2SvHHwyL2uoG0m3/mpGrEQvf+5217T2pHkvCxVHr35RuFmKbbQJlxU/q6ZEtf@vger.kernel.org
X-Gm-Message-State: AB4q+uHZSjI363qYFLhO94N6NJF98z9bXeDAeMGb4y8mJhpfzZvIuCPY
	lNtvXsfZSxgWtirJNIcuowANIHm2pcEN+vK6AtjU9htT28rOyO6OHTf2
X-Gm-Gg: AZFdTZfxxqTHQc3BkN5xSv5/qZ31KWnrheoC9fr9fQqUvIlnFlcwK3R0i3P3MP1Nwoy
	nLzZcaoD7BcN8lpCbpgntC++EME/a0tcJn8fXbL+dPOKA8EWxaCjSC2sctQMcEo7nuTwFMDDp+k
	VBs3kmuw4Dbz8c6BTHoUdE4LzMcekc2z4ixGdXfLRm8AaxTn2AVFGBA6hdsIDllM9GUdxSgtXwn
	vAIaaBwQUfCgIUEamh8vI7gF+AGlcNEJK2LdDjtwBQvNHCW7P30xdX5ekqZd5quW+pIA+WenP0A
	OwE8N72mBBR3Np2BaqlMDwAMehLbsQLfZ/1z78yg0lb9Tb9X3TiFACnEkke3Dz2ewb/y1ISEY5S
	0eIrLI1AGRY7mueH0r8cq7OW6jSGyeFK9oQcxIFjz3VAvVW0JA34Bbd2ecwDQ0Zy1OfQET9yzMr
	kJK0Styhd7a3fLUj+8LdvzX3K4DbyC72TEMp4BSXLLYKNGgo3aExqtymwP/cv4NTASi8Gnn6Sl7
	YS+eQ026a7wdEB56Tyz86aroq71RTea+S2oWJ11ECLzwo+L6tOXEci3w8sdqQWWDmEAXmYdDta8
	q877hXKAs4ugtHs8J83DRVFgKO83He6owG3QSNE7aHeCQRrYUDDcoA==
X-Received: by 2002:a17:903:41c3:b0:2f7:6f9b:752b with SMTP id d9443c01a7336-2f77239e32bmr257251635ad.61.1798806030901;
        Fri, 01 Jan 2027 04:20:30 -0800 (PST)
Received: from [172.25.0.2] ([112.10.199.210])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm268752425ad.1.2027.01.01.04.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:20:30 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Cc: brauner@kernel.org,
	jack@suse.cz,
	thnkslprpt@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/filesystems: Check statx and fstatat flags on empty paths
Date: Fri, 01 Jan 2027 12:20:27 +0000
Message-ID: <179880602734.956373.2029803639238186702@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Commit 675308db518e ("fs/stat: reject invalid flags for empty paths")
fixed statx() and fstatat() accepting unsupported flags when they could
use the file descriptor directly.

Exercise both an empty string and a NULL pathname on a real directory
fd. Check that AT_EMPTY_PATH alone succeeds and that adding
AT_SYMLINK_FOLLOW fails with EINVAL. Use the raw system calls so libc
cannot redirect fstatat() to statx() or assume a non-NULL pathname.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Both tests passed on x86-64 under QEMU on mainline (19ccdec18fd3)
and linux-next (742bc5bf1c12).

With only 675308db518e reverted on mainline, the same binary failed
both tests: statx() and newfstatat() returned 0 for the invalid flags
with both "" and NULL.

 .../testing/selftests/filesystems/.gitignore  |  1 +
 tools/testing/selftests/filesystems/Makefile  |  2 +
 .../selftests/filesystems/stat_empty_path.c   | 51 +++++++++++++++++++
 3 files changed, 54 insertions(+)
 create mode 100644 tools/testing/selftests/filesystems/stat_empty_path.c

diff --git a/tools/testing/selftests/filesystems/.gitignore b/tools/testing/selftests/filesystems/.gitignore
index fb4e903fe8..e5a9ee5326 100644
--- a/tools/testing/selftests/filesystems/.gitignore
+++ b/tools/testing/selftests/filesystems/.gitignore
@@ -6,2 +6,3 @@ fclog
 anon_inode_test
+stat_empty_path
 kernfs_test
diff --git a/tools/testing/selftests/filesystems/Makefile b/tools/testing/selftests/filesystems/Makefile
index c2b3fa98a6..13f825bcd0 100644
--- a/tools/testing/selftests/filesystems/Makefile
+++ b/tools/testing/selftests/filesystems/Makefile
@@ -12,2 +12,4 @@ LOCAL_HDRS += wrappers.h freeze/loop_util.h
 
+TEST_GEN_PROGS += stat_empty_path
+
 include ../lib.mk
diff --git a/tools/testing/selftests/filesystems/stat_empty_path.c b/tools/testing/selftests/filesystems/stat_empty_path.c
new file mode 100644
index 0000000000..36d3e83dd6
--- /dev/null
+++ b/tools/testing/selftests/filesystems/stat_empty_path.c
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Check flag validation on the AT_EMPTY_PATH fd fast paths. */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+static void check_flags(struct __test_metadata *_metadata, const char *path)
+{
+	const int bad_flags = AT_EMPTY_PATH | AT_SYMLINK_FOLLOW;
+	struct statx stx;
+#ifdef SYS_newfstatat
+	const int nr = SYS_newfstatat;
+	struct stat st;
+#elif defined(SYS_fstatat64)
+	const int nr = SYS_fstatat64;
+	struct stat64 st;
+#endif
+	int fd;
+
+	/* AT_FDCWD would take the pathname lookup path. */
+	fd = open(".", O_PATH | O_DIRECTORY);
+	ASSERT_GE(fd, 0);
+
+	ASSERT_EQ(0, syscall(SYS_statx, fd, path, AT_EMPTY_PATH, STATX_TYPE, &stx));
+	EXPECT_EQ(-1, syscall(SYS_statx, fd, path, bad_flags, STATX_TYPE, &stx));
+	EXPECT_EQ(EINVAL, errno);
+
+#if defined(SYS_newfstatat) || defined(SYS_fstatat64)
+	ASSERT_EQ(0, syscall(nr, fd, path, &st, AT_EMPTY_PATH));
+	EXPECT_EQ(-1, syscall(nr, fd, path, &st, bad_flags));
+	EXPECT_EQ(EINVAL, errno);
+#endif
+	close(fd);
+}
+
+TEST(empty_string)
+{
+	check_flags(_metadata, "");
+}
+
+TEST(null_path)
+{
+	check_flags(_metadata, NULL);
+}
+
+TEST_HARNESS_MAIN
-- 
2.47.3

