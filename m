Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.31.204.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021027;
	b=oQG5onWGMlXvyvSZgt0K51d9ZNJE8+h+mfZ6WZzcdq8P7HtQpSuynryZrEauTQltdqLL
	 ZfOyHgh0GhDwkYgA40u/xjgZ8X20ixrZ5lMIdWqXlOExZu/jsF6fIyZMDM2hlSedI4hrw
	 lFQmDlEObuP5Mb0/2pGTWFdGiOT17fTVTjet20QRayMCv97m9HAHm9sgQRn7ILNlDb2rR
	 oeEnZU1b+hZu2MRkKto3IYBwLJphIVndi6anftHuBimbRDq3oFt5oDqBPbRzz7J3byEbv
	 KozavJ1Y44NJTWiHAf10jod6L/qbteUj5TQT3VMj45LPFeuDRt6gh2LDAlkzh7PBQCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021027;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spamd-Bar:X-Rspamd-Queue-Id:X-Spam-Status;
	bh=GNitGvh6IWK5lo3H4yp31fJmsYYiJxBg2e2jzYLi5Os=;
	b=oZah08aamgusMK5r2CE57ZWXjDzg4+t0hntZyv3dN1KsVgUusZPToqXecPHU7Oa6xlZ+
	 R+vlSD4n/yCChT1o0jna17p7tXXg3bPs+2lgzxeI+Z+5/Es6NGbPDzGm5EcSh/Ered/CN
	 DgqZ2F5c/B+3sAFKAh444lis7SE/yVDD57RPmYVDc0kaWjknneDcwsjUSXxJLO3/JqtNr
	 Xrk6w3gLbbQy+hNmwB84LyzdrBqqSLwAy4KjoRjYiYbq52iHBufEjiKm+R38EGkghGmxB
	 rpFtH4oPTasy3993TTPxp0IQYz+989y+10KJpFJMloSK1kkihS5NUUaxT1BCvioYWHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nic.cz;
	spf=pass smtp.mailfrom=nic.cz;
	dkim=pass header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256 header.s=default header.b=pvjyv0tb;
	arc=none smtp.remote-ip=217.31.204.67
Received: from mail.nic.cz (mail.nic.cz [217.31.204.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7FC606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 20:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nic.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nic.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256 header.s=default header.b=pvjyv0tb
Received: from yumeko (unknown [IPv6:2a02:e98:80:1610:aef2:3cff:fea2:5ecb])
	by mail.nic.cz (Postfix) with ESMTPSA id A32271C0D9C;
	Fri, 11 Dec 2026 21:30:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nic.cz; s=default;
	t=1797021020;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GNitGvh6IWK5lo3H4yp31fJmsYYiJxBg2e2jzYLi5Os=;
	b=pvjyv0tbba4QT9YfKhwsSDpyO2A8yOowzP8PfPTotfmmq0zUePqf2obs0akya3FORLQxw8
	ImyWRIfYgNuMUJf2RKdQbR5KFap0sN2UN/F+qni1LoN78J7akdkJQrdwQ0QWFMaWoEdFC7
	Tevq8NZdLKD+n/5HND3nnu+FrlAT7fA=
Authentication-Results: mail.nic.cz;
	auth=pass smtp.auth=erin.kalouskova@nic.cz smtp.mailfrom=erin.kalouskova@nic.cz
From: =?UTF-8?q?Erin=20Kalouskov=C3=A1?= <erin.kalouskova@nic.cz>
To: Christian Brauner <brauner@kernel.org>,
	viro@zeniv.linux.org.uk,
	jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org,
	=?UTF-8?q?Erin=20Kalouskov=C3=A1?= <erin.kalouskova@nic.cz>
Subject: [PATCH] fs: introduce explicit STATMOUNT_BY_NS_FD flag
Date: Fri, 11 Dec 2026 21:29:00 +0100
Message-ID: <20261211202902.344975-2-erin.kalouskova@nic.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211202902.344975-1-erin.kalouskova@nic.cz>
References: <20261210-behandelbar-skifahren-gesegelt-b6f675f6e8c9@brauner>
 <20261211202902.344975-1-erin.kalouskova@nic.cz>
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
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [4.56 / 16.00];
	BAYES_SPAM(3.10)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	R_MIXED_CHARSET(0.56)[subject];
	MIME_GOOD(-0.10)[text/plain];
	ASN(0.00)[asn:24641, ipnet:2a02:e98::/32, country:CZ];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RCVD_COUNT_ZERO(0.00)[0];
	DKIM_SIGNED(0.00)[nic.cz:s=default];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	LOCAL_OUTBOUND(0.00)[];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: mail
X-Rspamd-Action: no action
X-Spamd-Bar: ++++
X-Rspamd-Queue-Id: A32271C0D9C

When mnt_ns_fd is set to zero, listmount / statmount treat this as if
mnt_ns_fd was unsed and proceeded to use current context's mount
namespace.

Flag LISTMOUNT_BY_NS_FD introduced in this patch (and
STATMOUNT_BY_NS_FD, which are the same) explicitly requests use of the
mnt_ns_fd.

If this flag is set, mnt_ns_id has to be non-zero.

This flag is for statmount in conflict with STATMOUNT_BY_FD, as they
both share the same field.

Signed-off-by: Erin Kalousková <erin.kalouskova@nic.cz>
Suggested-by: Christian Brauner <brauner@kernel.org>
---
 fs/namespace.c                                |  69 ++++--
 include/uapi/linux/mount.h                    |   2 +
 .../filesystems/statmount/listmount_test.c    |   6 +-
 .../filesystems/statmount/statmount.h         |  35 ++-
 .../filesystems/statmount/statmount_test.c    |  13 +-
 .../filesystems/statmount/statmount_test_ns.c | 230 +++++++++++++++++-
 6 files changed, 308 insertions(+), 47 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 229b9be6d610..b87357b2afc8 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6147,7 +6147,12 @@ static int copy_mnt_id_req(const struct mnt_id_req __user *req,
 	if (flags & STATMOUNT_BY_FD) {
 		if (kreq->mnt_id || kreq->mnt_ns_id)
 			return -EINVAL;
-	} else {
+	}
+	else if (flags & STATMOUNT_BY_NS_FD) {
+		if (kreq->mnt_ns_id)
+			return -EINVAL;
+	}
+	else {
 		if (kreq->mnt_ns_fd != 0 && kreq->mnt_ns_id)
 			return -EINVAL;
 		/* The first valid unique mount id is MNT_UNIQUE_ID_OFFSET + 1. */
@@ -6157,35 +6162,46 @@ static int copy_mnt_id_req(const struct mnt_id_req __user *req,
 	return 0;
 }
 
+static struct mnt_namespace *grab_request_mnt_ns_by_fd(int mnt_ns_fd) {
+	struct mnt_namespace *mnt_ns;
+	struct ns_common *ns;
+
+	CLASS(fd, f)(mnt_ns_fd);
+	if (fd_empty(f))
+		return ERR_PTR(-EBADF);
+
+	if (!proc_ns_file(fd_file(f)))
+		return ERR_PTR(-EINVAL);
+
+	ns = get_proc_ns(file_inode(fd_file(f)));
+	if (ns->ns_type != CLONE_NEWNS)
+		return ERR_PTR(-EINVAL);
+
+	mnt_ns = to_mnt_ns(ns);
+	refcount_inc(&mnt_ns->passive);
+
+	return mnt_ns;
+}
+
 /*
  * If the user requested a specific mount namespace id, look that up and return
  * that, or if not simply grab a passive reference on our mount namespace and
  * return that.
  */
-static struct mnt_namespace *grab_requested_mnt_ns(const struct mnt_id_req *kreq)
+static struct mnt_namespace *grab_requested_mnt_ns(const struct mnt_id_req *kreq, unsigned int flags)
 {
 	struct mnt_namespace *mnt_ns;
 
+	/* Conflict with by-ns-fd lookup and mnt_ns_id
+	 * already checked in copy_mnt_id_req
+	 */
+
 	if (kreq->mnt_ns_id) {
 		mnt_ns = lookup_mnt_ns(kreq->mnt_ns_id);
 		if (!mnt_ns)
 			return ERR_PTR(-ENOENT);
-	} else if (kreq->mnt_ns_fd) {
-		struct ns_common *ns;
-
-		CLASS(fd, f)(kreq->mnt_ns_fd);
-		if (fd_empty(f))
-			return ERR_PTR(-EBADF);
-
-		if (!proc_ns_file(fd_file(f)))
-			return ERR_PTR(-EINVAL);
-
-		ns = get_proc_ns(file_inode(fd_file(f)));
-		if (ns->ns_type != CLONE_NEWNS)
-			return ERR_PTR(-EINVAL);
-
-		mnt_ns = to_mnt_ns(ns);
-		refcount_inc(&mnt_ns->passive);
+	} else if ((flags & STATMOUNT_BY_NS_FD) || kreq->mnt_ns_fd) {
+		mnt_ns = grab_request_mnt_ns_by_fd(kreq->mnt_ns_fd);
 	} else {
 		mnt_ns = current->nsproxy->mnt_ns;
 		refcount_inc(&mnt_ns->passive);
@@ -6206,7 +6222,12 @@ SYSCALL_DEFINE4(statmount, const struct mnt_id_req __user *, req,
 	size_t seq_size = 3 * PATH_MAX;
 	int ret;
 
-	if (flags & ~STATMOUNT_BY_FD)
+	// TODO: check both flags
+	if (flags & ~(STATMOUNT_BY_FD | STATMOUNT_BY_NS_FD))
+		return -EINVAL;
+
+	/* We cannot have both flags as mnt_fd and mnt_ns_fd are the same field */
+	if ((flags & STATMOUNT_BY_FD) && (flags & STATMOUNT_BY_NS_FD))
 		return -EINVAL;
 
 	ret = copy_mnt_id_req(req, &kreq, flags);
@@ -6219,7 +6240,7 @@ SYSCALL_DEFINE4(statmount, const struct mnt_id_req __user *, req,
 			return -EBADF;
 		/* do_statmount sets ns in case of STATMOUNT_BY_FD */
 	} else {
-		ns = grab_requested_mnt_ns(&kreq);
+		ns = grab_requested_mnt_ns(&kreq, flags & STATMOUNT_BY_NS_FD);
 		if (IS_ERR(ns))
 			return PTR_ERR(ns);
 
@@ -6332,7 +6353,7 @@ static void __free_klistmount_free(const struct klistmount *kls)
 }
 
 static inline int prepare_klistmount(struct klistmount *kls, struct mnt_id_req *kreq,
-				     size_t nr_mnt_ids)
+				     size_t nr_mnt_ids, unsigned int flags)
 {
 	u64 last_mnt_id = kreq->param;
 	struct mnt_namespace *ns;
@@ -6349,7 +6370,7 @@ static inline int prepare_klistmount(struct klistmount *kls, struct mnt_id_req *
 	if (!kls->kmnt_ids)
 		return -ENOMEM;
 
-	ns = grab_requested_mnt_ns(kreq);
+	ns = grab_requested_mnt_ns(kreq, flags & LISTMOUNT_BY_NS_FD);
 	if (IS_ERR(ns))
 		return PTR_ERR(ns);
 	kls->ns = ns;
@@ -6366,7 +6387,7 @@ SYSCALL_DEFINE4(listmount, const struct mnt_id_req __user *, req,
 	struct mnt_id_req kreq;
 	ssize_t ret;
 
-	if (flags & ~LISTMOUNT_REVERSE)
+	if (flags & ~(LISTMOUNT_REVERSE | LISTMOUNT_BY_NS_FD))
 		return -EINVAL;
 
 	/*
@@ -6384,7 +6405,7 @@ SYSCALL_DEFINE4(listmount, const struct mnt_id_req __user *, req,
 	if (ret)
 		return ret;
 
-	ret = prepare_klistmount(&kls, &kreq, nr_mnt_ids);
+	ret = prepare_klistmount(&kls, &kreq, nr_mnt_ids, flags);
 	if (ret)
 		return ret;
 
diff --git a/include/uapi/linux/mount.h b/include/uapi/linux/mount.h
index ac865edac517..e7187c23af4d 100644
--- a/include/uapi/linux/mount.h
+++ b/include/uapi/linux/mount.h
@@ -237,10 +237,12 @@ struct mnt_id_req {
  */
 #define LSMT_ROOT		0xffffffffffffffff	/* root mount */
 #define LISTMOUNT_REVERSE	(1 << 0) /* List later mounts first */
+#define LISTMOUNT_BY_NS_FD	(1 << 1) /* List mounts of namespace given by fd in mnt_ns_fd */
 
 /*
  * @flag bits for statmount(2)
  */
 #define STATMOUNT_BY_FD		0x00000001U	/* want mountinfo for given fd */
+#define STATMOUNT_BY_NS_FD	LISTMOUNT_BY_NS_FD
 
 #endif /* _UAPI_LINUX_MOUNT_H */
diff --git a/tools/testing/selftests/filesystems/statmount/listmount_test.c b/tools/testing/selftests/filesystems/statmount/listmount_test.c
index e603525ce17b..048e5294d72d 100644
--- a/tools/testing/selftests/filesystems/statmount/listmount_test.c
+++ b/tools/testing/selftests/filesystems/statmount/listmount_test.c
@@ -27,7 +27,7 @@ TEST(listmount_forward)
 	for (;;) {
 		ssize_t nr_mounts;
 
-		nr_mounts = listmount(LSMT_ROOT, 0, last_mnt_id,
+		nr_mounts = listmount(LSMT_ROOT, 0, -1, last_mnt_id,
 				      list, LISTMNT_BUFFER, 0);
 		ASSERT_GE(nr_mounts, 0);
 		if (nr_mounts == 0)
@@ -49,7 +49,7 @@ TEST(listmount_backward)
 	for (;;) {
 		ssize_t nr_mounts;
 
-		nr_mounts = listmount(LSMT_ROOT, 0, last_mnt_id,
+		nr_mounts = listmount(LSMT_ROOT, 0, -1, last_mnt_id,
 				      list, LISTMNT_BUFFER, LISTMOUNT_REVERSE);
 		ASSERT_GE(nr_mounts, 0);
 		if (nr_mounts == 0)
@@ -69,7 +69,7 @@ TEST(listmount_cursor_max)
 	uint64_t list[LISTMNT_BUFFER];
 	ssize_t nr_mounts;
 
-	nr_mounts = listmount(LSMT_ROOT, 0, UINT64_MAX, list,
+	nr_mounts = listmount(LSMT_ROOT, 0, -1, UINT64_MAX, list,
 			      LISTMNT_BUFFER, 0);
 	ASSERT_EQ(nr_mounts, 0);
 }
diff --git a/tools/testing/selftests/filesystems/statmount/statmount.h b/tools/testing/selftests/filesystems/statmount/statmount.h
index 675f7cc00076..7fa663b87c7f 100644
--- a/tools/testing/selftests/filesystems/statmount/statmount.h
+++ b/tools/testing/selftests/filesystems/statmount/statmount.h
@@ -7,6 +7,7 @@
 #include <stdint.h>
 #include <stdlib.h>
 #include <linux/mount.h>
+#include <sys/pidfd.h>
 #include <asm/unistd.h>
 
 #define STATMOUNT_BUFSIZE (1 << 15)
@@ -48,8 +49,8 @@
 #endif
 
 static inline int statmount(uint64_t mnt_id, uint64_t mnt_ns_id, uint32_t fd,
-			    uint64_t mask, struct statmount *buf, size_t bufsize,
-			    unsigned int flags)
+			    uint64_t mask, struct statmount *buf,
+			    size_t bufsize, unsigned int flags)
 {
 	struct mnt_id_req req = {
 		.size = MNT_ID_REQ_SIZE_VER0,
@@ -59,6 +60,10 @@ static inline int statmount(uint64_t mnt_id, uint64_t mnt_ns_id, uint32_t fd,
 	if (flags & STATMOUNT_BY_FD) {
 		req.size = MNT_ID_REQ_SIZE_VER1;
 		req.mnt_fd = fd;
+	} else if (flags & STATMOUNT_BY_NS_FD) {
+		req.size = MNT_ID_REQ_SIZE_VER1;
+		req.mnt_ns_fd = fd;
+		req.mnt_id = mnt_id;
 	} else {
 		req.mnt_id = mnt_id;
 		if (mnt_ns_id) {
@@ -70,9 +75,9 @@ static inline int statmount(uint64_t mnt_id, uint64_t mnt_ns_id, uint32_t fd,
 	return syscall(__NR_statmount, &req, buf, bufsize, flags);
 }
 
-static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id,
-			 uint64_t last_mnt_id, uint64_t list[], size_t num,
-			 unsigned int flags)
+static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id, int fd,
+				uint64_t last_mnt_id, uint64_t list[],
+				size_t num, unsigned int flags)
 {
 	struct mnt_id_req req = {
 		.size = MNT_ID_REQ_SIZE_VER0,
@@ -80,7 +85,10 @@ static inline ssize_t listmount(uint64_t mnt_id, uint64_t mnt_ns_id,
 		.param = last_mnt_id,
 	};
 
-	if (mnt_ns_id) {
+	if (flags & LISTMOUNT_BY_NS_FD) {
+		req.size = MNT_ID_REQ_SIZE_VER1;
+		req.mnt_ns_fd = fd;
+	} else if (mnt_ns_id) {
 		req.size = MNT_ID_REQ_SIZE_VER1;
 		req.mnt_ns_id = mnt_ns_id;
 	}
@@ -135,4 +143,19 @@ static inline struct statmount *statmount_alloc_by_fd(int fd, uint64_t mask)
 	}
 }
 
+static inline int get_self_mount_namespace_fd(void)
+{
+	int pidfd_self = -1;
+	int mnt_ns_fd_or_err = -1;
+
+	pidfd_self = syscall(__NR_pidfd_open, getpid(), 0);
+	if (pidfd_self < 0)
+		return -1;
+
+	mnt_ns_fd_or_err = ioctl(pidfd_self, PIDFD_GET_MNT_NAMESPACE, 0);
+	close(pidfd_self);
+
+	return mnt_ns_fd_or_err;
+}
+
 #endif /* __STATMOUNT_H */
diff --git a/tools/testing/selftests/filesystems/statmount/statmount_test.c b/tools/testing/selftests/filesystems/statmount/statmount_test.c
index 8133a5841ac0..03c5a95716a6 100644
--- a/tools/testing/selftests/filesystems/statmount/statmount_test.c
+++ b/tools/testing/selftests/filesystems/statmount/statmount_test.c
@@ -72,7 +72,6 @@ static uint64_t get_mnt_id(const char *name, const char *path, uint64_t mask)
 	return sx.stx_mnt_id;
 }
 
-
 static char root_mntpoint[] = "/tmp/statmount_test_root.XXXXXX";
 static int orig_root;
 static uint64_t root_id, parent_id;
@@ -186,7 +185,7 @@ static void test_listmount_empty_root(void)
 	const unsigned int size = 32;
 	uint64_t list[size];
 
-	res = listmount(LSMT_ROOT, 0, 0, list, size, 0);
+	res = listmount(LSMT_ROOT, 0, -1, 0, list, size, 0);
 	if (res == -1) {
 		ksft_test_result_fail("listmount: %s\n", strerror(errno));
 		return;
@@ -288,7 +287,6 @@ static void test_statmount_mnt_basic(void)
 	ksft_test_result_pass("statmount mnt basic\n");
 }
 
-
 static void test_statmount_sb_basic(void)
 {
 	struct statmount sm;
@@ -647,12 +645,11 @@ static void test_listmount_tree(void)
 	uint64_t list2[size];
 	size_t i;
 
-
 	res = setup_mount_tree(log2_num);
 	if (res == -1)
 		return;
 
-	num = res = listmount(LSMT_ROOT, 0, 0, list, size, 0);
+	num = res = listmount(LSMT_ROOT, 0, -1, 0, list, size, 0);
 	if (res == -1) {
 		ksft_test_result_fail("listmount: %s\n", strerror(errno));
 		return;
@@ -664,7 +661,7 @@ static void test_listmount_tree(void)
 	}
 
 	for (i = 0; i < size - step;) {
-		res = listmount(LSMT_ROOT, 0, i ? list2[i - 1] : 0, list2 + i, step, 0);
+		res = listmount(LSMT_ROOT, 0, -1, i ? list2[i - 1] : 0, list2 + i, step, 0);
 		if (res == -1)
 			ksft_test_result_fail("short listmount: %s\n",
 					      strerror(errno));
@@ -739,7 +736,8 @@ static void test_statmount_by_fd(void)
 
 	sm = statmount_alloc_by_fd(fd, STATMOUNT_MNT_ROOT | STATMOUNT_MNT_POINT);
 	if (!sm) {
-		ksft_test_result_fail("statmount by fd failed: %s\n", strerror(errno));
+		ksft_test_result_fail("statmount by fd failed: %s\n",
+				      strerror(errno));
 		goto err_chroot;
 	}
 
@@ -948,7 +946,6 @@ int main(void)
 	test_statmount_by_fd_unmounted();
 	test_statmount_by_fd();
 
-
 	if (ksft_get_fail_cnt() + ksft_get_error_cnt() > 0)
 		ksft_exit_fail();
 	else
diff --git a/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c b/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c
index c9ef755ffaa7..e5813bb887b7 100644
--- a/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c
+++ b/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c
@@ -6,12 +6,14 @@
 #include <fcntl.h>
 #include <limits.h>
 #include <sched.h>
+#include <poll.h>
 #include <stdlib.h>
 #include <sys/mount.h>
 #include <sys/stat.h>
 #include <sys/wait.h>
 #include <linux/nsfs.h>
 #include <linux/stat.h>
+#include <linux/sched.h>
 
 #include "statmount.h"
 #include "../utils.h"
@@ -115,7 +117,8 @@ static int _test_statmount_mnt_ns_id_by_fd(void)
 		return ret;
 
 	if (!mkdtemp(mnt)) {
-		ksft_print_msg("statmount by fd mnt ns id mkdtemp: %s\n", strerror(errno));
+		ksft_print_msg("statmount by fd mnt ns id mkdtemp: %s\n",
+			       strerror(errno));
 		return NSID_ERROR;
 	}
 
@@ -131,7 +134,8 @@ static int _test_statmount_mnt_ns_id_by_fd(void)
 		goto err;
 	}
 
-	ret = statmount(0, 0, fd, STATMOUNT_MNT_NS_ID, &sm, sizeof(sm), STATMOUNT_BY_FD);
+	ret = statmount(0, 0, fd, STATMOUNT_MNT_NS_ID, &sm, sizeof(sm),
+			STATMOUNT_BY_FD);
 	if (ret == -1) {
 		ksft_print_msg("statmount mnt ns id statmount: %s\n", strerror(errno));
 		status = NSID_ERROR;
@@ -194,7 +198,6 @@ static int _test_statmount_mnt_ns_id_by_fd(void)
 	return status;
 }
 
-
 static void test_statmount_mnt_ns_id(void)
 {
 	pid_t pid;
@@ -233,7 +236,7 @@ static int validate_external_listmount(pid_t pid, uint64_t child_nr_mounts)
 	snprintf(buf, sizeof(buf), "/proc/%lu/ns/mnt", (unsigned long)pid);
 	ret = get_mnt_ns_id(buf, &mnt_ns_id);
 
-	nr_mounts = listmount(LSMT_ROOT, mnt_ns_id, 0, list, 256, 0);
+	nr_mounts = listmount(LSMT_ROOT, mnt_ns_id, -1, 0, list, 256, 0);
 	if (nr_mounts == (uint64_t)-1) {
 		ksft_print_msg("listmount: %s\n", strerror(errno));
 		return NSID_ERROR;
@@ -304,7 +307,7 @@ static void test_listmount_ns(void)
 		if (ret != NSID_PASS)
 			exit(ret);
 
-		nr_mounts = listmount(LSMT_ROOT, 0, 0, list, 256, 0);
+		nr_mounts = listmount(LSMT_ROOT, 0, -1, 0, list, 256, 0);
 		if (nr_mounts == (uint64_t)-1) {
 			ksft_print_msg("listmount: %s\n", strerror(errno));
 			exit(NSID_FAIL);
@@ -341,6 +344,219 @@ static void test_listmount_ns(void)
 	handle_result(ret, "test listmount ns id");
 }
 
+static void test_statmount_by_fd_flags(void)
+{
+	struct statmount sm;
+	int mnt_ns_fd;
+	int ret;
+	uint64_t mount_id;
+
+	mount_id = get_unique_mnt_id("/");
+	if (mount_id < 0) {
+		ksft_test_result_fail("failed to get mount id for /: %s\n",
+				      strerror(errno));
+
+		return;
+	}
+
+	mnt_ns_fd = get_self_mount_namespace_fd();
+	if (mnt_ns_fd < 0) {
+		ksft_test_result_fail(
+			"failed to obtain self mount namespace FD: %s\n",
+			strerror(errno));
+
+		return;
+	}
+
+	ret = statmount(mount_id, 0, mnt_ns_fd, STATMOUNT_SB_BASIC, &sm,
+			sizeof(sm), STATMOUNT_BY_NS_FD);
+
+	if (ret < 0) {
+		ksft_test_result_fail(
+			"statmount returned error on by-namespace-fd query: %s\n",
+			strerror(errno));
+
+		goto exit_mnt_ns_fd;
+	}
+
+	ret = statmount(0, 0, mnt_ns_fd, STATMOUNT_SB_BASIC, &sm, sizeof(sm),
+			STATMOUNT_BY_FD | STATMOUNT_BY_NS_FD);
+
+	if (ret >= 0 || errno != EINVAL) {
+		ksft_test_result_fail(
+			"statmount returned unexpected result on flag conflict: %s\n",
+			strerror(errno));
+
+		goto exit_mnt_ns_fd;
+	}
+
+	ksft_test_result_pass("test_statmount_by_fd_flags\n");
+exit_mnt_ns_fd:
+	close(mnt_ns_fd);
+}
+
+static int get_first_mount_namespace_id(int ns_fd, unsigned int listmount_flags,
+					uint64_t *out)
+{
+	struct statmount sm;
+	int ret;
+	uint64_t mount;
+
+	ret = listmount(LSMT_ROOT, 0, ns_fd, 0, &mount, 1, listmount_flags);
+	switch (ret) {
+	case -1:
+		return -1;
+	case 0:
+		errno = ENOENT;
+		return -1;
+	default:
+	}
+
+	ret = statmount(mount, 0, ns_fd, STATMOUNT_MNT_NS_ID, &sm, sizeof(sm),
+			listmount_flags);
+
+	if (ret < 0)
+		return -1;
+
+	*out = sm.mnt_ns_id;
+	return 0;
+}
+
+static void test_listmount_zero_fd(void)
+{
+	struct clone_args clone_args;
+	int child_pidfd = -1;
+	int child_mnt_ns_fd = -1;
+	int self_mnt_ns_fd = -1;
+	int stdin_backup_fd = -1;
+
+	uint64_t child_first_mount_ns_id;
+	uint64_t child_first_mount_ns_id_zero_flag;
+	uint64_t child_first_mount_ns_id_zero_noflag;
+	uint64_t self_first_mount_ns_id;
+
+	self_mnt_ns_fd = get_self_mount_namespace_fd();
+	if (self_mnt_ns_fd < 0)
+		ksft_exit_fail_perror(
+			"failed to obtain current process mount namespace");
+
+	clone_args = (struct clone_args){
+		.flags = CLONE_NEWUSER | CLONE_NEWNS | CLONE_PIDFD |
+			 CLONE_AUTOREAP,
+		.pidfd = (uint64_t)&child_pidfd,
+	};
+
+	switch (syscall(__NR_clone3, &clone_args, sizeof(clone_args))) {
+	case -1:
+		ksft_exit_fail_perror("failed to clone3");
+	case 0:
+		poll(NULL, 0, -1);
+		exit(NSID_FAIL);
+	default:
+	}
+
+	/* Obtain data to assert and test */
+	child_mnt_ns_fd = ioctl(child_pidfd, PIDFD_GET_MNT_NAMESPACE, 0);
+	if (child_mnt_ns_fd < 0) {
+		ksft_test_result_fail(
+			"failed to get child mount namespace FD: %s\n",
+			strerror(errno));
+
+		goto exit_child_pidfd;
+	}
+
+	if (get_first_mount_namespace_id(self_mnt_ns_fd, LISTMOUNT_BY_NS_FD,
+					 &self_first_mount_ns_id) < 0) {
+		ksft_test_result_fail(
+			"failed to get self's mount namespace ID: %s\n",
+			strerror(errno));
+
+		goto exit_child_mnt_ns_fd;
+	}
+
+	if (get_first_mount_namespace_id(child_mnt_ns_fd, LISTMOUNT_BY_NS_FD,
+					 &child_first_mount_ns_id) < 0) {
+		ksft_test_result_fail(
+			"failed to get child's mount namespace ID: %s\n",
+			strerror(errno));
+
+		goto exit_child_mnt_ns_fd;
+	}
+
+	/* This shall be returned on exit_dup_stdin */
+	stdin_backup_fd = dup(0);
+	if (stdin_backup_fd < 0)
+		ksft_exit_fail_perror("failed to dup(0)");
+
+	if (dup2(child_mnt_ns_fd, 0) < 0)
+		ksft_exit_fail_perror("failed to dup(fd, 0)");
+
+	if (get_first_mount_namespace_id(
+		    0, 0, &child_first_mount_ns_id_zero_noflag) < 0) {
+		ksft_test_result_fail(
+			"failed to get mount namespace ID of zero FD without specified flag: %s\n",
+			strerror(errno));
+
+		goto exit_dup_stdin;
+	}
+
+	if (get_first_mount_namespace_id(0, LISTMOUNT_BY_NS_FD,
+					 &child_first_mount_ns_id_zero_flag) <
+	    0) {
+		ksft_test_result_fail(
+			"failed to get mount namespace ID of zero FD with correct flag set: %s\n",
+			strerror(errno));
+
+		goto exit_dup_stdin;
+	}
+
+	/* Assert values */
+	if (child_first_mount_ns_id_zero_flag != child_first_mount_ns_id) {
+		ksft_test_result_fail(
+			"assertion failed: %lu == %lu; namespace got by FD 0 with LISTMOUNT_BY_NS_FD\n",
+			child_first_mount_ns_id_zero_flag,
+			child_first_mount_ns_id);
+
+		goto exit_dup_stdin;
+	}
+
+	if (child_first_mount_ns_id_zero_noflag != self_first_mount_ns_id) {
+		ksft_test_result_fail(
+			"assertion failed: %lu == %lu; namespace got by FD 0 without LISTMOUNT_BY_NS_FD flag "
+			"should be the same as current namespace\n",
+			child_first_mount_ns_id_zero_noflag,
+			self_first_mount_ns_id);
+
+		goto exit_dup_stdin;
+	}
+
+	if (child_first_mount_ns_id_zero_noflag == child_first_mount_ns_id) {
+		ksft_test_result_fail(
+			"assertion failed: %lu != %lu; namespace got by FD 0 with and without LISTMOUNT_BY_NS_FD should differ\n",
+			child_first_mount_ns_id_zero_noflag,
+			child_first_mount_ns_id);
+
+		goto exit_dup_stdin;
+	}
+
+	ksft_test_result_pass("test_listmount_zero_fd\n");
+
+exit_dup_stdin:
+	assert(dup2(stdin_backup_fd, 0) > -1);
+	close(stdin_backup_fd);
+exit_child_mnt_ns_fd:
+	close(child_mnt_ns_fd);
+exit_child_pidfd:
+	if (syscall(__NR_pidfd_send_signal, child_pidfd, SIGKILL, NULL, 0) <
+	    0) {
+		ksft_test_result_error("failed to kill child: %s\n",
+				       strerror(errno));
+	}
+
+	close(child_pidfd);
+	close(self_mnt_ns_fd);
+}
+
 int main(void)
 {
 	int ret;
@@ -351,9 +567,11 @@ int main(void)
 	if (errno == ENOSYS)
 		ksft_exit_skip("statmount() syscall not supported\n");
 
-	ksft_set_plan(2);
+	ksft_set_plan(4);
 	test_statmount_mnt_ns_id();
 	test_listmount_ns();
+	test_statmount_by_fd_flags();
+	test_listmount_zero_fd();
 
 	if (ksft_get_fail_cnt() + ksft_get_error_cnt() > 0)
 		ksft_exit_fail();
-- 
2.56.1

