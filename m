Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911397;
	b=1CoSPuxRhMcZuWLPJPBXmv/fDyQdiTJ+/Ppw6xm8UQ8VUxCU65/4QzDDDb+qzDDTOJt3
	 HgWEPNGoXTbOId2OEy7UWEwjTNESfcJH+Sk+koVJg33pJ0rGqjmEsM3SYJzgeodD30FM4
	 bGIkJtvudj7h1vWcEdkRxHG3XlASkKfBbQ9mi+dux1r9U5XPjPbXVd1+qE3JuBZFrX0Sm
	 61zFyKTA6NUNk1bJqvwIVmw4YSgaryU6M2cE3k7GAXTj+uCqlCV4D/as1hHqk52LIww9L
	 PPa+eHCJAlFNxUCHrnkwOaUedMONHmwFXzzR0zUq5lzjUjrS/h39uB7Jn49eW0eAPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911397;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eGd9TDX8ZZFMzJmuplmdrpJ/fdy7mSZgD1KnfnOsfe4=;
	b=FfK2NYB2a8oyu7QoKPePE6Jlfhr0ODF+4r8aG9oODiO1HSRGtlj6Nk9uLzQFohyYmdNG
	 4rmwJxPl9oJtEsPC5hEO+IL6Z05mugsWVeFeiZe9Lli8OUFn/S0ayfNlgIMdq9UxWKoMv
	 ckDxaFPRNLNx4VLGVyKOJXs4ZNpdtglPDgLoz/oIknE/DZFTTq8wcwq0YMwy2YQ30RXLg
	 fcT05U9suxygX/pwZMCQ/kFVp4e5Iu/NVumBcDr5ktQQEohY82P2iVxhpufn67iEDQkTr
	 0/vxgxezb9V8oCgBBvz9uVaFie22KuNCk8fuw98koprsz/LQHWnd5ybneu0rIU5kryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8ralJFn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2BA606A68E
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8ralJFn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625E21F00A07;
	Thu, 10 Dec 2026 14:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911397;
	bh=eGd9TDX8ZZFMzJmuplmdrpJ/fdy7mSZgD1KnfnOsfe4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N8ralJFnCKG7JxhTm/TLBIfdlehgEOLnYRENeVfzx+7+c1mGQyssHg5M+ENT9j5VL
	 BiBBbXVLiXhWrWLfJvPBvlMqn8tQTONtj4GcwmxERTOzqtbB6rqBQzO9dWiZ10l+/F
	 36w8SNXyKXHJ+ACookMpuswgSSKldvWCtNJp9UdsrV3ZnlwebbuOeBVnQrJI7Jrd6W
	 /Cgj4En6wMpvdf9P/vHb0epgd7RSboCVji2p5zOaYwcqTi2yAAvQ+swyAZsXgWsIZD
	 IIU+Qo1IhgK042aFvDtXYO+/iyn3xyYq8r7HPoBqmzZkr1O643mbK8oLvvkwfLXfbF
	 Yks/+h9gSzcyA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:29 +0100
Subject: [PATCH 15/32] btrfs: don't buffer directory entries for actors
 that don't sleep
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-15-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1927; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xSS/IO8I10m0S0lEMzNQvo84zpWN3wQVRSwEvd4xmsQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDnGBxUqMbNgGPrPYzNBmTXa8yN0ArPlUxB+
 NoGu34IO3aJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw5wAKCRCOsFbVPuyx
 LeHzD/9Ag6ks+9RNhbXWOjr9r5FtpzwZVa01iKxWjyXOkNhNlFdsaFMsz10KYzmPXzFMujCFilN
 bQsZj+Fhffs2dtSfp2l+LD+ccDVntoTyyCEULznwBGGtid/6TbZEqneOUfcvLa+rT8kJ+eKBEQY
 J4EcGSRgfHXQ6uc897sGHxrY3czMtQPsTqiGEFu1827uCfjBJuF+qKvxCGZDv1ycC6dsgDUJNn8
 QSI1P94Pb8Om+vj6EcmHLb3SqwLSMgyc+tpGDqHtoqUvF/wSvi8fdXcTOvs1wVdvbaFN3Nbo1jr
 jDZ6GRpnZHxZZ573ibQfLM2LlRQHCZEfn4ug4N9r52H058yyNf/3JGAJM+tUzzYWk+PT6M25CJ2
 zzr26VefS9axciDz4ea1ekone5clIPvtcV7HZDN+8tXAIc0fqs63klOSDrSccofC5hdijxbgVz5
 vUua6Vlju/EFiBmgavdxVlysQ8mV0IPoehGx5GJGDg5S2CFqswWvZ9lfHrnoS0CKWkZCX68M3/4
 QZAtgUJT7k6/9hBJEIhMgfCUehOYITc68kbwiG8HJGKeY/5hp18TLC35Tzp/JPqfOMK5Df5XzrG
 Vm3733MdhqTs4oiF75b8tRjxUC6UUyhjzhkuBkxpJUTR0+aTgrIvtSmJ620RirFijs6V8UH/4oo
 17estvnr75FIQBg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Commit 23b5ec74943f ("btrfs: fix readdir deadlock with pagefault") made
readdir copy up to a page of entries into a buffer of its own and call
dir_emit() only after it released the path because dir_emit() could
take a page fault. That has a price:

- What the caller has no room for anymore is thrown away and read again
  by the next call.

- Every page of entries is another search.

The actors of the getdents family don't sleep anymore. So emit the
entries one by one with the path held for them. An actor that doesn't
keeps the buffer, e.g., overlayfs and ecryptfs allocate in theirs.

Listing a directory with 200000 entries takes 15% less time with a 32k
buffer and 43% less with a 4k buffer.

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

-- 
2.53.0

