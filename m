Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911401;
	b=uY4zTraBOBlOFvcXr5xj+tvMVasa08kq2HurqmRxWxL5RMJ894UdCmUicXxpPSt0vDqt
	 6akFy5+O5A3NPb6WA87j7/OHqAX4DLo4xYKAktcRCOsflwYQaixGYM/afmmSgurPVSS/9
	 W0fxg6HC+749KhixqVpL0GhWINfjFRfjQOS353+7rVGeeTpY+iFrJW/a7AgGKkZedx2Gr
	 tTmhieSv0oEYt52qdCDldqjhyG9PhAVVnqhxXs5U566usewb15fUyYi/iu7eeQXG0+exX
	 pXTLpAf5CbF+grd0YX2nMV9SQ+dG3oOSTGk/LgZTAdkNHS2y3rAm+8IGJWaEBkLLBHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911401;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RVduabyTGyubkZxxNMirBHQrAo43Gcm99PoV5zPK7CA=;
	b=v0270XKwe7cC5VoXJJ+qSwnttfkyJzkrkjJfimcg8wvT5eNny/5PSSJOpMYXQ3U4lKOm
	 AWFDia/sJgk7FYrJ7h22A+DH2EUJJZlx8LSkAnu1t8hb3RhpIgpF3zp0M3xZNybol6K8+
	 81/PNX7f6Qm1gDmuKkgdFm9jU5iv3bWGo7YeG6QaVu+a29f1WpbBgH7DL0dQ1+G3++9Dr
	 HOBScKmT/ZpBxAxN59h/RVZ7aTDleQJyfxvOCz0PA+YiI2lXrSEfUi2ITYe9L8PNMHRSG
	 ecW5D/NsbPW7pJnMfljSkqs6GPY9IajtxCBDC4G41qgyvspCuXcdPJaPh4lr8lZA5aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9JIRVTA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62959606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9JIRVTA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1691F00A11;
	Thu, 10 Dec 2026 14:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911401;
	bh=RVduabyTGyubkZxxNMirBHQrAo43Gcm99PoV5zPK7CA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=C9JIRVTAs9337Ncc4UimW5Et9yRioLGfDUxLEvY3siswbsOvd0nHdYWEhAMBWaues
	 gJ4n8AN5Wa87JdYFbugNST8KUs4Z1+PUQYgxM5YrpprXT2HK7iP5BjroYa6CAX6atd
	 ldDp8sQDrS2UDgXtsWPEGMCuO8LHgYLpEz5LIGxG2MuKY5BHB4Tt5kVnUAMHrZmxsW
	 2zsUva6ZP/cDLmBJJ/y/HHoip7m5x8E44GKzKe4vlmZt/TM2RUDDclTWMj3P4uxi0D
	 y6LXe5eeEKeGojGw5+v6hYuAFB7ZNDLgFy30xBz/iG5BaTt4eXSFd6x825ImvZHZC9
	 DClGH2hftoI+g==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:31 +0100
Subject: [PATCH 17/32] kernfs: don't drop kernfs_rwsem for actors that
 don't sleep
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-17-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3228; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Apn7YcwBTqVlaxVF7oMpXd6j4oPt/YbSRRdSOBemfx0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDrC1uRFvu0XsXbrPEPb82dOYOytKQXcToKa
 RDsYeEjKPOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw6wAKCRCOsFbVPuyx
 LVBMEAC9lV1vDYFfG0FiV/s+nJb226l1OWEt7fvBgDqqNnFwo8Fkt3gjd8feIfCV/jaqvtTQGe3
 2LAU3e7qqGqm1oZyhcWSBThHOBXqFi/yCnZOkLTjhfaVZPZ532mFNLgL5k5UgNYdgZG/o+QC34I
 i2qaWCKCyOTTJM45W8HDTdV158R3loUnzYBHoH3XLbNIn3Xn3VBv6fZc29FBv8esfvzQQ/YzJNz
 3lDqD4iqvNb7Xslm8uD1y9RRWQLcNWLozpyo61u1OEz+NNXy7PJKtpMgn8NxrN5i5foKRIh0cKf
 w7BNHAP2hEmVs7cR3Lla98IDdt3aDMlNM/1o+tk3LCTKA1M2W9Q2iTsuPnwNhsOqBWKGQMS2z8z
 DFUYCrF8RNL7CgfrTBShDbQ42nYKfFfhF8PVYTnGQ1TcjWB4J7tiElic8RvxAHezirUJrfpr6pL
 INWOIZ++4pK8XFINSTxXmqWkEFvzFf9PrK/rkp8lOQKM77bYE9UjsRF5K0Srd/dDI/ZByKSP8lt
 VTYOZGeYYeTyHAeYuQUf5fYc8UnprrIOn8Y3dI8GMzYNEcLNBxrIoO49MVPj87MjAnFr4OG/0TN
 0DNMp3m5S/FvY13WCxBSKO6Z/1cEVQfe34T1XaXeOiD91AUr+8cgrXF/+/ccnd21A6vKy7pY0xD
 1qxbZlpknOlNpYg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Commit 341c65579de5 ("kernfs: don't hold kernfs_rwsem across
dir_emit()") made readdir drop kernfs_rwsem around dir_emit() because
dir_emit() copied to userspace and could fault into reclaim with the
lock held. For that every listing allocates a PATH_MAX buffer, copies
each name into it, pins the entry, drops the lock, and takes it again
and rechecks the entry once dir_emit() is back.

The actors of the getdents family don't sleep anymore. Keep kernfs_rwsem
for them. Nothing leaves the directory and no name changes under the
lock. So there's nothing to copy and nothing to allocate, the lock is
taken once and not once per entry, and only the entry the listing stops
at needs to be pinned. The entries that one iterate_dir() call returns
are a snapshot again as well.

Listing /sys/module takes 42% less time and a cgroup directory with 600
children 48% less.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/kernfs/dir.c | 40 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 4 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 3d8f35f9b074..939536d3062a 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -2016,11 +2016,14 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 
 	/*
 	 * One buffer for the call, holding the name of the entry the listing
-	 * is on.  PATH_MAX: kernfs bounds no single name.
+	 * is on.  PATH_MAX: kernfs bounds no single name.  An actor that
+	 * doesn't sleep runs under kernfs_rwsem and has no use for it.
 	 */
-	name = kmalloc(PATH_MAX, GFP_KERNEL);
-	if (!name)
-		return -ENOMEM;
+	if (!ctx->atomic) {
+		name = kmalloc(PATH_MAX, GFP_KERNEL);
+		if (!name)
+			return -ENOMEM;
+	}
 
 	root = kernfs_root(parent);
 	down_read(&root->kernfs_rwsem);
@@ -2028,6 +2031,34 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 	if (kernfs_ns_enabled(parent))
 		ns = kernfs_info(dentry->d_sb)->ns;
 
+	/*
+	 * An actor that doesn't sleep is fine under kernfs_rwsem. Nothing
+	 * leaves the directory while it is held, so only the entry the
+	 * listing stops at has to be pinned.
+	 */
+	if (ctx->atomic) {
+		for (pos = kernfs_dir_pos(ns, parent, ctx->pos, pos, NULL, NULL);
+		     pos; pos = kernfs_dir_next(ns, pos)) {
+			const char *kn_name = kernfs_rcu_name(pos);
+			int len = strlen(kn_name);
+
+			/* As below, no caller can ask for a name like that. */
+			if (WARN_ON_ONCE(len >= PATH_MAX))
+				break;
+
+			ctx->pos = pos->hash;
+			if (dir_emit(ctx, kn_name, len, kernfs_ino(pos),
+				     fs_umode_to_dtype(pos->mode)))
+				continue;
+
+			kernfs_get(pos);
+			file->private_data = pos;
+			up_read(&root->kernfs_rwsem);
+			return 0;
+		}
+		goto out;
+	}
+
 	for (pos = kernfs_dir_pos(ns, parent, ctx->pos, pos, NULL, NULL);
 	     pos;
 	     pos = kernfs_dir_next_pos(ns, parent, ctx->pos, pos, name)) {
@@ -2057,6 +2088,7 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 			return 0;
 		down_read(&root->kernfs_rwsem);
 	}
+out:
 	up_read(&root->kernfs_rwsem);
 	file->private_data = NULL;
 	ctx->pos = INT_MAX;

-- 
2.53.0

