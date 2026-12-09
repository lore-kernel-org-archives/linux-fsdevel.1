Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783996;
	b=EtOECfu9dld69GmXW6LnTw6nNMXWQ5lzvKLsdDvbkREsNOGNK4k3byWnIa0nRvqjtc8S
	 oDlBlyq/46mmeNvQMHimjGxHrwc5STAZP6htxZmyty4qafxFcNu8QKJRiYdXs8PRGlGFJ
	 j6OSM15eDEeNFAQAlnXVafXdgJ7M/xCLvBod7tMy7s2c/UCScyxqqhVwpIXuDaH/kckd6
	 551cb7wyGpRhp0+ye2ifM4QXbI26NEZ+iDoASp8Y8o7Nj3mqr1w5XWCJlZh/hoFCsHBR0
	 cpUaxOyXiFzc7Lm27h27Cf+chBYwINAgAIqRNn5j4MqdcEB+s3nH7guoaf38hWD7Sbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VD+X5fHXaNF0wmU47J/jWeTMyDY7rwumLAWH30IQmnQ=;
	b=sAiMVsIxoAFjHidxwZlyyDeOMgAlLDwGMCghekjogpZQcjpkpMrhacAXKWA6SPfkZ/6I
	 CCBufOfMkG0fcvJEHs9wPVxT/OeOKzUChHiPKJoGIIeOGc0iFP/IME9FK5ZFEU8hJbNjN
	 082OHXsxeClwIqtuj9D51ziDqQqWWzm5fEMSDYtImuXlqHYCXDiZO8pT8bk0Gml2MaVMr
	 y/PIGkGTG6lqIdDuMiMWVUNfNpg2Y1Ughut8aMLBRJiSdfp7l+Msvh6iVpU7nVe5GyUKr
	 BBgIhRm9hOL/t6rSCMQh3OV+gm0ATrUSKcHorjWUDBEMq/5/a4hVIrQmG3qos1e2aIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZnXWKw8N;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED476606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 02:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZnXWKw8N
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f045b921caso2968255ad.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 18:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796783994; x=1797388794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VD+X5fHXaNF0wmU47J/jWeTMyDY7rwumLAWH30IQmnQ=;
        b=ZnXWKw8NBeWPnU73Ud1YO8RTJFaH1ugSPw8QC+MCT+2C2l0jeFsAitSdkgYSh56CIn
         iX0Cf8ERXuUqoiT1hWKjZhTNoYW427k6pyxkI4MNJ/aU3pF8kmKULYTn+OGwiPoKrEN1
         DkPWUkuZUSA+YlZvfec+idCoEsPu6CBshEnXs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783994; x=1797388794;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VD+X5fHXaNF0wmU47J/jWeTMyDY7rwumLAWH30IQmnQ=;
        b=zs84PJEDrgxvJva94raROW5yuXSXEdoq9IU/2gEuzyTcmUOwbqW/1omKcRRoB5N3Z0
         TDXInzTf7vv5PwJJcC6ThZ+BXqI4h141B6gBFYSKKVqnQnDu3oRsE/ibWRMEx4aGIv94
         RqG6qiYMUPkv5eLZKC1+1RIGS0KWrqxe0/D1vkRqf/OmNkp2sSiixYg8X+Sk82juDcZM
         bj88x9rsmY67uhv076C2dSJWrhEf7Cl6m6/wR8VsiRtMxETtTNHTwkFzhclQ57YZtKB0
         9GRtdw6I/Wv85/KgH2X2QKg44wspJ0kgDKpXEq5iXfqdR9ie+meCIkU3sKf7e0s2lSAc
         FKyg==
X-Gm-Message-State: APuU4Z9UytqCpNOP7/IiUJCFWNN6sh5TUhnsJ1w+bwy9+iILiiwdEZqw
	Hau5wqpBjMkTG4YUl0qXUBBCSty0uJ6hGCt+wWKiHGnkGRbF1sTxwpb/2h+F/bNh8yA=
X-Gm-Gg: AZFdTZcmYPBoBsjgFstKnZ1VTdZmQ6nKyeVOCZx0jjR95tll9YFxcN7H4fGOgs8f5qC
	/GPavoJm/9VwPGVJJqyR59O497QknPIFsi95FMSYGgg1RJjKT3/rNC3XN6E0ter4NlgsWgT83uD
	sDdBkIALndEkJ6Bn8JKKTpemqzqmclKfFb18J4lOJHoSwyauGnDdU1Myi7Bs986/Y4N6qNKIRC7
	skPdn9gPOSeGALw+I2MxOL2S8zB73AsQ/g9TgaUch18y77ZKUtMATn+wtiUV80cGcNMA2hUWwFQ
	pw9GON7vXZUijuPFzo+S4mObIkzmDUkyiiLszjNV0o3hC33Gtv5gbGWKhhQqfIliLxk+YK8Lh8N
	wQuBdGekyvuQ0OtUGcDm/xj64AlEpVMqKwVMajN9hKSfoZJjdml+5AwTsB6u2zNhEZyK57V388n
	y+Uuhd1+FfBgqo9IuhVHGxgwcTkKVANJ6a2jutVd+9i1b5KR/xgwT6LABg1LeofBRLCM11WLVgj
	vLt6cZET7IzAKkJEh93aIvPp2HSliylKE9wuFU2hNZRn9oDjxZN2RuSuMNMeXWJ7yiOKwYmnh8R
	XwZDY7zzx7Jhwzsok4ByKrWhDoaw4xp0N3JF3/hznqR93aaAWXEfGWZh//hMzw+6S25a/TPPPo8
	7Vl+X
X-Received: by 2002:a17:902:ec81:b0:2f4:2506:fc60 with SMTP id d9443c01a7336-2f42c5725d1mr14566245ad.32.1796783994104;
        Tue, 08 Dec 2026 18:39:54 -0800 (PST)
Received: from localhost (c-71-236-167-169.hsd1.or.comcast.net. [71.236.167.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5eb3sm5405955ad.36.2026.12.08.18.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:39:53 -0800 (PST)
From: Linus Torvalds <torvalds@linux-foundation.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Date: Tue, 8 Dec 2026 18:39:51 -0800
Message-ID: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
Subject: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 8 Dec 2026 15:46:59 -0800
Subject: [PATCH] readdir: use a kernel buffer for getdents64 callbacks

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

Converting them is a separate automated "rinse and repeat" phase.

It's worth noting that there are other users of the directory iterators,
and while they don't write to user space memory, they can do things like
allocate memory, take their own locks or wait for user space action:
overlayfs and ecryptfs both do allocations, and ecryptfs can do things
like request_key().

But getting rid of user space accesses would be at least one big step,
and this is the first part of that.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
---

I already sent this patch for comments to Christian earlier, but then
I wrote a whole commit message for it, so I might as well do this more
widely and properly.

The impetus was to avoid the nasty lock issues with taking a page fault
while iterating a directory, but a secondary hope was that it would
actually improve performance too. It does for me, even if that is
probably more about a particular microarchitecture than anything more
fundamental.

It changes EFAULT cases and now writes zeroes into padding, but other
than that it should not have any behavioural changes.

If this looks good to me, I do have a whole series to change all the
other cases too, but they are literally just more of the same, being
a tool-run duplication of this.

And yes, I know this has variable declarations in the middle of 
code. I don't love it, but the alternative looked worse.

Al? Others?

 fs/readdir.c | 88 ++++++++++++++++++++++++++++------------------------
 1 file changed, 48 insertions(+), 40 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index f2288841337a..83842dcf6727 100644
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
@@ -362,59 +360,69 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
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
-	struct getdents_callback64 buf = {
-		.ctx.actor = filldir64,
-		.ctx.count = count,
-		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.current_dir = dirent
-	};
-	int error;
 
 	if (fd_empty(f))
 		return -EBADF;
 
-	error = iterate_dir(fd_file(f), &buf.ctx);
+	if (count > GETDENTS_BUFSIZE)
+		count = GETDENTS_BUFSIZE;
+	void *kbuf __free(kfree) = kmalloc(count, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	struct getdents_callback64 buf = {
+		.ctx.actor = filldir64,
+		.ctx.count = count,
+		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
+		.curr = kbuf,
+		.prev = kbuf,
+		.error = 0,
+	};
+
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
+	return copy_to_user(dirent, kbuf, count) ? -EFAULT : count;
 }
 
 #ifdef CONFIG_COMPAT
-- 
2.56.0.313.g975a75ca90
