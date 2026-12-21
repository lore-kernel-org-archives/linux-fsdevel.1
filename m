Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892187;
	b=VDrywWt8Xcd42MVv3hcoe8yPpnQbPAGYQVqM82cNwVWE7sdAnpwQMzeSPWU6SUbw0Gya
	 VY4+/3BfmUT1CZwuo/KR1FP2chZr+DFN6ZhnQNYsE6SEEDAOU40z3HZCPAXhHw9ZDyigx
	 1CP9MvBzS4t0+ekCGo32zmsSRZPELmMl5mi+zI31mebnSlUUAeAkLJ8KGOr+htkiZL6es
	 b12bIMjVq/dMT4VHsCPztBospiZVcq52xcsFuyJBut3IIeeMGNFmrrA7FMtQi05BwI5ed
	 5hSFmDCaSOpf9G13XB5YnzcRtP/u8esfpfWutl4gu4fmyk+w6Tr+bIgp3EIkG4jH+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892187;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OSxW3tNVygnXfFbd3CTJpkghwTkP74pKbADgxeWPEE8=;
	b=lqXC0c5Uin1jhD2xMijY32cmluaP9DI7vN0pavOZ0Yz45cwZxpSV6LBNda6rnMS99hX/
	 NmFAdxd84rNAXempbodJLPthW2n+LTzmz9gpejPUtqkC37O4Hw6TrVhNvro/mnFICWMJG
	 tF37YPZAzkAETPEtdl1TpUpeHghXel+SFKjJCZLUQu7XjH5KjWXiKz6HrmHokbdtcnDRh
	 0XFYV7C8uDU08dckJKSeC27m9TxzSQi/P+zI6gY7qj3FW0WjdCHXCsi0bfkzrovkUYUzq
	 HWDq2IvYZqQAYyVRw4sw2wALRqfdPqmo7s4Ty865wHKLE8Kh72BMgjEYstWQXHZ0NIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIHuqFn1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CA9606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIHuqFn1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFAEA1F000DB;
	Mon, 21 Dec 2026 22:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892186;
	bh=OSxW3tNVygnXfFbd3CTJpkghwTkP74pKbADgxeWPEE8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eIHuqFn1g+9uJsIF3oXMrxXwsFCOCC3PRLXyrXHlLNyrUCxN5Kw3TteNDAG4c9lYk
	 NGUzh8CQfpz43CJNZrUqQcS3iuLJ+KEoatZ/brBaEpTcGKrMIwRq3lgNyj80H+K54l
	 wrNpfNoqk1CNKlWlPRO7s3Hsesyv0SHiJv263reD1/hw1XPZTywoShEk2KjQNBBuAx
	 RRDhb+v9z45Pwh2WSbV6bVcenY4peIYLFE89NB92mE0vKHtEvEYBThAaJCgfbLTeaV
	 df8TfuvZo99sJ5TzO2gb0T8o5qugLF90rPCERXyx7YmK1iryHBjCJVShPH1Vwl0d7C
	 nMO3aQ4oP62Ww==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:36 +0100
Subject: [PATCH RFC 17/30] dcache: use d_count() to read the reference
 count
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
Message-Id: <20261221-work-dentry-atomic-v1-17-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=6141; i=brauner@kernel.org;
 h=from:subject:message-id; bh=b5LI0lvND8HnJXMPJwG5uTf0C4yJhHqFEzqE9tmbYmQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagFDobhfLsB0ikDSU7FMQUULk5KDb7gVsR84
 tezBsVORXSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoBQAKCRCOsFbVPuyx
 LW2sEADlrTOR9kAufnyekq9UXF/+IyuRkDi1hTBHT5aMzGs6GPJPSx0YKywHfHqoW8L+mukGIZL
 GgyJhCGpJwZxwZ/MyK+Jk/nRsLOikrriXTLW81LGxD20XN+TINjR+XqfYSsZErOQOMoPyTriSXm
 ZJqNqLRSmvcn+jk7qJ7R+4ZXKZXE3NBOchvTALvoEdWbYe6J1vWeW2Jr9Y7xK/pkActP1oeXFHE
 fnmoaSoekjNyHGOP0cEDb30IoXIqs+iC0I0umdwCF/Ph9SdgMbRRhApeF11pKU3T99DsFWHwXjl
 ottBnZlPnfD0pnZKJxrkf8Qxsa7cvoLCAAPVCRL02+nIp+G44u4NhWe9R+VRRYbIkxgaHLgA6m9
 BG8U+C8zEj5fWkfr2siFAzpd0M42cUyksnKBdCGUVD3mB+Rjv0fQRD2J+VNrEovoAFLOjiGauZ7
 JlTJyWFKj/e+RhKrSGRy6KOHof5Wb9g0havpvbJmlwI0IhnE+UFtLEu68XiWEbr9BQVjPiG0l59
 LwdibFb4r7ERCxSKGnJFJEthUufIj/4+TyHXL4k1doqPZGiq6t7dOWHRdBoNrbd6WMaafFUPTgH
 pb2Sgp6WVjUyoipAbu1t5Xa6IuKKT0YasOwqdD2VzOd6ibgrIwJcA9S3vQaZfYT/tjeUzKuTg/V
 1J7dsjiBhzJSn1Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A lot of places want to know how many references a dentry has and read
->d_lockref.count directly for that. The dcache does it and so do ceph
and overlayfs. Use d_count() for all of them.

Use it instead of lockref_is_dead_or_zero() as well. d_count() is zero
for a dentry that is dead.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ceph/dir.c          |  4 ++--
 fs/dcache.c            | 20 ++++++++++----------
 fs/overlayfs/namei.c   |  4 ++--
 include/linux/dcache.h |  2 +-
 4 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index f35347d87e55..7524127f2ff9 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1704,7 +1704,7 @@ __dentry_leases_walk(struct ceph_mds_client *mdsc,
 		} else if (ret == DELETE) {
 			/* stale lease */
 			di->flags &= ~CEPH_DENTRY_REFERENCED;
-			if (dentry->d_lockref.count > 0) {
+			if (d_count(dentry)) {
 				/* update_dentry_lease() will re-add
 				 * it to lease list, or
 				 * ceph_d_delete() will return 1 when
@@ -1782,7 +1782,7 @@ static enum lease_check_result __dir_lease_check(const struct dentry *dentry,
 		/* Move dentry to tail of dir lease list if we don't want
 		 * to delete it. So dentries in the list are checked in a
 		 * round robin manner */
-		if (dentry->d_lockref.count > 0 ||
+		if (d_count(dentry) ||
 		    (di->flags & CEPH_DENTRY_REFERENCED))
 			return TOUCH;
 		/* invalidate dir lease */
diff --git a/fs/dcache.c b/fs/dcache.c
index f905c9d00a80..cbfd85a425a0 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -723,7 +723,7 @@ void d_detach_cursor(struct dentry *cursor)
 		return;
 	d_del_child(parent, cursor);
 	INIT_HLIST_NODE(&cursor->d_sib);
-	WARN_ON(!parent->d_lockref.count);
+	WARN_ON(!d_count(parent));
 }
 
 static inline void dentry_unlist(struct dentry *dentry)
@@ -1006,7 +1006,7 @@ static noinline bool fast_dput_slowpath(struct dentry *dentry, int ret)
 	spin_lock(&dentry->d_lock);
 	rcu_read_unlock();
 	if (ret < 0) {
-		if (WARN_ON_ONCE(lockref_is_dead_or_zero(&dentry->d_lockref))) {
+		if (WARN_ON_ONCE(!d_count(dentry))) {
 			spin_unlock(&dentry->d_lock);
 			return true;
 		}
@@ -1223,7 +1223,7 @@ struct dentry *dget_parent(struct dentry *dentry)
 		goto repeat;
 	}
 	rcu_read_unlock();
-	BUG_ON(!ret->d_lockref.count);
+	BUG_ON(!d_count(ret));
 	dget_dlock(ret);
 	spin_unlock(&ret->d_lock);
 	return ret;
@@ -1411,7 +1411,7 @@ static enum lru_status dentry_lru_isolate(struct list_head *item,
 	 * counts, just remove them from the LRU. Otherwise give them
 	 * another pass through the LRU.
 	 */
-	if (dentry->d_lockref.count) {
+	if (d_count(dentry)) {
 		d_lru_isolate(lru, dentry);
 		spin_unlock(&dentry->d_lock);
 		return LRU_REMOVED;
@@ -1751,7 +1751,7 @@ static enum d_walk_ret select_collect(void *_data, struct dentry *dentry)
 	if (data->start == dentry)
 		goto out;
 
-	if (lockref_is_dead_or_zero(&dentry->d_lockref)) {
+	if (!d_count(dentry)) {
 		__move_to_shrink_list(dentry, &data->dispose);
 		data->found++;
 	}
@@ -1783,7 +1783,7 @@ static enum d_walk_ret select_collect2(void *_data, struct dentry *dentry)
 	if (data->start == dentry)
 		goto out;
 
-	if (lockref_is_dead_or_zero(&dentry->d_lockref)) {
+	if (!d_count(dentry)) {
 		if (!__move_to_shrink_list(dentry, &data->dispose)) {
 			/*
 			 * We need an enter RCU read-side critical area that
@@ -1882,7 +1882,7 @@ static enum d_walk_ret umount_check(void *_data, struct dentry *dentry)
 		return D_WALK_CONTINUE;
 
 	/* root with refcount 1 is fine */
-	if (dentry == _data && dentry->d_lockref.count == 1)
+	if (dentry == _data && d_count(dentry) == 1)
 		return D_WALK_CONTINUE;
 
 	WARN(1, "BUG: Dentry %p{i=%llx,n=%pd} "
@@ -1908,7 +1908,7 @@ static void do_one_tree(struct dentry *dentry)
 	 * An idle one stays until dentry_unlist() so that umount can wait for
 	 * a racing eviction, see lock_for_kill().
 	 */
-	if (unlikely(dentry->d_lockref.count > 1 &&
+	if (unlikely(d_count(dentry) > 1 &&
 		     !hlist_unhashed(&dentry->d_sib)))
 		unlink_secondary_root(dentry);
 	spin_unlock(&dentry->d_lock);
@@ -2938,7 +2938,7 @@ void d_delete(struct dentry * dentry)
 	/*
 	 * Are we the only user?
 	 */
-	if (dentry->d_lockref.count == 1) {
+	if (d_count(dentry) == 1) {
 		if (d_delete_drop(dentry))
 			__d_drop(dentry);
 		dentry->d_flags &= ~(DCACHE_CANT_MOUNT | DCACHE_UNCOVERED);
@@ -3448,7 +3448,7 @@ static void __d_move(struct dentry *dentry, struct dentry *target,
 		d_del_child(old_parent, dentry);
 	d_add_child(dentry->d_parent, dentry);
 	/* Whoever moves the last child out of a directory has it pinned. */
-	WARN_ON(!old_parent->d_lockref.count);
+	WARN_ON(!d_count(old_parent));
 	__d_rehash(dentry);
 	fsnotify_update_flags(dentry);
 	fscrypt_handle_d_move(dentry);
diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index ea406a47eafd..d98e04b13956 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -218,10 +218,10 @@ static struct dentry *ovl_lookup_positive_unlocked(struct ovl_lookup_data *d,
 						 &QSTR_LEN(name, len), base);
 
 	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
-		if (drop_negative && ret->d_lockref.count == 1) {
+		if (drop_negative && d_count(ret) == 1) {
 			spin_lock(&ret->d_lock);
 			/* Recheck condition under lock */
-			if (d_is_negative(ret) && ret->d_lockref.count == 1)
+			if (d_is_negative(ret) && d_count(ret) == 1)
 				__d_drop(ret);
 			spin_unlock(&ret->d_lock);
 		}
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index b284ce0d1790..ff5b8786ff4d 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -405,7 +405,7 @@ static inline bool dget_alias_ilocked(struct dentry *dentry)
 		return dget_not_dead(dentry);
 	// NORCU dentries with zero refcount MUST NOT be grabbed
 	spin_lock(&dentry->d_lock);
-	if (dentry->d_lockref.count > 0) {
+	if (d_count(dentry)) {
 		dget_dlock(dentry);
 		spin_unlock(&dentry->d_lock);
 		return true;

-- 
2.53.0

