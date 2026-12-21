Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892190;
	b=OZsbj2rg0edOEg9RoQdd/LyTeB/SNcU7e549ELKJc5nEolOIgnhmIBLkwQQZIOkAUpDr
	 09vfVcOOK+o+VRUyyQn0ENrUBxkaeknhdmx6Gtje/IvxW0hp4moNPhMCW07jxr6FEtr/a
	 7muSzcbiHChSILo9YOgHcsj8PcPVAAMXDOQAnriKSaYHxIRsai8E0UOysocgroL6xnGbP
	 2xRDLB8jlnZzWocwM+fdA4pJgKgvUYoBLQZ+c4CbCViWXEM5G15IERKzuBZrJtl4g8FDI
	 AOHh8m3KvuH5GRGWhw4SdMNGb7B0xJw1l5aIu+W/2obwxMji9lynly2OqPkuczqVoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892190;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BP0sJVp4x0uYMC9rjoDcd885+yLgqpTcHlY5wKhP0ZQ=;
	b=UekDCm1lO6snc0wq1jZ78A4qsWqA2h9NG1EufKGyI0fNgkcsGklDbmOmvCQAKHSCxtcj
	 LOM3JHxNgz2E7bV9xqE6J8qVJ5Pyf4XxwPklfk9+WFzvMdtyrZbY45xAIz7U3KsrSiSGr
	 wAnyTAjxc1lma7qGUB8odbgTa4FqfTT8KgO7FuMgGnl672r/ReWyCPbhZbmOMLXhB8Fce
	 jROpNSRE4eIuPuovJfcFw+uqj39rV6i1yLbQkFFVPIkshWl5dRWadUCUrQwgFwPcGyFC2
	 gVokQzVHBo7qXhS8KGPRf+Cn9wqictJ6Om5CyuHtmZK8SIP2wyB3CQA+svhigBfMJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjvzgTLM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE85606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjvzgTLM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 300351F000D9;
	Mon, 21 Dec 2026 22:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892190;
	bh=BP0sJVp4x0uYMC9rjoDcd885+yLgqpTcHlY5wKhP0ZQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mjvzgTLMhkww2r3kNof2eSlKBL96ZbpCP7evyBPOFZgPEZj34wvk6HdsLWqgemyLj
	 APwi9OJnEAK+W8cX7g1ohaSk2zZ1WO1ei7Ut8gFTV+8aZqBcHSL39zlA+ifr6qniUB
	 rClkDuW9RhLoZSWRNWFmjUKKf3e0jhxA7h/KEINY4Hwp02NPUVv0ASnjJYCCQYKI6q
	 6jCeb9IPJzpfBYKB71JyMaIzJfZMyu0ssB6bYvQYUrg3B8HGXCGI3kR3tLdR5+G2ka
	 NBnO0hGAUnzYOdS/1mx0n/AdeKwaSnsEcGaTFojQfXAA9PwZ4UhDOGbH1DJRxSCfdF
	 YYjGc3RVkiOMQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:37 +0100
Subject: [PATCH RFC 18/30] dcache: add d_dead() and d_idle()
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
Message-Id: <20261221-work-dentry-atomic-v1-18-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=5746; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Qd8vPVrpmy0wuXFO/WDRWGiwAStKZNz2uOue75ssmNo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagHbsc9xwv6HnTwgTNH8ofcC96Vg4U7AiVp9
 ATgB1z8D3OJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoBwAKCRCOsFbVPuyx
 LZ5jD/wNKkRszdmXTaZ/nKUPhb5Oxlp2/vlK6syZbvdlfRjWR6P18066PCI7HyuccaSrSukCw43
 5toAdESfjpfJfTQN0Rf07mcZ2yZxPPsxUvoEl3xwkojToRAkitpApQrZ/8h4mNT+zTP3vWb7HZJ
 sw//N19celc8QLnCVvY2A+awXf7BFxht67U+yNp0DLSFjeqYjYilcTImgTh8BwpBTC0wrnZ4hj1
 fdsMA7pmTiTOp2ChICWx+PjbLGdX3Ny78QA6Lo6uaODzDGlOTFD7TkXzcYbM3vzTy7TTCHxKIS8
 8MZ1f3ALqeuB8r5Qs2/dbX9gSKkSr3dyI+agVATkNTi+TfN9KrMNlN2RuAxSU0ZkWJp1hnUB9vn
 c3cMGt0S1HVs8UiGHEaxS20vPBssk7K8capdMKd7n6oC7S/D9Obj74vcFoJ02ggKq+BRnmZWzxm
 qtAJPEeDFdwVBs8gTM+/yBH0sMtQtJMAZuav0C4cvC/XWPBMHxCdbKHscM3YPY4Ju8pI7gjJvCj
 2pPRsAUJCFs7Okz1AzdAssFcbcd9357OVFwk4a4jCflUf3DhN+fUI7EL1A37h2boHk2ShCiHb51
 iQdB34DxwcY054BcE9vDso91rlXsxcl1tW3d+uCmLet5Tc1MVgQrRvU9Wn8lH3MIDVljFNwHVm8
 zTGMmQACU4xAvoQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

There are two things the dcache wants to know about the reference count
of a dentry that aren't a number. Whether the dentry is dead and
whether it is idle, i.e., whether it has no references and isn't dead.
The former is lockref_is_dead() today. The latter is what the code that
kills dentries and the code that moves them to a shrink list look at
and they read ->d_lockref.count directly.

Add a helper for both. ceph wants to know whether a dentry is dead as
well so d_dead() goes into the header.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ceph/dir.c          |  2 +-
 fs/dcache.c            | 27 ++++++++++++++++++---------
 include/linux/dcache.h | 15 +++++++++++++++
 3 files changed, 34 insertions(+), 10 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 7524127f2ff9..5af2fc681a04 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1687,7 +1687,7 @@ __dentry_leases_walk(struct ceph_mds_client *mdsc,
 		if (!spin_trylock(&dentry->d_lock))
 			continue;
 
-		if (lockref_is_dead(&dentry->d_lockref)) {
+		if (d_dead(dentry)) {
 			list_del_init(&di->lease_list);
 			goto next;
 		}
diff --git a/fs/dcache.c b/fs/dcache.c
index cbfd85a425a0..38b9e187ff2e 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -445,6 +445,15 @@ static inline void __d_clear_type_and_inode(struct dentry *dentry)
 		this_cpu_inc(nr_dentry_negative);
 }
 
+/*
+ * An idle dentry has no references and isn't dead. It sits on the LRU or is
+ * about to be put there or to be killed.
+ */
+static inline bool d_idle(const struct dentry *dentry)
+{
+	return !dentry->d_lockref.count;
+}
+
 #define DENTRY_WARN_ONCE(condition, dentry) \
 	WARN_ONCE((condition), "dentry=%p d_flags=0x%x\n", (dentry), (dentry)->d_flags)
 #define D_FLAG_VERIFY(dentry, x) \
@@ -453,7 +462,7 @@ static inline void __d_clear_type_and_inode(struct dentry *dentry)
 static void dentry_free(struct dentry *dentry)
 {
 	DENTRY_WARN_ONCE(d_really_is_positive(dentry), dentry);
-	DENTRY_WARN_ONCE(!lockref_is_dead(&dentry->d_lockref), dentry);
+	DENTRY_WARN_ONCE(!d_dead(dentry), dentry);
 	D_FLAG_VERIFY(dentry, 0);
 	if (unlikely(dname_external(dentry))) {
 		struct external_name *p = external_name(dentry);
@@ -798,7 +807,7 @@ static bool lock_for_kill(struct dentry *dentry)
 {
 	struct inode *inode = dentry->d_inode;
 
-	if (unlikely(dentry->d_lockref.count)) {
+	if (unlikely(!d_idle(dentry))) {
 		spin_unlock(&dentry->d_lock);
 		return false;
 	}
@@ -822,7 +831,7 @@ static bool lock_for_kill(struct dentry *dentry)
 		inode = dentry->d_inode;
 	} while (inode);
 	rcu_read_unlock();
-	if (likely(!dentry->d_lockref.count))
+	if (likely(d_idle(dentry)))
 		return true;
 	if (inode)
 		spin_unlock(&inode->i_lock);
@@ -916,7 +925,7 @@ static struct dentry *dentry_kill(struct dentry *dentry)
 	spin_unlock(&dentry->d_lock);
 	if (likely(can_free))
 		dentry_free(dentry);
-	if (parent && parent->d_lockref.count) {
+	if (parent && !d_idle(parent)) {
 		spin_unlock(&parent->d_lock);
 		return NULL;
 	}
@@ -1019,7 +1028,7 @@ static noinline bool fast_dput_slowpath(struct dentry *dentry, int ret)
 	 * else could have killed it and marked it dead. Either way, we
 	 * don't need to do anything else.
 	 */
-	if (dentry->d_lockref.count || retain_dentry(dentry, true)) {
+	if (!d_idle(dentry) || retain_dentry(dentry, true)) {
 		spin_unlock(&dentry->d_lock);
 		return true;
 	}
@@ -1158,7 +1167,7 @@ EXPORT_SYMBOL(d_make_discardable);
 bool __move_to_shrink_list(struct dentry *dentry, struct list_head *list)
 __must_hold(&dentry->d_lock)
 {
-	if (likely(!dentry->d_lockref.count &&
+	if (likely(d_idle(dentry) &&
 	    !(dentry->d_flags & DCACHE_SHRINK_LIST))) {
 		if (dentry->d_flags & DCACHE_LRU_LIST)
 			d_lru_del(dentry);
@@ -1854,7 +1863,7 @@ static void shrink_dcache_tree(struct dentry *parent, bool for_umount)
 			spin_lock(&v->d_lock);
 			rcu_read_unlock();
 
-			if (unlikely(lockref_is_dead(&v->d_lockref))) {
+			if (unlikely(d_dead(v))) {
 				// It's doomed; if it isn't dead yet, notify us
 				// once it becomes invisible to d_walk().
 				need_wait = d_add_waiter(v, &wait);
@@ -1940,7 +1949,7 @@ void shrink_dcache_for_umount(struct super_block *sb)
 		spin_unlock(&sb->s_roots_lock);
 		spin_lock(&dentry->d_lock);
 		rcu_read_unlock();
-		if (unlikely(lockref_is_dead(&dentry->d_lockref))) {
+		if (unlikely(d_dead(dentry))) {
 			struct completion_list wait;
 			bool need_wait = d_add_waiter(dentry, &wait);
 
@@ -3094,7 +3103,7 @@ struct dentry *__d_alloc_parallel(struct dentry *parent,
 		spin_lock(&dentry->d_lock);
 		rcu_read_unlock();
 		/* now we can try to grab a reference */
-		if (unlikely(lockref_is_dead(&dentry->d_lockref))) {
+		if (unlikely(d_dead(dentry))) {
 			spin_unlock(&dentry->d_lock);
 			goto retry;
 		}
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index ff5b8786ff4d..82be4718d5e1 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -322,6 +322,21 @@ static inline unsigned long d_count(const struct dentry *dentry)
 	return count > 0 ? count : 0;
 }
 
+/**
+ * d_dead - check whether a dentry is dead
+ * @dentry: dentry to check
+ *
+ * A dead dentry is about to be freed and no one can get a reference to it
+ * anymore. A dentry can't die while its ->d_lock is held so the result is
+ * only stable if the caller holds ->d_lock.
+ *
+ * Return: true if @dentry is dead, false if not.
+ */
+static inline bool d_dead(const struct dentry *dentry)
+{
+	return lockref_is_dead(&dentry->d_lockref);
+}
+
 ino_t d_parent_ino(struct dentry *dentry);
 
 /*

-- 
2.53.0

