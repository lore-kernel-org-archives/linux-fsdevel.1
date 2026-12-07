Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654264;
	b=JocxHXx8KNidESmX26DZd/+1/DZHD/+C2+jiQW6Her9456LDrXtWZgYuIgQtxW4tNMLz
	 xNkY3B0dfhyqZAQVWgzbERAU3qTJOp0w84fbfNCW3kVB3wzL3yfe4WmctnvrunEEGQQ2+
	 Zy0XsHrErCykEIPaqRGUNqOYsoxYDfzu7efpJft0kETi3+nn122mglYqpKBM4nP9LPpH/
	 U6S9ie4A0pTwxh9QxC4CpDXGf/ESJGh6sKmUTR/Xg3nlif6k+ZJJqKzv9VsLfY5BJkZoK
	 JUXIkgd2RdMl25maYhIVeT+szdI49cuhjVnTycwx3t9PKlXeV/lHBOpUljO3fL5V1Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654264;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qfO3tWYBfwnT6V+xCu7zgyaNjyLUQ9gIeeet4gBmqKk=;
	b=EUYm+aVC8VN6d9YnNqBWiheeKSlPsAoUcstbVVkGt2fdbR633/d2R5VzUXdqaCKPoGHJ
	 3sSvp2DHUv9uS/Sy6ncobBuRJ1qXw7fMkSK+3r6KwQk1q/PVSvHRruB2ETdTlWOKXYd03
	 3jViz94nDFS4D0OgLvOibe4yciKEVHYcLqzgCbCgUvfHMidAUGYjf+8XGxRmM/TfiEVP2
	 +9AKQbWmgAc4aAlD/hGN42kqqOrHGbee5wrn6rxBr41AZ9OGjZWctbdvmjW2z19Fhc/Xx
	 hfOgHTQ280i0yC756lljqNospBWc20soH5R2Ia+WbUA8lpRZvZkWH4u2IbAGQK/z60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVq1TRtm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49D260A2608;
	Mon,  7 Dec 2026 14:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVq1TRtm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80A51F00A13;
	Mon,  7 Dec 2026 14:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654264;
	bh=qfO3tWYBfwnT6V+xCu7zgyaNjyLUQ9gIeeet4gBmqKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EVq1TRtmRGE44k55wR/2whKorbBykHuXyUZs+yQcpiAZj9Cbr9NXNkZYfllZZsdpY
	 7xLCPi/Od17Odz03YlltIxaIGJWuYHcgiJQlTz5dyCSB0rv18pEVlq+qVFXlHKKaep
	 CEgUU91nKEsA1Sii7lMd126Nv0QXpwyqeT/o5qZBa1hQCwmsqZtKIngyl7/mQK0H+i
	 momPama5SgjV5jI1Ht2Kv9HnIKje0cwenswfPNSIBJ4FfzPvFn8BlUHkHYGICwOG+l
	 a+JuSQY7oiBO0Qg2TX58pyN5L4UDesnLZpeyU8liVXJXN8K6IOZ8rG2nZ3RCT8NDRt
	 UXqJiRP3QaiBw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:36:58 +0100
Subject: [PATCH RFC v5 5/9] xattr: charge limited xattrs to a per-user
 budget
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
Message-Id: <20261207-work-pidfs-inode-owner-v5-5-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=12782; i=brauner@kernel.org;
 h=from:subject:message-id; bh=tx2zH5nGME+TcML5ooVGp0C9EVs9wxAk51iOsoXXiOA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSeJs5wHHW40K7fTT5q9nUniVUNTal/JHxXu
 zSLT6VQOb2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbEngAKCRCOsFbVPuyx
 LWn8D/9K6e+ac5idWkWSHSF2T5vA4vDCP54yydqHCqfb0acD3IBz/JB1Fq00xb96chaw2DLzC2u
 Bs3jYCjFoUKTD+qH/gAtZfSg7W8iIU5IKGIZF6IVhnhOtFFiyYGr7/8qxK1MdZkMKSJonk4Fink
 ta4QROd9Gi/NxTZTJugxBhprkCVIbnT/NR/JmK+eJVI6PrnqqGUZmoczjPM8+E/L2/o5/+nw2rR
 b536RetvEj4F2SKDjkSd5P35gO8GCiDl+8lCeNXQkv0ZuKGeCWGQAvgk6QwocNRmaAbyDRCRjc3
 GsZKvWzEjh/iJYME3yQ/WfH5dR+VB1zZbYQ1rkJ43ZDVZgA7DSzos/58fenWmgSRdZsjgo2jOE1
 7Fxpfy1ZeaUY7BlwJ1+tYJy1y+RoAgBKFPso9VsJF0JdGySy9X8FcTvPo5r0ClMncSo1B9mVeMH
 +yRI5b8WWp0Dd5jsnHmAAkZlsslGul56nTSmlp8kznHYpbvjXEIi4DrL6A7CB5o2U6MgZvs+bNW
 MWfwYPYslLVD9zP51pdl1MIZpYBwE6KR11bm8WukTKB+JHAXiSopFGFjcvc7/1IEt4N2dymEj0c
 ImsjSaqzoG1JKSE/aclkH5a3NFiiycZvjVgAV+ToTxv6l1GM7W4sGElaJWbB6cxllymt9DB3GAP
 QDHBRw9b0z+3DVw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

sockfs and kernfs allow unprivileged users to set user.* extended
attributes. The number and size of these xattrs is limited per inode via
simple_xattr_set_limited() but nothing limits the total. A user can
create as many sockets as their file descriptor limits allow and each of
them can carry 128 KiB of values. In practice that pins more than twice
the memory as a 64 KiB value ends up in a 128 KiB allocation. Apart from
the file descriptor limits only the writer's memory cgroup bounds this.

Add a per user per user namespace budget for these xattrs. Every user.*
xattr set through simple_xattr_set_limited() is charged
simple_xattr_space() bytes against the writer's ucounts and remembers
the ucounts it has been charged to. The charge is dropped when the xattr
is removed or replaced or when it is freed together with its inode. Once
the budget is used up setting an xattr fails with EDQUOT which
setxattr(2) already documents for running out of quota.

The ucounts pointer shares storage with the rcu head of the xattr since
the charge is always dropped before the xattr is handed to call_rcu().
So struct simple_xattr doesn't grow.

The budget can be changed via /proc/sys/user/max_xattr_bytes. Similar to
inotify watches it defaults to 1% of low memory but it's capped at
INT_MAX. As with all ucounts the charge also counts against the limits
of the users who created the user namespaces the writer lives in so
creating a user namespace doesn't allow to escape the limit.

Only user.* xattrs are charged as they are the only ones unprivileged
users can set. bpffs also uses simple_xattr_set_limited() for security.*
xattrs. Those require privileges and aren't charged. Neither are xattrs
added via simple_xattr_add_limited() which is only used to seed the
initial xattrs of a new inode.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/admin-guide/sysctl/user.rst |  10 +++
 fs/xattr.c                                | 126 +++++++++++++++++++++++++++---
 include/linux/user_namespace.h            |   1 +
 include/linux/xattr.h                     |   7 +-
 kernel/ucount.c                           |   1 +
 5 files changed, 133 insertions(+), 12 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/user.rst b/Documentation/admin-guide/sysctl/user.rst
index c45824589339..e7af7e62ce3d 100644
--- a/Documentation/admin-guide/sysctl/user.rst
+++ b/Documentation/admin-guide/sysctl/user.rst
@@ -82,3 +82,13 @@ max_uts_namespaces
 
   The maximum number of user namespaces that any user in the current
   user namespace may create.
+
+max_xattr_bytes
+===============
+
+  The maximum number of bytes that any user in the current user
+  namespace may use for ``user.*`` extended attributes on sockets and
+  cgroups. Each extended attribute is charged for the length of its
+  name and value plus a fixed overhead. Setting an extended attribute
+  that would exceed the limit fails with ``EDQUOT``. By default each
+  user may use up to 1% of low memory but no more than 2 GiB.
diff --git a/fs/xattr.c b/fs/xattr.c
index 9e55a1a0bc8b..20b105d615a3 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -23,6 +23,8 @@
 #include <linux/vmalloc.h>
 #include <linux/posix_acl_xattr.h>
 #include <linux/rhashtable.h>
+#include <linux/cred.h>
+#include <linux/user_namespace.h>
 
 #include <linux/uaccess.h>
 
@@ -1210,6 +1212,41 @@ size_t simple_xattr_space(const char *name, size_t size)
 	return 40 + size + strlen(name);
 }
 
+static bool xattr_is_user(const char *name)
+{
+	return !strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN);
+}
+
+/*
+ * user.* xattrs set through simple_xattr_set_limited() are charged to a per
+ * user per user namespace budget so a user can't pin unbounded amounts of
+ * memory with them. See /proc/sys/user/max_xattr_bytes.
+ */
+static struct ucounts *simple_xattr_charge(const char *name, size_t size)
+{
+	struct ucounts *ucounts;
+
+	ucounts = get_ucounts(current_ucounts());
+	if (!ucounts)
+		return ERR_PTR(-EAGAIN);
+
+	if (!charge_ucounts(ucounts, UCOUNT_XATTR_BYTES,
+			    simple_xattr_space(name, size))) {
+		put_ucounts(ucounts);
+		return ERR_PTR(-EDQUOT);
+	}
+
+	return ucounts;
+}
+
+static void simple_xattr_uncharge(struct ucounts *ucounts, const char *name,
+				  size_t size)
+{
+	uncharge_ucounts(ucounts, UCOUNT_XATTR_BYTES,
+			 simple_xattr_space(name, size));
+	put_ucounts(ucounts);
+}
+
 /**
  * simple_xattr_free - free an xattr object
  * @xattr: the xattr object
@@ -1236,12 +1273,17 @@ static void simple_xattr_rcu_free(struct rcu_head *head)
  *
  * Free the xattr object after an RCU grace period. This must be used when
  * the xattr was removed from a data structure that concurrent RCU readers
- * may still be traversing. Can handle @xattr being NULL.
+ * may still be traversing. If the xattr was charged to a user's budget the
+ * charge is dropped right away. Can handle @xattr being NULL.
  */
 void simple_xattr_free_rcu(struct simple_xattr *xattr)
 {
-	if (xattr)
-		call_rcu(&xattr->rcu, simple_xattr_rcu_free);
+	if (!xattr)
+		return;
+
+	if (xattr->ucounts)
+		simple_xattr_uncharge(xattr->ucounts, xattr->name, xattr->size);
+	call_rcu(&xattr->rcu, simple_xattr_rcu_free);
 }
 
 /**
@@ -1272,6 +1314,7 @@ struct simple_xattr *simple_xattr_alloc(const void *value, size_t size)
 	if (!new_xattr)
 		return ERR_PTR(-ENOMEM);
 
+	new_xattr->ucounts = NULL;
 	new_xattr->size = size;
 	memcpy(new_xattr->value, value, size);
 	return new_xattr;
@@ -1407,13 +1450,14 @@ static struct rhashtable *simple_xattrs_lazy_alloc(struct simple_xattr_cache *ca
 }
 
 /**
- * simple_xattr_set - set an xattr object
+ * __simple_xattr_set - set an xattr object
  * @cache: anchor for the hash table
  * @xattrs: the header of the xattr object
  * @name: the name of the xattr to retrieve
  * @value: the value to store along the xattr
  * @size: the size of @value
  * @flags: the flags determining how to set the xattr
+ * @ucounts: the ucounts the new xattr has been charged to or NULL
  *
  * Set a new xattr object.
  * If @value is passed a new xattr object will be allocated. If XATTR_REPLACE
@@ -1435,12 +1479,17 @@ static struct rhashtable *simple_xattrs_lazy_alloc(struct simple_xattr_cache *ca
  * is not atomic with respect to the rhashtable's per-bucket locking, but
  * is safe because writes are serialized by the caller.
  *
+ * If @ucounts is set the new xattr takes over its charge once it has been
+ * added. On failure the caller still owns the charge.
+ *
  * Return: On success, the removed or replaced xattr is returned, to be freed
  * by the caller; or NULL if none. On failure a negative error code is returned.
  */
-struct simple_xattr *simple_xattr_set(struct simple_xattr_cache *cache, struct list_head *xattrs,
-				      const char *name, const void *value,
-				      size_t size, int flags)
+static struct simple_xattr *__simple_xattr_set(struct simple_xattr_cache *cache,
+					       struct list_head *xattrs,
+					       const char *name, const void *value,
+					       size_t size, int flags,
+					       struct ucounts *ucounts)
 {
 	struct sx_key key = { .parent = xattrs, .name = name };
 	struct simple_xattr *old_xattr = NULL;
@@ -1457,6 +1506,7 @@ struct simple_xattr *simple_xattr_set(struct simple_xattr_cache *cache, struct l
 
 	if (new_xattr) {
 		new_xattr->parent = xattrs;
+		new_xattr->ucounts = ucounts;
 		new_xattr->name = kstrdup(name, GFP_KERNEL_ACCOUNT);
 		if (!new_xattr->name)
 			return ERR_PTR(-ENOMEM);
@@ -1518,6 +1568,27 @@ struct simple_xattr *simple_xattr_set(struct simple_xattr_cache *cache, struct l
 	return old_xattr;
 }
 
+/**
+ * simple_xattr_set - set an xattr object
+ * @cache: anchor for the hash table
+ * @xattrs: the header of the xattr object
+ * @name: the name of the xattr to retrieve
+ * @value: the value to store along the xattr
+ * @size: the size of @value
+ * @flags: the flags determining how to set the xattr
+ *
+ * Like __simple_xattr_set() but the new xattr isn't charged to anyone.
+ *
+ * Return: On success, the removed or replaced xattr is returned, to be freed
+ * by the caller; or NULL if none. On failure a negative error code is returned.
+ */
+struct simple_xattr *simple_xattr_set(struct simple_xattr_cache *cache, struct list_head *xattrs,
+				      const char *name, const void *value,
+				      size_t size, int flags)
+{
+	return __simple_xattr_set(cache, xattrs, name, value, size, flags, NULL);
+}
+
 static inline void simple_xattr_limits_dec(struct simple_xattr_limits *limits,
 					   size_t size)
 {
@@ -1552,16 +1623,21 @@ static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
  *
  * Like simple_xattr_set(), but enforces per-inode count and total value size
  * limits for user.* xattrs. Uses speculative pre-increment of the atomic
- * counters to avoid races without requiring external locks.
+ * counters to avoid races without requiring external locks. A new user.*
+ * xattr is also charged to the caller's per-user budget until it is
+ * removed, replaced, or freed together with the inode. Other xattrs
+ * require privileges and aren't charged.
  *
  * Return: On success zero is returned. On failure a negative error code is
- * returned.
+ * returned: -ENOSPC if a per-inode limit would be exceeded and -EDQUOT if
+ * the caller's budget would be exceeded.
  */
 int simple_xattr_set_limited(struct simple_xattr_cache *cache, struct list_head *xattrs,
 			     struct simple_xattr_limits *limits,
 			     const char *name, const void *value,
 			     size_t size, int flags)
 {
+	struct ucounts *ucounts = NULL;
 	struct simple_xattr *old_xattr;
 	int ret;
 
@@ -1569,12 +1645,24 @@ int simple_xattr_set_limited(struct simple_xattr_cache *cache, struct list_head
 		ret = simple_xattr_limits_inc(limits, size);
 		if (ret)
 			return ret;
+
+		/* Only charge the xattrs that unprivileged users can set. */
+		if (xattr_is_user(name)) {
+			ucounts = simple_xattr_charge(name, size);
+			if (IS_ERR(ucounts)) {
+				simple_xattr_limits_dec(limits, size);
+				return PTR_ERR(ucounts);
+			}
+		}
 	}
 
-	old_xattr = simple_xattr_set(cache, xattrs, name, value, size, flags);
+	old_xattr = __simple_xattr_set(cache, xattrs, name, value, size, flags, ucounts);
 	if (IS_ERR(old_xattr)) {
-		if (value)
+		if (value) {
+			if (ucounts)
+				simple_xattr_uncharge(ucounts, name, size);
 			simple_xattr_limits_dec(limits, size);
+		}
 		return PTR_ERR(old_xattr);
 	}
 	if (old_xattr) {
@@ -1773,3 +1861,19 @@ void simple_xattr_cache_cleanup(struct simple_xattr_cache *cache)
 		cache->ht = NULL;
 	}
 }
+
+static int __init simple_xattr_init(void)
+{
+	struct sysinfo si;
+	u64 max;
+
+	/*
+	 * Similar to inotify watches allow each user up to 1% of low memory
+	 * for xattrs charged through simple_xattr_set_limited() by default.
+	 */
+	si_meminfo(&si);
+	max = (u64)((si.totalram - si.totalhigh) / 100) << PAGE_SHIFT;
+	init_user_ns.ucount_max[UCOUNT_XATTR_BYTES] = min_t(u64, max, INT_MAX);
+	return 0;
+}
+fs_initcall(simple_xattr_init);
diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index 72b891ab28bd..97bc7aca6025 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -50,6 +50,7 @@ enum ucount_type {
 	UCOUNT_MNT_NAMESPACES,
 	UCOUNT_CGROUP_NAMESPACES,
 	UCOUNT_TIME_NAMESPACES,
+	UCOUNT_XATTR_BYTES,
 #ifdef CONFIG_INOTIFY_USER
 	UCOUNT_INOTIFY_INSTANCES,
 	UCOUNT_INOTIFY_WATCHES,
diff --git a/include/linux/xattr.h b/include/linux/xattr.h
index 4cc4257de084..9bf52e8e4e37 100644
--- a/include/linux/xattr.h
+++ b/include/linux/xattr.h
@@ -110,11 +110,16 @@ struct simple_xattr_cache {
 	struct rhashtable *ht;
 };
 
+struct ucounts;
+
 struct simple_xattr {
 	struct rhash_head hash_node;
 	struct list_head *parent;
 	struct list_head node;
-	struct rcu_head rcu;
+	union {
+		struct ucounts *ucounts;	/* uncharged before call_rcu() */
+		struct rcu_head rcu;
+	};
 	char *name;
 	size_t size;
 	char value[] __counted_by(size);
diff --git a/kernel/ucount.c b/kernel/ucount.c
index 517142e5b9bf..66563a8ea9fd 100644
--- a/kernel/ucount.c
+++ b/kernel/ucount.c
@@ -82,6 +82,7 @@ static const struct ctl_table user_table[] = {
 	UCOUNT_ENTRY("max_mnt_namespaces"),
 	UCOUNT_ENTRY("max_cgroup_namespaces"),
 	UCOUNT_ENTRY("max_time_namespaces"),
+	UCOUNT_ENTRY("max_xattr_bytes"),
 #ifdef CONFIG_INOTIFY_USER
 	UCOUNT_ENTRY("max_inotify_instances"),
 	UCOUNT_ENTRY("max_inotify_watches"),

-- 
2.53.0

