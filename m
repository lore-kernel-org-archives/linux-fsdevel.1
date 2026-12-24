Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119536;
	b=4blE9roCSoUTlpIhpko4MVHD7BwsjLZhGt+4Vs/1d6ZFmJ5spbMuvfr3ozrhuaYrLAn2
	 zoMx7C8oAtjjHruLlfzjmxIUHtL33gFcQFxvZ9cVoxtj9Yqev23Tpvuz+75nRGwEmb6lP
	 Aqa5nlhEPOUTOx4ORS58P8lJa8os7icSKIfdqccJnU8y+dBMWn+9tfqcT8UEz6N8PIYVO
	 9GmZ+Hixgc1J2OULCKNImvhVYirMj9esj8w+YlSI8TNf0UPFnFQLOdlJsO5q06vTZcHDV
	 iS43s3YLqPc1LqDaMc1bhHSAApLL0+85Cc/NKNJ4He+rv6LSelZs/TIx9fIM7dfalZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119536;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=oNi7wfHlHZEtYt2m65hijXnJ4FoMX+XyXeqySvzqjTo=;
	b=hlQxJw2vhN9J4ukuFMlSAlit978Udi/AHndvY3UsrbWEMafJSVqV1Gd6+svuigK/UQlT
	 xLZK664Qw92pmOyMSBD9m8StrsHgPKtc+P/QnnqWnhOZDfcEI913AL93CdRWw703oICyM
	 fo6nQ8ITHhGbtbimOU2VzzZhT3XAy9JhwWL+KokKc8iRzTaelLYYtvukfT9sx0lQJYEoh
	 EJSr/Kir4ak555SExVknrQaZihUrhzra6qO3G0aorgtcuL6+SWaypqZLSlt+cLeDtjvvL
	 Rv36ClKm0IPZ1AOeUbi+SJ4JrWQEgOptDyv5v5mdUssPOXpn1UAhEmS+Lr7VP/iEOHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=Hu1hOIWX;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F0E606A6AE;
	Thu, 24 Dec 2026 13:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F0E606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=Hu1hOIWX
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 6A2011D06;
	Thu, 24 Dec 2026 13:39:29 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=Hu1hOIWX;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 0133C1CC;
	Thu, 24 Dec 2026 13:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119533;
	bh=oNi7wfHlHZEtYt2m65hijXnJ4FoMX+XyXeqySvzqjTo=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=Hu1hOIWXsnU6pxtJCX1rY8uhbBendcCuAt4hyyV6Ma9/A9e771hGt2/ww/6Ua+zUe
	 zhGc+ea5dDK9GBHCjDJ9Fs9xOZ1/tyhNBT0nJG39hJ8P+Uy6Xxj0gQhp8CIK/JnntZ
	 y9tS59ssh+/Mf/ukd2oWgb2NznhuZrcLEIAeoCwo=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:51 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 08/10] fs/ntfs3: fix code formatting and comments
Date: Thu, 24 Dec 2026 14:38:23 +0100
Message-ID: <20261224133825.4748-9-almaz.alexandrovich@paragon-software.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224133825.4748-1-almaz.alexandrovich@paragon-software.com>
References: <20261224133825.4748-1-almaz.alexandrovich@paragon-software.com>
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
Content-Type: text/plain
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

Clean up formatting and comments across the driver. No functional
change.

Formatting (according to .clang-format):
  - dir.c: replace space indentation with tabs in
    ntfs_utf16_to_nls().
  - Rewrap function declarations and definitions that exceed 80
    columns: ntfs_mkdir(), ntfs_get_acl(), ntfs_setxattr().
  - Rejoin calc_log_buffer_size() parameters, which now fit on one
    line.
  - Remove trailing whitespace in comments in frecord.c and super.c.

Code:
  - attr_insert_range(): point 'data' directly at the insertion offset
    so that the memmove()/memset() calls fit in 80 columns. The moved
    and zeroed ranges are unchanged.
  - ni_repack(): initialize attr_p, le_p, svcn_p and evcn_p. They are
    only used after being set on a previous iteration, but the
    compiler cannot prove this and warns with -Wmaybe-uninitialized.

Comments:
  - Fix the grammar of the NTFS_LINK_MAX comment.
  - Document the @flags argument of ntfs_iget5_flags().
  - Note where attr_data_get_block() is called to zero new clusters.
  - Remove an obsolete TODO in ni_allocate_da_blocks_locked(): zeroing
    is required there.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/attrib.c  |  6 +++---
 fs/ntfs3/dir.c     |  6 +++---
 fs/ntfs3/file.c    |  1 +
 fs/ntfs3/frecord.c | 17 +++++++++--------
 fs/ntfs3/fslog.c   |  4 ++--
 fs/ntfs3/inode.c   |  4 ++++
 fs/ntfs3/namei.c   |  5 +++--
 fs/ntfs3/ntfs.h    |  2 +-
 fs/ntfs3/ntfs_fs.h |  4 ++--
 fs/ntfs3/super.c   |  2 +-
 fs/ntfs3/xattr.c   | 11 ++++++-----
 11 files changed, 35 insertions(+), 27 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 66b0dd165972..b59edc35c40d 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -2625,9 +2625,9 @@ int attr_insert_range(struct ntfs_inode *ni, u64 vbo, u64 bytes)
 			goto bad_inode;
 		}
 
-		data = resident_data(attr_b);
-		memmove(data + vbo + bytes, data + vbo, data_size - vbo);
-		memset(data + vbo, 0, bytes);
+		data = resident_data(attr_b) + vbo;
+		memmove(data + bytes, data, data_size - vbo);
+		memset(data, 0, bytes);
 		if (vbo <= ni->i_valid)
 			ni->i_valid += bytes;
 		goto out;
diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index 7ee1a5d4189e..02337e21ffc6 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -35,9 +35,9 @@ int ntfs_utf16_to_nls(struct ntfs_sb_info *sbi, const __le16 *name, u32 len,
 		/* UTF-16 -> UTF-8 */
 		ret = utf16s_to_utf8s((wchar_t *)name, len, UTF16_LITTLE_ENDIAN,
 				      buf, buf_len);
-        if (ret >= buf_len) {
-            ret = buf_len-1;
-        }
+		if (ret >= buf_len) {
+			ret = buf_len - 1;
+		}
 		buf[ret] = '\0';
 		return ret;
 	}
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 5dd49cbd762a..f573eec6957c 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -436,6 +436,7 @@ static int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			bool new;
 
 			for (; vcn < end; vcn += len) {
+				/* zero new clusters. */
 				err = attr_data_get_block(ni, vcn, 1, &lcn,
 							  &len, &new, true,
 							  NULL, false);
diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index c01ce28731c6..e0a1aa6b6d20 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -494,11 +494,11 @@ static int ni_repack(struct ntfs_inode *ni)
 	int err = 0;
 	struct ntfs_sb_info *sbi = ni->mi.sbi;
 	struct mft_inode *mi, *mi_p = NULL;
-	struct ATTRIB *attr = NULL, *attr_p;
-	struct ATTR_LIST_ENTRY *le = NULL, *le_p;
+	struct ATTRIB *attr = NULL, *attr_p = NULL;
+	struct ATTR_LIST_ENTRY *le = NULL, *le_p = NULL;
 	CLST alloc = 0;
 	u8 cluster_bits = sbi->cluster_bits;
-	CLST svcn, evcn = 0, svcn_p, evcn_p, next_svcn;
+	CLST svcn, evcn = 0, svcn_p = 0, evcn_p = 0, next_svcn;
 	u32 roff, rs = sbi->record_size;
 	struct runs_tree run;
 
@@ -2859,9 +2859,10 @@ int ni_rename(struct ntfs_inode *dir_ni, struct ntfs_inode *new_dir_ni,
 		err = ni_add_name(new_dir_ni, ni, new_de);
 		if (!err) {
 			err = ni_remove_name(dir_ni, ni, de, &de2, &undo);
-			if (err &&
-			    ni_remove_name(new_dir_ni, ni, new_de, &de2, &undo))
+			if (err && ni_remove_name(new_dir_ni, ni, new_de, &de2,
+						  &undo)) {
 				_ntfs_bad_inode(&ni->vfs_inode);
+			}
 		}
 	} else {
 		/*
@@ -2871,8 +2872,9 @@ int ni_rename(struct ntfs_inode *dir_ni, struct ntfs_inode *new_dir_ni,
 		if (!err) {
 			err = ni_add_name(new_dir_ni, ni, new_de);
 			if (err &&
-			    !ni_remove_name_undo(dir_ni, ni, de, de2, undo))
+			    !ni_remove_name_undo(dir_ni, ni, de, de2, undo)) {
 				_ntfs_bad_inode(&ni->vfs_inode);
+			}
 		}
 	}
 
@@ -3327,7 +3329,6 @@ int ni_allocate_da_blocks_locked(struct ntfs_inode *ni)
 		 * Sparse file allocates clusters in 'attr_data_get_block_locked'
 		 */
 		while (run_get_entry(&ni->file.run_da, 0, &vcn, &lcn, &clen)) {
-			/* TODO: zero=true? */
 			err = attr_data_get_block_locked(ni, vcn, clen, &lcn,
 							 &alen, &new, true,
 							 NULL, true);
@@ -3391,7 +3392,7 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 			break;
 		}
 
-		/* 
+		/*
 		 * err is the length of ADS name in bytes.
 		 * Copy pseudo data interval [vbo, err + 1).
 		 * into 'iter': [*pos, bytes)
diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index 6c527b5a8690..a181cb339b4b 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -3035,8 +3035,8 @@ static inline bool check_if_alloc_index(const struct INDEX_HDR *hdr,
 	return true;
 }
 
-static inline bool calc_log_buffer_size(u32 min_bytes, u64 data_bytes,
-					u16 roff, bool align, u32 *bytes)
+static inline bool calc_log_buffer_size(u32 min_bytes, u64 data_bytes, u16 roff,
+					bool align, u32 *bytes)
 {
 	u64 bytes64 = min_bytes ? min_bytes : data_bytes;
 
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 974282f8e8d3..ba10f0a4897c 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -688,6 +688,10 @@ static int ntfs_set_inode(struct inode *inode, void *data)
 	return 0;
 }
 
+/*
+ * flags - LOOKUP_CREATE
+ *         It comes from ntfs_lookup(flags) -> dir_search_flags(flags)
+ */
 struct inode *ntfs_iget5_flags(struct super_block *sb,
 			       const struct MFT_REF *ref,
 			       const struct cpu_str *name, u32 flags)
diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index f4286c642752..41a19b0e5377 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -231,8 +231,9 @@ static int ntfs_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 /*
  * ntfs_mkdir - inode_operations::mkdir
  */
-static struct dentry *ntfs_mkdir(const struct mnt_idmap *idmap, struct inode *dir,
-				 struct dentry *dentry, umode_t mode)
+static struct dentry *ntfs_mkdir(const struct mnt_idmap *idmap,
+				 struct inode *dir, struct dentry *dentry,
+				 umode_t mode)
 {
 	return ERR_PTR(ntfs_create_inode(idmap, dir, dentry, NULL, mode, 0,
 					 NULL, 0, NULL));
diff --git a/fs/ntfs3/ntfs.h b/fs/ntfs3/ntfs.h
index 8d5c18d5e741..3c6549ad1248 100644
--- a/fs/ntfs3/ntfs.h
+++ b/fs/ntfs3/ntfs.h
@@ -27,7 +27,7 @@
 #define NTFS_NAME_LEN 255
 
 /*
- * ntfs.sys used 500 maximum links on-disk struct allows up to 0xffff.
+ * ntfs.sys uses a maximum of 500 links. on-disk struct allows up to 0xffff.
  * xfstest generic/041 creates 3003 hardlinks.
  */
 #define NTFS_LINK_MAX 4000
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 3ed6af7bd546..ebc27a725992 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -966,8 +966,8 @@ unsigned long ntfs_names_hash(const u16 *name, size_t len, const u16 *upcase,
 
 /* globals from xattr.c */
 #ifdef CONFIG_NTFS3_FS_POSIX_ACL
-struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
-			       int type);
+struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
+			       struct dentry *dentry, int type);
 int ntfs_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct posix_acl *acl, int type);
 int ntfs_init_acl(const struct mnt_idmap *idmap, struct inode *inode,
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 0e0cec4971a4..07ca3b45443d 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -1254,7 +1254,7 @@ static int ntfs_init_from_boot(struct super_block *sb, u32 sector_size,
 	sbi->maxbytes_sparse = MAX_LFS_FILESIZE;
 	sb->s_maxbytes = MAX_LFS_FILESIZE;
 #else
-	/* 
+	/*
 	 * Maximum size for sparse file:
 	 * 16 aligned up clusters should fit in 32 bits.
 	 * xfstest 308 on sparse file.
diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index 2b57f752f031..f5e18ddf87af 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -546,8 +546,8 @@ static noinline int ntfs_set_ea(struct inode *inode, const char *name,
 /*
  * ntfs_get_acl - inode_operations::get_acl
  */
-struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
-			       int type)
+struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
+			       struct dentry *dentry, int type)
 {
 	struct inode *inode = d_inode(dentry);
 	struct ntfs_inode *ni = ntfs_i(inode);
@@ -866,9 +866,10 @@ static bool ntfs_is_reserved_lxattr(const char *name)
  * ntfs_setxattr - inode_operations::setxattr
  */
 static noinline int ntfs_setxattr(const struct xattr_handler *handler,
-				  const struct mnt_idmap *idmap, struct dentry *de,
-				  struct inode *inode, const char *name,
-				  const void *value, size_t size, int flags)
+				  const struct mnt_idmap *idmap,
+				  struct dentry *de, struct inode *inode,
+				  const char *name, const void *value,
+				  size_t size, int flags)
 {
 	int err = -EINVAL;
 	struct ntfs_inode *ni = ntfs_i(inode);
-- 
2.43.0

