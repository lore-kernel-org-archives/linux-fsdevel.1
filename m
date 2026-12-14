Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258967;
	b=YxcA8oyOGGPkYb7dmRbcPfw/TLbyRxPkVaA+1d8tS06YSr/U9iepJ7yuM/av3oEA+AA2
	 euzLEG6tCUHfVPclZaMWTFCcgASo8aLccPDJbTlagkWB96a0pPvlC+h0nCbHxqoR4ZPsB
	 /cVBRk8mT0GoRRKqGWY+Hqbddr3FqRnLVPTarLelQ/emvdPZJCTAfry4g0oXkQRS+DtwS
	 hw9jMIwIfw+M79i4nBSl16/zkzZnEip93DM8zSoa97ktnnleiPz01p1J8HkJOgVNpffEc
	 bErV6E22y9eM0VBa9DlGjp5f4i6ahWkqm1AAfwUpn1sycFb/5XsecVILoTCcUtT3mBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258967;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Date;
	bh=fqj2yfMVC/GIJdygdY43WC1yT17B1JgMpgd2llXb7kU=;
	b=3jQTHT/NBYBTVRI7ezmrZjtonnmuo5hHA5YVTD6HlNYW/QiG4XWvPjmb8WojBazXmiRy
	 yuH8H9C38vYAiyHvN9gyRyuo/oG0B8NRNML0UsULlYsZ24bwW7xfUkoWvGlANSLGQCTyZ
	 T1MkiW5g3rryItVjNbCvTyztB2TCctrzhY8c/tdiz3ZfYdDhEgf7duGwZOIk29W0EdJmO
	 3Clf2D/5e3MGUuZQdSxSiyD8nz/72WMinOIepmm1ZO7QbvvedG6tqxpEArTe9K2rWAK7G
	 cSZzhofDZyHj/z9Fl0v27Z92DExZ9nycPJoa54bgcO3wgypsB+d6adGzVnvcnxIfL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E08D9606A68A;
	Mon, 14 Dec 2026 14:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08D9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 32348C92FA; Mon, 14 Dec 2026 23:36:05 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 2/2] fs/ntfs3: add native_symlink=rel to follow absolute symlinks
Message-ID: <20261214-ntfs3-symlink-2@snowrabbit.org>
In-Reply-To: <20261214-ntfs3-symlink-0@snowrabbit.org>
References: <20261214-ntfs3-symlink-0@snowrabbit.org>
Date: Mon, 14 Dec 2026 23:36:05 +0900 (JST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

A symlink that Windows made to a full path, T:\dir, reads back as
T:/dir and cannot be followed.  A junction has the same kind of target,
and ntfs_translate_junction() already turns that into a path relative
to the link.

Add the mount option native_symlink=raw|rel, named as in fs/ntfs.  With
"rel", a symlink without SYMLINK_FLAG_RELATIVE whose target starts with
a drive letter is translated the same way (MS-FSCC 2.1.2.4).  "raw" is
the default and leaves readlink() as it is, so a link made on Linux to
C:/x still reads back as it was written.  Junctions are translated with
either value, as before.

On a volume made on Windows Server 2025, symlinks to T:\src\target_dir
and T:\src\small read back as T:/src/target_dir and T:/src/small and
gave ENOENT.  With native_symlink=rel they read back as
./../src/target_dir and ./../src/small and can be followed.  A relative
symlink reads the same with both values.  Without the option, 43
symlinks made on Linux, C:/x among them, read back as written.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 Documentation/filesystems/ntfs3.rst |  8 +++++++
 fs/ntfs3/inode.c                    | 33 ++++++++++++++++++++++++++---
 fs/ntfs3/ntfs_fs.h                  |  1 +
 fs/ntfs3/super.c                    | 19 +++++++++++++++++
 4 files changed, 58 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/ntfs3.rst b/Documentation/filesystems/ntfs3.rst
index e1d86dcc3..e79a6b940 100644
--- a/Documentation/filesystems/ntfs3.rst
+++ b/Documentation/filesystems/ntfs3.rst
@@ -124,6 +124,14 @@ this table marked with no it means default is without **no**.
        Creating a file together with a stream in a single call, and
        renaming a stream, are not supported. Enabled by default.
 
+   * - native_symlink=
+     - How readlink() gives the target of a symlink made by Windows to a
+       full path on a drive, such as C:\\dir. With ``raw``, the default, it
+       is given as it is stored, C:/dir, which cannot be followed. With
+       ``rel`` it is given as a path relative to the link, on the
+       assumption that the drive is this volume, as is always done for
+       junctions.
+
    * - nocase
      - Perform file name lookups case-insensitively.
 
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index c1ae02774..c5eec4a19 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -2057,7 +2057,8 @@ void ntfs_evict_inode(struct inode *inode)
 /*
  * ntfs_translate_junction
  *
- * Translate a Windows junction target to the Linux equivalent.
+ * Translate the target of a Windows junction, or of a symlink to a path
+ * on a drive, to the Linux equivalent.
  * On junctions, targets are always absolute (they include the drive
  * letter). We have no way of knowing if the target is for the current
  * mounted device or not so we just assume it is.
@@ -2237,6 +2238,27 @@ static int ntfs_strip_nt_prefix(char *name, int len)
 	return len - prefix_len;
 }
 
+/*
+ * ntfs_symlink_on_drive - Is a symlink target a full path on a drive?
+ * @rp:		reparse data of the link.
+ * @target:	link target, already with '\' turned into '/'.
+ *
+ * MS-FSCC 2.1.2.4: without SYMLINK_FLAG_RELATIVE the target is a full
+ * path name.  Windows writes it with a drive letter, as in C:/dir, which
+ * means nothing on this side.  A full path without a drive letter, such
+ * as a UNC name, is not one of these.
+ */
+static bool ntfs_symlink_on_drive(const struct REPARSE_DATA_BUFFER *rp,
+				  const char *target)
+{
+	if (rp->ReparseTag != IO_REPARSE_TAG_SYMLINK)
+		return false;
+	if (le32_to_cpu(rp->SymbolicLinkReparseBuffer.Flags) &
+	    SYMLINK_FLAG_RELATIVE)
+		return false;
+	return ntfs_path_on_drive(target);
+}
+
 static noinline int ntfs_readlink_hlp(const struct dentry *link_de,
 				      struct inode *inode, char *buffer,
 				      int buflen)
@@ -2368,8 +2390,13 @@ static noinline int ntfs_readlink_hlp(const struct dentry *link_de,
 	if (nt_path)
 		err = ntfs_strip_nt_prefix(buffer, err);
 
-	/* If this is a junction, translate the link target. */
-	if (rp->ReparseTag == IO_REPARSE_TAG_MOUNT_POINT)
+	/*
+	 * If this is a junction, translate the link target.  With
+	 * native_symlink=rel, also that of a symlink to a path on a drive.
+	 */
+	if (rp->ReparseTag == IO_REPARSE_TAG_MOUNT_POINT ||
+	    (sbi->options->native_symlink_rel &&
+	     ntfs_symlink_on_drive(rp, buffer)))
 		err = ntfs_translate_junction(sb, link_de, buffer, err, buflen);
 
 out:
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index d5cc19cf4..b5ce93e3f 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -114,6 +114,7 @@ struct ntfs_mount_options {
 	unsigned delalloc : 1; /* delay allocation. */
 	unsigned ads : 1; /* ads support. */
 	unsigned ugm : 1; /* store user/group/mode in xattr. */
+	unsigned native_symlink_rel : 1; /* Translate absolute symlinks. */
 };
 
 /* Special value to unpack and deallocate. */
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 29aabdc8a..09ef5ff48 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -259,6 +259,17 @@ static void put_mount_options_rcu(struct rcu_head *head)
 	put_mount_options(container_of(head, struct ntfs_mount_options, rcu));
 }
 
+enum {
+	NATIVE_SYMLINK_RAW,
+	NATIVE_SYMLINK_REL,
+};
+
+static const struct constant_table ntfs_native_symlink_enums[] = {
+	{ "raw",	NATIVE_SYMLINK_RAW },
+	{ "rel",	NATIVE_SYMLINK_REL },
+	{}
+};
+
 enum Opt {
 	Opt_uid,
 	Opt_gid,
@@ -285,6 +296,7 @@ enum Opt {
 	Opt_ads_bool,
 	Opt_ugm,
 	Opt_ugm_bool,
+	Opt_native_symlink,
 	Opt_err,
 };
 
@@ -315,6 +327,8 @@ static const struct fs_parameter_spec ntfs_fs_parameters[] = {
 	fsparam_bool("ads",		Opt_ads_bool),
 	fsparam_flag("ugm",		Opt_ugm),
 	fsparam_bool("ugm",		Opt_ugm_bool),
+	fsparam_enum("native_symlink",	Opt_native_symlink,
+		     ntfs_native_symlink_enums),
 	{}
 };
 // clang-format on
@@ -461,6 +475,9 @@ static int ntfs_fs_parse_param(struct fs_context *fc,
 	case Opt_ugm_bool:
 		opts->ugm = result.boolean;
 		break;
+	case Opt_native_symlink:
+		opts->native_symlink_rel = result.uint_32 == NATIVE_SYMLINK_REL;
+		break;
 	default:
 		/* Should not be here unless we forget add case. */
 		return -EINVAL;
@@ -850,6 +867,8 @@ static int ntfs_show_options(struct seq_file *m, struct dentry *root)
 		seq_puts(m, ",delalloc");
 	if (opts->ads)
 		seq_puts(m, ",ads");
+	if (opts->native_symlink_rel)
+		seq_puts(m, ",native_symlink=rel");
 
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)

