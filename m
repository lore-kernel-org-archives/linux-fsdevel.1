Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892220;
	b=C91WOFZ+imRCEEBYHjR7En3mLXLi/9emMGvzzAK68SiHN/wTXj6xSfF68xuQEPDzazbo
	 KxOH3U5Gw2qMGmtaZZlXq40nBp77yjcuh40MEPWqT3hSJB7Sf+QZi4uIy4egGImso3pnv
	 XyRRHKshYHrg/QP7K2tyFSZUGpPhwB7IBYVMgyTvQYAf3UY9NLHaDFmuWsuaPu6QZ0M0U
	 W18vWlmuvvTPlUExscV77NYeKBUGizTCAqMyNI+QAO0+Ugi7hU1rbuSyydrOF377XsMAb
	 WMd+s+BWFoCNxIH6/wdOUjCbLz+1XVaqJ/ezOrCqJSv8WywZGE/caxQWOKVqTvvPPKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892220;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=npN8Q4VSWJY3K7833WkfxTRisk5Xr9LZG6VokucwWJI=;
	b=kkb49B3fu4PNrcS//1xViSQHoSQBEwVohN+wlHEkGqklDU5xNhYSNRONUko6LAvILgPQ
	 JVWiImDzd7sBsszW7In3KSZRkJSV10MBbqVUUyJaxv0tX9P17d/2yyr0bjA6XdEgsihVS
	 03KmqC6cZ3mzq2/B4jMdxMRyVHRkiWSw1pzSxt29uJCP7PwoW58r1ZoJ9aN0WSoFlQmvn
	 QOTfuObcAEbWs33W0UWY192is32BWfEJFzKEOgJ6DosEW7KzpH/8MST6n4NTQNI1Y1wEp
	 0LTP92kAObmVqgjaqucId5lwJiUQSxE4Va2ME1WjlJbUSKdEwl+Oxe5YCxbNXwk0wlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKcmnPMO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF218606A330
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKcmnPMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E878F1F000DB;
	Mon, 21 Dec 2026 22:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892220;
	bh=npN8Q4VSWJY3K7833WkfxTRisk5Xr9LZG6VokucwWJI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TKcmnPMOMe8jfnMyKbRH0JX/Abo0+oAtFnzsOyhPDMkW4jNJXHXfHQJPfxGlWqQ0E
	 NM2eVluSC7UMde1JTksj4RJA9DtGthiitItd5RK4jtZ5GUcDPqy6CecEJLRZjmFYpg
	 FjoVIwQ4kUV0jURRdWh5U8odJlVlzyjnx5qUTDKe51HCq0+L89HvIBkgIjUFeIH0rJ
	 M5sbI8irGu8a9X3XTme3glFI+8W0pXO+Lakdf8IJ0NTDwSyBebmNwYTTvnG+tXYdOB
	 /YjKrutTzylA+Bz+n1YafqCEbOY2x0a5vPeXknIPoE7Hhtu0iA0DPMBfr6VRktNjPu
	 H89cZsW7x9JcQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:47 +0100
Subject: [PATCH RFC 28/30] dcache: switch to an atomic reference count
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-work-dentry-atomic-v1-28-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=36757; i=brauner@kernel.org;
 h=from:subject:message-id; bh=fBqOK5oUfOlIoSaeApNSkOuTVuS9GC674i6+S8gTlmg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagX15trmN2kFJhZ8bsQK4reM07OXcsVIc8KX
 jsKoJYyh5mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoFwAKCRCOsFbVPuyx
 LQhSD/48Ode/rv/HtTIoyuqeKfxIdefUlll5lDH1TYuipZId40n5RURCgjli0AqjtIg6+wKPEV5
 dGgSafYsKGkZUzGiS/seQyXl4n2BtAwM7dLuTgcpAyzZayQxa+zF55GEmnAJbDLF5rRm0cl92yF
 3HZ97iVGefq0QdM9QdRS75cY9f5PKY986+Y+Hf2rviz55dsmJiwFKXyhBUVCpYh+9LyN/T2c3sq
 sa6YbQbPvR/J4GeN5gKIO/8L65aQdr2lUd6yb5MrvbpCIogvi8W3a8jAzgiQYL74qQcBhGAFBDu
 XVwmZdyShF7gmqdi1xEn5ItD51T2PhrJFuDGRjaJ7EdsiJN/YoQ+MBZjeWE9tUqp1F3qkt8XyJH
 Csjhy+Oummko5OdtQJeX7WA1Q0WXIzb5qvJ3AUyxQGwyinpUMviO2TWcyKfT8Ls21o0dXHrW+sE
 P4br0kh7gw+2Yn1xgXZNBmWagXe6p3/OOeDEsNc8E3SeGjnJzZaBpuL/GxKDyAUqiaoJr0iiQ8m
 Pwo2tFHAAMUwu+NzXwOoUUmZEgoJPPx4mdUsxlyByc2nrVBbKSvT2rN+hSfSBUk2DBCoT0yRmXm
 7MietElkGKcvJwcOpgPK2fvmZoyCp2/Og6QLXMJlB+s2XKIvoxB/DyDCgWn2Mj7PaD+sST4cbBN
 UdU7Gcg+PFVduzQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The reference count of a dentry is an int that shares a 64-bit word with
->d_lock. That has two problems.

The first one is that it overflows. Every open file holds a reference
to its dentry and so do mounts and a few other things. With 2^32 of
them the count is back where it started while all of the references are
still held.

The second one is how references are taken and dropped. Both are a
cmpxchg loop on the whole word that only works while ->d_lock isn't
held. As soon as someone takes ->d_lock for whatever reason everyone who
wants a reference or wants to drop one takes ->d_lock as well, and under
load they keep doing that.

A dentry now has a spinlock and an atomic_long_t next to it.

- dget() is an atomic increment and so is dget_not_dead(). It adds to
  the count unconditionally and looks at the result like rcuref and
  file_ref do.
- dput() is an atomic decrement. If the count is zero afterwards we do
  what we did before.
- A count that isn't a plain number of references is negative so the
  fastpath only looks at the sign. There are two such states. A dentry
  that has been killed is dead and a count can be frozen.

What made this hard is that everything in the dcache relied on ->d_lock
keeping the count still. That isn't true anymore. A reference can be
taken and dropped while someone else holds ->d_lock. What ->d_lock still
guarantees is that a dentry doesn't die while it is held. So a caller
that finds a dentry with ->d_lock held and sees that it isn't dead can
still take a reference with dget_dlock().

The places that need more than that freeze the count. d_count_freeze()
sets a bit in the count with ->d_lock held. While it is set nobody gets
a reference without ->d_lock, and a task that drops one sees the bit in
what the decrement returns and takes ->d_lock before it looks at the
dentry again. A task that already holds a reference can still clone it.
IOW, a task that has frozen the count and sees that it holds the only
reference knows that it stays that way until it unfreezes the count.

dget_not_dead() adds to the count before it knows whether it may. A
cmpxchg loop that only adds to a count that is neither dead nor frozen
fails when many tasks take a reference to the same dentry and they all
have to retry. The increment is one instruction that can't fail. That
leaves the two states in which the count has been added to although it
shouldn't have been:

- The dentry is dead. The increment is ignored. Everything around
  D_COUNT_DEAD counts as dead and the slowpath puts the count back
  there. Dentries are freed by RCU so writing to a dead one is safe. No
  one takes a reference to a dentry that isn't freed by RCU without
  holding one already, with one exception.

- The count is frozen. The increment stays in the count but it isn't a
  reference yet. The slowpath takes ->d_lock which makes it wait for the
  task that has frozen the count. If that task unfreezes the count the
  increment is a reference from then on. If it marks the dentry dead the
  increment is gone with everything else. This means a task that has
  frozen the count and found that it holds the only reference still
  knows that nobody else gets one before it is done. What it can't rely
  on is that the count doesn't change while it is frozen.

On 32-bit the count has 32 bits. A reference needs more memory than
2^30 of them could get there. The lock and the count don't need to be
aligned to 8 bytes anymore so the inline name gets 4 bytes back with
CONFIG_SMP.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/filesystems/path-lookup.rst |  26 +--
 Documentation/filesystems/porting.rst     |  24 +++
 fs/dcache.c                               | 170 +++++++++++++++-----
 include/linux/dcache.h                    | 254 +++++++++++++++++++++++++-----
 4 files changed, 382 insertions(+), 92 deletions(-)

diff --git a/Documentation/filesystems/path-lookup.rst b/Documentation/filesystems/path-lookup.rst
index 6957c70f18db..1a1ebf4d2d8a 100644
--- a/Documentation/filesystems/path-lookup.rst
+++ b/Documentation/filesystems/path-lookup.rst
@@ -161,13 +161,13 @@ as in `Meet the Lockers`_.
 
 The locking mechanisms used by REF-walk include:
 
-dentry->d_lockref
-~~~~~~~~~~~~~~~~~
+the reference count of a dentry
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
-This uses the lockref primitive to provide both a spinlock and a
-reference count.  The special-sauce of this primitive is that the
-conceptual sequence "lock; inc_ref; unlock;" can often be performed
-with a single atomic memory operation.
+A dentry has an atomic reference count next to its spinlock.  Taking and
+dropping a reference is usually a single atomic memory operation that
+doesn't involve the spinlock.  ``d_count()`` returns the number of
+references.
 
 Holding a reference on a dentry ensures that the dentry won't suddenly
 be freed and used for something else, so the values in various fields
@@ -186,7 +186,7 @@ setting ``d_inode`` to ``NULL``, or by removing it from the hash table
 If the dentry is still in use the second option is used as it is
 perfectly legal to keep using an open file after it has been deleted
 and having the dentry around helps.  If the dentry is not otherwise in
-use (i.e. if the refcount in ``d_lockref`` is one), only then will
+use (i.e. if its reference count is one), only then will
 ``d_inode`` be set to ``NULL``.  Doing it this way is more efficient for a
 very common case.
 
@@ -196,7 +196,7 @@ value will never be changed.
 dentry->d_lock
 ~~~~~~~~~~~~~~
 
-``d_lock`` is a synonym for the spinlock that is part of ``d_lockref`` above.
+``d_lock`` is the spinlock of the dentry.
 For our purposes, holding this lock protects against the dentry being
 renamed or unlinked.  In particular, its parent (``d_parent``), and its
 name (``d_name``) cannot be changed, and it cannot be removed from the
@@ -392,8 +392,8 @@ embedded in a ``struct mount``) and a ``struct dentry``.  Together these
 record the current status of the walk.  They start out referring to the
 starting point (the current working directory, the root directory, or some other
 directory identified by a file descriptor), and are updated on each
-step.  A reference through ``d_lockref`` and ``mnt_count`` is always
-held.
+step.  A reference through the reference count of the dentry and
+``mnt_count`` is always held.
 
 ``struct qstr last``
 ~~~~~~~~~~~~~~~~~~~~
@@ -859,10 +859,10 @@ Taking a reference on those pointers is not quite as simple as just
 incrementing a counter.  That works to take a second reference if you
 already have one (often indirectly through another object), but it
 isn't sufficient if you don't actually have a counted reference at
-all.  For ``dentry->d_lockref``, it is safe to increment the reference
+all.  For a dentry, it is safe to increment the reference
 counter to get a reference unless it has been explicitly marked as
-"dead" which involves setting the counter to ``-128``.
-``lockref_get_not_dead()`` achieves this.
+"dead" which involves setting the counter to a special value.
+``dget_not_dead()`` achieves this.
 
 For ``mnt->mnt_count`` it is safe to take a reference as long as
 ``mount_lock`` is then used to validate the reference.  If that
diff --git a/Documentation/filesystems/porting.rst b/Documentation/filesystems/porting.rst
index 634ca9fdaaa5..fe9436209338 100644
--- a/Documentation/filesystems/porting.rst
+++ b/Documentation/filesystems/porting.rst
@@ -1564,3 +1564,27 @@ mark the filesystem clean in that state.
 ->d_time is gone.  A filesystem that kept something for ->d_revalidate() in
 it, a timestamp or a verifier, keeps it in ->d_fsdata or in what ->d_fsdata
 points to.
+
+---
+
+**mandatory**
+
+->d_lockref is gone.  A dentry has a spinlock, ->d_lock as before, and an
+atomic reference count that must not be accessed directly.  Use d_count()
+to read it, dget_not_dead() where lockref_get_not_dead() was used on
+->d_lockref and d_dead() where lockref_is_dead() was used.
+
+->d_lock doesn't keep the reference count stable anymore.  References are
+taken and dropped without it even if someone else holds it.  A dentry still
+can't die while ->d_lock is held, so dget_dlock() is as valid as it was.
+But a check like "d_count(dentry) == 1" with ->d_lock held only tells you
+what the count was at that moment.  If you then do something that relies on
+no one else having gotten a reference in the meantime, such as unhashing
+the dentry so that a lookup can't find it, take ->d_lock with
+d_lock_frozen() instead of spin_lock().  It returns the count and no one
+else gets a reference until you call d_unlock_frozen(), which drops
+->d_lock as well.  afs_unlink() is an example.  The same goes if you
+changed something first that everyone who gets a reference afterwards has
+to see, like __cifs_unlink() does.
+
+d_count() returns an unsigned long.
diff --git a/fs/dcache.c b/fs/dcache.c
index 2b8242a3bf65..1a7cfb083781 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -54,7 +54,6 @@
  *   - d_flags
  *   - d_name
  *   - d_lru
- *   - d_count
  *   - d_unhashed()
  *   - d_parent and d_chilren
  *   - childrens' d_sib and d_parent
@@ -446,12 +445,16 @@ static inline void __d_clear_type_and_inode(struct dentry *dentry)
 }
 
 /*
- * An idle dentry has no references and isn't dead. It sits on the LRU or is
- * about to be put there or to be killed.
+ * An idle dentry has no references and isn't dead. A count that is frozen
+ * at zero is idle as well.
+ *
+ * Note that ->d_lock doesn't keep an idle dentry idle because path lookup
+ * takes a reference without it. Use d_count_freeze_if_zero() to ensure that
+ * the dentry stays idle.
  */
 static inline bool d_idle(const struct dentry *dentry)
 {
-	return !dentry->d_lockref.count;
+	return !(atomic_long_read(&dentry->__d_count) & ~D_COUNT_FROZEN);
 }
 
 /*
@@ -460,12 +463,80 @@ static inline bool d_idle(const struct dentry *dentry)
  * one can get a reference to the dentry without ->d_lock until
  * d_count_unfreeze() is called or the dentry is marked dead. If it returns
  * false the dentry is in use or dead and the count isn't frozen.
+ *
+ * We can't use d_count_freeze() because the dentry may already be dead.
+ * Freezing a dead count doesn't change it and there's nothing to unfreeze.
  */
 static inline __must_check bool d_count_freeze_if_zero(struct dentry *dentry)
+{
+	long count;
+
+	lockdep_assert_held(&dentry->d_lock);
+	count = atomic_long_fetch_or(D_COUNT_FROZEN, &dentry->__d_count);
+	if (likely(!count))
+		return true;
+	if (count > 0)
+		d_count_unfreeze(dentry);
+	return false;
+}
+
+/*
+ * Mark an idle dentry dead. The count must be frozen at zero, see
+ * d_count_freeze_if_zero(). A concurrent dget_not_dead() that waits for
+ * ->d_lock will find the dentry dead.
+ */
+static inline void d_mark_dead(struct dentry *dentry)
 {
 	lockdep_assert_held(&dentry->d_lock);
-	return d_idle(dentry);
+	atomic_long_set(&dentry->__d_count, D_COUNT_DEAD);
+}
+
+/**
+ * dget_not_dead_slowpath - slowpath of dget_not_dead()
+ * @dentry: dentry whose count was frozen or dead when it was incremented
+ *
+ * If the count is frozen the holder of ->d_lock doesn't want new references
+ * to be taken right now. It may be turning @dentry negative or it may be
+ * killing it. If it unfreezes the count our increment becomes a reference.
+ * If it marks @dentry dead our increment is gone. So wait for ->d_lock and
+ * check which one it is.
+ *
+ * If the count is dead someone has killed @dentry. They hold ->d_lock until
+ * @dentry is unhashed. So wait for ->d_lock in that case as well to ensure
+ * that a caller that retries the lookup won't find @dentry again.
+ *
+ * Return: true if a reference was taken, false if @dentry is dead.
+ */
+bool dget_not_dead_slowpath(struct dentry *dentry)
+{
+	long count;
+
+	/* The count was unfrozen in the meantime so we hold a reference. */
+	if (atomic_long_read(&dentry->__d_count) >= 0)
+		return true;
+
+	spin_lock(&dentry->d_lock);
+	count = atomic_long_read(&dentry->__d_count);
+	/* The count is never left frozen when ->d_lock is dropped. */
+	VFS_WARN_ON_ONCE(__d_count_frozen(count));
+	if (__d_count_dead(count)) {
+		/*
+		 * The dentry is dead. Put the count back to D_COUNT_DEAD so
+		 * that concurrent increments can't move it out of the dead
+		 * zone.
+		 */
+		atomic_long_set(&dentry->__d_count, D_COUNT_DEAD);
+	} else if (unlikely(count < 0)) {
+		/*
+		 * An imbalanced dput() made the count negative. Undo our
+		 * increment.
+		 */
+		atomic_long_dec(&dentry->__d_count);
+	}
+	spin_unlock(&dentry->d_lock);
+	return count >= 0;
 }
+EXPORT_SYMBOL(dget_not_dead_slowpath);
 
 #define DENTRY_WARN_ONCE(condition, dentry) \
 	WARN_ONCE((condition), "dentry=%p d_flags=0x%x\n", (dentry), (dentry)->d_flags)
@@ -749,7 +820,7 @@ static inline void d_del_child(struct dentry *parent, struct dentry *child)
 {
 	__hlist_del(&child->d_sib);
 	if (hlist_empty(&parent->d_children))
-		parent->d_lockref.count--;
+		atomic_long_dec(&parent->__d_count);
 }
 
 /**
@@ -902,7 +973,7 @@ static bool lock_for_kill(struct dentry *dentry)
  *
  * If @dentry is idle and remains such after we assemble the full
  * locking environment for eviction (see lock_for_kill() for details)
- * we mark it doomed (see lockref_mark_dead()) and proceed to detaching
+ * we mark it doomed (see d_mark_dead()) and proceed to detaching
  * it from any filesystem objects.  Otherwise we drop ->d_lock and
  * return %NULL.
  *
@@ -928,7 +999,7 @@ static struct dentry *dentry_kill(struct dentry *dentry)
 	/*
 	 * The dentry is now unrecoverably dead to the world.
 	 */
-	lockref_mark_dead(&dentry->d_lockref);
+	d_mark_dead(dentry);
 
 	/*
 	 * inform the fs via d_prune that this dentry is about to be
@@ -986,6 +1057,12 @@ static inline bool retain_dentry(struct dentry *dentry, bool locked)
 {
 	unsigned int d_flags;
 
+	/*
+	 * Make sure that the lockless dput() reads the count before it reads
+	 * what we look at below. Pairs with d_count_unfreeze() and with the
+	 * release decrement of another dput(). See the comment for
+	 * ->__d_count.
+	 */
 	smp_rmb();
 	d_flags = READ_ONCE(dentry->d_flags);
 
@@ -1043,23 +1120,26 @@ EXPORT_SYMBOL(d_mark_dontcache);
 
 /*
  * The part of fast_dput() that needs ->d_lock. The caller holds
- * rcu_read_lock() and we drop it. @ret is what lockref_put_return()
- * returned. If it is negative the lockless decrement failed and the
- * reference is dropped here. If it is zero the reference was the last one
- * and we couldn't tell without the lock whether the dentry is worth
- * keeping.
+ * rcu_read_lock() and we drop it. @count is what the decrement left. If it
+ * is zero the reference was the last one and we couldn't tell without the
+ * lock whether the dentry is worth keeping. If it is negative the holder of
+ * ->d_lock has frozen the count and we have to wait for it because it may
+ * be taking the dentry off the LRU right now.
  */
-static noinline bool fast_dput_slowpath(struct dentry *dentry, int ret)
+static noinline bool fast_dput_slowpath(struct dentry *dentry, long count)
 {
+	/*
+	 * If the count is negative but not frozen this dput() was
+	 * imbalanced. Warn and undo the decrement.
+	 */
+	if (WARN_ON_ONCE(count < 0 && count >= D_COUNT_DEAD_MIN)) {
+		atomic_long_inc(&dentry->__d_count);
+		rcu_read_unlock();
+		return true;
+	}
+
 	spin_lock(&dentry->d_lock);
 	rcu_read_unlock();
-	if (ret < 0) {
-		if (WARN_ON_ONCE(!d_count(dentry))) {
-			spin_unlock(&dentry->d_lock);
-			return true;
-		}
-		dentry->d_lockref.count--;
-	}
 
 	/*
 	 * Did somebody else grab a reference to it in the meantime, and
@@ -1078,33 +1158,38 @@ static noinline bool fast_dput_slowpath(struct dentry *dentry, int ret)
  * Try to do a lockless dput(), and return whether that was successful.
  *
  * If unsuccessful, we return false, having already taken the dentry lock.
- * In that case refcount is guaranteed to be zero and we have already
- * decided that it's not worth keeping around.
+ * In that case the dentry was idle when we looked with the lock held and
+ * we have already decided that it's not worth keeping around. Note that
+ * it can still get a reference until lock_for_kill() has frozen the count.
  */
 static inline bool fast_dput(struct dentry *dentry)
 {
-	int ret;
+	long count;
 
 	/*
-	 * Try to decrement the lockref optimistically.
+	 * Drop the reference.
 	 * RCU read lock held so that dentry is guaranteed to stay around
 	 * even if the refcount goes down to zero.
 	 */
 	rcu_read_lock();
-	ret = lockref_put_return(&dentry->d_lockref);
+	/*
+	 * Release ordering ensures that the last dput() sees everything we
+	 * did to the dentry before. See the comment for ->__d_count.
+	 */
+	count = atomic_long_dec_return_release(&dentry->__d_count);
 
 	/*
-	 * If the lockref_put_return() failed due to the lock being held
-	 * by somebody else, the fast path has failed. We will need to
-	 * get the lock, and then check the count again.
+	 * If the count is frozen the holder of the lock wants us to wait
+	 * before we look at the dentry. We will need to get the lock, and
+	 * then check the count again.
 	 */
-	if (unlikely(ret < 0))
-		return fast_dput_slowpath(dentry, ret);
+	if (unlikely(count < 0))
+		return fast_dput_slowpath(dentry, count);
 
 	/*
 	 * If we weren't the last ref, we're done.
 	 */
-	if (ret) {
+	if (count) {
 		rcu_read_unlock();
 		return true;
 	}
@@ -1125,7 +1210,7 @@ static inline bool fast_dput(struct dentry *dentry)
 	 * Get the lock, then.  We've already decremented the refcount to 0,
 	 * but we'll need to re-check the situation after getting the lock.
 	 */
-	return fast_dput_slowpath(dentry, ret);
+	return fast_dput_slowpath(dentry, count);
 }
 
 static void finish_dput(struct dentry *dentry)
@@ -1181,7 +1266,15 @@ void d_make_discardable(struct dentry *dentry)
 	spin_lock(&dentry->d_lock);
 	WARN_ON(!(dentry->d_flags & DCACHE_PERSISTENT));
 	dentry->d_flags &= ~DCACHE_PERSISTENT;
-	dentry->d_lockref.count--;
+	/*
+	 * If we didn't drop the last reference there's nothing to kill. The
+	 * last dput() will take care of it. The decrement has release
+	 * ordering for the same reason as in fast_dput().
+	 */
+	if (atomic_long_dec_return_release(&dentry->__d_count)) {
+		spin_unlock(&dentry->d_lock);
+		return;
+	}
 	finish_dput(dentry);
 }
 EXPORT_SYMBOL(d_make_discardable);
@@ -1826,7 +1919,7 @@ static enum d_walk_ret select_collect_umount(void *_data, struct dentry *dentry)
 {
 	if (dentry->d_flags & DCACHE_PERSISTENT) {
 		dentry->d_flags &= ~DCACHE_PERSISTENT;
-		dentry->d_lockref.count--;
+		atomic_long_dec(&dentry->__d_count);
 	}
 	return select_collect(_data, dentry);
 }
@@ -1942,12 +2035,12 @@ static enum d_walk_ret umount_check(void *_data, struct dentry *dentry)
 		return D_WALK_CONTINUE;
 
 	WARN(1, "BUG: Dentry %p{i=%llx,n=%pd} "
-			" still in use (%d) [unmount of %s %s]\n",
+			" still in use (%ld) [unmount of %s %s]\n",
 		       dentry,
 		       dentry->d_inode ?
 		       dentry->d_inode->i_ino : (u64)0,
 		       dentry,
-		       dentry->d_lockref.count,
+		       atomic_long_read(&dentry->__d_count),
 		       dentry->d_sb->s_type->name,
 		       dentry->d_sb->s_id);
 	return D_WALK_CONTINUE;
@@ -2087,7 +2180,8 @@ static void __d_init(struct dentry *dentry, struct super_block *sb,
 	smp_store_release(&dentry->__d_name.name, dname); /* ^^^ */
 
 	dentry->d_flags = 0;
-	lockref_init(&dentry->d_lockref);
+	spin_lock_init(&dentry->d_lock);
+	atomic_long_set(&dentry->__d_count, 1);
 	seqcount_spinlock_init(&dentry->d_seq, &dentry->d_lock);
 	dentry->d_inode = NULL;
 	dentry->d_parent = dentry;
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index a6ba64dbb79a..8c2f2db25659 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -12,9 +12,9 @@
 #include <linux/seqlock.h>
 #include <linux/cache.h>
 #include <linux/rcupdate.h>
-#include <linux/lockref.h>
 #include <linux/stringhash.h>
 #include <linux/wait.h>
+#include <linux/vfsdebug.h>
 
 struct path;
 struct file;
@@ -71,10 +71,14 @@ extern const struct qstr dotdot_name;
  * large memory footprint increase).
  */
 #ifdef CONFIG_64BIT
-# define DNAME_INLINE_WORDS 6 /* 192 bytes */
+# ifdef CONFIG_SMP
+#  define DNAME_INLINE_WORDS 5 /* 192 bytes */
+# else
+#  define DNAME_INLINE_WORDS 6 /* 192 bytes */
+# endif
 #else
 # ifdef CONFIG_SMP
-#  define DNAME_INLINE_WORDS 10 /* 128 bytes */
+#  define DNAME_INLINE_WORDS 11 /* 128 bytes */
 # else
 #  define DNAME_INLINE_WORDS 12 /* 128 bytes */
 # endif
@@ -87,7 +91,6 @@ union shortname_store {
 	unsigned long words[DNAME_INLINE_WORDS];
 };
 
-#define d_lock	d_lockref.lock
 #define d_iname d_shortname.string
 struct completion_list;
 
@@ -104,26 +107,21 @@ struct dentry {
 	struct inode *d_inode;		/* Where the name belongs to - NULL is
 					 * negative */
 	union shortname_store d_shortname;
-	/* --- cacheline 1 boundary (64 bytes) was 40 bytes ago --- */
+	/* --- cacheline 1 boundary (64 bytes) was 32 bytes ago --- */
 
 	/* Ref lookup also touches following */
 	const struct dentry_operations *d_op;
 	struct super_block *d_sb;	/* The root of the dentry tree */
 	void *d_fsdata;			/* fs-specific data */
-	/* --- cacheline 2 boundary (128 bytes) --- */
-	struct lockref d_lockref;	/* per-dentry lock and refcount
-					 * keep separate from RCU lookup area if
-					 * possible!
-					 */
-
-	/* lockdep tracking of DCACHE_PAR_LOOKUP locks */
-	struct lockdep_map		dep_map;
-	struct list_head d_lru;		/* LRU list */
-	struct hlist_node d_sib;	/* child of parent list */
-	struct hlist_head d_children;	/* our children */
 	/*
 	 * the following members can share memory - their uses are
 	 * mutually exclusive.
+	 *
+	 * They are written when a dentry is looked up for the first time,
+	 * when it gets or loses its inode, when another alias of that inode
+	 * is added or removed, when a shrinker waits for the dentry to be
+	 * killed and when the dentry is freed. That's rare enough to share
+	 * a cacheline with fields that lookups read.
 	 */
 	union {
 		/* positives: inode alias list */
@@ -140,6 +138,19 @@ struct dentry {
 		 */
 		struct completion_list *waiters;
 	};
+	/* --- cacheline 2 boundary (128 bytes) was 8 bytes ago --- */
+	atomic_long_t __d_count;	/* reference count, see below
+					 * keep separate from RCU lookup area!
+					 */
+	spinlock_t d_lock;		/* per-dentry lock
+					 * keep separate from RCU lookup area!
+					 */
+
+	/* lockdep tracking of DCACHE_PAR_LOOKUP locks */
+	struct lockdep_map		dep_map;
+	struct list_head d_lru;		/* LRU list */
+	struct hlist_node d_sib;	/* child of parent list */
+	struct hlist_head d_children;	/* our children */
 };
 
 /*
@@ -309,17 +320,129 @@ extern struct dentry *d_ancestor(struct dentry *, struct dentry *);
 
 extern struct dentry *d_lookup(const struct dentry *, const struct qstr *);
 
+/*
+ * The reference count of a dentry is ->__d_count. It must only be accessed
+ * through the helpers below and by fs/dcache.c.
+ *
+ * 0                                              LONG_MAX
+ * 0x0000000000000000                   0x7FFFFFFFFFFFFFFF
+ * <-------------------- references --------------------->
+ *
+ * D_COUNT_FROZEN                     D_COUNT_DEAD_MIN - 1
+ * 0x8000000000000000                   0xBFFFFFFFFFFFFFFF
+ * <-------------------- frozen zone -------------------->
+ *
+ * D_COUNT_DEAD_MIN      D_COUNT_DEAD      D_COUNT_DEAD_MAX
+ * 0xC000000000000000 0xD000000000000000 0xDFFFFFFFFFFFFFFF
+ * <--------------------- dead zone --------------------->
+ *
+ * D_COUNT_DEAD_MAX + 1                                 -1
+ * 0xE000000000000000                   0xFFFFFFFFFFFFFFFF
+ * <----------------- imbalanced dput() ----------------->
+ *
+ * dget_not_dead() takes a reference with an unconditional increment and
+ * dput() drops one with an unconditional decrement. Both only look at the
+ * result afterwards. All values that aren't a plain number of references
+ * are negative so the fastpaths only need to check the sign.
+ *
+ * A count from 0 to LONG_MAX is the number of references. A dentry without
+ * references is idle. It sits on the LRU or is about to be put there or to
+ * be killed.
+ *
+ * In the frozen zone the count is D_COUNT_FROZEN | n, see d_lock_frozen().
+ * n is the number of references and of dget_not_dead() calls that wait for
+ * the count to be unfrozen. A dget_not_dead() that finds the count frozen
+ * has already incremented it and waits for ->d_lock, see (2) below. If the
+ * count is unfrozen its increment becomes a reference. If the dentry is
+ * marked dead its increment is gone. A dput() that finds the count frozen
+ * takes ->d_lock before it looks at the dentry again. A frozen count would
+ * reach the dead zone with 2^62 references. There isn't enough memory for
+ * that many references so the count can't overflow.
+ *
+ * In the dead zone the dentry is dead. It is about to be freed and no one
+ * can get a reference to it anymore. A dentry is marked dead with
+ * D_COUNT_DEAD. A dget_not_dead() that finds the count dead has already
+ * incremented it as well. It takes ->d_lock and puts the count back to
+ * D_COUNT_DEAD. D_COUNT_DEAD is in the middle of the zone so it would need
+ * 2^60 concurrent dget_not_dead() calls to move the count out of it.
+ * Freezing a dead count doesn't change it because the sign bit is already
+ * set.
+ *
+ * A count from D_COUNT_DEAD_MAX + 1 to -1 can only be seen after an
+ * imbalanced dput(). No one holds a reference to a dead dentry so a dput()
+ * that finds the count dead is imbalanced as well. We warn about such a
+ * dput() and undo its decrement. A dget_not_dead() that still finds the
+ * count in this range once it holds ->d_lock fails and we undo its
+ * increment. These counts aren't part of the dead zone because no one has
+ * killed the dentry. A dead dentry is unhashed and is going to be freed and
+ * both a lookup that retries after dget_not_dead() has failed and a
+ * shrinker that waits for the dentry to be killed rely on that.
+ *
+ * On 32-bit the zones are the same with 0x80000000 as LONG_MIN. A frozen
+ * count has room for 2^30 references and there isn't enough memory for that
+ * many either. The dead zone has room for 2^28 concurrent dget_not_dead()
+ * calls.
+ *
+ * References are taken and dropped without ->d_lock even if someone else
+ * holds it. But ->d_lock still protects the count in two ways:
+ *
+ * (1) A dentry can only die with ->d_lock held. So if the caller holds
+ *     ->d_lock and the dentry isn't dead the caller can take a reference
+ *     with dget_dlock().
+ * (2) The count is only frozen and unfrozen with ->d_lock held and it is
+ *     never left frozen when ->d_lock is dropped.
+ *
+ * A reference is taken with a relaxed increment and dput() drops it with a
+ * release decrement. Freezing the count and marking the dentry dead both
+ * change the count itself. So a get or a put either comes first, or it sees
+ * the frozen or dead count, or it sees the count after it was unfrozen. In
+ * the last case it must also see all changes that were made to the dentry
+ * while the count was frozen. So d_count_unfreeze() is fully ordered and
+ * the lockless readers have an smp_rmb() between their access to the count
+ * and what they read next. For a dput() that is the smp_rmb() in
+ * retain_dentry() and for a get that checks ->d_seq afterwards the one in
+ * read_seqcount_retry(). The other gets hold ->i_lock, check again under
+ * ->d_lock or take a dentry whose count is only frozen to kill it.
+ *
+ * The decrement of dput() has release ordering because the last dput() must
+ * also see everything a task did to the dentry before that task dropped its
+ * own reference, e.g., that it unhashed the dentry.
+ */
+#define D_COUNT_FROZEN		LONG_MIN
+#define D_COUNT_DEAD_MIN	(LONG_MIN / 2)
+#define D_COUNT_DEAD		(LONG_MIN / 2 - LONG_MIN / 8)
+#define D_COUNT_DEAD_MAX	(LONG_MIN / 4 - 1)
+
+static inline bool __d_count_frozen(long count)
+{
+	return count < D_COUNT_DEAD_MIN;
+}
+
+static inline bool __d_count_dead(long count)
+{
+	return count >= D_COUNT_DEAD_MIN && count <= D_COUNT_DEAD_MAX;
+}
+
 /**
  * d_count - number of references to a dentry
  * @dentry: dentry to look at
  *
+ * Note that the count changes without ->d_lock. The caller can only rely on
+ * the count not dropping below the number of references the caller holds.
+ * Use d_lock_frozen() to make sure that no one gets a new reference
+ * without ->d_lock.
+ *
  * Return: the number of references to @dentry, zero if it is dead.
  */
 static inline unsigned long d_count(const struct dentry *dentry)
 {
-	int count = dentry->d_lockref.count;
+	long count = atomic_long_read(&dentry->__d_count);
 
-	return count > 0 ? count : 0;
+	if (likely(count >= 0))
+		return count;
+	if (__d_count_frozen(count))
+		return count & ~D_COUNT_FROZEN;
+	return 0;
 }
 
 /**
@@ -334,7 +457,7 @@ static inline unsigned long d_count(const struct dentry *dentry)
  */
 static inline bool d_dead(const struct dentry *dentry)
 {
-	return lockref_is_dead(&dentry->d_lockref);
+	return __d_count_dead(atomic_long_read(&dentry->__d_count));
 }
 
 /*
@@ -345,14 +468,29 @@ static inline bool d_dead(const struct dentry *dentry)
  */
 static inline unsigned long d_count_freeze(struct dentry *dentry)
 {
-	/* ->d_lock is all we need with a lockref. */
 	lockdep_assert_held(&dentry->d_lock);
-	return d_count(dentry);
+	/*
+	 * This has to read and change the count in one atomic operation so
+	 * that a get or a put either comes first and we see it or it sees
+	 * the frozen count.
+	 */
+	return atomic_long_fetch_or(D_COUNT_FROZEN, &dentry->__d_count);
 }
 
 static inline void d_count_unfreeze(struct dentry *dentry)
 {
+	long count;
+
 	lockdep_assert_held(&dentry->d_lock);
+	/*
+	 * This has to be ordered like an unlock. A get or a put that sees
+	 * the unfrozen count must also see all changes that were made to
+	 * the dentry while the count was frozen. Pairs with the smp_rmb()
+	 * in retain_dentry() and in read_seqcount_retry().
+	 */
+	count = atomic_long_fetch_andnot(D_COUNT_FROZEN, &dentry->__d_count);
+	/* An imbalanced dput() unfreezes a count that is frozen at zero. */
+	VFS_WARN_ON_ONCE(!__d_count_frozen(count));
 }
 
 /**
@@ -365,11 +503,18 @@ static inline void d_count_unfreeze(struct dentry *dentry)
  * holds the only reference to it. Others change the dentry first and then
  * need everyone who isn't counted to see the change.
  *
+ * Holding ->d_lock isn't enough for that because references are taken and
+ * dropped without it.
+ *
  * Until d_unlock_frozen() is called no one can get a new reference to
  * @dentry without ->d_lock and a task that drops a reference has to take
  * ->d_lock before it looks at @dentry again. A task that already holds a
  * reference can still clone it with dget().
  *
+ * Note that dget_not_dead() still increments a frozen count before it waits
+ * for ->d_lock. So d_count() may be higher than what this function
+ * returned. Such an increment isn't a reference yet.
+ *
  * Don't call this for a dentry that is freed without an RCU delay.
  *
  * Return: the number of references to @dentry, zero if it is dead.
@@ -377,8 +522,15 @@ static inline void d_count_unfreeze(struct dentry *dentry)
 static inline unsigned long d_lock_frozen(struct dentry *dentry)
 	__acquires(&dentry->d_lock)
 {
+	long count;
+
 	spin_lock(&dentry->d_lock);
-	return d_count_freeze(dentry);
+	VFS_WARN_ON_ONCE(dentry->d_flags & DCACHE_NORCU);
+	count = d_count_freeze(dentry);
+	/* Nobody may have left the count frozen. */
+	VFS_WARN_ON_ONCE(__d_count_frozen(count));
+	/* Freezing a dead count doesn't change it. */
+	return count > 0 ? count : 0;
 }
 
 /**
@@ -388,7 +540,9 @@ static inline unsigned long d_lock_frozen(struct dentry *dentry)
 static inline void d_unlock_frozen(struct dentry *dentry)
 	__releases(&dentry->d_lock)
 {
-	d_count_unfreeze(dentry);
+	/* A dead count has the sign bit set as well and has to keep it. */
+	if (likely(!d_dead(dentry)))
+		d_count_unfreeze(dentry);
 	spin_unlock(&dentry->d_lock);
 }
 
@@ -417,10 +571,13 @@ extern char *dentry_path(const struct dentry *, char *, int);
  * caller's resonsibility.  There are many conditions sufficient to guarantee
  * that; e.g. anything with non-negative refcount is alive, so's anything
  * hashed, anything positive, anyone's parent, etc.
+ *
+ * Note that the dentry may not have any references.  ->d_lock is needed
+ * because without it such a dentry could die under the caller.
  */
 static inline struct dentry *dget_dlock(struct dentry *dentry)
 {
-	dentry->d_lockref.count++;
+	atomic_long_inc(&dentry->__d_count);
 	return dentry;
 }
 
@@ -436,20 +593,16 @@ static inline struct dentry *dget_dlock(struct dentry *dentry)
  * with memory pressure.  In other words, that primitive is
  * used to clone an existing reference; using it on something with
  * zero refcount is a bug.
- *
- * NOTE: it will spin if @dentry->d_lock is held.  From the deadlock
- * avoidance point of view it is equivalent to spin_lock()/increment
- * refcount/spin_unlock(), so calling it under @dentry->d_lock is
- * always a bug; so's calling it under ->d_lock on any of its descendents.
- *
  */
 static inline struct dentry *dget(struct dentry *dentry)
 {
 	if (dentry)
-		lockref_get(&dentry->d_lockref);
+		atomic_long_inc(&dentry->__d_count);
 	return dentry;
 }
 
+bool dget_not_dead_slowpath(struct dentry *dentry);
+
 /**
  * dget_not_dead - get a reference to a dentry unless it is dead
  * @dentry: dentry to get a reference to
@@ -459,29 +612,48 @@ static inline struct dentry *dget(struct dentry *dentry)
  * under rcu_read_lock(). Such a dentry may not have any references and it
  * may be killed concurrently.
  *
+ * This takes ->d_lock if the count of @dentry is frozen or dead so it must
+ * not be called with ->d_lock of @dentry held. Use dget_dlock() in that
+ * case. A dentry is unhashed under the same ->d_lock under which it is
+ * marked dead. So if this fails @dentry has already been unhashed and a
+ * caller that retries the lookup won't find it again.
+ *
  * Return: true if a reference was taken, false if @dentry is dead.
  */
 static inline bool dget_not_dead(struct dentry *dentry)
 {
-	return lockref_get_not_dead(&dentry->d_lockref);
+	/*
+	 * Unconditionally increment the count. A frozen or dead count stays
+	 * frozen or dead when it is incremented and the slowpath checks
+	 * whether the increment is a reference.
+	 *
+	 * The increment is relaxed. A caller that checks ->d_seq afterwards
+	 * has the smp_rmb() in read_seqcount_retry() in between, see the
+	 * comment for ->__d_count.
+	 */
+	if (likely(!atomic_long_add_negative_relaxed(1, &dentry->__d_count)))
+		return true;
+	return dget_not_dead_slowpath(dentry);
 }
 
 /* dentry->d_inode->i_lock must be held by caller */
 static inline bool dget_alias_ilocked(struct dentry *dentry)
 {
+	long count;
+
 	// ->i_lock keeps an alias from being killed but it may not have any
 	// references.
 	if (likely(!(READ_ONCE(dentry->d_flags) & DCACHE_NORCU)))
 		return dget_not_dead(dentry);
-	// NORCU dentries with zero refcount MUST NOT be grabbed
-	spin_lock(&dentry->d_lock);
-	if (d_count(dentry)) {
-		dget_dlock(dentry);
-		spin_unlock(&dentry->d_lock);
-		return true;
-	}
-	spin_unlock(&dentry->d_lock);
-	return false;
+	// NORCU dentries with zero refcount MUST NOT be grabbed, not even
+	// with ->d_lock held.  The task that dropped the last reference is
+	// about to take ->d_lock and the dentry mustn't be freed under it.
+	count = atomic_long_read(&dentry->__d_count);
+	do {
+		if (count <= 0)
+			return false;
+	} while (!atomic_long_try_cmpxchg(&dentry->__d_count, &count, count + 1));
+	return true;
 }
 
 extern struct dentry *dget_parent(struct dentry *dentry);

-- 
2.53.0

