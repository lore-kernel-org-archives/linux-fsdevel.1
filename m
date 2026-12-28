Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475479;
	b=cClDEd2OBB/PiZwPRrD7ZUaYDxSVyOkID43C7RpuM65apaoWG8m58ITl19aaVloHTuyb
	 1x8AiaDfB7OI6wyiUX2nLPNO8sTLFvItjHaLhQ4+3Qa+ZzN95i0WR49hH20YdWoUttafK
	 VXtcROsFFTLkCWAUryMmgpyJ/6U4WbmHrz8RFzHdyxrU34lAdxCIyESn7P2qG1RSQBU9o
	 CJUQzHayZ/sJ08kDt5fQrbJFRMsTE59hFFPOAF9tZlOvJcfSgf+MvXbRv3+rQd8+3eQ2Z
	 UeNXoTgsBing3s6EBjFG18JQGkOCfc0/ry5t5RI5ypAuJGEos1IamVb/np5W9mUC1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475479;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L5Qp8nRUCc/rGbQLOv8N7TbNwtGBOwZTvDMfHisliG4=;
	b=GlxQm9wLC3KkTzJTxI50fxzxIrHBLL7XJhMkV6yF3PA2PtK2PfwxdMZIqLD0knMpzxCH
	 dVv6EvaI3TQl78kUnRvSLxVdpF73GdXuGv+KwKz15ae+REnoWB4pAnguI+p36DVqZdPlO
	 fReWDY3tmYyIFR3p9PHjVSXg+IFTWovJWFAzaGlmfdvbvVMPjg3HKfTk1ia/l2nnF9UAR
	 jAIQQ8irMbjb6UWcumO9++27Gryngbg/QFZaeVkrqCqdGLBQtjhay0Hlf3KBxaIClUO/y
	 ueFm2TqGNRHT6ICmQn5k+kdEKmf+AKgSvGiKiXQe3g2j3fi9z5+iMpW5S800bos3WcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=ZF5P6obn;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 169E9606A68B;
	Mon, 28 Dec 2026 16:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169E9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=ZF5P6obn
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 36DCEC9358; Tue, 29 Dec 2026 01:31:17 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475477;
	bh=d78a3fTXJnuIwHOdQIuUpckcfY86W8QaDOHxFc/j+hU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZF5P6obnGG6neF7Nj8evulQIalKSnrJS8nKyiqTFIAU32h9r7DWHK2xvuEnNk4nfa
	 xM/eLAF2EJEINaHsPAQu8pdyGlm2R1B/fvnYDCp9tXzJA5z8UTcjeqq9GdJmnKbBHW
	 Hnw0aiLtYQshBwiss9narPSiMC+OWnRJb/jLi8lswyWIJ2fyk3UEg5hGH/s231t8LT
	 vQC1DEAxg1PfabU1dGnExAu6lf0OHUzturLOGsQ0MMF9Lq0ikbvALwz20lGuMjeLp0
	 d1fiyBwTsnE3bBdSENVwk06eeXseDdwLiJEzNKtuVxHSGes+Ub43CUcMN0SsDFkqZX
	 +HNtLgyEyBDLw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 04/13] fs/ntfs3: put the target of a failed rename back
Date: Tue, 29 Dec 2026 01:30:52 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-4@snowrabbit.org>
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

Hold the ni_lock of the target from the removal to the end, so that
nobody writes it while it has no name, and change its link count and the
times only when the rename has succeeded. If the name cannot be put back,
ni_remove_name_undo() now takes away the attribute it has just added, and
the target becomes a bad inode with its link count unchanged, so its
clusters are not freed.

Refuse a stream as the target. While "f:s" is open, its name stays in the
cache over a remount without "ads". "mv f f:s" would then find it, and
wait for the ni_lock of "f", which it holds itself. EINVAL is also what
this rename returns with "ads".

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: hold the ni_lock of the target until the rename is over, change its
link count and the times only after a success, refuse a bad target or a
stream, and take back the attribute if the name cannot be put back.

 fs/ntfs3/frecord.c | 18 ++++++---
 fs/ntfs3/namei.c   | 91 +++++++++++++++++++++++++++++++++++++++++-----
 fs/ntfs3/ntfs_fs.h |  7 ++++
 3 files changed, 102 insertions(+), 14 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index e0a1aa6b..ce2f72db 100644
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
@@ -2739,6 +2740,8 @@ bool ni_remove_name_undo(struct ntfs_inode *dir_ni, struct ntfs_inode *ni,
 {
 	struct ntfs_sb_info *sbi = ni->mi.sbi;
 	struct ATTRIB *attr;
+	struct ATTR_LIST_ENTRY *le;
+	struct mft_inode *mi;
 	u16 de_key_size;
 
 	ni = ni->base;
@@ -2746,7 +2749,7 @@ bool ni_remove_name_undo(struct ntfs_inode *dir_ni, struct ntfs_inode *ni,
 	case 4:
 		de_key_size = le16_to_cpu(de2->key_size);
 		if (ni_insert_resident(ni, de_key_size, ATTR_NAME, NULL, 0,
-				       &attr, NULL, NULL))
+				       &attr, &mi, &le))
 			return false;
 		memcpy(Add2Ptr(attr, SIZEOF_RESIDENT), de2 + 1, de_key_size);
 
@@ -2756,22 +2759,27 @@ bool ni_remove_name_undo(struct ntfs_inode *dir_ni, struct ntfs_inode *ni,
 		de2->flags = 0;
 		de2->res = 0;
 
-		if (indx_insert_entry(&dir_ni->dir, dir_ni, de2, sbi, NULL, 1))
+		if (indx_insert_entry(&dir_ni->dir, dir_ni, de2, sbi, NULL,
+				      1)) {
+			ni_remove_attr_le(ni, attr, mi, le);
 			return false;
+		}
 		fallthrough;
 
 	case 2:
 		de_key_size = le16_to_cpu(de->key_size);
 
 		if (ni_insert_resident(ni, de_key_size, ATTR_NAME, NULL, 0,
-				       &attr, NULL, NULL))
+				       &attr, &mi, &le))
 			return false;
 
 		memcpy(Add2Ptr(attr, SIZEOF_RESIDENT), de + 1, de_key_size);
 		mi_get_ref(&ni->mi, &de->ref);
 
-		if (indx_insert_entry(&dir_ni->dir, dir_ni, de, sbi, NULL, 1))
+		if (indx_insert_entry(&dir_ni->dir, dir_ni, de, sbi, NULL, 1)) {
+			ni_remove_attr_le(ni, attr, mi, le);
 			return false;
+		}
 	}
 
 	return true;
diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index 2e0d49b1..032796dd 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -275,6 +275,38 @@ static int ntfs_rmdir(struct inode *dir, struct dentry *dentry)
 	return err;
 }
 
+/*
+ * ntfs_remove_target - Take the name of the target of a rename away.
+ *
+ * @de is a buffer of PATH_MAX bytes. ni_remove_name_undo() needs it, @de2 and
+ * @undo_step to put the name back. The caller changes i_nlink once the rename
+ * has succeeded.
+ */
+static int ntfs_remove_target(struct ntfs_inode *dir_ni, struct ntfs_inode *ni,
+			      const struct qstr *name, struct NTFS_DE *de,
+			      struct NTFS_DE **de2, int *undo_step)
+{
+	struct ntfs_sb_info *sbi = ni->mi.sbi;
+	struct inode *inode = &ni->vfs_inode;
+	int err;
+
+	if (ntfs_is_meta_file(sbi, ni->mi.rno))
+		return -EINVAL;
+
+	if (S_ISDIR(inode->i_mode) && !dir_is_empty(inode))
+		return -ENOTEMPTY;
+
+	err = fill_name_de(sbi, de, name, NULL);
+	if (err < 0)
+		return err;
+
+	err = ni_remove_name(dir_ni, ni, de, de2, undo_step);
+	if (err && !ni_remove_name_undo(dir_ni, ni, de, *de2, *undo_step))
+		_ntfs_bad_inode(inode);
+
+	return err;
+}
+
 /*
  * ntfs_rename - inode_operations::rename
  */
@@ -290,7 +322,10 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 	struct inode *inode = d_inode(dentry);
 	struct ntfs_inode *ni = ntfs_i(inode);
 	struct inode *new_inode = d_inode(new_dentry);
+	struct ntfs_inode *new_ni = new_inode ? ntfs_i(new_inode) : NULL;
 	struct NTFS_DE *de, *new_de;
+	struct NTFS_DE *target_de = NULL, *target_de2 = NULL;
+	int undo_step = 0;
 	bool is_same;
 	/*
 	 * de		- memory of PATH_MAX bytes:
@@ -309,7 +344,7 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 	}
 
 	/* Avoid any operation if inode is bad. */
-	if (unlikely(is_bad_ni(ni)))
+	if (unlikely(is_bad_ni(ni) || (new_ni && is_bad_ni(new_ni))))
 		return -EINVAL;
 
 	if (unlikely(ntfs3_forced_shutdown(sb)))
@@ -354,15 +389,22 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 			goto out;
 	}
 
-	if (new_inode) {
-		/* Target name exists. Unlink it. */
-		dget(new_dentry);
-		ni_lock_dir(new_dir_ni);
-		err = ntfs_unlink_inode(new_dir, new_dentry);
-		ni_unlock(new_dir_ni);
-		dput(new_dentry);
-		if (err)
+	if (new_ni) {
+		/*
+		 * A stream is not a target. While "f:s" is open, its name
+		 * outlives a remount without "ads", and the stream shares
+		 * the ni_lock of its file, which may be @ni.
+		 */
+		if (!is_ni_base(new_ni)) {
+			err = -EINVAL;
 			goto out;
+		}
+
+		target_de = kzalloc(PATH_MAX, GFP_KERNEL);
+		if (!target_de) {
+			err = -ENOMEM;
+			goto out;
+		}
 	}
 
 	ni_lock_dir(dir_ni);
@@ -370,9 +412,27 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 	if (dir_ni != new_dir_ni)
 		ni_lock_dir2(new_dir_ni);
 
+	if (new_ni) {
+		/*
+		 * Target name exists. Remove it, and keep the target locked
+		 * until the new name is in place or the old one is back.
+		 */
+		ni_lock_target(new_ni);
+		err = ntfs_remove_target(new_dir_ni, new_ni,
+					 &new_dentry->d_name, target_de,
+					 &target_de2, &undo_step);
+		if (err)
+			goto out_unlock;
+	}
+
 	err = ni_rename(dir_ni, new_dir_ni, ni, de, new_de);
 	if (!err) {
 		simple_rename_timestamp(dir, dentry, new_dir, new_dentry);
+		if (new_inode) {
+			drop_nlink(new_inode);
+			if (new_inode->i_nlink)
+				mark_inode_dirty(new_inode);
+		}
 		mark_inode_dirty(inode);
 		mark_inode_dirty(dir);
 		if (dir != new_dir)
@@ -383,13 +443,26 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 
 		if (IS_DIRSYNC(new_dir))
 			ntfs_sync_inode(new_dir);
+	} else if (new_ni && !ni_remove_name_undo(new_dir_ni, new_ni, target_de,
+						  target_de2, undo_step)) {
+		/* The target must survive a rename that failed. */
+		_ntfs_bad_inode(new_inode);
 	}
 
+out_unlock:
+	if (new_ni) {
+		if (err && ni_is_dirty(new_inode))
+			mark_inode_dirty(new_inode);
+		if (err && ni_is_dirty(new_dir))
+			mark_inode_dirty(new_dir);
+		ni_unlock(new_ni);
+	}
 	if (dir_ni != new_dir_ni)
 		ni_unlock(new_dir_ni);
 	ni_unlock(ni);
 	ni_unlock(dir_ni);
 out:
+	kfree(target_de);
 	kfree(de);
 	return err;
 }
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index be069feb..dbdf5688 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -350,6 +350,7 @@ struct mft_inode {
 
 /* Nested class for ntfs_inode::ni_lock. */
 enum ntfs_inode_mutex_lock_class {
+	NTFS_INODE_MUTEX_TARGET = 0, /* of a rename, taken last */
 	NTFS_INODE_MUTEX_DIRTY = 1,
 	NTFS_INODE_MUTEX_SECURITY,
 	NTFS_INODE_MUTEX_OBJID,
@@ -1278,6 +1279,12 @@ static inline void ni_lock_dir2(struct ntfs_inode *ni)
 	mutex_lock_nested(&ni->base->ni_lock, NTFS_INODE_MUTEX_PARENT2);
 }
 
+/* Lock the target of a rename, after the directories and the source. */
+static inline void ni_lock_target(struct ntfs_inode *ni)
+{
+	mutex_lock_nested(&ni->base->ni_lock, NTFS_INODE_MUTEX_TARGET);
+}
+
 static inline void ni_unlock(struct ntfs_inode *ni)
 {
 	mutex_unlock(&ni->base->ni_lock);
-- 
2.54.0 (Apple Git-157)

