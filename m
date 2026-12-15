Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344089;
	b=GlSP1dbXYRWyaPzWAJ/+R1evp17vx3TbuCNMTZgtRO80ywij40lz1gMQnJjPLSR9CSRI
	 g5TuK8lL7c8xvLixCtgr6ZIyjuShtDztkfZ+Xs2YIeRCaoL8ATBCcfB+WwOlSjwd13muu
	 wSfsXwtOPcuXPchJXLg4qBHb+lUTf6cH5M3L8Rz3mqA7bhIpfuft7NB3LjZcU9/CUwZmq
	 o2zhw+mAntkj3p60+dwaJvE3jditl9bLJyvZOkvC0LIe1F2k6QpGX0t/tzajD2ZaXQ8rl
	 8AftZcziH5l04dlYNiavANBuf6JrlTrMMwqJcOxwnlETzPA97YpyK7zDK5Qmp8qorjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344089;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rhV2NNTsX9de2I7i5jQxN6AkUdotN6N+FC49J0kucfw=;
	b=qgXyhb3ZYI1na+wAk3m0m0HDf/210+9nZZknd/r+TDY9Dg8sCZZiG8wF0DOebxoQJvok
	 tCYGtKI3r7UHwMidX1eW+Kvu6hL1gMJumE5k4sqgGOOMy3Rv+3dJ4Ty//mryGIUSPRbph
	 ieQk2CUezq2UtXgbrnYM3K3x+tvbg/3jtCCAUxsg5KPRjDG29yFrPC3bVotypfrpP7mU9
	 KwSyo++m1FKdxAKjxeb2Q0NCs92M3Wo8Hf5/eWD7xzlIbn5HiNSStp65DBzQZmZm1p/iU
	 HJskBBxbGRVSlRCuqOIAq6P31p1PCL4fmpuHTCvR/CdIi7IyIdCG84FgBO8axwsCnpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Nf+aQMs1;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89643606A322
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 14:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89643606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Nf+aQMs1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rh
	V2NNTsX9de2I7i5jQxN6AkUdotN6N+FC49J0kucfw=; b=Nf+aQMs1/5saucp9oh
	lecXCPI28ioM4p2zOV9fH/13Vj8Daz+nTvRO/BLGEnOkldXR0OolaGoAsXJWohoF
	AJgdk7Bmty+m2yIybDBSH6ZVPTu2tt+UEjqjV2dY3/7xvM2E4miHV0xy2yFeyrY0
	DXhaJB9XzOioWn8fwY3oATdPM=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgAnVXlDSyFr6QHyKg--.31371S2;
	Tue, 15 Dec 2026 22:14:28 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] fs: reject O_CREAT with O_EMPTYPATH
Date: Tue, 15 Dec 2026 22:14:27 +0800
Message-ID: <20261215141427.3978374-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:PCgvCgAnVXlDSyFr6QHyKg--.31371S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxArW7Gr47tryUZw1DCw4kJFb_yoW5ur48pF
	WkC3WYya1DKF4UZr4vyF1vqayIgrnxJ3yDt3Z5Zas0vF43KF17XF1SyF1YvFyagr4Yv3ya
	vayxXr1UW3y8CF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jya09UUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8QUHDmshS0WYRgAA3n

fs: reject O_CREAT with O_EMPTYPATH

An empty pathname resolves an existing object pinned by the supplied
descriptor.  Combining it with O_CREAT leaves namei without a containing
directory for the sticky-directory creation checks.  This allows
O_EMPTYPATH|O_CREAT to bypass fs.protected_regular and
fs.protected_fifos.

O_CREAT cannot create anything through an empty pathname.  Reject the
combination while constructing open flags so openat(2), openat2(2), and
internal callers all fail with -EINVAL before path resolution.

Fixes: 31cf44efa6df72a524b40adefb80539f3a4e13ba ("vfs: add O_EMPTYPATH to openat(2)/openat2(2)")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
The patch was prepared with assistance from DeepSeek.

Reproducer and logs:
https://gist.github.com/ForestHYS/6d050d49c51aacae796f7665ba2e1be6
https://gist.githubusercontent.com/ForestHYS/6d050d49c51aacae796f7665ba2e1be6/raw/89e4bced6145bbd92693cbb6bb99d60239b50668/console-output.txt
https://gist.githubusercontent.com/ForestHYS/6d050d49c51aacae796f7665ba2e1be6/raw/89e4bced6145bbd92693cbb6bb99d60239b50668/kernel-config.txt
https://gist.githubusercontent.com/ForestHYS/6d050d49c51aacae796f7665ba2e1be6/raw/89e4bced6145bbd92693cbb6bb99d60239b50668/poc.c

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
- Kernel: Linux 7.4.0-rc7, x86-64, built out of tree.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: openat(2) and openat2(2) accepted O_EMPTYPATH|O_CREAT for
  a protected regular file, while a pathname O_CREAT returned EACCES.
- Patched: both calls returned EINVAL; ordinary O_EMPTYPATH reopens and
  normal pathname permission checks retained their previous behavior.

diff --git a/fs/open.c b/fs/open.c
index bb484b073..b4c1479f8 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -1261,6 +1261,15 @@ inline int build_open_flags(const struct open_how *how, struct open_flags *op)
 	if ((how->resolve & RESOLVE_BENEATH) && (how->resolve & RESOLVE_IN_ROOT))
 		return -EINVAL;
 
+	/*
+	 * An empty pathname always refers to an existing object.  O_CREAT cannot
+	 * create anything and would leave sticky-directory creation checks
+	 * without a containing directory.
+	 */
+	if ((flags & (O_EMPTYPATH | O_CREAT)) ==
+	    (O_EMPTYPATH | O_CREAT))
+		return -EINVAL;
+
 	/* Deal with the mode. */
 	if (WILL_CREATE(flags)) {
 		if (how->mode & ~S_IALLUGO)
diff --git a/tools/testing/selftests/filesystems/openat2/emptypath_test.c b/tools/testing/selftests/filesystems/openat2/emptypath_test.c
index be37ccba5..4e703b86b 100644
--- a/tools/testing/selftests/filesystems/openat2/emptypath_test.c
+++ b/tools/testing/selftests/filesystems/openat2/emptypath_test.c
@@ -74,4 +74,19 @@ TEST_F(emptypath, reopens_opath_fd)
 	close(fd);
 }
 
+TEST_F(emptypath, create_rejected)
+{
+	int fd = openat(self->opath_fd, "",
+			O_RDONLY | O_CREAT | O_EMPTYPATH, 0400);
+
+	if (fd >= 0)
+		close(fd);
+	ASSERT_LT(fd, 0) {
+		TH_LOG("O_EMPTYPATH|O_CREAT unexpectedly succeeded");
+	}
+	EXPECT_EQ(errno, EINVAL) {
+		TH_LOG("expected EINVAL, got %s", strerror(errno));
+	}
+}
+
 TEST_HARNESS_MAIN

