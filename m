Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892200;
	b=t91AMq8E6sfjcsmBVYUXci4B2bs2W6X/VH5bjqI87ets3aK6Xfr87r9W2gUJRW4WX5PD
	 XPHovBJVWmQH7Q6UuMhgLPRDv2O0ts0rqUF+h6snGmtkIFnOoAWCTr7oLa7SXIVWCQkyY
	 EP7S0/QTWs3PpAJorPyzR/dI6yy2KQGvgGSCn9FsrnWf0R7gYy4+xmqarn8U+Y6CqDem7
	 HrU2mlvQJlWwMEdHt3A9PktODwLTQZt+zQyRs+QdKrLEeT+FhP1FMIxLvQXhWfCvbzTUO
	 Eexbhzgd6U6vsHi8one8QpSbkdUFw0Bn59q+tc9mWkB06R1+CE//xYK0f9yyztsEKNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892200;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2kmCJz0bO/78Zh1SyJzhyU6e6vsm3x5vRXtFqvh1R0U=;
	b=q1H6Gotf43QhyCYUuJUTsxvE29ymRz2zyMJAt8vy3H1XSRm0dNNSdG/zyCFYzHt5EOu8
	 Hunm3Z1/f2KR7CiZV1yviKQwLtv6mhMrU/M5GRab82nuvYeEFjgaYORvap4ANihJGj0pz
	 t5hH4pWiGO8ANJRtrLrLKtw452Ryl641AqXHDKEQqQfjZrEGplMDpmizujWKBc5iRVD52
	 MEkQ+aw7ked5YLH9ZihqTSo8BF3I3HiS2B0N6BLiSxjIIkQPePsxys2lI955BpPg5rnuW
	 6mf2GLb5SlPWDVd7adtkHpX4OQlIDR7HLiuwSzWp2bDWuayzST8KtOUtEsosPTlayqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIvrsPcP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A89F606A330
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIvrsPcP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9AE01F00AC4;
	Mon, 21 Dec 2026 22:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892200;
	bh=2kmCJz0bO/78Zh1SyJzhyU6e6vsm3x5vRXtFqvh1R0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XIvrsPcPrK8sTo/CuvYfxd4cUJ4FbrY5hlaL8tXNKgughSzYx1iS7KcH1LAjtytv/
	 mZdvuC1wbPlujkL9rvT0qjfBajHD7YvnWIR5QVj1b3y/PoKnRrpumyClZnvKiCin+a
	 3b/DjJb+m1qZhHM039cWGTc2QYlcO0Ynyk6KQBCQm2JMt3WNxMwyHygdZCLNze4RD8
	 VO4nkuzNdTvJTzdaz4Wagzkoq2LcBSowhkNttg9LQ+cfxFHzIf3AdE3aHM/xlB/0cD
	 48HeQhRCRBS43D5hg9hYiOSzxJ3a+mZOP5fFeunhtBA7uKCLmvi69RJVxv3Pc25phl
	 PWdWDrK/KIjqQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:40 +0100
Subject: [PATCH RFC 21/30] dcache: add d_lock_frozen() and
 d_unlock_frozen()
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
Message-Id: <20261221-work-dentry-atomic-v1-21-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=8033; i=brauner@kernel.org;
 h=from:subject:message-id; bh=R2o5uHszw7+AHNQhUzEfGZPbBUsmN06SQBxJ3u2HmF0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagMS/U69sj2q+SeAWpnxtEMeVOL/D5VT7kSV
 2ThNyZIvIqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoDAAKCRCOsFbVPuyx
 LcxnD/sGgxQAZcWocDgJPwdqQGrk4TndJgdk1EckdxQhogPxuDhdttCIzlUUuqGaDawlppBHckl
 e4FZZDiBbay0ZNRhURpidq3b7E7BxgtgxQ1l6CaHLlY/l91zV95zSwGRHDFMHTgePzUeucS4bhx
 P+JM8nq5eS4+tpj+eQcdiVego3kx8wgu8EAnQFZoOdtZj294ioWyKOBcH+kK13meUA56GaMlDTi
 cqDRk6iVivBLOJ/RCR50d9m3WsuQGQ52R+EezR2ZrB9Cx2IXO/TzO6QpZnsf6ee1AUXZV05eltL
 SVPXIn1vuoLwep8Pg0v57+WGM16u4iIMquGlqntKKHAX+rWZN04RIwnlCzZU4//zgqx11nRoLOl
 XfvmKx0fxuumoUXVmkClX7oPqKkdCl371VGb9zI0+Mpgghc2MqbjBduwEc77EIFa5PxiHVViaRE
 1pCrTjm7ZPDE8q0xT59wa2ps6OqokGByc1t62CiuEZ9bNFgooXtI6mhwlnujVTn0jILBAzZ5drb
 bW8LInCalEmrol8fM45VGwyQIsWYGuYwQFm5WXp3hIh9pHjWNFuai25KzeGKwJq2Xbluk9VanYO
 wPVayuwgOegQk8Vt4zD0gBM3XbE3KRPnaerhdqsqjNqMaJoq7KTXrpX+rtlSeEOBWRZfPmxOD3j
 ulPMLS0c/uJVDkQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

There are three places in the dcache that look at the reference count
of a dentry and then do something that is only fine as long as the
count doesn't change behind their back:

- lock_for_kill() finds that a dentry is idle and its caller marks it
  dead.
- dentry_lru_isolate() takes a dentry that is in use off the LRU. The
  dput() that drops the last reference has to notice that because it
  only puts a dentry on the LRU that it doesn't find there.
- d_delete() turns a dentry negative if its caller holds the only
  reference to it.

All of them rely on ->d_lock for this. The count is part of a lockref
so nobody can take or drop a reference while ->d_lock is held.

Add d_count_freeze() and d_count_unfreeze() and call them in these
places. They don't do anything yet. They only say where the count has
to hold still so that we can take it out from under ->d_lock later.

Add d_lock_frozen() and d_unlock_frozen() for callers like d_delete()
that take ->d_lock right before they look at the count. d_lock_frozen()
takes ->d_lock and freezes the count and d_unlock_frozen() unfreezes it
and drops ->d_lock. This way the count can't be left frozen when
->d_lock is dropped. Filesystems are supposed to use these two.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/dcache.c            | 51 ++++++++++++++++++++++++++++++++++++----------
 include/linux/dcache.h | 55 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 95 insertions(+), 11 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 2898994b778f..2b8242a3bf65 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -454,6 +454,19 @@ static inline bool d_idle(const struct dentry *dentry)
 	return !dentry->d_lockref.count;
 }
 
+/*
+ * Freeze the reference count of a dentry if it is zero, i.e., if the
+ * dentry is idle. The caller must hold ->d_lock. If this returns true no
+ * one can get a reference to the dentry without ->d_lock until
+ * d_count_unfreeze() is called or the dentry is marked dead. If it returns
+ * false the dentry is in use or dead and the count isn't frozen.
+ */
+static inline __must_check bool d_count_freeze_if_zero(struct dentry *dentry)
+{
+	lockdep_assert_held(&dentry->d_lock);
+	return d_idle(dentry);
+}
+
 #define DENTRY_WARN_ONCE(condition, dentry) \
 	WARN_ONCE((condition), "dentry=%p d_flags=0x%x\n", (dentry), (dentry)->d_flags)
 #define D_FLAG_VERIFY(dentry, x) \
@@ -823,13 +836,15 @@ static inline void dentry_unlist(struct dentry *dentry)
  *
  * If dentry is busy (or busy dying, or already dead), unlock dentry
  * and return false.  Otherwise, return true and have that dentry's
- * inode (if any) locked in addition to dentry itself.
+ * inode (if any) locked in addition to dentry itself.  In that case the
+ * reference count of the dentry is frozen so that it stays idle until
+ * the caller has marked it dead.
  */
 static bool lock_for_kill(struct dentry *dentry)
 {
 	struct inode *inode = dentry->d_inode;
 
-	if (unlikely(!d_idle(dentry))) {
+	if (unlikely(!d_count_freeze_if_zero(dentry))) {
 		spin_unlock(&dentry->d_lock);
 		return false;
 	}
@@ -838,8 +853,10 @@ static bool lock_for_kill(struct dentry *dentry)
 		return true;
 
 	// Too bad - we need to drop ->d_lock and take locks in correct order.
+	// We can't leave the count frozen without ->d_lock.
 	// To avoid breaking RCU read-side critical area when we drop ->d_lock,
 	// take an explicit rcu_read_lock() while we are switching locks.
+	d_count_unfreeze(dentry);
 	rcu_read_lock();
 	do {
 		spin_unlock(&dentry->d_lock);
@@ -853,7 +870,7 @@ static bool lock_for_kill(struct dentry *dentry)
 		inode = dentry->d_inode;
 	} while (inode);
 	rcu_read_unlock();
-	if (likely(d_idle(dentry)))
+	if (likely(d_count_freeze_if_zero(dentry)))
 		return true;
 	if (inode)
 		spin_unlock(&inode->i_lock);
@@ -1441,11 +1458,19 @@ static enum lru_status dentry_lru_isolate(struct list_head *item,
 	 * Referenced dentries are still in use. If they have active
 	 * counts, just remove them from the LRU. Otherwise give them
 	 * another pass through the LRU.
+	 *
+	 * The last reference may be dropped while we look and dput() only
+	 * puts a dentry on the LRU if it isn't already on it. So freeze the
+	 * count before we take the dentry off the LRU.
 	 */
 	if (d_count(dentry)) {
-		d_lru_isolate(lru, dentry);
-		spin_unlock(&dentry->d_lock);
-		return LRU_REMOVED;
+		if (d_count_freeze(dentry)) {
+			d_lru_isolate(lru, dentry);
+			d_count_unfreeze(dentry);
+			spin_unlock(&dentry->d_lock);
+			return LRU_REMOVED;
+		}
+		d_count_unfreeze(dentry);
 	}
 
 	if (dentry->d_flags & DCACHE_REFERENCED) {
@@ -2963,20 +2988,24 @@ static __always_inline bool d_delete_drop(struct dentry *dentry)
 void d_delete(struct dentry * dentry)
 {
 	struct inode *inode = dentry->d_inode;
+	bool notify_dead;
 
 	spin_lock(&inode->i_lock);
-	spin_lock(&dentry->d_lock);
 	/*
-	 * Are we the only user?
+	 * Are we the only user? No one else may get a reference while we
+	 * turn the dentry negative.
 	 */
-	if (d_count(dentry) == 1) {
+	if (d_lock_frozen(dentry) == 1) {
 		if (d_delete_drop(dentry))
 			__d_drop(dentry);
 		dentry->d_flags &= ~(DCACHE_CANT_MOUNT | DCACHE_UNCOVERED);
-		dentry_unlink_inode(dentry);
+		notify_dead = __dentry_unlink_inode(dentry, inode);
+		d_unlock_frozen(dentry);
+		spin_unlock(&inode->i_lock);
+		dentry_iput(dentry, inode, notify_dead);
 	} else {
 		__d_drop(dentry);
-		spin_unlock(&dentry->d_lock);
+		d_unlock_frozen(dentry);
 		spin_unlock(&inode->i_lock);
 	}
 }
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index 82be4718d5e1..a6ba64dbb79a 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -337,6 +337,61 @@ static inline bool d_dead(const struct dentry *dentry)
 	return lockref_is_dead(&dentry->d_lockref);
 }
 
+/*
+ * Freeze the reference count of a dentry that isn't dead. The caller must
+ * hold ->d_lock and must unfreeze the count before it drops ->d_lock.
+ * Returns the number of references. Only for fs/dcache.c, everyone else
+ * uses d_lock_frozen().
+ */
+static inline unsigned long d_count_freeze(struct dentry *dentry)
+{
+	/* ->d_lock is all we need with a lockref. */
+	lockdep_assert_held(&dentry->d_lock);
+	return d_count(dentry);
+}
+
+static inline void d_count_unfreeze(struct dentry *dentry)
+{
+	lockdep_assert_held(&dentry->d_lock);
+}
+
+/**
+ * d_lock_frozen - take ->d_lock and freeze the reference count of a dentry
+ * @dentry: dentry to lock
+ *
+ * Some callers look at the reference count of a dentry and then change the
+ * dentry in a way that is only safe if the count doesn't grow in the
+ * meantime. For example, d_delete() turns a dentry negative if its caller
+ * holds the only reference to it. Others change the dentry first and then
+ * need everyone who isn't counted to see the change.
+ *
+ * Until d_unlock_frozen() is called no one can get a new reference to
+ * @dentry without ->d_lock and a task that drops a reference has to take
+ * ->d_lock before it looks at @dentry again. A task that already holds a
+ * reference can still clone it with dget().
+ *
+ * Don't call this for a dentry that is freed without an RCU delay.
+ *
+ * Return: the number of references to @dentry, zero if it is dead.
+ */
+static inline unsigned long d_lock_frozen(struct dentry *dentry)
+	__acquires(&dentry->d_lock)
+{
+	spin_lock(&dentry->d_lock);
+	return d_count_freeze(dentry);
+}
+
+/**
+ * d_unlock_frozen - unfreeze the reference count of a dentry and unlock it
+ * @dentry: dentry that was locked with d_lock_frozen()
+ */
+static inline void d_unlock_frozen(struct dentry *dentry)
+	__releases(&dentry->d_lock)
+{
+	d_count_unfreeze(dentry);
+	spin_unlock(&dentry->d_lock);
+}
+
 ino_t d_parent_ino(struct dentry *dentry);
 
 /*

-- 
2.53.0

