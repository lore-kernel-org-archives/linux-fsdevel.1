Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836785;
	b=CNdHVYVS7dy0LectF3B0NSMl+isNXgv4LwgtlCGXpUJsLJVxGQojeiJQLplUFijuxwEQ
	 54k3VcN1emV5UIMrLvn3UaUtFq09j6YNRFGkkJOOMxbT7mo4A8m7cV4mj35+xURygt0B+
	 1swOlfDHQ3CXsaCKtqrkAgdaZfBxan9q7wh2fp5c5GKVRRgnqHS7FvZxe9Jfrj7XgtNgL
	 h8IOdvhwG0oOsxt0lF4IdhCNW1uQ3xyCl3DYDXPa3Ayu/sapy1k5Cz6P7ke0SALKg28qd
	 RJvwE7mtbptvpqpaSofdCjnVEPfV2RUh9PuY+G1OCetQKigGwbOuM6fpXBUO82JqZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836785;
	h=DMARC-Filter:Received:From:Date:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZuxShInlWY/tqamrreGGOlzOIR67qYi9mc0qNlCwcDo=;
	b=zQvX/ECmOsEeKSI6lUedciEwYKoE+hu6xAsmUEWy2Xf3XEqbkAjr4UNIesEsVwr+gh2C
	 KH009d5Hx/UMvEtzWAZZK9T/YmY6VjnJZumQ2rTdmz5umdwVInkzcqj8quvVNOCVs80+D
	 nISx4Gz+rtCAI3Of7ssNjOB+Rq8RwLwTUpBTMeFcNNvyiE1YjwaPSp6XcmBWhGMO6jac/
	 rr/39DKm3jDU8MofRJVPde1yKZU9rSXhke/oVwff4GVmQ6KJ9BKSnzrQ+EdrmUwwB2yVq
	 KcFHKqpvPIEQ+ZXEp5t3RNqLxEERiDTKE0O6rd1cXTAZ7eV5C+t2RgiOd4bUeQtirow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2340E606A330;
	Wed,  9 Dec 2026 17:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2340E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 6E81AC9331; Thu, 10 Dec 2026 02:19:44 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Thu, 10 Dec 2026 12:00:04 +0900
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] fs/ntfs3: create a symlink to a directory as a directory
Message-ID: <20261210-ntfs3-dirlink@snowrabbit.org>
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

Windows opens a symlink to a directory only if the link itself has
FILE_ATTRIBUTE_DIRECTORY, and refuses one without it with "Access is
denied".  ntfs3 creates every symlink as a file, because looking up the
target with kern_path() hangs: the parent directory is locked by the VFS.

Resolve a relative target with the index of this volume instead, walking
up the dentries for leading "..", and create the link with an index root
and the directory flag when the target is a directory.  The code that
builds such a record was already there.  A target that is absolute,
missing, or passes through another symlink still gives a file, as
before.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
Tested on mainline b83b037f934e with KASAN and lock debugging.  Twelve
links (relative, "..", trailing '/', through another link, absolute,
missing) resolve the same on Linux before and after, also after a
remount.  On Windows Server 2025 the four links to directories used to
give "Access is denied" and now list the directory; chkdsk reports no
problems.  A link whose target was replaced by a file after it was made
gives "The directory name is invalid", as one made with mklink /D does.

 fs/ntfs3/inode.c | 117 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 91 insertions(+), 26 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d18..f23ecc6f4 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1387,6 +1387,86 @@ out:
 	return ERR_PTR(err);
 }
 
+/*
+ * ntfs_symlink_to_dir - Does a new symlink point to a directory?
+ *
+ * Windows opens a symlink to a directory only if the link itself is a
+ * directory with a reparse point, and one to a file only if it is not.
+ * Resolve a relative target inside this volume with the index alone:
+ * @dir is locked by the VFS, so a path lookup through it would hang.
+ * Leading ".." go up the dentries above @dentry.  Anything else - an
+ * absolute target, a target that is missing, a stream, or one that
+ * passes through another symlink - is taken to be a file, as before.
+ */
+static bool ntfs_symlink_to_dir(struct inode *dir, struct dentry *dentry,
+				const char *symname)
+{
+	struct ntfs_sb_info *sbi = dir->i_sb->s_fs_info;
+	struct dentry *parent = dget_parent(dentry);
+	struct inode *cur = igrab(dir);
+	struct inode *next;
+	struct cpu_str *uni;
+	const char *p = symname, *end;
+	bool down = false, ret = false;
+	int err;
+
+	uni = kmalloc(PATH_MAX, GFP_KERNEL);
+	if (!uni || !cur || *p == '/')
+		goto out;
+
+	for (; *p; p = end) {
+		while (*p == '/')
+			p++;
+		if (!*p)
+			break;
+		end = strchrnul(p, '/');
+
+		if (end - p == 1 && p[0] == '.')
+			continue;
+
+		if (end - p == 2 && p[0] == '.' && p[1] == '.') {
+			struct dentry *up;
+
+			if (down || IS_ROOT(parent))
+				goto out;
+			up = dget_parent(parent);
+			dput(parent);
+			parent = up;
+			iput(cur);
+			cur = igrab(d_inode(parent));
+			if (!cur)
+				goto out;
+			continue;
+		}
+
+		/* "name:stream" names a stream, never a directory. */
+		if (!S_ISDIR(cur->i_mode) || memchr(p, ':', end - p))
+			goto out;
+
+		err = ntfs_nls_to_utf16(sbi, p, end - p, uni, NTFS_NAME_LEN,
+					UTF16_HOST_ENDIAN);
+		if (err < 0)
+			goto out;
+
+		ni_lock_dir(ntfs_i(cur));
+		next = dir_search(cur, uni);
+		ni_unlock(ntfs_i(cur));
+		if (IS_ERR_OR_NULL(next))
+			goto out;
+
+		iput(cur);
+		cur = next;
+		down = true;
+	}
+
+	ret = S_ISDIR(cur->i_mode);
+out:
+	kfree(uni);
+	iput(cur);
+	dput(parent);
+	return ret;
+}
+
 /*
  * ntfs_create_inode
  *
@@ -1426,12 +1506,16 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 	struct NTFS_DE *e, *new_de = NULL;
 	struct REPARSE_DATA_BUFFER *rp = NULL;
 	bool rp_inserted = false;
+	bool link_to_dir;
 
 	/* New file will be resident or non resident. */
 	const bool new_file_resident = 1;
 
 	trace_ntfs3_create_inode(dir, dentry);
 
+	/* Before @dir_ni is locked: this searches it. */
+	link_to_dir = S_ISLNK(mode) && ntfs_symlink_to_dir(dir, dentry, symname);
+
 	if (!fnd)
 		ni_lock_dir(dir_ni);
 
@@ -1462,33 +1546,13 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 		if (dir->i_ino == MFT_REC_ROOT)
 			fa &= ~(FILE_ATTRIBUTE_HIDDEN | FILE_ATTRIBUTE_SYSTEM);
 	} else if (S_ISLNK(mode)) {
-		/* It is good idea that link should be the same type (file/dir) as target */
-		fa = FILE_ATTRIBUTE_REPARSE_POINT;
-
 		/*
-		 * Linux: there are dir/file/symlink and so on.
-		 * NTFS: symlinks are "dir + reparse" or "file + reparse"
-		 * It is good idea to create:
-		 * dir + reparse if 'symname' points to directory
-		 * or
-		 * file + reparse if 'symname' points to file
-		 * Unfortunately kern_path hangs if symname contains 'dir'.
-		 */
-
-		/*
-		 *	struct path path;
-		 *
-		 *	if (!kern_path(symname, LOOKUP_FOLLOW, &path)){
-		 *		struct inode *target = d_inode(path.dentry);
-		 *
-		 *		if (S_ISDIR(target->i_mode))
-		 *			fa |= FILE_ATTRIBUTE_DIRECTORY;
-		 *		// if ( target->i_sb == sb ){
-		 *		//	use relative path?
-		 *		// }
-		 *		path_put(&path);
-		 *	}
+		 * NTFS: symlinks are "dir + reparse" or "file + reparse",
+		 * the same type as the target.
 		 */
+		fa = FILE_ATTRIBUTE_REPARSE_POINT;
+		if (link_to_dir)
+			fa |= FILE_ATTRIBUTE_DIRECTORY;
 	} else if (S_ISREG(mode)) {
 		if (sbi->options->sparse) {
 			/* Sparsed regular file, cause option 'sparse'. */
@@ -1537,7 +1601,8 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 	if (err)
 		goto out2;
 
-	ni = ntfs_new_inode(sbi, ino, S_ISDIR(mode) ? RECORD_FLAG_DIR : 0);
+	ni = ntfs_new_inode(sbi, ino,
+			    (fa & FILE_ATTRIBUTE_DIRECTORY) ? RECORD_FLAG_DIR : 0);
 	if (IS_ERR(ni)) {
 		err = PTR_ERR(ni);
 		ni = NULL;
-- 
2.54.0 (Apple Git-157)

