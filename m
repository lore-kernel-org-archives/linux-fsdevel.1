Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911372;
	b=qpeYWVQS9Fch0AQAGZGoCe1nYMFfXnxxSVeKVikGbQindQUrUF+CuNr3czSf1BGwsCPt
	 K59c4wcRKY2nNq0Q4GlAkaJwnG0OykFNp0dHa5O0UXhRk7PsJhnJ2VNYKpNTUFDrvOSTr
	 0rFVZ4+8WFFLTsVwR1u5F3sQtzgDRSAlWpGpkijdY6tWht7wjvHutC7JCgY+l9h9dzxAA
	 afU7U8reI6eO9un+sHoITvSeu5fEkyjc31NPrjzQILudjKCcIAz7zDLdBCFOgE9g+LDOu
	 0rH1HyIPkwgW0YL79Eg89DMgoF9DXKB2ghBUX2lESLL8lv8HqYBVWaBMVn05OhmpAWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911372;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3cPSTe76XZxC8Ji4uOAvfv4FbC01gyrUhyNkDe4QJOw=;
	b=3wrXlDXoLm4aWACHS85bm67K7s4SPS1EiU13+5r6GuCLruea0SL5wxREXQpAxldeghSo
	 jpyWcd7YrAp6kPpyTBZzDHmuWhyH5fIp1Hh+dpqCjpGcwfSwchWEs3gZW5snUGblmWYs9
	 cEUm5NEl/EqUadx1Jj4m/ZM0Y+/o0y5k82SpgegJJ4XSCrJgvTZVjzCZ0fYAAiMLGB28y
	 kCEqFD3hrQjzmDuTX6iZIufWdrg5BTXA43LhMf2GTAg/qCbJ3I9GDNLuu1P5owIp3c2vy
	 JOpySdIE5d6Pk/JZ8M+tiIgapTWmYwlVYny+wZ9VKxqvx4Qvtwy+7ZyA/lwjrt33ZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlPVxL9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB531606A336;
	Thu, 10 Dec 2026 14:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlPVxL9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13C481F0092B;
	Thu, 10 Dec 2026 14:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911372;
	bh=3cPSTe76XZxC8Ji4uOAvfv4FbC01gyrUhyNkDe4QJOw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OlPVxL9nlsgeWJvD/lq5MVVTCR/to1dSMu34i66jcxfBNYy2BzpT9aKQyBOEfYynM
	 jA95qtBBi3N54Hb7rLI/S3crU7JUUzJds2X0BmJJPB24U3xY7yHLjxTA/srn7x8Njf
	 ESBEONvRH92RUmlwDs2rnSuVf7ruAeCeBM04PZTCbKJ0t1RhMUahdT2cNDATAjFWjt
	 vq0lqcXAy2ha/HmmBC8KInGB1cFSXuVPgdpF7yGEFX1NyIMrco7j4E5IsliYp/E3LO
	 I0ZhQPBohHEgjFte+OnhDlp/L5nCTW71IWUCBMQcZ9r/LRQe5GrFS5JneltoP61LHY
	 n8sqaPNa4/bsA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:15 +0100
Subject: [PATCH 01/32] proc: don't end /proc before the pids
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-1-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2808; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Xb9jYwfMwx2/7hOxZ+VBlTcY4+dejl47YkKkqvUqdyg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDRfvvSqLRE1kWrAW+7NvInhPhDl3RnkPgVy
 e1DZgg68XGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw0QAKCRCOsFbVPuyx
 LRBTD/4mLzYpfUFUr/ZN9KJq3Ozw2d6RfaJE8pCAywteg/lqT9GETrXoOIJHwJVWb+kI8Cr1AKM
 FneYPnR8cSokVHFSLt3aOaqTBDgKIWCKvlkB/vDz785mWU8NsnmRnK5Y8NHp2q5Rhcjj9WE5i9/
 GcusmrnXLBDSzE/347B9pOXOSxSja12H3YUmyVzqp33hlI2WVsMXZXRCzMFnF9iMO8wAP//eEbz
 wqiCgJpOG1w1sJuBBbEqa3zXXGSPv1EJfvE8pBgvii3cID70vx71lNJYBspJS31SeqI1Ytl4Py9
 fKXhOAv/MNhlYW6/HMeuscORVOwKMPNlRPMXs6yAxnBjBOEYA+E4yMTn0eZ5Y+WFLnDRAjhLjoN
 4GfakG+iREf02xdjsr9udzwfRCZ9eF0MXvcoI8TNIVqI0rbgYjKaB9hMZQ6BtqhE1MCcdtTmPQx
 JdfMlZ3ws2L/2Dj4IxCDjXqNlRP8RU7IXCqzOm8ZXfb3kPSq+itgGbVmkWA6daNUphNfj9gloAH
 2t3a5nslHCnQ+NrlniBXF4mkxsTq+W0zDVWBH0MPpKuL2RBQiSQW1o1oCPBhLxgTqa8+vHdwqsK
 T0oQ/EnhTg9Uwr50/Rap1hD5T91Lwhp1L4PxONw5xqhr/PZTXDTdV2dbEOlzFZNkcpMnHwytU+s
 FruI1F+tN87wWpQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A read of /proc from a position with no entry, after an lseek() between
its entries and the pids or when an entry went away during a listing,
gets 0 from proc_readdir_de() and ends without a single pid.

Return 1 for that, as it did before f0c3b5093add, and let
proc_root_readdir() call proc_readdir_de() itself. The pidonly check
moves along: proc_lookup() keeps the generic directories off such a
mount anyway. They and /proc/<pid>/net return 0 to the VFS, otherwise
old readdir() would report an entry it never got.

Fixes: f0c3b5093add ("[readdir] convert procfs")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/generic.c  | 11 +++--------
 fs/proc/proc_net.c |  3 ++-
 fs/proc/root.c     |  8 +++++---
 3 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/fs/proc/generic.c b/fs/proc/generic.c
index 4c3fcaf68ef4..28b099be1b4f 100644
--- a/fs/proc/generic.c
+++ b/fs/proc/generic.c
@@ -301,7 +301,7 @@ int proc_readdir_de(struct file *file, struct dir_context *ctx,
 	for (;;) {
 		if (!de) {
 			read_unlock(&proc_subdir_lock);
-			return 0;
+			return 1;
 		}
 		if (!i)
 			break;
@@ -330,13 +330,8 @@ int proc_readdir_de(struct file *file, struct dir_context *ctx,
 
 int proc_readdir(struct file *file, struct dir_context *ctx)
 {
-	struct inode *inode = file_inode(file);
-	struct proc_fs_info *fs_info = proc_sb_info(inode->i_sb);
-
-	if (fs_info->pidonly == PROC_PIDONLY_ON)
-		return 1;
-
-	return proc_readdir_de(file, ctx, PDE(inode));
+	proc_readdir_de(file, ctx, PDE(file_inode(file)));
+	return 0;
 }
 
 /*
diff --git a/fs/proc/proc_net.c b/fs/proc/proc_net.c
index b1f5eafb069a..86ac04cc1084 100644
--- a/fs/proc/proc_net.c
+++ b/fs/proc/proc_net.c
@@ -341,7 +341,8 @@ static int proc_tgid_net_readdir(struct file *file, struct dir_context *ctx)
 	ret = -EINVAL;
 	net = get_proc_task_net(file_inode(file));
 	if (net != NULL) {
-		ret = proc_readdir_de(file, ctx, net->proc_net);
+		proc_readdir_de(file, ctx, net->proc_net);
+		ret = 0;
 		put_net(net);
 	}
 	return ret;
diff --git a/fs/proc/root.c b/fs/proc/root.c
index 7fbbe92bf73a..805870539ad8 100644
--- a/fs/proc/root.c
+++ b/fs/proc/root.c
@@ -422,10 +422,12 @@ static struct dentry *proc_root_lookup(struct inode * dir, struct dentry * dentr
 
 static int proc_root_readdir(struct file *file, struct dir_context *ctx)
 {
+	struct inode *inode = file_inode(file);
+
 	if (ctx->pos < FIRST_PROCESS_ENTRY) {
-		int error = proc_readdir(file, ctx);
-		if (unlikely(error <= 0))
-			return error;
+		if (proc_sb_info(inode->i_sb)->pidonly != PROC_PIDONLY_ON &&
+		    !proc_readdir_de(file, ctx, PDE(inode)))
+			return 0;
 		ctx->pos = FIRST_PROCESS_ENTRY;
 	}
 

-- 
2.53.0

