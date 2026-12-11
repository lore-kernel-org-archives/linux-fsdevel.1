Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997937;
	b=Yc/qw2TJpDzM7Ic50+1XuacIk4lHoWgMW7qUas1v4a30LzaS1lx4L2YDtgX2rIadTQon
	 qfTv9t1E8QcTtJcIiZBazPi44oZA7uFFVOuveEWsSn+lawJHi/gUYhdhlhgrhNXm0qkPf
	 KADwpcuuByeBFYKCvBqP292M4XjIA4G1pWdny+sUXPvoOvYgTglSuLviufjc6o6btfd+e
	 3lFWuqC89vMevuXqnfx92XILdhxBlMe8v+4W497GWGpepTjD200xHwjlQ2HCc2IILEi4+
	 8hTnPWiIMv5owZVMJTkYt1XI6ZODZxXc8aDQoC0ygXr8vh1wnZMZtBxYnpzMQGMU2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997937;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cW8OQNTF1WsWcbCGqgO7hyQ2hNBcl+zaS0ciOIjB6KU=;
	b=fUKabp/1S//co/k4k37xvdz9yqrZWyfAxn3Kz1dMnBRfJUWxnrmhZD9HdqjNaWkm7gBb
	 EM/ozVK6thBj8OSUE6YFcdMkkFpF+RkrpEG8z3ORiCQSkH0Hl7jw266G+RtvCe2iqdE8V
	 L6XdGllFkxGFcEfxd6NRfepNRFwCq0Lj7NyFmXBXJSnG5KwZQiHvYtCfT+5Hm28wpmrYq
	 aIoAI1DFqDiXS7YZMianGMA0jZWskRsJpsku6IvoGbNN4FJy8gtkfptQvbjWbqW/JfAcy
	 QOBZI7VJU5DB3zNzfESz0iPC/zi0LC6Zz5SC0iav5gNsvnbt40A3qynXl+Zbr13V/yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMhOUGsg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DB3606A31A;
	Fri, 11 Dec 2026 14:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMhOUGsg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983911F0093B;
	Fri, 11 Dec 2026 14:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997937;
	bh=cW8OQNTF1WsWcbCGqgO7hyQ2hNBcl+zaS0ciOIjB6KU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lMhOUGsgVm/6WoGvLszElc6hPC/Oav9XdR4/9TJ6nft4tNy4uvwtSmWBtZ+1JmfNZ
	 NI46ZpUs1SypZBG0JCatNbMAOIjlIiVkdgeiVVb2wH3XBPcX6GHGiLjdfa8Yi9yvnI
	 rdP4H5JS+eK6U02ivxO3MTr1FaIXTChVR+7FYB6451RS9sHtBkJ/73rBcSbTYU0GAH
	 3oxLGqFLbnsS9z3AxVooWKob359CoNKVxSiLeriQ7XRw/+25N/5tPKUbQxwdWqOXKb
	 Qoid7rntTdDMEgZqGrMpCmHlfcnwzuYDqFGOKrGWFeFFR/b2ePht67ltwHtBUvcA0v
	 2IJS04+755YrA==
Date: Fri, 11 Dec 2026 15:05:33 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel
 buffer
Message-ID: <20261211-aussehen-schrebergarten-bohnenkraut-801fc2966247@brauner>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
 <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
 <20261211-gezweifelt-sohlen-verzogen-44326bb1c0e7@brauner>
 <CAHk-=wg17qzmUOgMRpB=3ophGJ78eus6zENSib6351bLfJ0VJg@mail.gmail.com>
 <20261211-staunen-biegen-rangordnung-96cb095ec1b1@brauner>
 <CAHk-=wg8JvANKnp3fUzAVb0Oixusy6=zdBgyfz9d-VA1H-7Ezg@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAHk-=wg8JvANKnp3fUzAVb0Oixusy6=zdBgyfz9d-VA1H-7Ezg@mail.gmail.com>

On Thu, Dec 10, 2026 at 04:50:51PM -0800, Linus Torvalds wrote:
> See, the thing is, I'd rather make *FUSE* do the extra work of
> allocating a bigger area.

See below.

>  - the core readdir code just always allocates a fixed area

Almost. getdents starts with 4k and uses 8k from the second pass on.
The issue is that the longest name doesn't fit into 4k anyway. So small
directories still never see more than 4k. I tried 4k for every pass but
that costs xfs and btrfs dearly. And I don't think the two pass is all
that bad.

>  - the core code adds extra information to the iterator context: the
> whole "this is how much I *will* be asking for

Added ctx->total.

> And normally, fuse would know that yes, it gets called repeatedly: the
> one exception right now is EFAULT. But that could be dealt with either
> by just calling the filesystem *anyway* - it's not exactly a
> performance-critical situation - or we could have some "cleanup
> protocol" in that context too: fuse coudl tell "call this function
> when you're done, because I have those extra allocations I need to
> free".

Yes, I have ctx->done and ctx->private. FUSE asks the server for
ctx->total, keeps what didn't fit for the next pass and frees it in
->done.

So now getdents calls ->done at the end, so EFAULT and signals are
covered too. It's one READDIR request per call again like on mainline
and we can drop FOP_DIR_ROUNDTRIP.

I also made sure that overlayfs passes all of that through
ovl_iterate_real(). IOW, FUSE below overlayfs just works.

While I was massaging this, I ended up splitting iterate_dir() so the
LSM hook and fsnotify run once per call and only the lock and
->iterate_shared() run for every pass.

So with all of that we can:

* list big dirs 8-21% faster than on mainline
* 100 entries 15% faster
* and an empty one about as fast as on mainline

So:

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index 0f1a825a30b6..e1b6df1ac9fb 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -126,9 +126,12 @@ static bool fuse_emit(struct file *file, struct dir_context *ctx,
 			dirent->type);
 }
 
-static int parse_dirfile(char *buf, size_t nbytes, struct file *file,
-			 struct dir_context *ctx)
+/* Returns how much of @buf was emitted. */
+static ssize_t parse_dirfile(char *buf, size_t nbytes, struct file *file,
+			     struct dir_context *ctx)
 {
+	char *start = buf;
+
 	while (nbytes >= FUSE_NAME_OFFSET) {
 		struct fuse_dirent *dirent = (struct fuse_dirent *) buf;
 		size_t reclen = FUSE_DIRENT_SIZE(dirent);
@@ -147,7 +150,7 @@ static int parse_dirfile(char *buf, size_t nbytes, struct file *file,
 		ctx->pos = dirent->off;
 	}
 
-	return 0;
+	return buf - start;
 }
 
 static int fuse_direntplus_link(struct file *file,
@@ -288,13 +291,14 @@ static void fuse_force_forget(struct file *file, u64 nodeid)
 	/* ignore errors */
 }
 
-static int parse_dirplusfile(char *buf, size_t nbytes, struct file *file,
-			     struct dir_context *ctx, u64 attr_version,
-			     u64 evict_ctr)
+/* Returns how much of @buf was emitted, all of it is linked with @link. */
+static ssize_t parse_dirplusfile(char *buf, size_t nbytes, struct file *file,
+				 struct dir_context *ctx, u64 attr_version,
+				 u64 evict_ctr, bool link)
 {
 	struct fuse_direntplus *direntplus;
 	struct fuse_dirent *dirent;
-	size_t reclen;
+	size_t reclen, emitted = 0;
 	int over = 0;
 	int ret;
 
@@ -318,19 +322,28 @@ static int parse_dirplusfile(char *buf, size_t nbytes, struct file *file,
 			   which we did not link.
 			*/
 			over = !fuse_emit(file, ctx, dirent);
-			if (!over)
+			if (!over) {
 				ctx->pos = dirent->off;
+				emitted += reclen;
+			}
 		}
 
 		buf += reclen;
 		nbytes -= reclen;
 
-		ret = fuse_direntplus_link(file, direntplus, attr_version, evict_ctr);
-		if (ret)
-			fuse_force_forget(file, direntplus->entry_out.nodeid);
+		if (link) {
+			ret = fuse_direntplus_link(file, direntplus,
+						   attr_version, evict_ctr);
+			if (ret)
+				fuse_force_forget(file,
+						  direntplus->entry_out.nodeid);
+		} else if (over) {
+			/* Kept from an earlier pass, linked back then. */
+			break;
+		}
 	}
 
-	return 0;
+	return emitted;
 }
 
 static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize)
@@ -370,21 +383,108 @@ static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *
 	return NULL;
 }
 
+/* What didn't fit of a reply, for the next pass of the same call. */
+struct fuse_readdir_rest {
+	struct page **pages;
+	struct folio **folios;
+	unsigned int nr_pages;
+	char *buf;	/* @pages, mapped */
+	size_t off;	/* what was emitted */
+	size_t len;
+	loff_t pos;	/* where @off is in the directory */
+	bool plus;
+};
+
+static void fuse_readdir_done(struct dir_context *ctx)
+{
+	struct fuse_readdir_rest *rest = ctx->private;
+
+	vm_unmap_ram(rest->buf, rest->nr_pages);
+	kfree(rest->folios);
+	release_pages(rest->pages, rest->nr_pages);
+	kfree(rest->pages);
+	kfree(rest);
+	ctx->private = NULL;
+	ctx->done = NULL;
+}
+
+/* Keep @buf from @off on for the next pass, @ctx->done frees it. */
+static bool fuse_keep_rest(struct dir_context *ctx, struct page **pages,
+			   struct fuse_args_pages *ap, char *buf, size_t off,
+			   size_t len, bool plus)
+{
+	struct fuse_readdir_rest *rest;
+
+	rest = kmalloc_obj(*rest);
+	if (!rest)
+		return false;
+
+	*rest = (struct fuse_readdir_rest) {
+		.pages		= pages,
+		.folios		= ap->folios,
+		.nr_pages	= ap->num_folios,
+		.buf		= buf,
+		.off		= off,
+		.len		= len,
+		.pos		= ctx->pos,
+		.plus		= plus,
+	};
+	ctx->private = rest;
+	ctx->done = fuse_readdir_done;
+	return true;
+}
+
+static int fuse_emit_rest(struct file *file, struct dir_context *ctx)
+{
+	struct fuse_readdir_rest *rest = ctx->private;
+	char *buf = rest->buf + rest->off;
+	size_t nbytes = rest->len - rest->off;
+	ssize_t used;
+
+	if (rest->plus)
+		used = parse_dirplusfile(buf, nbytes, file, ctx, 0, 0, false);
+	else
+		used = parse_dirfile(buf, nbytes, file, ctx);
+	if (used < 0) {
+		fuse_readdir_done(ctx);
+		return used;
+	}
+
+	rest->off += used;
+	rest->pos = ctx->pos;
+	/* All of it went out, the next call sends a new request. */
+	if (rest->off == rest->len)
+		fuse_readdir_done(ctx);
+	return 0;
+}
+
 static int fuse_readdir_uncached(struct file *file, struct dir_context *ctx)
 {
 	int plus;
-	ssize_t res;
+	ssize_t res, used;
 	struct inode *inode = file_inode(file);
 	struct fuse_mount *fm = get_fuse_mount(inode);
 	struct fuse_conn *fc = fm->fc;
 	struct fuse_io_args ia = {};
 	struct fuse_args_pages *ap = &ia.ap;
 	void *buf;
-	size_t bufsize = clamp((unsigned int) ctx->count, PAGE_SIZE, fc->max_pages << PAGE_SHIFT);
+	size_t bufsize;
 	u64 attr_version = 0, evict_ctr = 0;
 	bool locked;
-	struct page **pages = fuse_readdir_alloc_buf(ap, &bufsize);
+	struct page **pages;
+
+	if (ctx->done == fuse_readdir_done) {
+		struct fuse_readdir_rest *rest = ctx->private;
 
+		if (rest->pos == ctx->pos)
+			return fuse_emit_rest(file, ctx);
+		fuse_readdir_done(ctx);
+	}
+
+	/* Ask for all the caller reads in this call, not just this pass. */
+	bufsize = clamp((unsigned int) max(ctx->count, ctx->total), PAGE_SIZE,
+			fc->max_pages << PAGE_SHIFT);
+	pages = fuse_readdir_alloc_buf(ap, &bufsize);
 	if (!pages)
 		return -ENOMEM;
 
@@ -413,19 +513,28 @@ static int fuse_readdir_uncached(struct file *file, struct dir_context *ctx)
 	buf = vm_map_ram(pages, ap->num_folios, -1);
 	if (!buf) {
 		res = -ENOMEM;
-	} else {
-		if (plus)
-			res = parse_dirplusfile(buf, res, file, ctx, attr_version, evict_ctr);
-		else
-			res = parse_dirfile(buf, res, file, ctx);
+		goto out;
+	}
 
-		vm_unmap_ram(buf, ap->num_folios);
+	if (plus)
+		used = parse_dirplusfile(buf, res, file, ctx, attr_version,
+					 evict_ctr, true);
+	else
+		used = parse_dirfile(buf, res, file, ctx);
+	/* The caller comes back for what didn't fit, keep it until then. */
+	if (used >= 0 && used < res && ctx->total &&
+	    fuse_keep_rest(ctx, pages, ap, buf, used, res, plus)) {
+		res = 0;
+		goto kept;
 	}
+
+	vm_unmap_ram(buf, ap->num_folios);
+	res = min_t(ssize_t, used, 0);
 out:
 	kfree(ap->folios);
 	release_pages(pages, ap->num_folios);
 	kfree(pages);
-
+kept:
 	fuse_invalidate_atime(inode);
 
 	return res;
diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
index e587da97598a..85a794373576 100644
--- a/fs/overlayfs/readdir.c
+++ b/fs/overlayfs/readdir.c
@@ -822,6 +822,9 @@ static int ovl_iterate_real(struct file *file, struct dir_context *ctx)
 	struct ovl_readdir_translate rdt = {
 		.ctx.actor = ovl_fill_real,
 		.ctx.count = ctx->count,
+		.ctx.total = ctx->total,
+		.ctx.done = ctx->done,
+		.ctx.private = ctx->private,
 		.orig_ctx = ctx,
 		.xinobits = ovl_xino_bits(ofs),
 		.xinowarn = ovl_xino_warn(ofs),
@@ -860,6 +863,9 @@ static int ovl_iterate_real(struct file *file, struct dir_context *ctx)
 	err = iterate_dir(od->realfile, &rdt.ctx);
 	ctx->pos = rdt.ctx.pos;
 	ctx->eof = rdt.ctx.eof;
+	/* What the real directory kept for the next pass, the caller frees it. */
+	ctx->done = rdt.ctx.done;
+	ctx->private = rdt.ctx.private;
 
 	return err;
 }
diff --git a/fs/readdir.c b/fs/readdir.c
index c9a9a51c1043..fb87f17cacdd 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -96,28 +96,33 @@ loff_t dir_eof_pos(const struct file *file)
 }
 EXPORT_SYMBOL(dir_eof_pos);
 
-int iterate_dir(struct file *file, struct dir_context *ctx)
+/* Whether @file can be read, once for a whole call. */
+static int iterate_dir_permission(struct file *file)
 {
-	struct inode *inode = file_inode(file);
-	/* never an entry, never removed: nothing for the lock to keep still */
-	bool locked = !(file->f_op->fop_flags & FOP_IMMUTABLE);
-	int res = -ENOTDIR;
+	int res;
 
 	if (!file->f_op->iterate_shared)
-		goto out;
+		return -ENOTDIR;
 
 	res = security_file_permission(file, MAY_READ);
 	if (res)
-		goto out;
+		return res;
 
-	res = fsnotify_file_perm(file, MAY_READ);
-	if (res)
-		goto out;
+	return fsnotify_file_perm(file, MAY_READ);
+}
+
+/* One pass over the directory. */
+static int iterate_dir_pass(struct file *file, struct dir_context *ctx)
+{
+	struct inode *inode = file_inode(file);
+	/* never an entry, never removed: nothing for the lock to keep still */
+	bool locked = !(file->f_op->fop_flags & FOP_IMMUTABLE);
+	int res;
 
 	if (locked) {
 		res = down_read_killable(&inode->i_rwsem);
 		if (res)
-			goto out;
+			return res;
 	}
 
 	res = -ENOENT;
@@ -133,12 +138,29 @@ int iterate_dir(struct file *file, struct dir_context *ctx)
 				ctx->pos = eof;
 		}
 		file->f_pos = ctx->pos;
-		fsnotify_access(file);
-		file_accessed(file);
 	}
 	if (locked)
 		inode_unlock_shared(inode);
-out:
+	return res;
+}
+
+/* Once for a whole call, unless the directory went away. */
+static void iterate_dir_accessed(struct file *file)
+{
+	if (IS_DEADDIR(file_inode(file)))
+		return;
+	fsnotify_access(file);
+	file_accessed(file);
+}
+
+int iterate_dir(struct file *file, struct dir_context *ctx)
+{
+	int res = iterate_dir_permission(file);
+
+	if (res)
+		return res;
+	res = iterate_dir_pass(file, ctx);
+	iterate_dir_accessed(file);
 	return res;
 }
 EXPORT_SYMBOL(iterate_dir);
@@ -314,8 +336,8 @@ SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 
 #endif /* __ARCH_WANT_OLD_READDIR */
 
-/* What glibc reads at a time. The entry with the longest name has to fit. */
-#define GETDENTS_BUFSIZE	SZ_32K
+/* The entry with the longest name has to fit. */
+#define GETDENTS_BUFSIZE	SZ_8K
 static_assert(GETDENTS_BUFSIZE >=
 	      ALIGN(sizeof(struct linux_dirent64) + PATH_MAX, sizeof(u64)));
 
@@ -353,42 +375,64 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 	if (eof && fd_file(f)->f_pos == eof)
 		return IS_DEADDIR(file_inode(fd_file(f))) ? -ENOENT : 0;
 
+	/* Checked and reported once for the call, not for every pass. */
+	error = iterate_dir_permission(fd_file(f));
+	if (error)
+		return error;
+
 	left = min_t(unsigned int, count, INT_MAX);
-	size = min(left, GETDENTS_BUFSIZE);
+	/* Most directories fit into 4k. */
+	size = min(left, SZ_4K);
 	kbuf = kmalloc(size, GFP_KERNEL);
 	if (!kbuf)
 		return -ENOMEM;
 
-	for (;;) {
+	do {
+		/* A larger directory or entry, go on with 8k. */
+		if (buf.need && size < GETDENTS_BUFSIZE) {
+			size = GETDENTS_BUFSIZE;
+			kfree(kbuf);
+			kbuf = kmalloc(size, GFP_KERNEL);
+			if (!kbuf) {
+				error = -ENOMEM;
+				break;
+			}
+		}
+
 		buf.curr = kbuf;
 		buf.prev = kbuf;
 		buf.need = 0;
 		buf.error = 0;
 		buf.ctx.count = min(left, size);
+		buf.ctx.total = left;
 
-		error = iterate_dir(fd_file(f), &buf.ctx);
+		error = iterate_dir_pass(fd_file(f), &buf.ctx);
 		if (error >= 0)
 			error = buf.error;
 		len = buf.curr - kbuf;
-		if (!len)
-			break;
-
-		set_off(buf.prev, buf.ctx.pos);
-		/* These entries are gone, don't report the ones before. */
-		if (copy_to_user(dirent + copied, kbuf, len))
-			return -EFAULT;
-		copied += len;
-		left -= len;
+		if (len) {
+			set_off(buf.prev, buf.ctx.pos);
+			/* These entries are gone, don't report the ones before. */
+			if (copy_to_user(dirent + copied, kbuf, len)) {
+				copied = 0;
+				error = -EFAULT;
+				break;
+			}
+			copied += len;
+			left -= len;
+		}
+		/*
+		 * Go on if @kbuf was full and the caller has room for the entry.
+		 * A signal ends the call once it has something to return.
+		 */
+	} while (buf.need && buf.need <= left &&
+		 !(copied && signal_pending(current)));
 
-		/* Go on if @kbuf was full and the caller has room for the entry. */
-		if (!buf.need || buf.need > left)
-			break;
-		if (signal_pending(current))
-			break;
-	}
-	if (copied)
-		return copied;
-	return error;
+	iterate_dir_accessed(fd_file(f));
+	/* The filesystem may have kept something for the next pass. */
+	if (buf.ctx.done)
+		buf.ctx.done(&buf.ctx);
+	return copied ?: error;
 }
 
 /*
diff --git a/include/linux/fs.h b/include/linux/fs.h
index caca36578c2f..e6109b5b0248 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1861,10 +1861,18 @@ struct dir_context {
 	 * INT_MAX  unlimited
 	 */
 	int count;
+	/* room over all passes of this call, 0 if there is just one */
+	int total;
 	/* @actor doesn't sleep or fault, it can be called with locks held */
 	bool atomic;
 	/* set by ->iterate_shared() when there is nothing at or after @pos */
 	bool eof;
+	/*
+	 * Set by ->iterate_shared() to free what it kept in @private for the
+	 * next pass. A caller that sets @total calls it at the end.
+	 */
+	void (*done)(struct dir_context *ctx);
+	void *private;
 };
 
 /*

-- 
