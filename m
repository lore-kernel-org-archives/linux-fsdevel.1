Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475482;
	b=fOmfCeRr2BNlHCjlp8OUL/gMqzZ905Jz4beKKn6azzwHWpyJJPqn5BplYgY16QZ/8hUq
	 t8ZQt1moKup7+NKqUB38sNMQ0XDCcOUK+7w50IQb9AEFRTsXUqqk6SthSXdrwcKNpnVAR
	 skUGy2X65X8rTovkcndlvTQfLbn1RpzVRStDpCP0k+61il1EMgwwaOyRt+KKC7ps7ftcs
	 SsOJ+/ttRgoBsMWohJlDt8FaMYqOTs6bMZ0s23iZxcEjZUhBIJz4WamB2QiIEOiADHwvI
	 jtRuOjIpA2Y75P6ldx95IbWIPUwy7PiTTlTjXAMoc4rzZGYmG9s4XX4OrbOO0OqPsiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475482;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kyu4gsNXvS84Nr42AhNpfX/53NU/qn6rt+GF+RHEKok=;
	b=KQaixidfUTAXZ7Jvx7aeicZqWDHlFIHT5pkZB/mO49WUu6046FCmbTKJ6axo0X8W0LHC
	 OrufCznKE7uZBqDl9xTn35ppggzHljj0Y5apWaFfZXJbM4SrQNN48S05nBhI2fr72QGEX
	 e5vOGNRqG0Iw4T3ZtB7fzBM/TP19vZn4yB8XUuBz7d3722YkO87FWA/bBSk+THn9zqwfh
	 L5Gix+WWLI3QTRK/3DYd2gjnQbzUUreuEBs0hsd2mEPoel+hDVvK7FMyFcYRtUrYVqq/d
	 ftiArJJnsQ4jlPuxter/4zm15uNc5Qwt8jK5x1F4tE0cdFlBIlxyCF+tzgcz0oNdyzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=XfmaOyYS;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2754A606A695;
	Mon, 28 Dec 2026 16:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2754A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=XfmaOyYS
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 6C0F0C935B; Tue, 29 Dec 2026 01:31:21 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475481;
	bh=XOiN0QgCcsIs9EF5DlWVVObl2M3v9mMpMHcH7O2Z2Gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XfmaOyYSzsq4MU66JYknBfx6i+gYfzDY5lgyIINcr3PsSlNISIfjYRMQPIMUJuhAE
	 jbWw7tlbyw6OIqreFRZ2BuW8oZC6yF4wf/93f3Q6Ub2plU4NTCdhbJa0s1WHPYVtYW
	 jI433+wuaaNlHBFrmJCIkqzqprCQn/7WBdvzI6IU1XFmhe/hsPeIkSrMD+yvQqrEif
	 tayn0Z2DPMsWDAoVEa684FTCPWPEdU0meG1gAiKcm3DXjifqfDU4fiK6Y3PiTp12e7
	 5X1s96l+l3CKZGj4PgTNgWFMDICQ3o2RqLgZUKsDSGcjO+ziNLnJA8CMX6cSmwnX9G
	 rF+p1JTlyhWBQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 06/13] fs/ntfs3: drop the names of a stream with the name of its file
Date: Tue, 29 Dec 2026 01:30:54 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-6@snowrabbit.org>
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

"f:s" is a dentry of its own beside "f". Nothing takes it away when "f"
gets another inode. After "mv a b" over an old "b", or after "b" was
removed and created again, "b:s" still opens the stream of the old "b",
with its data and its permissions, as long as the dentry is cached. A
write goes there too and is lost. "mv a b" also leaves "a:s" behind.

The same stream can have several names, "f:s" and "g:s", if "g" is a link
to "f". Removing "f:s" left "g:s" in the cache.

Put the stream inodes of a file into a list, and drop their dentries with
d_invalidate() when the name of the file is removed or renamed, and all
of a stream when it is removed. unlink() and rename() hold the i_rwsem of
the directory, so a lookup cannot bring them back. If "g:s" has a mount
on it, removing "f" leaves it alone.

Do not hash the name of a stream that does not exist. "f:s" can come into
being without a change to that dentry, by a rename of another file to "f"
or through another link of the file, and the old answer would stay.
nfs_lookup() does not hash the name before an exclusive create either.

d_revalidate() would be another way, but overlayfs does not take a
filesystem with it as the upper layer, and it would have to look at the
directory each time.

A program that has the old "b:s" open keeps it, as with any file that was
removed. A rename or an unlink of a file with 1000 cached streams takes 2
to 4 ms longer in my VMs.

A bind mount on such a name is detached, as d_invalidate() does it for
other filesystems. A user who may rename "f" does that even to a mount of
root on "f:s", where the VFS refuses to rename a file that is itself a
mount point.

The name of a missing stream is now looked up on the disk each time. A
stat() of it takes 1 to 3% longer if the file is there. If the file is
not there either, it takes 14 us instead of 3 us in one of my VMs.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: walk the names once and drop the locks on the way, drop the names
only after unlink() or rename() has succeeded, and leave a mount on "g:s"
alone when "f" goes away.

 fs/ntfs3/frecord.c |   3 ++
 fs/ntfs3/inode.c   |   4 ++
 fs/ntfs3/namei.c   | 129 ++++++++++++++++++++++++++++++++++++++++++++-
 fs/ntfs3/ntfs_fs.h |   3 ++
 fs/ntfs3/super.c   |   1 +
 5 files changed, 139 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index ce2f72db..4b6d8dd0 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -138,6 +138,9 @@ void ni_clear(struct ntfs_inode *ni)
 	}
 
 	if (ni->base && ni->base != ni) {
+		spin_lock(&ni->base->vfs_inode.i_lock);
+		list_del_init(&ni->ads_list);
+		spin_unlock(&ni->base->vfs_inode.i_lock);
 		iput(&ni->base->vfs_inode);
 		ni->base = NULL;
 	}
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index f8d37db3..81e78023 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -637,6 +637,10 @@ ok:
 	inode->i_gid = nb->vfs_inode.i_gid;
 	inode->i_generation = nb->vfs_inode.i_generation;
 
+	spin_lock(&nb->vfs_inode.i_lock);
+	list_add(&ni->ads_list, &nb->ads_list);
+	spin_unlock(&nb->vfs_inode.i_lock);
+
 	return 0;
 }
 
diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index 6d30cc22..265e5c93 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -79,6 +79,113 @@ int fill_name_de(struct ntfs_sb_info *sbi, void *buf, const struct qstr *name,
 	return 0;
 }
 
+/*
+ * ntfs_is_ads_name - Is the name of @dentry made from the one of @file?
+ *
+ * "f:s" is, for "f". The caller holds d_lock of @dentry.
+ */
+static bool ntfs_is_ads_name(const struct dentry *dentry,
+			     const struct dentry *file)
+{
+	const char *name = dentry->d_name.name;
+	const char *colon;
+	size_t len;
+
+	/* A colon in front belongs to the name of the file. */
+	colon = memchr(name + 1, ':', dentry->d_name.len - 1);
+	if (!colon)
+		return false;
+
+	len = colon - name;
+	if (dentry->d_flags & DCACHE_OP_COMPARE)
+		return !dentry->d_op->d_compare(dentry, len, name,
+						&file->d_name);
+
+	return len == file->d_name.len && !memcmp(name, file->d_name.name, len);
+}
+
+/*
+ * ntfs_forget_names - Drop the names of an ADS inode from the dcache.
+ *
+ * @file: name of the base file that goes away, or NULL for all names.
+ *
+ * With @file, this takes all names in its directory. If "g" is a link to "f"
+ * there, "g:s" is only looked up again. But d_invalidate() detaches what is
+ * mounted on a name, so leave a mount on "g:s" alone.
+ */
+static void ntfs_forget_names(struct inode *inode, const struct dentry *file)
+{
+	struct dentry *alias, *prev = NULL;
+	bool drop;
+
+	spin_lock(&inode->i_lock);
+	for_each_alias(alias, inode) {
+		spin_lock(&alias->d_lock);
+		drop = !d_unhashed(alias) &&
+		       (!file || (alias->d_parent == file->d_parent &&
+				  (!d_mountpoint(alias) ||
+				   ntfs_is_ads_name(alias, file))));
+		/* One that stays is only taken to drop the lock. */
+		if (!drop && !need_resched()) {
+			spin_unlock(&alias->d_lock);
+			continue;
+		}
+		dget_dlock(alias);
+		spin_unlock(&alias->d_lock);
+		spin_unlock(&inode->i_lock);
+
+		if (drop)
+			d_invalidate(alias);
+		/* The list goes on from @alias, so keep it until the next. */
+		dput(prev);
+		prev = alias;
+		cond_resched();
+
+		spin_lock(&inode->i_lock);
+	}
+	spin_unlock(&inode->i_lock);
+	dput(prev);
+}
+
+/*
+ * ntfs_drop_ads_names - Forget the names of the streams of a file.
+ *
+ * "f:s" is a dentry of its own beside "f". When "f" goes away, "f:s" has to go
+ * too, or it still leads to the old file after another one gets the name "f".
+ * The caller holds i_rwsem of the directory, so they cannot come back.
+ */
+static void ntfs_drop_ads_names(struct inode *inode, const struct dentry *file)
+{
+	struct ntfs_inode *ni;
+	struct inode *ads, *prev = NULL;
+
+	spin_lock(&inode->i_lock);
+	list_for_each_entry(ni, &ntfs_i(inode)->ads_list, ads_list) {
+		ads = &ni->vfs_inode;
+
+		spin_lock_nested(&ads->i_lock, SINGLE_DEPTH_NESTING);
+		/* One without a name is only taken to drop the lock. */
+		if ((inode_state_read(ads) & (I_NEW | I_FREEING | I_WILL_FREE)) ||
+		    (hlist_empty(&ads->i_dentry) && !need_resched())) {
+			spin_unlock(&ads->i_lock);
+			continue;
+		}
+		__iget(ads);
+		spin_unlock(&ads->i_lock);
+		spin_unlock(&inode->i_lock);
+
+		ntfs_forget_names(ads, file);
+		/* The list goes on from @ads, so keep it until the next. */
+		iput(prev);
+		prev = ads;
+		cond_resched();
+
+		spin_lock(&inode->i_lock);
+	}
+	spin_unlock(&inode->i_lock);
+	iput(prev);
+}
+
 /*
  * ntfs_lookup - inode_operations::lookup
  */
@@ -88,6 +195,7 @@ static struct dentry *ntfs_lookup(struct inode *dir, struct dentry *dentry,
 	struct ntfs_inode *ni = ntfs_i(dir);
 	struct cpu_str *uni = kmalloc(PATH_MAX, GFP_KERNEL);
 	struct inode *inode;
+	bool ads;
 	int err;
 
 	trace_ntfs3_lookup(dir, dentry);
@@ -108,6 +216,7 @@ static struct dentry *ntfs_lookup(struct inode *dir, struct dentry *dentry,
 	inode = dir_search_flags(dir, uni, NULL, flags);
 	ni_unlock(ni);
 
+	ads = uni->ads_len;
 	kfree(uni);
 
 	/*
@@ -120,6 +229,13 @@ static struct dentry *ntfs_lookup(struct inode *dir, struct dentry *dentry,
 		return ERR_PTR(-EINVAL);
 	}
 
+	/*
+	 * Do not hash the name of a missing stream. It can get one without a
+	 * change of this name, by a rename or through another link of the file.
+	 */
+	if (!inode && ads)
+		return NULL;
+
 	return d_splice_alias(inode, dentry);
 }
 
@@ -212,6 +328,9 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 		/* Remove general file/dir. */
 		err = ntfs_unlink_inode(dir, dentry);
 		ni_unlock(dir_ni);
+
+		if (!err)
+			ntfs_drop_ads_names(inode, dentry);
 	} else {
 		ni_lock(ni);
 		/* Remove ADS. */
@@ -219,8 +338,10 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 				     ni->file.ads.len, false, NULL);
 		ni_unlock(ni);
 
-		if (!err)
+		if (!err) {
 			drop_nlink(inode);
+			ntfs_forget_names(inode, NULL);
+		}
 	}
 
 	return err;
@@ -466,6 +587,12 @@ out_unlock:
 		ni_unlock(new_dir_ni);
 	ni_unlock(ni);
 	ni_unlock(dir_ni);
+
+	if (!err) {
+		if (new_inode)
+			ntfs_drop_ads_names(new_inode, new_dentry);
+		ntfs_drop_ads_names(inode, dentry);
+	}
 out:
 	kfree(target_de);
 	kfree(de);
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index dbdf5688..6cb5d372 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -447,6 +447,9 @@ struct ntfs_inode {
 	size_t ni_flags; // NI_FLAG_XXX
 	struct ntfs_inode *base; /* ADS: points to base inode. Other: this. */
 
+	/* Base: list of its ADS inodes. ADS: entry. Uses i_lock of the base. */
+	struct list_head ads_list;
+
 	struct inode vfs_inode;
 };
 
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 506409d1..68546217 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -680,6 +680,7 @@ static struct inode *ntfs_alloc_inode(struct super_block *sb)
 
 	memset(ni, 0, offsetof(struct ntfs_inode, vfs_inode));
 	mutex_init(&ni->ni_lock);
+	INIT_LIST_HEAD(&ni->ads_list);
 	return &ni->vfs_inode;
 }
 
-- 
2.54.0 (Apple Git-157)

