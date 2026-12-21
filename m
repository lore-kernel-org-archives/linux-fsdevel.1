Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892215;
	b=skv4wmH8JIp2k06GU1shjDkRGe+0gg0skVh/iBij2MNrT2A+H6ckK3OUrMGQpXepW39h
	 7DS2OpDd7tnR99MHAa5SmtebygBt63oJ2nffUDkuMPxxggP0yxSq+/WyShBQTUHpgh50L
	 LhQCOy/uFHc48KOeHsD3W5NpfMl4jMBEdYx/w/NmTeIFkMmeGdIY5pwNIUnhZTz2DV06C
	 qIQ0xYoFbyO02g7ba6KdguYARNed8gHKyBputZkJ1qSUPbiGsNdgkCErME5jOwUcGeZNw
	 bMOiIWUu9eBrIGEkbqsHBy2aRprjERjRlKLcCtUnEkBbvxovkkeAYpsH5aUnPomszIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892215;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cJbscE3FNem9GxrbaAarEOYGbTFI5FCrfRHoCTR9Ezo=;
	b=j32uc3jk29puhxaVpjPixV3tdRSnYXbnKTht5y6D42qdvxg/J+wMNRyttYMq9Q0io3vP
	 HAl+BWjBpKRrqwPRAYRoKhYVrPCiBRenqgb9mtmfLoSTngY+LnhVK3XLN3T+7x1dxOWCv
	 QUaKKdcLdNVwv1VERUDOulJYLW8yN0/HMpsH8hWQzKd5TH2wlGJ6OiXJljLqZZy7V+mlu
	 mYsmV8iphYb+8PKNBJ1gWIjdtvCR0+AwawmoUZX4LdVbSh/RkzZ9aK3SlQRSM3IWJpKg8
	 XEx429Hm6rqdNrzVuYwTH/DpeDqkNUlyo5t/O9eMWqCx5r0o0/4hwlQDEceuj81+BWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dn2Vht9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5132A606A338
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dn2Vht9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91BF1F000D9;
	Mon, 21 Dec 2026 22:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892214;
	bh=cJbscE3FNem9GxrbaAarEOYGbTFI5FCrfRHoCTR9Ezo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dn2Vht9Nsxl5zwDBuDq1hr/DNfMFpG9fxFvcT+Nqtx7yuGfB2meRRDz4c4u/zOUHN
	 U4YCPku8BUC65kIlLHN4GyKEpjQ6apWhdMDEgZXq0Qk452st54u+85f5no1RsVfKQe
	 BHd4b5seBBFYxdu90GB9fjHoxwibkrvlEJuZRYggPZLV1oAuyq0rZqjJkzSAFG9dux
	 nFY5jt5k3vFWKiBz1GD+cDSXOclaFeMDyfxUTSSLms7PnPe/zT0XoScvz540KZe2WP
	 DrNhdCAtRoTaDUgsIUQFkrtyU4Q6f3dBhqpoA+IRrcELFYWoCIqbvBMRsdiuciKoEE
	 6d3KBrXvTxn3w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:45 +0100
Subject: [PATCH RFC 26/30] nfs: freeze the reference count in nfs_unlink()
 and nfs_rename()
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
Message-Id: <20261221-work-dentry-atomic-v1-26-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3669; i=brauner@kernel.org;
 h=from:subject:message-id; bh=shGLsw2Tbqo+YG8YLy6WrTQhiAughsAqEHRyKQH0W4w=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagUAcA3GmcGaiPH+1ipmFHVRm+N4d8GWZW+T
 Wz1fXaI7VCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoFAAKCRCOsFbVPuyx
 LbXDD/0YkNy3SQhJkNBX1jSQ4V13goqhDyKSM1icMhWRysuIVF0m6RTjO63p4hGuByjax15NTBE
 ykpzPiJGnoiFrB7c75fyhIs6+qx9mhV3YK8u99xqGcvxLHhCFv0RFFU1LYVKSDnd7N0E+QBX0a1
 mPNSUtOu55S546vUhLXK824UnWthzr6llH8pExDs8hFe/N38OKHokRyFQoyFOgahir1OmQk6K6d
 k1l0ElqqoSCnOrKIpvdIZAyKgg7X53RGXX+VtSvH9GIqB+P0sbbH7rHdcajQOFapnZXUH/DHGsb
 tXk33RCUk3YqeB7385b8ufL1NnFbU+BtXn/KOhBk1day5DYU9Czuupx5jEx9y1CDVaPBg2WnvTJ
 EGIvOokAWi0njmyv/mmeQ3n7Qy99oHLod2wAPF+NCCB/H0a+qw+XbcNKbo9+7smR8uFsUwGO55m
 JWk5so0CEuCnuTrnQcPBPLU5TsxrUdApLDcOWTbsZczQqL0kkrImrBkWlkcHhnKaEId1Lo1KEzW
 g51UjnHux10eBeoEUKaSBo9qTm7h33OPL/ohPV5SUCmPJSapUNCtYYbyjqHLsJflQ56yl9kML5V
 Kxrm1VCdKqRe7b5iNumIlJgvqnK2t6xrujFVFFRzxuzs18q28xfn1Ky1HsMAoyN33Xo4GJT8JFG
 A9TM+efFCI3hDQA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

nfs_unlink() checks the reference count of the dentry to decide whether
it has to do a silly rename. If it doesn't it blocks revalidation of the
dentry under the same ->d_lock and ->d_revalidate() waits until the file
has been removed on the server. nfs_rename() does the same for its
target.

The comment in block_revalidate() says that any new reference that could
lead to an open takes ->d_lock. That isn't the only way to get one. If
->d_revalidate() returns -ECHILD in RCU mode we drop out of RCU lookup
and lookup_fast() takes a reference to the dentry without ->d_lock
before it calls ->d_revalidate() again. On NFSv3 that is the case for
every open of a regular file by default.

So the lookup either takes its reference before the check and is counted
or it takes it after the dentry was blocked and waits. That only works
because a reference can't be taken in between while ->d_lock is held.

Use d_lock_frozen() and d_unlock_frozen() to say so. Freezing the count
doesn't do anything yet.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/nfs/dir.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 874b58f67749..38370d47a10d 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1910,6 +1910,10 @@ static void block_revalidate(struct dentry *dentry)
 	 * Holding this lock ensures we cannot race with
 	 * __nfs_lookup_revalidate() and removes and need
 	 * for further barriers.
+	 *
+	 * A lookup that leaves RCU mode takes its reference
+	 * without ->d_lock. The callers freeze the count so
+	 * that it has to wait for ->d_lock as well.
 	 */
 	lockdep_assert_held(&dentry->d_lock);
 
@@ -2655,10 +2659,10 @@ int nfs_unlink(struct inode *dir, struct dentry *dentry)
 		dir->i_ino, dentry);
 
 	trace_nfs_unlink_enter(dir, dentry);
-	spin_lock(&dentry->d_lock);
-	if (d_count(dentry) > 1 && !test_bit(NFS_INO_PRESERVE_UNLINKED,
-					     &NFS_I(d_inode(dentry))->flags)) {
-		spin_unlock(&dentry->d_lock);
+	if (d_lock_frozen(dentry) > 1 &&
+	    !test_bit(NFS_INO_PRESERVE_UNLINKED,
+		      &NFS_I(d_inode(dentry))->flags)) {
+		d_unlock_frozen(dentry);
 		/* Start asynchronous writeout of the inode */
 		write_inode_now(d_inode(dentry), 0);
 		error = nfs_sillyrename(dir, dentry);
@@ -2672,12 +2676,12 @@ int nfs_unlink(struct inode *dir, struct dentry *dentry)
 	error = -ETXTBSY;
 	if (WARN_ON(dentry->d_flags & DCACHE_NFSFS_RENAMED) ||
 	    WARN_ON(dentry->d_flags & DCACHE_NFSFS_BLOCKED)) {
-		spin_unlock(&dentry->d_lock);
+		d_unlock_frozen(dentry);
 		goto out;
 	}
 	block_revalidate(dentry);
 
-	spin_unlock(&dentry->d_lock);
+	d_unlock_frozen(dentry);
 	error = nfs_safe_remove(dentry);
 	nfs_dentry_remove_handle_error(dir, dentry, error);
 	unblock_revalidate(dentry);
@@ -2869,11 +2873,10 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		    WARN_ON(new_dentry->d_flags & DCACHE_NFSFS_BLOCKED))
 			goto out;
 
-		spin_lock(&new_dentry->d_lock);
-		if (d_count(new_dentry) > 2) {
+		if (d_lock_frozen(new_dentry) > 2) {
 			int err;
 
-			spin_unlock(&new_dentry->d_lock);
+			d_unlock_frozen(new_dentry);
 
 			/* copy the target dentry's name */
 			dentry = d_alloc(new_dentry->d_parent,
@@ -2892,7 +2895,7 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			block_revalidate(new_dentry);
 			must_unblock = true;
 			new_gencount = NFS_I(new_inode)->attr_gencount;
-			spin_unlock(&new_dentry->d_lock);
+			d_unlock_frozen(new_dentry);
 		}
 
 	}

-- 
2.53.0

