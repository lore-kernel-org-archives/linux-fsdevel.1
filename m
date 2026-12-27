Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348846;
	b=rcqke6jVzD00RhX9OZ/jFYOwxFsDJ+p8bKzYulWFr89W0qw/8Ipp7OSdvxzIUoC2X2Ph
	 VpZYdM6FBKDhg9rRePRoeGHh2x0bgPSDQAfaqNpfmfwzRyQSm2mqBqgelIrA/NJLMJ7qj
	 RJVa8Z59cKOzzc3pm8Z0zofNgTLVvHKbYjEkshJLeg+9i3rb8s5t4Hr6o2Cp6RnwKjeMu
	 JkqAjbJavouuZ/4GO3c9SLVcTmj5Iywlxpe5KNCK08+lzjztIhlwRABJKRATvEJ3Y4Oa2
	 uguWNHXvqPFd5XHyRc30AeWN5UnfBeD8B5KvvbUZCsl/1LAkehwfZFg0KkYgexjhhdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348846;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nI5Vzoj39k2gu6DRAoQX+vm722hdpe27p26Ehvc9B+o=;
	b=Tu5gbwqU7qHZTzhGY76WG1rOyuI/JPmsdbGBWuFPuIFUCDXXWO2dlUjPk7UgrB2WQY+M
	 +hz0/+b6C/6kf+W8fMXbVGw+dY98eN5nlrL3Kd4AV+bqQD/aKknnfeh5MChqUacAvRhFg
	 5ogiFurKfE/qD0pTZtszDrMuKT0NWdUb41qPwMEEFk7QWgx42gm5rtau94OYF2L31DJAZ
	 1EKQFm4w5wLQny1aZfdS8fPC1RsBaDKPkxF8fUO/t046/AjllQhj1EeSB/CYunAxPcABl
	 8zMJ841dFJEn7fptmcpHFXwxa0/ZLJPr4aRVXLBRTQbYuKc2d9YSizIYMlKodV+ceqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=md9IvzJM;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F042606A6A1;
	Sun, 27 Dec 2026 05:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F042606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=md9IvzJM
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 4F4DCC9358; Sun, 27 Dec 2026 14:20:45 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348845;
	bh=lR4soqFVIyWMI2/0hHB9xrP151ZpVYebso28X2Qg/nk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=md9IvzJMmZRqHhzW7CqzLQKdl8UfQMgDxWQbg20rsdJl149iyh14ICdRUjihyxG83
	 knVoLEm6IHv1eoSR/QBniKw9VknGSoLKeD9eGuNQsge4EZ4BKP59u00vVD3mmOZA9j
	 ISxUL9qaKlwfYWfZBBSoekxrQKi8AaNpnZ9IV5A3Nf913v13d0rY3XEtazQTQaR0T0
	 wWoka2BdaM640MxjCvRi4gLF5QHwNga+QWwoOFD5jPNdQMZZMgr06HT7YvR05OvWk6
	 XrcJ0xA5IW77tboI/uOPD+0GnYlaIMq4AEGDIvK6KSi4H59ZnkMEkRzqs9rJa8ArYV
	 sVAzls94nkcUg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 08/11] fs/ntfs3: read POSIX ACLs in permission checks again
Message-ID: <20261227-ntfs3-stream-names-8@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:34 +0900
In-Reply-To: <20261227-ntfs3-stream-names-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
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
 fs/ntfs3/file.c    |  2 +-
 fs/ntfs3/inode.c   | 12 +++++++++++-
 fs/ntfs3/namei.c   |  4 ++--
 fs/ntfs3/ntfs_fs.h |  5 ++---
 fs/ntfs3/xattr.c   | 23 +++++++----------------
 5 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 2e37acc6fd6..6b6e62b27ff 100644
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
index f60f437788d..9482b1234aa 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -11,6 +11,7 @@
 #include <linux/mpage.h>
 #include <linux/namei.h>
 #include <linux/nls.h>
+#include <linux/posix_acl.h>
 #include <linux/uio.h>
 #include <linux/writeback.h>
 #include <linux/iomap.h>
@@ -1450,6 +1451,7 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 	struct INDEX_ROOT *root, *dir_root;
 	struct NTFS_DE *e, *new_de = NULL;
 	struct REPARSE_DATA_BUFFER *rp = NULL;
+	struct posix_acl *default_acl, *acl;
 	bool rp_inserted = false;
 
 	/* New file will be resident or non resident. */
@@ -1457,6 +1459,11 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 
 	trace_ntfs3_create_inode(dir, dentry);
 
+	/* This can read the default ACL of @dir, which needs its ni_lock. */
+	err = posix_acl_create(dir, &mode, &default_acl, &acl);
+	if (err)
+		return err;
+
 	if (!fnd)
 		ni_lock_dir(dir_ni);
 
@@ -1873,7 +1880,7 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 
 #ifdef CONFIG_NTFS3_FS_POSIX_ACL
 	if (!S_ISLNK(mode) && (sb->s_flags & SB_POSIXACL)) {
-		err = ntfs_init_acl(idmap, inode, dir);
+		err = ntfs_init_acl(idmap, inode, default_acl, acl);
 		if (err)
 			goto out5;
 	} else
@@ -1968,6 +1975,9 @@ out1:
 	if (!fnd)
 		ni_unlock(dir_ni);
 
+	posix_acl_release(default_acl);
+	posix_acl_release(acl);
+
 	return err;
 }
 
diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index fcc4450dfe0..b11b5d1b797 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -680,7 +680,7 @@ const struct inode_operations ntfs_dir_inode_operations = {
 	.rmdir		= ntfs_rmdir,
 	.mknod		= ntfs_mknod,
 	.rename		= ntfs_rename,
-	.get_acl	= ntfs_get_acl,
+	.get_inode_acl	= ntfs_get_acl,
 	.set_acl	= ntfs_set_acl,
 	.setattr	= ntfs_setattr,
 	.getattr	= ntfs_getattr,
@@ -694,7 +694,7 @@ const struct inode_operations ntfs_special_inode_operations = {
 	.setattr	= ntfs_setattr,
 	.getattr	= ntfs_getattr,
 	.listxattr	= ntfs_listxattr,
-	.get_acl	= ntfs_get_acl,
+	.get_inode_acl	= ntfs_get_acl,
 	.set_acl	= ntfs_set_acl,
 	.fileattr_get	= ntfs_fileattr_get,
 	.fileattr_set	= ntfs_fileattr_set,
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index a9d75a4e625..fa08197b05d 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -1000,12 +1000,11 @@ unsigned long ntfs_names_hash(const u16 *name, size_t len, const u16 *upcase,
 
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
index f5e18ddf87a..5b42b5b2f44 100644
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
@@ -558,6 +556,9 @@ struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
 	int err;
 	void *buf;
 
+	if (rcu)
+		return ERR_PTR(-ECHILD);
+
 	/* Avoid any operation if inode is bad. */
 	if (unlikely(is_bad_ni(ni)))
 		return ERR_PTR(-EINVAL);
@@ -590,9 +591,6 @@ struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
 		acl = ERR_PTR(err);
 	}
 
-	if (!IS_ERR(acl))
-		set_cached_acl(inode, type, acl);
-
 	kfree(buf);
 
 	return acl;
@@ -692,19 +690,13 @@ int ntfs_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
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
@@ -713,7 +705,6 @@ int ntfs_init_acl(const struct mnt_idmap *idmap, struct inode *inode,
 		if (!err)
 			err = ntfs_set_acl_ex(idmap, inode, acl,
 					      ACL_TYPE_ACCESS, true);
-		posix_acl_release(acl);
 	} else {
 		inode->i_acl = NULL;
 	}
-- 
2.54.0 (Apple Git-157)

