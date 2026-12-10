Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911376;
	b=Tfa2jIPmG3WvQnC69x5cLrSKjlx77eTbNepg1bFcv/qiwdAxg5OdBfPBYDCeynupQ+NK
	 l+Ya8zQehyrKluh3Av/BqgiRR1Jp3WKbjVGTOMIagnclcqZeNsRpf58o5KXNUuMSS8G4F
	 lnbHP1lHe3Ll6RoWjPfNdCkmlGVf63+RsyWfvdXlb7GRT203b6tBtahXGDEinr5187sFa
	 gux/yQSipItVB6uNlN2YubnrLJaLL/1anW9nhGYh68yyIbHTrVufXgM4ti9lRdMLGdcLE
	 OmNAoDv5DE0dl3dLMdXOF0p86V2FaAOzHfGXsaCjXTq2JQrraERlvleq1bJRWarP+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911376;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CnKaQ7iA2jGrr0ERBimwypUi5bw97uXsU9dwfTwwX8I=;
	b=QVotQUyIQh2l1PqJFbWA83RMQXCrHKAS7hfIFtVfB/a4uYj1xyJ3ku70uOUdIsv/tqqU
	 2ZQgt8zP5E+qaKhEEJlSp73yzIO+ltcA1rf3Xwnng+3JXxbjhvaTywC02RbL/3Y5EbX0O
	 Io4QryAkyw7sS8N8hjIVEVE1o5XhuUuCTL8TgosYmWRCl/dfht3SuNilnTNVTaV3lxb/T
	 1k8Xsr4wfBMA88Dk6eBQgOaAyIkm+nA5zl52ae8XgvdyuJ2VIWUYtJXk+Vdj68cxoAgSi
	 Ho5CCx9B53iC8m28Zv+gkUQgtuNq7emscgcID5n5CegA5zvq9UC8/GkttiHZPtiNRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgFcg9ih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601A4606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgFcg9ih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53301F00A04;
	Thu, 10 Dec 2026 14:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911376;
	bh=CnKaQ7iA2jGrr0ERBimwypUi5bw97uXsU9dwfTwwX8I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZgFcg9ihzPgnbFYUWAiptiJ/DZypR0GaV6F6sUX2MneAZQ70jgxutFPu9a/FN+gB6
	 ljFDLDWJHOs6Mcd8jW82fH1iAaa1mmXXkRK2fO/n99H680gVpfh46icjiB2ibclB0j
	 atf+OltAQ7rSkqkAJaT/pFJoSSkaCDg3Wm8b6OMsJOBsTY1nc9P6k9fmHQF+9yIWOp
	 jH21CcJC/TQOTxHxcX1y+qWZwUARhAdQNSPYtD2i+zq6xUbPCatQZxp0tGNvMTQgGd
	 1r0tE0+MRBJYnPgnoRMjL0O2puHmnoWj/ZlIvikBy4G9ix1c6TzkebGor/R00v0Ot7
	 OcNGYdX4JcIQg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:17 +0100
Subject: [PATCH 03/32] readdir: fill a kernel buffer in getdents and copy
 it out afterwards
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-3-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4901; i=brauner@kernel.org;
 h=from:subject:message-id; bh=/6Wkt540jONVKzE+RUB6ogiw7VIGihaBcMpPlHpYf4U=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDUx5fsqBRFvGBV5ilTWaJIHzZP4JYDCtm79
 xAP6gRb7X6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw1AAKCRCOsFbVPuyx
 LQUrD/sEd/gPegxQ0AR91dy5n6Ln5xdlNhRriIsBkscMP8zOSVqYLRXsvtqjAEkkSAhGJViqm4d
 0U+KTact3mvRdvVSaXqfQq/RDHaAZBtJEet3fA8QD64qOuARtfyVm4VQFUo3FNHvJbd0PVC5eZS
 78/fHr1BYiOEKHn2XG6AD1Sf6Nxe9zLtbHvXRfXs7SPYe59EpdcKpcjsmUBcCGMHI5MnAtC4Unj
 /TydXXzrvq1xpL2sK13NDfdGJd01JLnyEYv7PlZYumIYSMWCD8J7lKKrLAeZd3TSiACtPtPQgHN
 DglCpPXWyDH4TQKkoZLtGv2BgAOfgwaAYIkhsEe3MQxHd4sl+BSIIlzUBi1w6Jp57CkTOrZLEUT
 Tso8HMAiII2jjHzPHhk9jwbkElomDUirG48PLhUd899g7ZpuRuSO2ccU4nnlzda9QxWYZPSxavC
 0zSzsE9o22fSybHtGnZvjIR2l5mH/SbA1Mk8AB9pfIfO7VyNM0em8wH6fA4M30bHrsKkvVpqLII
 pA4egXcNmj+SKDyc/HvffX++A/WD14HQykT2++cnvwbfB707iICvLgrvzDjpiPEXFmKO56pz1QY
 minSRhldYPloj88v9+0+cCoX/Vd2RZNWzvloQemNyRw01HvDwvF2SR7mHLQhMXDw3418IvI5CUd
 QHgU3KUqXXKVnGw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

From: Linus Torvalds <torvalds@linux-foundation.org>

Same as getdents64. d_type is stored in the last byte of the record, so
the name's NUL may fall before the cleared last word and is stored
explicitly.

Christian Brauner <brauner@kernel.org> says:

Same fixup as for getdents64. A failed copy returned 4294967282 instead
of -EFAULT on 64-bit.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 86 +++++++++++++++++++++++++++++++++---------------------------
 1 file changed, 48 insertions(+), 38 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index 20260126bc10..df445c600ee0 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -240,6 +240,8 @@ SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 
 #endif /* __ARCH_WANT_OLD_READDIR */
 
+#define GETDENTS_BUFSIZE PAGE_SIZE
+
 /*
  * New, all-improved, singing, dancing, iBCS2-compliant getdents()
  * interface. 
@@ -253,20 +255,18 @@ struct linux_dirent {
 
 struct getdents_callback {
 	struct dir_context ctx;
-	struct linux_dirent __user * current_dir;
-	int prev_reclen;
+	struct linux_dirent *curr, *prev;
 	int error;
 };
 
 static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 		   loff_t offset, u64 ino, unsigned int d_type)
 {
-	struct linux_dirent __user *dirent, *prev;
+	struct linux_dirent *dirent, *prev;
 	struct getdents_callback *buf =
 		container_of(ctx, struct getdents_callback, ctx);
 	unsigned long d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(long));
-	int prev_reclen;
 	unsigned int flags = d_type;
 
 	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
@@ -283,57 +283,69 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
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
-		/* This might be 'dirent->d_off', but if so it will get overwritten */
-		unsafe_put_user(offset, &prev->d_off, efault);
-		unsafe_put_user(d_ino, &dirent->d_ino, efault);
-		unsafe_put_user(reclen, &dirent->d_reclen, efault);
-		unsafe_put_user(d_type, (char __user *)dirent + reclen - 1, efault);
-		unsafe_copy_dirent_name(dirent->d_name, name, namlen, efault);
-	}
 
-	buf->current_dir = (void __user *)dirent + reclen;
-	buf->prev_reclen = reclen;
+	/* This might be 'dirent->d_off', but if so it will get overwritten */
+	prev->d_off = offset;
+
+	// Clear the padding and update for the next entry
+	void *end = (void *)dirent + reclen;
+	memset(end - sizeof(long), 0, sizeof(long));
+	buf->curr = end;
+	buf->prev = dirent;
 	ctx->count -= reclen;
+
+	*dirent = (struct linux_dirent) {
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
 
 SYSCALL_DEFINE3(getdents, unsigned int, fd,
 		struct linux_dirent __user *, dirent, unsigned int, count)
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
 	struct getdents_callback buf = {
 		.ctx.actor = filldir,
 		.ctx.count = count,
 		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.current_dir = dirent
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
-		struct linux_dirent __user * lastdirent;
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
 
 struct getdents_callback64 {
@@ -388,8 +400,6 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	return true;
 }
 
-#define GETDENTS_BUFSIZE PAGE_SIZE
-
 SYSCALL_DEFINE3(getdents64, unsigned int, fd,
 		struct linux_dirent64 __user *, dirent, unsigned int, count)
 {

-- 
2.53.0

