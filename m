Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119538;
	b=gQDAhoG4udJOkS7G19Omr7SI0/yW6C1atYUNReg8wHtftxJUR2Wf/ySGOYcz27UjzQxy
	 FpxIGQUO7B9Uo5yjbiIH/XhIzd4u0JdvkLvxbAgBD9WJL6fZ0mzh9ozhzw1nzuPxoKFj5
	 JfAf+//xKAMSYvZHjGSuXVRoiLeEyCLg0cJjHSzFBWQnnk77A9GKSDM+rYi/sl4llQiaR
	 6w5BQkmvBtkcEJNhmjSVKwUKn1xzK+hZ2bLDg9xKRIRvVyMv3M2gh+H951ZWr+11p+upB
	 hO/A01pB+CChmCqfFhpAbUrosEOF685FNHucmpXyROjildLZ1RwmVleZ31Sp7lbDJ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119538;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=XPnQqi9+dDoHU7JpiKzZ7NZsAwtUqQwy7uQpG2gTxUY=;
	b=T2uA2dNIt+ehQgVwSh8TojVVFF97MbtTIp3Ca1HczhcyyWEkZqQ8HgZmWW9sOpHYf5yt
	 ylEjvMrVDl1r7KwMVgzQ6cD31UAjE6w2axehfK1OqOpgKqqIp4+dq2yNA3eRy/wWxpDX2
	 uW7EMlwGwzdjw6ywSjXiaMq8wnjPWDHqhI8WSKNDNtB3t4HK94kqUgUKT5onGhdJuNGNZ
	 z1OOEV0/hZPxxDjIErI6a8wrk4XTHk+BS6CveolPzxrtnlO1/Sbuj2O9ygQseyp5k4Nat
	 IO7sxWkaaUp7mfyKr81RSdT1j+vq6MKM930k2hQxMBtHQQV/NwAnWxrig/YVkZLpspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=UdCtw26b;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE88A606A6BD;
	Thu, 24 Dec 2026 13:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE88A606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=UdCtw26b
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 29BFB1D24;
	Thu, 24 Dec 2026 13:39:31 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=UdCtw26b;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 9BBCB1CC;
	Thu, 24 Dec 2026 13:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119534;
	bh=XPnQqi9+dDoHU7JpiKzZ7NZsAwtUqQwy7uQpG2gTxUY=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=UdCtw26bRBYgTU3tSHgEhDxeGjdbA3S8+UwBHXKYzV4LVXwffM6CKhHBCwdN5p2UP
	 0Jazk4PFTHq1BvbkfPK2LMvgttAUYJbvWeiv6RAwat2OsTBNunzmF3We5nrt8ejmJ+
	 YyJN33EI645IbA6prvR79iB1Gi8cmoYXEJ94xj5s=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:53 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 09/10] fs/ntfs3: account for delayed reservations in the cluster allocator
Date: Thu, 24 Dec 2026 14:38:24 +0100
Message-ID: <20261224133825.4748-10-almaz.alexandrovich@paragon-software.com>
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

With delayed allocation, ntfs3 checks free space under the cluster
bitmap lock but records the reservation after dropping the lock.
Concurrent writers can therefore reserve the same free space. An
immediate allocation can also consume space promised to a delayed
write, causing writeback to fail with -ENOSPC after write(2) succeeds.

Check available space and record new delayed reservations under the
cluster bitmap lock. Account for outstanding reservations when
allocating data clusters or extending the MFT zone, and allow for
the MFT records needed to describe the delayed runs.

Include delayed clusters in inode block accounting and release their
reservations when truncating a file or punching a hole. Preserve
allocation when fallocate() restores the file size for KEEP_SIZE.
If the space estimate returns -ENOSPC, the resize and fallocate paths
can allocate the inode's pending clusters and retry once with delayed
allocation disabled.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/attrib.c  | 354 +++++++++++++++++++++++++--------------------
 fs/ntfs3/file.c    |  46 +++---
 fs/ntfs3/fsntfs.c  | 245 ++++++++++++++++++-------------
 fs/ntfs3/inode.c   |  29 +++-
 fs/ntfs3/ntfs_fs.h |  38 +++--
 fs/ntfs3/run.c     |   5 +
 fs/ntfs3/super.c   |   6 +-
 7 files changed, 429 insertions(+), 294 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index b59edc35c40d..9eea81035339 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -62,7 +62,7 @@ static int run_deallocate_ex(struct ntfs_sb_info *sbi, struct runs_tree *run,
 			     struct runs_tree *run_da)
 {
 	int err = 0;
-	CLST vcn_next, vcn0 = vcn, lcn, clen, dn = 0;
+	CLST vcn_next, vcn0 = vcn, lcn, clen, dn = 0, da;
 	size_t idx;
 
 	if (!len)
@@ -88,20 +88,16 @@ static int run_deallocate_ex(struct ntfs_sb_info *sbi, struct runs_tree *run,
 			if (sbi) {
 				/* mark bitmap range [lcn + clen) as free and trim clusters. */
 				mark_as_free_ex(sbi, lcn, clen, trim);
-
-				if (run_da) {
-					CLST da_len;
-					if (!run_remove_range(run_da, vcn, clen,
-							      &da_len)) {
-						err = -ENOMEM;
-						goto failed;
-					}
-					ntfs_sub_da(sbi, da_len);
-				}
 			}
 			dn += clen;
 		}
 
+		/* Remove range [vcn + clen) from delay run. */
+		if (run_da && run_remove_range(run_da, vcn, clen, &da)) {
+			/* looks like it is not critical if run_remove_range failed. */
+			ntfs_sub_da(sbi, da);
+		}
+
 		len -= clen;
 		if (!len)
 			break;
@@ -123,6 +119,8 @@ static int run_deallocate_ex(struct ntfs_sb_info *sbi, struct runs_tree *run,
 
 /*
  * attr_allocate_clusters - Find free space, mark it as used and store in @run.
+ *
+ * fr - maximum fragments to allocate. 0 - means no limits
  */
 int attr_allocate_clusters(struct ntfs_sb_info *sbi, struct runs_tree *run,
 			   struct runs_tree *run_da, CLST vcn, CLST lcn,
@@ -131,12 +129,13 @@ int attr_allocate_clusters(struct ntfs_sb_info *sbi, struct runs_tree *run,
 {
 	int err;
 	CLST flen, vcn0 = vcn;
-	size_t cnt = run->count;
+	size_t cnt = 0;
 
 	trace_ntfs3_attr_allocate_clusters(sbi->sb, vcn, lcn, len, opt);
 
 	for (;;) {
-		err = ntfs_look_for_free_space(sbi, lcn, len, &lcn, &flen, opt);
+		err = ntfs_look_for_free_space(sbi, lcn, len, &lcn, &flen, opt,
+					       run_da, vcn);
 
 		if (err == -ENOSPC && new_len && vcn - vcn0) {
 			/* Keep already allocated clusters. */
@@ -156,22 +155,14 @@ int attr_allocate_clusters(struct ntfs_sb_info *sbi, struct runs_tree *run,
 		}
 
 		/* Add new fragment into run storage. */
-		if (!run_add_entry(run, vcn, lcn, flen, opt & ALLOCATE_MFT)) {
-undo_alloc:
+		if (run &&
+		    !run_add_entry(run, vcn, lcn, flen, opt & ALLOCATE_MFT)) {
 			/* Undo last 'ntfs_look_for_free_space' */
 			mark_as_free_ex(sbi, lcn, flen, false);
 			err = -ENOMEM;
 			goto out;
 		}
 
-		if (run_da) {
-			CLST da_len;
-			if (!run_remove_range(run_da, vcn, flen, &da_len)) {
-				goto undo_alloc;
-			}
-			ntfs_sub_da(sbi, da_len);
-		}
-
 		if (opt & ALLOCATE_ZERO) {
 			u8 shift = sbi->cluster_bits - SECTOR_SHIFT;
 
@@ -185,8 +176,7 @@ int attr_allocate_clusters(struct ntfs_sb_info *sbi, struct runs_tree *run,
 
 		vcn += flen;
 
-		if (flen >= len || (opt & ALLOCATE_MFT) ||
-		    (opt & ALLOCATE_ONE_FR) || (fr && run->count - cnt >= fr)) {
+		if (flen >= len || (fr && ++cnt >= fr)) {
 			*alen = vcn - vcn0;
 			return 0;
 		}
@@ -196,10 +186,17 @@ int attr_allocate_clusters(struct ntfs_sb_info *sbi, struct runs_tree *run,
 
 out:
 	/* Undo 'ntfs_look_for_free_space' */
-	if (vcn - vcn0) {
-		run_deallocate_ex(sbi, run, vcn0, vcn - vcn0, NULL, false,
-				  run_da);
-		run_truncate(run, vcn0);
+	flen = vcn - vcn0;
+	if (flen) {
+		if (run) {
+			run_deallocate_ex(sbi, run, vcn0, flen, NULL, false,
+					  run_da);
+			run_truncate(run, vcn0);
+		} else if (run_da &&
+			   run_remove_range(run_da, vcn0, flen, &flen)) {
+			/* looks like it is not critical if run_remove_range failed. */
+			ntfs_sub_da(sbi, flen);
+		}
 	}
 
 	return err;
@@ -385,14 +382,14 @@ static int attr_set_size_res(struct ntfs_inode *ni, struct ATTRIB *attr,
  *
  * Extend:
  *   - Sparse/compressed: No allocated clusters.
- *   - Normal: Append allocated and preallocated new clusters.
+ *   - Normal: Append new clusters.
  * Shrink:
  *   - No deallocate if @keep_alloc is set.
  */
 int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		     const __le16 *name, u8 name_len, struct runs_tree *run,
 		     u64 new_size, const u64 *new_valid, bool keep_alloc,
-		     struct ATTRIB **ret, bool no_da)
+		     struct ATTRIB **ret, bool use_da)
 {
 	int err = 0;
 	struct ntfs_inode *nb = ni->base;
@@ -402,16 +399,19 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		      !name_len;
 	u64 old_valid, old_size, old_alloc, new_alloc_tmp;
 	u64 new_alloc = 0;
+	__le64 t64;
 	struct ATTRIB *attr = NULL, *attr_b;
 	struct ATTR_LIST_ENTRY *le, *le_b;
 	struct mft_inode *mi, *mi_b;
 	CLST alen, vcn, lcn, new_alen, old_alen, svcn, evcn;
-	CLST next_svcn, pre_alloc = -1, done = 0;
+	CLST next_svcn, done = 0;
 	bool is_ext = false, is_bad = false;
 	bool dirty = false;
-	struct runs_tree *run_da = run == &ni->file.run ? &ni->file.run_da :
-							  NULL;
-	bool da = !is_mft && sbi->options->delalloc && run_da && !no_da;
+	struct runs_tree *run_da = !is_mft && sbi->options->delalloc &&
+						   !ni->disable_delalloc &&
+						   run == &ni->file.run ?
+					   &ni->file.run_da :
+					   NULL;
 	u32 align;
 	struct MFT_REC *rec;
 
@@ -429,9 +429,10 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		&ni->vfs_inode, le32_to_cpu(type),
 		attr_b->non_res ? le64_to_cpu(attr_b->nres.data_size) :
 				  le32_to_cpu(attr_b->res.data_size),
-		new_size, keep_alloc, no_da);
+		new_size, keep_alloc, use_da);
 
 	if (!attr_b->non_res) {
+		old_size = le64_to_cpu(attr_b->res.data_size);
 		err = attr_set_size_res(ni, attr_b, le_b, mi_b, new_size, run,
 					&attr_b);
 		if (err)
@@ -444,6 +445,8 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		}
 
 		/* Layout of records may be changed, so do a full search. */
+		/* set original size to restore is error. */
+		attr_b->nres.data_size = cpu_to_le64(old_size);
 		goto again;
 	}
 
@@ -451,8 +454,6 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 	align = sbi->cluster_size;
 	if (is_ext) {
 		align <<= attr_b->nres.c_unit;
-		keep_alloc = false;
-		da = false;
 	}
 
 	old_valid = le64_to_cpu(attr_b->nres.valid_size);
@@ -462,44 +463,61 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 again_1:
 	old_alen = old_alloc >> cluster_bits;
 
-	new_alloc = (new_size + align - 1) & ~(u64)(align - 1);
-	new_alen = new_alloc >> cluster_bits;
-
-	if (keep_alloc && new_size < old_size) {
-		attr_b->nres.data_size = cpu_to_le64(new_size);
-		mi_b->dirty = dirty = true;
-		goto ok;
-	}
-
-	if (da &&
-	    (vcn = old_alen + run_len(&ni->file.run_da), new_alen > vcn)) {
-		/* Resize up normal file. Delay new clusters allocation. */
-		alen = new_alen - vcn;
-
-		if (ntfs_check_free_space(sbi, alen, 0, true)) {
-			if (!run_add_entry(&ni->file.run_da, vcn, SPARSE_LCN,
-					   alen, false)) {
-				err = -ENOMEM;
-				goto out;
+	if (use_da) {
+		/* Request to allocate all delayed clusters. */
+		vcn = run_len(run_da);
+		if (!vcn) {
+			/* No delayed clusters. Update size and exit. */
+			t64 = cpu_to_le64(new_size);
+			if (attr_b->nres.data_size != t64) {
+				attr_b->nres.data_size = t64;
+				mi_b->dirty = dirty = true;
 			}
-
-			ntfs_add_da(sbi, alen);
-			goto ok1;
+			goto ok;
+		}
+		new_alen = old_alen + vcn;
+		new_alloc = (u64)new_alen << cluster_bits;
+	} else {
+		new_alloc = (new_size + align - 1) & ~(u64)(align - 1);
+		new_alen = new_alloc >> cluster_bits;
+
+		if (keep_alloc && new_size < old_size) {
+			t64 = cpu_to_le64(new_size);
+			if (t64 != attr_b->nres.data_size) {
+				attr_b->nres.data_size = t64;
+				mi_b->dirty = dirty = true;
+			}
+			goto ok;
 		}
-	}
 
-	if (!keep_alloc && run_da && run_da->count &&
-	    (vcn = run_get_max_vcn(run_da), new_alen < vcn)) {
-		/* Shrink delayed clusters. */
+		if (run_da && !is_ext) {
+			/* Check if required operation deals with delay allocated. */
+			if (new_alen >
+			    (vcn = old_alen + run_len(&ni->file.run_da))) {
+				/* Resize up normal file. Append new delayed clusters. */
+				/* Allocate all clusters. */
+				err = attr_allocate_clusters(
+					sbi, NULL, run_da, vcn, 0,
+					new_alen - vcn, ALLOCATE_ADD_DA, &alen,
+					0, NULL, NULL);
+				if (err)
+					goto out;
+				goto ok1;
+			}
 
-		/* Try to remove fragment from delay allocated run. */
-		if (!run_remove_range(run_da, new_alen, vcn - new_alen,
-				      &alen)) {
-			err = -ENOMEM;
-			goto out;
-		}
+			if (!keep_alloc && run_da->count &&
+			    new_alen <
+				    (vcn = run_get_max_vcn(&ni->file.run_da))) {
+				/* Shrink delayed clusters in normal file. */
+				if (!run_remove_range(run_da, new_alen,
+						      vcn - new_alen, &alen)) {
+					err = -ENOMEM;
+					goto out;
+				}
 
-		ntfs_sub_da(sbi, alen);
+				ntfs_sub_da(sbi, alen);
+			}
+		}
 	}
 
 	vcn = old_alen - 1;
@@ -542,9 +560,8 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 	if (err)
 		goto out;
 
-	if (new_size > old_size) {
+	if (new_alen > old_alen || new_size > old_size) {
 		CLST to_allocate;
-		size_t free;
 
 		if (new_alloc <= old_alloc) {
 			attr_b->nres.data_size = cpu_to_le64(new_size);
@@ -574,14 +591,10 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 			else if (lcn)
 				lcn += 1;
 
-			free = wnd_zeroes(&sbi->used.bitmap);
-			if (to_allocate > free) {
+			if (to_allocate > wnd_zeroes(&sbi->used.bitmap)) {
 				err = -ENOSPC;
 				goto out;
 			}
-
-			if (pre_alloc && to_allocate + pre_alloc > free)
-				pre_alloc = 0;
 		}
 
 		vcn = old_alen;
@@ -594,16 +607,27 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 			}
 			alen = to_allocate;
 		} else {
-			/* ~3 bytes per fragment. */
-			err = attr_allocate_clusters(
-				sbi, run, run_da, vcn, lcn, to_allocate,
-				is_mft ? ALLOCATE_MFT : ALLOCATE_DEF, &alen,
-				is_mft ? 0 :
-					 (sbi->record_size -
-					  le32_to_cpu(rec->used) + 8) /
-							 3 +
-						 1,
-				NULL, NULL);
+			size_t fr = 1;
+			enum ALLOCATE_OPT opt;
+
+			if (is_mft) {
+				/*Allocate one fragment for MFT (fr==1). */
+				opt = ALLOCATE_MFT;
+			} else {
+				/*
+				 * Do not allocate a lot of fragments.
+				 * Limit the number of fragments by free space in record.
+				 * ~3 bytes per fragment.
+				 */
+				fr += (sbi->record_size -
+				       le32_to_cpu(rec->used) + 8) /
+				      3;
+				opt = use_da ? ALLOCATE_USE_DA : ALLOCATE_DEF;
+			}
+
+			err = attr_allocate_clusters(sbi, run, run_da, vcn, lcn,
+						     to_allocate, opt, &alen,
+						     fr, NULL, NULL);
 			if (err)
 				goto out;
 		}
@@ -714,7 +738,7 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		goto again_1;
 	}
 
-	if (new_size != old_size || (new_alloc != old_alloc && !keep_alloc)) {
+	if (new_size < old_size || (new_alloc != old_alloc && !keep_alloc)) {
 		/*
 		 * Truncate clusters. In simple case we have to:
 		 *  - update packed run in 'mi'
@@ -776,6 +800,7 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		}
 		mi_b->dirty = dirty = true;
 
+		/* true means 'trim' deallocated space. */
 		err = run_deallocate_ex(sbi, run, vcn, evcn - vcn + 1, &dlen,
 					true, run_da);
 		if (err)
@@ -824,10 +849,10 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 
 ok:
 	if (new_valid) {
-		__le64 valid = cpu_to_le64(min(*new_valid, new_size));
+		t64 = cpu_to_le64(min(*new_valid, new_size));
 
-		if (attr_b->nres.valid_size != valid) {
-			attr_b->nres.valid_size = valid;
+		if (attr_b->nres.valid_size != t64) {
+			attr_b->nres.valid_size = t64;
 			mi_b->dirty = true;
 		}
 	}
@@ -836,10 +861,18 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 	if (ret)
 		*ret = attr_b;
 
-	if ((type == ATTR_DATA || (type == ATTR_ALLOC && name == I30_NAME))) {
+	if (type == ATTR_DATA || (type == ATTR_ALLOC && name == I30_NAME)) {
 		/* Update inode_set_bytes. */
-		if (attr_b->non_res &&
-		    inode_get_bytes(&ni->vfs_inode) != new_alloc) {
+		new_alloc =
+			!attr_b->non_res ?
+				0 :
+				le64_to_cpu(is_ext ? attr_b->nres.total_size :
+						     attr_b->nres.alloc_size);
+		if (type == ATTR_DATA)
+			new_alloc += (u64)run_len(&ni->file.run_da)
+				     << cluster_bits;
+
+		if (inode_get_bytes(&ni->vfs_inode) != new_alloc) {
 			inode_set_bytes(&ni->vfs_inode, new_alloc);
 			dirty = true;
 		}
@@ -907,9 +940,11 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
  *  NOTE:
  *  - @new != NULL is called only for sparsed or compressed attributes.
  *  - new allocated clusters are zeroed via blkdev_issue_zeroout.
+ *  - @use_da - force to allocate delayed
  */
 int attr_data_get_block(struct ntfs_inode *ni, CLST vcn, CLST clen, CLST *lcn,
-			CLST *len, bool *new, bool zero, void **res, bool no_da)
+			CLST *len, bool *new, bool zero, void **res,
+			bool use_da)
 {
 	int err;
 
@@ -919,12 +954,14 @@ int attr_data_get_block(struct ntfs_inode *ni, CLST vcn, CLST clen, CLST *lcn,
 		*res = NULL;
 
 	trace_ntfs3_attr_data_get_block(&ni->vfs_inode, vcn, clen, new, zero,
-					no_da);
+					use_da);
 
-	/* Try to find in cache. */
+	/* Try to find [lcn + len) in cache. */
 	down_read(&ni->file.run_lock);
-	if (run_lookup_entry_da(&ni->file.run, !no_da ? &ni->file.run_da : NULL,
+	/* Do not use run_da unless we need to return a delay cluster.*/
+	if (run_lookup_entry_da(&ni->file.run, use_da ? NULL : &ni->file.run_da,
 				vcn, lcn, len)) {
+		/* vcn -> [lcn + len) found. */
 	} else {
 		*len = 0;
 	}
@@ -944,7 +981,7 @@ int attr_data_get_block(struct ntfs_inode *ni, CLST vcn, CLST clen, CLST *lcn,
 	down_write(&ni->file.run_lock);
 
 	err = attr_data_get_block_locked(ni, vcn, clen, lcn, len, new, zero,
-					 res, no_da);
+					 res, use_da);
 
 	up_write(&ni->file.run_lock);
 	ni_unlock(ni);
@@ -957,25 +994,25 @@ int attr_data_get_block(struct ntfs_inode *ni, CLST vcn, CLST clen, CLST *lcn,
  */
 int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 			       CLST *lcn, CLST *len, bool *new, bool zero,
-			       void **res, bool no_da)
+			       void **res, bool use_da)
 {
 	int err = 0;
 	struct ntfs_sb_info *sbi = ni->mi.sbi;
 	struct runs_tree *run = &ni->file.run;
-	struct runs_tree *run_da = &ni->file.run_da;
-	bool da = sbi->options->delalloc && !no_da;
+	struct runs_tree *run_da =
+		use_da || !sbi->options->delalloc ? NULL : &ni->file.run_da;
 	u8 cluster_bits;
 	struct ATTRIB *attr, *attr_b;
 	struct ATTR_LIST_ENTRY *le, *le_b;
 	struct mft_inode *mi, *mi_b;
 	CLST hint, svcn, to_alloc, evcn1, next_svcn, asize, end, vcn0;
-	CLST alloc, evcn;
-	unsigned fr;
+	CLST alloc, evcn, alen;
+	u32 fr;
 	u64 total_size, total_size0;
 	int step;
+	enum ALLOCATE_OPT opt;
 
-again:
-	if (!run_lookup_entry_da(run, da ? run_da : NULL, vcn, lcn, len))
+	if (!run_lookup_entry_da(run, run_da, vcn, lcn, len))
 		*len = 0;
 
 	if (*len) {
@@ -1088,8 +1125,7 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 	}
 
 	if (!*len) {
-		if (run_lookup_entry_da(run, da ? run_da : NULL, vcn, lcn,
-					len)) {
+		if (run_lookup_entry_da(run, run_da, vcn, lcn, len)) {
 			if (*lcn != SPARSE_LCN || !new)
 				goto ok; /* Slow normal way without allocation. */
 
@@ -1110,7 +1146,7 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 
 	vcn0 = vcn;
 	to_alloc = clen;
-	fr = (sbi->record_size - le32_to_cpu(mi->mrec->used) + 8) / 3 + 1;
+	fr = 1;
 	/* Allocate frame aligned clusters.
 	 * ntfs.sys usually uses 16 clusters per frame for sparsed or compressed.
 	 * ntfs3 uses 1 cluster per frame for new created sparsed files. */
@@ -1121,8 +1157,7 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 		/* Get frame aligned vcn and to_alloc. */
 		vcn = vcn0 & cmask;
 		to_alloc = ((vcn0 + clen + clst_per_frame - 1) & cmask) - vcn;
-		if (fr < clst_per_frame)
-			fr = clst_per_frame;
+		fr = clst_per_frame;
 		if (vcn != vcn0 || clen < to_alloc)
 			zero = true;
 
@@ -1158,35 +1193,22 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 				goto out;
 		}
 
-		da = false; /* no delalloc for compressed file. */
+		run_da = NULL; /* no delalloc for compressed file. */
 	}
 
 	if (vcn + to_alloc > asize)
 		to_alloc = asize - vcn;
 
-	if (da) {
-		CLST rlen1, rlen2;
-		if (!ntfs_check_free_space(sbi, to_alloc, 0, true)) {
-			err = ni_allocate_da_blocks_locked(ni);
-			if (err)
-				goto out;
-			/* Layout of records may be changed. Start again without 'da'. */
-			da = false;
-			goto again;
-		}
-
-		/* run_add_entry consolidates existed ranges. */
-		rlen1 = run_len(run_da);
-		if (!run_add_entry(run_da, vcn, SPARSE_LCN, to_alloc, false)) {
-			err = -ENOMEM;
+	if (run_da) {
+		/* Allocate delayed clusters. */
+		err = attr_allocate_clusters(sbi, NULL, run_da, vcn, 0,
+					     to_alloc, ALLOCATE_ADD_DA, &alen,
+					     1, lcn, len);
+		if (err)
 			goto out;
-		}
-		rlen2 = run_len(run_da);
 
-		/* new added delay clusters = rlen2 - rlen1. */
-		ntfs_add_da(sbi, rlen2 - rlen1);
-		*len = to_alloc;
-		*lcn = DELALLOC_LCN;
+		/* inode_set_bytes(inode, inode_get_bytes(inode) + (alen << (cluster_bits)) */
+		ni->vfs_inode.i_blocks += (blkcnt_t)alen << (cluster_bits - 9);
 		goto ok;
 	}
 
@@ -1203,25 +1225,25 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 		hint = -1;
 	}
 
+	opt = zero ? ALLOCATE_ZERO : ALLOCATE_DEF;
+	if (use_da)
+		opt |= ALLOCATE_USE_DA;
+
 	/* Allocate and zeroout new clusters. */
-	err = attr_allocate_clusters(sbi, run, run_da, vcn, hint + 1, to_alloc,
-				     zero ? ALLOCATE_ZERO : ALLOCATE_ONE_FR,
-				     len, fr, lcn, len);
+	err = attr_allocate_clusters(sbi, run, &ni->file.run_da, vcn, hint + 1,
+				     to_alloc, opt, &alen, fr, lcn, len);
 	if (err)
 		goto out;
+
 	*new = true;
 	step = 1;
 
-	end = vcn + *len;
+	end = vcn + alen;
 	/* Save 'total_size0' to restore if error. */
 	total_size0 = le64_to_cpu(attr_b->nres.total_size);
-	total_size = total_size0 + ((u64)*len << cluster_bits);
+	total_size = total_size0 + ((u64)alen << cluster_bits);
 
 	if (vcn != vcn0) {
-		if (vcn0 >= end) {
-			err = -ENOSPC;
-			goto undo1;
-		}
 		if (!run_lookup_entry(run, vcn0, lcn, len, NULL)) {
 			err = -EINVAL;
 			goto out;
@@ -1243,7 +1265,9 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 		goto out;
 
 	attr_b->nres.total_size = cpu_to_le64(total_size);
-	inode_set_bytes(&ni->vfs_inode, total_size);
+	inode_set_bytes(&ni->vfs_inode,
+			total_size + ((u64)run_len(&ni->file.run_da)
+				      << cluster_bits));
 	ni->ni_flags |= NI_FLAG_UPDATE_PARENT;
 
 	mi_b->dirty = true;
@@ -1286,9 +1310,9 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 	 * in 'ni_insert_nonresident'.
 	 * Return in advance -ENOSPC here if there are no free cluster and no free MFT.
 	 */
-	if (!ntfs_check_free_space(sbi, 1, 1, false)) {
+	err = ntfs_estimate_free_space(sbi);
+	if (err) {
 		/* Undo step 1. */
-		err = -ENOSPC;
 		goto undo1;
 	}
 
@@ -1380,10 +1404,13 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 undo1:
 	/* Undo step1. */
 	attr_b->nres.total_size = cpu_to_le64(total_size0);
-	inode_set_bytes(&ni->vfs_inode, total_size0);
+	inode_set_bytes(&ni->vfs_inode,
+			total_size0 + ((u64)run_len(&ni->file.run_da)
+				       << cluster_bits));
 
-	if (run_deallocate_ex(sbi, run, vcn, *len, NULL, false, run_da) ||
-	    !run_add_entry(run, vcn, SPARSE_LCN, *len, false) ||
+	if (run_deallocate_ex(sbi, run, vcn, alen, NULL, false,
+			      &ni->file.run_da) ||
+	    !run_add_entry(run, vcn, SPARSE_LCN, alen, false) ||
 	    mi_pack_runs(mi, attr, run, max(end, evcn1) - svcn)) {
 		_ntfs_bad_inode(&ni->vfs_inode);
 	}
@@ -1851,6 +1878,7 @@ int attr_allocate_frame(struct ntfs_inode *ni, CLST frame, size_t compr_size,
 			hint = -1;
 		}
 
+		/* Allocate all clusters. */
 		err = attr_allocate_clusters(sbi, run, NULL, vcn + clst_data,
 					     hint + 1, len - clst_data,
 					     ALLOCATE_DEF, &alen, 0, NULL,
@@ -2009,6 +2037,7 @@ int attr_collapse_range(struct ntfs_inode *ni, u64 vbo, u64 bytes)
 {
 	int err = 0;
 	struct runs_tree *run = &ni->file.run;
+	struct runs_tree *run_da = &ni->file.run_da;
 	struct ntfs_sb_info *sbi = ni->mi.sbi;
 	struct ATTRIB *attr = NULL, *attr_b;
 	struct ATTR_LIST_ENTRY *le, *le_b;
@@ -2057,7 +2086,7 @@ int attr_collapse_range(struct ntfs_inode *ni, u64 vbo, u64 bytes)
 		truncate_setsize(&ni->vfs_inode, vbo);
 		err = attr_set_size(ni, ATTR_DATA, ni->file.ads.name,
 				    ni->file.ads.len, &ni->file.run, vbo,
-				    &valid_size, true);
+				    &valid_size, false);
 
 		if (!err && valid_size < ni->i_valid)
 			ni->i_valid = valid_size;
@@ -2074,8 +2103,7 @@ int attr_collapse_range(struct ntfs_inode *ni, u64 vbo, u64 bytes)
 	/*
 	 * Check delayed clusters.
 	 */
-	if (ni->file.run_da.count) {
-		struct runs_tree *run_da = &ni->file.run_da;
+	if (run_da->count) {
 		if (run_is_mapped_full(run_da, vcn, end - 1)) {
 			/*
 			 * The requested range is full in delayed clusters.
@@ -2083,7 +2111,7 @@ int attr_collapse_range(struct ntfs_inode *ni, u64 vbo, u64 bytes)
 			err = attr_set_size_ex(ni, ATTR_DATA, ni->file.ads.name,
 					       ni->file.ads.len, run,
 					       i_size - bytes, NULL, false,
-					       NULL, true);
+					       NULL, false);
 			goto out;
 		}
 
@@ -2163,6 +2191,7 @@ int attr_collapse_range(struct ntfs_inode *ni, u64 vbo, u64 bytes)
 		vcn1 = vcn + done; /* original vcn in attr/run. */
 		eat = min(end, evcn1) - vcn1;
 
+		/* true means 'trim' deallocated space. */
 		err = run_deallocate_ex(sbi, run, vcn1, eat, &dealloc, true,
 					NULL);
 		if (err)
@@ -2310,6 +2339,7 @@ int attr_punch_hole(struct ntfs_inode *ni, u64 vbo, u64 bytes, u32 *frame_size)
 {
 	int err = 0;
 	struct runs_tree *run = &ni->file.run;
+	struct runs_tree *run_da = &ni->file.run_da;
 	struct ntfs_sb_info *sbi = ni->mi.sbi;
 	struct ATTRIB *attr = NULL, *attr_b;
 	struct ATTR_LIST_ENTRY *le, *le_b;
@@ -2364,6 +2394,10 @@ int attr_punch_hole(struct ntfs_inode *ni, u64 vbo, u64 bytes, u32 *frame_size)
 		/* We have to zero a range(s). */
 		if (is_attr_compressed(attr_b)) {
 			/* Compressed file punch must be frame aligned. */
+			ntfs_inode_warn(
+				&ni->vfs_inode,
+				"compressed file punch must be 0x%x aligned",
+				mask + 1);
 			return -EINVAL;
 		}
 
@@ -2414,6 +2448,13 @@ int attr_punch_hole(struct ntfs_inode *ni, u64 vbo, u64 bytes, u32 *frame_size)
 		evcn1 = le64_to_cpu(attr->nres.evcn) + 1;
 	}
 
+	/* Step1: punch delallocated clusters. */
+	if (run_remove_range(run_da, vcn, len, &hole) && hole) {
+		ntfs_sub_da(sbi, hole);
+		hole = 0;
+	}
+
+	/* Step2: punch real allocated clusters. */
 	while (svcn < end) {
 		CLST vcn1, zero, hole2 = hole;
 
@@ -2467,8 +2508,8 @@ int attr_punch_hole(struct ntfs_inode *ni, u64 vbo, u64 bytes, u32 *frame_size)
 		}
 
 		/* Real deallocate. Should not fail. */
-		run_deallocate_ex(sbi, &run2, vcn1, zero, &hole, true,
-				  &ni->file.run_da);
+		/* true means 'trim' deallocated space. */
+		run_deallocate_ex(sbi, &run2, vcn1, zero, &hole, true, run_da);
 
 next_attr:
 		/* Free all allocated memory. */
@@ -2507,7 +2548,8 @@ int attr_punch_hole(struct ntfs_inode *ni, u64 vbo, u64 bytes, u32 *frame_size)
 	mi_b->dirty = true;
 
 	/* Update inode size. */
-	inode_set_bytes(&ni->vfs_inode, total_size);
+	inode_set_bytes(&ni->vfs_inode, total_size + ((u64)run_len(run_da)
+						      << sbi->cluster_bits));
 	ni->ni_flags |= NI_FLAG_UPDATE_PARENT;
 	mark_inode_dirty(&ni->vfs_inode);
 
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f573eec6957c..2e37acc6fd6c 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -659,18 +659,6 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 				goto out;
 		}
 
-		/* generic/213: expected -ENOSPC instead of -EFBIG. */
-		if (!is_supported_holes) {
-			loff_t to_alloc = new_size - inode_get_bytes(inode);
-
-			if (to_alloc > 0 &&
-			    (to_alloc >> cluster_bits) >
-				    wnd_zeroes(&sbi->used.bitmap)) {
-				err = -ENOSPC;
-				goto out;
-			}
-		}
-
 		err = inode_newsize_ok(inode, new_size);
 		if (err)
 			goto out;
@@ -679,7 +667,11 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 			/*
 			 * Allocate clusters, do not change 'valid' size.
 			 */
-			err = ntfs_set_size(inode, new_size);
+			err = ntfs_set_size(inode, new_size, false);
+			/* generic/213: expected -ENOSPC instead of -EFBIG. */
+			if (!is_supported_holes && -EFBIG == err) {
+				err = -ENOSPC;
+			}
 			if (err)
 				goto out;
 		}
@@ -694,16 +686,37 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 			 * Allocate and zero new clusters.
 			 */
 			for (; vcn < cend; vcn += clen) {
+				/* zero new clusters. */
 				err = attr_data_get_block(ni, vcn, cend - vcn,
 							  &lcn, &clen, &new,
 							  true, NULL, false);
+				if (err == -ENOSPC && sbi->options->delalloc) {
+					/* 
+					 * xfstest 103: When delalloc is active, 
+					 * the code makes a pessimistic estimate of available space.
+					 */
+					down_write(&ni->file.run_lock);
+					err = ni_allocate_da_blocks_locked(ni);
+					up_write(&ni->file.run_lock);
+					if (!err) {
+						/* Try again without delalloc. */
+						/* TODO: ni->disable_delalloc vs new argument? */
+						ni->disable_delalloc = true;
+						err = attr_data_get_block(
+							ni, vcn, cend - vcn,
+							&lcn, &clen, &new, true,
+							NULL, false);
+						ni->disable_delalloc = false;
+					}
+				}
 				if (err)
 					goto out;
 			}
 		}
 
 		if (mode & FALLOC_FL_KEEP_SIZE) {
-			err = ntfs_set_size(inode, i_size);
+			/* keep allocated. */
+			err = ntfs_set_size(inode, i_size, true);
 			if (err)
 				goto out;
 		}
@@ -764,8 +777,7 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 		if (newsize != oldsize) {
 			truncate_setsize(inode, newsize);
-
-			err = ntfs_set_size(inode, newsize);
+			err = ntfs_set_size(inode, newsize, false);
 			if (err) {
 				i_size_write(inode, oldsize);
 				goto out;
@@ -1316,7 +1328,7 @@ static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		 * Normal files: increase file size, allocate space.
 		 * Sparse/Compressed: increase file size. No space allocated.
 		 */
-		ret = ntfs_set_size(inode, endbyte);
+		ret = ntfs_set_size(inode, endbyte, true);
 		if (ret)
 			goto out;
 	}
diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index 90cb7332d899..4eca751f6b36 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -356,19 +356,34 @@ int ntfs_loadlog_and_replay(struct ntfs_inode *ni, struct ntfs_sb_info *sbi)
  * ntfs_look_for_free_space - Look for a free space in bitmap.
  */
 int ntfs_look_for_free_space(struct ntfs_sb_info *sbi, CLST lcn, CLST len,
-			     CLST *new_lcn, CLST *new_len,
-			     enum ALLOCATE_OPT opt)
+			     CLST *new_lcn, CLST *new_len, enum ALLOCATE_OPT op,
+			     struct runs_tree *run_da, CLST vcn)
 {
 	int err;
-	CLST alen;
-	struct super_block *sb = sbi->sb;
-	size_t alcn, zlen, zeroes, zlcn, zlen2, ztrim, new_zlen;
+	CLST alen, da, mlen;
+	size_t alcn, zlen, zmin, free, zlcn, new_zlen;
 	struct wnd_bitmap *wnd = &sbi->used.bitmap;
 
 	down_write_nested(&wnd->rw_lock, BITMAP_MUTEX_CLUSTERS);
-	if (opt & ALLOCATE_MFT) {
-		zlen = wnd_zone_len(wnd);
 
+	/*
+	 * da   - reserved for delay allocated clusters
+	 * [zlcn + zlen) - reserved for zone (MFT extend)
+	 * free - total number of free clusters
+	 * zmin - minimum zone for mft
+	 * mlen - approximate mft records to store 'da' clusters
+	 */
+	da = (op & ALLOCATE_USE_DA) ? 0 : ntfs_get_da(sbi);
+	zlcn = wnd_zone_bit(wnd);
+	zlen = wnd_zone_len(wnd);
+	free = wnd_zeroes(wnd);
+
+	if (free <= da) {
+		err = -ENOSPC;
+		goto up_write;
+	}
+
+	if (op & ALLOCATE_MFT) {
 		if (!zlen) {
 			err = ntfs_refresh_zone(sbi);
 			if (err)
@@ -377,24 +392,101 @@ int ntfs_look_for_free_space(struct ntfs_sb_info *sbi, CLST lcn, CLST len,
 			zlen = wnd_zone_len(wnd);
 		}
 
-		if (!zlen) {
+		/* Maximum free space to return. */
+		free -= da;
+		alen = min_t(CLST, len, min(free, zlen));
+		if (!alen) {
 			ntfs_err(sbi->sb, "no free space to extend mft");
 			err = -ENOSPC;
 			goto up_write;
 		}
 
-		lcn = wnd_zone_bit(wnd);
-		alen = min_t(CLST, len, zlen);
+		zlcn = wnd_zone_bit(wnd);
+		wnd_zone_set(wnd, zlcn + alen, zlen - alen);
 
-		wnd_zone_set(wnd, lcn + alen, zlen - alen);
-
-		err = wnd_set_used(wnd, lcn, alen);
-		if (err)
+		err = wnd_set_used(wnd, zlcn, alen);
+		if (err) {
+			/* undo previous wnd_zone_set. */
+			wnd_zone_set(wnd, zlcn, zlen);
 			goto up_write;
+		}
 
-		alcn = lcn;
+		alcn = zlcn;
 		goto space_found;
 	}
+
+	if (op & ALLOCATE_USE_DA) {
+		da = 0;
+		zmin = 0;
+		mlen = 0;
+	} else {
+		/* Maximum free space to return. */
+		free -= da;
+
+		/*
+		 * When delalloc is active then keep in mind some reserved space.
+		 * The worst case: 1 mft record per each ~500 clusters.
+		 * Assume 1 mft record per each 512 clusters
+		 */
+		mlen = da >> 9;
+		zmin = bytes_to_cluster(sbi, mlen << sbi->record_bits);
+
+		if (free <= zmin) {
+			err = -ENOSPC;
+			goto up_write;
+		}
+
+		free -= zmin;
+	}
+
+	if (op & ALLOCATE_ESTIMATE) {
+		/* Estimate if it is possible to allocate len (==1) clusters and 1 mft. */
+		alen = bytes_to_cluster(sbi, (mlen + 1) << sbi->record_bits);
+		err = free < len || free < len + alen ? -ENOSPC : 0;
+		goto up_write;
+	}
+
+	if (op & ALLOCATE_ADD_DA) {
+		/* Request to allocated delayed clusters. */
+		if (!free) {
+			err = -ENOSPC;
+			goto up_write;
+		}
+
+		/* 'len' delay clusters require (len>>9) mft records. rough. */
+		alen = len +
+		       bytes_to_cluster(sbi, (len >> 9) << sbi->record_bits);
+
+		if (alen > free) {
+			/*
+			 * Rough solution of an equation:
+			 * free = alen + bytes_to_cluster(sbi, (len >> 9) << sbi->record_bits)
+			 */
+			alen = free - (free >> 9);
+			if (!alen) {
+				err = -ENOSPC;
+				goto up_write;
+			}
+		} else {
+			alen = len;
+		}
+
+		/* Add 'alen' clusters into run_da */
+		if (!run_add_entry(run_da, vcn, SPARSE_LCN, alen, false)) {
+			err = -ENOMEM;
+		} else {
+			/* Estimate new zone length. */
+			new_zlen = free + zmin - alen;
+			if (new_zlen < zlen)
+				wnd_zone_set(wnd, zlcn, new_zlen);
+			*new_len = alen;
+			*new_lcn = DELALLOC_LCN;
+			ntfs_add_da(sbi, *new_len);
+			err = 0;
+		}
+		goto up_write;
+	}
+
 	/*
 	 * 'Cause cluster 0 is always used this value means that we should use
 	 * cached value of 'next_free_lcn' to improve performance.
@@ -405,107 +497,53 @@ int ntfs_look_for_free_space(struct ntfs_sb_info *sbi, CLST lcn, CLST len,
 	if (lcn >= wnd->nbits)
 		lcn = 0;
 
-	alen = wnd_find(wnd, len, lcn, BITMAP_FIND_MARK_AS_USED, &alcn);
-	if (alen)
-		goto space_found;
+	/* Lookup free space at 'lcn' or from the biggest free space fragment. */
+	alen = wnd_find(wnd, len, lcn, 0, &alcn);
+	if (alen) {
+		/* New allocated range [alcn + alen). */
+	} else {
+		/* Trim 1/2 zone tail to increase space. */
+		size_t ztrim = clamp_val(len, zlen >> 1, zlen);
+		new_zlen = max_t(size_t, zlen - ztrim, zmin);
 
-	/* Try to use clusters from MftZone. */
-	zlen = wnd_zone_len(wnd);
-	zeroes = wnd_zeroes(wnd);
+		wnd_zone_set(wnd, zlcn, new_zlen);
 
-	/* Check too big request */
-	if (len > zeroes + zlen || zlen <= NTFS_MIN_MFT_ZONE) {
-		err = -ENOSPC;
-		goto up_write;
+		alen = wnd_find(wnd, len, 0, 0, &alcn);
+		if (!alen) {
+			/* Restore zone. */
+			wnd_zone_set(wnd, zlcn, zlen);
+			err = -ENOSPC;
+			goto up_write;
+		}
 	}
 
-	/* How many clusters to cat from zone. */
-	zlcn = wnd_zone_bit(wnd);
-	zlen2 = zlen >> 1;
-	ztrim = clamp_val(len, zlen2, zlen);
-	new_zlen = max_t(size_t, zlen - ztrim, NTFS_MIN_MFT_ZONE);
+	if (alen > free)
+		alen = free;
 
-	wnd_zone_set(wnd, zlcn, new_zlen);
+	if (run_da) {
+		if (!run_remove_range(run_da, vcn, alen, &da)) {
+			err = -ENOMEM;
+			goto up_write;
+		}
 
-	/* Allocate continues clusters. */
-	alen = wnd_find(wnd, len, 0,
-			BITMAP_FIND_MARK_AS_USED | BITMAP_FIND_FULL, &alcn);
-	if (!alen) {
-		err = -ENOSPC;
-		goto up_write;
+		ntfs_sub_da(sbi, da);
 	}
+	wnd_set_used(wnd, alcn, alen);
+
+	/* Set hint for next requests. */
+	sbi->used.next_free_lcn = alcn + alen;
 
 space_found:
 	err = 0;
 	*new_len = alen;
 	*new_lcn = alcn;
 
-	ntfs_unmap_meta(sb, alcn, alen);
-
-	/* Set hint for next requests. */
-	if (!(opt & ALLOCATE_MFT))
-		sbi->used.next_free_lcn = alcn + alen;
+	ntfs_unmap_meta(sbi->sb, alcn, alen);
 up_write:
 	up_write(&wnd->rw_lock);
 	return err;
 }
 
-/*
- * ntfs_check_free_space
- *
- * Check if it is possible to allocate 'clen' clusters and 'mlen' Mft records
- */
-bool ntfs_check_free_space(struct ntfs_sb_info *sbi, CLST clen, CLST mlen,
-			   bool da)
-{
-	size_t free, zlen, avail;
-	struct wnd_bitmap *wnd;
-	CLST da_clusters = ntfs_get_da(sbi);
-
-	wnd = &sbi->used.bitmap;
-	down_read_nested(&wnd->rw_lock, BITMAP_MUTEX_CLUSTERS);
-	free = wnd_zeroes(wnd);
-
-	if (free >= da_clusters) {
-		free -= da_clusters;
-	} else {
-		free = 0;
-	}
-
-	zlen = min_t(size_t, NTFS_MIN_MFT_ZONE, wnd_zone_len(wnd));
-	up_read(&wnd->rw_lock);
-
-	if (free < zlen + clen) {
-		return false;
-	}
-
-	avail = free - (zlen + clen);
-
-	/*
-	 * When delalloc is active then keep in mind some reserved space.
-	 * The worst case: 1 mft record per each ~500 clusters.
-	 */
-	if (da) {
-		/* 1 mft record per each 1024 clusters. */
-		mlen += da_clusters >> 10;
-	}
-
-	if (mlen || !avail) {
-		wnd = &sbi->mft.bitmap;
-		down_read_nested(&wnd->rw_lock, BITMAP_MUTEX_MFT);
-		free = wnd_zeroes(wnd);
-		zlen = wnd_zone_len(wnd);
-		up_read(&wnd->rw_lock);
-
-		if (free < zlen + mlen &&
-		    avail < bytes_to_cluster(sbi, mlen << sbi->record_bits)) {
-			return false;
-		}
-	}
-
-	return true;
-}
-
 /*
  * ntfs_extend_mft - Allocate additional MFT records.
  *
@@ -757,7 +795,8 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 			}
 			goto out;
 		}
-	} else if (*rno >= MFT_REC_RESERVED && sbi->mft.reserved_bitmap_inited) {
+	} else if (*rno >= MFT_REC_RESERVED &&
+		   sbi->mft.reserved_bitmap_inited) {
 		__set_bit(*rno - MFT_REC_RESERVED, &sbi->mft.reserved_bitmap);
 	}
 
@@ -850,7 +889,7 @@ int ntfs_clear_mft_tail(struct ntfs_sb_info *sbi, size_t from, size_t to)
  */
 int ntfs_refresh_zone(struct ntfs_sb_info *sbi)
 {
-	CLST lcn, vcn, len;
+	CLST lcn, vcn, len, da, free;
 	size_t lcn_s, zlen;
 	struct wnd_bitmap *wnd = &sbi->used.bitmap;
 	struct ntfs_inode *ni = sbi->mft.ni;
@@ -873,6 +912,12 @@ int ntfs_refresh_zone(struct ntfs_sb_info *sbi)
 
 	/* Try to allocate clusters after last MFT run. */
 	zlen = wnd_find(wnd, sbi->zone_max, lcn_s, 0, &lcn_s);
+	free = wnd_zeroes(wnd);
+	da = ntfs_get_da(sbi);
+	if (zlen + da > free) {
+		/* Truncate zone due to delayed clusters. */
+		zlen = free - da;
+	}
 	wnd_zone_set(wnd, lcn_s, zlen);
 
 	return 0;
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index ba10f0a4897c..3bb3271222c7 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -891,7 +891,7 @@ static void ntfs_readahead(struct readahead_control *rac)
 	iomap_readahead(&ntfs_iomap_ops, &ctx, NULL);
 }
 
-int ntfs_set_size(struct inode *inode, u64 new_size)
+int ntfs_set_size(struct inode *inode, u64 new_size, bool keep_alloc)
 {
 	struct super_block *sb = inode->i_sb;
 	struct ntfs_sb_info *sbi = sb->s_fs_info;
@@ -915,9 +915,24 @@ int ntfs_set_size(struct inode *inode, u64 new_size)
 	if (new_size < ni->i_valid)
 		ni->i_valid = new_size;
 
-	/* last 'true' means keep preallocated. */
 	err = attr_set_size(ni, ATTR_DATA, ni->file.ads.name, ni->file.ads.len,
-			    &ni->file.run, new_size, &ni->i_valid, true);
+			    &ni->file.run, new_size, &ni->i_valid, keep_alloc);
+	if (err == -ENOSPC && sbi->options->delalloc) {
+		/* 
+		 * xfstest 103: When delalloc is active, 
+		 * the code makes a pessimistic estimate of available space.
+		 */
+		err = ni_allocate_da_blocks_locked(ni);
+		if (!err) {
+			/* Try again without delalloc. */
+			/* TODO: ni->disable_delalloc vs new argument? */
+			ni->disable_delalloc = true;
+			err = attr_set_size(ni, ATTR_DATA, ni->file.ads.name,
+					    ni->file.ads.len, &ni->file.run,
+					    new_size, &ni->i_valid, keep_alloc);
+			ni->disable_delalloc = false;
+		}
+	}
 
 	up_write(&ni->file.run_lock);
 	ni_unlock(ni);
@@ -956,8 +971,6 @@ static int ntfs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 	int err;
 	CLST lcn, clen, clen_max = 1;
 	bool new_clst = false;
-	bool no_da;
-	bool zero = false;
 
 	trace_ntfs3_iomap_begin(inode, offset, length, flags);
 	if (unlikely(ntfs3_forced_shutdown(sbi->sb)))
@@ -984,10 +997,10 @@ static int ntfs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 	 * NOTE: attr_data_get_block allocates clusters only for sparse file.
 	 * Normal file allocates clusters in attr_set_size.
 	 */
-	no_da = flags == (IOMAP_DIRECT | IOMAP_WRITE) || srcmap == WB_NO_DA;
-
 	err = attr_data_get_block(ni, vcn, clen_max, &lcn, &clen,
-				  rw ? &new_clst : NULL, zero, &res, no_da);
+				  rw ? &new_clst : NULL, false, &res,
+				  srcmap == WB_NO_DA || flags == (IOMAP_DIRECT |
+								  IOMAP_WRITE));
 
 	if (err) {
 		return err;
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index ebc27a725992..be069febe820 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -135,11 +135,14 @@ struct ntfs_buffers {
 	u32 off;
 };
 
+/* Hints for attr_allocate_clusters. */
 enum ALLOCATE_OPT {
-	ALLOCATE_DEF = 0, // Allocate all clusters.
+	ALLOCATE_DEF = 0,
 	ALLOCATE_MFT = 1, // Allocate for MFT.
 	ALLOCATE_ZERO = 2, // Zeroout new allocated clusters.
-	ALLOCATE_ONE_FR = 4, // Allocate one fragment only.
+	ALLOCATE_ADD_DA = 8, // Just add delay clusters.
+	ALLOCATE_USE_DA = 0x10, // Allocate delay clusters.
+	ALLOCATE_ESTIMATE = 0x20, // No allocate, estimate (+1 mft record)
 };
 
 enum bitmap_mutex_classes {
@@ -400,16 +403,26 @@ struct ntfs_inode {
 	/* Keep track of FS_NODUMP_FL. */
 	u8 nodump;
 
+	/* true when delalloc should be disabled. */
+	u8 disable_delalloc;
+
 	union {
 		struct ntfs_index dir;
 		struct {
 			struct rw_semaphore run_lock;
-			/* Unpacked runs from just one record. */
+			/*
+			 * Unpacked runs from just one record.
+			 * 'run' trims head or tail to avoid a lot of memory usage.
+			 */
 			struct runs_tree run;
+
 			/*
 			 * Pairs [vcn, len] for all delay allocated clusters.
 			 * Normal file always contains delayed clusters in one fragment.
 			 * TODO: use 2 CLST per pair instead of 3.
+			 * 'run_da' never trims head or tail!
+			 * sparse file + delalloc potentially uses a lot of memory.
+			 * TODO: stop delalloc for files with 100+ 'run_da' fragments?
 			 */
 			struct runs_tree run_da;
 #ifdef CONFIG_NTFS3_LZX_XPRESS
@@ -472,7 +485,7 @@ int attr_make_nonresident(struct ntfs_inode *ni, struct ATTRIB *attr,
 int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		     const __le16 *name, u8 name_len, struct runs_tree *run,
 		     u64 new_size, const u64 *new_valid, bool keep_alloc,
-		     struct ATTRIB **ret, bool no_da);
+		     struct ATTRIB **ret, bool use_da);
 static inline int attr_set_size(struct ntfs_inode *ni, enum ATTR_TYPE type,
 				const __le16 *name, u8 name_len,
 				struct runs_tree *run, u64 new_size,
@@ -483,10 +496,10 @@ static inline int attr_set_size(struct ntfs_inode *ni, enum ATTR_TYPE type,
 }
 int attr_data_get_block(struct ntfs_inode *ni, CLST vcn, CLST clen, CLST *lcn,
 			CLST *len, bool *new, bool zero, void **res,
-			bool no_da);
+			bool use_da);
 int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 			       CLST *lcn, CLST *len, bool *new, bool zero,
-			       void **res, bool no_da);
+			       void **res, bool use_da);
 int attr_data_write_resident(struct ntfs_inode *ni, struct folio *folio);
 int attr_load_runs_vcn(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		       const __le16 *name, u8 name_len, struct runs_tree *run,
@@ -658,9 +671,14 @@ int ntfs_extend_init(struct ntfs_sb_info *sbi);
 int ntfs_loadlog_and_replay(struct ntfs_inode *ni, struct ntfs_sb_info *sbi);
 int ntfs_look_for_free_space(struct ntfs_sb_info *sbi, CLST lcn, CLST len,
 			     CLST *new_lcn, CLST *new_len,
-			     enum ALLOCATE_OPT opt);
-bool ntfs_check_free_space(struct ntfs_sb_info *sbi, CLST clen, CLST mlen,
-			   bool da);
+			     enum ALLOCATE_OPT opt, struct runs_tree *run_da,
+			     CLST vcn);
+static inline int ntfs_estimate_free_space(struct ntfs_sb_info *sbi)
+{
+	/* Check for 1 free cluster and 1 free mft record. */
+	return ntfs_look_for_free_space(sbi, 1, 1, NULL, NULL,
+					ALLOCATE_ESTIMATE, NULL, 0);
+}
 int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 		       struct ntfs_inode *ni, struct mft_inode **mi);
 void ntfs_mark_rec_free(struct ntfs_sb_info *sbi, CLST rno, bool is_mft);
@@ -802,7 +820,7 @@ static inline struct inode *ntfs_iget5(struct super_block *sb,
 {
 	return ntfs_iget5_flags(sb, ref, name, 0);
 }
-int ntfs_set_size(struct inode *inode, u64 new_size);
+int ntfs_set_size(struct inode *inode, u64 new_size, bool keep_alloc);
 int ntfs3_write_inode(struct inode *inode, struct writeback_control *wbc);
 int ntfs_sync_inode(struct inode *inode);
 int inode_read_data(struct inode *inode, void *data, size_t bytes);
diff --git a/fs/ntfs3/run.c b/fs/ntfs3/run.c
index 54607ded9931..4625e38896e6 100644
--- a/fs/ntfs3/run.c
+++ b/fs/ntfs3/run.c
@@ -293,6 +293,11 @@ bool run_lookup_entry_cmpr(const struct runs_tree *run, CLST vcn, CLST *lcn,
 	} else {
 		/* case (3) */
 		*lcn = COMPRESSED_LCN;
+		/* 
+		 * Return one compressed frame.
+		 * TODO: check for consecutive compressed frames
+		 * to return several compressed frames in one time (fiemap).
+		 */
 		*len = NTFS_LZNT_CLUSTERS - dvcn;
 	}
 	return true;
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 07ca3b45443d..506409d12742 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -781,15 +781,15 @@ static int ntfs_statfs(struct dentry *dentry, struct kstatfs *buf)
 	struct super_block *sb = dentry->d_sb;
 	struct ntfs_sb_info *sbi = sb->s_fs_info;
 	struct wnd_bitmap *wnd = &sbi->used.bitmap;
-	CLST da_clusters = ntfs_get_da(sbi);
+	CLST da = ntfs_get_da(sbi);
 
 	buf->f_type = sb->s_magic;
 	buf->f_bsize = buf->f_frsize = sbi->cluster_size;
 	buf->f_blocks = wnd->nbits;
 
 	buf->f_bfree = wnd_zeroes(wnd);
-	if (buf->f_bfree > da_clusters) {
-		buf->f_bfree -= da_clusters;
+	if (buf->f_bfree > da) {
+		buf->f_bfree -= da;
 	} else {
 		buf->f_bfree = 0;
 	}
-- 
2.43.0

