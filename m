Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911392;
	b=d6+fotmTClehjvx+W0OL+YA5LqKWgV4NOS8R6kXhJaZoQ3OPEth+XpmFwQityEpoC4wK
	 wRts45Ncu25JMwV4Qn3gA9UM/a9KLg3e9midQi1JiAoZzdVUdUd2NyBK1NdzFXoCucefH
	 z2jUI8RtBTBnlJrAWh8+JqR8X9gh8b6kQCGjt1QpQHUvlp2DbVfUhrIOrIIKvbCEVW0V3
	 oOuK6zrZI4BccZRIKvRZzlN6VKCdiQ+l+c6cJm2s2Cp1TVnzGPuzTPvX/KILNK33Gb2Vu
	 ZMbrFDXAt6lss1UDQ0PmLD5EKOGXq/zscpEb6ASAg2UTWkTP9VvU0GDPvOrVf0wDhhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911392;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JLB5DtMfUeQo9ZRmSHDgixwY7O5VCta54LKfdEVK5M0=;
	b=Ix7AhBZVAiP0s6b0Fk9Js/3AuegiR/l6T/zgft/1h5+e1OAgBm9PdPw6NNsZS8REzqsp
	 nrHRkMivcx9sRSgeqM1HP2DbSrlB2bpn0t0w8VU4QAcsZhhEs5GVL0IGM3LvmSLMQGA62
	 Hrt81n4GMSYMvxEFQdnXieAl4GmMuatkAlYRpitG0W8akPhE+22imVyqNzWDODtNIxpbP
	 stJKH76kstNFqHURLOKrtNhMhH4w1Y+pFHAaPzP3DP74zCQIqSfsuI5E6f3GpGpUUNoih
	 RcOZismH05jJgGYN4JU99uI/DzRS8vgnQsGlppDJQ9si2r881AlN7ivCwp5FeUdASLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfocIjjK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CA0606A32F
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfocIjjK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF251F00A07;
	Thu, 10 Dec 2026 14:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911392;
	bh=JLB5DtMfUeQo9ZRmSHDgixwY7O5VCta54LKfdEVK5M0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WfocIjjKVXYfjzrWEea9F8rfTH2rqM3yWdydHm7Wh2Dbk1EzuF9YGgJojbCy3T5vH
	 NKqJXznri+ZtRv8S1VKD9Wudd4EyhVg/KH0vV/rucB4JROMM7sI/oGpoWqemtuwfl3
	 pnLHgk+xO0e0GO4WTwLXpHVdHE6W+XUYa9Yh9yBlW0zUKYqHQZhcQgld04nB5unp5A
	 aIxKINDQmBIxtpBbnJgTbZxBBTgZogxTa//O+2MxnOFz+wHbSeFL4Vsk/zSFUd4gfa
	 3WXNwl2kKFwJvquPhmYEWyVsyO2syH9gkLOlAF1bpAkdXybMWGW12DoRukHEXtPkiE
	 XNbfdxy9xR5uw==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:26 +0100
Subject: [PATCH 12/32] readdir: look for '/' while copying the name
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-12-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=9830; i=brauner@kernel.org;
 h=from:subject:message-id; bh=TwsEh+6Dh+N6Gqt1gLOWvmtoxWYIHegv1zd7SAxA7W4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDjIKhqw6rp0TbvNXoYrnQ44a1bW95r/+OMf
 ms/aHisZT2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw4wAKCRCOsFbVPuyx
 La1SEACG5r9hkoWTEV/tbbE62RQfWN7EcYrUWsVeY6iqhf4d2E7LeyO8gHOf1TY14hMfpLJwnDo
 tLofyPTA1SuTi0SMr00psUOqq/1J4/bg99YU7KNBDriRY+MXThqd8QvFN4QFlg/GOpjvPcdEk9K
 6YH67dMtSZfgVNdSohdxsNyZAHWITf3kCMm0kGvxykMU+tTEn6qQEHBMCJ6rJGtROCYsc+3NAI8
 oD/sYEAjQLZhdqhPMSvCbXUQnfMZ2YzqFah4A5Tp8Kqa0MeRP3QIYnKE4HiTBrEurHD2Zm8pktN
 qhJI7BVyTa5ODa8Y32etd+OyHcspuzWaBEt5AhXhyMjnf7mnbR3yvbcEVk7H7wfhcFF1l5BVXTb
 yeaHKObmvNjzu7/30bwFDiHXa6Q/reXsBc69wQMcxo8qXUr6mpN0r0nk0pugbkzCUE/dwaj5/UB
 JWwotcAODcrzsYmqPOhDqCB9pQSU3p2v7oHnUZ+N+61RhkLAkLEB3uPxOTRi2uYnp8AC5RSJVko
 2VA+aqaluN/Tsex8r+BdxhCLozqSZY4G9uK5fVtnZck7A1s28V4i5aAX150YeAsv1lbu0icrMd6
 wZbKB55nEbwgw0ku5q+zvXrAEofYXkm6rCkV+onxuQppvaRln0zEf50tzs0hA4/2xiwL9CpgF/c
 Gy1y5itFy8KEVPg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Currently, every name is walked twice. verify_dirent_name() looks for a
'/' with memchr() and then the actor copies the name with memcpy().
Names are short and the two calls cost more than the work they do.

Add copy_dirent_name() which copies a name a word at a time and looks
for a '/' in the words it copies. A bad name is only noticed once some
of it is in the buffer now. So the actors only advance once the name
has been copied and an entry with a bad name is never reported, same as
before. verify_dirent_name() only has the length left to check and
becomes verify_dirent_namelen().

Listing a directory with 200000 entries takes 7% less time on ext4 and
btrfs, 13% less on FUSE and 18% less on xfs. A million entries on tmpfs
take 10% less.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 123 +++++++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 94 insertions(+), 29 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index c60efeebfdb8..70fc375b0269 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -22,6 +22,9 @@
 #include <linux/compat.h>
 #include <linux/uaccess.h>
 #include <linux/sizes.h>
+#include <linux/unaligned.h>
+
+#include <asm/word-at-a-time.h>
 
 #define dirent_size(dirent, len) offsetof(typeof(*(dirent)), d_name[len])
 
@@ -111,6 +114,46 @@ int iterate_dir(struct file *file, struct dir_context *ctx)
 }
 EXPORT_SYMBOL(iterate_dir);
 
+/*
+ * Names are short and there is one per entry. Copy them inline and look for
+ * a '/' on the way, so that a name is only walked once.
+ */
+static __always_inline bool copy_dirent_name(char *dst, const char *src,
+					     unsigned int len)
+{
+	const struct word_at_a_time constants = WORD_AT_A_TIME_CONSTANTS;
+	unsigned long word, bits, slash = 0;
+
+	while (len >= sizeof(unsigned long)) {
+		word = get_unaligned((const unsigned long *)src);
+		put_unaligned(word, (unsigned long *)dst);
+		slash |= has_zero(word ^ REPEAT_BYTE('/'), &bits, &constants);
+		dst += sizeof(unsigned long);
+		src += sizeof(unsigned long);
+		len -= sizeof(unsigned long);
+	}
+	/* The bytes above a short word are zero and so not a '/'. */
+	if (len & sizeof(u32)) {
+		word = get_unaligned((const u32 *)src);
+		put_unaligned(word, (u32 *)dst);
+		slash |= has_zero(word ^ REPEAT_BYTE('/'), &bits, &constants);
+		dst += sizeof(u32);
+		src += sizeof(u32);
+	}
+	if (len & sizeof(u16)) {
+		word = get_unaligned((const u16 *)src);
+		put_unaligned(word, (u16 *)dst);
+		slash |= has_zero(word ^ REPEAT_BYTE('/'), &bits, &constants);
+		dst += sizeof(u16);
+		src += sizeof(u16);
+	}
+	if (len & sizeof(u8)) {
+		*dst = *src;
+		slash |= *src == '/';
+	}
+	return !slash;
+}
+
 /*
  * POSIX says that a dirent name cannot contain NULL or a '/'.
  *
@@ -139,13 +182,14 @@ EXPORT_SYMBOL(iterate_dir);
  * Note the PATH_MAX check - it's arbitrary but the real
  * kernel limit on a possible path component, not NAME_MAX,
  * which is the technical standard limit.
+ *
+ * The length is checked before anything is written. The '/' is
+ * looked for by copy_dirent_name() while it copies the name.
  */
-static int verify_dirent_name(const char *name, int len)
+static int verify_dirent_namelen(int len)
 {
 	if (len <= 0 || len >= PATH_MAX)
 		return -EIO;
-	if (memchr(name, '/', len))
-		return -EIO;
 	return 0;
 }
 
@@ -183,7 +227,7 @@ static bool fillonedir(struct dir_context *ctx, const char *name, int namlen,
 
 	if (buf->result)
 		return false;
-	buf->result = verify_dirent_name(name, namlen);
+	buf->result = verify_dirent_namelen(namlen);
 	if (buf->result)
 		return false;
 	d_ino = ino;
@@ -191,15 +235,18 @@ static bool fillonedir(struct dir_context *ctx, const char *name, int namlen,
 		buf->result = -EOVERFLOW;
 		return false;
 	}
-	buf->result++;
 	dirent = buf->dirent;
 	*dirent = (struct old_linux_dirent) {
 		.d_ino = d_ino,
 		.d_offset = offset,
 		.d_namlen = namlen,
 	};
-	memcpy(dirent->d_name, name, namlen);
+	if (unlikely(!copy_dirent_name(dirent->d_name, name, namlen))) {
+		buf->result = -EIO;
+		return false;
+	}
 	dirent->d_name[namlen] = 0;
+	buf->result++;
 	return true;
 }
 
@@ -211,7 +258,7 @@ SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 	if (fd_empty(f))
 		return -EBADF;
 
-	/* verify_dirent_name() limits the name to PATH_MAX - 1 */
+	/* verify_dirent_namelen() limits the name to PATH_MAX - 1 */
 	struct old_linux_dirent *kbuf __free(kfree) =
 		kmalloc(dirent_size(kbuf, PATH_MAX), GFP_KERNEL);
 	if (!kbuf)
@@ -331,7 +378,7 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
 	d_type &= S_DT_MASK;
 
-	buf->error = verify_dirent_name(name, namlen);
+	buf->error = verify_dirent_namelen(namlen);
 	if (unlikely(buf->error))
 		return false;
 	buf->error = -EINVAL;	/* only used if we fail.. */
@@ -354,21 +401,26 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
 	/* This might be 'dirent->d_off', but if so it will get overwritten */
 	prev->d_off = offset;
 
-	// Clear the padding and update for the next entry
+	// Clear the padding
 	void *end = (void *)dirent + reclen;
 	memset(end - sizeof(long), 0, sizeof(long));
-	buf->curr = end;
-	buf->prev = dirent;
-	ctx->count -= reclen;
 
 	*dirent = (struct linux_dirent) {
 		.d_ino = d_ino,
 		.d_reclen = reclen,
 	};
-	memcpy(dirent->d_name, name, namlen);
+	if (unlikely(!copy_dirent_name(dirent->d_name, name, namlen))) {
+		buf->error = -EIO;
+		return false;
+	}
 	// d_type is the last byte, so the NUL can be before the cleared word
 	dirent->d_name[namlen] = 0;
 	*(char *)(end - 1) = d_type;
+
+	// Update for the next entry
+	buf->curr = end;
+	buf->prev = dirent;
+	ctx->count -= reclen;
 	return true;
 }
 
@@ -396,7 +448,7 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
 	d_type &= S_DT_MASK;
 
-	buf->error = verify_dirent_name(name, namlen);
+	buf->error = verify_dirent_namelen(namlen);
 	if (unlikely(buf->error))
 		return false;
 	buf->error = -EINVAL;	/* only used if we fail.. */
@@ -414,12 +466,9 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	/* This might be 'dirent->d_off', but if so it will get overwritten */
 	prev->d_off = offset;
 
-	// Clear the padding and update for the next entry
+	// Clear the padding
 	void *end = (void *)dirent + reclen;
 	memset(end - sizeof(u64), 0, sizeof(u64));
-	buf->curr = end;
-	buf->prev = dirent;
-	ctx->count -= reclen;
 
 	// Use a structure initializer to clear and padding
 	// inside 'struct linux_dirent64'
@@ -428,7 +477,15 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 		.d_reclen = reclen,
 		.d_type = d_type,
 	};
-	memcpy(dirent->d_name, name, namlen);
+	if (unlikely(!copy_dirent_name(dirent->d_name, name, namlen))) {
+		buf->error = -EIO;
+		return false;
+	}
+
+	// Update for the next entry
+	buf->curr = end;
+	buf->prev = dirent;
+	ctx->count -= reclen;
 	return true;
 }
 
@@ -470,7 +527,7 @@ static bool compat_fillonedir(struct dir_context *ctx, const char *name,
 
 	if (buf->result)
 		return false;
-	buf->result = verify_dirent_name(name, namlen);
+	buf->result = verify_dirent_namelen(namlen);
 	if (buf->result)
 		return false;
 	d_ino = ino;
@@ -478,15 +535,18 @@ static bool compat_fillonedir(struct dir_context *ctx, const char *name,
 		buf->result = -EOVERFLOW;
 		return false;
 	}
-	buf->result++;
 	dirent = buf->dirent;
 	*dirent = (struct compat_old_linux_dirent) {
 		.d_ino = d_ino,
 		.d_offset = offset,
 		.d_namlen = namlen,
 	};
-	memcpy(dirent->d_name, name, namlen);
+	if (unlikely(!copy_dirent_name(dirent->d_name, name, namlen))) {
+		buf->result = -EIO;
+		return false;
+	}
 	dirent->d_name[namlen] = 0;
+	buf->result++;
 	return true;
 }
 
@@ -498,7 +558,7 @@ COMPAT_SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 	if (fd_empty(f))
 		return -EBADF;
 
-	/* verify_dirent_name() limits the name to PATH_MAX - 1 */
+	/* verify_dirent_namelen() limits the name to PATH_MAX - 1 */
 	struct compat_old_linux_dirent *kbuf __free(kfree) =
 		kmalloc(dirent_size(kbuf, PATH_MAX), GFP_KERNEL);
 	if (!kbuf)
@@ -541,7 +601,7 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
 	BUILD_BUG_ON(FILLDIR_FLAG_NOINTR & S_DT_MASK);
 	d_type &= S_DT_MASK;
 
-	buf->error = verify_dirent_name(name, namlen);
+	buf->error = verify_dirent_namelen(namlen);
 	if (unlikely(buf->error))
 		return false;
 	buf->error = -EINVAL;	/* only used if we fail.. */
@@ -564,21 +624,26 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
 	/* This might be 'dirent->d_off', but if so it will get overwritten */
 	prev->d_off = offset;
 
-	// Clear the padding and update for the next entry
+	// Clear the padding
 	void *end = (void *)dirent + reclen;
 	memset(end - sizeof(compat_long_t), 0, sizeof(compat_long_t));
-	buf->curr = end;
-	buf->prev = dirent;
-	ctx->count -= reclen;
 
 	*dirent = (struct compat_linux_dirent) {
 		.d_ino = d_ino,
 		.d_reclen = reclen,
 	};
-	memcpy(dirent->d_name, name, namlen);
+	if (unlikely(!copy_dirent_name(dirent->d_name, name, namlen))) {
+		buf->error = -EIO;
+		return false;
+	}
 	// d_type is the last byte, so the NUL can be before the cleared word
 	dirent->d_name[namlen] = 0;
 	*(char *)(end - 1) = d_type;
+
+	// Update for the next entry
+	buf->curr = end;
+	buf->prev = dirent;
+	ctx->count -= reclen;
 	return true;
 }
 

-- 
2.53.0

