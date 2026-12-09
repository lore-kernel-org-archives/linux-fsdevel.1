Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829069;
	b=mibAhC6mjU8/KVu3GMOm2j1fJoHu2EJMadOlCQhIR71LensovpIEAI2pOhenoCg659c7
	 OtWrf1cQe6vdU0mGdkm/RHL/Rp6ojqvcKtlmfFpv/ukW308GU0AD7chppCoT2JUG3Rk4n
	 ih6l427YOjqpSEhefCQjQRlB//I/Ni1nyjxIAH9R2uMbME7d3Uw1zkQmmKoammFXQba2J
	 geJF29Whf9/Yyl0F292yghjZoK6kI7ayygHqGLlptGJWFtZkpjUxd2No2vu0E+QkBHWGE
	 3itXvUKrqFOYYWDPhLV7q640zJ8j82Wh2RefXMcdKStFQ0o9pRngEMRtWEhv6MdrA1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829069;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9tjc49gzpjnRJ7DWvif07VJyWUsy/sa5AdX3+IwFGao=;
	b=PUAyMw9AbXEKL5qjUHq7+/+Fph41TVbhkfjnJmILHzPeDVgeohRBN7XEBuiiMEYVZe7/
	 9chEG/L4N0PXmT1sVcP2SJA42KjHzDCc7ebW2QLWqxsUANg161DhmZeGnDRjmHWaFCrD9
	 ZM3Sqv/Myw0opCBO3l9NxmB5N+wzxnNwNfUE8E/x0mb/M5FQjrrP/N5uYkJeIMmB+l/DA
	 Igmr7riai6j2Nq/cLqE5gPRdnK+5/NWtxyNsVfK3xdgyRPa3IVUC0ZLBy+xKNqv/BRWXl
	 cshlIlBwRNTTopkoQ0+ADb25bFAWIM0m1IR8xAL2ETsFripeenkZuO+aORY1bc7PdVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nLGN8Q3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3C2606A334
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 15:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLGN8Q3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FD31F0092B;
	Wed,  9 Dec 2026 15:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829069;
	bh=9tjc49gzpjnRJ7DWvif07VJyWUsy/sa5AdX3+IwFGao=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nLGN8Q3/EdJj42IFAg2N29hR8s40ye18JLgP5UOq6TwCjBQfEv2riejPQl/d88UGr
	 CEJ0ud4sMVYtBfFziq196gbThi2lCl2J3yQOV+vZYKKXIuNnbfBkZxoIEbAyqaqS9I
	 qtQag5Q17CgUk2q8jk9JCEH0qg9LXv9pIaMG86VvKy7ioFNASwptZO0eXccszoqAJB
	 kA2FyCrRJxAkTRQqB8zTxiCpkETTeUbqmvrFXR3gO9fll5L9AZcLb2HRWwlAfyCMmP
	 RSud1QmZh8RFTeNTm+o+qGZ3KOv2KIp7WKnacsqHUxHL4QMa/bwan14dOdM91R4CX7
	 2ic+DjsS+iDpQ==
Date: Wed, 9 Dec 2026 16:11:04 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
Message-ID: <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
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
In-Reply-To: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>

On Tue, Dec 08, 2026 at 06:39:51PM -0800, Linus Torvalds wrote:
> From: Linus Torvalds <torvalds@linux-foundation.org>
> Date: Tue, 8 Dec 2026 15:46:59 -0800
> Subject: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
> 
> This is an attempt at both avoiding nested locking issues due to page
> faults during the getdents loop, and actually improving performance.
> 
> While the extra copy in double-buffering data typically leads to worse
> performance, in the case of getdents the typical case is to copy small
> entries to user space, and the overhead of CLAC/STAC at least on some
> machines is quite noticeable (well, it is on my old Zen2 based
> Threadripper, at least).
> 
> So staging things in a kernel buffer and then copying one whole buffer
> at a time ends up actually improving performance at least on this
> machine.  And at the same time it avoids the issue of the filesystem
> holding locks over the user copy.  Win win.
> 
> Important note: going through a kernel buffer changes more than just
> "there's an extra copy".  In particular, it means that the padding both
> inside the 'struct linux_dirent64' and between dirent entries now
> _matters_.
> 
> In particular, when writing the dirent directly to user space, we could
> just skip the padding entirely, since it was just whatever contents the
> user space already had.  Same went for the inter-record padding.  That
> is no longer true when we write to a kernel buffer and then copy the
> whole buffer in one fell swoop into user space.  Now we need to clear
> that padding while writing the entries, in order to not have to clear
> the whole buffer before-hand.
> 
> That then causes this code to have a couple of unusual patterns. That
> 
> 	// Use a structure initializer to clear and padding
> 	// inside 'struct linux_dirent64'
> 	*dirent = (struct linux_dirent64) {
> 		.d_ino = ino,
> 		.d_reclen = reclen,
> 		.d_type = d_type,
> 	};
> 
> looks like admittedly odd code, but it's intentional: using an
> initializer, together with our use of "-fzero-init-padding-bits=all" is
> what makes something like that write not just the three dirent fields in
> question, but also any padding between them.
> 
> [ Side note: I don't think that kind of padding actually happen to be a
>   case for any of our directory entry types, but I was too lazy to
>   check, and so preferred that "defensive programming" kind of strange
>   syntax so that we can use the same pattern for all the cases ]
> 
> The kernel buffer is arbitrarily limited to one page.  That said, it may
> be arbitrary, but I looked not only at a real load ("git status" on the
> kernel tree) where one page covered 98% of all cases, but I also ran
> some benchmarks with large directories against the default 32kB buffer
> that glibc uses.
> 
> And using a 4k kernel buffer still outperformed the old "copy to a
> larger 32kB user space buffer" code.
> 
> Whether that was due to the CLAC/STAC overhead or just because a smaller
> buffer just stays in cache better, or a combination of the two (or some
> other issue entirely) I didn't bother to try to figure out - I was just
> happy to see improved performance with simpler code.
> 
> [ The buffer size may not be noticeable - and we could also loop over a
>   smaller buffer in kernel space - but a *real* performance improvement
>   would probably be to teach user space to not do the extra final
>   getdents call at EOF just to see a 0 return value for "no more
>   entries".
> 
>   That's a completely separate and independent issue with the getdents
>   interface, though ]
> 
> Note that this _only_ does the standard getdents64() system call.  The
> old interfaces - getdents and old_readdir, and their compat
> counterparts, along with the alpha-specific osf_getdirentries() and the
> special VFAT filesystem ioctls - still copy the filesystem directory
> iterator data to user space directly.
> 
> Converting them is a separate automated "rinse and repeat" phase.
> 
> It's worth noting that there are other users of the directory iterators,
> and while they don't write to user space memory, they can do things like
> allocate memory, take their own locks or wait for user space action:
> overlayfs and ecryptfs both do allocations, and ecryptfs can do things
> like request_key().
> 
> But getting rid of user space accesses would be at least one big step,
> and this is the first part of that.
> 
> Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
> ---
> 
> I already sent this patch for comments to Christian earlier, but then
> I wrote a whole commit message for it, so I might as well do this more
> widely and properly.
> 
> The impetus was to avoid the nasty lock issues with taking a page fault
> while iterating a directory, but a secondary hope was that it would
> actually improve performance too. It does for me, even if that is
> probably more about a particular microarchitecture than anything more
> fundamental.
> 
> It changes EFAULT cases and now writes zeroes into padding, but other
> than that it should not have any behavioural changes.
> 
> If this looks good to me, I do have a whole series to change all the
> other cases too, but they are literally just more of the same, being
> a tool-run duplication of this.
> 
> And yes, I know this has variable declarations in the middle of 
> code. I don't love it, but the alternative looked worse.

So as promised I sat down and looked at this. I think we should do this.
And I think it is doable.

I ended up implementing a good chunk of this myself _not_ to take over
the patch series but to figure out how this performs across various
filesystems and workloads. And yes, generally we are way faster with the
buffer. The one case we regress is an empty directory that is slowed
down. I came up with a way to avoid this which is - interesting - so
please keep the insults minimal. :D

I'm appending the whole thing here so you can just take what you want
from this. I didn't bother with vfat and ocfs2 conversion since you said
you had those and they are irrelevant for performance measurements. Let
me know what you think:

-- >8 --
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH] readdir: copy directory entries from a kernel buffer

getdents64(), getdents() and old readdir() write every entry to
userspace with the directory's i_rwsem held. If the caller's buffer
needs a page fault the lock is held for as long as that takes. Make the
buffer a mapping of a file on your own FUSE mount and that's forever. A
mkdir() in that directory then waits for the lock and behind it every
lookup and every other readdir. /tmp works fine for that.

This is Linus' idea: collect the entries in a kernel buffer and copy
them out once iterate_dir() has dropped the lock. No actor in
fs/readdir.c touches userspace anymore.

The buffer is 32k because that's what glibc reads with. So a readdir()
is still one call into the filesystem and FUSE sends the requests it
sends today. I didn't want an allocation per call so every CPU keeps a
spare buffer like fork does for thread stacks. Names are checked and
copied inline.

A page that the call is truncated to costs more than tmpfs shows. With
glibc's 32k buffer a listing then takes eight calls where it took one
and whatever a filesystem does per call it does eight times. With the
patch as posted tmpfs and ext4 are where they were on the machine
below. But xfs takes 22% longer, btrfs 60%, and FUSE sends 1564 READDIR
requests for 200000 entries where it sent 197 and takes 50% longer. An
empty directory is 6% slower for the allocation and 22% with
init_on_alloc.

The actors don't block anymore. So the signal check in them goes and
with it FILLDIR_FLAG_NOINTR and dt_flags_mask. And a filesystem that
works around a dir_emit() that sleeps doesn't have to for these actors.
A flag in struct dir_context says so and btrfs, kernfs and procfs use
it.

Listing a directory with getdents64() and a 32k buffer:

                                    mainline    series
  tmpfs     1M entries              114.4 ms      -19%
  ext4      200k entries             49.6 ms      -10%
  xfs       200k entries             20.1 ms      -24%
  btrfs     200k entries             31.9 ms      -26%
  FUSE      200k entries             23.8 ms      -19%
  sysfs     /sys/module              28.0 us      -51%
  cgroup2   600 child cgroups        98.3 us      -55%
  procfs    /proc/net                 6.5 us      -36%
  tmpfs     100 entries               9.8 us      -23%
  tmpfs     16 entries                3.3 us      -10%
  tmpfs     empty                     2.0 us        0%

That's a KVM guest on a Zen 4c with the default mitigations. With
init_on_alloc and hardened usercopy an empty directory takes 8% longer
and one with four entries 4%. From 16 entries on it's faster there as
well.

If the copy to userspace fails the caller gets EFAULT and has lost the
entries that were read for it. I don't think we care.

osf_getdirentries() on alpha and the two FAT readdir ioctls have actors
of their own that still write to userspace under the lock. I've left
them alone and they don't get the flag.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
The twelve patches follow one after the other, each with its own
message. Applied from this mail they end up as one commit.

 fs/afs/dir.c                                  |   1 -
 fs/btrfs/inode.c                              |  16 +
 fs/fuse/readdir.c                             |   4 +-
 fs/kernfs/dir.c                               |  65 ++-
 fs/proc/generic.c                             |  11 +
 fs/readdir.c                                  | 516 ++++++++++--------
 include/linux/fs.h                            |  11 +-
 .../testing/selftests/filesystems/.gitignore  |   1 +
 tools/testing/selftests/filesystems/Makefile  |   5 +-
 .../filesystems/readdir_fault_test.c          |  80 +++
 .../selftests/filesystems/readdir_hold.h      |   8 +-
 11 files changed, 474 insertions(+), 244 deletions(-)

Subject: [PATCH 01/12] readdir: copy getdents64() entries from a kernel buffer

iterate_dir() holds the directory's i_rwsem across ->iterate_shared()
and filldir64() writes each entry straight to userspace. If the
caller's buffer needs a page fault the fault is handled with the lock
held. And it can take as long as whoever backs that memory wants it to.
Map a file from a FUSE mount of your own, let the server sit on the
read and the copy never returns:

    getdents64()
    -> iterate_dir()                    // i_rwsem held shared
       -> ->iterate_shared()
          -> filldir64()
             -> page fault
                -> FUSE_READ that is never answered

A mkdir() in that directory now waits for the lock. Once a writer is
queued every lookup that misses the dcache and every other readdir wait
behind it as well. Any directory the caller may read will do and with
/tmp one unprivileged user stalls most of the system. Whatever the
filesystem holds across dir_emit() is held just as long.

Commit e08f57a7dcb8 ("readdir: take no inode lock on an immutable
directory") took care of the one directory where this hurt the most.

So collect the entries in a kernel buffer and copy them to userspace
once iterate_dir() has dropped the lock. The actor writes every byte of
an entry including the padding so nothing of the buffer's earlier life
gets out.

The buffer is 32k because that is what glibc reads at a time. So a
readdir() from userspace is still one call into the filesystem and
FUSE, which sizes its request from the room the caller has, sends the
requests it sends today. If the caller's buffer is larger we go around
again for as long as the kernel buffer was what stopped the filesystem.
Without a directory cache FUSE returns after a single request, so its
callers get at most 32k per call.

The buffer is allocated for each call for now. Small directories feel
that and a follow-up patch takes care of it.

Names are short. Check them for a '/' and copy them inline, a call to
memchr() and one to memcpy() per entry cost more than the work they do.

Note that if the copy to userspace fails the caller gets EFAULT and
the entries that were read for it are gone. The filesystem used to stop
at the entry that couldn't be written. And a count above INT_MAX works
now. It used to end up as a negative size that no entry fits into.

Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 207 +++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 150 insertions(+), 57 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index f2288841337a..6fc9466f3d2d 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -20,7 +20,12 @@
 #include <linux/syscalls.h>
 #include <linux/unistd.h>
 #include <linux/compat.h>
+#include <linux/slab.h>
 #include <linux/uaccess.h>
+#include <linux/sizes.h>
+#include <linux/unaligned.h>
+
+#include <asm/word-at-a-time.h>
 
 #define dirent_size(dirent, len) offsetof(typeof(*(dirent)), d_name[len])
 
@@ -123,6 +128,53 @@ int iterate_dir(struct file *file, struct dir_context *ctx)
 }
 EXPORT_SYMBOL(iterate_dir);
 
+/*
+ * Names are short and there is one per entry. Checking and copying them
+ * inline is cheaper than the calls to memchr() and memcpy() would be.
+ */
+static __always_inline bool name_has_slash(const char *name, unsigned int len)
+{
+	const struct word_at_a_time constants = WORD_AT_A_TIME_CONSTANTS;
+	unsigned long bits;
+
+	while (len >= sizeof(unsigned long)) {
+		unsigned long word = get_unaligned((const unsigned long *)name);
+
+		if (has_zero(word ^ REPEAT_BYTE('/'), &bits, &constants))
+			return true;
+		name += sizeof(unsigned long);
+		len -= sizeof(unsigned long);
+	}
+	while (len--) {
+		if (*name++ == '/')
+			return true;
+	}
+	return false;
+}
+
+static __always_inline void copy_dirent_name(char *dst, const char *src,
+					     unsigned int len)
+{
+	while (len >= sizeof(u64)) {
+		put_unaligned(get_unaligned((const u64 *)src), (u64 *)dst);
+		dst += sizeof(u64);
+		src += sizeof(u64);
+		len -= sizeof(u64);
+	}
+	if (len & sizeof(u32)) {
+		put_unaligned(get_unaligned((const u32 *)src), (u32 *)dst);
+		dst += sizeof(u32);
+		src += sizeof(u32);
+	}
+	if (len & sizeof(u16)) {
+		put_unaligned(get_unaligned((const u16 *)src), (u16 *)dst);
+		dst += sizeof(u16);
+		src += sizeof(u16);
+	}
+	if (len & sizeof(u8))
+		*dst = *src;
+}
+
 /*
  * POSIX says that a dirent name cannot contain NULL or a '/'.
  *
@@ -152,11 +204,11 @@ EXPORT_SYMBOL(iterate_dir);
  * kernel limit on a possible path component, not NAME_MAX,
  * which is the technical standard limit.
  */
-static int verify_dirent_name(const char *name, int len)
+static __always_inline int verify_dirent_name(const char *name, int len)
 {
 	if (len <= 0 || len >= PATH_MAX)
 		return -EIO;
-	if (memchr(name, '/', len))
+	if (name_has_slash(name, len))
 		return -EIO;
 	return 0;
 }
@@ -251,6 +303,76 @@ struct linux_dirent {
 	char		d_name[];
 };
 
+/*
+ * The getdents() actors fill a kernel buffer and the entries are copied to
+ * userspace once iterate_dir() is done. A page fault on the caller's buffer
+ * would otherwise be handled with the directory's i_rwsem held.
+ */
+
+/* What glibc reads at a time. The entry with the longest name has to fit. */
+#define GETDENTS_BUFSIZE	SZ_32K
+static_assert(GETDENTS_BUFSIZE >=
+	      ALIGN(sizeof(struct linux_dirent64) + PATH_MAX, sizeof(u64)));
+
+struct getdents_buf {
+	struct dir_context ctx;
+	void *curr;	/* where the next entry goes */
+	void *prev;	/* the last entry, @curr if there is none */
+	int need;	/* size of the entry that didn't fit anymore */
+	int error;
+};
+
+static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
+		       filldir_t actor, void (*set_off)(void *last, loff_t off))
+{
+	CLASS(fd_pos, f)(fd);
+	void *kbuf __free(kfree) = NULL;
+	struct getdents_buf buf = {
+		.ctx.actor = actor,
+		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
+	};
+	int len, left, copied = 0, error;
+
+	if (fd_empty(f))
+		return -EBADF;
+
+	kbuf = kmalloc(GETDENTS_BUFSIZE, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	left = min_t(unsigned int, count, INT_MAX);
+	for (;;) {
+		buf.curr = kbuf;
+		buf.prev = kbuf;
+		buf.need = 0;
+		buf.error = 0;
+		buf.ctx.count = min(left, GETDENTS_BUFSIZE);
+
+		error = iterate_dir(fd_file(f), &buf.ctx);
+		if (error >= 0)
+			error = buf.error;
+		len = buf.curr - kbuf;
+		if (!len)
+			break;
+
+		set_off(buf.prev, buf.ctx.pos);
+		/* These entries are gone, don't report the ones before. */
+		if (copy_to_user(dirent + copied, kbuf, len))
+			return -EFAULT;
+		copied += len;
+		left -= len;
+
+		/* Go on if @kbuf was full and the caller has room for the entry. */
+		if (!buf.need || buf.need > left)
+			break;
+		if (signal_pending(current))
+			break;
+	}
+	if (copied)
+		return copied;
+	return error;
+}
+
 struct getdents_callback {
 	struct dir_context ctx;
 	struct linux_dirent __user * current_dir;
@@ -336,21 +458,13 @@ SYSCALL_DEFINE3(getdents, unsigned int, fd,
 	return error;
 }
 
-struct getdents_callback64 {
-	struct dir_context ctx;
-	struct linux_dirent64 __user * current_dir;
-	int prev_reclen;
-	int error;
-};
-
 static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 		     loff_t offset, u64 ino, unsigned int d_type)
 {
-	struct linux_dirent64 __user *dirent, *prev;
-	struct getdents_callback64 *buf =
-		container_of(ctx, struct getdents_callback64, ctx);
+	struct getdents_buf *buf =
+		container_of(ctx, struct getdents_buf, ctx);
+	struct linux_dirent64 *dirent = buf->curr, *prev = buf->prev;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 1), sizeof(u64));
-	int prev_reclen;
 	unsigned int flags = d_type;
 
 	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
@@ -360,61 +474,40 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	if (unlikely(buf->error))
 		return false;
 	buf->error = -EINVAL;	/* only used if we fail.. */
-	if (reclen > ctx->count)
+	if (reclen > ctx->count) {
+		buf->need = reclen;
 		return false;
-	prev_reclen = buf->prev_reclen;
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev_reclen && signal_pending(current))
-		return false;
-	dirent = buf->current_dir;
-	prev = (void __user *)dirent - prev_reclen;
-	scoped_user_write_access_size(prev, reclen + prev_reclen, efault) {
-		/* This might be 'dirent->d_off', but if so it will get overwritten */
-		unsafe_put_user(offset, &prev->d_off, efault);
-		unsafe_put_user(ino, &dirent->d_ino, efault);
-		unsafe_put_user(reclen, &dirent->d_reclen, efault);
-		unsafe_put_user(d_type, &dirent->d_type, efault);
-		unsafe_copy_dirent_name(dirent->d_name, name, namlen, efault);
 	}
+	if (!(flags & FILLDIR_FLAG_NOINTR) && prev != dirent && signal_pending(current))
+		return false;
 
-	buf->prev_reclen = reclen;
-	buf->current_dir = (void __user *)dirent + reclen;
+	/* This might be 'dirent->d_off', but if so it will get overwritten */
+	prev->d_off = offset;
+	/* Don't leak the padding after the name. */
+	memset((void *)dirent + reclen - sizeof(u64), 0, sizeof(u64));
+	dirent->d_ino = ino;
+	dirent->d_reclen = reclen;
+	dirent->d_type = d_type;
+	copy_dirent_name(dirent->d_name, name, namlen);
+	dirent->d_name[namlen] = '\0';
+
+	buf->prev = dirent;
+	buf->curr = (void *)dirent + reclen;
 	ctx->count -= reclen;
 	return true;
+}
 
-efault:
-	buf->error = -EFAULT;
-	return false;
+static void filldir64_set_off(void *last, loff_t off)
+{
+	struct linux_dirent64 *dirent = last;
+
+	dirent->d_off = off;
 }
 
 SYSCALL_DEFINE3(getdents64, unsigned int, fd,
 		struct linux_dirent64 __user *, dirent, unsigned int, count)
 {
-	CLASS(fd_pos, f)(fd);
-	struct getdents_callback64 buf = {
-		.ctx.actor = filldir64,
-		.ctx.count = count,
-		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.current_dir = dirent
-	};
-	int error;
-
-	if (fd_empty(f))
-		return -EBADF;
-
-	error = iterate_dir(fd_file(f), &buf.ctx);
-	if (error >= 0)
-		error = buf.error;
-	if (buf.prev_reclen) {
-		struct linux_dirent64 __user * lastdirent;
-		typeof(lastdirent->d_off) d_off = buf.ctx.pos;
-
-		lastdirent = (void __user *) buf.current_dir - buf.prev_reclen;
-		if (put_user(d_off, &lastdirent->d_off))
-			error = -EFAULT;
-		else
-			error = count - buf.ctx.count;
-	}
-	return error;
+	return do_getdents(fd, dirent, count, filldir64, filldir64_set_off);
 }
 
 #ifdef CONFIG_COMPAT

Subject: [PATCH 02/12] readdir: copy getdents() entries from a kernel buffer

Do for getdents() what was just done for getdents64(). The two now
share their callback and the syscall body.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 81 ++++++++++++++++++----------------------------------
 1 file changed, 27 insertions(+), 54 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index 6fc9466f3d2d..ae311c4b27b1 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -373,22 +373,14 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 	return error;
 }
 
-struct getdents_callback {
-	struct dir_context ctx;
-	struct linux_dirent __user * current_dir;
-	int prev_reclen;
-	int error;
-};
-
 static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 		   loff_t offset, u64 ino, unsigned int d_type)
 {
-	struct linux_dirent __user *dirent, *prev;
-	struct getdents_callback *buf =
-		container_of(ctx, struct getdents_callback, ctx);
+	struct getdents_buf *buf =
+		container_of(ctx, struct getdents_buf, ctx);
+	struct linux_dirent *dirent = buf->curr, *prev = buf->prev;
 	unsigned long d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(long));
-	int prev_reclen;
 	unsigned int flags = d_type;
 
 	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
@@ -398,64 +390,45 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 	if (unlikely(buf->error))
 		return false;
 	buf->error = -EINVAL;	/* only used if we fail.. */
-	if (reclen > ctx->count)
+	if (reclen > ctx->count) {
+		buf->need = reclen;
 		return false;
+	}
 	d_ino = ino;
 	if (sizeof(d_ino) < sizeof(ino) && d_ino != ino) {
 		buf->error = -EOVERFLOW;
 		return false;
 	}
-	prev_reclen = buf->prev_reclen;
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev_reclen && signal_pending(current))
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
+	/* Don't leak the padding between the name and d_type. */
+	memset((void *)dirent + reclen - sizeof(long), 0, sizeof(long));
+	dirent->d_ino = d_ino;
+	dirent->d_reclen = reclen;
+	copy_dirent_name(dirent->d_name, name, namlen);
+	dirent->d_name[namlen] = '\0';
+	*((char *)dirent + reclen - 1) = d_type;
+
+	buf->prev = dirent;
+	buf->curr = (void *)dirent + reclen;
 	ctx->count -= reclen;
 	return true;
-efault:
-	buf->error = -EFAULT;
-	return false;
 }
 
-SYSCALL_DEFINE3(getdents, unsigned int, fd,
-		struct linux_dirent __user *, dirent, unsigned int, count)
+static void filldir_set_off(void *last, loff_t off)
 {
-	CLASS(fd_pos, f)(fd);
-	struct getdents_callback buf = {
-		.ctx.actor = filldir,
-		.ctx.count = count,
-		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.current_dir = dirent
-	};
-	int error;
+	struct linux_dirent *dirent = last;
 
-	if (fd_empty(f))
-		return -EBADF;
-
-	error = iterate_dir(fd_file(f), &buf.ctx);
-	if (error >= 0)
-		error = buf.error;
-	if (buf.prev_reclen) {
-		struct linux_dirent __user * lastdirent;
-		lastdirent = (void __user *)buf.current_dir - buf.prev_reclen;
+	dirent->d_off = off;
+}
 
-		if (put_user(buf.ctx.pos, &lastdirent->d_off))
-			error = -EFAULT;
-		else
-			error = count - buf.ctx.count;
-	}
-	return error;
+SYSCALL_DEFINE3(getdents, unsigned int, fd,
+		struct linux_dirent __user *, dirent, unsigned int, count)
+{
+	return do_getdents(fd, dirent, count, filldir, filldir_set_off);
 }
 
 static bool filldir64(struct dir_context *ctx, const char *name, int namlen,

Subject: [PATCH 03/12] readdir: copy compat getdents() entries from a kernel buffer

The compat variant of getdents() still writes to userspace with the
directory locked. Switch it over as well.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 81 ++++++++++++++++++----------------------------------
 1 file changed, 28 insertions(+), 53 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index ae311c4b27b1..90216c5b7dcb 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -558,22 +558,14 @@ struct compat_linux_dirent {
 	char		d_name[];
 };
 
-struct compat_getdents_callback {
-	struct dir_context ctx;
-	struct compat_linux_dirent __user *current_dir;
-	int prev_reclen;
-	int error;
-};
-
 static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen,
 		loff_t offset, u64 ino, unsigned int d_type)
 {
-	struct compat_linux_dirent __user *dirent, *prev;
-	struct compat_getdents_callback *buf =
-		container_of(ctx, struct compat_getdents_callback, ctx);
+	struct getdents_buf *buf =
+		container_of(ctx, struct getdents_buf, ctx);
+	struct compat_linux_dirent *dirent = buf->curr, *prev = buf->prev;
 	compat_ulong_t d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(compat_long_t));
-	int prev_reclen;
 	unsigned int flags = d_type;
 
 	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
@@ -583,62 +575,45 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
 	if (unlikely(buf->error))
 		return false;
 	buf->error = -EINVAL;	/* only used if we fail.. */
-	if (reclen > ctx->count)
+	if (reclen > ctx->count) {
+		buf->need = reclen;
 		return false;
+	}
 	d_ino = ino;
 	if (sizeof(d_ino) < sizeof(ino) && d_ino != ino) {
 		buf->error = -EOVERFLOW;
 		return false;
 	}
-	prev_reclen = buf->prev_reclen;
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev_reclen && signal_pending(current))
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
+	/* Don't leak the padding between the name and d_type. */
+	memset((void *)dirent + reclen - sizeof(compat_long_t), 0, sizeof(compat_long_t));
+	dirent->d_ino = d_ino;
+	dirent->d_reclen = reclen;
+	copy_dirent_name(dirent->d_name, name, namlen);
+	dirent->d_name[namlen] = '\0';
+	*((char *)dirent + reclen - 1) = d_type;
+
+	buf->prev = dirent;
+	buf->curr = (void *)dirent + reclen;
 	ctx->count -= reclen;
 	return true;
-efault:
-	buf->error = -EFAULT;
-	return false;
 }
 
-COMPAT_SYSCALL_DEFINE3(getdents, unsigned int, fd,
-		struct compat_linux_dirent __user *, dirent, unsigned int, count)
+static void compat_filldir_set_off(void *last, loff_t off)
 {
-	CLASS(fd_pos, f)(fd);
-	struct compat_getdents_callback buf = {
-		.ctx.actor = compat_filldir,
-		.ctx.count = count,
-		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
-		.current_dir = dirent,
-	};
-	int error;
+	struct compat_linux_dirent *dirent = last;
 
-	if (fd_empty(f))
-		return -EBADF;
-
-	error = iterate_dir(fd_file(f), &buf.ctx);
-	if (error >= 0)
-		error = buf.error;
-	if (buf.prev_reclen) {
-		struct compat_linux_dirent __user * lastdirent;
-		lastdirent = (void __user *)buf.current_dir - buf.prev_reclen;
+	dirent->d_off = off;
+}
 
-		if (put_user(buf.ctx.pos, &lastdirent->d_off))
-			error = -EFAULT;
-		else
-			error = count - buf.ctx.count;
-	}
-	return error;
+COMPAT_SYSCALL_DEFINE3(getdents, unsigned int, fd,
+		struct compat_linux_dirent __user *, dirent, unsigned int, count)
+{
+	return do_getdents(fd, dirent, count, compat_filldir,
+			   compat_filldir_set_off);
 }
 #endif

Subject: [PATCH 04/12] readdir: copy old readdir() entries from a kernel buffer

old_readdir() and its compat variant return a single entry and write
it to userspace with the directory locked. Let them fill a kernel
buffer and copy the entry out once iterate_dir() is done.

No actor in fs/readdir.c writes to userspace anymore so
unsafe_copy_dirent_name() can go.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 77 ++++++++++++++++++++++++----------------------------
 1 file changed, 36 insertions(+), 41 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index 90216c5b7dcb..916c1fa1320a 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -76,19 +76,6 @@ int wrap_directory_iterator(struct file *file,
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
@@ -233,7 +220,7 @@ struct old_linux_dirent {
 
 struct readdir_callback {
 	struct dir_context ctx;
-	struct old_linux_dirent __user * dirent;
+	struct old_linux_dirent *dirent;
 	int result;
 };
 
@@ -242,7 +229,7 @@ static bool fillonedir(struct dir_context *ctx, const char *name, int namlen,
 {
 	struct readdir_callback *buf =
 		container_of(ctx, struct readdir_callback, ctx);
-	struct old_linux_dirent __user * dirent;
+	struct old_linux_dirent *dirent = buf->dirent;
 	unsigned long d_ino;
 
 	if (buf->result)
@@ -256,36 +243,40 @@ static bool fillonedir(struct dir_context *ctx, const char *name, int namlen,
 		return false;
 	}
 	buf->result++;
-	dirent = buf->dirent;
-	scoped_user_write_access_size(dirent, dirent_size(dirent, namlen + 1), efault) {
-		unsafe_put_user(d_ino, &dirent->d_ino, efault);
-		unsafe_put_user(offset, &dirent->d_offset, efault);
-		unsafe_put_user(namlen, &dirent->d_namlen, efault);
-		unsafe_copy_dirent_name(dirent->d_name, name, namlen, efault);
-	}
+	dirent->d_ino = d_ino;
+	dirent->d_offset = offset;
+	dirent->d_namlen = namlen;
+	copy_dirent_name(dirent->d_name, name, namlen);
+	dirent->d_name[namlen] = '\0';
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
+	struct old_linux_dirent *kbuf __free(kfree) = NULL;
 	struct readdir_callback buf = {
 		.ctx.actor = fillonedir,
 		.ctx.count = 1, /* Hint to fs: just one entry. */
-		.dirent = dirent
 	};
+	int error;
 
 	if (fd_empty(f))
 		return -EBADF;
 
+	/* The entry goes to userspace once the directory is unlocked. */
+	kbuf = kmalloc(dirent_size(kbuf, PATH_MAX), GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+	buf.dirent = kbuf;
+
 	error = iterate_dir(fd_file(f), &buf.ctx);
 	if (buf.result)
 		error = buf.result;
+	if (buf.result > 0 &&
+	    copy_to_user(dirent, kbuf, dirent_size(kbuf, kbuf->d_namlen + 1)))
+		error = -EFAULT;
 
 	return error;
 }
@@ -493,7 +484,7 @@ struct compat_old_linux_dirent {
 
 struct compat_readdir_callback {
 	struct dir_context ctx;
-	struct compat_old_linux_dirent __user *dirent;
+	struct compat_old_linux_dirent *dirent;
 	int result;
 };
 
@@ -503,7 +494,7 @@ static bool compat_fillonedir(struct dir_context *ctx, const char *name,
 {
 	struct compat_readdir_callback *buf =
 		container_of(ctx, struct compat_readdir_callback, ctx);
-	struct compat_old_linux_dirent __user *dirent;
+	struct compat_old_linux_dirent *dirent = buf->dirent;
 	compat_ulong_t d_ino;
 
 	if (buf->result)
@@ -517,36 +508,40 @@ static bool compat_fillonedir(struct dir_context *ctx, const char *name,
 		return false;
 	}
 	buf->result++;
-	dirent = buf->dirent;
-	scoped_user_write_access_size(dirent, dirent_size(dirent, namlen + 1), efault) {
-		unsafe_put_user(d_ino, &dirent->d_ino, efault);
-		unsafe_put_user(offset, &dirent->d_offset, efault);
-		unsafe_put_user(namlen, &dirent->d_namlen, efault);
-		unsafe_copy_dirent_name(dirent->d_name, name, namlen, efault);
-	}
+	dirent->d_ino = d_ino;
+	dirent->d_offset = offset;
+	dirent->d_namlen = namlen;
+	copy_dirent_name(dirent->d_name, name, namlen);
+	dirent->d_name[namlen] = '\0';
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
+	struct compat_old_linux_dirent *kbuf __free(kfree) = NULL;
 	struct compat_readdir_callback buf = {
 		.ctx.actor = compat_fillonedir,
 		.ctx.count = 1, /* Hint to fs: just one entry. */
-		.dirent = dirent
 	};
+	int error;
 
 	if (fd_empty(f))
 		return -EBADF;
 
+	/* The entry goes to userspace once the directory is unlocked. */
+	kbuf = kmalloc(dirent_size(kbuf, PATH_MAX), GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+	buf.dirent = kbuf;
+
 	error = iterate_dir(fd_file(f), &buf.ctx);
 	if (buf.result)
 		error = buf.result;
+	if (buf.result > 0 &&
+	    copy_to_user(dirent, kbuf, dirent_size(kbuf, kbuf->d_namlen + 1)))
+		error = -EFAULT;
 
 	return error;
 }

Subject: [PATCH 05/12] selftests/filesystems: check that a faulting readdir stalls nobody

A readdir that is stuck in the page fault of its buffer must not hold
the directory's i_rwsem. Use the readdir_hold.h helper on a regular
directory:

- with getdents64()

- with getdents() where the architecture has it

- and with old readdir() where the architecture has it.

Let the helper take the syscall to read with for that. A 32-bit build
covers the compat variants on a 64-bit kernel.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 .../testing/selftests/filesystems/.gitignore  |  1 +
 tools/testing/selftests/filesystems/Makefile  |  5 +-
 .../filesystems/readdir_fault_test.c          | 80 +++++++++++++++++++
 .../selftests/filesystems/readdir_hold.h      |  8 +-
 4 files changed, 90 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/readdir_fault_test.c

diff --git a/tools/testing/selftests/filesystems/.gitignore b/tools/testing/selftests/filesystems/.gitignore
index cf79000e4092..a5a06c8c426f 100644
--- a/tools/testing/selftests/filesystems/.gitignore
+++ b/tools/testing/selftests/filesystems/.gitignore
@@ -7,3 +7,4 @@ kernfs_test
 idmapped_tmpfile
 ustat_test
 rw_hint_test
+readdir_fault_test
diff --git a/tools/testing/selftests/filesystems/Makefile b/tools/testing/selftests/filesystems/Makefile
index fbd5c27505ef..4da7ee163ba1 100644
--- a/tools/testing/selftests/filesystems/Makefile
+++ b/tools/testing/selftests/filesystems/Makefile
@@ -2,10 +2,13 @@
 
 CFLAGS += $(KHDR_INCLUDES)
 TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test
-TEST_GEN_PROGS += idmapped_tmpfile
+TEST_GEN_PROGS += idmapped_tmpfile readdir_fault_test
 TEST_GEN_PROGS_EXTENDED := dnotify_test
 
+LOCAL_HDRS += readdir_hold.h
+
 include ../lib.mk
 
 $(OUTPUT)/idmapped_tmpfile: LDLIBS += -lcap
 $(OUTPUT)/idmapped_tmpfile: utils.c
+$(OUTPUT)/readdir_fault_test: LDLIBS += -pthread
diff --git a/tools/testing/selftests/filesystems/readdir_fault_test.c b/tools/testing/selftests/filesystems/readdir_fault_test.c
new file mode 100644
index 000000000000..9a32370ecee6
--- /dev/null
+++ b/tools/testing/selftests/filesystems/readdir_fault_test.c
@@ -0,0 +1,80 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Reading a directory holds nothing that anybody else waits for while the
+ * entries are copied to the caller: a readdir stuck in the page fault of
+ * its buffer stalls neither a create nor a lookup in that directory.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+
+#include "../kselftest_harness.h"
+#include "readdir_hold.h"
+
+FIXTURE(readdir_fault) {
+	struct readdir_hold hold;
+	char dir[64];
+	int dfd;
+};
+
+FIXTURE_VARIANT(readdir_fault) {
+	long nr;
+};
+
+FIXTURE_VARIANT_ADD(readdir_fault, getdents64) {
+	.nr = __NR_getdents64,
+};
+
+#ifdef __NR_getdents
+FIXTURE_VARIANT_ADD(readdir_fault, getdents) {
+	.nr = __NR_getdents,
+};
+#endif
+
+#ifdef __NR_readdir
+FIXTURE_VARIANT_ADD(readdir_fault, readdir) {
+	.nr = __NR_readdir,
+};
+#endif
+
+FIXTURE_SETUP(readdir_fault)
+{
+	if (geteuid())
+		SKIP(return, "test requires root");
+	if (readdir_hold_init(&self->hold))
+		SKIP(return, "test requires userfaultfd");
+	snprintf(self->dir, sizeof(self->dir), "/tmp/readdir_fault.XXXXXX");
+	ASSERT_TRUE(mkdtemp(self->dir) != NULL) {
+		readdir_hold_destroy(&self->hold);
+	}
+	self->dfd = open(self->dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_GE(self->dfd, 0) {
+		rmdir(self->dir);
+		readdir_hold_destroy(&self->hold);
+	}
+}
+
+FIXTURE_TEARDOWN(readdir_fault)
+{
+	/* the helper's create */
+	unlinkat(self->dfd, "x", AT_REMOVEDIR);
+	close(self->dfd);
+	rmdir(self->dir);
+	readdir_hold_destroy(&self->hold);
+}
+
+TEST_F(readdir_fault, stalls_nobody)
+{
+	bool stalled;
+
+	self->hold.nr = variant->nr;
+	ASSERT_EQ(readdir_hold_check(&self->hold, self->dfd, &stalled), 0);
+	EXPECT_FALSE(stalled);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/filesystems/readdir_hold.h b/tools/testing/selftests/filesystems/readdir_hold.h
index 57eee1bef470..7eac852943cb 100644
--- a/tools/testing/selftests/filesystems/readdir_hold.h
+++ b/tools/testing/selftests/filesystems/readdir_hold.h
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
  * Hold a readdir of a directory in the page fault of its buffer and see
- * whether a create and a lookup in that directory wait for it. For a
- * directory that is permanently empty they must not.
+ * whether a create and a lookup in that directory wait for it. They must
+ * not.
  */
 #ifndef __SELFTESTS_READDIR_HOLD_H
 #define __SELFTESTS_READDIR_HOLD_H
@@ -29,6 +29,7 @@
 struct readdir_hold {
 	int uffd;
 	int taskdir;		/* /proc/self/task, from before any namespace change */
+	long nr;		/* the syscall that reads, getdents64() by default */
 	long page_size;
 	char *page;		/* faults until released */
 	int dfd;
@@ -48,6 +49,7 @@ static inline int readdir_hold_init(struct readdir_hold *h)
 
 	h->page = MAP_FAILED;
 	h->page_size = sysconf(_SC_PAGESIZE);
+	h->nr = __NR_getdents64;
 	h->taskdir = open("/proc/self/task", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
 	h->uffd = syscall(__NR_userfaultfd, O_CLOEXEC | O_NONBLOCK);
 	if (h->uffd < 0 || h->taskdir < 0 || ioctl(h->uffd, UFFDIO_API, &api)) {
@@ -75,7 +77,7 @@ static inline void *readdir_hold_reader(void *arg)
 	struct readdir_hold *h = arg;
 
 	/* the first byte written to the buffer faults until released */
-	syscall(__NR_getdents64, h->dfd, h->page, h->page_size);
+	syscall(h->nr, h->dfd, h->page, h->page_size);
 	return NULL;
 }
 

Subject: [PATCH 06/12] readdir: keep a spare getdents buffer per CPU

getdents allocates its 32k buffer for each call. For a large directory
that doesn't matter. For a small one it does and with init_on_alloc all
of the 32k are cleared for a handful of entries.

So let every CPU keep a spare buffer. A call takes the spare of the CPU
it starts on and leaves its buffer with the CPU it ends on if that one
has none, like fork does it for thread stacks. If the spare is gone
because another call on that CPU sleeps with it the buffer is allocated
as before.

Nothing is allocated up front. A CPU that never lists a directory has
no spare and a spare is freed when its CPU goes offline. That's 32k per
CPU at most which is what fork keeps in cached stacks on x86-64.

With init_on_alloc or init_on_free what was collected is cleared once
it has been copied out so a spare is as clean as the allocator would
have made it. KASAN poisons a spare for as long as nobody uses it and
KMSAN treats it as uninitialized when it is taken.

Listing a directory on tmpfs, lseek() to the start and getdents64()
with a 32k buffer until it returns 0, compared to mainline:

                       mainline    per call    spare
  empty                 2043 ns      +47%        0%
  4 entries             2368 ns      +38%       -3%
  16 entries            3292 ns      +20%      -10%
  100 entries           9684 ns      -12%      -22%
  300 entries          24835 ns      -22%      -25%

With init_on_alloc, hardened usercopy and the freelist hardening that
distributions enable:

                       mainline    per call    spare
  empty                 2021 ns      +99%       +6%
  4 entries             2373 ns      +82%       +3%
  16 entries            3357 ns      +49%       -6%
  100 entries          10248 ns       -3%      -21%
  300 entries          26206 ns      -17%      -25%

That's a KVM guest on a Zen 4c with the default mitigations.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 72 +++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 69 insertions(+), 3 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index 916c1fa1320a..be8aa47251b0 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -22,6 +22,11 @@
 #include <linux/compat.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
+#include <linux/cpuhotplug.h>
+#include <linux/init.h>
+#include <linux/kasan.h>
+#include <linux/kmsan-checks.h>
+#include <linux/percpu.h>
 #include <linux/sizes.h>
 #include <linux/unaligned.h>
 
@@ -305,6 +310,68 @@ struct linux_dirent {
 static_assert(GETDENTS_BUFSIZE >=
 	      ALIGN(sizeof(struct linux_dirent64) + PATH_MAX, sizeof(u64)));
 
+/*
+ * A buffer per call would be an allocation per call, and with init_on_alloc
+ * all of it is cleared whatever the call needs of it. So every CPU keeps a
+ * spare one. A call takes the spare of the CPU it starts on and leaves its
+ * buffer with the CPU it ends on, if that one has none.
+ */
+static DEFINE_PER_CPU(void *, getdents_spare);
+
+static void *getdents_kbuf_get(void)
+{
+	void *kbuf = this_cpu_xchg(getdents_spare, NULL);
+
+	if (!kbuf)
+		return kmalloc(GETDENTS_BUFSIZE, GFP_KERNEL);
+	kasan_mempool_unpoison_object(kbuf, GETDENTS_BUFSIZE);
+	kmsan_poison_memory(kbuf, GETDENTS_BUFSIZE, GFP_KERNEL);
+	return kbuf;
+}
+
+static void getdents_kbuf_put(void *kbuf)
+{
+	if (kasan_mempool_poison_object(kbuf)) {
+		if (!this_cpu_cmpxchg(getdents_spare, NULL, kbuf))
+			return;
+		kasan_mempool_unpoison_object(kbuf, GETDENTS_BUFSIZE);
+	}
+	kfree(kbuf);
+}
+DEFINE_CLASS(getdents_kbuf, void *, if (_T) getdents_kbuf_put(_T),
+	     getdents_kbuf_get(), void)
+
+/* Copy what was collected to the caller. */
+static bool getdents_copy_out(void __user *to, void *kbuf, int len)
+{
+	bool copied = !copy_to_user(to, kbuf, len);
+
+	/* A spare is as clean as the allocator would have made it. */
+	if (want_init_on_alloc(GFP_KERNEL) || want_init_on_free())
+		memset(kbuf, 0, len);
+	return copied;
+}
+
+static int getdents_cpu_dead(unsigned int cpu)
+{
+	void *kbuf = per_cpu(getdents_spare, cpu);
+
+	if (kbuf) {
+		per_cpu(getdents_spare, cpu) = NULL;
+		kasan_mempool_unpoison_object(kbuf, GETDENTS_BUFSIZE);
+		kfree(kbuf);
+	}
+	return 0;
+}
+
+static int __init getdents_init(void)
+{
+	cpuhp_setup_state(CPUHP_BP_PREPARE_DYN, "fs/readdir:dead", NULL,
+			  getdents_cpu_dead);
+	return 0;
+}
+fs_initcall(getdents_init);
+
 struct getdents_buf {
 	struct dir_context ctx;
 	void *curr;	/* where the next entry goes */
@@ -317,7 +384,6 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 		       filldir_t actor, void (*set_off)(void *last, loff_t off))
 {
 	CLASS(fd_pos, f)(fd);
-	void *kbuf __free(kfree) = NULL;
 	struct getdents_buf buf = {
 		.ctx.actor = actor,
 		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
@@ -327,7 +393,7 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 	if (fd_empty(f))
 		return -EBADF;
 
-	kbuf = kmalloc(GETDENTS_BUFSIZE, GFP_KERNEL);
+	CLASS(getdents_kbuf, kbuf)();
 	if (!kbuf)
 		return -ENOMEM;
 
@@ -348,7 +414,7 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 
 		set_off(buf.prev, buf.ctx.pos);
 		/* These entries are gone, don't report the ones before. */
-		if (copy_to_user(dirent + copied, kbuf, len))
+		if (!getdents_copy_out(dirent + copied, kbuf, len))
 			return -EFAULT;
 		copied += len;
 		left -= len;

Subject: [PATCH 07/12] readdir: don't check for signals in the actors

Commit 1f60fbe72749 ("ext4: allow readdir()'s of large empty
directories to be interrupted") made the getdents actors stop once a
signal is pending and an entry has been returned so that a long listing
can be interrupted.

FUSE never wanted that. Once its server has replied the entries only
need to be copied, so commit c31f91c6af96 ("fuse: don't allow signals
to interrupt getdents copying") added FILLDIR_FLAG_NOINTR to opt out
through the high bits of d_type. overlayfs then found those bits in the
d_type it compares and commit c644bce62b9c ("readdir: require opt-in
for d_type flags") added dt_flags_mask so that only an actor that asks
for flags gets them. That in turn broke afs, see commit 2f79d1b93c62
("afs: Fix bulk lookup malfunction due to change in dir_emit() API").

The actors don't block anymore. They fill a kernel buffer of 32k and
do_getdents() checks for signals before it goes around for the next
one. So what FUSE asked for holds for every filesystem now.

Drop the check and with it FILLDIR_FLAG_NOINTR and dt_flags_mask.
dir_emit() masks d_type with S_DT_MASK for everyone, which is what
every actor got that didn't opt in. afs_readdir() only ever passes
DT_UNKNOWN and has no use for the mask it sets.

Note that a call with a signal pending used to return after the first
entry. It returns what fits into the buffer now.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/afs/dir.c       |  1 -
 fs/fuse/readdir.c  |  4 ++--
 fs/readdir.c       | 19 -------------------
 include/linux/fs.h |  9 +--------
 4 files changed, 3 insertions(+), 30 deletions(-)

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
index be8aa47251b0..afe4b3b1cb60 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -386,7 +386,6 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 	CLASS(fd_pos, f)(fd);
 	struct getdents_buf buf = {
 		.ctx.actor = actor,
-		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
 	};
 	int len, left, copied = 0, error;
 
@@ -438,10 +437,6 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 	struct linux_dirent *dirent = buf->curr, *prev = buf->prev;
 	unsigned long d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(long));
-	unsigned int flags = d_type;
-
-	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
-	d_type &= S_DT_MASK;
 
 	buf->error = verify_dirent_name(name, namlen);
 	if (unlikely(buf->error))
@@ -456,8 +451,6 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 		buf->error = -EOVERFLOW;
 		return false;
 	}
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev != dirent && signal_pending(current))
-		return false;
 
 	/* This might be 'dirent->d_off', but if so it will get overwritten */
 	prev->d_off = offset;
@@ -495,10 +488,6 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 		container_of(ctx, struct getdents_buf, ctx);
 	struct linux_dirent64 *dirent = buf->curr, *prev = buf->prev;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 1), sizeof(u64));
-	unsigned int flags = d_type;
-
-	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
-	d_type &= S_DT_MASK;
 
 	buf->error = verify_dirent_name(name, namlen);
 	if (unlikely(buf->error))
@@ -508,8 +497,6 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 		buf->need = reclen;
 		return false;
 	}
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev != dirent && signal_pending(current))
-		return false;
 
 	/* This might be 'dirent->d_off', but if so it will get overwritten */
 	prev->d_off = offset;
@@ -627,10 +614,6 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
 	struct compat_linux_dirent *dirent = buf->curr, *prev = buf->prev;
 	compat_ulong_t d_ino;
 	int reclen = ALIGN(dirent_size(dirent, namlen + 2), sizeof(compat_long_t));
-	unsigned int flags = d_type;
-
-	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
-	d_type &= S_DT_MASK;
 
 	buf->error = verify_dirent_name(name, namlen);
 	if (unlikely(buf->error))
@@ -645,8 +628,6 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
 		buf->error = -EOVERFLOW;
 		return false;
 	}
-	if (!(flags & FILLDIR_FLAG_NOINTR) && prev != dirent && signal_pending(current))
-		return false;
 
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

Subject: [PATCH 08/12] readdir: tell filesystems when the actor doesn't sleep

dir_emit() could take a page fault and sleep. Filesystems that can't
have that under their own locks work around it. btrfs copies the
entries into a buffer of its own and calls dir_emit() only after it
released the path. kernfs and procfs drop their locks around it. xfs
doesn't hold the ILOCK across it.

The actors of getdents64(), getdents() and old readdir() write to a
kernel buffer now. They don't fault, they don't sleep and they don't
allocate. Add a flag to struct dir_context that says so and set it for
them. A filesystem can call such an actor with its locks held.

Note that the flag belongs to the actor. overlayfs and coda hand the
caller's context on to the underlying directory, so the flag travels
with it. An actor that wraps another one starts out without it.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c       | 3 +++
 include/linux/fs.h | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/fs/readdir.c b/fs/readdir.c
index afe4b3b1cb60..a5cce037aeb4 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -264,6 +264,7 @@ SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 	struct readdir_callback buf = {
 		.ctx.actor = fillonedir,
 		.ctx.count = 1, /* Hint to fs: just one entry. */
+		.ctx.atomic = true,
 	};
 	int error;
 
@@ -386,6 +387,7 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 	CLASS(fd_pos, f)(fd);
 	struct getdents_buf buf = {
 		.ctx.actor = actor,
+		.ctx.atomic = true,
 	};
 	int len, left, copied = 0, error;
 
@@ -577,6 +579,7 @@ COMPAT_SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 	struct compat_readdir_callback buf = {
 		.ctx.actor = compat_fillonedir,
 		.ctx.count = 1, /* Hint to fs: just one entry. */
+		.ctx.atomic = true,
 	};
 	int error;
 
diff --git a/include/linux/fs.h b/include/linux/fs.h
index cf49d2e8e050..bcf86cc0709b 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1864,6 +1864,8 @@ struct dir_context {
 	 * INT_MAX  unlimited
 	 */
 	int count;
+	/* @actor doesn't sleep or fault, it can be called with locks held */
+	bool atomic;
 };
 
 /*

Subject: [PATCH 09/12] btrfs: don't buffer directory entries for actors that don't sleep

Commit 23b5ec74943f ("btrfs: fix readdir deadlock with pagefault") made
readdir copy up to a page of entries into a buffer of its own and call
dir_emit() only after it released the path because dir_emit() could
take a page fault. That has a price:

- What the caller has no room for anymore is thrown away and read again
  by the next call.

- Every page of entries is another search.

The actors of the getdents family don't sleep anymore and say so. So
emit the entries one by one with the path held for them. An actor that
doesn't say so keeps the buffer, e.g., overlayfs and ecryptfs allocate
in theirs.

Listing a directory with 200000 entries takes 15% less time with a 32k
buffer and 44% less with a 4k buffer.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/btrfs/inode.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 95c9530554d0..2e6f4d84063d 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -6299,6 +6299,22 @@ static int btrfs_real_readdir(struct file *file, struct dir_context *ctx)
 			continue;
 		di = btrfs_item_ptr(leaf, path->slots[0], struct btrfs_dir_item);
 		name_len = btrfs_dir_name_len(leaf, di);
+		/* An actor that doesn't sleep is fine with the path held. */
+		if (ctx->atomic) {
+			name_ptr = private->filldir_buf;
+			read_extent_buffer(leaf, name_ptr,
+					   (unsigned long)(di + 1), name_len);
+			ftype = btrfs_dir_flags_to_ftype(btrfs_dir_flags(leaf, di));
+			btrfs_dir_item_key_to_cpu(leaf, di, &location);
+			ctx->pos = found_key.offset;
+			if (!dir_emit(ctx, name_ptr, name_len, location.objectid,
+				      fs_ftype_to_dtype(ftype))) {
+				btrfs_release_path(path);
+				goto nopos;
+			}
+			ctx->pos++;
+			continue;
+		}
 		if ((total_len + sizeof(struct dir_entry) + name_len) >=
 		    PAGE_SIZE) {
 			btrfs_release_path(path);

Subject: [PATCH 10/12] kernfs: add kernfs_dir_next()

Add a helper that steps to the next entry that is active and in the
right namespace. kernfs_dir_next_pos() open-codes that.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/kernfs/dir.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511..3d8f35f9b074 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -1976,6 +1976,19 @@ static struct kernfs_node *kernfs_dir_pos(const struct ns_common *ns,
 	return pos;
 }
 
+/* The next entry behind @pos that is active and in @ns. */
+static struct kernfs_node *kernfs_dir_next(const struct ns_common *ns,
+					   struct kernfs_node *pos)
+{
+	do {
+		struct rb_node *node = rb_next(&pos->rb);
+
+		pos = node ? rb_to_kn(node) : NULL;
+	} while (pos && (!kernfs_active(pos) ||
+			 kernfs_ns_id(pos->ns) != kernfs_ns_id(ns)));
+	return pos;
+}
+
 static struct kernfs_node *kernfs_dir_next_pos(const struct ns_common *ns,
 	struct kernfs_node *parent, loff_t hash, struct kernfs_node *pos,
 	const char *name)
@@ -1984,16 +1997,8 @@ static struct kernfs_node *kernfs_dir_next_pos(const struct ns_common *ns,
 
 	pos = kernfs_dir_pos(ns, parent, hash, pos, name, &resumed);
 	/* Step over @pos only if it survived; @name finds the spot if not. */
-	if (pos && resumed) {
-		do {
-			struct rb_node *node = rb_next(&pos->rb);
-			if (!node)
-				pos = NULL;
-			else
-				pos = rb_to_kn(node);
-		} while (pos && (!kernfs_active(pos) ||
-			kernfs_ns_id(pos->ns) != kernfs_ns_id(ns)));
-	}
+	if (pos && resumed)
+		pos = kernfs_dir_next(ns, pos);
 	return pos;
 }
 

Subject: [PATCH 11/12] kernfs: don't drop kernfs_rwsem for actors that don't sleep

Commit 341c65579de5 ("kernfs: don't hold kernfs_rwsem across
dir_emit()") made readdir drop kernfs_rwsem around dir_emit() because
dir_emit() copied to userspace and could fault into reclaim with the
lock held. For that every listing allocates a PATH_MAX buffer, copies
each name into it, pins the entry, drops the lock, and takes it again
and rechecks the entry once dir_emit() is back.

The actors of the getdents family don't sleep anymore and say so. Keep
kernfs_rwsem for them. Nothing leaves the directory and no name changes
under the lock. So there's nothing to copy and nothing to allocate, the
lock is taken once and not once per entry, and only the entry the
listing stops at needs to be pinned. The entries that one iterate_dir()
call returns are a snapshot again as well.

Listing /sys/module takes 44% less time and a cgroup directory with 600
children 48% less.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/kernfs/dir.c | 40 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 4 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 3d8f35f9b074..939536d3062a 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -2016,11 +2016,14 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 
 	/*
 	 * One buffer for the call, holding the name of the entry the listing
-	 * is on.  PATH_MAX: kernfs bounds no single name.
+	 * is on.  PATH_MAX: kernfs bounds no single name.  An actor that
+	 * doesn't sleep runs under kernfs_rwsem and has no use for it.
 	 */
-	name = kmalloc(PATH_MAX, GFP_KERNEL);
-	if (!name)
-		return -ENOMEM;
+	if (!ctx->atomic) {
+		name = kmalloc(PATH_MAX, GFP_KERNEL);
+		if (!name)
+			return -ENOMEM;
+	}
 
 	root = kernfs_root(parent);
 	down_read(&root->kernfs_rwsem);
@@ -2028,6 +2031,34 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 	if (kernfs_ns_enabled(parent))
 		ns = kernfs_info(dentry->d_sb)->ns;
 
+	/*
+	 * An actor that doesn't sleep is fine under kernfs_rwsem. Nothing
+	 * leaves the directory while it is held, so only the entry the
+	 * listing stops at has to be pinned.
+	 */
+	if (ctx->atomic) {
+		for (pos = kernfs_dir_pos(ns, parent, ctx->pos, pos, NULL, NULL);
+		     pos; pos = kernfs_dir_next(ns, pos)) {
+			const char *kn_name = kernfs_rcu_name(pos);
+			int len = strlen(kn_name);
+
+			/* As below, no caller can ask for a name like that. */
+			if (WARN_ON_ONCE(len >= PATH_MAX))
+				break;
+
+			ctx->pos = pos->hash;
+			if (dir_emit(ctx, kn_name, len, kernfs_ino(pos),
+				     fs_umode_to_dtype(pos->mode)))
+				continue;
+
+			kernfs_get(pos);
+			file->private_data = pos;
+			up_read(&root->kernfs_rwsem);
+			return 0;
+		}
+		goto out;
+	}
+
 	for (pos = kernfs_dir_pos(ns, parent, ctx->pos, pos, NULL, NULL);
 	     pos;
 	     pos = kernfs_dir_next_pos(ns, parent, ctx->pos, pos, name)) {
@@ -2057,6 +2088,7 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 			return 0;
 		down_read(&root->kernfs_rwsem);
 	}
+out:
 	up_read(&root->kernfs_rwsem);
 	file->private_data = NULL;
 	ctx->pos = INT_MAX;

Subject: [PATCH 12/12] proc: don't drop proc_subdir_lock for actors that don't sleep

proc_readdir_de() can't call dir_emit() under proc_subdir_lock because
it could sleep. So it takes a reference to every entry, drops the lock
around dir_emit(), and takes it again to get to the next entry.

The actors of the getdents family don't sleep anymore and say so. Emit
the entries with the lock held for them.

Listing /proc/net takes 23% less time.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/generic.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/proc/generic.c b/fs/proc/generic.c
index 4c3fcaf68ef4..988bdbd8c3c0 100644
--- a/fs/proc/generic.c
+++ b/fs/proc/generic.c
@@ -309,6 +309,17 @@ int proc_readdir_de(struct file *file, struct dir_context *ctx,
 		i--;
 	}
 
+	/* An actor that doesn't sleep is fine under proc_subdir_lock. */
+	if (ctx->atomic) {
+		while (de && dir_emit(ctx, de->name, de->namelen,
+				      de->low_ino, de->mode >> 12)) {
+			ctx->pos++;
+			de = pde_subdir_next(de);
+		}
+		read_unlock(&proc_subdir_lock);
+		return !de;
+	}
+
 	do {
 		struct proc_dir_entry *next;
 		pde_get(de);
