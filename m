Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911391;
	b=V+4hbHyhm9xlmVETtv6esFN00OmPTpGbsYTgslLleBxRd4xMjUHrDpYPaoynIh5kbTuD
	 iH5c0AJaG+2kuX2ueencOrWRIuNBaILEOJqk3rD0ZAVmhFrSqXJ7EtqU7DBNPz0uxvjHr
	 Cp7kfEg9CvBo+BN2sprot5DZg1HQW1IoHfLa4y6PowOBgxtKRxilXOQ0t8cZCk3B0PIEu
	 NKDdpQIlnwHEGp+JeV1LqeVtcYxfr+wkhjrzctopTXCnev5DNe+I2UTSuRS/fNG4mu9rk
	 tZZfrHXs2/bUCQmiYl0c3kE/L9K3QUt0A2FjNXX6exk7V/f2/Fd+AxSG9MAwJtOvFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911391;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vAQu4C3Q2uQIUflraUyL9KHtM73Ri97f+MuPdhN91Wo=;
	b=q+WTUbVzyDuv94Y9QuYV09/LZj1Aw/JXLPkzT0EwJ4XI0SxoT4uEcSjq1W42ITSLCH6j
	 iCggAb4zB3GSSZFBd76RFXru2gk8nar/+41Bd0VG4Cj7QlmEpmJa3SFoa1u6lpMpXe/T9
	 sFVxT0Xxq72XYZQzr5JM7GJyUiHDq8KINLaZCIcNbJXnHC8sb/C+6lEqgkmD9s394f9Dz
	 V23JlgUVi1ryy08iOylZSKdPPnkuRgcscrLCBcfuuInO0JEpvG4J09z8dkSnGbkF/BEx6
	 NrhBBSOuXESxvbQL8SJdYkKzQ04DPb7G+G+v4P/PxB8UEzQc2OmLWJKB+gyUotWDhGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMpKTWlQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3417606A338
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMpKTWlQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40E7E1F00936;
	Thu, 10 Dec 2026 14:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911390;
	bh=vAQu4C3Q2uQIUflraUyL9KHtM73Ri97f+MuPdhN91Wo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QMpKTWlQQI5LfZFuh2eymyVnV8JUtITKPJeyRZSL5auwoEYex1fqkIO034FC0kz0v
	 wtlLq7RPn19kg9zKm82dCO/SN6nIDno1vMaogckDEkJRFsJgK+zIVEA9cgmURAv2gz
	 Ct782bt70Dd3Rssr+Ute8P91/LVdRySpHHBLCpyiVTc219/uMGfv69uULwCLBvto+v
	 /7kPrxiT1ulxJ5Rx8zko7MHKEkzEr17owyepzqTagNMQUM/q8XGe2PjTYsugyThV50
	 MmQ7ZYJhJ7TEjyb2kVFe3q7MWJ/DK3JSLjfD9yYp04Xqj1Cfqhmm4iBKIGBxUHCTJ9
	 kq31A1vDYVadQ==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:25 +0100
Subject: [PATCH 11/32] readdir: don't truncate getdents to a page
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-11-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5336; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ufl85WjqdHh7a43dQQJchD1HFM1Lnowf5kO31m7FYrs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDhNo0oxdeF7scxMbPVTllObXycqqJVrDvjD
 SFtmwQbM7OJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw4QAKCRCOsFbVPuyx
 LaKbEACxcSsqPM9dxUjZT+f0y1B2XNzXJkmwT0SPzAObmksyS21MSnhYFFlaplzDEWu+iH5rw1J
 c+XiHr7J8BYYWWrpppvX0MuXPx8sJlyRP8ObAQYeeYxg08n0amWNNjshBllDHjDbdre7EBUqta7
 DDxT1P60PNcZF3YU9ZkeexNz4AZ/YM7CI2LCLrvHodJV7p2/rsz5Bgtovb1jmRwsHLD1ZH/X3RL
 qoUyc9DXSdcAvvijVjNx999of450YvkP0V//nhXv0rzm1ZP26itS4LcjhjDF+gBnK4Q/OoFWbcz
 ZTR1fMnujadHIyC+efU6Bkbpkz2L3Ory9Pbw0rJUeRPw73AHO1js9dUQIB9j/YzkQ2wQRWeFU4X
 +X4fnpX/tTnvbAwdy+7QkdnvrohAzCF3B84nXea3+WH7tcqSs+CfGSkWaHmwjJ0ZXsDKIGNBBME
 rj1sZbrQXMFdKeEbcyHpx/aL0jgLW6BxvYH2S3CW7hncy2xh+SMCegAoUcFQIfuu5z2cVrSmifO
 S0UyitSVbVH0pIKZwqMO2hYm6hm9yr/q+QhpbEjqAVBejyBI2AxEc6K+WxBPKBGS6WgRjQRWj0T
 On/C0ymG0F8mqkEfmWr9+neqIHQqBdlFI26Xnq1mvFrypOPDQ63hyvMk1nrfx1MHQ0WipcpE+IY
 9f8QcD8+40LvkOg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The kernel buffer is a page so a getdents call returns at most a page
of entries however large the caller's buffer is. glibc reads with 32k.
A listing takes eight calls now where it took one. FUSE sizes its
requests from the room the caller has and sends 1564 READDIR requests
for 200000 entries where it sent 197.

So make the buffer as large as what the caller reads with, up to 32k.
If the caller's buffer is larger go around again for as long as the
kernel buffer was what stopped the filesystem. Signals are checked
before each pass.

Listing a directory with getdents64() and a 32k buffer against
mainline:

                            a page       32k
  tmpfs   1M entries          -1%       -6%
  ext4    200k entries        +1%       -2%
  xfs     200k entries       +22%       -5%
  btrfs   200k entries       +55%       -4%
  FUSE    200k entries       +50%       -6%

FUSE returns after a single request unless it has the directory cached.
So a caller that reads with more than 32k gets at most 32k per call
there.

A small directory pays for the larger allocation though. An empty one
takes 50% longer than on mainline where it was 8% with a page, and 94%
instead of 20% with init_on_alloc. A later patch gets part of that back
by not asking the filesystem again at the end of a directory.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/readdir.c | 67 +++++++++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 46 insertions(+), 21 deletions(-)

diff --git a/fs/readdir.c b/fs/readdir.c
index cec2197ad569..c60efeebfdb8 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -21,6 +21,7 @@
 #include <linux/unistd.h>
 #include <linux/compat.h>
 #include <linux/uaccess.h>
+#include <linux/sizes.h>
 
 #define dirent_size(dirent, len) offsetof(typeof(*(dirent)), d_name[len])
 
@@ -236,13 +237,17 @@ SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 
 #endif /* __ARCH_WANT_OLD_READDIR */
 
-#define GETDENTS_BUFSIZE PAGE_SIZE
+/* What glibc reads at a time. The entry with the longest name has to fit. */
+#define GETDENTS_BUFSIZE	SZ_32K
+static_assert(GETDENTS_BUFSIZE >=
+	      ALIGN(sizeof(struct linux_dirent64) + PATH_MAX, sizeof(u64)));
 
 /* What a call of the getdents family collects its entries in. */
 struct getdents_buf {
 	struct dir_context ctx;
 	void *curr;	/* where the next entry goes */
 	void *prev;	/* the last entry, @curr if there is none */
+	int need;	/* size of the entry that didn't fit anymore */
 	int error;
 };
 
@@ -260,33 +265,47 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 		.ctx.actor = actor,
 		.ctx.dt_flags_mask = FILLDIR_FLAG_NOINTR,
 	};
-	int error;
+	int len, left, size, copied = 0, error;
 
 	if (fd_empty(f))
 		return -EBADF;
 
-	if (count > GETDENTS_BUFSIZE)
-		count = GETDENTS_BUFSIZE;
-	kbuf = kmalloc(count, GFP_KERNEL);
+	left = min_t(unsigned int, count, INT_MAX);
+	size = min(left, GETDENTS_BUFSIZE);
+	kbuf = kmalloc(size, GFP_KERNEL);
 	if (!kbuf)
 		return -ENOMEM;
 
-	buf.ctx.count = count;
-	buf.curr = kbuf;
-	buf.prev = kbuf;
+	for (;;) {
+		buf.curr = kbuf;
+		buf.prev = kbuf;
+		buf.need = 0;
+		buf.error = 0;
+		buf.ctx.count = min(left, size);
 
-	error = iterate_dir(fd_file(f), &buf.ctx);
-	if (error >= 0)
-		error = buf.error;
+		error = iterate_dir(fd_file(f), &buf.ctx);
+		if (error >= 0)
+			error = buf.error;
+		len = buf.curr - kbuf;
+		if (!len)
+			break;
 
-	count -= buf.ctx.count;
-	if (!count)
-		return error;
+		set_off(buf.prev, buf.ctx.pos);
+		/* These entries are gone, don't report the ones before. */
+		if (copy_to_user(dirent + copied, kbuf, len))
+			return -EFAULT;
+		copied += len;
+		left -= len;
 
-	set_off(buf.prev, buf.ctx.pos);
-	if (copy_to_user(dirent, kbuf, count))
-		return -EFAULT;
-	return count;
+		/* Go on if @kbuf was full and the caller has room for the entry. */
+		if (!buf.need || buf.need > left)
+			break;
+		if (signal_pending(current))
+			break;
+	}
+	if (copied)
+		return copied;
+	return error;
 }
 
 /*
@@ -316,8 +335,10 @@ static bool filldir(struct dir_context *ctx, const char *name, int namlen,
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
@@ -379,8 +400,10 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	if (unlikely(buf->error))
 		return false;
 	buf->error = -EINVAL;	/* only used if we fail.. */
-	if (reclen > ctx->count)
+	if (reclen > ctx->count) {
+		buf->need = reclen;
 		return false;
+	}
 
 	dirent = buf->curr;
 	prev = buf->prev;
@@ -522,8 +545,10 @@ static bool compat_filldir(struct dir_context *ctx, const char *name, int namlen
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

-- 
2.53.0

