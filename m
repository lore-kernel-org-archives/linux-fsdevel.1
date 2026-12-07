Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654269;
	b=tDJnufIpCKj84szvR03M+SVcqVUydg0yHshLf2OHZ6onMuELDfSuCd0Vapry8sAMTT2o
	 OJt/XuLc4omKke4fdKw8j6MhuWbvWhYoATstIHWw9gaNjP629A4J/PvJPNGc88Jw0G5JI
	 B8+8DMNLB4nkPtl03h5+GmCgl41ZdJAB88sxEnxa3C5xF9nwDNKQK2eIltwUbhW7Tf3ui
	 5Xmi6Zsyv/dEW5EMzduetOzXbWXMpBO3nfb1KHrRmXWu0I2kDmJ0gye/Q0OYojujM7ZHz
	 s8CiamD63fNExntNsIraruM+jdKtsSpGId6pCh+fGLBvqnNLeJEpDEqiBmvgPnXAqvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654269;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mJngydLAqQOPWyjW5bXJV8Jc2u4zZYRLgL9gJy0F9cA=;
	b=fd8WWrDwYJ1p6LFmC2mDP7YsyjP4eO0Wx5YcWH+TsuZWwtizy/EvKRmvKp4/1JO0qkw4
	 CdQ4fYOqfR8iEEeNA435PFWCAazHiIVazh4oMIIQkABlkGzqX26CXM+QfLKSDi1HEi8u0
	 JlQn18nGJH3ZBAchqenmGpmtxv6XRUDtC593YES7VMunpR/II2QgC4xnI+K/S5vBeinxc
	 DPY1EwtpkZ5fgwErzrhWzI3a6FggM3+sZg26WjIOmbO32C7x3POEtb+YIlMGytm0ho7zt
	 2CtctY8nh+/tBZ1eslhEFZZ7W8otekdA5J8bYbZMbWeS1NdumqSLsW1Xp8WdBL7SLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUqiYFVt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85454606A689;
	Mon,  7 Dec 2026 14:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUqiYFVt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42CE91F00A2B;
	Mon,  7 Dec 2026 14:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654269;
	bh=mJngydLAqQOPWyjW5bXJV8Jc2u4zZYRLgL9gJy0F9cA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DUqiYFVtMaCxJqil2RqfzGxX1+w/4DVuYCJpdr99vKIpK6TbjiMKgUXsK3KrUNdOb
	 c021UQqBVeDiHW+2usFZ4ea5hhvo4Xli3ymnucrgW1ORo3gr7iINruyfhY9qVnKabY
	 ZJJ4+m6vRM/COoF5HQzM9Lj1iGnXAOj+tT8egioVPo5vMR1ox4twi8nap0qpndJMM+
	 OI327Z9TNM+QDTp5dckRrKR0dyZPijg47l98ej7ygbjs05Y0ST0r+eJYkhc4d9pXvL
	 RYKCCZs7lVuv7sAuxfD0qoGABDlldGFIp1LhWYdyKphQHRspL7T+gKMStscYeYEvLy
	 ZKnOzBqRAtVCA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:37:00 +0100
Subject: [PATCH RFC v5 7/9] pidfs: support user.* xattrs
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
Message-Id: <20261207-work-pidfs-inode-owner-v5-7-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5058; i=brauner@kernel.org;
 h=from:subject:message-id; bh=iQ50oIXpzwbUriOgezE8bp4oJJW/YxpP3lXTKaqwyyg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSiLfpilrCcHc1s9JvXpIRDr7wTQmhShL6BR
 so/C6kZCHeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbEogAKCRCOsFbVPuyx
 Ldi+D/0QlsRzYClzyI/ASAWiMN9V0Vudsgx16GWgFSIvYVjTXnHs1ebRJ4CM1z63wWFWlNG/Rot
 FxYB0xpqg1Xazrd/8gmUB+wQvuQ9ZUQ+Jxvjtg+Nc63v7C+2T9aXHo414GCRqICCMD/k/j/Jd90
 mjT30O/GEPL5OSFsH4rEZrCB77SEr1iKFSzyyV7J9+ze0f3Mp0VrE/KDi+G0UVcotUqu6gpPrLl
 4zO1hsVIvnZ1dOB9xqe1X8zzcTjwWdZkatcyf4kjsulyq6xkgmAZvLqpZvpeOJyszhauXWXOJcN
 yIYxPBX2S3/bcC+oIp2tEcWMW/7By3m/IxPHOG+1EmgbrJLlwVXPHIW0eJCK9PE0XnOsnF3B8gJ
 mSSG7KAY6LtxdRd4iyMXBkHvlGAJwNvyvw1R2Amxgy4HCKhl+Bog6PGSDHLJym1H1L1ik566VKt
 PzsyL9gOKBB+vqEdL9XtlsjrjEhflt6o1p+0P4/Rs88ZZCuMCApzWwRzmZlC/X0MXi/2w6T1bk7
 bewnHP3zRImxU1KI2mp4Qd7kDy2KThtvLvfBgDEFFN8Rpbs9rEeTnMBlGEqj2TCgwgRUvshe60m
 viGFA3jTjil7QQp8wuaEz8MT0MuJncnVHZBxIY9upK7fHK+NoQjmIXlhn67zWIDcN3lmgCJF31N
 AQDULyAeSXrRxXw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Now that pidfs inodes have an owner and proper permission checking we
can allow userspace to set user.* extended attributes on pidfds. This
allows unprivileged userspace to attach meta information to its own
processes.

Access to user.* xattrs goes through xattr_permission() which calls
into pidfs_permission(). So the usual permission checks for an inode
with mode 0700 owned by the real uid and gid of the task apply. The
owner gets to read and write user.* xattrs and so do callers with
CAP_DAC_OVERRIDE. Kernel threads have no owner and so access to user.*
xattrs is denied for them.

Similar to sockfs and kernfs the number and size of user.* xattrs is
limited per inode via simple_xattr_set_limited() which also charges them
to the writer's per-user xattr budget. The values are charged to the
writer's memcg as well. Note that the xattrs of a reaped process stay
around for as long as anyone holds a reference to its struct pid, e.g.,
through a pidfd, and keep counting against the budget of the user who
set them. Also list pidfds in the documentation of max_xattr_bytes.

The names of user.* xattrs aren't protected. Just like on any other
filesystem listxattr() doesn't require any permissions and anyone can
get a pidfd for any process in their pid namespace hierarchy. So names
must not carry anything that needs protecting.

Note that user.* xattrs stay attached to the struct pid when the owner
of the process changes. A value has only ever been written by someone
who owned the process at that time or by a privileged caller. That
includes the case where an unprivileged user runs a setuid binary as
that process keeps the real uid of the caller until it changes it
itself. So user.* xattrs on pidfds must never be used to make security
decisions. Use trusted.* xattrs for that.

Also note that pidfs inodes are S_PRIVATE so LSMs don't see any of these
xattr operations.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/admin-guide/sysctl/user.rst | 11 ++++++-----
 fs/pidfs.c                                | 28 ++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/user.rst b/Documentation/admin-guide/sysctl/user.rst
index e7af7e62ce3d..9ccefc22315d 100644
--- a/Documentation/admin-guide/sysctl/user.rst
+++ b/Documentation/admin-guide/sysctl/user.rst
@@ -87,8 +87,9 @@ max_xattr_bytes
 ===============
 
   The maximum number of bytes that any user in the current user
-  namespace may use for ``user.*`` extended attributes on sockets and
-  cgroups. Each extended attribute is charged for the length of its
-  name and value plus a fixed overhead. Setting an extended attribute
-  that would exceed the limit fails with ``EDQUOT``. By default each
-  user may use up to 1% of low memory but no more than 2 GiB.
+  namespace may use for ``user.*`` extended attributes on sockets,
+  pidfds and cgroups. Each extended attribute is charged for the length
+  of its name and value plus a fixed overhead. Setting an extended
+  attribute that would exceed the limit fails with ``EDQUOT``. By
+  default each user may use up to 1% of low memory but no more than
+  2 GiB.
diff --git a/fs/pidfs.c b/fs/pidfs.c
index 2566b69facdd..b9e2090b0ac1 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -109,6 +109,7 @@ static const struct rhashtable_params pidfs_ino_ht_params = {
  */
 struct pidfs_attr {
 	struct list_head xattrs;
+	struct simple_xattr_limits xattr_limits;
 	union {
 		struct pidfs_anon_attr;
 		struct llist_node pidfs_llist;
@@ -1184,6 +1185,7 @@ int pidfs_register_pid_gfp(struct pid *pid, gfp_t gfp)
 		return -ENOMEM;
 
 	INIT_LIST_HEAD_RCU(&new_attr->xattrs);
+	simple_xattr_limits_init(&new_attr->xattr_limits);
 
 	/* Synchronize with pidfs_exit(). */
 	guard(spinlock_irq)(&pid->wait_pidfd.lock);
@@ -1273,8 +1275,34 @@ static const struct xattr_handler pidfs_trusted_xattr_handler = {
 	.set	= pidfs_xattr_set,
 };
 
+/* xattr_permission() already checked access via pidfs_permission(). */
+static int pidfs_user_xattr_set(const struct xattr_handler *handler,
+				const struct mnt_idmap *idmap,
+				struct dentry *unused, struct inode *inode,
+				const char *suffix, const void *value,
+				size_t size, int flags)
+{
+	struct pid *pid = inode->i_private;
+	struct pidfs_attr *attr = pid->attr;
+	const char *name = xattr_full_name(handler, suffix);
+
+	/* Ensure we're the only one to set @attr->xattrs. */
+	WARN_ON_ONCE(!inode_is_locked(inode));
+
+	return simple_xattr_set_limited(&pidfs_xa_cache, &attr->xattrs,
+					&attr->xattr_limits, name, value,
+					size, flags);
+}
+
+static const struct xattr_handler pidfs_user_xattr_handler = {
+	.prefix = XATTR_USER_PREFIX,
+	.get	= pidfs_xattr_get,
+	.set	= pidfs_user_xattr_set,
+};
+
 static const struct xattr_handler *const pidfs_xattr_handlers[] = {
 	&pidfs_trusted_xattr_handler,
+	&pidfs_user_xattr_handler,
 	NULL
 };
 

-- 
2.53.0

