Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911412;
	b=075TAN3q8b5/vqMrmoff4eOl9Dquk/Ubawzl3F1t0nGB2omh5uZ9gPyRz+WnnCyGwIfx
	 pyw/Z4tsNaa7okWQuMqPyn2bVgyw7Q3BOg7C1tUuUQ0EIARtpQmIzqaM+iJnJK1qNfnsW
	 i9loXxP6B4KeE8jDu3Nt9aeeEgWtzH2x9JkL1ukKqX/x1T9Y6iSUfc8Rw9wmhkslJbJWR
	 v/XvDmUnhogVkguvrmhpGHfrI5ynB1/TyROo3yzGl81W1qDENTTMBDWLUlPO9S31zf76x
	 AvkcHktlaiVEO2y0VQu7cKE5XqPBC5WJzPkso4HKbwUxYulx8J1HeRN5n37+c4P8tIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911412;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RJB2EgMCjwCLGvjrklzMK3MUg4umpfzvdz7WdAeBNcE=;
	b=cwzibXYwi7yTvS62cXpbYnEX1dENoWCoInX7PBYt6ss2wf88cupXqlG4nPU/XJ1FJMe+
	 /94g62sOQu+ePuUBcVVz2ytEn8VG0lzrus9hl78O0O8VivhB1a4Nx/V/sq1L0vwc4KJ11
	 BYdtoitaNBwaNL9Eas5JYzJs2619WeAZKIXXwiwQJSOfpRSy+9hREHboE0frlEi9SDtvV
	 J9Z75x5/SxeJQEbVO/xhxceRCDIsoIFZQ0Dl074QenEx+3U8lb2G4WQLVDoKNsMTdnyki
	 0mCDC6V4+XGyeYM3UD+eSJ2AJrej3hrigfjLvNBxJgmhJ9rXW3KO1gGbTELSFssnk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCygPcYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2AA606A32E
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCygPcYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D261F00A11;
	Thu, 10 Dec 2026 14:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911412;
	bh=RJB2EgMCjwCLGvjrklzMK3MUg4umpfzvdz7WdAeBNcE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CCygPcYe7jhZggw2LYFaXj1W35UXF3ZIDahxkhEfXUYk3ac6Wo8cbeVLdieM/8hxS
	 ZAxYN1+8LQvT8DExqSSzn+3HxZB/K6O7MKjIvETob9sYMA3s1Z6VAPMggkRlbWOPvM
	 VIRZqCHw0hIIPhg0GRdSNF10OZI93Hg9xbCkzMPHbRHxBhxO79+bVtjb0oDIMtDEcW
	 PvUYG0gIPEhTw+0rP/nKUICEeHrKUSN1N4qbcoPXC3KWCzJDoAWL1rWB7BTT+Zmi32
	 9eou4tuB4U157qiHNXC4fC/u1vscbzMlekgP1AJDY0QhQET+c8Q0l/e4S9A1wH4vz2
	 cJVvCx2MB5aWA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:37 +0100
Subject: [PATCH 23/32] libfs: mark a directory when it has ended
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-23-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1973; i=brauner@kernel.org;
 h=from:subject:message-id; bh=1kuV45E1qkBaBqzwiTuVBXb2BGtX9if9gOiE75PVGeA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrD1uoyW+ubwQewylq7O349NjPKYDCGgwC9nd
 GwTI3qo0S+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw9QAKCRCOsFbVPuyx
 Lau6D/sGmajHf2ZB0rDSXnPazV1Uiv/UcL2M7uoRCn8CICY85bdn7lnZVa4i3VsCT0ZwvUiD7Y6
 vRQgCV3zRA8ABVIG1JjOythyyXEp4NqIo9TB3/hDMIUXpt4F+jZBU4eLqCzj1FpJfRkwxz70Gfp
 oLyOEsjdIxnlMcr6euN+aMasSYVnZ2D8XHtbrc2GhlthpsZGg7+XU5EOrp0EHNKF4ntxV5ss8m3
 QWFC8ucGZpyZf2z6HU1s7AEMn2DuW5WaB/cFHMDQzkRWYpsMqchDD75I5NvMhdhjtzQGwUpfmyX
 6cS5mjCw5Jz1/u+5GOSQxz/HSNW0QjQn+xtSeKWuWyOy60XhnVsR2KDuwWy3oO05gkVHnTT8jHd
 1hF5W+vO0WrFT4acsEJjbjbRGrZU8kk/mFKeCrIzdOOgnzQiOy0RiYQC6/EmbV82gs5QbH95pB6
 3Oj91Xp/7AUAkwMNagABYKJbNfYIA+JJ2NL4/5FQ6A3j37bDhxt5i0NohHEET5jxtRrzALlXMGf
 C3w0aOTmUflVg5c1kVe/V7V9I+bwozSCxsdJ/a+GMZ4lAo5AeKtoo4mdoSJX2d0qFBBTjtDshLO
 jGDy4XOJmhEG8h6OOBamFVGFHIujeFQGzWMzyCx9YdGZtBysH58YaBOnNF9GovrjBYyckcq2RPS
 BqhZU2hTY19LyDw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

dcache_readdir() has nothing left once the cursor has no next entry and
offset_readdir() once the position is at or past DIR_OFFSET_EOD. Set
ctx->eof there and let simple_dir_operations and
simple_offset_dir_operations opt in with FOP_DIR_EOF.

Neither hands out INT_MAX and both llseek implementations accept it.
dcache_dir_lseek() walks the cursor past the last entry for it and
offset_dir_llseek() goes up to LONG_MAX.

tmpfs parks a directory at DIR_OFFSET_EOD, which is INT_MAX, so nothing
changes there. A dcache_readdir() directory used to end at the number
of its entries and ends at INT_MAX now.

The places are from Linus' test patch (cf. [1]).

[1]: https://lore.kernel.org/gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/libfs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/libfs.c b/fs/libfs.c
index 46e0205154e7..a3bd55ac9ff9 100644
--- a/fs/libfs.c
+++ b/fs/libfs.c
@@ -216,6 +216,7 @@ int dcache_readdir(struct file *file, struct dir_context *ctx)
 	spin_unlock(&dentry->d_lock);
 	dput(next);
 
+	ctx->eof = !next;
 	return 0;
 }
 EXPORT_SYMBOL(dcache_readdir);
@@ -227,6 +228,7 @@ ssize_t generic_read_dir(struct file *filp, char __user *buf, size_t siz, loff_t
 EXPORT_SYMBOL(generic_read_dir);
 
 const struct file_operations simple_dir_operations = {
+	.fop_flags	= FOP_DIR_EOF,
 	.open		= dcache_dir_open,
 	.release	= dcache_dir_close,
 	.llseek		= dcache_dir_lseek,
@@ -532,10 +534,12 @@ static int offset_readdir(struct file *file, struct dir_context *ctx)
 		return 0;
 	if (ctx->pos < DIR_OFFSET_EOD)
 		offset_iterate_dir(file, ctx);
+	ctx->eof = ctx->pos >= DIR_OFFSET_EOD;
 	return 0;
 }
 
 const struct file_operations simple_offset_dir_operations = {
+	.fop_flags	= FOP_DIR_EOF,
 	.llseek		= offset_dir_llseek,
 	.iterate_shared	= offset_readdir,
 	.read		= generic_read_dir,

-- 
2.53.0

