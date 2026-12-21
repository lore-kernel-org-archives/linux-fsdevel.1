Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892183;
	b=OmbIfoaGdKutBW2Azd1ycK3XACJLG2KK58sxdFkrRQS7qqCcfeiSlvLohezWiqjMq9bE
	 k0UVxzq4yivZnLlPsnDm7qKQe/2jWL/Iq9Kj4iRJzLdzm1re/7+6iBYhM98CIPKDCrF9G
	 LycOnRx6IU0fUe303o4/fv51iV+Cq5yletBChLFNhhJ3GoqLp+09oRxw4aTZ1JO4pjIqx
	 se++9G7+/ppoNcf6a3HV+SolkcDb43ZCdE2E2ItMbpivpiXuav6C2CJBfaHTfTsnd+qNg
	 rV4CU6K43hje28Shiscv/24ZmVm4oVaXtImrXCBNN/PeE4Tv7GAuKSo/qV8VVfYUefg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892183;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IZvK3rnOkmfL8Su4Tg61e+de+yP5Q9szkbO5rY33AdM=;
	b=0Vbv5rpLclStG+kFSs1hD2eFBAn+ujhb1xlBCj4Cj6WI0y6G2vR28K7lFCQNZAe/cXju
	 4a/YT/JCK5l7BhCMo4NGESfDc77S6+jWUHEIFutdSatQco1390bP0xviibzfeFvSKg7lN
	 isXaDr75L8fFGY2bUAjWLZ8VGTHscr+0MPUfE+4jNE7OmVpTuO1HJJMXPkEgvhk3EdCh+
	 uyA5Z7UDK6kqHZQFaCzQVcaT3ElR2nnOx82+MN7U2Vjwf/RbM8anpBHv6OwPVkJdNL+b+
	 7ONsL03915EA7xDE6P6chJQ2wvG2Pk60B6KHkezk+uu2ujaS937s8rMHsREJCSTyniw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnLrCrRv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F5F606A330
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnLrCrRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DFBA1F000DB;
	Mon, 21 Dec 2026 22:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892183;
	bh=IZvK3rnOkmfL8Su4Tg61e+de+yP5Q9szkbO5rY33AdM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dnLrCrRvjtuog+A8djym6ejx6PjACHiSNAglaX4Ywkfxg3qZxh4cGnCm/22Cvn0Cu
	 EU+V0QHbOYco6nZ/LJCJKx3ruDw4mL4seJrdqIotQfALHV25NyXLN2x1gjCw6mn2zJ
	 5K9ck+aI8UZbDlCVpOBE0Cfx1hz2v06B9BFOAqssHR7ZHd6zj4ZFK8g/pG87UiyLzQ
	 OKBYm+I2lIVGrbBVkpUN80qplR3ojM7UADutWWUvG4yDzQxnTy4jQ6uUYj3wiGCCOI
	 pgM8bGdny1L3Qz0e5N1LiJe4HbI/y35xm9Klx054WJ8NBRvFs4GEYRPnz4HDRUSihM
	 DaIdGv2SwWc6A==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:35 +0100
Subject: [PATCH RFC 16/30] dcache: let d_count() return the number of
 references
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
Message-Id: <20261221-work-dentry-atomic-v1-16-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=5011; i=brauner@kernel.org;
 h=from:subject:message-id; bh=hLOBaEzSw2R0ByC9BjqDQXj6QBY1goEPMIdfcHYXARA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagDjpGHGrmZSZFXeTrJF/6v9GLj+ob+x0mQt
 YbBdXx5Es+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoAwAKCRCOsFbVPuyx
 LQo4EACZtRh1kDN/7kGX3Mse/yjAor7EDc2twmJ4xQ778mIBHtvG55uEXm+fpf02euDvyNMR32G
 SYgirhdFG8z69a/yjnLnt7ZUP7xyPhDpLvGif5xZ+ybf5NCVE0FFagvG8ESO1957FjIX/3tyUe5
 AuqesjOlFKI6OYoqs96vQe0gQeJhWFzKxWNNhWoYfTbxRgPdTbpD2QKAhDYZwupQMT3jZDuEE6n
 7XJGZxtvGFMbQH5U9JZ8zuGY3pss0afJIBx0fMeeSBM64/w8JuK96LvSLmgqzXis+8992w+8y4T
 7AcOOeMZNAUoReTuzLjFSDRFxKRQs4mBygZSIEHhe9X+iin+Bo9A9Zc3Xv/EbFiJkWUN5+d/FCT
 2OACthz75Zteg9zG0B918ZvSyZ35VD1mBCPBEOkBiprWuaHIRn6KIXiax4SEyd4q9NKRTcYlAMp
 XcXPlEjil/vB2aWs9njijhfZwo1jwzdebDr7fM+oKH2sMLlou5IWm2aogJDiE3zzgv/Rd0gi7ZT
 qVqpBbQK3Iqt2C6ZOEUdI+gxzjFOXFucQOZReegsYpRyfgDOd54zIs7dQw8znJnKm6UE/h4Ga7Y
 XfTULWQcA+n3oX6DFK6Hu2TEw8OJRAw19JWDDKhtB822HTU+lmGihXBlqsWG5wZWcLmuzjJw+LV
 GGDV3be9tGcyERA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

d_count() returns ->d_lockref.count as an unsigned int. So for a dentry
that is dead it returns a huge number and autofs casts it back to an int
to find out. And an unsigned int won't be able to hold the reference
count of a dentry once that isn't an int anymore.

Let d_count() return an unsigned long and let it return zero for a dead
dentry. A dead dentry doesn't have any references.

All callers either hold a reference to the dentry, in which case it
can't be dead, or they compare the count with a small number or print
it. Adjust the format strings and the check in autofs.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/autofs/root.c       |  2 +-
 fs/ceph/inode.c        |  2 +-
 fs/ceph/mds_client.c   |  2 +-
 fs/configfs/dir.c      |  2 +-
 fs/nfs/dir.c           |  2 +-
 fs/nfs/unlink.c        |  2 +-
 fs/orangefs/namei.c    |  2 +-
 include/linux/dcache.h | 12 ++++++++++--
 8 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/fs/autofs/root.c b/fs/autofs/root.c
index 28f38f5d0236..4479460c21b7 100644
--- a/fs/autofs/root.c
+++ b/fs/autofs/root.c
@@ -154,7 +154,7 @@ static struct dentry *autofs_lookup_active(struct dentry *dentry)
 		spin_lock(&active->d_lock);
 
 		/* Already gone? */
-		if ((int) d_count(active) <= 0)
+		if (!d_count(active))
 			goto next;
 
 		qstr = &active->d_name;
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 9bd117ce4c7c..aca59818307c 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1637,7 +1637,7 @@ static int splice_dentry(struct dentry **pdn, struct inode *in)
 	}
 
 	if (realdn) {
-		doutc(cl, "dn %p (%d) spliced with %p (%d) inode %p ino %llx.%llx\n",
+		doutc(cl, "dn %p (%lu) spliced with %p (%lu) inode %p ino %llx.%llx\n",
 		      dn, d_count(dn), realdn, d_count(realdn),
 		      d_inode(realdn), ceph_vinop(d_inode(realdn)));
 		dput(dn);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 061ada405bba..fb1f8798b588 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3078,7 +3078,7 @@ char *ceph_mdsc_build_path(struct ceph_mds_client *mdsc, struct dentry *dentry,
 	else
 		path_info->vino.snap = CEPH_NOSNAP;
 
-	doutc(cl, "on %p %d built %llx '%.*s'\n", dentry, d_count(dentry),
+	doutc(cl, "on %p %lu built %llx '%.*s'\n", dentry, d_count(dentry),
 	      base, PATH_MAX - 1 - pos, path + pos);
 	return path + pos;
 }
diff --git a/fs/configfs/dir.c b/fs/configfs/dir.c
index 0c80feec5926..d65c18d988c5 100644
--- a/fs/configfs/dir.c
+++ b/fs/configfs/dir.c
@@ -427,7 +427,7 @@ static void configfs_remove_dir(struct dentry *d)
 			d_drop(d);
 	}
 
-	pr_debug(" o %pd removing done (%d)\n", d, d_count(d));
+	pr_debug(" o %pd removing done (%lu)\n", d, d_count(d));
 
 	dput(parent);
 }
diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 4729e68ec4b9..874b58f67749 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2847,7 +2847,7 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	if (flags)
 		return -EINVAL;
 
-	dfprintk(VFS, "NFS: rename(%pd2 -> %pd2, ct=%d)\n",
+	dfprintk(VFS, "NFS: rename(%pd2 -> %pd2, ct=%lu)\n",
 		 old_dentry, new_dentry,
 		 d_count(new_dentry));
 
diff --git a/fs/nfs/unlink.c b/fs/nfs/unlink.c
index 990be892a4fe..5b00a4e48451 100644
--- a/fs/nfs/unlink.c
+++ b/fs/nfs/unlink.c
@@ -481,7 +481,7 @@ nfs_sillyrename(struct inode *dir, struct dentry *dentry)
 	struct rpc_task *task;
 	int            error = -EBUSY;
 
-	dfprintk(VFS, "NFS: silly-rename(%pd2, ct=%d)\n",
+	dfprintk(VFS, "NFS: silly-rename(%pd2, ct=%lu)\n",
 		dentry, d_count(dentry));
 	nfs_inc_stats(dir, NFSIOS_SILLYRENAME);
 
diff --git a/fs/orangefs/namei.c b/fs/orangefs/namei.c
index 32b7769ea49c..0da6bdd55891 100644
--- a/fs/orangefs/namei.c
+++ b/fs/orangefs/namei.c
@@ -379,7 +379,7 @@ static int orangefs_rename(const struct mnt_idmap *idmap,
 		return -EINVAL;
 
 	gossip_debug(GOSSIP_NAME_DEBUG,
-		     "orangefs_rename: called (%pd2 => %pd2) ct=%d\n",
+		     "orangefs_rename: called (%pd2 => %pd2) ct=%lu\n",
 		     old_dentry, new_dentry, d_count(new_dentry));
 
 	memset(&iattr, 0, sizeof iattr);
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index 8ceb2b7cc250..b284ce0d1790 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -309,9 +309,17 @@ extern struct dentry *d_ancestor(struct dentry *, struct dentry *);
 
 extern struct dentry *d_lookup(const struct dentry *, const struct qstr *);
 
-static inline unsigned d_count(const struct dentry *dentry)
+/**
+ * d_count - number of references to a dentry
+ * @dentry: dentry to look at
+ *
+ * Return: the number of references to @dentry, zero if it is dead.
+ */
+static inline unsigned long d_count(const struct dentry *dentry)
 {
-	return dentry->d_lockref.count;
+	int count = dentry->d_lockref.count;
+
+	return count > 0 ? count : 0;
 }
 
 ino_t d_parent_ino(struct dentry *dentry);

-- 
2.53.0

