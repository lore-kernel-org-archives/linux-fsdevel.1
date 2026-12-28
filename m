Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475493;
	b=lJ11ITC8phiCI+jWTglgQxJpcpgXzoSy+mR7SuOQlZEEv8ZE/8JIPSjw1A0VUOGyec6J
	 NYVvnWqdKkIxWa/KVKRWCeKS9wCt2HPvP3xIWMF1xfO3Wm4CtHu7EJAdOBVrJrcjASkoO
	 9VgrT0txsiCJdwJLdHgXBM5oxa8RvQ9bewvFgUKvIA1OGOQMHSSJkCRHAEmw3+Ym+24y1
	 wMiXksfjHzuE9IXRJjcTjrqUyUaukrV9sKcmiUPXbfdVmgjO2yVQV4oF3IGol16E1yqgU
	 WBox2g4V4kN+WXax6kmURvV1WduRgxQTy+b7t7dS0apMYVRKQdJPoGnjEAyKew/0i7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475493;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0T7w8M6dZvsUzX3HCO+BKFgYk73DHlz9J1bZ+/4LGPI=;
	b=UZjLuXIwuhu9pGYOXwU+gLDTEsTzaSCBKrfeeuDqA7NotEkAkiorG5GxOQiLHftKNXFN
	 c58l89/57jgTSkBch/g526eE0uB0vcQhwE1xjLij3KPROY/PfYb4qvP+kIgX1kS2ZRmPa
	 1I9blxygIS45/JWnLrOsNto0ko0ix4txl4qlaHPabnwis6hTuaW0sYyNN2Vk7J4ikft1a
	 LUejs1pKFJvT6oqbrdQGSqYu5fijFQCYFOiN8ZKA+Rb5U5v6LQ7pntQVYwp1iEEXIwZzK
	 m7otzIiOnFXhF5iv2zaoPc272U+7F5v/ofg8JT9ogvw0CjXBkpFV9+aTjrtK/9xy90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=feWx9ynY;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5FCA606A68D;
	Mon, 28 Dec 2026 16:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FCA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=feWx9ynY
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id EAB65C935A; Tue, 29 Dec 2026 01:31:31 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475491;
	bh=E5vFk02098CQ1yM3trcoA6zy/d1nj3ihDgdrsVBv2uE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=feWx9ynYU8GBCs4cuAOkMkngjWYbr/ukvvWDmX0Cak/nzexbBQ2Fl4/l5Y0er6oQt
	 0it533C5/mAPMVJsHV3ayJKYfFcUb7qH3ztIDYVBb5fzrqNHsCF52ZCElqZTZgwoZY
	 Zxe1zypzUyQlQIi68rUsM/3B3J6TI7KLzVkpBQSbQivgtBcEMrhifKBb9J0XcZs4JV
	 emOwqueY7rYMDCDlJ3M/K+nLXDWbZapTSoRVlrYXoZqXG7MrL9V9Lr84FR9J77j691
	 MmW1AUVtesShsAxGdE7tzhM/CPmHuCrkI1djkiMleD0uwxUymu0xFEaH7rJOuqocBj
	 H5SBxR79FVxIQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 11/13] fs/ntfs3: read POSIX ACLs in permission checks again
Date: Tue, 29 Dec 2026 01:30:59 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-11@snowrabbit.org>
In-Reply-To: <20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
	<20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Commit 75c5e0c9e5ca changed .get_inode_acl to .get_acl. The VFS uses
->get_acl() only for getfacl and the like. Permission checks,
posix_acl_chmod() and posix_acl_create() use ->get_inode_acl(), and
without it they take the file to have no ACL, unless the ACL is still in
the cache.

So after a new mount the ACL is ignored. A user whom it allows to write
is refused. The other way round, the group of the file gets the mask as
its rights although the ACL denies it, and an entry that denies a user
has no effect. A new file does not inherit the default ACL of its
directory, and chmod leaves the old mask on the disk.

Only a getfacl that comes first makes the ACL work, because it puts it
into the cache. If somebody other than the owner opens the file first,
"no ACL" goes into the cache, and then getfacl does not show the ACL
either.

Go back to ->get_inode_acl(), as the other filesystems with ACLs do. The
VFS puts the result into the cache then, so ntfs_get_acl() does not.

posix_acl_create() may now have to read the default ACL of the directory
from the disk, which takes the ni_lock of the directory. Call it before
ntfs_create_inode() takes that lock. The umask is applied to the mode
earlier then, as it already is with "acl=0".

Fixes: 75c5e0c9e5ca ("fs/ntfs3: Changed ntfs_get_acl() to use dentry")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: return EIO after a shutdown, before looking at the ACL.

 fs/ntfs3/file.c    |  2 +-
 fs/ntfs3/inode.c   | 12 +++++++++++-
 fs/ntfs3/namei.c   |  4 ++--
 fs/ntfs3/ntfs_fs.h |  5 ++---
 fs/ntfs3/xattr.c   | 26 ++++++++++----------------
 5 files changed, 26 insertions(+), 23 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 2e37acc6..6b6e62b2 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1617,7 +1617,7 @@ const struct inode_operations ntfs_file_inode_operations = {
 	.getattr	= ntfs_getattr,
 	.setattr	= ntfs_setattr,
 	.listxattr	= ntfs_listxattr,
-	.get_acl	= ntfs_get_acl,
+	.get_inode_acl	= ntfs_get_acl,
 	.set_acl	= ntfs_set_acl,
 	.fiemap		= ntfs_fiemap,
 	.fileattr_get	= ntfs_fileattr_get,
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 68874f47..f354fe86 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -10,6 +10,7 @@
 #include <linux/mpage.h>
 #include <linux/namei.h>
 #include <linux/nls.h>
+#include <linux/posix_acl.h>
 #include <linux/uio.h>
 #include <linux/writeback.h>
 #include <linux/iomap.h>
@@ -1455,6 +1456,7 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 	struct INDEX_ROOT *root, *dir_root;
 	struct NTFS_DE *e, *new_de = NULL;
 	struct REPARSE_DATA_BUFFER *rp = NULL;
+	struct posix_acl *default_acl, *acl;
 	bool rp_inserted = false;
 
 	/* New file will be resident or non resident. */
@@ -1462,6 +1464,11 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 
 	trace_ntfs3_create_inode(dir, dentry);
 
+	/* This can read the default ACL of @dir, which needs its ni_lock. */
+	err = posix_acl_create(dir, &mode, &default_acl, &acl);
+	if (err)
+		return err;
+
 	if (!fnd)
 		ni_lock_dir(dir_ni);
 
@@ -1878,7 +1885,7 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 
 #ifdef CONFIG_NTFS3_FS_POSIX_ACL
 	if (!S_ISLNK(mode) && (sb->s_flags & SB_POSIXACL)) {
-		err = ntfs_init_acl(idmap, inode, dir);
+		err = ntfs_init_acl(idmap, inode, default_acl, acl);
 		if (err)
 			goto out5;
 	} else
@@ -1973,6 +1980,9 @@ out1:
 	if (!fnd)
 		ni_unlock(dir_ni);
 
+	posix_acl_release(default_acl);
+	posix_acl_release(acl);
+
 	return err;
 }
 
diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index f733c384..3f4645a4 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -775,7 +775,7 @@ const struct inode_operations ntfs_dir_inode_operations = {
 	.rmdir		= ntfs_rmdir,
 	.mknod		= ntfs_mknod,
 	.rename		= ntfs_rename,
-	.get_acl	= ntfs_get_acl,
+	.get_inode_acl	= ntfs_get_acl,
 	.set_acl	= ntfs_set_acl,
 	.setattr	= ntfs_setattr,
 	.getattr	= ntfs_getattr,
@@ -789,7 +789,7 @@ const struct inode_operations ntfs_special_inode_operations = {
 	.setattr	= ntfs_setattr,
 	.getattr	= ntfs_getattr,
 	.listxattr	= ntfs_listxattr,
-	.get_acl	= ntfs_get_acl,
+	.get_inode_acl	= ntfs_get_acl,
 	.set_acl	= ntfs_set_acl,
 	.fileattr_get	= ntfs_fileattr_get,
 	.fileattr_set	= ntfs_fileattr_set,
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 0dce2a2c..4a784f6e 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -991,12 +991,11 @@ unsigned long ntfs_names_hash(const u16 *name, size_t len, const u16 *upcase,
 
 /* globals from xattr.c */
 #ifdef CONFIG_NTFS3_FS_POSIX_ACL
-struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
-			       struct dentry *dentry, int type);
+struct posix_acl *ntfs_get_acl(struct inode *inode, int type, bool rcu);
 int ntfs_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct posix_acl *acl, int type);
 int ntfs_init_acl(const struct mnt_idmap *idmap, struct inode *inode,
-		  struct inode *dir);
+		  struct posix_acl *default_acl, struct posix_acl *acl);
 #else
 #define ntfs_get_acl NULL
 #define ntfs_set_acl NULL
diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index cc14e24b..4962715c 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -544,12 +544,10 @@ out:
 #ifdef CONFIG_NTFS3_FS_POSIX_ACL
 
 /*
- * ntfs_get_acl - inode_operations::get_acl
+ * ntfs_get_acl - inode_operations::get_inode_acl
  */
-struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
-			       struct dentry *dentry, int type)
+struct posix_acl *ntfs_get_acl(struct inode *inode, int type, bool rcu)
 {
-	struct inode *inode = d_inode(dentry);
 	struct ntfs_inode *ni = ntfs_i(inode);
 	const char *name;
 	size_t name_len;
@@ -558,10 +556,16 @@ struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
 	int err;
 	void *buf;
 
+	if (rcu)
+		return ERR_PTR(-ECHILD);
+
 	/* Avoid any operation if inode is bad. */
 	if (unlikely(is_bad_ni(ni)))
 		return ERR_PTR(-EINVAL);
 
+	if (unlikely(ntfs3_forced_shutdown(inode->i_sb)))
+		return ERR_PTR(-EIO);
+
 	buf = kmalloc(PATH_MAX, GFP_KERNEL);
 	if (!buf)
 		return ERR_PTR(-ENOMEM);
@@ -597,9 +601,6 @@ struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
 		acl = ERR_PTR(err);
 	}
 
-	if (!IS_ERR(acl))
-		set_cached_acl(inode, type, acl);
-
 	kvfree(buf);
 
 	return acl;
@@ -699,19 +700,13 @@ int ntfs_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
  * Called from ntfs_create_inode().
  */
 int ntfs_init_acl(const struct mnt_idmap *idmap, struct inode *inode,
-		  struct inode *dir)
+		  struct posix_acl *default_acl, struct posix_acl *acl)
 {
-	struct posix_acl *default_acl, *acl;
-	int err;
-
-	err = posix_acl_create(dir, &inode->i_mode, &default_acl, &acl);
-	if (err)
-		return err;
+	int err = 0;
 
 	if (default_acl) {
 		err = ntfs_set_acl_ex(idmap, inode, default_acl,
 				      ACL_TYPE_DEFAULT, true);
-		posix_acl_release(default_acl);
 	} else {
 		inode->i_default_acl = NULL;
 	}
@@ -720,7 +715,6 @@ int ntfs_init_acl(const struct mnt_idmap *idmap, struct inode *inode,
 		if (!err)
 			err = ntfs_set_acl_ex(idmap, inode, acl,
 					      ACL_TYPE_ACCESS, true);
-		posix_acl_release(acl);
 	} else {
 		inode->i_acl = NULL;
 	}
-- 
2.54.0 (Apple Git-157)

