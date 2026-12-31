Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700660;
	b=oLLW2PKDIvEFXGPNIs9OdQUbK8jrxWv+OleaV+MdELBCL6Rd7VKp/XIXvZgUSmNbIIYz
	 faTl3kg9aNU3FSor/0p8xpYn8fSL8yAlLw1FVFcxpAFlRlRlm8RVVAi4EK0/h8+qtumaQ
	 QlpfqhAGFry1Jmu+PNMqSJSyEQG7bcJURLeYJ9pLD9kW2q2eLPw8yc3Y1VTBQncg2YvYa
	 HJBE9QdoCS3ZoliFNuTLnqACqUXro0CUf/4z8gKs9tm5fqQ0m0rcVIcvy+dHsiwRaWfHt
	 B8/fEKlsfghE0o5VYiBeLffwYE5FP+A5gB4kCH00FcZJtIRfzES0aABXdy8hT/lQf/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E9lYYlReC749vYWbke6znopvD4SoZWcphKtcfWhwcxA=;
	b=EEPClfHHRTTJwgPBtsx6/U89GAb4dglnWgaS1Xycakt7Snn28t+m6KaMBJ3ffcppt4Rs
	 ASGl7IdasnbC/6EqGwNQ850aDTFcnQ//goNkO94pbQEc1+BP3fOen1Tu98wFdqKY9CFVF
	 9P5ZAfzwbIN628tWduZGGN9Qp1f//4CWAkKZOOkliFysh1omzbCKu/Q1UThRT0jbFhoc2
	 Vr/8NCJQIAFy1YAZsWMhsliMRS9bE+9ytOidleW/VpGevJw1vrK1q+HHiK7tsZPqy3mzY
	 CSUvgkSMK/MKbNWbYS5lOBwTH83M7GUqQC+tkWX08L0mgNJqA6Xq1N6oZ//rQ8EqZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MrTBpaBD;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFEB606A683
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 07:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFEB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MrTBpaBD
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f72cbf9d45so53052475ad.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 23:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700659; x=1799305459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E9lYYlReC749vYWbke6znopvD4SoZWcphKtcfWhwcxA=;
        b=MrTBpaBDdKc4cnQwXy9fN82VrR5WQmgbEyfDiBIGBJtZQ12lG/SUkXcd/n46SJhmq5
         iyuhCdka2iF5IMfw1wbD7K81eVfB5lRjQOlhTGue7Plj9y91EFJ5Ss7bxt+VzMk2yOhy
         a4hnS7NUNY1FGnKnMY5tID+kN4hPedIA65EpDb8OGU57k8m8kvAiQ5XFRIcOsmC2sQ9S
         ueNyhi6SVgVRcvAflCMP0KPWRU7Ty1F75iqCUSKE5z50caQyDgLzEX84SPVmFwmyyTxE
         uIUSh58lbpgXIcCMe3vv7n7nhVmd+H2IW/Kkx0IFwjZhbOsDLZpsXTfQB7i6MgnJGrny
         Q3RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700659; x=1799305459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9lYYlReC749vYWbke6znopvD4SoZWcphKtcfWhwcxA=;
        b=qx61yeh5Wi9Fv0BSUBkGO5Gq34DUlocKbCpOlvkns1v8pK9pOUW4JS2eu9QlHbDddo
         0MPD2cDJrbuzrv37OMYAuESgZBBAmH3Zhf6htMopAn/AGc9m/8YMKNYVoO+HTRXcyWWA
         Ez0+i3Dju8OyEitIvFM2HTUPDoViKec9/9w/1uffMTa9Xy2wRcRNrLSyMaL8aN7JEhxv
         4MC7ykgR1M4IHpvFN1jNi7/z/PX4Rm0fbC04s0ula1U6ZM+p4bv7NEWIZkVpghx/PSQN
         U+NB+tBHXqF6bta06/lSj/7+SfGIQpB/FXENKhrRKU2mCr/8HRqNtD/zpDoGgu2dKA6H
         zomw==
X-Forwarded-Encrypted: i=1; AL+hErG+YERKBBUAlMTLYkyNnALIO+7hhVkJQkKtgi8/bTYiuC9L+JQPPzGy3fMb0lgYQPJXU/FM06JTKWzDVTpb@vger.kernel.org
X-Gm-Message-State: AB4q+uHeDy1ZrFp6vNPyOrnrMAJTxmRaaTPmHHfflR2zst4x1nBJRr8o
	CYjAm0ey7rVx1sa4yfiRaUV6uPELNQsQ+jt5pN9lUaAORNqQtuzV8+l5
X-Gm-Gg: AZFdTZeXMWxWKFvfWyydVir12h5HxtDNlvT+i8lLsejgkX6j4si4ADcylnP22QfUuRc
	ek9lGjztJliz1thJ3Fel+MH5y5aHmzZpnA4bQM6KFUWyLpLL+7HWger1H9lxJAlnGx5rqIXGGBl
	VYalzr2oMwxSCOZKL7AiMfenDUpVf/ha6iPZkLcUow/V4p5wptT+OVEkPIIvUIT9eZILBcZUPLp
	7r/ErVdKQJfguuFKb6HoHba6iPuaRiEo2C6LvSTTecfN2tr2FOs0S1TW8fF00Ot5rLRdma/4Hwf
	WXjNM3IAm44IKinN2Fe71yArbketLD4/+z4jPpC2GgkXybekyQ5z0NEMUyKmXRIRcP+homqY3qF
	rtQUUpgKZ3obsHd7XL7B23B/Txq9ddt4b5XR7THRdqsToRxWbkTGdW8hoDl/ygrhL8J5f+IRQwv
	C5V4jRPSzcklC/RKrR0P5QI7rz0MyAzKs5HSxqvTB4CfriFTETw3rnQ7oKoacfADq1jA3IVAJEa
	5bQUCAj7jNIMJIo0qJ4rSpR6swzvxndtY1dL5A9uEy8s11ZNgcLwCj0RtVFtqMkcfsV56yh7Kgu
	dcHBFcD7tUCClcIGqvAHuaowbXRKSgbtX9GTL0Jjt67qSR+xFAo1/Zb15yUQ88PNSWSuuWxMb6e
	U+ygAKV/ujim9h+DGKZkdOw9xkEbGQP/iKjT8sMBBNkSyQ7f1dOOfoiVsjueiMlVqGajs2KK8Rg
	WA
X-Received: by 2002:a17:903:94b:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f77210e773mr199350645ad.15.1798700659198;
        Wed, 30 Dec 2026 23:04:19 -0800 (PST)
Received: from smallcat ([140.116.191.65])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm125697545ad.22.2026.12.30.23.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:04:18 -0800 (PST)
From: Chih-Chun Tsai <noiroao@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ufs: fail a lookup at the first bad directory page
Date: Thu, 31 Dec 2026 15:04:13 +0800
Message-ID: <20261231070413.1550085-1-noiroao@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

ufs_find_entry() skips directory pages that cannot be read or fail
ufs_check_folio() and goes on to the end of i_size.  i_size comes from
the disk and nothing ties it to the blocks the directory has: with a
size of 2^48 bytes a single lookup goes over 2^36 pages.  It holds the
directory's i_rwsem meanwhile and does not react to SIGKILL.

Stop at the first bad page and pass its error on to the callers, as
ext2 does.  Until now they could not tell a name on a bad page from one
that does not exist.  The price is the same as with ext2: a name on a
good page gives an error as well if the lookup meets the bad page first.

ufs_add_link() already fails at such a page, and ufs_empty_dir() since
commit 08edfb34ee9c ("ufs: do not treat unreadable directory blocks as
empty").

Found with a coverage-guided fuzzer that mounts generated images in a
virtual machine.  An AI coding assistant (Claude) traced the cause and
wrote the patch and this text.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>
---

Seen on mainline ec4bfec84a86; the four files are the same in linux-next
as of 2026-12-29.  On the fuzzer's image a lookup was still running 60
seconds after SIGKILL and had passed 74 GB of the directory by then.
With the patch it ends at once with -EIO.

In a UFS1 image with one directory block spoilt, a name that does not
exist now gives -EIO instead of -ENOENT; 88 of its 300 names are found,
212 without the patch.

Four UFS1 images made by makefs (both byte orders, fragments of 512, 1024
and 4096 bytes) and a UFS1 and a UFS2 image made by mkfs.ufs, with a
directory of 300 long names, read back the same as their source.
Creating, renaming and removing files in the makefs images and copying
files into the mkfs.ufs ones works as before.  ufs_get_parent() (NFS
export) was compiled, not run.

"ufs: fix 32-bit truncation of directory page offsets" [1], on the list
since 23 December, changes the same loop in ufs_find_entry().  It refuses
a directory larger than s_maxbytes, and so the fuzzer's image.  With
4096-byte blocks that limit is still 4 TiB, and up to there the lookup
goes on over bad pages.  The two patches conflict in that loop; this one
is against mainline.

[1] https://lore.kernel.org/r/20261223225121.304-2-ndokutovich@gmail.com

I can send the image to the maintainers privately.

 fs/ufs/dir.c   | 40 +++++++++++++++++++++-------------------
 fs/ufs/namei.c | 22 +++++++++++++---------
 fs/ufs/super.c |  7 ++++---
 fs/ufs/ufs.h   |  2 +-
 4 files changed, 39 insertions(+), 32 deletions(-)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index e96174b738b4..eceedb30d8b0 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -67,18 +67,18 @@ static int ufs_handle_dirsync(struct inode *dir)
 	return err;
 }
 
-ino_t ufs_inode_by_name(struct inode *dir, const struct qstr *qstr)
+int ufs_inode_by_name(struct inode *dir, const struct qstr *qstr, ino_t *ino)
 {
-	ino_t res = 0;
 	struct ufs_dir_entry *de;
 	struct folio *folio;
-	
+
 	de = ufs_find_entry(dir, qstr, &folio);
-	if (de) {
-		res = fs32_to_cpu(dir->i_sb, de->d_ino);
-		folio_release_kmap(folio, de);
-	}
-	return res;
+	if (IS_ERR(de))
+		return PTR_ERR(de);
+
+	*ino = fs32_to_cpu(dir->i_sb, de->d_ino);
+	folio_release_kmap(folio, de);
+	return 0;
 }
 
 
@@ -244,7 +244,8 @@ struct ufs_dir_entry *ufs_dotdot(struct inode *dir, struct folio **foliop)
  * finds an entry in the specified directory with the wanted name. It
  * returns the page in which the entry was found, and the entry itself
  * (as a parameter - res_dir). Page is returned mapped and unlocked.
- * Entry is guaranteed to be valid.
+ * Entry is guaranteed to be valid. If there is no such entry or a page
+ * is bad, an ERR_PTR is returned.
  */
 struct ufs_dir_entry *ufs_find_entry(struct inode *dir, const struct qstr *qstr,
 				     struct folio **foliop)
@@ -271,21 +272,22 @@ struct ufs_dir_entry *ufs_find_entry(struct inode *dir, const struct qstr *qstr,
 	do {
 		char *kaddr = ufs_get_folio(dir, n, foliop);
 
-		if (!IS_ERR(kaddr)) {
-			de = (struct ufs_dir_entry *)kaddr;
-			kaddr += ufs_last_byte(dir, n) - reclen;
-			while ((char *) de <= kaddr) {
-				if (ufs_match(sb, namelen, name, de))
-					goto found;
-				de = ufs_next_entry(sb, de);
-			}
-			folio_release_kmap(*foliop, kaddr);
+		if (IS_ERR(kaddr))
+			return ERR_CAST(kaddr);
+
+		de = (struct ufs_dir_entry *)kaddr;
+		kaddr += ufs_last_byte(dir, n) - reclen;
+		while ((char *)de <= kaddr) {
+			if (ufs_match(sb, namelen, name, de))
+				goto found;
+			de = ufs_next_entry(sb, de);
 		}
+		folio_release_kmap(*foliop, kaddr);
 		if (++n >= npages)
 			n = 0;
 	} while (n != start);
 out:
-	return NULL;
+	return ERR_PTR(-ENOENT);
 
 found:
 	ui->i_dir_start_lookup = n;
diff --git a/fs/ufs/namei.c b/fs/ufs/namei.c
index d45347a25741..8485d41d6a12 100644
--- a/fs/ufs/namei.c
+++ b/fs/ufs/namei.c
@@ -51,13 +51,16 @@ static struct dentry *ufs_lookup(struct inode * dir, struct dentry *dentry, unsi
 {
 	struct inode * inode = NULL;
 	ino_t ino;
-	
+	int err;
+
 	if (dentry->d_name.len > UFS_MAXNAMLEN)
 		return ERR_PTR(-ENAMETOOLONG);
 
-	ino = ufs_inode_by_name(dir, &dentry->d_name);
-	if (ino)
+	err = ufs_inode_by_name(dir, &dentry->d_name, &ino);
+	if (!err)
 		inode = ufs_iget(dir->i_sb, ino);
+	else if (err != -ENOENT)
+		return ERR_PTR(err);
 	return d_splice_alias(inode, dentry);
 }
 
@@ -212,8 +215,8 @@ static int ufs_unlink(struct inode *dir, struct dentry *dentry)
 	int err;
 
 	de = ufs_find_entry(dir, &dentry->d_name, &folio);
-	if (!de)
-		return -ENOENT;
+	if (IS_ERR(de))
+		return PTR_ERR(de);
 
 	err = ufs_delete_entry(dir, de, folio);
 	if (!err) {
@@ -256,8 +259,8 @@ static int ufs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		return -EINVAL;
 
 	old_de = ufs_find_entry(old_dir, &old_dentry->d_name, &old_folio);
-	if (!old_de)
-		return -ENOENT;
+	if (IS_ERR(old_de))
+		return PTR_ERR(old_de);
 
 	if (S_ISDIR(old_inode->i_mode)) {
 		err = -EIO;
@@ -274,10 +277,11 @@ static int ufs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		if (dir_de && !ufs_empty_dir(new_inode))
 			goto out_dir;
 
-		err = -ENOENT;
 		new_de = ufs_find_entry(new_dir, &new_dentry->d_name, &new_folio);
-		if (!new_de)
+		if (IS_ERR(new_de)) {
+			err = PTR_ERR(new_de);
 			goto out_dir;
+		}
 		err = ufs_set_link(new_dir, new_de, new_folio, old_inode, 1);
 		folio_release_kmap(new_folio, new_de);
 		if (err)
diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index ecf422e418f8..a24badd83ae3 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -129,10 +129,11 @@ static struct dentry *ufs_fh_to_parent(struct super_block *sb, struct fid *fid,
 static struct dentry *ufs_get_parent(struct dentry *child)
 {
 	ino_t ino;
+	int err;
 
-	ino = ufs_inode_by_name(d_inode(child), &dotdot_name);
-	if (!ino)
-		return ERR_PTR(-ENOENT);
+	err = ufs_inode_by_name(d_inode(child), &dotdot_name, &ino);
+	if (err)
+		return ERR_PTR(err);
 	return d_obtain_alias(ufs_iget(child->d_sb, ino));
 }
 
diff --git a/fs/ufs/ufs.h b/fs/ufs/ufs.h
index 541566f5b5fb..818f5b895915 100644
--- a/fs/ufs/ufs.h
+++ b/fs/ufs/ufs.h
@@ -96,7 +96,7 @@ extern void ufs_put_cylinder (struct super_block *, unsigned);
 extern const struct inode_operations ufs_dir_inode_operations;
 
 int ufs_add_link(struct dentry *, struct inode *);
-ino_t ufs_inode_by_name(struct inode *, const struct qstr *);
+int ufs_inode_by_name(struct inode *dir, const struct qstr *qstr, ino_t *ino);
 int ufs_make_empty(struct inode *, struct inode *);
 struct ufs_dir_entry *ufs_find_entry(struct inode *, const struct qstr *,
 		struct folio **);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1.windows.2
