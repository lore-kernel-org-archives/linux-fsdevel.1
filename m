Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911381;
	b=cLAwmrOytt0cnt9iZd36D119eFbyWjSN0WNp10dAqC+Sthu945bomVZuPxEjNyQ4GLNl
	 X/DQ0YQ6ZBkzZ9Hidc2GsO783W+BVKtgaC/7wN7yeRZYt9yLpcm3pETq4GTTaPQFAnr3I
	 Ukv5EN0oXKv3gZEnldMgd8F6KjNCcO9+VJnn9e+WrGb6Hohw0L+ESTgvDvmQx13/TeXR7
	 /aKT0ONU0tlAhJy4MWKsz6IpEHcAjr/yn5QV0I0R3pqoz8+5keOt8Akn6PCpojXKfcbr1
	 qScPWXUiKVF4L1xk1Ur5qma2sSjyHbp72ta95Ud7PIvT5NkbEgUXfXxyrILBelafUlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911381;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2FY6rqP/OS+qTfZhahqaFSajDT+F6vBm7th15ZnPNA8=;
	b=QhLUExHSVMna7AoUwzNaWGRt1jb5PwVXWbcaohPPFCEZGJp4D0E/A2p330ouz80Ea+zz
	 QEHCP2FwHvfeddBME2UHlhHSvVF13yMpADq/IV/ys5+61yhCsDg8HShH2WgoxJkxKgwro
	 x1Jga+aTbp7ESgsQrwJrJFs31eDVxzqBY1b0z5TLvuFvr0fx+uOe4rGLZvzWzE6YyjnET
	 EQn0l/GupyMlE5ENuSOsTKO9aEyIvNT1XkZQHp3Q2qgEZva/py6nTqkYO2u43NLcvFWMJ
	 NTy7r083rKQr6fp+AummrmdHd1BeggF60LMz04HxnalPHnov38DM8F6P7N27YgYgYrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMOwtU+g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22CD606A684
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMOwtU+g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47FFB1F00A22;
	Thu, 10 Dec 2026 14:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911381;
	bh=2FY6rqP/OS+qTfZhahqaFSajDT+F6vBm7th15ZnPNA8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VMOwtU+gQkmCEmKzWBjl1p7O6PSRDIJSA8qMclqtZLDlFFVcQGHSl3scI798lkXfB
	 tZus8Z5a2oPUnWdnT80bfJ6Vg9PzUKxUrZuFDQSSkMJX3EGg2myZyTqSx0cSrDk/P+
	 67Grs0hmCoV7MNx+PYonw6ODRxYqGcqdx1/Cky/GxilXRJ3xBS1QUrkiCD6zyUGGyu
	 OcRYkSC2q5pxkTKMbsRuo9SptD/qgtWcEFV3TPIUEckjdSRVtSgTvOH5y+t6yIRRXo
	 lluvFpeUrWWEBcd2mcL24L9n+1WgwpBysPnebRSdS20qHfXjWbiaBU9OzSfi9qIO7w
	 NJUMScOA78aTQ==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:20 +0100
Subject: [PATCH 06/32] readdir: fill a kernel buffer in compat old_readdir
 and copy it out afterwards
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-6-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3653; i=brauner@kernel.org;
 h=from:subject:message-id; bh=3xgqxCgt9C6p/Eemq0bcqIwS+fqh280u4dt6CB26g7A=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDZUxm4dW8n37iedW62rLUuuNwZZtYzjAnIR
 nb3V0MuVU2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw2QAKCRCOsFbVPuyx
 LZx7D/0WpeWGXOpYchZwOoGQJWP4ickSGsBykE3OODGO8VJtvQMQTa0c4Bjgg6iwNoSwHemkiVe
 22IvQ+UyNZLt5vVC4c2psVasKUS7Rev8trkyZPlgx2K9ch1G8oQiNIsQG2ex4832D2FsbiGtrrr
 PHk4YvwjHM8sKdFNwjLa//6UkfrQ5p7W/UMJlnh0N1TU0PkRePPPcldS6WHM2Nc6o6QspR7dTv9
 EcM0L4Lk+8V3C9k9jsYj1MdVB4o7ERsgseNq/i/gciGg/aknc7zNm+yIU2Cd3z7gdeha76vq7+r
 5cHruF7qCJKkSVS/ReJZL2zjxRrAYW75bhbRMJ3JJFtPLE7jHeSbFEhDLxJa8r9p/dCL9sKB9FT
 8zy+JMm0HiJ/1UtN1HX+yYxESzJRnqSSAliYlY/ZOfaZLffr9dL0ObT/QnP3boTiR1B9WXHxuz5
 SerOQS4cHLsDI6LlLIzxmSgVStZ3cuJEFUL8PbaTmtpHL287eViE1Ok4nvNUH31+mVrneoYOXUQ
 53+LS8qWB8MSX78ZkHSJ+TFn0sigDu8t8DIxspzQETDZfXSGlnYypFWXdNVWxZAPj25kyl2wjEQ
 Krsk+IbDCjx+S8MO69d3qwYVLiUkJQwy2RE4Amwx7ucbY0zEkuyHI1btOem0TK6NQMyhblEmwB6
 Uv8ECgQBEEvZEdg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

From: Linus Torvalds <torvalds@linux-foundation.org>

Same as the native old_readdir. This was the last user of
unsafe_copy_dirent_name(), so remove it.

Christian Brauner <brauner@kernel.org> says:

Same fix as for the native old_readdir: only copy out when we actually
got an entry.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 62 ++++++++++++++++++++++++++++--------------------------------
 1 file changed, 29 insertions(+), 33 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index 068fd9a5e301..3e4865b6f6be 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -71,19 +71,6 @@ int wrap_directory_iterator(struct file *file,
 }
 EXPORT_SYMBOL(wrap_directory_iterator);
 
-/*
- * Note the "unsafe_put_user()" semantics: we goto a
- * label for errors.
- */
-#define unsafe_copy_dirent_name(_dst, _src, _len, label) do {	\
-	char __user *dst = (_dst);				\
-	const char *src = (_src);				\
-	size_t len = (_len);					\
-	unsafe_put_user(0, dst+len, label);			\
-	unsafe_copy_to_user(dst, src, len, label);		\
-} while (0)
-
-
 int iterate_dir(struct file *file, struct dir_context *ctx)
 {
 	struct inode *inode = file_inode(file);
@@ -456,7 +443,7 @@ struct compat_old_linux_dirent {
 
 struct compat_readdir_callback {
 	struct dir_context ctx;
-	struct compat_old_linux_dirent __user *dirent;
+	struct compat_old_linux_dirent *dirent;
 	int result;
 };
 
@@ -466,7 +453,7 @@ static bool compat_fillonedir(struct dir_context *ctx, const char *name,
 {
 	struct compat_readdir_callback *buf =
 		container_of(ctx, struct compat_readdir_callback, ctx);
-	struct compat_old_linux_dirent __user *dirent;
+	struct compat_old_linux_dirent *dirent;
 	compat_ulong_t d_ino;
 
 	if (buf->result)
@@ -481,37 +468,46 @@ static bool compat_fillonedir(struct dir_context *ctx, const char *name,
 	}
 	buf->result++;
 	dirent = buf->dirent;
-	scoped_user_write_access_size(dirent, dirent_size(dirent, namlen + 1), efault) {
-		unsafe_put_user(d_ino, &dirent->d_ino, efault);
-		unsafe_put_user(offset, &dirent->d_offset, efault);
-		unsafe_put_user(namlen, &dirent->d_namlen, efault);
-		unsafe_copy_dirent_name(dirent->d_name, name, namlen, efault);
-	}
+	*dirent = (struct compat_old_linux_dirent) {
+		.d_ino = d_ino,
+		.d_offset = offset,
+		.d_namlen = namlen,
+	};
+	memcpy(dirent->d_name, name, namlen);
+	dirent->d_name[namlen] = 0;
 	return true;
-efault:
-	buf->result = -EFAULT;
-	return false;
 }
 
 COMPAT_SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 		struct compat_old_linux_dirent __user *, dirent, unsigned int, count)
 {
-	int error;
 	CLASS(fd_pos, f)(fd);
+
+	if (fd_empty(f))
+		return -EBADF;
+
+	/* verify_dirent_name() limits the name to PATH_MAX - 1 */
+	struct compat_old_linux_dirent *kbuf __free(kfree) =
+		kmalloc(dirent_size(kbuf, PATH_MAX), GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
 	struct compat_readdir_callback buf = {
 		.ctx.actor = compat_fillonedir,
 		.ctx.count = 1, /* Hint to fs: just one entry. */
-		.dirent = dirent
+		.dirent = kbuf,
 	};
 
-	if (fd_empty(f))
-		return -EBADF;
-
-	error = iterate_dir(fd_file(f), &buf.ctx);
-	if (buf.result)
-		error = buf.result;
+	int error = iterate_dir(fd_file(f), &buf.ctx);
+	if (buf.result < 0)
+		return buf.result;
+	/* No entry, even if ->iterate_shared() returned > 0 */
+	if (!buf.result)
+		return min(error, 0);
 
-	return error;
+	if (copy_to_user(dirent, kbuf, dirent_size(kbuf, kbuf->d_namlen + 1)))
+		return -EFAULT;
+	return 1;
 }
 
 struct compat_linux_dirent {

-- 
2.53.0

