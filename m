Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911379;
	b=hYvzVhPOIFsHlUyMlhTV0xw65FvCtGxZjZ+fvQ4FZmTSLfzg871RtV44GfheZRw0f95L
	 a+y72vdkHJb7iBAjby8QCcQPJ2Y3TFM+us1kwXUE9KaMAQwZVLjFSwlSdbWQhqh9Sjt7a
	 UTGk9HQK7XDPLgr6WtC0o3Y6EUgWjQk85oyWqjMDDB/QCOtui5w3LzOTBz3HOmKtmuq9B
	 w0Vna4ahOj4D2GQcthQEOCefaKSuZhfRsXwK+BUNHnuxUgg5AOHdbdevrTV7LXcsNbs3n
	 T1d1A8JMvd2fMYgmankr//BWs39cWr5g0XtoSy0xFAeDBUGd3xvXL+yR0sPlugmELWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911379;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NnDwlYc6GaJc9RinMFimaZTox0T49WgQG4PcfjdPZNU=;
	b=EPelcTYdWS6G0SGx6uaV/o4WUQCaAxkNeI1w9BDTrBxh+gYc31JfcV5LYjiQjHXuYeSS
	 H6GwmWjoXJrZm7m2AlRb2JsLWyglfs8a9BwV9+EAB+zokujgi6IqKxy7JAqRwGzxFUCJ8
	 wQFJQqqMS57Kcz25ahuqdS8fe849A2nssQJXLOBdivAKb+UakUtik6rep43jF2pGZtdzR
	 CnxxwGzQ2bcQX0aN8XrqKy7L89e8bGW4aDkS4ZP8T1WjwDR/rqTlk2FNFznboEyKMrU7S
	 FH51N+kCi17kcNQFdBeIkihz+oHSwfE1SvgqicQK7OPHFaEMDWi13DnbE2ooSBCypvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8fBIB8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D604B606A33C
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8fBIB8k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BDE71F00A1A;
	Thu, 10 Dec 2026 14:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911379;
	bh=NnDwlYc6GaJc9RinMFimaZTox0T49WgQG4PcfjdPZNU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=I8fBIB8kD0XPqSmwjKuRAUZh6gpoj1W8aN9OO27cEtXmYE+mWPYZR83MF0N1fLPJz
	 UO6TbINiIzrDrgzIjExfhAyT7bLTVdi25u+o54hf36cziMqf1dhARSJIQ5Yu7Cdajb
	 3+tTXpCcr9xIJLLCStmSMwWjBfE6G6K1TCJB/4rQEMYGJoLmGk5leNogeVmDlUgRNH
	 MAQneVSk4mckw8/YRPVOs7UuFd6LaE6ScAC3hhhMEB5D2YNjZ9FK86arw+AcvfCEFF
	 haF3tAwG3DRUIZz9/PGv/Ye59xHLDwqZnWXsTgelFa3u7hrLag1C3w+1YIUz+Vwzxf
	 WP+uaYjon3RDg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:19 +0100
Subject: [PATCH 05/32] readdir: fill a kernel buffer in old_readdir and
 copy it out afterwards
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-5-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3269; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ne6uo+/vaQKyn1aqKhUEGRMev88r5hwc1aoG17sZENw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDX8sWtGjZ+C97k77ipvUwiJ9SV4c3ZHBu3z
 NaS848rACSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw1wAKCRCOsFbVPuyx
 LZZMD/0QUxsqAc3Z3XO78+YPs12VNbF+/kNar70k5PUGl5tBUy4LJwMaK7Kbhq87nKQx8FngkKU
 VD8q4KjIZ8OqRo/tUuavcoR6Cg71486U9CY8LEA2OGHqloq7OBcoGRZe9Ul25/sToii3S5/VdD8
 di+B5XznFlxmnhPH/dCDByhqxTS0mMyTMH++y8YSyxxhUv4u/KUq7Jm6PMZBBEQywATULIVLec8
 cR3HG/pbPKYTcVoADWrcA+scdJz8LSd/J7yZfdDkFByPAggCB46vtib1HTIBY4l48OIG7KsW/iK
 7NHa4sODAYoZhonugju8aH7LYEXCwSj353wKE2HXFqKzi0q3r0XLwwsBAEF87QqlUPPAbbZfKF3
 JXLTyAghySYWJixA6KzzTf3XT5SS81HArPrlOu7TmgpqJtCoXrGZwvMyVAOcc9rb9X13nr4eiK1
 N3dXoUx7LjBwDng+pzrmEXxEdGVZykuC53MOfZgRwsDXlneYJF/7d/BMD2mVUPvaBsnfhrcXuxy
 jvkN4lgJM9q4ynxhWk0pdoDAvLvvEbHs+LXNEnP5v+PcozVF1Mntu8u3vkN2lWxjNv/hT5D5ZJI
 jIqk9nrf3ZeZDInjxbC1b9Dj4vR8XqxXB7Z470u3GdYrdF8MOMNmcMt8tfOZVXR/3EFlrXFeQJb
 WF6Gt/uBRuSHwow==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

From: Linus Torvalds <torvalds@linux-foundation.org>

The single entry is built in a kernel buffer big enough for any name
verify_dirent_name() accepts, and copied out after iterate_dir().

Christian Brauner <brauner@kernel.org> says:

->iterate_shared() can return a positive value without filling in an
entry. eventfs_iterate() does that at the end of a directory. We would
then copy out the uninitialized buffer with a length taken from whatever
is in d_namlen. Only copy out when we actually got an entry. That also
ends such a listing with 0 instead of returning 1 forever.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 49 +++++++++++++++++++++++++++++--------------------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index 18ce6a17cce7..068fd9a5e301 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -181,7 +181,7 @@ struct old_linux_dirent {
 
 struct readdir_callback {
 	struct dir_context ctx;
-	struct old_linux_dirent __user * dirent;
+	struct old_linux_dirent *dirent;
 	int result;
 };
 
@@ -190,7 +190,7 @@ static bool fillonedir(struct dir_context *ctx, const char *name, int namlen,
 {
 	struct readdir_callback *buf =
 		container_of(ctx, struct readdir_callback, ctx);
-	struct old_linux_dirent __user * dirent;
+	struct old_linux_dirent *dirent;
 	unsigned long d_ino;
 
 	if (buf->result)
@@ -205,37 +205,46 @@ static bool fillonedir(struct dir_context *ctx, const char *name, int namlen,
 	}
 	buf->result++;
 	dirent = buf->dirent;
-	scoped_user_write_access_size(dirent, dirent_size(dirent, namlen + 1), efault) {
-		unsafe_put_user(d_ino, &dirent->d_ino, efault);
-		unsafe_put_user(offset, &dirent->d_offset, efault);
-		unsafe_put_user(namlen, &dirent->d_namlen, efault);
-		unsafe_copy_dirent_name(dirent->d_name, name, namlen, efault);
-	}
+	*dirent = (struct old_linux_dirent) {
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
 
 SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 		struct old_linux_dirent __user *, dirent, unsigned int, count)
 {
-	int error;
 	CLASS(fd_pos, f)(fd);
+
+	if (fd_empty(f))
+		return -EBADF;
+
+	/* verify_dirent_name() limits the name to PATH_MAX - 1 */
+	struct old_linux_dirent *kbuf __free(kfree) =
+		kmalloc(dirent_size(kbuf, PATH_MAX), GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
 	struct readdir_callback buf = {
 		.ctx.actor = fillonedir,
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
 
 #endif /* __ARCH_WANT_OLD_READDIR */

-- 
2.53.0

