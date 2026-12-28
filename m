Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475498;
	b=2LisLnRrBBi37MFqLOMKBdrdzfORjbgl2bMxoMnmUan0O90KcHszJ84z82/M8XO8UDVF
	 bBFxLsEJN/NBFC9tYM6SDlgpg5CSSB/fVQdwtYsgwPSJUuLtX6keYu1cEEQ97PnZm/NaV
	 SokcUKo/p/uCfAacbZOrIhMknNOvZeRJ0+BwAh0blMRT3Jje/I2oUfbVkjeXZFjD2ZdSA
	 VJ1jSAjaJ1XW6GUV4fTI6gPYEGSxoz+sL1hqmlEsxTZyKqnivvml3m9X10/YtnaevkQpq
	 iaPgmv4/MpAyNYR3NmiwnXVdCP4mK5UN71iC+CGAdupPntocZnTZi5fq/a0hPxLm5hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475498;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=82eLosP/+rNYYrA+RM1Wlbu5jUomfvxOQhGt/Huzefw=;
	b=BlcgOx/o+ficjytV2EI5RKwHpfbIBEOL3rEEVspqmpIxzD8VG1Bcx5nbe+AHcr6LSOLI
	 qqwJFzrhLaEymIIS9WtgjQWazrGd4n+sXGkqGHK1CCdrousGwTm2oHbwIKa1/hssXBGZo
	 SA+H6YuvOsG1ZdvGiy4rUtbGb5gjoKiwHZnCGivPccBnNZ/8kRlJJPD2DxNemtXs9MlGi
	 Z1fXGV0vensnXcl0vIbzPdrvIzzzxYNFek8R26nlHy17EOv7wquPqDjs5CN5fukt2sSow
	 MgK0FSQ+J7NiSqueaNNq3ZvPuNsisrv3z0C3IytUTklsjPT3Dz9THbv0iJ6LluxgZ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=kjpVta+M;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1581A606A6A4;
	Mon, 28 Dec 2026 16:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1581A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=kjpVta+M
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 22C5DC9358; Tue, 29 Dec 2026 01:31:36 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475496;
	bh=susotc/v0kCfUK6eJXct+XW9DbRhog+AaLU68PeX7u4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kjpVta+MXFL2VLyuvPFrhB9/aPL5jd6lZ9eikOaXcMWfLHXA3FC8fuWva0mnlgZKq
	 XP1XuPhP+Vl5sLwdh3SO/+M50+iznpKUHldT7ucZXC4WuATm7nzlcMCoVNWDFQkrsn
	 jEYgQk4JgegqPQGblvcRf07+70Nak5tYm+85oPYjCods/HuZQaeJghMo7kR0QnIc+o
	 PLJm73lb8E7uM0jyjpLRosxe+ARpgBDWpNg46cuda+seng+Z2Idpbn/t0e3yMid05R
	 IdPOUBf8BIViJ3LUk8aclKlr60Gm2zxK0TUNeZ76AT9QKFxFmaDWMaGCtlTl4b7Kca
	 zSL+G+Pxpkn4A==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 13/13] fs/ntfs3: let streams follow the permissions of their file
Date: Tue, 29 Dec 2026 01:31:01 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-13@snowrabbit.org>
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

The owner, the mode and the immutable, append-only and nodump flags
belong to the file. The inode of a stream gets a copy when it is set up,
and the copy was never updated. While it is in the cache, the stream
follows the old permissions of the file. A change made through the stream
does not reach the file until the next mount.

Copy them from the base inode to its stream inodes, in this direction
only, whenever the base changes. The VFS reads these fields from the
inode in many places, so a ->permission() that looks at the base would
not be enough.

Refuse chmod, chown, chattr and the system.* attributes on a stream with
EOPNOTSUPP. They would need the i_rwsem of the base inode, or a chown of
the file could race with them and leave a setuid bit that the old owner
has set. The caller already holds the one of the stream, and rename()
locks both in the order of their addresses, so taking the base here can
deadlock.

setuid, setgid and file capabilities are for the program in the file, not
for what is in its streams. Do not show them in a stream. Then a stream
that is executed does not get the rights of the file, and a write to a
stream has nothing to take away, neither from the stream nor from the
file.

The VFS changes i_flags of the stream inode before it calls ->setattr()
or ->set(), and not in one step with the copy made here. Copy the flags
again there, so that S_IMMUTABLE does not get lost.

Copying to a stream with "cp -p" copies the data but then reports an
error, because it cannot set the mode.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: do not show setuid, setgid and capabilities in a stream, instead of
taking them from the file on a write to the stream. Refuse the system.*
attributes too. Copy the flags again after the VFS has changed those of
the stream, and read nodump from the file.

 fs/ntfs3/file.c    | 19 +++++++++++++++++--
 fs/ntfs3/inode.c   | 31 ++++++++++++++++++++++++++++---
 fs/ntfs3/ntfs_fs.h |  1 +
 fs/ntfs3/xattr.c   | 35 +++++++++++++++++++++++++++++++++++
 4 files changed, 81 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 6b6e62b2..e88213ef 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -119,7 +119,7 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	if (is_encrypted(ni))
 		flags |= FS_ENCRYPT_FL;
 
-	if (ni->nodump)
+	if (ni->base->nodump)
 		flags |= FS_NODUMP_FL;
 
 	fileattr_fill_flags(fa, flags);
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
@@ -289,7 +295,7 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	if (inode->i_flags & S_APPEND)
 		stat->attributes |= STATX_ATTR_APPEND;
 
-	if (ni->nodump)
+	if (ni->base->nodump)
 		stat->attributes |= STATX_ATTR_NODUMP;
 
 	if (is_compressed(ni)) {
@@ -759,6 +765,13 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (unlikely(ntfs3_forced_shutdown(inode->i_sb)))
 		return -EIO;
 
+	if (!is_ni_base(ni) &&
+	    (ia_valid & (ATTR_UID | ATTR_GID | ATTR_MODE))) {
+		/* They belong to the file. Change them there. */
+		ntfs_share_perm(&ni->base->vfs_inode);
+		return -EOPNOTSUPP;
+	}
+
 	err = setattr_prepare(idmap, dentry, attr);
 	if (err)
 		goto out;
@@ -791,6 +804,8 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	}
 
 	setattr_copy(idmap, inode, attr);
+	if (ia_valid & (ATTR_UID | ATTR_GID | ATTR_MODE))
+		ntfs_share_perm(inode);
 
 	if (!is_ni_base(ni)) {
 		ia_valid &= ~ATTR_SIZE;
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index f354fe86..89b61657 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -521,6 +521,33 @@ out:
 	return err;
 }
 
+static void ntfs_copy_perm(struct inode *ads, const struct inode *base)
+{
+	ads->i_mode = base->i_mode & ~(S_ISUID | S_ISGID);
+	ads->i_uid = base->i_uid;
+	ads->i_gid = base->i_gid;
+	/* Without setuid and capabilities a write has nothing to remove. */
+	inode_set_flags(ads,
+			(base->i_flags & (S_IMMUTABLE | S_APPEND)) | S_NOSEC,
+			S_IMMUTABLE | S_APPEND | S_NOSEC);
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
 /*
  * ntfs_init_ads_node
  *
@@ -627,12 +654,10 @@ ok:
 	inode->i_fop = nb->vfs_inode.i_fop;
 	inode->i_mapping->a_ops = nb->vfs_inode.i_mapping->a_ops;
 	inode->i_flags = nb->vfs_inode.i_flags;
-	inode->i_mode = nb->vfs_inode.i_mode;
-	inode->i_uid = nb->vfs_inode.i_uid;
-	inode->i_gid = nb->vfs_inode.i_gid;
 	inode->i_generation = nb->vfs_inode.i_generation;
 
 	spin_lock(&nb->vfs_inode.i_lock);
+	ntfs_copy_perm(inode, &nb->vfs_inode);
 	list_add(&ni->ads_list, &nb->ads_list);
 	spin_unlock(&nb->vfs_inode.i_lock);
 
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 4a784f6e..97e877f9 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -835,6 +835,7 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 		      struct dentry *dentry, const struct cpu_str *uni,
 		      umode_t mode, dev_t dev, const char *symname, u32 size,
 		      struct ntfs_fnd *fnd);
+void ntfs_share_perm(struct inode *inode);
 int ntfs_link_inode(struct inode *inode, struct dentry *dentry);
 int ntfs_unlink_inode(struct inode *dir, const struct dentry *dentry);
 void ntfs_evict_inode(struct inode *inode);
diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index b31ea93e..6c60c664 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -186,6 +186,18 @@ out:
 	return err;
 }
 
+/*
+ * ntfs_is_file_cap - Are these the capabilities of the file of an ADS?
+ *
+ * They are for the program in the file, not for what is in the ADS.
+ */
+static bool ntfs_is_file_cap(const struct ntfs_inode *ni, const char *name,
+			     size_t name_len)
+{
+	return !is_ni_base(ni) && name_len == sizeof(XATTR_NAME_CAPS) - 1 &&
+	       !memcmp(name, XATTR_NAME_CAPS, name_len);
+}
+
 /*
  * ntfs_list_ea
  *
@@ -231,6 +243,12 @@ static ssize_t ntfs_list_ea(struct ntfs_inode *ni, char *buffer,
 			break;
 		}
 
+		if (off + ea_size <= size &&
+		    ntfs_is_file_cap(ni, ea->name, name_len)) {
+			off += ea_size;
+			continue;
+		}
+
 		if (buffer) {
 			/* Check if we can use field ea->name */
 			if (off + ea_size > size)
@@ -694,6 +712,7 @@ static noinline int ntfs_set_acl_ex(const struct mnt_idmap *idmap,
 			inode->i_mode = old_mode;
 			goto out;
 		}
+		ntfs_share_perm(inode);
 	}
 	set_cached_acl(inode, type, acl);
 	ntfs_forget_ads_acl(inode, type);
@@ -876,6 +895,11 @@ static int ntfs_getxattr(const struct xattr_handler *handler, struct dentry *de,
 		goto out;
 	}
 
+	if (ntfs_is_file_cap(ni, name, strlen(name))) {
+		err = -ENODATA;
+		goto out;
+	}
+
 	/* Deal with NTFS extended attribute. */
 	err = ntfs_get_ea(inode, name, strlen(name), buffer, size, NULL);
 
@@ -902,6 +926,13 @@ static noinline int ntfs_setxattr(const struct xattr_handler *handler,
 	struct ntfs_inode *ni = ntfs_i(inode);
 	enum FILE_ATTRIBUTE new_fa;
 
+	if (!is_ni_base(ni)) {
+		/* The VFS may have changed i_flags. */
+		ntfs_share_perm(&ni->base->vfs_inode);
+		if (ntfs_is_file_cap(ni, name, strlen(name)))
+			return -EOPNOTSUPP;
+	}
+
 	/*
 	 * system.dos_attrib and system.ntfs_attrib affect file permissions
 	 * because the READONLY flag is mapped to write permission bits.
@@ -916,6 +947,9 @@ static noinline int ntfs_setxattr(const struct xattr_handler *handler,
 	    !strcmp(name, SYSTEM_NTFS_SECURITY)) {
 		if (!inode_owner_or_capable(idmap, inode))
 			return -EPERM;
+		/* They belong to the file. Change them there. */
+		if (!is_ni_base(ni))
+			return -EOPNOTSUPP;
 	}
 
 	/* Dispatch request. */
@@ -961,6 +995,7 @@ set_new_fa:
 				inode->i_mode &= ~0222;
 			else
 				inode->i_mode |= 0222;
+			ntfs_share_perm(inode);
 			/* Std attribute always in primary record. */
 			ni->mi.dirty = true;
 			mark_inode_dirty(inode);
-- 
2.54.0 (Apple Git-157)

