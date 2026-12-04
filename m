Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392893;
	b=NmgMdS5qTRJk3/rTlfawc00FxvI1fIO8iACmtHXtaA0mmojtV0SaX52bZuX0y709XXTI
	 LhF2UKclDMAsDa+CNgV5TULodteUINpJROoexx2kb2QAbeMnUU2dYao9kIvbcW13QUuSz
	 ijZ2PRLrDqGEHqKUOWm+EV1D6ruqfIzg4JkmzaftrXio4XEeV6BafuVeOc7xDsBYZoBbN
	 /3/eJdjJbfwSdEZ+YjtRAa8bMtZejsFp8+lba7GqmpbqkumLjpqm8sW51xAAtcK9auLbL
	 eqyyEDxyLPbhEYVBMMwSulqvb+A4aqNqR3T6PoYRulVjU/ClGN/a8ZLkuijiVOi+qzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392893;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gbjYqNP8tjt8DfdL7/+xE1kPIDr2+aLgq6a8X7aWNlc=;
	b=N/uvC1969I5oSe/1E50sW3oi9nwrL0LXXbSQFDXd4uDLQ95eUK19vcXIGYp3GH1lAcEV
	 3uXZivEdtXBkaBZMTZoqTcnWysjNKlyfvYRBa9legM11n5HI8dhsYUBaMCmQxGOTB6C2Q
	 q+fhmjtrJJzpBrTglVzkF5GIGiNqCKsQByg70b5j4sOCERj3PWWx3xJKCBmkC/T1lmTCW
	 zM2bGWMZJLgZ/GpCo8hbXSW+CUKAyf4GzCnBDhVeXcWKsgZ1Qrvqbk1jSkMsIp5xCaX8T
	 pQPLFX+dL+ZzT0rgVZGfzoV13b1P7ct8Sl2uSi1yKOVPyUfPShJUterB+cP61zoauqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Is2KSZXS;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2E2606A683
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 14:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2E2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Is2KSZXS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=gb
	jYqNP8tjt8DfdL7/+xE1kPIDr2+aLgq6a8X7aWNlc=; b=Is2KSZXS7Gbr1IseB6
	zT5+6haq2THHwFMsy/NYPKawpCefhEjXyeNSdLA3Sjb6GTTB8E0UejFdavnow9b4
	5yF9GQGPyPgnUBdfttL+qrVN+RYCK3E2WfHWqo9EdS4kbsnMXSICjWRnly/amesc
	TIuGFeA3xPU+5qwGGOTkzPGxo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXf9GgxxJr4so+NQ--.41031S2;
	Fri, 04 Dec 2026 22:01:05 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: brauner@kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org
Subject: [RFC PATCH] xattr: account for existing values on replacement
Date: Fri,  4 Dec 2026 14:01:04 +0000
Message-Id: <20261204140104.834102-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDXf9GgxxJr4so+NQ--.41031S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFyDWFW7JFyUKw1kuw1rJFb_yoWfWryrpw
	srCr90yr15KF1UJ3sxKF47Za1ru3sYyryDWryruw4kZF4akw1xCryIkrW5tF17Zr18Xws0
	qw4qqF95Ww45XaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0c_-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QJ5h2sSx6LoSwAA3y

simple_xattr_set_limited() charges the full new value and one more xattr
before looking up the old value. At the count or size limit this can reject
a replacement even when the resulting xattr count and value size remain
within the limits.

Look up the existing value under the caller's serialization. Reserve a
count only for a new attribute, and reserve only the size increase for a
replacement. Release reservations if setting the xattr fails.

The earlier kernfs limit implementation used the same pre-charge ordering,
so it is unclear whether these limits constrain final stored state or peak
allocation while replacement objects overlap. This RFC proposes final-state
accounting and asks maintainers to confirm the intended semantics. The
sockfs selftest exercises replacement at both configured limits.

The selftest builds, and QEMU runs of the reproducer confirm that
replacements at both limits succeed while new over-limit attributes remain
rejected.

Fixes: 4fbe9e78bb41 ("xattr: move user limits for xattrs to generic infra")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Reproducer and logs (raw files from the same public Gist):
Gist: https://gist.github.com/shaos26/4ba329195592088b956746e37fd15c8a
baseline console: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/9c1c063cba8cb34d4a8d35441f6309136b2da4c4/console-vulnerable.txt
repeat baseline runs: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/a1028b048d6d324bfa111d15d90307128c05d8ab/baseline-console-output.txt
patched console: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/38fa2440b3f44aab3f78abfed4a15002f9372385/console-fixed.txt
kernel config: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/5baa3a59dc612c2e4e456bd215743a771e0c1722/kernel-config.txt
reproducer: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/5015cb28f2f7115bb8ddac71dce19e64a763ccca/poc.c
patch: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/0d27a1b09876c795eabfde5f5503a77208a19983/fix.patch
reproduction instructions: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/627aae274252f5a447233cf695ea67f10dbdbcd4/README.md
build helper: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/5428175835d4db539e4370d66f334d75024d99f4/build-poc.sh
guest init: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/c7ee5cfd3d286a6f6ea21943d371098509200ca8/guest-init.sh
QEMU runner: https://gist.githubusercontent.com/shaos26/4ba329195592088b956746e37fd15c8a/raw/f7945e586bc3d811260a68db5b13d707eba117bd/run-qemu.sh
The reproducer uses an unprivileged process and its own AF_UNIX socket; this is a correctness issue, not a privilege-boundary issue. The helper is shared by sockfs, kernfs, and bpffs, though runtime testing here used sockfs.

 fs/xattr.c                                    | 65 +++++++++++++++----
 .../filesystems/xattr/xattr_sockfs_test.c     | 44 +++++++++++++
 2 files changed, 96 insertions(+), 13 deletions(-)

diff --git a/fs/xattr.c b/fs/xattr.c
index 0705801a62cc5..0aa6948e399cf 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -1511,6 +1511,17 @@ static inline void simple_xattr_limits_dec(struct simple_xattr_limits *limits,
 	atomic_dec(&limits->nr_xattrs);
 }
 
+static inline int simple_xattr_limits_inc_size(struct simple_xattr_limits *limits,
+					       size_t size)
+{
+	if (atomic_add_return(size, &limits->xattr_size) <=
+	    SIMPLE_XATTR_MAX_SIZE)
+		return 0;
+
+	atomic_sub(size, &limits->xattr_size);
+	return -ENOSPC;
+}
+
 static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
 					  size_t size)
 {
@@ -1519,11 +1530,11 @@ static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
 		return -ENOSPC;
 	}
 
-	if (atomic_add_return(size, &limits->xattr_size) <= SIMPLE_XATTR_MAX_SIZE)
-		return 0;
-
-	simple_xattr_limits_dec(limits, size);
-	return -ENOSPC;
+	if (simple_xattr_limits_inc_size(limits, size)) {
+		atomic_dec(&limits->nr_xattrs);
+		return -ENOSPC;
+	}
+	return 0;
 }
 
 /**
@@ -1537,8 +1548,9 @@ static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
  * @flags: XATTR_CREATE, XATTR_REPLACE, or 0
  *
  * Like simple_xattr_set(), but enforces per-inode count and total value size
- * limits for user.* xattrs. Uses speculative pre-increment of the atomic
- * counters to avoid races without requiring external locks.
+ * limits for user.* xattrs. New attributes are charged before insertion;
+ * replacements reserve only any increase in value size. As with
+ * simple_xattr_set(), callers must serialize writes to @xattrs.
  *
  * Return: On success zero is returned. On failure a negative error code is
  * returned.
@@ -1549,22 +1561,49 @@ int simple_xattr_set_limited(struct simple_xattr_cache *cache, struct list_head
 			     size_t size, int flags)
 {
 	struct simple_xattr *old_xattr;
-	int ret;
+	size_t reserved_size = 0;
+	bool reserved_count = false;
+	int old_size, ret;
 
 	if (value) {
-		ret = simple_xattr_limits_inc(limits, size);
-		if (ret)
-			return ret;
+		old_size = simple_xattr_get(cache, xattrs, name, NULL, 0);
+		if (old_size >= 0) {
+			if (flags & XATTR_CREATE)
+				return -EEXIST;
+
+			if (size > old_size) {
+				reserved_size = size - old_size;
+				ret = simple_xattr_limits_inc_size(limits, reserved_size);
+				if (ret)
+					return ret;
+			}
+		} else {
+			if (old_size != -ENODATA)
+				return old_size;
+			if (flags & XATTR_REPLACE)
+				return -ENODATA;
+
+			ret = simple_xattr_limits_inc(limits, size);
+			if (ret)
+				return ret;
+			reserved_size = size;
+			reserved_count = true;
+		}
 	}
 
 	old_xattr = simple_xattr_set(cache, xattrs, name, value, size, flags);
 	if (IS_ERR(old_xattr)) {
-		if (value)
+		if (reserved_count)
 			simple_xattr_limits_dec(limits, size);
+		else if (reserved_size)
+			atomic_sub(reserved_size, &limits->xattr_size);
 		return PTR_ERR(old_xattr);
 	}
 	if (old_xattr) {
-		simple_xattr_limits_dec(limits, old_xattr->size);
+		if (!value)
+			simple_xattr_limits_dec(limits, old_xattr->size);
+		else if (size < old_xattr->size)
+			atomic_sub(old_xattr->size - size, &limits->xattr_size);
 		simple_xattr_free_rcu(old_xattr);
 	}
 	return 0;
diff --git a/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c b/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c
index b4824b01a86df..99bb561ccafbd 100644
--- a/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c
+++ b/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c
@@ -232,6 +232,7 @@ TEST_F(xattr_sockfs, buffer_too_small)
 TEST_F(xattr_sockfs, max_nr_xattrs)
 {
 	char name[32];
+	char value[16];
 	int i, ret;
 
 	for (i = 0; i < SIMPLE_XATTR_MAX_NR; i++) {
@@ -249,6 +250,29 @@ TEST_F(xattr_sockfs, max_nr_xattrs)
 		TH_LOG("Expected ENOSPC for xattr %d, got %s",
 		       SIMPLE_XATTR_MAX_NR + 1, strerror(errno));
 	}
+
+	ret = fsetxattr(self->sockfd, "user.test000", "replacement",
+			strlen("replacement"), 0);
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("replacement at xattr count limit failed: %s",
+		       strerror(errno));
+	}
+
+	ret = fsetxattr(self->sockfd, "user.test000", "replaced",
+			strlen("replaced"), XATTR_REPLACE);
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("XATTR_REPLACE at xattr count limit failed: %s",
+		       strerror(errno));
+	}
+
+	ret = fgetxattr(self->sockfd, "user.test000", value, sizeof(value));
+	ASSERT_EQ(ret, (int)strlen("replaced"));
+	value[ret] = '\0';
+	ASSERT_STREQ(value, "replaced");
+
+	ret = fsetxattr(self->sockfd, "user.overflow", "v", 1, 0);
+	ASSERT_EQ(ret, -1);
+	ASSERT_EQ(errno, ENOSPC);
 }
 
 /*
@@ -286,6 +310,26 @@ TEST_F(xattr_sockfs, max_xattr_size)
 		TH_LOG("Expected ENOSPC when exceeding size limit, got %s",
 		       strerror(errno));
 	}
+
+	ret = fsetxattr(self->sockfd, "user.big1", "B", 1, 0);
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("shrinking an xattr at the size limit failed: %s",
+		       strerror(errno));
+	}
+
+	value = malloc(XATTR_SIZE_MAX);
+	ASSERT_NE(value, NULL);
+	memset(value, 'C', XATTR_SIZE_MAX);
+	ret = fsetxattr(self->sockfd, "user.big1", value, XATTR_SIZE_MAX,
+			XATTR_REPLACE);
+	free(value);
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("growing an xattr to the size limit failed: %s",
+		       strerror(errno));
+	}
+
+	ret = fgetxattr(self->sockfd, "user.big1", NULL, 0);
+	ASSERT_EQ(ret, XATTR_SIZE_MAX);
 }
 
 /*
-- 
2.34.1

