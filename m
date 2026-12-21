Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892166;
	b=NrzqDdJLcw7ZshQam7owGUOIl+T8Rj4wwhlaZ9dir6mfOJImU9kxGX/2Zw6eYG06FqBt
	 wwAusLs/qfrezS+S4puYoqTgk9ykeeZ66Aij/lTDsMS7QyPGVsRG1dQZJhw+CnVQ6swuz
	 5lNjitNJXHPjQ/U0H5i5e7dnMRXKNXUGy40sJ7RpBrt0YyoAO3Uj409IvHOIMF2MvBVs3
	 pYT90H76mEZd3upz5EbyC2bVdXaea4afA2+MFdU/kLxBWnrp9o6FcvuMSepaDUF9mtdBY
	 sdJJCjl79bvrNBIsmyVMPxfTm2FLQXGKKMxHtKyqp6Cqgdq/3vnQ5cyUlVbexWips1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892166;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hdhU+3VFHH6UXBRhPasSGArdwPQwKVX8tpy1jyERDSQ=;
	b=bQ3shxEWJgz8ubqHq9M5ZIhZBYpyYL98Wc4XfWh3ED8CpqlI2WeMCrHnBnNfMDucig5w
	 YrW1aqGA9ZIXiU3JfFsCD5X4IEDJb5U74TRTMazUUeTnbW+KYSg5iSyqV0n4sYAbAl0k6
	 mRyHOU/I5HwSnFAK+3naOi2VUp46f4OtJM5LK0H0j/0q78/FAUUVZ7AxR43WiM1zRfApJ
	 FaqalFK92PHzrQwneVg8vuFubA+iyD3/TGGizRHpA/BJb3DswitUuk3a+oCT+8iWQP+A8
	 sTzGkDDs7yAZjE6if5J5E8OuuQUG0Fnv5mQh/LJdI6yyqmopVPnb/zM0fc9Ib2ELfwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru3zzyIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3781606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru3zzyIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D6901F000DE;
	Mon, 21 Dec 2026 22:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892166;
	bh=hdhU+3VFHH6UXBRhPasSGArdwPQwKVX8tpy1jyERDSQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ru3zzyIxN3YlmMJb9QcLn5rHrGXBRFzuF9qZhU2Dtryjhk/pX19EKvrH7MMNrQ707
	 gAuYl9CdlvVVba31TxLlwmG07D8C2bsSL/1t0khdFjDYfMO1dOcgrTnfbwVFOqKfh9
	 ZXUwezKkQFhsq1hzafuhSiPHnePiNddfe2RYQV03adxwaLukHwyQIJAy5LiFEtYMHH
	 AXG4e2NdlF4KLPaLCsUFn9Lcyc25e/oevbke5PmiaceT5h8v18z2INp9IBrcu2yjN8
	 nCrbezw4hnykAo2hyD02QpE18vzbYRXca+zI1J8vEB/oLpHVmX61iHHniiXbuM4GAr
	 eQOBnMaoD1ovw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:30 +0100
Subject: [PATCH RFC 11/30] dcache: remove d_time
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
Message-Id: <20261221-work-dentry-atomic-v1-11-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2614; i=brauner@kernel.org;
 h=from:subject:message-id; bh=D80Z/oXjOVO1xzGiKvNpy21Vjt+uhq/zYMUKxKFxF0E=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKaf7rJwTW8MYXJiPduIfceC2IcasTU7WR5J9P
 YwxO5yGSD6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn+wAKCRCOsFbVPuyx
 LWQDD/9cMOOpqJ3BdOys+7CJeIv3IaHt3sUPO+rx4rj/wgGlIXsyDO+hmUBbe79ubqNwpW0DIUT
 kgOIjAzC+yWue/odtzopE+Z5jvTMQfoDEEKI72ca8JpoBO2vW/Gy3/lpbW6CPJASNtduq7AA987
 vsdv6/0d0hfq4t8HyDel1w1idqQJayjFRpZqJ4xegWOc91itqTg7pU7sXsRtKv67gt3jyz3vMSx
 AhuQthQI0QJNlwvX3x2QNpyKidBsk/+N1aFnciUwQMH5tobfwGLPRb+d+fFOrdJEE96RJAiDDhu
 DzBJX9TQzU3Bj3n4YwZgQjeSwqqDJjstbSPMWAUcKe+CKSWGFa5QdmFrrHJqkAtf55Ge+CK2SB6
 FH7pi65TSW92Gb+V8vdO7daYTmvIDLMp4p3+fzUbsU1MFEisp1cWmxLNPTNyRS7drSJ70RDpoUJ
 gmdQJSqvfWZMpz/HAp+fpOTxoVRAchScRhR2MOZv4sgc6J8klmg60u4T634pYaiw5yhRi9se1rN
 90N7XFd0JICUWs6HqI/+HQyNhOoPR4K98ZE/A/b8s4/L8J6dGgsfljVPtwOC9pAPtUzpAt7vGIK
 cgnL+YFINSLbEH37xG+uiPt+YKt5Gl0GgL6q/8s3Nmm3wGe1r39wUty03TZmrfyXw+fTDYNnc1E
 hFgbeZkkT6gCVfg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The VFS doesn't look at d_time. It is a second private field for
filesystems next to d_fsdata. Now that kernfs, vboxsf, and nfs keep what
they had in there in d_fsdata nobody uses it anymore. Remove it.

We try to keep struct dentry aligned on 64 byte cachelines so the inline
name gets the 8 bytes for now. On 64 bit it goes from 40 to 48 bytes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/filesystems/porting.rst | 8 ++++++++
 include/linux/dcache.h                | 9 ++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/Documentation/filesystems/porting.rst b/Documentation/filesystems/porting.rst
index e50cd974be68..634ca9fdaaa5 100644
--- a/Documentation/filesystems/porting.rst
+++ b/Documentation/filesystems/porting.rst
@@ -1556,3 +1556,11 @@ the block device is still flushed, so the filesystem decides what its
 writeback still writes. Without a journal refusing only the inodes while
 the data and the bitmaps go out loses data. A remount to read-only must not
 mark the filesystem clean in that state.
+
+---
+
+**mandatory**
+
+->d_time is gone.  A filesystem that kept something for ->d_revalidate() in
+it, a timestamp or a verifier, keeps it in ->d_fsdata or in what ->d_fsdata
+points to.
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index bcd46719c73e..8e132a1383c7 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -71,12 +71,12 @@ extern const struct qstr dotdot_name;
  * large memory footprint increase).
  */
 #ifdef CONFIG_64BIT
-# define DNAME_INLINE_WORDS 5 /* 192 bytes */
+# define DNAME_INLINE_WORDS 6 /* 192 bytes */
 #else
 # ifdef CONFIG_SMP
-#  define DNAME_INLINE_WORDS 9 /* 128 bytes */
+#  define DNAME_INLINE_WORDS 10 /* 128 bytes */
 # else
-#  define DNAME_INLINE_WORDS 11 /* 128 bytes */
+#  define DNAME_INLINE_WORDS 12 /* 128 bytes */
 # endif
 #endif
 
@@ -104,12 +104,11 @@ struct dentry {
 	struct inode *d_inode;		/* Where the name belongs to - NULL is
 					 * negative */
 	union shortname_store d_shortname;
-	/* --- cacheline 1 boundary (64 bytes) was 32 bytes ago --- */
+	/* --- cacheline 1 boundary (64 bytes) was 40 bytes ago --- */
 
 	/* Ref lookup also touches following */
 	const struct dentry_operations *d_op;
 	struct super_block *d_sb;	/* The root of the dentry tree */
-	unsigned long d_time;		/* used by d_revalidate */
 	void *d_fsdata;			/* fs-specific data */
 	/* --- cacheline 2 boundary (128 bytes) --- */
 	struct lockref d_lockref;	/* per-dentry lock and refcount

-- 
2.53.0

