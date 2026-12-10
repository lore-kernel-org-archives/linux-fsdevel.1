Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869729;
	b=mI+0HyvDIP3897BAIjPC36mWh1jNjTd5lNB26QWcZ3q8MmanlGD1oH5eYPgYj+pbKaiW
	 KxBYLCnHWBkUHEs6Hkap1GWWxSzIyJ5iN7CBUesPUEgId8g4NDF4R537fZdQp0DGTe3l4
	 KoQ9sbb0VthonW5JB/NxufERSei2vmMzmxwaYXLV06Q+KhJPbmUfgKngXUcTQu6/e2xAP
	 WaL08D2zgbG8TDDBJrMHNcT3Q0vvXI05tpQr5vWNB0r98PdaTD3sAWtfQPAhrCWylTxb/
	 jtg4xqlIFkzTezkWPCGpMPbmzAAw598ttczVxWm1kntqG605fjzEDPxu61GPfbPf0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869729;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W6AdjQSMVmnHsFDaWFrdnmPS9eOQHhxTRKQ9WucyPhw=;
	b=WK7odgH01VOsv1APmk8RLGiQ3gspgbptBAuSr+UJEnT454Qc9b2ZbNRBOMuCR6b12spy
	 vgXoWFYOvr//zdFuHE681Xf/XzgNMrhpc9QKFM76ZHrRQDyTE8qwjghiWffViVeQyzL1j
	 ZfFGBvG6VXTHiQMaUOikVpy8c+JGx7WGqEcQdcPIQMSAY9QFshOmgF+XXpAa3RS/a24Sb
	 8WnQ161C54WeYq/kS/qd4O+X06wet5tHRlN2uUBJcJwNppQm9dRw+HtLJ45AihLQxwsKj
	 02XlqVl2Cb90DmQJN/UCXhURr3XzkGLtWYIpwOs90wmBWsvc7bJCwbG/WfAl/m8/k9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="RGZ5h/wj";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99295606A31A;
	Thu, 10 Dec 2026 02:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99295606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RGZ5h/wj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796869728; x=1828405728;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=W6AdjQSMVmnHsFDaWFrdnmPS9eOQHhxTRKQ9WucyPhw=;
  b=RGZ5h/wjtHKKGlSsT1PGWmEO8OE4V2u/UKEnuKBTKPj5kvvKa7r6pxVw
   ey7KAju9Y8L5myeoyWS0xpUf0QkISKlrbjxaNJzpDbAc9SV6a4++C9Czr
   kMJQzKSvfWZSKbedGit+mBgi7MHEmJMStsnuODvl+1wxZ5AQ/6x9qzMkR
   8Uzwc1Vakp/9zgULE8EIu5vwzqMBhvjUMONTXujmGX7jH26x6uKjgGM6Z
   j1U+KSDvpeGJdL6CSHs3cwifc5QggtV0cRhe4P/o+umbmcLX9wFsWd8aM
   SEmoAyR8v9EwxCWYbr2ZSNMjZWApoh3rYlxxbIu9OsZe+WIY5TZPMgIF/
   A==;
X-CSE-ConnectionGUID: jfPePOKxQzCBFYtROSP0Kw==
X-CSE-MsgGUID: yzyFymFER52qu3Gsr4u6DQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5864982"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5864982"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:28:47 -0800
X-CSE-ConnectionGUID: 2NJN8K2tQcSBMgKzZ8jQtQ==
X-CSE-MsgGUID: gCT40lilRFaA9Bz/RuYpPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16072217"
Received: from linux-pnp-server-27.sh.intel.com ([10.239.147.41])
  by fmviesa010.fm.intel.com with ESMTP; 09 Dec 2026 18:28:44 -0800
From: Tianyou Li <tianyou.li@intel.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Bhavik Sachdev <b.sachdev1904@gmail.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Wangyang Guo <wangyang.guo@intel.com>,
	Pan Deng <pan.deng@intel.com>,
	Jiebin Sun <jiebin.sun@intel.com>,
	Zhiguo Zhou <zhiguo.zhou@intel.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] fs/namespace: publish a copied mount tree in one mount_lock section
Date: Thu, 10 Dec 2026 10:28:44 +0800
Message-ID: <20261210022844.525159-1-tianyou.li@intel.com>
X-Mailer: git-send-email 2.47.1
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

copy_tree() takes mount_lock twice for every mount it copies, to add the
clone to its superblock's list of mounts and to attach it, while its
caller holds namespace_sem for write. When mount namespaces are created
and torn down concurrently (container runtimes; bubblewrap sandboxes
around every tool call of a coding agent), mount_lock is mostly held by
final puts: the copier queues behind them 2N - 1 times for an N-mount
tree, and every other mount namespace operation waits for namespace_sem.

Clone the whole tree privately first, then add the clones to their
superblocks' lists and attach them in one mount_lock section
(publish_copy()). On an error, what was cloned is published and taken
apart by umount_tree() in the same section. A copy of a single mount
(when one mount propagates, say) takes mount_lock as before, and
clone_mnt() does not change for its other callers.

Until published, the copy is reachable only from copy_tree(), which
holds namespace_sem for write (now asserted): it is in no namespace and
not hashed, its peer groups are protected by namespace_sem, and expiry
lists already hold mounts that are not mounted yet. A clone not yet on
its superblock's list cannot hide a writer from
sb_prepare_remount_readonly(), as it has no users yet, nor let its
superblock go away, as it holds an active reference (s_active).

Two-socket Xeon 6767P (256 CPUs, cores and uncore at fixed frequencies),
34 mounts, three cold boots per kernel, interleaved; means over boots:

  N loops of "unshare -m true"    1      8     32    128    256
  before (namespaces per second) 706  2,003  1,897  1,807  1,797
  after                          703  2,056  2,198  2,177  2,247
                                       +3%   +16%   +21%   +25%

stress-ng 0.22.02 as the kernel test robot runs it: unshare +15%,
clone +22%, statmount unchanged; umount -2%, confirmed as code
placement.

Signed-off-by: Tianyou Li <tianyou.li@intel.com>
---
 fs/namespace.c | 137 ++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 113 insertions(+), 24 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index c0f3dca5c5c9..fb5ab0e6bb08 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -705,6 +705,8 @@ static inline void mnt_del_instance(struct mount *m)
 	struct mount **p = m->mnt_pprev_for_sb;
 	struct mount *next = m->mnt_next_for_sb;
 
+	/* copy_tree() must have published it */
+	VFS_WARN_ON_ONCE(!p);
 	if (next)
 		next->mnt_pprev_for_sb = p;
 	*p = next;
@@ -714,6 +716,8 @@ static inline void mnt_add_instance(struct mount *m, struct super_block *s)
 {
 	struct mount *first = s->s_mounts;
 
+	/* a mount is added once */
+	VFS_WARN_ON_ONCE(m->mnt_pprev_for_sb);
 	if (first)
 		first->mnt_pprev_for_sb = &m->mnt_next_for_sb;
 	m->mnt_next_for_sb = first;
@@ -1252,7 +1256,11 @@ static void commit_tree(struct mount *mnt)
 	touch_mnt_namespace(n);
 }
 
-static void setup_mnt(struct mount *m, struct dentry *root)
+/*
+ * Set up a new mount for @root, but do not add it to its superblock's
+ * list of mounts yet: the caller does that under mount_lock.
+ */
+static void __setup_mnt(struct mount *m, struct dentry *root)
 {
 	struct super_block *s = root->d_sb;
 
@@ -1261,9 +1269,14 @@ static void setup_mnt(struct mount *m, struct dentry *root)
 	m->mnt.mnt_root = dget(root);
 	m->mnt_mountpoint = m->mnt.mnt_root;
 	m->mnt_parent = m;
+}
+
+static void setup_mnt(struct mount *m, struct dentry *root)
+{
+	__setup_mnt(m, root);
 
 	guard(mount_locked_reader)();
-	mnt_add_instance(m, s);
+	mnt_add_instance(m, root->d_sb);
 }
 
 /**
@@ -1344,8 +1357,13 @@ struct vfsmount *vfs_kern_mount(struct file_system_type *type,
 }
 EXPORT_SYMBOL_GPL(vfs_kern_mount);
 
-static struct mount *clone_mnt(struct mount *old, struct dentry *root,
-					int flag)
+/*
+ * Clone @old at @root, without adding the clone to its superblock's list
+ * of mounts: clone_mnt() does that for a single clone, copy_tree() for all
+ * of its clones at once.
+ */
+static struct mount *__clone_mnt(struct mount *old, struct dentry *root,
+				 int flag)
 {
 	struct mount *mnt;
 	int err;
@@ -1374,7 +1392,7 @@ static struct mount *clone_mnt(struct mount *old, struct dentry *root,
 
 	mnt->mnt.mnt_idmap = mnt_idmap_get(mnt_idmap(&old->mnt));
 
-	setup_mnt(mnt, root);
+	__setup_mnt(mnt, root);
 
 	if (flag & CL_PRIVATE)	// we are done with it
 		return mnt;
@@ -1397,6 +1415,18 @@ static struct mount *clone_mnt(struct mount *old, struct dentry *root,
 	return ERR_PTR(err);
 }
 
+static struct mount *clone_mnt(struct mount *old, struct dentry *root,
+			       int flag)
+{
+	struct mount *mnt = __clone_mnt(old, root, flag);
+
+	if (!IS_ERR(mnt)) {
+		guard(mount_locked_reader)();
+		mnt_add_instance(mnt, mnt->mnt.mnt_sb);
+	}
+	return mnt;
+}
+
 static void cleanup_mnt(struct mount *mnt)
 {
 	/*
@@ -2330,11 +2360,58 @@ static bool mnt_ns_loop(struct dentry *dentry)
 	return current->nsproxy->mnt_ns->ns.ns_id >= mnt_ns->ns.ns_id;
 }
 
+/*
+ * Stick the clone @dst on the same expiry list as @src if that is on one.
+ * Only automounts are, so mount_lock is rarely taken here.
+ */
+static void copy_expiry(struct mount *dst, struct mount *src)
+{
+	/*
+	 * Only @src's own removal empties this, and that needs namespace_sem;
+	 * its neighbours come and go under mount_lock alone.
+	 */
+	if (data_race(list_empty(&src->mnt_expire)))
+		return;
+	guard(mount_writer)();
+	list_add(&dst->mnt_expire, &src->mnt_expire);
+}
+
+/*
+ * Add the clones of copy_tree() to their superblocks' lists of mounts and
+ * attach those on @pending: they are linked through mnt_child in the order
+ * they were cloned (each after its parent), with mnt_parent and mnt_mp
+ * already set.
+ *
+ * mount_lock must be held for write.
+ */
+static void publish_copy(struct mount *root, struct list_head *pending)
+{
+	struct mount *m, *n;
+
+	mnt_add_instance(root, root->mnt.mnt_sb);
+	list_for_each_entry_safe(m, n, pending, mnt_child) {
+		list_del_init(&m->mnt_child);
+		mnt_add_instance(m, m->mnt.mnt_sb);
+		attach_mnt(m, m->mnt_parent, m->mnt_mp);
+	}
+}
+
+/*
+ * The whole tree is cloned first and then published in one mount_lock
+ * section, instead of taking mount_lock twice per mount. Until then the
+ * clones are in no namespace, not hashed and not on their superblocks'
+ * lists; others can reach them only through peer groups and expiry lists,
+ * and both need namespace_sem, held here for write, to do anything with
+ * them.
+ */
 struct mount *copy_tree(struct mount *src_root, struct dentry *dentry,
 					int flag)
 {
 	struct mount *res, *src_parent, *src_root_child, *src_mnt,
 		*dst_parent, *dst_mnt;
+	LIST_HEAD(pending);
+
+	lockdep_assert_held_write(&namespace_sem);
 
 	if (!(flag & CL_COPY_UNBINDABLE) && IS_MNT_UNBINDABLE(src_root))
 		return ERR_PTR(-EINVAL);
@@ -2342,7 +2419,7 @@ struct mount *copy_tree(struct mount *src_root, struct dentry *dentry,
 	if (!(flag & CL_COPY_MNT_NS_FILE) && is_mnt_ns_file(dentry))
 		return ERR_PTR(-EINVAL);
 
-	res = dst_mnt = clone_mnt(src_root, dentry, flag);
+	res = dst_mnt = __clone_mnt(src_root, dentry, flag);
 	if (IS_ERR(dst_mnt))
 		return dst_mnt;
 
@@ -2382,32 +2459,44 @@ struct mount *copy_tree(struct mount *src_root, struct dentry *dentry,
 
 			src_parent = src_mnt;
 			dst_parent = dst_mnt;
-			dst_mnt = clone_mnt(src_mnt, src_mnt->mnt.mnt_root, flag);
+			dst_mnt = __clone_mnt(src_mnt, src_mnt->mnt.mnt_root, flag);
 			if (IS_ERR(dst_mnt))
 				goto out;
-			lock_mount_hash();
-			if (src_mnt->mnt.mnt_flags & MNT_LOCKED)
+			/* MNT_LOCKED changes only under namespace_sem */
+			if (READ_ONCE(src_mnt->mnt.mnt_flags) & MNT_LOCKED)
 				dst_mnt->mnt.mnt_flags |= MNT_LOCKED;
-			if (unlikely(flag & CL_EXPIRE)) {
-				/* stick the duplicate mount on the same expiry
-				 * list as the original if that was on one */
-				if (!list_empty(&src_mnt->mnt_expire))
-					list_add(&dst_mnt->mnt_expire,
-						 &src_mnt->mnt_expire);
-			}
-			attach_mnt(dst_mnt, dst_parent, src_parent->mnt_mp);
-			unlock_mount_hash();
+			/*
+			 * Where publish_copy() attaches it; mnt_parent also
+			 * lets this walk climb back up the copy.
+			 */
+			dst_mnt->mnt_parent = dst_parent;
+			dst_mnt->mnt_mp = src_mnt->mnt_mp;
+			list_add_tail(&dst_mnt->mnt_child, &pending);
+			if (unlikely(flag & CL_EXPIRE))
+				copy_expiry(dst_mnt, src_mnt);
 		}
 	}
-	return res;
+
+	/*
+	 * Nothing below the root was copied (when one mount propagates,
+	 * say): there is nothing to attach, so take mount_lock as
+	 * clone_mnt() does.
+	 */
+	if (list_empty(&pending)) {
+		read_seqlock_excl(&mount_lock);
+		mnt_add_instance(res, res->mnt.mnt_sb);
+		read_sequnlock_excl(&mount_lock);
+		return res;
+	}
 
 out:
-	if (res) {
-		lock_mount_hash();
+	lock_mount_hash();
+	/* umount_tree() takes apart only a published tree */
+	publish_copy(res, &pending);
+	if (IS_ERR(dst_mnt))
 		umount_tree(res, UMOUNT_SYNC);
-		unlock_mount_hash();
-	}
-	return dst_mnt;
+	unlock_mount_hash();
+	return IS_ERR(dst_mnt) ? dst_mnt : res;
 }
 
 static inline bool extend_array(struct path **res, struct path **to_free,

base-commit: 63fab288c315eefa7e58aa0bf0d8ee84cdf10b9b
-- 
2.47.1

