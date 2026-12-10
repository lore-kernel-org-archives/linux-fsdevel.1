Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911410;
	b=qEdwaPiBl6zo287GW9fqbyf7yqbRrZxF+D4EjYWJK5bQqbmEanh+gJ1pRhp72vkcR6Ay
	 lqypwBtI0WY/nYyYKfOg9vDepdfbwPyGP5sp5yuESLDrRDSvsKHEbtxvZx7lnnYYMy0sc
	 qTWoKfCh4PA5gfsuHqTYrVv8GlaWrpjCjRWSRLhfGq8E+yBmUnng7csGM2LiuPoLCfeEV
	 ESb00iQqumkIVMIcCRO+OU9JHoszas1su6xcWjjMaI4vKk+1sRkFeLM1LT0c91eMGVIuT
	 vYZ4vE/hKmlgmhU88e2ssgL28ONGNzkQ7RWo4pjr4LKYD7brmtwc/hjXJbP5RynnnTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911410;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2obTHtsC++0jAk8SJjcrf7Z3mmdrcQpmzUcOwJYlHRE=;
	b=QRZkXdHfz6qnmTtEmCtBzGCOZjrEGZgyGWV1ZcD7dn9e7zjn/xjYS3sZVIchRxqxYGNX
	 Oo3HhUzXTZpZcMW3MW9ea4SXbKIdfxs9lcpMEcwafmAW/KdOLsBmuEXuiopx2c/sYJvAl
	 CasFXNtYakMvAyecgSYopr/XdIU+VP+6DfGK9B89Q+WIXA/LS6Agkxy1W3MGRe3TNTU4W
	 mjJ89AHIkV0HOV2+pP7jxkRZsC2cH495iim+pRXHmo5KsnzKjlg1ZAXSD35+FcHKxsLj0
	 Vlg5tNXfmx4ga0ZIl3D9LbBHdjCeyFvzI6clVOlN+g21MuYp7ivhz/ew02C3Psg9mNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeHtlAFS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6780D606A32E
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeHtlAFS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8211F0092B;
	Thu, 10 Dec 2026 14:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911410;
	bh=2obTHtsC++0jAk8SJjcrf7Z3mmdrcQpmzUcOwJYlHRE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LeHtlAFS1OgqqlzmJQpV2YmCOxyg3LE4wIwbfGlZqNw/LStJLScPs3bLujo2+pnAp
	 yVSZ6whuwH2K7bcOIhvcEzEEPxyY+YVNEuHdSopQWbR2PLsRXbkrqRJHEy1O7htHPG
	 I9OubmzzJmjCqMw2cJi9uwqpKwhnZhTXUl544n5HNYA/YVb/l2liVFZA+AjCtTnHFK
	 YZda30zJKpOIxjdUzqnNDGjAeeE2qYRIoXWRjMCgxbCFp24ojwRUrl4WDKedfubVqR
	 hVGTaNjaY4qPPx5IyRhGtIIyfUcB2jeWBVXXTyubQJEmdBpRMJX5eutB1D0ltJznyZ
	 iBULGqTDpnQpA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:36 +0100
Subject: [PATCH 22/32] readdir: move a directory that was read to its end
 to a fixed position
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-22-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6179; i=brauner@kernel.org;
 h=from:subject:message-id; bh=4RQm6UslER30qVNpZEOyRZf/26lm5T115eCIaBG+nEc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDzgwwhCIW3M3b3EcLxmELMth3VA/UjlNloB
 TK8g9kJLjSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw8wAKCRCOsFbVPuyx
 LdHgEAC4HjHB8iAB0zD+V6gkcBXXHEJ6CBYenvHKBUVOVOdJ7RD9J6QD52ZNrI0pgadiN0PmjBH
 BmarGztcVol/n9rYvkZGwT+9smYdkZcTSq8XllzYEkJzWWYd0tn/dqUUUz+/MdrHVK1IpW7TRPs
 aFWQhYegzRmIaCCqGlox/ymqupwC94tU8zcP/F20nls0BM0CXef1F+k1Nn3+TsOv0cRXIxEzsyh
 X6RmVu9+iHTsOSps/0L8YMRMuDOzqISbNrIVghLXB1GzA46ojhIqu0A0gJcsxCwDHOBpQuruJhR
 eyuqMmew3fOR2ohEo2budRxgCeCjNXj5qNAswOQBx6K72vNCxk3Mm89SvY3ElQdf0OJLE80dISN
 vKdqjp6A1rUXnyPMmnqNEjztGrUGi1PtoVXKMCE2suMmPg7jDD2jRkY8QgSGH/RcSotXu6kkStD
 2n1WVgFcYYddztwXzaY5/ZIZKPI/vGOUzyVAqDQ2Fkx9MrwK7CcUt+ARI8wqR/6gS5EcrfXoQJy
 4o4D2+1v9uc0lb/RzOjFr/j3Qo565/3kSu5j0lfGhYkd9jsnz5VsCE/DgQKCYOhMuWjMTYm7h63
 NYSZeVeEyVXGjt9j5gzQUAaIJJNOPz4MRqjLtDEBbT9cRL6AayPwfFIgldWntvIRZKC+abBS4x/
 GfpzQnw8S4JX5JQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Every listing ends with a getdents call that returns 0. That call
allocates the buffer, takes i_rwsem and asks the filesystem which has
nothing left.

ext4 puts a directory that was read to its end at LLONG_MAX, or at
INT_MAX for a 32-bit caller, and btrfs uses the same two values. Linus
suggested to move that into the VFS (cf. [1]).

So let a filesystem set ctx->eof when there is nothing at or after
ctx->pos. iterate_dir() then moves the position to dir_eof_pos().
getdents finds the directory there and returns 0 without allocating
anything or calling into the filesystem. There's nothing to clear, a
seek moves the position.

The position is moved in iterate_dir(), so every caller gets it and not
only getdents. This works for overlayfs: it lists a directory of one layer
through the real directory and copies the real file's position into its
own. So both have to be parked at the same place. nfsd now hands out
dir_eof_pos() as the cookie after the last entry and ksmbd reports it as
the position at the end of a listing. Both are opaque to clients.

A filesystem opts in via:

- FOP_DIR_EOF: none of its positions is INT_MAX. Most directories never
  get anywhere near it and tmpfs and kernfs end there already.

- FOP_DIR_EOF64: its positions use 63 bits for a caller that can take
  them.

A caller that has to fit the position into a 32-bit d_off and off_t is
only ever parked at INT_MAX. FMODE_32BITHASH and FMODE_64BITHASH decide
instead of the caller, as they do for ext4's hashes. FUSE, NFS and ceph
positions are whatever the server hands out, so this can't be done for
everyone.

The ->llseek() of a directory that opts in has to accept the value so
that a seekdir() to what telldir() said at the end works. The position
is never moved back. A directory that ends past the value keeps its own
end.

Note that userspace gets dir_eof_pos() as the d_off of the last entry
and from telldir() at the end of a directory that opts in. Entries
added after the end show up only once the position is moved. That's
effectively what happens today in most cases.

ctx->eof is from Linus' test patch (cf. [2]).

[1]: https://lore.kernel.org/CAHk-=wi3eCbtj=PxL2TMLxVunhx-XiRbd2i3ZLyZ5DPCwWev4w@mail.gmail.com
[2]: https://lore.kernel.org/gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org

Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c       | 35 +++++++++++++++++++++++++++++++++++
 include/linux/fs.h |  7 +++++++
 2 files changed, 42 insertions(+)

diff --git a/fs/readdir.c b/fs/readdir.c
index ae08e9f71d27..c9a9a51c1043 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -75,6 +75,27 @@ int wrap_directory_iterator(struct file *file,
 }
 EXPORT_SYMBOL(wrap_directory_iterator);
 
+/*
+ * Where a directory that was read to its end is parked, 0 if it isn't.
+ *
+ * Most directories never get anywhere near INT_MAX and are parked there with
+ * FOP_DIR_EOF. ext4 and btrfs positions use 63 bits for a caller that can take
+ * them, such a caller is parked at LLONG_MAX with FOP_DIR_EOF64. A caller that
+ * has to fit the position into 32 bits can't, see dir_pos_is_32bit(). The
+ * directory's ->llseek() has to accept the position.
+ */
+loff_t dir_eof_pos(const struct file *file)
+{
+	fop_flags_t flags = file->f_op->fop_flags;
+
+	if ((flags & FOP_DIR_EOF64) && !dir_pos_is_32bit(file))
+		return LLONG_MAX;
+	if (flags & FOP_DIR_EOF)
+		return INT_MAX;
+	return 0;
+}
+EXPORT_SYMBOL(dir_eof_pos);
+
 int iterate_dir(struct file *file, struct dir_context *ctx)
 {
 	struct inode *inode = file_inode(file);
@@ -102,7 +123,15 @@ int iterate_dir(struct file *file, struct dir_context *ctx)
 	res = -ENOENT;
 	if (!IS_DEADDIR(inode)) {
 		ctx->pos = file->f_pos;
+		ctx->eof = false;
 		res = file->f_op->iterate_shared(file, ctx);
+		if (res >= 0 && ctx->eof) {
+			loff_t eof = dir_eof_pos(file);
+
+			/* Never back, a directory can end past it. */
+			if (eof && ctx->pos <= eof)
+				ctx->pos = eof;
+		}
 		file->f_pos = ctx->pos;
 		fsnotify_access(file);
 		file_accessed(file);
@@ -314,10 +343,16 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 		.ctx.atomic = true,
 	};
 	int len, left, size, copied = 0, error;
+	loff_t eof;
 
 	if (fd_empty(f))
 		return -EBADF;
 
+	/* Read to its end and nobody has moved it since. */
+	eof = dir_eof_pos(fd_file(f));
+	if (eof && fd_file(f)->f_pos == eof)
+		return IS_DEADDIR(file_inode(fd_file(f))) ? -ENOENT : 0;
+
 	left = min_t(unsigned int, count, INT_MAX);
 	size = min(left, GETDENTS_BUFSIZE);
 	kbuf = kmalloc(size, GFP_KERNEL);
diff --git a/include/linux/fs.h b/include/linux/fs.h
index bcf86cc0709b..24c00ef17e4c 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1866,6 +1866,8 @@ struct dir_context {
 	int count;
 	/* @actor doesn't sleep or fault, it can be called with locks held */
 	bool atomic;
+	/* set by ->iterate_shared() when there is nothing at or after @pos */
+	bool eof;
 };
 
 /*
@@ -1984,6 +1986,10 @@ struct file_operations {
 #define FOP_DONTCACHE		((__force fop_flags_t)(1 << 7))
 /* Never changes and is never removed, readdir of a directory takes no lock */
 #define FOP_IMMUTABLE		((__force fop_flags_t)(1 << 8))
+/* Directory: parked at INT_MAX once read to its end, see dir_eof_pos() */
+#define FOP_DIR_EOF		((__force fop_flags_t)(1 << 9))
+/* Directory: parked at LLONG_MAX for callers that take 63-bit positions */
+#define FOP_DIR_EOF64		((__force fop_flags_t)(1 << 10))
 
 /* Wrap a directory iterator that needs exclusive inode access */
 int wrap_directory_iterator(struct file *, struct dir_context *,
@@ -3238,6 +3244,7 @@ const char *simple_get_link(struct dentry *, struct inode *,
 extern const struct inode_operations simple_symlink_inode_operations;
 
 extern int iterate_dir(struct file *, struct dir_context *);
+loff_t dir_eof_pos(const struct file *file);
 
 int vfs_fstatat(int dfd, const char __user *filename, struct kstat *stat,
 		int flags);

-- 
2.53.0

