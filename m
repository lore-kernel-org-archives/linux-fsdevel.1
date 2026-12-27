Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348838;
	b=ost78QAGtXeJXJfs+YhDYh6zMLtxUBYaQnzWxIySLau24/9DzvPyqlx0Eth7chsbwIgr
	 3p54s+gXSeJ0lCXY+FiYeQTsFmCB+fUXrPLzXVAK6FNm0vJ2B7iHVRFA57xP+qaJMqIMB
	 vgqICdhEGj8f6e10IafSDlHjMxLUd2uWvDWDI/BqjqLksgETdFzdqGWjQHPya6ojPp/mt
	 rF7ojbKxKS9MDn7gVOBjO0+AJ4eeBatV9a2XLw5ZzrcOLm/nylnNN7XuL0uxnaZlwq+zV
	 aZyyg6ep7XBqCYUTj+G4n6jR5ii803LFXe8JhB8bggCUQ3ILQBhKs9AjqZZRc4geLWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348838;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OMnYx4sqS5A+v0lKoDWMWDAC0LYJHOX+YL9OG0K1UAk=;
	b=A/aojqdXOhknzwFGGSpaPGq2USVCL+EKQibey9Fy1ws6nxincLnYnSTzeH6AMBLMHmIa
	 Bm8u6ts4NQT+gP52tsoVS1aPagVOXhjV7/LuUe0uYefcshsWJewjdNQKNxVpZG0vlMx8J
	 p5acUWSttfHDkFCP+LnG/OyyNhq/t3VGKn6SqVQNdiQnIpmoUnmNLE6XP2EIrkl69OFBS
	 4bn4ND794WTVELeUsLHacA0l83EO1w5FsBZ9pKV0kX/GNTWMmIGjQ2Rw5zlCXnwcl45Ws
	 EF4sQXdztwWt15GSUnV4axcqB7nowTbZH2mofW0uMfvVxY3NmweGY127m/oV+h8nT0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="KbbCB/eQ";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9110D606A33E;
	Sun, 27 Dec 2026 05:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9110D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=KbbCB/eQ
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id D59E6C9358; Sun, 27 Dec 2026 14:20:36 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348836;
	bh=Bo8vgcljHBKiXUHySPDq5JpRsEXjtWYlgvWLPv3gBDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KbbCB/eQhapRrPOjKgdLIVrO1B7j93D8Q75n7mI5nsAO2YPeDSVpgn+jXu2ThgNrE
	 2l3qV1uxXzZ0BPb67DN2cR6pazijTUaO9Kg+E5y3tlk/NTXNZJd0Bx7lGErFRsrygR
	 sA8MC2coLpClGD2EOKq1Hd7ADFdLJMOUf5l2C4UHVsUgPsjLSPVzZhoH8z9jlJdlpq
	 pNnmt0jcCDiXRlGTLYJDuzqsBdDjA2vFV3AF9OCChXtq1pWsYiajyluPS2cZ2zg6I9
	 aoGh7eT+Ug0dhD+kHm8k4bXXNgZl6L9clnOMOjR/al/LqkrtEmAzImDDKA+4P05Zl5
	 xRtgkfIarTb4w==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 04/11] fs/ntfs3: put the target of a failed rename back
Message-ID: <20261227-ntfs3-stream-names-4@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:30 +0900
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

ntfs_rename() unlinks an existing target first and then calls
ni_rename(). If something fails after the unlink, rename() returns an
error, but the target is gone and its data is freed.

This does not need a lack of memory. With the mount option
"windows_names", "mv x aux" over an existing "aux" is enough:
ni_add_name() refuses the name after the old "aux" has been removed.

Keep what ni_remove_name() has removed until the new name is in place,
and put it back with ni_remove_name_undo() on failure. Let
ni_remove_name() save the whole name for that: without its type, the long
name and the DOS name would not be a pair any more.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/frecord.c |  3 ++-
 fs/ntfs3/inode.c   | 62 ++++++++++++++++++++++++++++++++++++----------
 fs/ntfs3/namei.c   | 20 ++++++++++++++-
 fs/ntfs3/ntfs_fs.h |  5 ++++
 4 files changed, 75 insertions(+), 15 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index e0a1aa6b6d2..ef420053ef9 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -2689,7 +2689,8 @@ int ni_remove_name(struct ntfs_inode *dir_ni, struct ntfs_inode *ni,
 	if (!fname)
 		return -ENOENT;
 
-	memcpy(&de_name->dup, &fname->dup, sizeof(struct NTFS_DUP_INFO));
+	/* Keep all of the name, its type too, for ni_remove_name_undo(). */
+	memcpy(de_name, fname, de_key_size);
 	name_type = paired_name(fname->type);
 
 	/* Mark ntfs as dirty. It will be cleared at umount. */
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index f8d37db3e75..c1bd6783b52 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1990,28 +1990,23 @@ out:
 }
 
 /*
- * ntfs_unlink_inode
+ * ntfs_unlink_name - Remove a name of an inode from its directory.
  *
- * inode_operations::unlink
- * inode_operations::rmdir
+ * @de is a buffer of PATH_MAX bytes. ntfs_unlink_name_undo() needs it, @de2
+ * and @undo_step to put the name back.
  */
-int ntfs_unlink_inode(struct inode *dir, const struct dentry *dentry)
+int ntfs_unlink_name(struct inode *dir, const struct dentry *dentry,
+		     struct NTFS_DE *de, struct NTFS_DE **de2, int *undo_step)
 {
 	int err;
 	struct ntfs_sb_info *sbi = dir->i_sb->s_fs_info;
 	struct inode *inode = d_inode(dentry);
 	struct ntfs_inode *ni = ntfs_i(inode);
 	struct ntfs_inode *dir_ni = ntfs_i(dir);
-	struct NTFS_DE *de, *de2 = NULL;
-	int undo_remove;
 
 	if (ntfs_is_meta_file(sbi, ni->mi.rno))
 		return -EINVAL;
 
-	de = kzalloc(PATH_MAX, GFP_KERNEL);
-	if (!de)
-		return -ENOMEM;
-
 	ni_lock(ni);
 
 	if (S_ISDIR(inode->i_mode) && !dir_is_empty(inode)) {
@@ -2023,8 +2018,7 @@ int ntfs_unlink_inode(struct inode *dir, const struct dentry *dentry)
 	if (err < 0)
 		goto out;
 
-	undo_remove = 0;
-	err = ni_remove_name(dir_ni, ni, de, &de2, &undo_remove);
+	err = ni_remove_name(dir_ni, ni, de, de2, undo_step);
 
 	if (!err) {
 		drop_nlink(inode);
@@ -2033,7 +2027,7 @@ int ntfs_unlink_inode(struct inode *dir, const struct dentry *dentry)
 		inode_set_ctime_to_ts(inode, inode_get_ctime(dir));
 		if (inode->i_nlink)
 			mark_inode_dirty(inode);
-	} else if (!ni_remove_name_undo(dir_ni, ni, de, de2, undo_remove)) {
+	} else if (!ni_remove_name_undo(dir_ni, ni, de, *de2, *undo_step)) {
 		_ntfs_bad_inode(inode);
 	} else {
 		if (ni_is_dirty(dir))
@@ -2044,6 +2038,48 @@ int ntfs_unlink_inode(struct inode *dir, const struct dentry *dentry)
 
 out:
 	ni_unlock(ni);
+	return err;
+}
+
+/*
+ * ntfs_unlink_name_undo - Put back what ntfs_unlink_name() has removed.
+ */
+void ntfs_unlink_name_undo(struct inode *dir, struct inode *inode,
+			   struct NTFS_DE *de, struct NTFS_DE *de2,
+			   int undo_step)
+{
+	struct ntfs_inode *ni = ntfs_i(inode);
+
+	ni_lock(ni);
+
+	if (ni_remove_name_undo(ntfs_i(dir), ni, de, de2, undo_step)) {
+		/* inc_nlink() warns if it was the last link. */
+		set_nlink(inode, inode->i_nlink + 1);
+		mark_inode_dirty(inode);
+		mark_inode_dirty(dir);
+	} else {
+		_ntfs_bad_inode(inode);
+	}
+
+	ni_unlock(ni);
+}
+
+/*
+ * ntfs_unlink_inode
+ *
+ * inode_operations::unlink
+ * inode_operations::rmdir
+ */
+int ntfs_unlink_inode(struct inode *dir, const struct dentry *dentry)
+{
+	int err, undo_step = 0;
+	struct NTFS_DE *de, *de2 = NULL;
+
+	de = kzalloc(PATH_MAX, GFP_KERNEL);
+	if (!de)
+		return -ENOMEM;
+
+	err = ntfs_unlink_name(dir, dentry, de, &de2, &undo_step);
 	kfree(de);
 	return err;
 }
diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index f0dc8bfc007..09fda933c14 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -283,6 +283,8 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 	struct ntfs_inode *ni = ntfs_i(inode);
 	struct inode *new_inode = d_inode(new_dentry);
 	struct NTFS_DE *de, *new_de;
+	struct NTFS_DE *target_de = NULL, *target_de2 = NULL;
+	int undo_step = 0;
 	bool is_same;
 	/*
 	 * de		- memory of PATH_MAX bytes:
@@ -347,10 +349,17 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 	}
 
 	if (new_inode) {
+		target_de = kzalloc(PATH_MAX, GFP_KERNEL);
+		if (!target_de) {
+			err = -ENOMEM;
+			goto out;
+		}
+
 		/* Target name exists. Unlink it. */
 		dget(new_dentry);
 		ni_lock_dir(new_dir_ni);
-		err = ntfs_unlink_inode(new_dir, new_dentry);
+		err = ntfs_unlink_name(new_dir, new_dentry, target_de,
+				       &target_de2, &undo_step);
 		ni_unlock(new_dir_ni);
 		dput(new_dentry);
 		if (err)
@@ -381,7 +390,16 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 		ni_unlock(new_dir_ni);
 	ni_unlock(ni);
 	ni_unlock(dir_ni);
+
+	if (err && target_de) {
+		/* The target must survive a rename that failed. */
+		ni_lock_dir(new_dir_ni);
+		ntfs_unlink_name_undo(new_dir, new_inode, target_de, target_de2,
+				      undo_step);
+		ni_unlock(new_dir_ni);
+	}
 out:
+	kfree(target_de);
 	kfree(de);
 	return err;
 }
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index be069febe82..07a1fb3e320 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -829,6 +829,11 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 		      umode_t mode, dev_t dev, const char *symname, u32 size,
 		      struct ntfs_fnd *fnd);
 int ntfs_link_inode(struct inode *inode, struct dentry *dentry);
+int ntfs_unlink_name(struct inode *dir, const struct dentry *dentry,
+		     struct NTFS_DE *de, struct NTFS_DE **de2, int *undo_step);
+void ntfs_unlink_name_undo(struct inode *dir, struct inode *inode,
+			   struct NTFS_DE *de, struct NTFS_DE *de2,
+			   int undo_step);
 int ntfs_unlink_inode(struct inode *dir, const struct dentry *dentry);
 void ntfs_evict_inode(struct inode *inode);
 extern const struct iomap_ops ntfs_iomap_ops;
-- 
2.54.0 (Apple Git-157)

