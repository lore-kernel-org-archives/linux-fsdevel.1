Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911394;
	b=ir4gCpWaT1Yy6IzGHyBkaAxYr1vCS0C45emIKYfb0MsUBEafMCe3Em/tB+UutYf7W0KW
	 DH4EZ1XMFwergUh8kWv42Sjrfs3mC3YtjHLytV3DIveyiywL9rOpLicKQqz4HvVZKqiWA
	 azJt/IS744OtmjxUM1abkFtr0EZPOR5DTnjWhLXNYzgTJHTEfbUMJuuT45JmYH3r8t0hz
	 RyudtPBeLqOu5ADaA3mvssM2e4gmlW9sTs52AiTsrPpy1xxXPidDYqck/r2nx2+97ZZCZ
	 dRcsilGLKHuFVEQAwiUjznGKFfOFrUEqnlOoQNtqcw2wxgRYRVl8JowDlZi8VNIA5iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911394;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Wb0/KCQRzuEbgKBuYe6C/KOvJA0i47hwCcuHJw2+Q1U=;
	b=CtWNQicAaTm+S9zfUdiahf5BEFZ8Rx5TCC38yRMpsydVdNbKuYg0apKji8DSzlQZ2sHU
	 izE5S+NQ5KDNuZB2xb7CA3HiRGortvogJifOmWwwvovBkAValHzWEmkjURRfLYCTWswCZ
	 NEdfaqg+bM7SN49PqVpAXcEHskujcDPoQK7nWQX9okUqT0CeX6CLf+Nah553vKrCstdDM
	 LaprOMpQSL+DB2qOYPyijTwW9+KCgjyq0SMo+nVDgIQWNiSjA3kYPZ0aubPv0/10lnIKH
	 bjpQP5nH5lqPTJdELXWdVwXbml3pSDC7wmOGT2J/+wFAGzO19t4Wt2FnjpWlUzrv8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNA4gMsc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4146A606A32F
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNA4gMsc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8FB1F00A17;
	Thu, 10 Dec 2026 14:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911394;
	bh=Wb0/KCQRzuEbgKBuYe6C/KOvJA0i47hwCcuHJw2+Q1U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fNA4gMscA3p9rVT+GLWKFrwFSUWZeONgB2AUdleIEf7TTpqyjnc03EJq7tK0I7f2v
	 OfgYB7nWA/hQEBtRqpKKntPNZBSca8iHamrRCVOIiHz39eXoRowgVpTPqkwS2az6L7
	 WouDT+R0Ey6zU2O7OkKRDTFbgWzPcxtfEwIp1TfferCHCEp36NTT+ZfCV8mAqvUaBF
	 l4JEnsWDCohwMhZXqVikbFAkSWGpWbJfUQ/2hpUfPYstWBy5ONZ0BFKP4TUhaPjzen
	 1w/5tHzmSloc2hPkzDP3s8NnvaFXRKf58vcyEj+vtrlh77zr3Qnz5sX1krSbT0Gnjk
	 YJcqN4/aLaMgA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:27 +0100
Subject: [PATCH 13/32] readdir: don't check for signals in the actors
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-13-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6783; i=brauner@kernel.org;
 h=from:subject:message-id; bh=KJSDyoAbxIZJ1B6yVoGxtWgS2MHhazV0jAcFgiajXTw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDkmyolD98JbTVdTSzmCtT4tf8jbYwmYZbJT
 jq+Y3aiLT+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw5AAKCRCOsFbVPuyx
 LTM0D/9WdNITbR4FN0Db0Ko5pSyTeAczzRwE5Teku5EhPdAut+c4c3aqYqcqO7M8okTDUAl1ogL
 5PmKdNRsuDw6Q/bkow6zscjAmdBuUVjifYKLDz0P5uqAY8084aqWAIRQYxup3sRmAOqvmWWcP9H
 V2UycFQK0/lRi5iOEKCmAsDSf04aUxYyoGbn1E4fXVVOXmNMP7bVgqZvQKYqxHZOtxs5oA9sYUM
 jOb6Xd+MM7f0jHnQ+fNis2SRjFtxQITG40hrBjLhBheY7uhNbKvO6PkCOZ6YcaIDvAZlcnqA6F8
 FBPhtGOlFjLirY5QkLL+AaXGtEDfvx+uaPdilhv2u7fS7BTX7/1xxc4T/DQpibJQ5z9qeXzvUKb
 gsyeaAjVYP6eD2jjCwnk2ppRqkKe070DvpTbCAGtg/5o43cMNzI/4p5arK1/e4SorOBRnGTm/St
 iGYH0G8PpWKGpjjsh00JI1yze6H+ovXtr1VJLoozEQFBY9G3uRmYHqfZU/m15NtGT1uTcoDSgqG
 sh0feTBjjbv8bUv5XjNT/eQSnpXjTCkZ8p4BfCgfpX2CPO5y8VQd8TYo3C8PXDtOjrI1KSHH8RZ
 E2cqA77CjQaTLsQaZr2gL9IsZ50LIyo9z5leH9DM0Y5yS10ug259H+K5mlHPVdit3dUkvUs5IiA
 pCazEVR28UojX7A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Commit 1f60fbe72749 ("ext4: allow readdir()'s of large empty
directories to be interrupted") made the getdents actors stop once a
signal is pending and an entry has been returned so that a long listing
can be interrupted.

FUSE is fscked by that. Once its server has replied the entries only
need to be copied, so commit c31f91c6af96 ("fuse: don't allow signals
to interrupt getdents copying") added FILLDIR_FLAG_NOINTR to opt out
through the high bits of d_type.

overlayfs then found those bits in the d_type it compares and commit
c644bce62b9c ("readdir: require opt-in for d_type flags") added
dt_flags_mask so that only an actor that asks for flags gets them. That
in turn broke afs, see commit 2f79d1b93c62 ("afs: Fix bulk lookup
malfunction due to change in dir_emit() API").

This is a mess.

cThe actors don't block anymore now. They fill a kernel buffer of 32k
and do_getdents() checks for signals before it goes around for the next
one. So drop the check and with it FILLDIR_FLAG_NOINTR and
dt_flags_mask.

dir_emit() masks d_type with S_DT_MASK for everyone, which is what every
actor got that didn't opt in. afs_readdir() only ever passes DT_UNKNOWN
and has no use for the mask it sets.

Note that a call with a signal pending used to return after the first
entry. It returns what fits into the buffer now. Which is fine.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/afs/dir.c       |  1 -
 fs/fuse/readdir.c  |  4 ++--
 fs/readdir.c       | 22 ----------------------
 include/linux/fs.h |  9 +--------
 4 files changed, 3 insertions(+), 33 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index 75f8f70cfeff..17dda4d9fe11 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -554,7 +554,6 @@ static int afs_readdir(struct file *file, struct dir_context *ctx)
 {
 	afs_dataversion_t dir_version;
 
-	ctx->dt_flags_mask = UINT_MAX;
 	return afs_dir_iterate(file_inode(file), ctx, file, &dir_version);
 }
 
diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index c1e2a8fd834e..9761680eaaad 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -124,7 +124,7 @@ static bool fuse_emit(struct file *file, struct dir_context *ctx,
 		fuse_add_dirent_to_cache(file, dirent, ctx->pos);
 
 	return dir_emit(ctx, dirent->name, dirent->namelen, dirent->ino,
-			dirent->type | FILLDIR_FLAG_NOINTR);
+			dirent->type);
 }
 
 static int parse_dirfile(char *buf, size_t nbytes, struct file *file,
@@ -474,7 +474,7 @@ static enum fuse_parse_result fuse_parse_cache(struct fuse_file *ff,
 		if (ff->readdir.pos == ctx->pos) {
 			res = FOUND_SOME;
 			if (!dir_emit(ctx, dirent->name, dirent->namelen,
-				      dirent->ino, dirent->type | FILLDIR_FLAG_NOINTR))
+				      dirent->ino, dirent->type))
 				return FOUND_ALL;
 			ctx->pos = dirent->off;
 		}
diff --git a/fs/readdir.c b/fs/readdir.c
index 70fc375b0269..620b941909dc 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -310,7 +310,6 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 	void *kbuf __free(kfree) = NULL;
 	struct getdents_buf buf = {
 		.ctx.actor = actor,
-		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
 	};
 	int len, left, size, copied = 0, error;
 
@@ -373,10 +372,6 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 	struct getdents_buf *buf = container_of(ctx, struct getdents_buf, ctx);
 	unsigned long d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(long));
-	unsigned int flags = d_type;
-
-	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
-	d_type &= S_DT_MASK;
 
 	buf->error = verify_dirent_namelen(namlen);
 	if (unlikely(buf->error))
@@ -395,9 +390,6 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 	dirent = buf->curr;
 	prev = buf->prev;
 
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev != dirent && signal_pending(current))
-		return false;
-
 	/* This might be 'dirent->d_off', but if so it will get overwritten */
 	prev->d_off = offset;
 
@@ -443,10 +435,6 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	struct linux_dirent64 *dirent, *prev;
 	struct getdents_buf *buf = container_of(ctx, struct getdents_buf, ctx);
 	int reclen = ALIGN(dirent_size(dirent, namlen + 1), sizeof(u64));
-	unsigned int flags = d_type;
-
-	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
-	d_type &= S_DT_MASK;
 
 	buf->error = verify_dirent_namelen(namlen);
 	if (unlikely(buf->error))
@@ -460,9 +448,6 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	dirent = buf->curr;
 	prev = buf->prev;
 
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev != dirent && signal_pending(current))
-		return false;
-
 	/* This might be 'dirent->d_off', but if so it will get overwritten */
 	prev->d_off = offset;
 
@@ -596,10 +581,6 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
 	struct getdents_buf *buf = container_of(ctx, struct getdents_buf, ctx);
 	compat_ulong_t d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(compat_long_t));
-	unsigned int flags = d_type;
-
-	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
-	d_type &= S_DT_MASK;
 
 	buf->error = verify_dirent_namelen(namlen);
 	if (unlikely(buf->error))
@@ -618,9 +599,6 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
 	dirent = buf->curr;
 	prev = buf->prev;
 
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev != dirent && signal_pending(current))
-		return false;
-
 	/* This might be 'dirent->d_off', but if so it will get overwritten */
 	prev->d_off = offset;
 
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..cf49d2e8e050 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1864,13 +1864,8 @@ struct dir_context {
 	 * INT_MAX  unlimited
 	 */
 	int count;
-	/* @actor supports these flags in d_type high bits */
-	unsigned int dt_flags_mask;
 };
 
-/* If OR-ed with d_type, pending signals are not checked */
-#define FILLDIR_FLAG_NOINTR	0x1000
-
 /*
  * These flags let !MMU mmap() govern direct device mapping vs immediate
  * copying more easily for MAP_PRIVATE, especially for ROM filesystems.
@@ -3616,9 +3611,7 @@ static inline bool dir_emit(struct dir_context *ctx,
 			    const char *name, int namelen,
 			    u64 ino, unsigned type)
 {
-	unsigned int dt_mask = S_DT_MASK | ctx->dt_flags_mask;
-
-	return ctx->actor(ctx, name, namelen, ctx->pos, ino, type & dt_mask);
+	return ctx->actor(ctx, name, namelen, ctx->pos, ino, type & S_DT_MASK);
 }
 static inline bool dir_emit_dot(struct file *file, struct dir_context *ctx)
 {

-- 
2.53.0

