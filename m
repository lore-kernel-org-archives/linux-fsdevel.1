Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911388;
	b=oIb42fnqAWxU8FU0oU23cgFONbZ9QFsW77mElZLklgSwcTzMHQlkIc6P1ZjOc4o3RSwM
	 jhxD31pM3FRiRV5ldlibHK6WyQh+b/r0t7ynAkKk6MMWLF1sQjjTcq+jy8YiiT89OmRuy
	 pNY1o3ZKirXPy2BoQAicURXky0jKdQSizmkWybm9PqDj46L+pTedY1vC4hRifMCsH7A3k
	 CJfV0unpciAihY3w3Cs3xoGe8mfclHi+R3hGRZUWpJTZx+5C8GecGoAlnlYAXFIbbmr3c
	 x/CJVaXFWbaOwyrcWXzZ6Ejz0/IFv6osyVGouAx2HOpY59ObzE78YFANZ801EDx8VrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911388;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7g9Wltq+hAi+n41ojMbq8Tw3RV6crBE3mLS8izWFY3k=;
	b=SZUvBhZO0G8wbtA1CMfGeP09kULCu/9vA9lpTN6L5hwuITnFTB+sqi+60YIKsx5v+w6j
	 +oroR8AKRit4HQi8Mr+BKd6rmyMdC2nkvt6w5WbdLNzRZywQ6tqhCSBOuF6ze3NNIno/8
	 kU1D/qimjTn0PODP+YSlkw8Sq67p5SQm+I7d+5FuYnPnXswL0MXwsOoiC6s3O1pRvNmqX
	 UhcX0dqA4FD3f+g+/SRaQn2tjnlOxGGSgxOCbBMtzC3bK0d5f5VuV5L02XEaqg9rlJxHK
	 3e59yPw9N1LVBi1uP+eQBVhJuYCId2TSDKNb4vUPz5HwE9KIpbGHWA061Z8A3/De/4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHws1Z4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE70D606A33C
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHws1Z4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7543A1F00A20;
	Thu, 10 Dec 2026 14:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911388;
	bh=7g9Wltq+hAi+n41ojMbq8Tw3RV6crBE3mLS8izWFY3k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NHws1Z4G3aNfwKC8oAcyMRhbkny0W3n+rk6sLjCD9USARGXbrSugShLEK1tl2EviY
	 U1lJ+0t3EZXKoQJMsQxayhNpHjfOPBo7QUdM00ILvHJ4EeUJ5xGLh6Et7jMoAwL1ya
	 nIOPjMAQUZRdL0Z5XYBq1j5xESHdz9GFu7ZtQ3t8Woj9A9Sp3/LeYgKzcc51C8WP92
	 mWqHFZL/8BEQcEhO4LjUi1YEusD7r+9Cij/ofTbBeRAHvEMR2+GVWzLicxi4tYJ5E5
	 cnlX+mmr+NZiwwICgrw7Z4WgHzvWEe+AvZ82yqmH9fVyeeoSXghJUJTU5z7zxgrBCL
	 gjNR6rV0a2bgg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:24 +0100
Subject: [PATCH 10/32] readdir: add do_getdents()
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-10-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=7922; i=brauner@kernel.org;
 h=from:subject:message-id; bh=1ywPDAqXFcsF4Er49Hw/uXD/zUURaWk/TCuykqZxHac=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDf3+n9I8XtzzaESFXon2HdqUQJZs/y28y3j
 Ttm9ANs09yJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw3wAKCRCOsFbVPuyx
 LScxEACAh4h5KEVuVK6rpXFOysqmcweYN/CG+xviO8rgYyYrfbAuuR+BPUx0GOG7G9wCBTbc0Kq
 5fw4l6YVRMee2Z35chILiaRIMpGZt0jWqmKIHf/03FGaSm8dhzACsm/SgvrLYYHjm7J+SKyV9HK
 CW1oGFhXuPBO16WClKkByucorpiPEMJAJqp98Pe8n7k2Ot8QQaQodF/oRDiEyByLts9yzYpcfra
 8xoLYI1XR2xOTNRobSwFZGc+6vTKzyEpNnnlIOjuOyCSBGbjpDupxQDJVQh4399JbDGFH7z4HxR
 WqKOcuCuN3tyvgJf0qoD47E4/yiI5ULA8W0BAKS5/oav5yObgIf3BUbq31hTvmxmwL6WO9fL1dW
 8EcVRuvN2QXt37w2SgM2x88M5dDYQB7FkZvmi0o6E4fs8vN77AwOSM5LHnzF+KZAL3QrkNMUpn/
 2cmPbtWN2F2GbNaRjwd08PKZjG3bVQLjMhBd0voz8eKauaM3b7vUWBoiDbyAK3pRJeSjX6/Wzla
 EFm77Dq1zAQQJelqtKXBfQ2uvNPv+EnAPc7aEEvb+RfTD2TxEYqGtKbDZ9UpnUR65nTlILxIt7I
 UNnVH9cBCPeZk2mR8IQ8LGTPlFzKynmg98xGMWPwhFRdfwk5T8ewuAclT4wn0Ov/gY6z62e+Xgg
 nO4jSGPTYg3CYTw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

getdents(), getdents64() and the compat getdents() only differ in the
layout of their entries. Add do_getdents() which takes the actor and a
callback that sets d_off in the last entry and let all three call it.
One callback structure is enough for them now.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 199 ++++++++++++++++++++++++-----------------------------------
 1 file changed, 79 insertions(+), 120 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index 3e4865b6f6be..cec2197ad569 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -238,6 +238,57 @@ SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 
 #define GETDENTS_BUFSIZE PAGE_SIZE
 
+/* What a call of the getdents family collects its entries in. */
+struct getdents_buf {
+	struct dir_context ctx;
+	void *curr;	/* where the next entry goes */
+	void *prev;	/* the last entry, @curr if there is none */
+	int error;
+};
+
+/*
+ * getdents(), getdents64() and the compat getdents() only differ in the
+ * layout of their entries: @actor writes one into the kernel buffer and
+ * @set_off sets the offset in the last one.
+ */
+static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
+		       filldir_t actor, void (*set_off)(void *last, loff_t off))
+{
+	CLASS(fd_pos, f)(fd);
+	void *kbuf __free(kfree) = NULL;
+	struct getdents_buf buf = {
+		.ctx.actor = actor,
+		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
+	};
+	int error;
+
+	if (fd_empty(f))
+		return -EBADF;
+
+	if (count > GETDENTS_BUFSIZE)
+		count = GETDENTS_BUFSIZE;
+	kbuf = kmalloc(count, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	buf.ctx.count = count;
+	buf.curr = kbuf;
+	buf.prev = kbuf;
+
+	error = iterate_dir(fd_file(f), &buf.ctx);
+	if (error >= 0)
+		error = buf.error;
+
+	count -= buf.ctx.count;
+	if (!count)
+		return error;
+
+	set_off(buf.prev, buf.ctx.pos);
+	if (copy_to_user(dirent, kbuf, count))
+		return -EFAULT;
+	return count;
+}
+
 /*
  * New, all-improved, singing, dancing, iBCS2-compliant getdents()
  * interface. 
@@ -249,18 +300,11 @@ struct linux_dirent {
 	char		d_name[];
 };
 
-struct getdents_callback {
-	struct dir_context ctx;
-	struct linux_dirent *curr, *prev;
-	int error;
-};
-
 static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 		   loff_t offset, u64 ino, unsigned int d_type)
 {
 	struct linux_dirent *dirent, *prev;
-	struct getdents_callback *buf =
-		container_of(ctx, struct getdents_callback, ctx);
+	struct getdents_buf *buf = container_of(ctx, struct getdents_buf, ctx);
 	unsigned long d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(long));
 	unsigned int flags = d_type;
@@ -307,55 +351,24 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 	return true;
 }
 
-SYSCALL_DEFINE3(getdents, unsigned int, fd,
-		struct linux_dirent __user *, dirent, unsigned int, count)
+static void filldir_set_off(void *last, loff_t off)
 {
-	CLASS(fd_pos, f)(fd);
-
-	if (fd_empty(f))
-		return -EBADF;
-
-	if (count > GETDENTS_BUFSIZE)
-		count = GETDENTS_BUFSIZE;
-	void *kbuf __free(kfree) = kmalloc(count, GFP_KERNEL);
-	if (!kbuf)
-		return -ENOMEM;
-
-	struct getdents_callback buf = {
-		.ctx.actor = filldir,
-		.ctx.count = count,
-		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.curr = kbuf,
-		.prev = kbuf,
-		.error = 0,
-	};
-
-	int error = iterate_dir(fd_file(f), &buf.ctx);
-	if (error >= 0)
-		error = buf.error;
-
-	count -= buf.ctx.count;
-	if (!count)
-		return error;
+	struct linux_dirent *dirent = last;
 
-	buf.prev->d_off = buf.ctx.pos;
-	if (copy_to_user(dirent, kbuf, count))
-		return -EFAULT;
-	return count;
+	dirent->d_off = off;
 }
 
-struct getdents_callback64 {
-	struct dir_context ctx;
-	struct linux_dirent64 *curr, *prev;
-	int error;
-};
+SYSCALL_DEFINE3(getdents, unsigned int, fd,
+		struct linux_dirent __user *, dirent, unsigned int, count)
+{
+	return do_getdents(fd, dirent, count, filldir, filldir_set_off);
+}
 
 static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 		     loff_t offset, u64 ino, unsigned int d_type)
 {
 	struct linux_dirent64 *dirent, *prev;
-	struct getdents_callback64 *buf =
-		container_of(ctx, struct getdents_callback64, ctx);
+	struct getdents_buf *buf = container_of(ctx, struct getdents_buf, ctx);
 	int reclen = ALIGN(dirent_size(dirent, namlen + 1), sizeof(u64));
 	unsigned int flags = d_type;
 
@@ -396,41 +409,17 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	return true;
 }
 
-SYSCALL_DEFINE3(getdents64, unsigned int, fd,
-		struct linux_dirent64 __user *, dirent, unsigned int, count)
+static void filldir64_set_off(void *last, loff_t off)
 {
-	CLASS(fd_pos, f)(fd);
-
-	if (fd_empty(f))
-		return -EBADF;
-
-	if (count > GETDENTS_BUFSIZE)
-		count = GETDENTS_BUFSIZE;
-	void *kbuf __free(kfree) = kmalloc(count, GFP_KERNEL);
-	if (!kbuf)
-		return -ENOMEM;
-
-	struct getdents_callback64 buf = {
-		.ctx.actor = filldir64,
-		.ctx.count = count,
-		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.curr = kbuf,
-		.prev = kbuf,
-		.error = 0,
-	};
-
-	int error = iterate_dir(fd_file(f), &buf.ctx);
-	if (error >= 0)
-		error = buf.error;
+	struct linux_dirent64 *dirent = last;
 
-	count -= buf.ctx.count;
-	if (!count)
-		return error;
+	dirent->d_off = off;
+}
 
-	buf.prev->d_off = buf.ctx.pos;
-	if (copy_to_user(dirent, kbuf, count))
-		return -EFAULT;
-	return count;
+SYSCALL_DEFINE3(getdents64, unsigned int, fd,
+		struct linux_dirent64 __user *, dirent, unsigned int, count)
+{
+	return do_getdents(fd, dirent, count, filldir64, filldir64_set_off);
 }
 
 #ifdef CONFIG_COMPAT
@@ -517,18 +506,11 @@ struct compat_linux_dirent {
 	char		d_name[];
 };
 
-struct compat_getdents_callback {
-	struct dir_context ctx;
-	struct compat_linux_dirent *curr, *prev;
-	int error;
-};
-
 static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen,
 		loff_t offset, u64 ino, unsigned int d_type)
 {
 	struct compat_linux_dirent *dirent, *prev;
-	struct compat_getdents_callback *buf =
-		container_of(ctx, struct compat_getdents_callback, ctx);
+	struct getdents_buf *buf = container_of(ctx, struct getdents_buf, ctx);
 	compat_ulong_t d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(compat_long_t));
 	unsigned int flags = d_type;
@@ -575,40 +557,17 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
 	return true;
 }
 
-COMPAT_SYSCALL_DEFINE3(getdents, unsigned int, fd,
-		struct compat_linux_dirent __user *, dirent, unsigned int, count)
+static void compat_filldir_set_off(void *last, loff_t off)
 {
-	CLASS(fd_pos, f)(fd);
-
-	if (fd_empty(f))
-		return -EBADF;
-
-	if (count > GETDENTS_BUFSIZE)
-		count = GETDENTS_BUFSIZE;
-	void *kbuf __free(kfree) = kmalloc(count, GFP_KERNEL);
-	if (!kbuf)
-		return -ENOMEM;
-
-	struct compat_getdents_callback buf = {
-		.ctx.actor = compat_filldir,
-		.ctx.count = count,
-		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.curr = kbuf,
-		.prev = kbuf,
-		.error = 0,
-	};
-
-	int error = iterate_dir(fd_file(f), &buf.ctx);
-	if (error >= 0)
-		error = buf.error;
+	struct compat_linux_dirent *dirent = last;
 
-	count -= buf.ctx.count;
-	if (!count)
-		return error;
+	dirent->d_off = off;
+}
 
-	buf.prev->d_off = buf.ctx.pos;
-	if (copy_to_user(dirent, kbuf, count))
-		return -EFAULT;
-	return count;
+COMPAT_SYSCALL_DEFINE3(getdents, unsigned int, fd,
+		struct compat_linux_dirent __user *, dirent, unsigned int, count)
+{
+	return do_getdents(fd, dirent, count, compat_filldir,
+			   compat_filldir_set_off);
 }
 #endif

-- 
2.53.0

