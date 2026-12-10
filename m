Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911374;
	b=PRfW2A/58vTtGk+HvRVc0AlnaDLGpu7Ad8mq7dpiwb1Sxq6c0P6O3FVdHkMu0N4uAkGM
	 ksHeoBCX5WRl4YLK7tF14L6SXx+n4teJ8pvttmPwQPPxwcFfCOpvc9MfEtnHbF2EhrooM
	 sPMxHbagD+dPHBKCfWI63WhkhM1cI888z4+QSUBBiWIopZ0hwFxkF1CmdAhyPiPAf9qAA
	 SGActZE0BbkQlSTnaxAVmwfCeZ7KmGm8pkQerbdI+YYtocfRpah68BmEys/RN8p3Y+zCu
	 hObRFrJDAbbV2oNt6zLaPgmz3vLjDNf998CTg1StXNG83F9bBi5q0puY3ZRzMBz98Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911374;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bV8ixw04jHYUu4YxSwF8Vhpp+157UO17T88k/8th47U=;
	b=yXOTgNjSjtBY2iwufeIzl3ww4LW9vK5abX2t4O0CAjVzKZbtLZmkBW7/c5CdFuT8otUQ
	 /iZDPrmJQRkFraSXkT4tiLeRowvm48SokmmddcyUkFPJY9/LvUAyW885H7wUYRqMA1tSW
	 Xn4gtaVysj+NR/3YePX1sjyVq8hXqzgKdmuuaakYxJI0tPuWUsFB+y+457WSVm+yPICkP
	 vroUxp7aj3d25q0RzHRkN/2QI9UNEo50zoerI9PfBrr6/1ZeegqsezWhZLPfmQVBbTKLI
	 Qjp4q+NRYIEtGTO0w1QgGV6KPN39US9Lz17j9eLiErnS9x5v6E+keR6qCoQTpde9+Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdSjIefs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3E9606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdSjIefs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 137AF1F0092B;
	Thu, 10 Dec 2026 14:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911374;
	bh=bV8ixw04jHYUu4YxSwF8Vhpp+157UO17T88k/8th47U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KdSjIefssEfLRg8oKhxiRwr8gjBwi62SfWLLRnFWR5KTM6YyKsgfuEv7sOaHSTC0Q
	 fZyzmkc//aRNEpeQ409J61W4qPDO4Rr+WkgXDMVag6y84NCkrl+DCd7snqi3AMvrUg
	 7ImY/Xc22JoqOUUdj4pVeC8dE16dHQqyqBsJmu1qk8sNuRuVR8dtuJcoHAzKSWfbEA
	 ioygo2IfHTVjnaQb94KY7Jbq5qpSAi9U/vj9NsiepYACArRbWsCL8qMl9I2NFUmecb
	 85sevTMFfHMbXxyO0sYBazTih6mVTr46VmcVN7eJYUV5f3rmDdHMoeS8GDN2SQb0KG
	 upJFtlUf15OnA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:16 +0100
Subject: [PATCH 02/32] readdir: use a kernel buffer for getdents64
 callbacks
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-2-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=8462; i=brauner@kernel.org;
 h=from:subject:message-id; bh=+sJFXDlwOKH2/e9t1NNGyC8dT3lcHh8jQYUbwC4wNDI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDSkSFLfecifM9X4/CwxpQdNDWMQFrFYN++E
 vYgXk1EY7CJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw0gAKCRCOsFbVPuyx
 LRJnD/9HznDgN/gzlXE5fx9gOsKzrHtImoL3c5dzW27fjW4psZrbe+bwV6/K5Cli6rqABpcpY7g
 oe8aSCbJWQ0y8P7mCNGQZ5pr6XchXtqaOebsYN1MHRWkP22Bks48qb9pFtWzpEAMeTxNOKvYxWh
 arbp0cYL2M/Mma6PZvy8nJ8VSZwW4NYI8eBPli4w+pvfUmZgH/Qeov3RwmcrIJvOw7ziwQE/lGv
 xcY3XBkS7v56sDtwu9OQvVXS88gMW+pj/V0b93rUAxjGF9YWNSF+KUmwK712dcFN+DYeyl86oLc
 jFCkCCFrt9+B9zW5O/mlSPBapjdjgEk+oiT1/NdkHFOtqmJYyJbxP+hjeS+me5YICfZw4OZBWXC
 zelpOEaJ2M4I4iFmS4kJUkzEU8rZlvBr0/MHpc9LIGSNtRj4wtzJSee9zbYYXh5SnRf4I49Z6Vh
 LubC0Faqqd/v4iatpG1X2OpgbShOiWz+gt2wV/QiUPdYwQwFtoztalzDJeU9J2xuttr3T190J8l
 9sNGS/YddvdwFX+E11N/DjDc3s0B2tzNbFCaVPrj94qyvvkgF9WG190f3G2uFinI3hyRjiNtq9d
 ZfAl6YQNyB9xLx0fRexYVK7kkFprftjealAnSZYg27zit5IroE7Tp6v6vjxD8hrqki/jmz2zm8w
 eB2BW13cfh9vblQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

From: Linus Torvalds <torvalds@linux-foundation.org>

This is an attempt at both avoiding nested locking issues due to page
faults during the getdents loop, and actually improving performance.

While the extra copy in double-buffering data typically leads to worse
performance, in the case of getdents the typical case is to copy small
entries to user space, and the overhead of CLAC/STAC at least on some
machines is quite noticeable (well, it is on my old Zen2 based
Threadripper, at least).

So staging things in a kernel buffer and then copying one whole buffer
at a time ends up actually improving performance at least on this
machine.  And at the same time it avoids the issue of the filesystem
holding locks over the user copy.  Win win.

Important note: going through a kernel buffer changes more than just
"there's an extra copy".  In particular, it means that the padding both
inside the 'struct linux_dirent64' and between dirent entries now
_matters_.

In particular, when writing the dirent directly to user space, we could
just skip the padding entirely, since it was just whatever contents the
user space already had.  Same went for the inter-record padding.  That
is no longer true when we write to a kernel buffer and then copy the
whole buffer in one fell swoop into user space.  Now we need to clear
that padding while writing the entries, in order to not have to clear
the whole buffer before-hand.

That then causes this code to have a couple of unusual patterns. That

	// Use a structure initializer to clear and padding
	// inside 'struct linux_dirent64'
	*dirent = (struct linux_dirent64) {
		.d_ino = ino,
		.d_reclen = reclen,
		.d_type = d_type,
	};

looks like admittedly odd code, but it's intentional: using an
initializer, together with our use of "-fzero-init-padding-bits=all" is
what makes something like that write not just the three dirent fields in
question, but also any padding between them.

[ Side note: I don't think that kind of padding actually happen to be a
  case for any of our directory entry types, but I was too lazy to
  check, and so preferred that "defensive programming" kind of strange
  syntax so that we can use the same pattern for all the cases ]

The kernel buffer is arbitrarily limited to one page.  That said, it may
be arbitrary, but I looked not only at a real load ("git status" on the
kernel tree) where one page covered 98% of all cases, but I also ran
some benchmarks with large directories against the default 32kB buffer
that glibc uses.

And using a 4k kernel buffer still outperformed the old "copy to a
larger 32kB user space buffer" code.

Whether that was due to the CLAC/STAC overhead or just because a smaller
buffer just stays in cache better, or a combination of the two (or some
other issue entirely) I didn't bother to try to figure out - I was just
happy to see improved performance with simpler code.

[ The buffer size may not be noticeable - and we could also loop over a
  smaller buffer in kernel space - but a *real* performance improvement
  would probably be to teach user space to not do the extra final
  getdents call at EOF just to see a 0 return value for "no more
  entries".

  That's a completely separate and independent issue with the getdents
  interface, though ]

Note that this _only_ does the standard getdents64() system call.  The
old interfaces - getdents and old_readdir, and their compat
counterparts, along with the alpha-specific osf_getdirentries() and the
special VFAT filesystem ioctls - still copy the filesystem directory
iterator data to user space directly.

Converting them is a separate "rinse and repeat" phase.

It's worth noting that there are other users of the directory iterators,
and while they don't write to user space memory, they can do things like
allocate memory, take their own locks or wait for user space action:
things like overlayfs and ecryptfs both do allocations, and ecryptfs can
do things like request_key().

But getting rid of user space accesses would be at least one big step,
and this is the first part of that.

Christian Brauner <brauner@kernel.org> says:

count is an unsigned int so on 64-bit a failed copy returned 4294967282
instead of -EFAULT. I've fixed that up.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 86 +++++++++++++++++++++++++++++++++---------------------------
 1 file changed, 48 insertions(+), 38 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index f2288841337a..20260126bc10 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -338,19 +338,17 @@ SYSCALL_DEFINE3(getdents, unsigned int, fd,
 
 struct getdents_callback64 {
 	struct dir_context ctx;
-	struct linux_dirent64 __user * current_dir;
-	int prev_reclen;
+	struct linux_dirent64 *curr, *prev;
 	int error;
 };
 
 static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 		     loff_t offset, u64 ino, unsigned int d_type)
 {
-	struct linux_dirent64 __user *dirent, *prev;
+	struct linux_dirent64 *dirent, *prev;
 	struct getdents_callback64 *buf =
 		container_of(ctx, struct getdents_callback64, ctx);
 	int reclen = ALIGN(dirent_size(dirent, namlen + 1), sizeof(u64));
-	int prev_reclen;
 	unsigned int flags = d_type;
 
 	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
@@ -362,59 +360,71 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	buf->error = -EINVAL;	/* only used if we fail.. */
 	if (reclen > ctx->count)
 		return false;
-	prev_reclen = buf->prev_reclen;
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev_reclen && signal_pending(current))
+
+	dirent = buf->curr;
+	prev = buf->prev;
+
+	if (!(flags & FILLDIR_FLAG_NOINTR) && prev != dirent && signal_pending(current))
 		return false;
-	dirent = buf->current_dir;
-	prev = (void __user *)dirent - prev_reclen;
-	scoped_user_write_access_size(prev, reclen + prev_reclen, efault) {
-		/* This might be 'dirent->d_off', but if so it will get overwritten */
-		unsafe_put_user(offset, &prev->d_off, efault);
-		unsafe_put_user(ino, &dirent->d_ino, efault);
-		unsafe_put_user(reclen, &dirent->d_reclen, efault);
-		unsafe_put_user(d_type, &dirent->d_type, efault);
-		unsafe_copy_dirent_name(dirent->d_name, name, namlen, efault);
-	}
 
-	buf->prev_reclen = reclen;
-	buf->current_dir = (void __user *)dirent + reclen;
+	/* This might be 'dirent->d_off', but if so it will get overwritten */
+	prev->d_off = offset;
+
+	// Clear the padding and update for the next entry
+	void *end = (void *)dirent + reclen;
+	memset(end - sizeof(u64), 0, sizeof(u64));
+	buf->curr = end;
+	buf->prev = dirent;
 	ctx->count -= reclen;
-	return true;
 
-efault:
-	buf->error = -EFAULT;
-	return false;
+	// Use a structure initializer to clear and padding
+	// inside 'struct linux_dirent64'
+	*dirent = (struct linux_dirent64) {
+		.d_ino = ino,
+		.d_reclen = reclen,
+		.d_type = d_type,
+	};
+	memcpy(dirent->d_name, name, namlen);
+	return true;
 }
 
+#define GETDENTS_BUFSIZE PAGE_SIZE
+
 SYSCALL_DEFINE3(getdents64, unsigned int, fd,
 		struct linux_dirent64 __user *, dirent, unsigned int, count)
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
 	struct getdents_callback64 buf = {
 		.ctx.actor = filldir64,
 		.ctx.count = count,
 		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.current_dir = dirent
+		.curr = kbuf,
+		.prev = kbuf,
+		.error = 0,
 	};
-	int error;
-
-	if (fd_empty(f))
-		return -EBADF;
 
-	error = iterate_dir(fd_file(f), &buf.ctx);
+	int error = iterate_dir(fd_file(f), &buf.ctx);
 	if (error >= 0)
 		error = buf.error;
-	if (buf.prev_reclen) {
-		struct linux_dirent64 __user * lastdirent;
-		typeof(lastdirent->d_off) d_off = buf.ctx.pos;
 
-		lastdirent = (void __user *) buf.current_dir - buf.prev_reclen;
-		if (put_user(d_off, &lastdirent->d_off))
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
 
 #ifdef CONFIG_COMPAT

-- 
2.53.0

