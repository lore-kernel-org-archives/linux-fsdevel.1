Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348843;
	b=QWyUvJIOhFieaFOU6jEj0o2vR/wI77HQwC+zWp4zZJuhABH4jTe2Xq2deZYMu2qs1y5S
	 2Wr35qwlNCUeLw6cHvg+EKWDh9YkRtClth2ogM4GOREE3sTYDhQu/H2l755miDET5Soaj
	 AgZ3opXx2SxF1BxVMHBbfcCYalhq37n/WP+Itppq6RRwdGWEu7PLhagaEvCLHcNRr34xx
	 Aw4Tk0LnendybMsM+Kc7oj/CIFZFMrdTu5yRN5j526Hk26WlHI77W2E54HsHY2ae7UYbW
	 BCuchXoQxQfLgSWgnU6QZyv3T3w8ozN2z2Yd5LK2u/rqBdWYAPXY67wX5rdUjGe6WRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348843;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=btBYvVK90HBg6KHoZQ1mUI8M1fk6bBL5UKRw6tvyXgo=;
	b=eoKu19OSIHHcuueVp/CILSz/qqIwfDVIS/oXpIPnIT469J4PKAVE4EXZAVv9HLLYtDUB
	 ll32GfsuJRc0ntLJ5IG+LsDSAfMdGnaUPLvXPOjIssakyN+JolgfAEnCQP3L/F6zNASH6
	 XzDr8w3ariYJsiyXq98pulfyKkk7ulpToItbpE6HDX/XAECQB1PTq6Ap8rF+Iro4QKw/2
	 jaIN3pM15FrNRtJCOf2qTkGTz4T7bygHmfJ5ernIcUtKesnEmcaObBZahky+++tIvbDgu
	 SIDDrd81eOLSNrqcD51gOO8QYy6fIiaQKrIGt5uGea3Ok7ReSq4F5r5oNP6Qvv42Afw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=uLrOXT1E;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6F1760A2603;
	Sun, 27 Dec 2026 05:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F1760A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=uLrOXT1E
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 16337C935A; Sun, 27 Dec 2026 14:20:41 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348841;
	bh=3X2K52qstfIYN86ylzefnvj6v4Zm/XGyHTwJCh+6IWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=uLrOXT1EiuQxlrm2+shw/gTckTfxZzX6eYYeXh2hVo+GSpZezW1TtrXNB/lsdbM2H
	 n9OfG8GjT7kLYj+eM04PNj95DCb2GKOk3H4yx/6Tzn/bcwFG3u3IW+DjYp7agd2crh
	 /oegsuXDJ6DnRpG3pviVF2lw03u7qyj7tJWXB6Kg50mCWNiYS3FurCIY143PJPq1Ov
	 BHUBvoER4SKiMR0efDGUWNRxrrC3voGZwQan0S94BwnAzoh7w0WvQjhT9P08cC4U8m
	 pZEtI1Oty80YR7Y2vnt291BTjVc+02rWDnqG3Vio5NQ7SyJuQ3uIE2G82XEqVMTfHj
	 32h1hUJyhc4/Q==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 06/11] fs/ntfs3: drop the names of a stream with the name of its file
Message-ID: <20261227-ntfs3-stream-names-6@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:32 +0900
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

"f:s" is a dentry of its own beside "f". Nothing takes it away when "f"
gets another inode. After "mv a b" over an old "b", or after "b" was
removed and created again, "b:s" still opens the stream of the old "b",
with its data and its permissions, as long as the dentry is cached. A
write goes there too and is lost. "mv a b" also leaves "a:s" behind.

The same stream can have several names, "f:s" and "g:s", if "g" is a link
to "f". Removing "f:s" left "g:s" in the cache.

Put the stream inodes of a file into a list, and drop their dentries with
d_invalidate() when the name of the file is removed or renamed, and the
other ones of a stream when it is removed. unlink() and rename() hold the
i_rwsem of the directory, so a lookup cannot bring them back.

Do not hash the name of a stream that does not exist. "f:s" can come into
being without a change to that dentry, by a rename of another file to "f"
or through another link of the file, and the old answer would stay.
nfs_lookup() does not hash the name before an exclusive create either.

d_revalidate() would be another way, but overlayfs does not take a
filesystem with it as the upper layer, and it would have to look at the
directory each time.

A program that has the old "b:s" open keeps it, as with any file that was
removed. A bind mount on such a name is detached. A rename of a file with
1000 cached streams takes about 25 ms longer in my VM.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/frecord.c |   3 ++
 fs/ntfs3/inode.c   |   4 ++
 fs/ntfs3/namei.c   | 113 ++++++++++++++++++++++++++++++++++++++++++++-
 fs/ntfs3/ntfs_fs.h |   3 ++
 fs/ntfs3/super.c   |   1 +
 5 files changed, 123 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index ef420053ef9..0f71f1a2d2f 100644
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
index c1bd6783b52..9ef2c96672f 100644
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
index d9c54bde6e9..fcc4450dfe0 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -71,6 +71,98 @@ int fill_name_de(struct ntfs_sb_info *sbi, void *buf, const struct qstr *name,
 	return 0;
 }
 
+/*
+ * ntfs_get_alias - Find a name of an ADS inode in the dcache.
+ *
+ * @parent: directory of the name, or NULL for any.
+ * @skip: dentry to ignore, or NULL.
+ *
+ * The caller holds i_lock of the inode and drops the reference.
+ */
+static struct dentry *ntfs_get_alias(struct inode *inode,
+				     const struct dentry *parent,
+				     const struct dentry *skip)
+{
+	struct dentry *alias;
+
+	for_each_alias(alias, inode) {
+		if (alias == skip)
+			continue;
+
+		spin_lock(&alias->d_lock);
+		if (!d_unhashed(alias) &&
+		    (!parent || alias->d_parent == parent)) {
+			dget_dlock(alias);
+			spin_unlock(&alias->d_lock);
+			return alias;
+		}
+		spin_unlock(&alias->d_lock);
+	}
+
+	return NULL;
+}
+
+/*
+ * ntfs_drop_ads_names - Forget the names of the streams of a file.
+ *
+ * "f:s" is a dentry of its own beside "f". When "f" goes away, "f:s" has to go
+ * too, or it still leads to the old file after another one gets the name "f".
+ * The caller holds i_rwsem of the directory, so they cannot come back.
+ *
+ * This takes all names in the directory. If "g" is a link to "f" there, "g:s"
+ * is only looked up again.
+ */
+static void ntfs_drop_ads_names(struct inode *inode, struct dentry *parent)
+{
+	struct ntfs_inode *ads;
+	struct dentry *alias;
+
+	do {
+		alias = NULL;
+
+		spin_lock(&inode->i_lock);
+		list_for_each_entry(ads, &ntfs_i(inode)->ads_list, ads_list) {
+			spin_lock_nested(&ads->vfs_inode.i_lock,
+					 SINGLE_DEPTH_NESTING);
+			alias = ntfs_get_alias(&ads->vfs_inode, parent, NULL);
+			spin_unlock(&ads->vfs_inode.i_lock);
+			if (alias) {
+				/* Do not look at the ones before it again. */
+				list_rotate_to_front(&ads->ads_list,
+						     &ntfs_i(inode)->ads_list);
+				break;
+			}
+		}
+		spin_unlock(&inode->i_lock);
+
+		if (alias) {
+			d_invalidate(alias);
+			dput(alias);
+		}
+	} while (alias);
+}
+
+/*
+ * ntfs_drop_other_names - Forget the other names of a removed stream.
+ *
+ * If "g" is a link to "f", "g:s" is the same stream as "f:s".
+ */
+static void ntfs_drop_other_names(struct inode *inode, struct dentry *dentry)
+{
+	struct dentry *alias;
+
+	do {
+		spin_lock(&inode->i_lock);
+		alias = ntfs_get_alias(inode, NULL, dentry);
+		spin_unlock(&inode->i_lock);
+
+		if (alias) {
+			d_invalidate(alias);
+			dput(alias);
+		}
+	} while (alias);
+}
+
 /*
  * ntfs_lookup - inode_operations::lookup
  */
@@ -80,6 +172,7 @@ static struct dentry *ntfs_lookup(struct inode *dir, struct dentry *dentry,
 	struct ntfs_inode *ni = ntfs_i(dir);
 	struct cpu_str *uni = kmalloc(PATH_MAX, GFP_KERNEL);
 	struct inode *inode;
+	bool ads;
 	int err;
 
 	trace_ntfs3_lookup(dir, dentry);
@@ -100,6 +193,7 @@ static struct dentry *ntfs_lookup(struct inode *dir, struct dentry *dentry,
 	inode = dir_search_flags(dir, uni, NULL, flags);
 	ni_unlock(ni);
 
+	ads = uni->ads_len;
 	kfree(uni);
 
 	/*
@@ -112,6 +206,13 @@ static struct dentry *ntfs_lookup(struct inode *dir, struct dentry *dentry,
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
 
@@ -204,6 +305,9 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 		/* Remove general file/dir. */
 		err = ntfs_unlink_inode(dir, dentry);
 		ni_unlock(dir_ni);
+
+		if (!err)
+			ntfs_drop_ads_names(inode, dentry->d_parent);
 	} else {
 		ni_lock(ni);
 		/* Remove ADS. */
@@ -211,8 +315,10 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 				     ni->file.ads.len, false, NULL);
 		ni_unlock(ni);
 
-		if (!err)
+		if (!err) {
 			drop_nlink(inode);
+			ntfs_drop_other_names(inode, dentry);
+		}
 	}
 
 	return err;
@@ -369,6 +475,8 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 		dput(new_dentry);
 		if (err)
 			goto out;
+
+		ntfs_drop_ads_names(new_inode, new_dentry->d_parent);
 	}
 
 	ni_lock_dir(dir_ni);
@@ -396,6 +504,9 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 	ni_unlock(ni);
 	ni_unlock(dir_ni);
 
+	if (!err)
+		ntfs_drop_ads_names(inode, dentry->d_parent);
+
 	if (err && target_de) {
 		/* The target must survive a rename that failed. */
 		ni_lock_dir(new_dir_ni);
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 07a1fb3e320..ab87979d871 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -446,6 +446,9 @@ struct ntfs_inode {
 	size_t ni_flags; // NI_FLAG_XXX
 	struct ntfs_inode *base; /* ADS: points to base inode. Other: this. */
 
+	/* Base: list of its ADS inodes. ADS: entry. Uses i_lock of the base. */
+	struct list_head ads_list;
+
 	struct inode vfs_inode;
 };
 
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 506409d1274..685462176dd 100644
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

