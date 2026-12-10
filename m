Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911378;
	b=RHl2UW+u84WbWUHpJGp1rXzgWedYGfZQd6uiDZCLEuAelrE4TnGRm1FAWGSLOTQkMOS1
	 5+lS1U8l09nSIXCbdeH4VC6cflP4pNjvZfp1gCJxqSsvJGyOZEbZRitGBwZY+2KQ8ECVU
	 tvdUX2FuOuqIYMhe4IHswjI8o9tzSxMLFaLGRTsmAdNPn9s4xH0gzjYl9RHQ9lNV5/3Gb
	 uOT7ErALieLZe/biDY4ihGPerT5oVkZs4eNjVAlpLy/OwxvuVcVh1AhXcT+5ahQrEaB7t
	 Bl0y20BL7mNZLneu0vi7MjhQ+PSiOiCZB+W33bWAcUaAAUXxHRY2pvE4aNZ9yrJsR5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911378;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=L4lfs8fFWQ7jdP/iN5bowsxY0jDc5rq3XcHTzFyxwBo=;
	b=TQ0aLdCjTULCV/UA9V0enMGhY006SrA/v3MIgKEg92z03CNKMP9vbORt/CdZZ35IamyK
	 14lSOW+BzovN3Kie9zqGWdK4vxB0yImWHKiUPPwU6judoaD1u8YAiLkNMO1qgX68whjxN
	 O9N+oUII9L7qAqiCetMftU+DKSrJDhvDsuZ6a3SiCyPdt3KVLMzsNIWOTiiBeRxNVmyD0
	 5B/bxA0qP/Wo3ZQRmwOnYYjneTEKcPVvcg5cz3FUbDxLND3Xlu1AF+u+qf8/N872y605b
	 1I5dyX1Hxkk1i+TJ65Hej6CIuKN/wBixUaiSBMcNhNpnCFJleRSwT8xz8+lYRFiIXmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqjGuMOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15242606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqjGuMOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01101F00A13;
	Thu, 10 Dec 2026 14:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911377;
	bh=L4lfs8fFWQ7jdP/iN5bowsxY0jDc5rq3XcHTzFyxwBo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IqjGuMOc05TcaOWPnUC6MTsWFlkUTmGKlzWfLMT7r5Z7ekCGpv89yCbUFmpwM8PEf
	 126UQwoUTMvKq07b7SHblBqxzPyiFtvfG8BPGwdj9r/ZdMUqWSrG65VQbzRUdES2zU
	 gZ+HHRZvXshsF1hsIJwMg7KpojEa433+MEU7OMS+yFiF29NOZPiIAEaT6EY/m7K90k
	 EIA/SkY2ajvnJ2+5dPxmdSlE6F82PAxGW0YxxPojugOG6bD20dTKGlWQ7NECsQcIDU
	 miJybYVmQXD3nCPGQ2sR8tqLxt+1/uJ2yrrBXnWWoGajfTaiPvlqSITwsre0lhPBLN
	 jRKeH1wBvW3uw==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:18 +0100
Subject: [PATCH 04/32] readdir: fill a kernel buffer in compat getdents and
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-4-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4323; i=brauner@kernel.org;
 h=from:subject:message-id; bh=RRCYfpDx8IP90WvGwzOUeKXj75+TNTY3OUaUiQqcjjk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDWBDw8EgH4+StYrkwxsSGxMeGhyaRoek7h5
 9UbY6p6aiWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw1gAKCRCOsFbVPuyx
 LQRMD/9Um4rV4FSaeSTTSV+bxRrzDa/C2CIbiVv8AZIG8ZMgwzeCGQpRUHTB//U7gARSQWQ6DCb
 U2ySFICBTeKrV3aWXb4iFojP05NKkJak/m9f0mFgIlBB5vlUQeC1ktuOz/Bze3Z0yHwv7InlZXP
 2RG70zCg0NwWOvVonK8h8V16HzUVFqJLGpkCAbu3KKhaGZ7L22zIcmsOV6kB+s55Ss3I3CwXdMd
 DVGlbJyJ47UbOAqpJg9ApNvvprxHG40ngEcZXW9Rt/qtqucg0/z/txbNSgnHyEme33X/9cR5B6a
 xsfIR3nEOtDjr3GpZmwcA6zWir+DKm7wqIFY9lGiD+lLGckQTs/CYDjhHb+wHCZnp5Ehh6qE7Oo
 PeO0zYizCeWYtm/+s3sfenw10ebvarCy8KOrTCJneAip03ZFQw82wyhycW4Zm6QEecY+B8BAwms
 iAWLbYmCiqNqKT5F2AvRrpb6oRAzPQGI5pD4P+FS+xd4NHdOgLQ0zb9kVtzZ77USdHgmWw85EnT
 uJrj3ddr1ee5Wqon/uTkiuh2z1tsPxklthMrJ3cVGvE261GU2WngSJQ8dPxTw+Ud3p2XBMjKuRK
 zNKsoITxqJCQo/Hh51hbBMGrWpocAJ3UU8UZpuh1UqBlo5ENgs3vslgwwRWBr9y83nNk0s9xFVc
 HbKNGljzKhI8cgg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

From: Linus Torvalds <torvalds@linux-foundation.org>

Same as the native getdents.

Christian Brauner <brauner@kernel.org> says:

Same fixup as for getdents64. The compat caller only sees the lower 32
bits of the return value so it got -EFAULT either way.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 81 ++++++++++++++++++++++++++++++++++--------------------------
 1 file changed, 46 insertions(+), 35 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index df445c600ee0..18ce6a17cce7 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -514,20 +514,18 @@ struct compat_linux_dirent {
 
 struct compat_getdents_callback {
 	struct dir_context ctx;
-	struct compat_linux_dirent __user *current_dir;
-	int prev_reclen;
+	struct compat_linux_dirent *curr, *prev;
 	int error;
 };
 
 static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen,
 		loff_t offset, u64 ino, unsigned int d_type)
 {
-	struct compat_linux_dirent __user *dirent, *prev;
+	struct compat_linux_dirent *dirent, *prev;
 	struct compat_getdents_callback *buf =
 		container_of(ctx, struct compat_getdents_callback, ctx);
 	compat_ulong_t d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(compat_long_t));
-	int prev_reclen;
 	unsigned int flags = d_type;
 
 	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
@@ -544,55 +542,68 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
 		buf->error = -EOVERFLOW;
 		return false;
 	}
-	prev_reclen = buf->prev_reclen;
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev_reclen && signal_pending(current))
+
+	dirent = buf->curr;
+	prev = buf->prev;
+
+	if (!(flags & FILLDIR_FLAG_NOINTR) && prev != dirent && signal_pending(current))
 		return false;
-	dirent = buf->current_dir;
-	prev = (void __user *) dirent - prev_reclen;
-	scoped_user_write_access_size(prev, reclen + prev_reclen, efault) {
-		unsafe_put_user(offset, &prev->d_off, efault);
-		unsafe_put_user(d_ino, &dirent->d_ino, efault);
-		unsafe_put_user(reclen, &dirent->d_reclen, efault);
-		unsafe_put_user(d_type, (char __user *)dirent + reclen - 1, efault);
-		unsafe_copy_dirent_name(dirent->d_name, name, namlen, efault);
-	}
 
-	buf->prev_reclen = reclen;
-	buf->current_dir = (void __user *)dirent + reclen;
+	/* This might be 'dirent->d_off', but if so it will get overwritten */
+	prev->d_off = offset;
+
+	// Clear the padding and update for the next entry
+	void *end = (void *)dirent + reclen;
+	memset(end - sizeof(compat_long_t), 0, sizeof(compat_long_t));
+	buf->curr = end;
+	buf->prev = dirent;
 	ctx->count -= reclen;
+
+	*dirent = (struct compat_linux_dirent) {
+		.d_ino = d_ino,
+		.d_reclen = reclen,
+	};
+	memcpy(dirent->d_name, name, namlen);
+	// d_type is the last byte, so the NUL can be before the cleared word
+	dirent->d_name[namlen] = 0;
+	*(char *)(end - 1) = d_type;
 	return true;
-efault:
-	buf->error = -EFAULT;
-	return false;
 }
 
 COMPAT_SYSCALL_DEFINE3(getdents, unsigned int, fd,
 		struct compat_linux_dirent __user *, dirent, unsigned int, count)
 {
 	CLASS(fd_pos, f)(fd);
+
+	if (fd_empty(f))
+		return -EBADF;
+
+	if (count > GETDENTS_BUFSIZE)
+		count = GETDENTS_BUFSIZE;
+	void *kbuf __free(kfree) = kmalloc(count, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
 	struct compat_getdents_callback buf = {
 		.ctx.actor = compat_filldir,
 		.ctx.count = count,
 		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.current_dir = dirent,
+		.curr = kbuf,
+		.prev = kbuf,
+		.error = 0,
 	};
-	int error;
 
-	if (fd_empty(f))
-		return -EBADF;
-
-	error = iterate_dir(fd_file(f), &buf.ctx);
+	int error = iterate_dir(fd_file(f), &buf.ctx);
 	if (error >= 0)
 		error = buf.error;
-	if (buf.prev_reclen) {
-		struct compat_linux_dirent __user * lastdirent;
-		lastdirent = (void __user *)buf.current_dir - buf.prev_reclen;
 
-		if (put_user(buf.ctx.pos, &lastdirent->d_off))
-			error = -EFAULT;
-		else
-			error = count - buf.ctx.count;
-	}
-	return error;
+	count -= buf.ctx.count;
+	if (!count)
+		return error;
+
+	buf.prev->d_off = buf.ctx.pos;
+	if (copy_to_user(dirent, kbuf, count))
+		return -EFAULT;
+	return count;
 }
 #endif

-- 
2.53.0

