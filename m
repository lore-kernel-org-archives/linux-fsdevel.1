Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252114;
	b=AM1LYojQZCr2vj0pBgfr4DdzhaxcEKk2A4dN86UCQYCoVcjxzHx6r0w1sO7R99uKHPY5
	 fAgUJczrLIDJIRQrh6KEmii0mDMqDapjd38LcBV4+0EWtpNaIjCtDFMCi1gEWTwaQhuyu
	 UpqJSUgtVpjXc/xXaCUXe3V7xZgzvIYlb6E0BPzAoiekDlRMXVGKyJFgf9eQPwZuTrxp5
	 DsbUpAuMshEKLxinhKDc42FUycjgbO2avbckM3sFRaP2R6koSOnA6HlyJvs+rsPovPTEX
	 2o95FxwOFmsSvxKt/xDPZsRNqqVkO7pJ46P0ekG63IrXBMvF7ZfW/deA4kQ8Og3XPqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=GSipKbmbgwLO0m5Y1t8vfGa7RPq5NEqMLmY8DCe2YCg=;
	b=thF2zHRsZ0om1LbR440wO4C6KB468vkxuvAIIxs5u1otffmfgvXJEuD1rvb+PMdnB7/Z
	 Uzx8mXObaUd9EZYLWRIn8w0t/aCmyddMtOCyOuA6ixURz463Nv/ffED73u+jy3jPo5/Wf
	 QtbkOWI74Z/nKZAL2rEGzAknXc3pkvsJnP6XiIDZ0lHH7XjSY+iKaZNGdD8+lGzXnIloO
	 j1wQt2FvRcZfFZkv1mO09jY1/UhGn2vDQ+ABVLcjGRMo3IORlRnchVIXhVXKNhGcaK3IW
	 7oYxiMj+u0i8XFel+77+07WaSHwPUB7Bz6TeGmcyKTVXmRpHGXqt5Y5D8UXr3uSh9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8ulmAHu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2224606A331;
	Mon, 14 Dec 2026 12:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8ulmAHu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C781F00936;
	Mon, 14 Dec 2026 12:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797252114;
	bh=GSipKbmbgwLO0m5Y1t8vfGa7RPq5NEqMLmY8DCe2YCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m8ulmAHudc7UQivsmDIlm3az5Yy9HYCVQ0264SWEJmqo+QV4ej17FcyD4R7Ylfeic
	 XDTmckK29Wp/WU+fkyshimat2g7RQlsbH54IapCAuLxDgYYWVM+C+LItOIaPfsDhxT
	 JEJifmc9jssDoIsD2/VD+e6+g2zJOPtiTygoPHvCq+svD8Y9q8j2bXMUketbXdR1pR
	 DCFOb+4JAlv3Lv0I7EIwcViSz5Kgg2+TMxYV0JnP+cfQh/TAlq9Tqvj3KTGnx5/5HC
	 EbtxeFSilM1DFhjprFbKhTy5Ca9Uk4Yaibq72xRrvIChOlKh0z5YSF/vj8TNAjEqbx
	 2eUlr8gdsS+Aw==
From: Christian Brauner <brauner@kernel.org>
To: NeilBrown <neil@brown.name>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Kent <raven@themaw.net>,
	Jake Edge <jake@lwn.net>
Subject: Re: [PATCH v7 0/5] Fix easy bits of the negative dentry problem
Date: Mon, 14 Dec 2026 13:41:46 +0100
Message-ID: <20261214-einspannen-zugetan-fotowettbewerb-58e5ca3e7531@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261125000836.3984402-1-neilb@ownmail.net>
References: <20261125000836.3984402-1-neilb@ownmail.net>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=23691; i=brauner@kernel.org; h=from:subject:message-id; bh=A6w8ftZo7eIR5kPu6+rRGjvVSOtDNm+0JTQDcIEn330=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrH+QLcOsQh1QqIKnuYleCUYjs6Yo+pbIues1gR JEwaupnCB+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCax/kCwAKCRCOsFbVPuyx LQ+QEADCrgImLgjQlh/ZJQneNj6WViSy8qi0jsKrZv/9Nz0EgiI9X/c3LDp0KbUQXI1Taaedw1w 36w7NJeL5ULdczb2z8X6ctMQU1ZdvjvCbpO1+H00z6Kabh+35csZh5OOaH+J6YBbi3cHC817F0i ILB5/9FvkJXDs5CVwPlcwhXGfpMKgunruZKBx1Xehc6iTF/bIRUDDy5hDL3D8WQB3TrbomG7fhi l/hVqXZoCLJQ7tIZV8lrWSPfAyEU5IX+eTzSm1vvnSLoFtj7+yVN1G1BELqOC7lAzg6zbYp1/C9 yWPIt+CpQIHp1Bsn4nqhQX/LUFtOdsW7HOBSPanvQVwse17y3K+QteesXqovnPVWsi6nEkJkeAv PWx/575sRxnXJQO4e1jXRIhlovazNfEECdXDL5NHbU58b+QNC13FU0omm6vXqm5Py7ooCv6dcGd X8BFjiL1DacEMevCrXIApQbGtFI5Cs7ORWz1v0ObojzQNniCuUDulaGXSH4Xt8j+76A+/yGd7Qi QaxFtsH8u7pqsSZ3reRMzy3le60idnr04NVrXwC2W9TKOyRDdr03lFK/p2l4/1nfKF1Q0HGxh3j Ir1f+GD3e/i9kxxaz8cvlF/YVmlNierd676+f7KcgHdLOUx81QYEE40V/ia7y0xcfy1snKiBVWz 84JDWBhV3
 9unSJA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Wed, Nov 25, 2026 at 11:03:37AM +1100, NeilBrown wrote:
> This series addresses two reported symptoms.
>  1/ refcounts on parents can potentially overflow if there are billions
>     of (negative) children.  This was the easiest easy bit.  The first
>     patch is all that is needed.
> 
>  2/ Walking the ->d_children list can take arbitrarily long and can
>     trigger soft lockups.  I haven't addresses the "arbitrarily long"
>     part, but the "soft lockups" is relatively easy.

As with everything in the VFS there's older discussion where people had
different opinions on what type of fix is acceptable for some of the
bugs that are fixed here.

There were objections years ago to exposing every filesystem to cursors
when Stephen proposed it (cf. [1]). I'm fine with the cursor. All the
palces that walk ->d_children aren't affected. I find your design fine.

I have a few changes that I'm going to fold. They don't fix anything.
They make the new rules easier to see and document them imho. They're
below, one diff per patch.

1/5:

The rule that a parent holds one reference for as long as ->d_children
isn't empty is open-coded in every place that changes the list. And
__d_move() needs the dget_dlock() and dput_dlock() calls around the
list changes on top of that.

So I added d_add_child() and d_del_child() which handle the reference
in one place. __d_move() just calls them. Jan, that also gets rid of
the comment you had the nit about.

I dropped dput_dlock() as well. It WARN()s but then doesn't drop the
count. So a parent that triggers it keeps a count of 1 without any
children and we leak it. Before the series the count dropped to zero
and we WARN()ed. The helpers do that again.

And d_count() of a directory means something else now so I added an
entry to porting.rst.

diff --git a/Documentation/filesystems/porting.rst b/Documentation/filesystems/porting.rst
index e96ea911d3d9..b4d83dbfb913 100644
--- a/Documentation/filesystems/porting.rst
+++ b/Documentation/filesystems/porting.rst
@@ -1432,3 +1432,13 @@ ERR_PTR() then, e.g., when overlayfs can't look up the data of a metacopy file
 in a data-only layer. Use d_real_data_inode(), which returns the inode hosting
 the data or an ERR_PTR(), and handle the error. Use d_real_metadata_inode() for
 the inode hosting the metadata and handle its errors as well.
+
+---
+
+**mandatory**
+
+A dentry no longer holds a reference on its parent. Instead a parent holds
+one reference for as long as ->d_children isn't empty. So d_count() of a
+directory no longer grows with the number of its children. Anything that
+compares d_count() of a directory with the number of children it expects
+needs to be adjusted. autofs was the only in-tree user that did.
diff --git a/fs/autofs/expire.c b/fs/autofs/expire.c
index 4eabf61719fc..c08915560bda 100644
--- a/fs/autofs/expire.c
+++ b/fs/autofs/expire.c
@@ -230,7 +230,7 @@ static int autofs_tree_busy(struct vfsmount *mnt,
 			}
 		} else {
 			/* an extra reference is held on "top" */
-			if (dentry_busy(p, (p==top))) {
+			if (dentry_busy(p, p == top)) {
 				top_ino->last_used = jiffies;
 				dput(p);
 				return 1;
diff --git a/fs/dcache.c b/fs/dcache.c
index a8b453f2ae4e..a3d3692a3422 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -685,6 +685,47 @@ static void unlink_secondary_root(struct dentry *dentry)
 	spin_unlock(&dentry->d_sb->s_roots_lock);
 }
 
+/*
+ * A dentry doesn't hold a reference on its parent.  Instead a parent
+ * holds one reference for as long as ->d_children isn't empty.  Cursors
+ * on the list count like any other child.  So a dentry that is on the
+ * list can rely on its parent staying around and the refcount of the
+ * parent doesn't grow with the number of its children.
+ *
+ * All of the helpers below need @parent->d_lock.
+ */
+static inline void d_add_child(struct dentry *parent, struct dentry *child)
+{
+	if (hlist_empty(&parent->d_children))
+		parent->d_lockref.count++;
+	hlist_add_head(&child->d_sib, &parent->d_children);
+}
+
+static inline void d_del_child(struct dentry *parent, struct dentry *child)
+{
+	__hlist_del(&child->d_sib);
+	if (hlist_empty(&parent->d_children))
+		parent->d_lockref.count--;
+}
+
+/**
+ * d_detach_cursor - take a cursor off the list of children of its parent
+ * @cursor: the cursor, may be off the list already
+ *
+ * The cursor may have been the last child so the caller must hold a
+ * reference on the parent in addition to its ->d_lock.
+ */
+void d_detach_cursor(struct dentry *cursor)
+{
+	struct dentry *parent = cursor->d_parent;
+
+	if (hlist_unhashed(&cursor->d_sib))
+		return;
+	d_del_child(parent, cursor);
+	INIT_HLIST_NODE(&cursor->d_sib);
+	WARN_ON(!parent->d_lockref.count);
+}
+
 static inline void dentry_unlist(struct dentry *dentry)
 {
 	struct dentry *next;
@@ -700,9 +741,7 @@ static inline void dentry_unlist(struct dentry *dentry)
 		unlink_secondary_root(dentry); // secondary root goes away
 		return;
 	}
-	__hlist_del(&dentry->d_sib);
-	if (hlist_empty(&dentry->d_parent->d_children))
-		dentry->d_parent->d_lockref.count--;
+	d_del_child(dentry->d_parent, dentry);
 	/*
 	 * Cursors can move around the list of children.  While we'd been
 	 * a normal list member, it didn't matter - ->d_sib.next would've
@@ -820,9 +859,10 @@ static bool lock_for_kill(struct dentry *dentry)
  * return %NULL.
  *
  * Once @dentry is detached from the filesystem objects, we complete
- * detaching it from dentry tree. The parent, if any, gets locked
- * and its refcount is decremented; dentry is carefully removed from
- * the tree (see dentry_unlist() for details) and marked killed
+ * detaching it from dentry tree. The parent, if any, gets locked;
+ * dentry is carefully removed from the tree (see dentry_unlist() for
+ * details), which drops the reference the parent holds for having
+ * children if that was the last one, and marked killed
  * (%DCACHE_DENTRY_KILLED set in ->d_flags).  At that point it's just
  * an inert chunk of memory, accessible only via RCU references
  * and possibly via a shrink list.  If it is not on any shrink lists,
@@ -2137,9 +2177,7 @@ struct dentry *d_alloc(struct dentry * parent, const struct qstr *name)
 	 * to concurrency here
 	 */
 	dentry->d_parent = parent;
-	if (hlist_empty(&parent->d_children))
-		dget_dlock(parent);
-	hlist_add_head(&dentry->d_sib, &parent->d_children);
+	d_add_child(parent, dentry);
 	spin_unlock(&parent->d_lock);
 
 	return dentry;
@@ -2187,9 +2225,7 @@ struct dentry *d_duplicate(struct dentry *dentry)
 	lock_map_acquire_try(&new->dep_map);
 	spin_lock(&parent->d_lock);
 	new->d_parent = parent;
-	if (hlist_empty(&parent->d_children))
-		dget_dlock(parent);
-	hlist_add_head(&new->d_sib, &parent->d_children);
+	d_add_child(parent, new);
 	if (parent->d_flags & DCACHE_DISCONNECTED)
 		new->d_flags |= DCACHE_DISCONNECTED;
 	spin_unlock(&parent->d_lock);
@@ -2990,9 +3026,7 @@ struct dentry *__d_alloc_parallel(struct dentry *parent,
 	new->d_flags |= DCACHE_PAR_LOOKUP;
 	spin_lock(&parent->d_lock);
 	new->d_parent = parent;
-	if (hlist_empty(&parent->d_children))
-		dget_dlock(parent);
-	hlist_add_head(&new->d_sib, &parent->d_children);
+	d_add_child(parent, new);
 	if (parent->d_flags & DCACHE_DISCONNECTED)
 		new->d_flags |= DCACHE_DISCONNECTED;
 	spin_unlock(&parent->d_lock);
@@ -3384,18 +3418,6 @@ static void __d_move(struct dentry *dentry, struct dentry *target,
 
 	/* ... and switch them in the tree */
 	dentry->d_parent = target->d_parent;
-
-	/*
-	 * Ensure ref count on parents reflect d_children being non-empty,
-	 * which they almost certainly are.  If either end up being empty,
-	 * this is handled below after the moves.
-	 */
-	if (hlist_empty(&old_parent->d_children))
-		dget_dlock(old_parent);
-	if (dentry->d_parent != old_parent &&
-	    hlist_empty(&dentry->d_parent->d_children))
-		dget_dlock(dentry->d_parent);
-
 	if (!exchange) {
 		copy_name(dentry, target);
 		target->d_hash.pprev = NULL;
@@ -3403,25 +3425,16 @@ static void __d_move(struct dentry *dentry, struct dentry *target,
 		target->d_parent = old_parent;
 		swap_names(dentry, target);
 		if (!hlist_unhashed(&target->d_sib))
-			__hlist_del(&target->d_sib);
-		hlist_add_head(&target->d_sib, &target->d_parent->d_children);
+			d_del_child(dentry->d_parent, target);
+		d_add_child(old_parent, target);
 		__d_rehash(target);
 		fsnotify_update_flags(target);
 	}
-	if (!hlist_unhashed(&dentry->d_sib))
-		__hlist_del(&dentry->d_sib);
-	hlist_add_head(&dentry->d_sib, &dentry->d_parent->d_children);
-
-	/*
-	 * Adjust parent refcounts if either d_children ended up empty.
-	 * This should only ever be old_parent.
-	 */
-	if (hlist_empty(&old_parent->d_children))
-		dput_dlock(old_parent);
-	if (dentry->d_parent != old_parent &&
-	    hlist_empty(&dentry->d_parent->d_children))
-		dput_dlock(dentry->d_parent);
-
+	if (dentry != old_parent) /* wasn't IS_ROOT */
+		d_del_child(old_parent, dentry);
+	d_add_child(dentry->d_parent, dentry);
+	/* Whoever moves the last child out of a directory has it pinned. */
+	WARN_ON(!old_parent->d_lockref.count);
 	__d_rehash(dentry);
 	fsnotify_update_flags(dentry);
 	fscrypt_handle_d_move(dentry);
diff --git a/fs/internal.h b/fs/internal.h
index 22e018429759..d813863da812 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -235,15 +235,7 @@ extern struct dentry *__d_lookup(const struct dentry *, const struct qstr *);
 extern struct dentry *__d_lookup_rcu(const struct dentry *parent,
 				const struct qstr *name, unsigned *seq);
 
-static inline void d_detach_cursor(struct dentry *cursor)
-{
-	if (hlist_unhashed(&cursor->d_sib))
-		return;
-	hlist_del_init(&cursor->d_sib);
-	if (hlist_empty(&cursor->d_parent->d_children))
-		/* That was the last child, must drop implied reference */
-		dput_dlock(cursor->d_parent);
-}
+void d_detach_cursor(struct dentry *cursor);
 
 /*
  * pipe.c
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index 6534221f8786..4c8cfba9c203 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -346,21 +346,6 @@ static inline struct dentry *dget_dlock(struct dentry *dentry)
 	return dentry;
 }
 
-/**
- * dput_dlock - put a reference to a dentry while locked
- * @dentry: dentry to get a reference to
- *
- * Given a live dentry, decrement the reference count and return the dentry.
- * Caller must hold @dentry->d_lock.  The dentry must still have
- * a reference after the decrement.  This can be used when two
- * references are held and one must be dropped.
- */
-static inline struct dentry *dput_dlock(struct dentry *dentry)
-{
-	if (!WARN_ON(dentry->d_lockref.count <= 1))
-		dentry->d_lockref.count--;
-	return dentry;
-}
 
 /**
  * dget - get a reference to a dentry

3/5:

The commit message says that no locks are held when we call
fsnotify_set_children_dentry_flags(). But most callers hold the
mark_mutex of their group.

The dput() is still fine because the caller has the dentry pinned so we
never put the last reference. If we did for an unlinked directory we'd
end up in fsnotify_destroy_marks() which takes that mutex. So I added a
comment.

Jan suggested an assert for this back in v1. So I also added a
might_sleep().

diff --git a/fs/notify/fsnotify.c b/fs/notify/fsnotify.c
index 33c5d10f78ba..7fa5405fd309 100644
--- a/fs/notify/fsnotify.c
+++ b/fs/notify/fsnotify.c
@@ -76,7 +76,13 @@ void fsnotify_set_children_dentry_flags(struct inode *inode)
 	if (!S_ISDIR(inode->i_mode))
 		return;
 
-	/* Find the dentry for inode - there can only be one */
+	/*
+	 * Find the dentry for inode - there can only be one.  The caller
+	 * has it pinned, usually through a path or a file, so the dput()
+	 * below is never the last one.  It must not be: most callers hold
+	 * the mark_mutex of their group and killing the dentry of an
+	 * unlinked directory takes it in fsnotify_destroy_marks().
+	 */
 	alias = d_find_alias(inode);
 	if (!alias)
 		return;
diff --git a/fs/notify/mark.c b/fs/notify/mark.c
index 1658fbef61df..95f037525c61 100644
--- a/fs/notify/mark.c
+++ b/fs/notify/mark.c
@@ -335,6 +335,8 @@ void fsnotify_conn_set_children_dentry_flags(
 {
 	bool update_children;
 
+	might_sleep();
+
 	if (!conn || conn->type != FSNOTIFY_OBJ_TYPE_INODE)
 		return;
 

4/5:

d_for_each_positive_child_continue() has no users. And holding i_rwsem
isn't enough to keep the child in the directory. __d_unalias() only
takes it shared when it moves a directory out of its old parent. So I
dropped it. We can add it back with its first user.

The kernel-doc of d_for_each_positive_child() now says what the caller
has to do. It must hold a reference to the parent. The loop runs with
->d_lock of the parent held. And a child that is renamed during the
walk may be missed. That includes a rename within the directory as
__d_move() moves the dentry to the front of the list. That's fine for
fsnotify as __d_move() calls fsnotify_update_flags().

__d_init() sets the name now so d_init_cursor() doesn't have to copy
what __d_alloc() does.

And cursors may show up in ->d_children of any directory now so that
gets an entry in porting.rst as well.

Al had objections to exposing every filesystem to cursors when Stephen
proposed one for this walk in 2022 (cf. [1]). I'm fine with the cursor.
I audited all 8 places that walk ->d_children and nobody is affected:

- d_walk(), scan_positives() and nfs_clear_verifier_directory() check
  for DCACHE_DENTRY_CURSOR first and skip it.
- find_next_child() only looks at dentries that are simple_positive().
- simple_empty() and autofs' positive_after() take ->d_lock of the
  child and then check simple_positive(). They hold ->d_lock of the
  parent so the cursor can't go away.
- coda_flag_children() and ceph's drop_negative_children() only look
  at ->d_inode.

So nobody takes a reference to a cursor or keeps a pointer to it after
dropping ->d_lock of the parent. And dentry_unlist() already makes sure
that a killed dentry doesn't leave ->d_sib.next pointing to a cursor
for d_walk() to find.

[1]: https://lore.kernel.org/Y0ikfeqm0ASZTR0g@ZenIV

diff --git a/Documentation/filesystems/porting.rst b/Documentation/filesystems/porting.rst
index b4d83dbfb913..29c330dcf7cb 100644
--- a/Documentation/filesystems/porting.rst
+++ b/Documentation/filesystems/porting.rst
@@ -1442,3 +1442,14 @@ one reference for as long as ->d_children isn't empty. So d_count() of a
 directory no longer grows with the number of its children. Anything that
 compares d_count() of a directory with the number of children it expects
 needs to be adjusted. autofs was the only in-tree user that did.
+
+---
+
+**mandatory**
+
+A DCACHE_DENTRY_CURSOR dentry may show up in ->d_children of any directory
+now and not just in directories of filesystems that use dcache_dir_open().
+d_for_each_positive_child() places one when it drops ->d_lock of the parent
+to reschedule. Cursors are negative and unhashed. Anyone iterating through
+the list of children must skip them and must not grab a reference to them.
+Use d_for_each_positive_child() if you can.
diff --git a/fs/dcache.c b/fs/dcache.c
index a3d3692a3422..ac5d03d5f331 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1990,8 +1990,25 @@ void d_invalidate(struct dentry *dentry)
 }
 EXPORT_SYMBOL(d_invalidate);
 
-static void __d_init(struct dentry *dentry, struct super_block *sb)
+static void __d_init(struct dentry *dentry, struct super_block *sb,
+		     const struct qstr *name, char *dname)
 {
+	/*
+	 * We guarantee that the inline name is always NUL-terminated.
+	 * This way the memcpy() done by the name switching in rename
+	 * will still always have a NUL at the end, even if we might
+	 * be overwriting an internal NUL character
+	 */
+	dentry->d_shortname.string[DNAME_INLINE_LEN-1] = 0;
+
+	dentry->__d_name.len = name->len;
+	dentry->__d_name.hash = name->hash;
+	memcpy(dname, name->name, name->len);
+	dname[name->len] = 0;
+
+	/* Make sure we always see the terminating NUL character */
+	smp_store_release(&dentry->__d_name.name, dname); /* ^^^ */
+
 	dentry->d_flags = 0;
 	lockref_init(&dentry->d_lockref);
 	seqcount_spinlock_init(&dentry->d_seq, &dentry->d_lock);
@@ -2031,14 +2048,6 @@ static struct dentry *__d_alloc(struct super_block *sb, const struct qstr *name)
 	if (!dentry)
 		return NULL;
 
-	/*
-	 * We guarantee that the inline name is always NUL-terminated.
-	 * This way the memcpy() done by the name switching in rename
-	 * will still always have a NUL at the end, even if we might
-	 * be overwriting an internal NUL character
-	 */
-	dentry->d_shortname.string[DNAME_INLINE_LEN-1] = 0;
-
 	/* Racy __d_lookup_rcu() walk may read past the NUL; harmless */
 	kmsan_unpoison_memory(dentry->d_shortname.string, DNAME_INLINE_LEN);
 
@@ -2060,15 +2069,7 @@ static struct dentry *__d_alloc(struct super_block *sb, const struct qstr *name)
 		dname = dentry->d_shortname.string;
 	}
 
-	dentry->__d_name.len = name->len;
-	dentry->__d_name.hash = name->hash;
-	memcpy(dname, name->name, name->len);
-	dname[name->len] = 0;
-
-	/* Make sure we always see the terminating NUL character */
-	smp_store_release(&dentry->__d_name.name, dname); /* ^^^ */
-
-	__d_init(dentry, sb);
+	__d_init(dentry, sb, name, dname);
 
 	if (dentry->d_op && dentry->d_op->d_init) {
 		err = dentry->d_op->d_init(dentry);
@@ -2087,41 +2088,21 @@ static struct dentry *__d_alloc(struct super_block *sb, const struct qstr *name)
 
 /**
  * d_init_cursor - initialise an on-stack dentry cursor
- * @dentry: the dentry to be initialised
+ * @cursor: the dentry to be initialised
  * @parent: dentry of parent where cursor will be used.
  *
- * A DCACHE_DENTRY_CURSOR is initalised for use in marking
+ * A DCACHE_DENTRY_CURSOR is initialised for use in marking
  * a place in the d_children/d_sib list.  While sb-related
  * fields are filled in, they should never be used.
- * The filesystems d_init is not called and a final d_put()
- * should not be called, else d_release would be called.
+ * The filesystem's ->d_init() is not called so the cursor must
+ * never see a final dput() which would call ->d_release().
  */
-static void d_init_cursor(struct dentry *dentry, struct dentry *parent)
+static void d_init_cursor(struct dentry *cursor, struct dentry *parent)
 {
-	const struct qstr *name = &slash_name;
-	char *dname;
-
-	/*
-	 * We guarantee that the inline name is always NUL-terminated.
-	 * This way the memcpy() done by the name switching in rename
-	 * will still always have a NUL at the end, even if we might
-	 * be overwriting an internal NUL character
-	 */
-	dentry->d_shortname.string[DNAME_INLINE_LEN-1] = 0;
-	name = &slash_name;
-	dname = dentry->d_shortname.string;
-
-	dentry->__d_name.len = name->len;
-	dentry->__d_name.hash = name->hash;
-	memcpy(dname, name->name, name->len);
-	dname[name->len] = 0;
-
-	/* Make sure we always see the terminating NUL character */
-	smp_store_release(&dentry->__d_name.name, dname); /* ^^^ */
-
-	__d_init(dentry, parent->d_sb);
-	dentry->d_parent = parent;
-	dentry->d_flags |= DCACHE_DENTRY_CURSOR | DCACHE_NORCU;
+	__d_init(cursor, parent->d_sb, &slash_name,
+		 cursor->d_shortname.string);
+	cursor->d_parent = parent;
+	cursor->d_flags |= DCACHE_DENTRY_CURSOR | DCACHE_NORCU;
 }
 
 /**
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index 4c8cfba9c203..03566ecc440a 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -729,13 +729,10 @@ static inline struct dentry *d_next_positive(struct dentry *child)
 	return child;
 }
 
-static inline struct dentry *d_first_positive(const struct dentry *parent,
-					      struct dentry *child)
+static inline struct dentry *d_first_positive(const struct dentry *parent)
 {
-	if (!child)
-		child = d_first_child(parent);
-	else
-		child = d_next_sibling(child);
+	struct dentry *child = d_first_child(parent);
+
 	if (child && !d_is_positive(child))
 		child = d_next_positive(child);
 	return child;
@@ -747,39 +744,28 @@ static inline struct dentry *d_first_positive(const struct dentry *parent,
  * @parent: dentry of parent
  *
  * Iteratively set @child to each positive child of @parent.
- * @parent->d_lock should NOT be held.
+ *
+ * The caller must hold a reference on @parent, must not hold
+ * @parent->d_lock and must be allowed to sleep.  The body runs with
+ * @parent->d_lock held so it must not sleep.  The lock may be dropped
+ * between two iterations to reschedule so the body must not hold any
+ * other lock across iterations.
+ *
  * @child may no longer be positive when the caller examines it
  * so care is still needed which could involve locking the child
  * or using d_inode_rcu() to access the inode.
  *
+ * A child that is created, turns positive or is renamed while the walk
+ * is in progress may be missed.  That includes a rename within @parent
+ * as it moves the dentry to the front of the list.
+ *
  * DCACHE_DENTRY_CURSOR dentries will never be returned, only true children
  * which have at some point in the past been positive.
  */
 #define d_for_each_positive_child(child, parent)			\
 	if (({might_sleep();0;})) ; else				\
-		scoped_guard(spinlock, &parent->d_lock)			\
-			for (child = d_first_positive(parent, NULL);	\
-			     child;					\
-			     child = d_next_positive(child))
-
-/**
- * d_for_each_positive_child_continue - iterate over remaining positive children
- * @child: iterator dentry and starting point.
- * @parent: dentry of parent
- *
- * If @child is %NULL this behaves identically to d_for_each_positive_child().
- * Otherwise @child must be an existing child of %parent and subsequent children
- * in the d_children list of @parent are returned.
- *
- * Safely using this requires that something prevents @child from being
- * renamed to a different directory before we get the lock.  Holding
- * i_rwsem on the @parent is sufficient.
- *
- */
-#define d_for_each_positive_child_continue(child, parent)		\
-	if (({might_sleep();0;})) ; else				\
-		scoped_guard(spinlock, &parent->d_lock)			\
-			for (child = d_first_positive(parent, child);	\
+		scoped_guard(spinlock, &(parent)->d_lock)		\
+			for (child = d_first_positive(parent);		\
 			     child;					\
 			     child = d_next_positive(child))
 

5/5:

The comment in fsnotify_update_flags() still assumes that the walk
finds every child. I updated it.

diff --git a/include/linux/fsnotify_backend.h b/include/linux/fsnotify_backend.h
index 052d8674ad89..689134210c1c 100644
--- a/include/linux/fsnotify_backend.h
+++ b/include/linux/fsnotify_backend.h
@@ -718,7 +718,9 @@ static inline void fsnotify_update_flags(struct dentry *dentry)
 	 * by d_lock. If inotify_inode_watched changes after we have taken
 	 * d_lock, the following fsnotify_set_children_dentry_flags call will
 	 * find our entry, so it will spin until we complete here, and update
-	 * us with the new state.
+	 * us with the new state. That call may drop d_lock of the parent
+	 * and miss a dentry that is instantiated or moved in the meantime.
+	 * Such a dentry comes through here after the state has changed.
 	 */
 	if (fsnotify_inode_watches_children(dentry->d_parent->d_inode))
 		dentry->d_flags |= DCACHE_FSNOTIFY_PARENT_WATCHED;
