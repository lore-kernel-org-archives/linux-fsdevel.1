Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911421;
	b=YFcxOplQFdoC8r3ushR2LKNw15uXnkAp+Etv4P5pj/g1UtKwY/pXxqKofXfhQPVnDAvM
	 1keIBbiRziRALdDhxooEjKzCVSvB/W8eNeZEkgf9+iuzxFStvXSZCy/xnk/6/7NFXSQY0
	 VbDB71Q9y1KzifIBFIAohIprVf64NufQSaWJoLT1ph2FSXLhuUn6l8lhEK1yKYnpP2Z7B
	 WninjJI01pvJTR2w2kysOS25tHZ65EMmnTKVeuLMpUMdxvIneE6i4hjPTPgnlp9r17T+r
	 vKoEQtbIDSDqACimRlI5Zc1ly86VsxFMtvQyIAr9WNijtnBxVbhdFxNVnJfScMlKlJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911421;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CT20MBsGm+hIR9w0CNTvdNmfkoAUeOQD+dag8U8GhPQ=;
	b=0X0ZmAeyuq0VDRvd8H/WE1iyYDg4YrjXm1DTli2iq/EyHMGTCHtxB3oejWQoWDm+fOok
	 krODRHl1TwB2e5hu5scmzTQUjzeN3SexI19rbKrcPDwjZlwMJVu6J3P97nfgeJNzhw9So
	 3A51rjAq1PbdTLL1S9ZEBB0biVwDs8uxYeJ5AeCGF7+o7gT5rBCS3SokJy1blK16fiTKt
	 m6Os0gfNGFWvdg3GXrJC1DVZNGvwpbAsnxHyIbJIzRkbeAuRyprhpoKb5kd3C3rca+PC1
	 G3dxnb9VeO1ewhgUOhUyDLUtHgLq5i1NCMJ30KeXc9RTmjLjWJpITHH6Ig1eDOB/7ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZ5tsEKc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31427606A335
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZ5tsEKc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A603B1F00A10;
	Thu, 10 Dec 2026 14:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911421;
	bh=CT20MBsGm+hIR9w0CNTvdNmfkoAUeOQD+dag8U8GhPQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eZ5tsEKc7PqvxXx49Jk6C3RDJVlF83fFbUF0KiXV2c+E7L8CZziO+zqANGLUHMx9F
	 eRBduCmLBFlgoYLIzYEy5hYk8LJzZOPZ+HSvPT4RkjVGz9+KGPEUf2cbuXW6NEmuTa
	 ESYtLXl7RX8y/dOB79Wgt0gJfqdiw4KR0j7QN724E6sS54Poxp+mQVyfqSgMTbPYrm
	 EAD0lhwblbnev4eKY7aFWZ/VHPowg2cfOKKpuuJ0RemY46cAXUroYuSgVdYHDIp9k/
	 bYPUClZ1loEvo9a8RZieYCQcp/9HGhrfAwwZ8j/1NUI88fAkFCeltfq5RqpTJWvH/z
	 iTJB+YZOkT/tg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:42 +0100
Subject: [PATCH 28/32] proc: mark a directory when it has ended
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-28-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3462; i=brauner@kernel.org;
 h=from:subject:message-id; bh=gPzJB0I7nY7Xr9J0/47tczPKhnmnLPrSr3HW3e/eWmc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrD9vUtnNV5lpRJbd+Me/oHFYpwwKMYXMrFhu
 lJdK9LVNZyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw/QAKCRCOsFbVPuyx
 LfR3D/wO2AgAdUDgqqPLfFgRifvjweQeI7zhUxZBuWYJFyhGYxulOr6w+C6OewKcqjJHsWDwhIU
 fifiLGOJ1oMfQtMylTqZ5JIOEhgQISMmYdu+jZvd1oU1NlfVU7ILkuhT1pJM9NWPxFA+9/MyKxw
 M8BwD3F6pMcYPbncK1ozrjM/s8LqWmtxt3NTA7DNMBR56/PXdbUNm1iG5hT4E1Rx8WzmIVq4pL2
 uD9ay9TOfVBafQIsvcWqs6hJwNHH6/2cJoUR7ea8alrTZipHvqpOF3SAmay7Jb5KoO+y0BV04dl
 kWx7+XfsrVYuM4lAeGaU4vNyxPivltvM/WftL7UfbOZSBe4eFKzaai07gdC9uetwvs7IdMi/28/
 ePETggNnRyzXFQmmRY+jnMuOhsTnHshwBFb1XPX5SssXgflyOtrVJ81L6rU6u+qUzyzt7YQ/Mdy
 +kOGB/evxcf38JOiEmd3Gs6DRjc0rTGhtvsNjmOCVMcR5sHM+8vI/89v5VoaJqIC30Ale0C4pbW
 LD81XNfbsehlk8cAXYgp1ljhv8PF8vGUkyw/fBqcAE3lHawTat2k4OVCSpq+gKFQpku9pfqK2SH
 2Mro8qCIHUkdCb9A1LgyhJVUjBnnrOyD4/ujW0RhCzNsOf0zuJKjcTRITjx+RXR5ElvuLcDyOth
 1WAejK0BXurfNDA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

proc_readdir_de() returns 1 once it has nothing left. Set ctx->eof from
that in proc_readdir() and proc_tgid_net_readdir(), which the generic
directories and /proc/<pid>/net go through, and where proc_pid_readdir()
runs out, and opt in with FOP_DIR_EOF. No position gets anywhere near
INT_MAX and generic_file_llseek() takes it.

The place in proc_pid_readdir() is from Linus' test patch (cf. [1]).

[1]: https://lore.kernel.org/gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/base.c     | 5 ++++-
 fs/proc/generic.c  | 3 ++-
 fs/proc/proc_net.c | 3 ++-
 fs/proc/root.c     | 1 +
 4 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660c3624..2ea019460e73 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -3566,8 +3566,10 @@ int proc_pid_readdir(struct file *file, struct dir_context *ctx)
 	struct pid_namespace *pid_ns = proc_pid_ns(file_inode(file)->i_sb);
 	loff_t pos = ctx->pos;
 
-	if (pos >= PID_MAX_LIMIT + TGID_OFFSET)
+	if (pos >= PID_MAX_LIMIT + TGID_OFFSET) {
+		ctx->eof = true;
 		return 0;
+	}
 
 	if (pos == TGID_OFFSET - 2) {
 		if (!dir_emit(ctx, "self", 4, self_inum, DT_LNK))
@@ -3598,6 +3600,7 @@ int proc_pid_readdir(struct file *file, struct dir_context *ctx)
 		}
 	}
 	ctx->pos = PID_MAX_LIMIT + TGID_OFFSET;
+	ctx->eof = true;
 	return 0;
 }
 
diff --git a/fs/proc/generic.c b/fs/proc/generic.c
index d55ad1a219e8..1d02eeea718d 100644
--- a/fs/proc/generic.c
+++ b/fs/proc/generic.c
@@ -341,7 +341,7 @@ int proc_readdir_de(struct file *file, struct dir_context *ctx,
 
 int proc_readdir(struct file *file, struct dir_context *ctx)
 {
-	proc_readdir_de(file, ctx, PDE(file_inode(file)));
+	ctx->eof = proc_readdir_de(file, ctx, PDE(file_inode(file)));
 	return 0;
 }
 
@@ -351,6 +351,7 @@ int proc_readdir(struct file *file, struct dir_context *ctx)
  * the /proc directory.
  */
 static const struct file_operations proc_dir_operations = {
+	.fop_flags		= FOP_DIR_EOF,
 	.llseek			= generic_file_llseek,
 	.read			= generic_read_dir,
 	.iterate_shared		= proc_readdir,
diff --git a/fs/proc/proc_net.c b/fs/proc/proc_net.c
index 86ac04cc1084..651b32e5d571 100644
--- a/fs/proc/proc_net.c
+++ b/fs/proc/proc_net.c
@@ -341,7 +341,7 @@ static int proc_tgid_net_readdir(struct file *file, struct dir_context *ctx)
 	ret = -EINVAL;
 	net = get_proc_task_net(file_inode(file));
 	if (net != NULL) {
-		proc_readdir_de(file, ctx, net->proc_net);
+		ctx->eof = proc_readdir_de(file, ctx, net->proc_net);
 		ret = 0;
 		put_net(net);
 	}
@@ -349,6 +349,7 @@ static int proc_tgid_net_readdir(struct file *file, struct dir_context *ctx)
 }
 
 const struct file_operations proc_net_operations = {
+	.fop_flags	= FOP_DIR_EOF,
 	.llseek		= generic_file_llseek,
 	.read		= generic_read_dir,
 	.iterate_shared	= proc_tgid_net_readdir,
diff --git a/fs/proc/root.c b/fs/proc/root.c
index 805870539ad8..07f3223fe70f 100644
--- a/fs/proc/root.c
+++ b/fs/proc/root.c
@@ -440,6 +440,7 @@ static int proc_root_readdir(struct file *file, struct dir_context *ctx)
  * directory handling functions for that..
  */
 static const struct file_operations proc_root_operations = {
+	.fop_flags	 = FOP_DIR_EOF,
 	.read		 = generic_read_dir,
 	.iterate_shared	 = proc_root_readdir,
 	.llseek		= generic_file_llseek,

-- 
2.53.0

