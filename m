Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892152;
	b=N8xFgijMRV7mHcEHFnaTUVblpyIRIHDFExTaUggzKTgsjVugWpajp8NasvUYayOWFetQ
	 mJjXzH7HPDV2hgKVcuMvQAv5pZwTiAMk/Jqkclf242N6e8TclTFkiN4PLxQ5k9/Tf80Sl
	 ufvo3brTtTjbneEiXEEbMxsyFvbIKiNaKvrtgjS0uB2jWii3sf7xhWIvkVOEifYy8MtcZ
	 xTre0t3/FjxPIC1Nm+M9fmVT0f4Om6TZvgdi9ZPVtmJrMjUVJkcNouKtyXh92eD21dbB+
	 bQaNciJtLoOE+l7G4mn9//n6yhvxPU/o4Afn2/A2aNo01TKTwPq8EbW4RqH6yfqhkgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892152;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WxcvdHmBcvBH7Vp2Bi1OqJ9hx4DVWAiUC5K5IeOGcCw=;
	b=R7jq+BvF3ESzI/YppJThqQBGiqWSR+iSLr3yq58X1hTxngaweUE2xfNeiRZb510hY2hJ
	 AK56BjxcPEinSDtmKjPKeTszdWOhhwjAmC9lQlFli9bQMsw3QFZ06rVhIKARBhX+PEvhg
	 W2TJ9WM7ewhUGC/ClFRHcNIrQxdPA4izhBQKwwk+S/JdgCOV5pZtFxxKPht5mba5XoBW5
	 ENLMxA/tdaPeFBPTSsgF82PJ2gzW2ltQaZRmWxuTNopHiygt16ZzaQQ2cr3RGFe09iozN
	 yJcp2boT6DsHUUCrdkXs8hxq5nsEfUGvLQD/aBlZ9fKLq5QZpg6kg2MS4ICKULGHfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQCTw8sW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D9C606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQCTw8sW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2821F000DD;
	Mon, 21 Dec 2026 22:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892151;
	bh=WxcvdHmBcvBH7Vp2Bi1OqJ9hx4DVWAiUC5K5IeOGcCw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bQCTw8sWB28/zpqnJ9xVqFXRHGZQvSvuqs+htiezEtsYFxkqE5Onvb0jV8lPvAI0E
	 thSF1gqY7WgFnnx+XobgDpQgZRVhjX/tSLTaGrbqJUch3RYQATnp4ZgCUgEnoaWsGo
	 EYtVCL8FEFkLEZUaj6PzhcADtx85hyOyPsYfpyFZNEXdg3hrbI2Zn/KwqkNQY/f+4P
	 3mKEXMBN4dM3IxdrVgRg2o3K+dZrdArKubHra4QPY/OlhBFi6MGWa5d0OfKwFUAhO6
	 tSFZV98/C32QTjZmcRQb0sE+xHiuxKY6FZMj3327SK9bj6yVo/K4VdRybsMnkT5Dhl
	 DCDDga2ATwd/w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:26 +0100
Subject: [PATCH RFC 07/30] nfs: add helpers for the data in d_fsdata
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
Message-Id: <20261221-work-dentry-atomic-v1-7-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=5353; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Zpa3jDUhKcVH6gBcHDVndG5ZyFS3gnfo4SE64b4ScFc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKaf1MXDGdn6RnLHepjfml2S77KQdI97aew7XT
 6u6NJJo41qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn9QAKCRCOsFbVPuyx
 LRC+D/wN6ISCL/PQNGDXvmH4gTwnAOB4EAG/0peglpCymMdAu94cPCZyfPqV3LiOZrDvUshBZ8S
 6hdcUfjZ2FFkdOsOnvbK9iwkKqO0KOHBBeI4dk/wTtlKzTf81l5wGJgL+mYJZlZmzkfn19Nxoc0
 +J2DSdbRHz39e5pj1dcq8MaTZiGEGHZcvRXbN9CdSV4MqteKcUaFPWSD+0vl/CivvXnID71Ofrk
 rVJMrBTJcCJK1mK+BlEEGYCkzRFFi6cMJ+zFrHGpmxalm5PPHNE45XFzOV+pnatP9mvlVQIAE3E
 lexK1qsrFJC0q66+D5ddl+NtmT2QRl1VqpbuVsx6pMRINX3sKeyMGV/7MmEp+sq9x33K/lFrce+
 R7LHT5BajJNpIP8vfJtKENi4Uh6CfyNswJEjR+YRl7KLNAr/tVGta5Tcnxu/6AcU6T/IZQgUhw6
 mKJHYZ0LWo4QQICdv9vF5fau/O1f1SyeJby/gpeVlL8NzhMs4An/6Vp2rI4wHUACsxm2eTM6Gl6
 Cwnq8nGuOCR/217oQFUUsBMvYj7oZrDgl/CouFGvxXWWiXUYTNCrg37oTRj78PYAIbNU8rz+jKA
 mLm62LkDViVFtnXnZzzo59Xa+Rv+6YPbuwAzoBr8TUoSlgTX8AW2wnabfxvmGu2Do7+qvikCbZf
 B9J4l8cq9nWm0FQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

d_fsdata of an nfs dentry is the devname if the dentry is or was a root
and the sillyrename data if the dentry was sillyrenamed. Both are
accessed directly in getroot.c, namespace.c, and unlink.c. Add helpers
for that so that we can change what is kept in d_fsdata in one place.
nfs_d_release() only frees what is left in d_fsdata and stays as it is
for now.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/nfs/getroot.c   |  5 +----
 fs/nfs/internal.h  | 18 ++++++++++++++++++
 fs/nfs/namespace.c |  2 +-
 fs/nfs/unlink.c    | 44 ++++++++++++++++++++++++++++++++------------
 4 files changed, 52 insertions(+), 17 deletions(-)

diff --git a/fs/nfs/getroot.c b/fs/nfs/getroot.c
index ff7424bc4bec..45e8ac24ecd9 100644
--- a/fs/nfs/getroot.c
+++ b/fs/nfs/getroot.c
@@ -84,11 +84,8 @@ int nfs_get_root(struct super_block *s, struct fs_context *fc)
 
 	security_d_instantiate(root, inode);
 	spin_lock(&root->d_lock);
-	if (IS_ROOT(root) && !root->d_fsdata &&
-	    !(root->d_flags & DCACHE_NFSFS_RENAMED)) {
-		root->d_fsdata = name;
+	if (nfs_dentry_set_devname(root, name))
 		name = NULL;
-	}
 	spin_unlock(&root->d_lock);
 	if (!s->s_root)
 		s->s_root = dget(root);
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index a5fbae20b99d..04abd8d26c16 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -807,6 +807,24 @@ static inline void nfs_iput_and_deactive(struct inode *inode)
 	}
 }
 
+/*
+ * ->d_fsdata of a root dentry is its devname. nfs_path() starts from it.
+ * Call with ->d_lock held.
+ */
+static inline const char *nfs_dentry_devname(const struct dentry *dentry)
+{
+	return dentry->d_fsdata;
+}
+
+static inline bool nfs_dentry_set_devname(struct dentry *dentry, char *devname)
+{
+	if (!IS_ROOT(dentry) || dentry->d_fsdata ||
+	    (dentry->d_flags & DCACHE_NFSFS_RENAMED))
+		return false;
+	dentry->d_fsdata = devname;
+	return true;
+}
+
 /*
  * Determine the device name as a string
  */
diff --git a/fs/nfs/namespace.c b/fs/nfs/namespace.c
index c50d59c52c50..5d95bb388a37 100644
--- a/fs/nfs/namespace.c
+++ b/fs/nfs/namespace.c
@@ -96,7 +96,7 @@ char *nfs_path(char **p, struct dentry *dentry_in, char *buffer,
 		*--end = '/';
 	}
 	*p = end;
-	base = dentry->d_fsdata;
+	base = nfs_dentry_devname(dentry);
 	if (!base) {
 		spin_unlock(&dentry->d_lock);
 		rcu_read_unlock();
diff --git a/fs/nfs/unlink.c b/fs/nfs/unlink.c
index c8d712204e64..aaa97de52972 100644
--- a/fs/nfs/unlink.c
+++ b/fs/nfs/unlink.c
@@ -74,6 +74,32 @@ static void nfs_async_unlink_release(void *calldata)
 	nfs_sb_deactive(sb);
 }
 
+/*
+ * ->d_fsdata of a sillyrenamed dentry is its unlink data. The old value of
+ * ->d_fsdata is returned and the caller has to free it after dropping
+ * ->d_lock.
+ */
+static void *nfs_dentry_attach_unlinkdata(struct dentry *dentry,
+					  struct nfs_unlinkdata *data)
+{
+	void *devname_garbage = dentry->d_fsdata;
+
+	lockdep_assert_held(&dentry->d_lock);
+	dentry->d_flags |= DCACHE_NFSFS_RENAMED;
+	dentry->d_fsdata = data;
+	return devname_garbage;
+}
+
+static struct nfs_unlinkdata *nfs_dentry_detach_unlinkdata(struct dentry *dentry)
+{
+	struct nfs_unlinkdata *data = dentry->d_fsdata;
+
+	lockdep_assert_held(&dentry->d_lock);
+	dentry->d_flags &= ~DCACHE_NFSFS_RENAMED;
+	dentry->d_fsdata = NULL;
+	return data;
+}
+
 static void nfs_unlink_prepare(struct rpc_task *task, void *calldata)
 {
 	struct nfs_unlinkdata *data = calldata;
@@ -142,9 +168,8 @@ static int nfs_call_unlink(struct dentry *dentry, struct inode *inode, struct nf
 		if (d_really_is_positive(alias) &&
 		    !nfs_compare_fh(NFS_FH(inode), NFS_FH(d_inode(alias))) &&
 		    !(alias->d_flags & DCACHE_NFSFS_RENAMED)) {
-			devname_garbage = alias->d_fsdata;
-			alias->d_fsdata = data;
-			alias->d_flags |= DCACHE_NFSFS_RENAMED;
+			devname_garbage = nfs_dentry_attach_unlinkdata(alias,
+								       data);
 			ret = 1;
 		} else
 			ret = 0;
@@ -193,9 +218,7 @@ nfs_async_unlink(struct dentry *dentry, const struct qstr *name)
 	spin_lock(&dentry->d_lock);
 	if (dentry->d_flags & DCACHE_NFSFS_RENAMED)
 		goto out_unlock;
-	dentry->d_flags |= DCACHE_NFSFS_RENAMED;
-	devname_garbage = dentry->d_fsdata;
-	dentry->d_fsdata = data;
+	devname_garbage = nfs_dentry_attach_unlinkdata(dentry, data);
 	spin_unlock(&dentry->d_lock);
 	/*
 	 * If we'd displaced old cached devname, free it.  At that
@@ -229,9 +252,7 @@ nfs_complete_unlink(struct dentry *dentry, struct inode *inode)
 	struct nfs_unlinkdata	*data;
 
 	spin_lock(&dentry->d_lock);
-	dentry->d_flags &= ~DCACHE_NFSFS_RENAMED;
-	data = dentry->d_fsdata;
-	dentry->d_fsdata = NULL;
+	data = nfs_dentry_detach_unlinkdata(dentry);
 	spin_unlock(&dentry->d_lock);
 
 	NFS_PROTO(inode)->return_delegation(inode);
@@ -246,10 +267,9 @@ nfs_cancel_async_unlink(struct dentry *dentry)
 {
 	spin_lock(&dentry->d_lock);
 	if (dentry->d_flags & DCACHE_NFSFS_RENAMED) {
-		struct nfs_unlinkdata *data = dentry->d_fsdata;
+		struct nfs_unlinkdata *data;
 
-		dentry->d_flags &= ~DCACHE_NFSFS_RENAMED;
-		dentry->d_fsdata = NULL;
+		data = nfs_dentry_detach_unlinkdata(dentry);
 		spin_unlock(&dentry->d_lock);
 		nfs_free_unlinkdata(data);
 		return;

-- 
2.53.0

