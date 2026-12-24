Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119526;
	b=L3nBtPAVDzckx7oQLvYQ9SkrNIBmPO2u7WwSWXQIdhyUctEyBCbUOcRCExKdMQqcVwlL
	 8t6LrGLokVgloWV/R/NKE1JQrGZFYTCkM6ILzij7ALQ69RUasW1b1jtnKQO1OwWGKISj2
	 cjgK9u7sVwtnIrMYKtnL71KAWckBUGi/KDYEVWfVAlIQtMmODORluRaWNQjcusjbrmV7m
	 ln1Nouj63O/4MBVc4cqVMCOQLezWOS7Ubxg+L9z6ZhVlSVIihpsg7z4d27kAMt0YVmTsg
	 yL7wq/7guJfKBUKprVF0X0/7uSx4nynAaOS2brVrKn1qb34KiajyeT8HlI0yw02bftw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119526;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=7CaPH+8NbpnZz0G95Uny0FTtq0gqRDfmsrmP+DQVnVQ=;
	b=Do+pXCbIvDIJ7EwtUK+4P9vv/PqII/kMdpTAN9kOEltg7KJ1RpfrsxKO1D/XvAhPuO39
	 KhIUV/YcdI3DiSt1cp43iM+/AksvxCst6LdIp9izfajRS0N0zH594g8kpTRoGDtikxlQ2
	 tJvbQLFdqvGAM/VlsKOJMyfyK8Dfyf6mmD6jLL0uoln9YvhHCgIMohgOFynHRc3CmaakP
	 IMjVUZZaIETG0qX1nA6AP5q2b/sSgAhyT5x6GitMolnssHDrARqJTGK3pyN/QKtPRvk6T
	 obJa528zxoUUD49Ily/eAuhB6SaJqdmDVwZJHavfDHh5NSt2gt9TiWUmKeSt9xbA4+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=avm+tHnq;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00814606A695;
	Thu, 24 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00814606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=avm+tHnq
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 3F8331D24;
	Thu, 24 Dec 2026 13:39:15 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=avm+tHnq;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id D20571CC;
	Thu, 24 Dec 2026 13:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119518;
	bh=7CaPH+8NbpnZz0G95Uny0FTtq0gqRDfmsrmP+DQVnVQ=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=avm+tHnqUbP24Lt+jEFHg5I09/s7ZNez0qzHDcizHuMH0MKFe8rXJE3jajckjM6sx
	 ozfQY+EymPXt9vlKSG5sqBHG4Y4I6mpZQvBDk5dPUpZQ2s+WA8EKSATLe9PSySe5LI
	 UdoiaD/SPSa5CZVCTqIjJZQEejwAjzE2ikcZo9Pc=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:37 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 01/10] fs/ntfs3: remove the prealloc mount option
Date: Thu, 24 Dec 2026 14:38:16 +0100
Message-ID: <20261224133825.4748-2-almaz.alexandrovich@paragon-software.com>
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

The "prealloc" mount option, enabled by default, speculatively allocated
extra clusters when an unnamed $DATA attribute grew. attr_set_size_ex()
rounded the new allocation up to a "clump" computed by
get_pre_allocated(). The clump ranged from 64K to 64M depending on the
file size. The excess clusters stayed allocated until the last writer
closed the file. ntfs_file_release() then trimmed the allocation back
to i_size.

The purpose was to reduce fragmentation of files that grow through many
small appends. Delayed allocation ("delalloc") now achieves this more
reliably. Clusters are not allocated until writeback, or until the last
writer closes the file. By then the allocator knows the full extent and
can request a contiguous run of the right length, without guessing.

Remove the option and the related code:

  - Remove get_pre_allocated() and the NTFS_{MIN,MAX}_LOG2_OF_CLUMP and
    NTFS_CLUMP_{MIN,MAX} definitions.
  - Remove the @pre_alloc argument and the -ENOSPC retry from
    attr_allocate_clusters(), and update all callers.
  - Remove the preallocation sizing from attr_set_size_ex(). Look up
    the allocation hint (the last LCN) only on the first allocation
    pass, as before.
  - Rename @keep_prealloc to @keep_alloc in attr_set_size{,_ex}(). The
    flag still makes a shrink keep the existing allocation, and no
    longer has anything to do with preallocation.
  - Simplify ntfs_file_release() to flush only delayed allocations.
  - Remove Opt_prealloc and Opt_prealloc_bool, the "prealloc" entry in
    /proc/mounts output and the default-on initialization.

User-visible change: mounting with "prealloc" or "prealloc=<bool>" now
fails with "unknown option".

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/attrib.c  | 103 ++++++++-------------------------------------
 fs/ntfs3/file.c    |  25 +----------
 fs/ntfs3/index.c   |   4 +-
 fs/ntfs3/inode.c   |   5 +--
 fs/ntfs3/ntfs_fs.h |  12 +++---
 fs/ntfs3/super.c   |  15 +------
 6 files changed, 29 insertions(+), 135 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index e7d0fb49528b..84feeb32ed54 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -16,46 +16,6 @@
 #include "ntfs_fs.h"
 #include <trace/events/ntfs3.h>
 
-/*
- * You can set external NTFS_MIN_LOG2_OF_CLUMP/NTFS_MAX_LOG2_OF_CLUMP to manage
- * preallocate algorithm.
- */
-#ifndef NTFS_MIN_LOG2_OF_CLUMP
-#define NTFS_MIN_LOG2_OF_CLUMP 16
-#endif
-
-#ifndef NTFS_MAX_LOG2_OF_CLUMP
-#define NTFS_MAX_LOG2_OF_CLUMP 26
-#endif
-
-// 16M
-#define NTFS_CLUMP_MIN (1 << (NTFS_MIN_LOG2_OF_CLUMP + 8))
-// 16G
-#define NTFS_CLUMP_MAX (1ull << (NTFS_MAX_LOG2_OF_CLUMP + 8))
-
-static inline u64 get_pre_allocated(u64 size)
-{
-	u32 clump;
-	u8 align_shift;
-	u64 ret;
-
-	if (size <= NTFS_CLUMP_MIN) {
-		clump = 1 << NTFS_MIN_LOG2_OF_CLUMP;
-		align_shift = NTFS_MIN_LOG2_OF_CLUMP;
-	} else if (size >= NTFS_CLUMP_MAX) {
-		clump = 1 << NTFS_MAX_LOG2_OF_CLUMP;
-		align_shift = NTFS_MAX_LOG2_OF_CLUMP;
-	} else {
-		align_shift = NTFS_MIN_LOG2_OF_CLUMP - 1 +
-			      __ffs(size >> (8 + NTFS_MIN_LOG2_OF_CLUMP));
-		clump = 1u << align_shift;
-	}
-
-	ret = (((size + clump - 1) >> align_shift)) << align_shift;
-
-	return ret;
-}
-
 /*
  * attr_load_runs - Load all runs stored in @attr.
  */
@@ -166,26 +126,17 @@ static int run_deallocate_ex(struct ntfs_sb_info *sbi, struct runs_tree *run,
  */
 int attr_allocate_clusters(struct ntfs_sb_info *sbi, struct runs_tree *run,
 			   struct runs_tree *run_da, CLST vcn, CLST lcn,
-			   CLST len, CLST *pre_alloc, enum ALLOCATE_OPT opt,
-			   CLST *alen, const size_t fr, CLST *new_lcn,
-			   CLST *new_len)
+			   CLST len, enum ALLOCATE_OPT opt, CLST *alen,
+			   size_t fr, CLST *new_lcn, CLST *new_len)
 {
 	int err;
-	CLST flen, vcn0 = vcn, pre = pre_alloc ? *pre_alloc : 0;
+	CLST flen, vcn0 = vcn;
 	size_t cnt = run->count;
 
 	trace_ntfs3_attr_allocate_clusters(sbi->sb, vcn, lcn, len, opt);
 
 	for (;;) {
-		err = ntfs_look_for_free_space(sbi, lcn, len + pre, &lcn, &flen,
-					       opt);
-
-		if (err == -ENOSPC && pre) {
-			pre = 0;
-			if (pre_alloc)
-				*pre_alloc = 0;
-			continue;
-		}
+		err = ntfs_look_for_free_space(sbi, lcn, len, &lcn, &flen, opt);
 
 		if (err == -ENOSPC && new_len && vcn - vcn0) {
 			/* Keep already allocated clusters. */
@@ -312,7 +263,7 @@ int attr_make_nonresident(struct ntfs_inode *ni, struct ATTRIB *attr,
 	} else {
 		const char *data = resident_data(attr);
 
-		err = attr_allocate_clusters(sbi, run, NULL, 0, 0, len, NULL,
+		err = attr_allocate_clusters(sbi, run, NULL, 0, 0, len,
 					     ALLOCATE_DEF, &alen, 0, NULL,
 					     NULL);
 		if (err)
@@ -436,11 +387,11 @@ static int attr_set_size_res(struct ntfs_inode *ni, struct ATTRIB *attr,
  *   - Sparse/compressed: No allocated clusters.
  *   - Normal: Append allocated and preallocated new clusters.
  * Shrink:
- *   - No deallocate if @keep_prealloc is set.
+ *   - No deallocate if @keep_alloc is set.
  */
 int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		     const __le16 *name, u8 name_len, struct runs_tree *run,
-		     u64 new_size, const u64 *new_valid, bool keep_prealloc,
+		     u64 new_size, const u64 *new_valid, bool keep_alloc,
 		     struct ATTRIB **ret, bool no_da)
 {
 	int err = 0;
@@ -474,11 +425,11 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		goto bad_inode;
 	}
 
-	trace_ntfs3_attr_set_size_ex(&ni->vfs_inode, le32_to_cpu(type),
-				     attr_b->non_res ?
-					     le64_to_cpu(attr_b->nres.data_size) :
-					     le32_to_cpu(attr_b->res.data_size),
-				     new_size, keep_prealloc, no_da);
+	trace_ntfs3_attr_set_size_ex(
+		&ni->vfs_inode, le32_to_cpu(type),
+		attr_b->non_res ? le64_to_cpu(attr_b->nres.data_size) :
+				  le32_to_cpu(attr_b->res.data_size),
+		new_size, keep_alloc, no_da);
 
 	if (!attr_b->non_res) {
 		err = attr_set_size_res(ni, attr_b, le_b, mi_b, new_size, run,
@@ -500,7 +451,7 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 	align = sbi->cluster_size;
 	if (is_ext) {
 		align <<= attr_b->nres.c_unit;
-		keep_prealloc = false;
+		keep_alloc = false;
 		da = false;
 	}
 
@@ -514,7 +465,7 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 	new_alloc = (new_size + align - 1) & ~(u64)(align - 1);
 	new_alen = new_alloc >> cluster_bits;
 
-	if (keep_prealloc && new_size < old_size) {
+	if (keep_alloc && new_size < old_size) {
 		attr_b->nres.data_size = cpu_to_le64(new_size);
 		mi_b->dirty = dirty = true;
 		goto ok;
@@ -537,7 +488,7 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		}
 	}
 
-	if (!keep_prealloc && run_da && run_da->count &&
+	if (!keep_alloc && run_da && run_da->count &&
 	    (vcn = run_get_max_vcn(run_da), new_alen < vcn)) {
 		/* Shrink delayed clusters. */
 
@@ -611,22 +562,7 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		to_allocate = new_alen - old_alen;
 add_alloc_in_same_attr_seg:
 		lcn = 0;
-		if (is_mft) {
-			/* MFT allocates clusters from MFT zone. */
-			pre_alloc = 0;
-		} else if (is_ext) {
-			/* No preallocate for sparse/compress. */
-			pre_alloc = 0;
-		} else if (pre_alloc == -1) {
-			pre_alloc = 0;
-			if (type == ATTR_DATA && !name_len &&
-			    sbi->options->prealloc) {
-				pre_alloc = bytes_to_cluster(
-						    sbi, get_pre_allocated(
-								 new_size)) -
-					    new_alen;
-			}
-
+		if (!is_mft && !is_ext && !done) {
 			/* Get the last LCN to allocate from. */
 			if (old_alen &&
 			    !run_lookup_entry(run, vcn, &lcn, NULL, NULL)) {
@@ -661,7 +597,6 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 			/* ~3 bytes per fragment. */
 			err = attr_allocate_clusters(
 				sbi, run, run_da, vcn, lcn, to_allocate,
-				&pre_alloc,
 				is_mft ? ALLOCATE_MFT : ALLOCATE_DEF, &alen,
 				is_mft ? 0 :
 					 (sbi->record_size -
@@ -779,8 +714,7 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		goto again_1;
 	}
 
-	if (new_size != old_size ||
-	    (new_alloc != old_alloc && !keep_prealloc)) {
+	if (new_size != old_size || (new_alloc != old_alloc && !keep_alloc)) {
 		/*
 		 * Truncate clusters. In simple case we have to:
 		 *  - update packed run in 'mi'
@@ -1259,7 +1193,6 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 
 	/* Allocate and zeroout new clusters. */
 	err = attr_allocate_clusters(sbi, run, run_da, vcn, hint + 1, to_alloc,
-				     NULL,
 				     zero ? ALLOCATE_ZERO : ALLOCATE_ONE_FR,
 				     len, fr, lcn, len);
 	if (err)
@@ -1907,7 +1840,7 @@ int attr_allocate_frame(struct ntfs_inode *ni, CLST frame, size_t compr_size,
 		}
 
 		err = attr_allocate_clusters(sbi, run, NULL, vcn + clst_data,
-					     hint + 1, len - clst_data, NULL,
+					     hint + 1, len - clst_data,
 					     ALLOCATE_DEF, &alen, 0, NULL,
 					     NULL);
 		if (err)
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index d735fcc796c6..146cf656854e 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1442,9 +1442,6 @@ int ntfs_file_open(struct inode *inode, struct file *file)
  */
 static int ntfs_file_release(struct inode *inode, struct file *file)
 {
-	int err;
-	struct ntfs_inode *ni;
-
 	if (!(file->f_mode & FMODE_WRITE) ||
 	    atomic_read(&inode->i_writecount) != 1 ||
 	    inode->i_ino == MFT_REC_MFT) {
@@ -1452,28 +1449,8 @@ static int ntfs_file_release(struct inode *inode, struct file *file)
 	}
 
 	/* Close the last writer on the inode. */
-	ni = ntfs_i(inode);
-
 	/* Allocate delayed blocks (clusters). */
-	err = ni_allocate_da_blocks(ni);
-	if (err)
-		goto out;
-
-	if (ni->mi.sbi->options->prealloc) {
-		ni_lock(ni);
-		down_write(&ni->file.run_lock);
-
-		/* Deallocate preallocated. */
-		err = attr_set_size_ex(ni, ATTR_DATA, ni->file.ads.name,
-				       ni->file.ads.len, &ni->file.run,
-				       inode->i_size, &ni->i_valid, false, NULL,
-				       true);
-
-		up_write(&ni->file.run_lock);
-		ni_unlock(ni);
-	}
-out:
-	return err;
+	return ni_allocate_da_blocks(ntfs_i(inode));
 }
 
 /*
diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
index 850657ff2657..520e5a9ca7d7 100644
--- a/fs/ntfs3/index.c
+++ b/fs/ntfs3/index.c
@@ -1492,8 +1492,8 @@ static int indx_create_allocate(struct ntfs_index *indx, struct ntfs_inode *ni,
 
 	run_init(&run);
 
-	err = attr_allocate_clusters(sbi, &run, NULL, 0, 0, len, NULL,
-				     ALLOCATE_DEF, &alen, 0, NULL, NULL);
+	err = attr_allocate_clusters(sbi, &run, NULL, 0, 0, len, ALLOCATE_DEF,
+				     &alen, 0, NULL, NULL);
 	if (err)
 		goto out;
 
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 5e42ab47f08e..b0b2578463bc 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1773,9 +1773,8 @@ int ntfs_create_inode(const struct mnt_idmap *idmap, struct inode *dir,
 				cpu_to_le64(ntfs_up_cluster(sbi, nsize));
 
 			err = attr_allocate_clusters(sbi, &ni->file.run, NULL,
-						     0, 0, clst, NULL,
-						     ALLOCATE_DEF, &alen, 0,
-						     NULL, NULL);
+						     0, 0, clst, ALLOCATE_DEF,
+						     &alen, 0, NULL, NULL);
 			if (err)
 				goto out5;
 
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 51bc69e27665..fe9eebfe71c7 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -109,7 +109,6 @@ struct ntfs_mount_options {
 	unsigned hide_dot_files : 1; /* Set hidden flag on dot files. */
 	unsigned windows_names : 1; /* Disallow names forbidden by Windows. */
 	unsigned force : 1; /* RW mount dirty volume. */
-	unsigned prealloc : 1; /* Preallocate space when file is growing. */
 	unsigned nocase : 1; /* case insensitive. */
 	unsigned delalloc : 1; /* delay allocation. */
 	unsigned ads : 1; /* ads support. */
@@ -464,24 +463,23 @@ static inline bool is_ni_base(const struct ntfs_inode *ni)
 /* Functions from attrib.c */
 int attr_allocate_clusters(struct ntfs_sb_info *sbi, struct runs_tree *run,
 			   struct runs_tree *run_da, CLST vcn, CLST lcn,
-			   CLST len, CLST *pre_alloc, enum ALLOCATE_OPT opt,
-			   CLST *alen, const size_t fr, CLST *new_lcn,
-			   CLST *new_len);
+			   CLST len, enum ALLOCATE_OPT opt, CLST *alen,
+			   size_t fr, CLST *new_lcn, CLST *new_len);
 int attr_make_nonresident(struct ntfs_inode *ni, struct ATTRIB *attr,
 			  struct ATTR_LIST_ENTRY *le, struct mft_inode *mi,
 			  struct runs_tree *run, struct ATTRIB **ins_attr,
 			  struct page *page);
 int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		     const __le16 *name, u8 name_len, struct runs_tree *run,
-		     u64 new_size, const u64 *new_valid, bool keep_prealloc,
+		     u64 new_size, const u64 *new_valid, bool keep_alloc,
 		     struct ATTRIB **ret, bool no_da);
 static inline int attr_set_size(struct ntfs_inode *ni, enum ATTR_TYPE type,
 				const __le16 *name, u8 name_len,
 				struct runs_tree *run, u64 new_size,
-				const u64 *new_valid, bool keep_prealloc)
+				const u64 *new_valid, bool keep_alloc)
 {
 	return attr_set_size_ex(ni, type, name, name_len, run, new_size,
-				new_valid, keep_prealloc, NULL, false);
+				new_valid, keep_alloc, NULL, false);
 }
 int attr_data_get_block(struct ntfs_inode *ni, CLST vcn, CLST clen, CLST *lcn,
 			CLST *len, bool *new, bool zero, void **res,
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 5182ad5bb8c0..7c1299cc457f 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -276,8 +276,6 @@ enum Opt {
 	Opt_acl,
 	Opt_acl_bool,
 	Opt_iocharset,
-	Opt_prealloc,
-	Opt_prealloc_bool,
 	Opt_nocase,
 	Opt_delalloc,
 	Opt_delalloc_bool,
@@ -307,8 +305,6 @@ static const struct fs_parameter_spec ntfs_fs_parameters[] = {
 	fsparam_flag("acl",		Opt_acl),
 	fsparam_bool("acl",		Opt_acl_bool),
 	fsparam_string("iocharset",	Opt_iocharset),
-	fsparam_flag("prealloc",	Opt_prealloc),
-	fsparam_bool("prealloc",	Opt_prealloc_bool),
 	fsparam_flag("nocase",		Opt_nocase),
 	fsparam_flag("delalloc",	Opt_delalloc),
 	fsparam_bool("delalloc",	Opt_delalloc_bool),
@@ -359,7 +355,7 @@ static int ntfs_fs_parse_param(struct fs_context *fc,
 		pr_err("ntfs3: unknown option \"%s\". Use uid,gid,umask,"
 		       "dmask,fmask,sys_immutable,discard,force,sparse,"
 		       "nohidden,hide_dot_files,windows_names,showmeta,acl,"
-		       "iocharset,prealloc,nocase,delalloc,ads,ugm",
+		       "iocharset,nocase,delalloc,ads,ugm",
 		       param->key);
 		return -ENOPARAM;
 	}
@@ -436,12 +432,6 @@ static int ntfs_fs_parse_param(struct fs_context *fc,
 		opts->nls_name = param->string;
 		param->string = NULL;
 		break;
-	case Opt_prealloc:
-		opts->prealloc = 1;
-		break;
-	case Opt_prealloc_bool:
-		opts->prealloc = result.boolean;
-		break;
 	case Opt_nocase:
 		opts->nocase = 1;
 		break;
@@ -847,8 +837,6 @@ static int ntfs_show_options(struct seq_file *m, struct dentry *root)
 		seq_printf(m, ",iocharset=%s", opts->nls->charset);
 	else
 		seq_puts(m, ",iocharset=utf8");
-	if (opts->prealloc)
-		seq_puts(m, ",prealloc");
 	if (opts->nocase)
 		seq_puts(m, ",nocase");
 	if (opts->delalloc)
@@ -1955,7 +1943,6 @@ static int ntfs_init_fs_context(struct fs_context *fc)
 	opts->fs_uid = current_uid();
 	opts->fs_gid = current_gid();
 	opts->fs_fmask_inv = opts->fs_dmask_inv = ~current_umask();
-	opts->prealloc = 1;
 	opts->ugm = 1;
 
 #ifdef CONFIG_NTFS3_FS_POSIX_ACL
-- 
2.43.0

