Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348853;
	b=CWFwB2LdyNzH++n9Oc7xJqYYaUq88T2u7ZdTPSpG30NwBmJohIUTVjPIvYrDrEVKUCxI
	 uLuTbBFEmq9BnECpYEMv9dKuPW2paYI/a8IC8iZy8GC9VWSKJp6q46q7nKmfIlmvm5/4+
	 lnpH0B7pRSJZiH8+q0vFrQD5sr4/JREZ/gfECyWg0t6VUtKlnfKxFmE/j2TVRXTJ66MCR
	 ua/GcXExvLljiTVRiOqoauCEJwqiBryOpc9fenH5NIzksRddJN6/sxkf1Di5cz5kpFDsx
	 tUHZI0VRx5gUa2AJIGwhyqb/Brqn01o6Oaw4lfO7J9FLdfBdYjxU0YUMf6SU8KVOf1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348853;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HMqjQyKS8Qv+PPycHPxDrA9Y5rusH0031Y8F4NBMcoY=;
	b=4q5PxdudlQf5qr7gxpoXKIOnxrPcWT4qEnfmn/frWUtLzNM7rcwLaYY6w5pypJzMB25w
	 8H/A334PgKKrI1v6sqBCobEuv18Sd4bmZv5mKo73w9HfwhBb1HxYuv7vNNShJemLzqE2r
	 Nniy1jKek/VV5Zcv+ydH+kN+Dsf2DcrUBB5FXQahtEhbWS6ec49pKqxC270sa88uvZjrg
	 6Up8osSwF4GvczioQ9L/YEDYEeHEwOIs4iR4xR06AkrdnhmaJRbrbbg6ASBBKKcF6hVQm
	 EGQOjcnvOq8eyC5McfI9kdESzNzbo+lSXw5IMQcswxdNTWnk/lRIB2bQS3Nu7ZX9jXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=S77IkqXc;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52400606A6B4;
	Sun, 27 Dec 2026 05:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52400606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=S77IkqXc
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 96DFFC9358; Sun, 27 Dec 2026 14:20:51 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348851;
	bh=rmFfTyMteescGCJaSEW+iQvyq7OhMfWB8eN7uNzZ3O8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S77IkqXccnvpLlqGSP8asz3VSJes9hwA+U1ERHJ5HrTUD4Gxhaxt1Kt1a5YAwhd4E
	 GJERTf5jx9I6W2Y6qBTSyDswkv2+L0In+HlrvsecxwnyLRB4UO/LSqOvY2rfVFMz7n
	 0JbFwcv8sHLLYEzg0pk7TM8lD3+iZUjnrZiwwPozOKPkE6w85gpRM8bW2fiE4HaGQ5
	 ZjvdkSCA2S6dqDzPJJf6oRAy1V1/2iTslpun3DnsyDXxL6d63BlfE/s417eU8hXQE6
	 oIS6HxpYMXqmXxZ1HqjdrC7mHeMFvoAkaAqQXoYMccIOsvLBG5sXIJ5vUkOjRbBG6r
	 Ch0lbScREWw3A==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 11/11] fs/ntfs3: let streams follow the permissions of their file
Message-ID: <20261227-ntfs3-stream-names-11@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:37 +0900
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

The owner, the mode and the immutable and append-only flags belong to the
file. The inode of a stream gets a copy when it is set up, and the copy
was never updated. While it is in the cache, the stream follows the old
permissions of the file. A change made through the stream does not reach
the file until the next mount.

Copy them from the base inode to its stream inodes, in this direction
only, whenever the base changes. The VFS reads these fields from the
inode in many places, so a ->permission() that looks at the base would
not be enough.

Refuse chmod, chown, chattr and the DOS attributes on a stream with
EOPNOTSUPP. They would need the i_rwsem of the base inode, or a chown of
the file could race with them and leave a setuid bit that the old owner
has set. The caller already holds the one of the stream, and rename()
locks both in the order of their addresses, so taking the base here can
deadlock.

A write to a stream or a truncate still takes setuid and setgid away, now
from the file and all its streams. It does not have the i_rwsem of the
base either, so every change of the mode is made from the current i_mode
under ni_lock. Otherwise a setfacl at the same time could bring the bits
back.

The VFS sets S_NOSEC in an inode after a write, to skip that check the
next time. A chmod of the file clears it in the inode of the file only.
Clear SB_NOSEC so that a stream never gets it, and set it for the file
itself in ntfs_file_write_iter(), so that small writes to a file do not
become slower.

Copying to a stream with "cp -p" copies the data but then reports an
error, because it cannot set the mode.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/file.c    | 59 +++++++++++++++++++++++++++++++++++++++++++++-
 fs/ntfs3/inode.c   | 50 +++++++++++++++++++++++++++++++++++----
 fs/ntfs3/ntfs_fs.h |  2 ++
 fs/ntfs3/super.c   |  6 +++++
 fs/ntfs3/xattr.c   | 26 +++++++++++++++-----
 5 files changed, 132 insertions(+), 11 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 6b6e62b27ff..498ef1a92ee 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -148,6 +148,11 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (flags & ~(FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL))
 		return -EOPNOTSUPP;
 
+	if (!is_ni_base(ni)) {
+		/* The flags belong to the file. Change them there. */
+		return -EOPNOTSUPP;
+	}
+
 	if (flags & FS_IMMUTABLE_FL)
 		new_fl |= S_IMMUTABLE;
 
@@ -155,6 +160,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		new_fl |= S_APPEND;
 
 	inode_set_flags(inode, new_fl, S_IMMUTABLE | S_APPEND);
+	ntfs_share_perm(inode);
 
 	/* Save nodump flag to return in ntfs_getattr. */
 	if (flags & FS_NODUMP_FL)
@@ -740,6 +746,38 @@ out:
 	return err;
 }
 
+/*
+ * ntfs_setattr_ads - Change the owner or the mode through an ADS.
+ *
+ * They belong to the file, and a change needs the i_rwsem of its base inode.
+ * It cannot be taken here: the caller has the one of the ADS, and rename()
+ * takes both in the order of their addresses.
+ *
+ * Only a write or a truncate that takes away setuid and setgid is allowed.
+ */
+static int ntfs_setattr_ads(struct inode *inode, struct iattr *attr)
+{
+	struct ntfs_inode *ni = ntfs_i(inode);
+	struct inode *base = &ni->base->vfs_inode;
+
+	if ((attr->ia_valid & (ATTR_UID | ATTR_GID)) ||
+	    !(attr->ia_valid & ATTR_FORCE))
+		return -EOPNOTSUPP;
+
+	ni_lock(ni);
+	base->i_mode &= attr->ia_mode | ~(S_ISUID | S_ISGID);
+	ntfs_share_perm(base);
+	ni_unlock(ni);
+
+	attr->ia_valid &= ~ATTR_MODE;
+	mark_inode_dirty(base);
+
+	/* Like ntfs_setattr(), do not fail if the EAs cannot be written. */
+	ntfs_save_wsl_perm(base, NULL);
+
+	return 0;
+}
+
 /*
  * ntfs_setattr - inode_operations::setattr
  */
@@ -763,6 +801,14 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		goto out;
 
+	if (!is_ni_base(ni) &&
+	    (ia_valid & (ATTR_UID | ATTR_GID | ATTR_MODE))) {
+		err = ntfs_setattr_ads(inode, attr);
+		if (err)
+			goto out;
+		ia_valid = attr->ia_valid;
+	}
+
 	if (ia_valid & ATTR_SIZE) {
 		loff_t newsize, oldsize;
 
@@ -790,7 +836,14 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		}
 	}
 
-	setattr_copy(idmap, inode, attr);
+	if (ia_valid & (ATTR_UID | ATTR_GID | ATTR_MODE)) {
+		ni_lock(ni);
+		setattr_copy(idmap, inode, attr);
+		ntfs_share_perm(inode);
+		ni_unlock(ni);
+	} else {
+		setattr_copy(idmap, inode, attr);
+	}
 
 	if (!is_ni_base(ni)) {
 		ia_valid &= ~ATTR_SIZE;
@@ -1314,6 +1367,10 @@ static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		goto out;
 	}
 
+	/* See ntfs_fill_super(). An ADS must look at the mode each time. */
+	if (is_ni_base(ni) && !is_sxid(inode->i_mode))
+		inode->i_flags |= S_NOSEC;
+
 	if (WARN_ON(ni->ni_flags & NI_FLAG_COMPRESSED_MASK)) {
 		/* Should never be here, see ntfs_file_open(). */
 		ret = -EOPNOTSUPP;
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index ac5e1114053..bb0ce127305 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -522,6 +522,49 @@ out:
 	return err;
 }
 
+static void ntfs_copy_perm(struct inode *ads, const struct inode *base)
+{
+	ads->i_mode = base->i_mode;
+	ads->i_uid = base->i_uid;
+	ads->i_gid = base->i_gid;
+	inode_set_flags(ads, base->i_flags & (S_IMMUTABLE | S_APPEND),
+			S_IMMUTABLE | S_APPEND);
+}
+
+/*
+ * ntfs_share_perm - Copy the permissions of a base inode to its ADS inodes.
+ *
+ * The owner, the mode and the flags belong to the file. The VFS reads them
+ * from the inode it has, so each ADS inode needs a copy.
+ */
+void ntfs_share_perm(struct inode *inode)
+{
+	struct ntfs_inode *ads;
+
+	spin_lock(&inode->i_lock);
+	list_for_each_entry(ads, &ntfs_i(inode)->ads_list, ads_list)
+		ntfs_copy_perm(&ads->vfs_inode, inode);
+	spin_unlock(&inode->i_lock);
+}
+
+/*
+ * ntfs_set_mode - Set the bits of @mask in the mode of a base inode to those
+ * of @mode, and copy the result to its ADS inodes.
+ *
+ * ntfs_setattr_ads() can take setuid and setgid away at any time, because it
+ * does not have the i_rwsem of the base inode. So the new mode has to be made
+ * from i_mode under ni_lock.
+ */
+void ntfs_set_mode(struct inode *inode, umode_t mask, umode_t mode)
+{
+	struct ntfs_inode *ni = ntfs_i(inode);
+
+	ni_lock(ni);
+	inode->i_mode = (inode->i_mode & ~mask) | (mode & mask);
+	ntfs_share_perm(inode);
+	ni_unlock(ni);
+}
+
 /*
  * ntfs_init_ads_node
  *
@@ -639,15 +682,14 @@ ok:
 	inode->i_op = nb->vfs_inode.i_op;
 	inode->i_fop = nb->vfs_inode.i_fop;
 	inode->i_mapping->a_ops = nb->vfs_inode.i_mapping->a_ops;
-	inode->i_flags = nb->vfs_inode.i_flags;
-	inode->i_mode = nb->vfs_inode.i_mode;
-	inode->i_uid = nb->vfs_inode.i_uid;
-	inode->i_gid = nb->vfs_inode.i_gid;
+	/* The base can get a setuid bit later, so do not take S_NOSEC. */
+	inode->i_flags = nb->vfs_inode.i_flags & ~S_NOSEC;
 	inode->i_generation = NTFS_ADS_GENERATION |
 			      jhash(ni->file.ads.name, ads_len * sizeof(u16),
 				    nb->vfs_inode.i_generation);
 
 	spin_lock(&nb->vfs_inode.i_lock);
+	ntfs_copy_perm(inode, &nb->vfs_inode);
 	list_add(&ni->ads_list, &nb->ads_list);
 	spin_unlock(&nb->vfs_inode.i_lock);
 
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index fa08197b05d..6db40c030f5 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -839,6 +839,8 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 		      struct dentry *dentry, const struct cpu_str *uni,
 		      umode_t mode, dev_t dev, const char *symname, u32 size,
 		      struct ntfs_fnd *fnd);
+void ntfs_share_perm(struct inode *inode);
+void ntfs_set_mode(struct inode *inode, umode_t mask, umode_t mode);
 int ntfs_link_inode(struct inode *inode, struct dentry *dentry);
 int ntfs_unlink_name(struct inode *dir, const struct dentry *dentry,
 		     struct NTFS_DE *de, struct NTFS_DE **de2, int *undo_step);
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index ecf01ca78bf..d99e9484cd9 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -1357,6 +1357,12 @@ static int ntfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	}
 	sbi->options = options;
 	sb->s_flags |= SB_NODIRATIME;
+	/*
+	 * Do not let the VFS set S_NOSEC. If a file gets a setuid bit later, the
+	 * VFS clears S_NOSEC only in the inode of the file, not in those of its
+	 * ADS. ntfs_file_write_iter() sets it for the file.
+	 */
+	sb->s_flags &= ~SB_NOSEC;
 	sb->s_magic = 0x7366746e; // "ntfs"
 	sb->s_op = &ntfs_sops;
 	sb->s_export_op = &ntfs_export_ops;
diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index 49d490e626f..f0346287a4d 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -665,10 +665,12 @@ static noinline int ntfs_set_acl_ex(const struct mnt_idmap *idmap,
 
 	if (inode->i_mode != mode) {
 		umode_t old_mode = inode->i_mode;
-		inode->i_mode = mode;
+
+		/* An ACL sets the permission bits, and can only clear setgid. */
+		ntfs_set_mode(inode, 0777 | (~mode & S_ISGID), mode);
 		err = ntfs_save_wsl_perm(inode, NULL);
 		if (err) {
-			inode->i_mode = old_mode;
+			ntfs_set_mode(inode, 0777, old_mode);
 			goto out;
 		}
 	}
@@ -898,6 +900,11 @@ static noinline int ntfs_setxattr(const struct xattr_handler *handler,
 	if (!strcmp(name, SYSTEM_DOS_ATTRIB)) {
 		if (sizeof(u8) != size)
 			goto out;
+		if (!is_ni_base(ni)) {
+			/* They belong to the file. Change them there. */
+			err = -EOPNOTSUPP;
+			goto out;
+		}
 		/* system.dos_attrib only covers the low DOS attribute byte. */
 		new_fa = (ni->std_fa & ~cpu_to_le32(0xff)) |
 			 cpu_to_le32(*(u8 *)value);
@@ -913,6 +920,12 @@ static noinline int ntfs_setxattr(const struct xattr_handler *handler,
 		else
 			new_fa = cpu_to_le32(*(u32 *)value);
 
+		if (!is_ni_base(ni) && (new_fa & FILE_ATTRIBUTE_READONLY)) {
+			/* It belongs to the file. Change it there. */
+			err = -EOPNOTSUPP;
+			goto out;
+		}
+
 		if (S_ISREG(inode->i_mode)) {
 			/* Process compressed/sparsed in special way. */
 			ni_lock(ni);
@@ -933,10 +946,11 @@ set_new_fa:
 
 		if (ni->std_fa != new_fa) {
 			ni->std_fa = new_fa;
-			if (new_fa & FILE_ATTRIBUTE_READONLY)
-				inode->i_mode &= ~0222;
-			else
-				inode->i_mode |= 0222;
+			if (is_ni_base(ni))
+				ntfs_set_mode(inode, 0222,
+					      new_fa & FILE_ATTRIBUTE_READONLY ?
+						      0 :
+						      0222);
 			/* Std attribute always in primary record. */
 			ni->mi.dirty = true;
 			mark_inode_dirty(inode);
-- 
2.54.0 (Apple Git-157)

