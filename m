Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911422;
	b=wN+GMA01njV7vHIjRvVRSePeFeR3BhcmKVIDkTgdQDnPQOIVqenX06KzNZhAcIymXOas
	 MiOX2WWoc7ckLF/3zj4eE5Y17ZL0zJs1EfYopPVJNBaNYLklYHD5KiBT9sKge2fwMeJ/i
	 xqwqg/qkO8CtDkImsAjRJ2/fQpbP3nYVQ4yYKOukAA8iO8+ypGwzWs1xLDKP265Um3Gg1
	 ofFc3MscFW3AXM+4f0/1XMigXIMkMBJyXbnXri4lOeTxrEXA7gfniNTJ+6Wg9Vgx9EdJ8
	 uSteXPsUtQdeaTaJZLhupehS+IAc0eJwiA/bM3Hf34WTmFYZqnGu0ilIxI5L08OPDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911422;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Y1RnyNGWy+IyaCTseo+HRdCAbXb4QeaTDG3OsznPWHQ=;
	b=3n+OrMg+/QG5jXtFsP2A6riDU5aDWDzxb0IU9iwu+e1VCWXGhRc2SOYXaqIcYIEVmb0L
	 noGaot+t/aTPwT+kq4r+XLImQO9lL2vkGbYdfz4yaXGohmUPL+Ll5o2WTrNIu1fXWWs6a
	 v1mL1zY7e28oFERVvo8qE5RZvaV9oIFZHhSrE4TWHUU6Dai+L1DxaZ5WTIlcv7dNo5U/o
	 5aFk3dyLheMKvnJgw/7EzSjeIdo3HvLXDEhF02eC0ODTBs300ygNSy3eI4lrrgzoPb8Pp
	 FIqFwAOTR9kX4VV5sk3/+ay36BnkmhgdCq38w8rJWwndv7JWvw9wf21zxz34Um1S8qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUrFpuHa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE763606A339
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUrFpuHa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74FE21F00A10;
	Thu, 10 Dec 2026 14:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911422;
	bh=Y1RnyNGWy+IyaCTseo+HRdCAbXb4QeaTDG3OsznPWHQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IUrFpuHakpAJSf3f0zjNT6P4bfAmwKDMGVLB3XDsKnmUX59hFWsx3ozgU+XI+e5Zw
	 OAfz34WiMBQ7FQ1Sv07B3R1WLR/rv9PhTFGBOrdldK91t8gZ4UInJsSSsHqMOp8+We
	 +Dd4aGV+S73dP2VeK936L5bZ3qvwL/3a7Rnsh7ZZPOjGTy3q21dV5+bUdFnhOQhYkb
	 UbGcjUE5vAVErFxMWNBrB47x1jV2qHK8GMO8f01juiBAyyAeBsaQvD3X+t6Pczx39t
	 KlRLXYxY3PxeOetJ2CXLOM9oH8w45Fpr18mpjb6+Ty9QCildipIfozOz/7xvzm50LH
	 pWVhRspM0h5rg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:43 +0100
Subject: [PATCH 29/32] ovl: mark a directory when it has ended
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-29-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4029; i=brauner@kernel.org;
 h=from:subject:message-id; bh=kmNOR+/J5G5k2Bq1xlYSbNsV5AkWVo/vCIs4N7g14GM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrD+zGnq2aw335j+BFwHMMHukcGfdG1XcyX+e
 tmFAAhnp4aJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw/gAKCRCOsFbVPuyx
 LUsFEACnj64LpZNhpZQX04bux1xDXXyDo6Ij5x7iOxnazSEtIxk2BeJn8jzlv240FOFfvq4x00j
 Y7WroGYb022TNgKlTXuKBSRb8Kn7sUV04mlRxkMWF/SN1D2mLRaUx7JtEFE22/o1c/9aastNeEh
 f3n6S4sDfwJ1gvUvPr4UcL20pWj7rVFGa1/NMlxN1dvyyrA4uA+eGoTG/8MntC8lswUiHP2MK7b
 7PqPKKQmDz0wX/qizVTkEMeSaI5hUg7t830D7lt7YSE/GyjQzgL/fUxBCItFfekyaTi76cSYmcG
 9Y+PJoP0G5Zb9DNcXuio7VI4SFLwOLdQA+TBib8Hs51TqbN3Fjs4U3JG3ARX2Obiu5kgpt6V+fC
 yOGpiK/p/VNzWZ/J9PNCGbbmsH16yeo3QiqB/6BXGGT8ax6RGUoDHqfuqlSTGpNCukYageSWWcc
 O2LL04Kvi/8Gb5GZQPOeKg4teB4nO+/kQb+oNd4HDgZceEwg8Q3Jq+qDNKpm5YH5MX0jQl//HoG
 zT3GHXJ/e8Vls8oe6CSz7KG+VcZli8CD1MY7r73O399M6UffRBuCHaJv0EEGtDgU0qgozX6R8hc
 ckjDSAAlPWyGlnvOd8Yt7VCyPj/1fllEjgYWUKZBmnmweUNnWk7GVKMUcsdohlzm94PI8+js9ne
 X9Ng0pkGWWscE8g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A merged directory is listed from the cache. Set ctx->eof once the
cursor reaches the end of it. A directory of one layer is listed
through the real directory, either with the caller's context or with
one of overlayfs in between. Copy the flag over in the latter case.

A merged directory uses overlayfs' own positions and opts in with
FOP_DIR_EOF. A directory of one layer uses the layer's positions, so it
can only be parked where the layer would park it. Give it file
operations with the layer's FOP_DIR_EOF and FOP_DIR_EOF64 when it is
opened. A copy up can only turn such a directory into a merged one,
whose positions are overlayfs' own and stay below either value.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/overlayfs/readdir.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
index 4cd4af097e5c..7a35eb2f7a0a 100644
--- a/fs/overlayfs/readdir.c
+++ b/fs/overlayfs/readdir.c
@@ -865,6 +865,7 @@ static int ovl_iterate_real(struct file *file, struct dir_context *ctx)
 
 	err = iterate_dir(od->realfile, &rdt.ctx);
 	ctx->pos = rdt.ctx.pos;
+	ctx->eof = rdt.ctx.eof;
 
 	return err;
 }
@@ -903,6 +904,7 @@ static int ovl_iterate_merged(struct file *file, struct dir_context *ctx)
 		od->cursor = p->l_node.next;
 		ctx->pos++;
 	}
+	ctx->eof = od->cursor == &od->cache->entries;
 	return 0;
 }
 
@@ -1081,6 +1083,26 @@ static int ovl_dir_release(struct inode *inode, struct file *file)
 	return 0;
 }
 
+static const struct file_operations ovl_dir_operations_noeof;
+static const struct file_operations ovl_dir_operations_eof64;
+static const struct file_operations ovl_dir_operations_eof64_only;
+
+/* A directory of one layer is parked where its layer would park it. */
+static const struct file_operations *
+ovl_real_dir_operations(struct file *realfile)
+{
+	switch (realfile->f_op->fop_flags & (FOP_DIR_EOF | FOP_DIR_EOF64)) {
+	case FOP_DIR_EOF:
+		return &ovl_dir_operations;
+	case FOP_DIR_EOF | FOP_DIR_EOF64:
+		return &ovl_dir_operations_eof64;
+	case FOP_DIR_EOF64:
+		return &ovl_dir_operations_eof64_only;
+	default:
+		return &ovl_dir_operations_noeof;
+	}
+}
+
 static int ovl_dir_open(struct inode *inode, struct file *file)
 {
 	struct path realpath;
@@ -1104,11 +1126,15 @@ static int ovl_dir_open(struct inode *inode, struct file *file)
 	od->is_upper = OVL_TYPE_UPPER(type);
 	file->private_data = od;
 
+	if (od->is_real)
+		replace_fops(file, ovl_real_dir_operations(realfile));
+
 	return 0;
 }
 
 WRAP_DIR_ITER(ovl_iterate) // FIXME!
 const struct file_operations ovl_dir_operations = {
+	.fop_flags	= FOP_DIR_EOF,
 	.read		= generic_read_dir,
 	.open		= ovl_dir_open,
 	.iterate_shared	= shared_ovl_iterate,
@@ -1118,6 +1144,36 @@ const struct file_operations ovl_dir_operations = {
 	.setlease	= generic_setlease,
 };
 
+/* For a directory of one layer, see ovl_real_dir_operations() */
+static const struct file_operations ovl_dir_operations_noeof = {
+	.read		= generic_read_dir,
+	.iterate_shared	= shared_ovl_iterate,
+	.llseek		= ovl_dir_llseek,
+	.fsync		= ovl_dir_fsync,
+	.release	= ovl_dir_release,
+	.setlease	= generic_setlease,
+};
+
+static const struct file_operations ovl_dir_operations_eof64 = {
+	.fop_flags	= FOP_DIR_EOF | FOP_DIR_EOF64,
+	.read		= generic_read_dir,
+	.iterate_shared	= shared_ovl_iterate,
+	.llseek		= ovl_dir_llseek,
+	.fsync		= ovl_dir_fsync,
+	.release	= ovl_dir_release,
+	.setlease	= generic_setlease,
+};
+
+static const struct file_operations ovl_dir_operations_eof64_only = {
+	.fop_flags	= FOP_DIR_EOF64,
+	.read		= generic_read_dir,
+	.iterate_shared	= shared_ovl_iterate,
+	.llseek		= ovl_dir_llseek,
+	.fsync		= ovl_dir_fsync,
+	.release	= ovl_dir_release,
+	.setlease	= generic_setlease,
+};
+
 int ovl_check_empty_dir(struct dentry *dentry, struct list_head *list)
 {
 	int err;

-- 
2.53.0

