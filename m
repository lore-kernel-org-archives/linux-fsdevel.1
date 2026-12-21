Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892149;
	b=wbtkmZCFKWkAW+nwTRB83xGfuUxwYB6yMdu73bJpADQiwFNkL0IlUjk+2+3Oz+gjzioj
	 QhtWqIeyx9ViiSJMkrDnycY6z8Zrdp9ITip4ayKhfyz3+Ed8zmfASulgQYB4lLCYuiEvc
	 1/vN9vtroDsXMa/h0M8Rj8tG9QZOJ6oBTh4p3JLgi5zTz2LhfbW96CJ8HiWf7gyP6IDuX
	 hsUTUneoExMvQsuvv08L8zp6oXsG+PnnP7HnclqkUMZFpt+Q+M7AjLgSnflStSNwEJr09
	 Qzhh6h/tvYFjmGPPDC+KchdiFUp5rO8cgR4s20wcN7VUtyG3r9aF/WyToszuZSi88kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892149;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VXPfA560Xw9d6nIcVshf/AWYwLT49LSk9/1jeeZY2hw=;
	b=Ly+mBJimutSzJqrTZWc6yUIlyfiTKjSc6YcNHbILHCNlhzwvOqIpzLdkWOnTfBoxFYjl
	 oTqm9UBwZ8eC0h6HGKoIL3isgvLPBXM3afQrFItVSaxN6iJE+rRlhpVKnt1D7YLtyvES/
	 CWaE+EwWxyo2cspzptIhnCKYqdfLBoBzhtDW4dV2juQdSmTYIbpOUoq0o3JENTqzAJMHh
	 wTKCfbqRv6lnYS/RGtThCer5ZxwOFtOMvazt/7DA5dqC3cnotw6xY7GQzYx/fdKOrvifQ
	 BB3dl5tCc17zDSaXYz6qiN/WWIearp5/ChIDzuw7pz1eky92WP2PmdPdd8Wtan36Pkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZXXbh9i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2800A606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZXXbh9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83F031F008B3;
	Mon, 21 Dec 2026 22:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892148;
	bh=VXPfA560Xw9d6nIcVshf/AWYwLT49LSk9/1jeeZY2hw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eZXXbh9ibrvPOomi5yaIhel0Bp1wFIxuu3wFSfgDUnrTgbWnKaxA23MBnEf9qSjAe
	 0v8FTANf8+RZ5PcrtY2rX2n/T/m0Tb2jKvFoRtdt8PEEcdtm3aUHB/9qLroO5d7UX1
	 Vp/hYuuCp6d0GBiGHZ1+Ootf717LkRKNSlJwKuLEKtXCwsVow9e6HlTJ4A5Jo4AapX
	 OMT58gZFgoEwiHsvMF3QB67Qww9+IgXlUvvK0yNvEqhJ5gms5v8D2XzbhPTDd7Jbf8
	 VYcoRyr41SRhySKC7552yAON2Z0502abF67Mx3eUTCFG4r/F7Fvne0BIq7kIprcH4F
	 iswgOo+k0R4gQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:25 +0100
Subject: [PATCH RFC 06/30] nfs: block revalidation with DCACHE_PRIVATE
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
Message-Id: <20261221-work-dentry-atomic-v1-6-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=4859; i=brauner@kernel.org;
 h=from:subject:message-id; bh=zqyIooMlZKQ4SnRwVDuNpD31Tjf/NHlAzBSE5E8OBRU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKafzLfj0J+/+OOjz/QePrR0JAU8kJDEk8weFh
 i7ld95zdLqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn8wAKCRCOsFbVPuyx
 Lf7/EADPzUhzGIccXVKskpZ5ec+t8JKEzgXxmH0CIzr3veyGhVawQBf+xmC9o5A+Ui1++v699dy
 ds/S/qaX5/lw6WMvU/8Dse5quXvJZtjo3B5ZBZgwg1e68HROuK9HCAQErGVUgMd/vHv1SDoc7yK
 UFxLuvL6OTJ0dYBOw9f849cF2/uxUdhIjEjzbHMtpl00qHfJ+HwslExjCqHlJKMOeIUq8CiiQod
 rrVW3Bg/Cz83l8RIrjBQVYu4dO6j+M0V3B4mc/TjjKiRmJav9Z6j7gHKhJbmhv+EjO0pofH68le
 J29EqS/rPGY9cci7mKUpLuwPsYkqZOb+CYzOAyuJZpmE2t+XUt/+XcR0MDpjLoZ1elaKvoJwRwp
 uRwlQDN9o+oC6jAXrvnXUkd0fv8dJFEwBLxPbyZ052co2+rp9bYVisBg/HXSVSVnrGDbJ9QEpvJ
 haQoiH2f2cfo/59qeneIY1qQYy8PvEdomIzbVapmwdvw0HAFE6JVa4XvbD/7DpsVMiolIifjBxq
 OUcYQc2c5Y9djHVNbd1FMMm8EVzqv99tJsXswSM7cgU+J4qWZ8f45cg23IXgqx3dQjf5vSNbDED
 8a2hkx7JJgPp6ZQQgu14VL708WzkcnbJYxuGUq/AbPxc1bfDTVSpTp1FzxPtHXFllNKqlBehlFl
 9ttoM2e10sJpCYQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

nfs_unlink() and nfs_rename() set d_fsdata of the dentry that is about
to go away to NFS_FSDATA_BLOCKED so that ->d_revalidate() waits until
the server has removed the file. We have DCACHE_PRIVATE for this now and
cifs already uses it in the same way. So set DCACHE_PRIVATE in d_flags
instead and wait on d_flags.

This means d_fsdata is only ever a pointer to the devname or to the
sillyrename data. block_revalidate() doesn't have to free an old devname
before it overwrites d_fsdata anymore. If there still is one it is freed
when the dentry is released.

Note that unblock_revalidate() has to take d_lock now because d_flags
may only be changed with d_lock held.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/nfs/dir.c           | 30 +++++++++++++++---------------
 include/linux/nfs_fs.h |  6 +++---
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index bca463be6069..d67ddc060d96 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1824,13 +1824,13 @@ static int
 __nfs_lookup_revalidate(struct dentry *dentry, unsigned int flags)
 {
 	if (flags & LOOKUP_RCU) {
-		if (dentry->d_fsdata == NFS_FSDATA_BLOCKED)
+		if (READ_ONCE(dentry->d_flags) & DCACHE_NFSFS_BLOCKED)
 			return -ECHILD;
 	} else {
 		/* Wait for unlink to complete - see unblock_revalidate() */
-		wait_var_event(&dentry->d_fsdata,
-			       smp_load_acquire(&dentry->d_fsdata)
-			       != NFS_FSDATA_BLOCKED);
+		wait_var_event(&dentry->d_flags,
+			       !(smp_load_acquire(&dentry->d_flags) &
+				 DCACHE_NFSFS_BLOCKED));
 	}
 	return 0;
 }
@@ -1845,9 +1845,6 @@ static int nfs_lookup_revalidate(struct inode *dir, const struct qstr *name,
 
 static void block_revalidate(struct dentry *dentry)
 {
-	/* old devname - just in case */
-	kfree(dentry->d_fsdata);
-
 	/* Any new reference that could lead to an open
 	 * will take ->d_lock in lookup_open() -> d_lookup().
 	 * Holding this lock ensures we cannot race with
@@ -1856,12 +1853,15 @@ static void block_revalidate(struct dentry *dentry)
 	 */
 	lockdep_assert_held(&dentry->d_lock);
 
-	dentry->d_fsdata = NFS_FSDATA_BLOCKED;
+	dentry->d_flags |= DCACHE_NFSFS_BLOCKED;
 }
 
 static void unblock_revalidate(struct dentry *dentry)
 {
-	store_release_wake_up(&dentry->d_fsdata, NULL);
+	spin_lock(&dentry->d_lock);
+	store_release_wake_up(&dentry->d_flags,
+			      dentry->d_flags & ~DCACHE_NFSFS_BLOCKED);
+	spin_unlock(&dentry->d_lock);
 }
 
 /*
@@ -2591,13 +2591,13 @@ int nfs_unlink(struct inode *dir, struct dentry *dentry)
 		goto out;
 	}
 	/* We must prevent any concurrent open until the unlink
-	 * completes.  ->d_revalidate will wait for ->d_fsdata
+	 * completes.  ->d_revalidate will wait for DCACHE_NFSFS_BLOCKED
 	 * to clear.  We set it here to ensure no lookup succeeds until
 	 * the unlink is complete on the server.
 	 */
 	error = -ETXTBSY;
 	if (WARN_ON(dentry->d_flags & DCACHE_NFSFS_RENAMED) ||
-	    WARN_ON(dentry->d_fsdata == NFS_FSDATA_BLOCKED)) {
+	    WARN_ON(dentry->d_flags & DCACHE_NFSFS_BLOCKED)) {
 		spin_unlock(&dentry->d_lock);
 		goto out;
 	}
@@ -2786,13 +2786,13 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	 */
 	if (new_inode && !S_ISDIR(new_inode->i_mode)) {
 		/* We must prevent any concurrent open until the unlink
-		 * completes.  ->d_revalidate will wait for ->d_fsdata
-		 * to clear.  We set it here to ensure no lookup succeeds until
-		 * the unlink is complete on the server.
+		 * completes.  ->d_revalidate will wait for
+		 * DCACHE_NFSFS_BLOCKED to clear.  We set it here to ensure no
+		 * lookup succeeds until the unlink is complete on the server.
 		 */
 		error = -ETXTBSY;
 		if (WARN_ON(new_dentry->d_flags & DCACHE_NFSFS_RENAMED) ||
-		    WARN_ON(new_dentry->d_fsdata == NFS_FSDATA_BLOCKED))
+		    WARN_ON(new_dentry->d_flags & DCACHE_NFSFS_BLOCKED))
 			goto out;
 
 		spin_lock(&new_dentry->d_lock);
diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
index 2ffb1cd724d2..f0977e06d306 100644
--- a/include/linux/nfs_fs.h
+++ b/include/linux/nfs_fs.h
@@ -678,10 +678,10 @@ static inline bool nfs_ooo_test(struct nfs_inode *nfsi)
  * instead. If it is opened *after*, then we need to create or will fail.
  * If we allow the two to race, we could end up with a file that is open
  * but deleted on the server resulting in ESTALE.
- * So use ->d_fsdata to record when the unlink is happening
- * and block dentry revalidation while it is set.
+ * So use the filesystem's flag in ->d_flags to record when the unlink is
+ * happening and block dentry revalidation while it is set.
  */
-#define NFS_FSDATA_BLOCKED ((void*)1)
+#define DCACHE_NFSFS_BLOCKED DCACHE_PRIVATE
 
 # undef ifdebug
 # ifdef NFS_DEBUG

-- 
2.53.0

