Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903854;
	b=tAyLCZjXvdXsCK51RqKmlpNqesvH6+2trrsNG2f9aNMuYzGwx7QZ22wPY3XNvYWUgpFo
	 2E8aNaaLhb1HMA6G25Piy6QI4qIRuEEKni0pSqBBtVOQJZZEXDSAhLwLHHlhKQX4w1AqL
	 tkJqvMcg3V/FOuRRyAFuVL9aR1TXzCHFC0A8V4Z0iaRQ0w3M+pSebHQS9wg4a6dizlarB
	 M36jcjpmwbnnYCvlT0jiRYZCA4hrKvUnRLh6vo+NUo5GxfCEzZcCeaijUP4OQktKDAcHH
	 3EkjWn3Ri/+V0RKSqDx3yQf/nTVjOZxb2w98FpqG5ZfXkTg8XyD94lVzjcTVSxgDA7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903854;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dFSEwbGERysG1wrdLxTMinJMXj4yqOefRDCT4n3QAIk=;
	b=Q5fgUIbFhzW13lDBq2f1MH3aYrP8sB9trIkkR7Csl+wx7b3V2Q8E242HIpnktIoNl8DS
	 8R8GATyRk1uOLGwoLlbciwMLN7vMH7MQ/UsFfCKT9FSJi3t+h22NqO4adtkzOUHVbw3U0
	 C5hBBNAYxaobDD92G7x6xBhEmfHvAcjoUQmd5esPrzaCX09rhcceVzU7C1vlRpQMj6hsk
	 sdSS+1JibFraRYFxjF8wEnD7Lo1QBA3LvkGdd+3/2I0WRhU0em3S5tieovA6dBe+Mv2wg
	 CbOUwAUanakHhYLp4SGJMtuBpvUPQDwNq5I0ncSWJafi+b0Il7B+eI54mRwZFSTil/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qvb4iLls;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EF8606A69A;
	Sat,  2 Jan 2027 15:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qvb4iLls
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903854;
	b=nQLb/4W89Z+0Bl7WNhekH3NcRkieIB8ga9vF79uj8M18UiFnGShh20jtWkZUxj0s0CeV
	 anWXfKR/Wdm/ZhHmxQLla2Uait0tIo1+CnvHq5geQXr5cWDs0G3Ej1p9djJ1c6E1h5/aR
	 qHxDvnDjIYq97OYTKQxXSrBkCssRvBPsC+i4HBQJTbTcH/i7pGKBkdtdJpTZ1SwnIPfNy
	 UiFK0swlIGtb0cSrHv9Y9TSCy3zWrqukT4LOSP6KGXGLKy8WM9yonXRuVOO1It3DWOaIT
	 i9Db/9n9vj2wi15OQIhbz47gylOB6zz+Pyf2c+dsF5lcCj8l5e9xHE8MJZE8K4FSTvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903854;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dFSEwbGERysG1wrdLxTMinJMXj4yqOefRDCT4n3QAIk=;
	b=tWMFDb8bYq6S7pBIwfKOGKROHb7GtjSrv/FZG9ZHxHIFgYId5VHe+sj5Nr2gFgphO8VB
	 f+MEneLkRRVYLVo5O0GLSj/epXjOMUAB3+S0zk2aAL1Cw446AkC92twlV4VHbiWFkQWjn
	 np2cqiQt1uvWS1AUvtrsl4FemhsLN5J73wjHNrN+Z8QxifPs3PNPnpyhPEgkS/402s4Xw
	 IpUsKdNJlyDqywT1KmG18Bl5K9mZFcrP/q/cu/0sEHpMLjy7Z274zmV0Q4YskwcbUeLSO
	 FSIFH7HuHTPDIDkVRQjbdUU1cuwdgeufW1NZ9K7shhNqWW4Ga/Sr8NixD+i3ydXXj4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A74631F031E9;
	Sat,  2 Jan 2027 15:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903854;
	bh=dFSEwbGERysG1wrdLxTMinJMXj4yqOefRDCT4n3QAIk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qvb4iLls+JI0GXSzncbQNaPELmuFL9gXM4B0lQ5cyzylOxFpTAyZyy9/m2krzVOqL
	 18WP5/9HtIpE6JGJowS4257pHZF758nK+XLrS3eof/cjGdxbrFHUB8NcKpR6wcKaoh
	 kKgm37e6mvvlbzLQV8RNCcqJ2o+r579/a+gUBfl34t7M9jqsWU9wmmbFk1KGxaU7LF
	 +tSVfvOaq+nZDZJIVWkAaOTXZfiS6dL7vGsAwEPhQfK+wNjuxHHnCrxA6NepSIBQ0/
	 dQd01f4R806kV0btHwPDH+bj0dEfjOywVFTAJJf5FlWkex7E0GlFnny8pVkndbozWb
	 YsJL0alpI7xGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 162325961E;
	Sat,  2 Jan 2027 15:30:50 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:30:47 +0000
Subject: [PATCH 7.3.y 02/11] exfat: keep the current mount options on
 remount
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
Message-Id: <20270102-exfat-data-loss-7-3-y-v1-2-8acfe1496b50@gmail.com>
References: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903848; l=4188;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=6qY4oI1EJRq+zMOng+iV9dwim767pC+VslFg5yiBo2Y=;
 b=+0khUWi2jRphYOGDYMYvb3UYvd78rwZ0yhQgkvaFMp8iLUF0LmZT/y29soAW4bXhvSE2D7bCj
 E7nVNrOkxmaBm77cmCp+uGFZRo9W7M9JdRFT/BhUta0zPq3HrHsCbN8
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Christian Brauner <brauner@kernel.org>

commit 13ee61357f311e1761b3d89ad7d784976708f92d upstream.

exfat_init_fs_context() only inherits uid, gid, fmask and dmask for a
reconfigure. But exfat_reconfigure() refuses to change iocharset,
keep_last_dots, sys_tz, time_offset and allow_utime. So every remount
that doesn't repeat a non-default value for one of them fails with
EINVAL, including emergency remount (sysrq u) which passes no options at
all. And an option-less remount silently resets errors=, zero_size_dir
and discard.

So start a reconfigure from the current options like gfs2 does. The
iocharset string stays NULL in the new context because
->init_fs_context() runs without s_umount for mount(2) and a concurrent
remount could free it. It's only compared if the remount names one. A
shutdown turns discard off for good so exfat_reconfigure() keeps it off.

The next patch stops exfat from setting SB_RDONLY after errors. An
errored exfat then stays read-write and emergency remount would run into
this as well.

Fixes: e6fd5d3a4317 ("exfat: support modifying mount options via remount")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261113-work-fs-sb_rdonly-v3-10-0be92bb73709@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/super.c | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index a9ea36ba2..0d913ac72 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -779,14 +779,12 @@ static int exfat_reconfigure(struct fs_context *fc)
 	exfat_clear_volume_dirty(sb);
 	mutex_unlock(&sbi->s_lock);
 
-	if (new_opts->allow_utime == (unsigned short)-1)
-		new_opts->allow_utime = ~new_opts->fs_dmask & 0022;
-
 	/*
 	 * Since the old settings of these mount options are cached in
 	 * inodes or dentries, they cannot be modified dynamically.
 	 */
-	if (strcmp(new_opts->iocharset, cur_opts->iocharset) ||
+	if ((new_opts->iocharset &&
+	     strcmp(new_opts->iocharset, cur_opts->iocharset)) ||
 	    new_opts->keep_last_dots != cur_opts->keep_last_dots ||
 	    new_opts->sys_tz != cur_opts->sys_tz ||
 	    new_opts->time_offset != cur_opts->time_offset ||
@@ -797,6 +795,10 @@ static int exfat_reconfigure(struct fs_context *fc)
 	    new_opts->allow_utime != cur_opts->allow_utime)
 		return -EINVAL;
 
+	/* A shutdown turned discard off for good. */
+	if (exfat_forced_shutdown(sb))
+		new_opts->discard = 0;
+
 	if (new_opts->discard != cur_opts->discard &&
 	    new_opts->discard &&
 	    !bdev_max_discard_sectors(sb->s_bdev)) {
@@ -805,6 +807,8 @@ static int exfat_reconfigure(struct fs_context *fc)
 	}
 
 	swap(*cur_opts, *new_opts);
+	/* The iocharset can't change, keep the current string. */
+	swap(cur_opts->iocharset, new_opts->iocharset);
 
 	return 0;
 }
@@ -831,23 +835,24 @@ static int exfat_init_fs_context(struct fs_context *fc)
 
 	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE && fc->root) {
 		struct super_block *sb = fc->root->d_sb;
-		struct exfat_mount_options *cur_opts = &EXFAT_SB(sb)->options;
 
-		sbi->options.fs_uid = cur_opts->fs_uid;
-		sbi->options.fs_gid = cur_opts->fs_gid;
-		sbi->options.fs_fmask = cur_opts->fs_fmask;
-		sbi->options.fs_dmask = cur_opts->fs_dmask;
+		/*
+		 * Start from the current options so a remount only changes
+		 * what it specifies. The iocharset string stays with the
+		 * superblock, see exfat_reconfigure().
+		 */
+		sbi->options = EXFAT_SB(sb)->options;
+		sbi->options.iocharset = NULL;
 	} else {
 		sbi->options.fs_uid = current_uid();
 		sbi->options.fs_gid = current_gid();
 		sbi->options.fs_fmask = current->fs->umask;
 		sbi->options.fs_dmask = current->fs->umask;
+		sbi->options.allow_utime = -1;
+		sbi->options.errors = EXFAT_ERRORS_RO;
+		exfat_set_iocharset(&sbi->options, exfat_default_iocharset);
 	}
 
-	sbi->options.allow_utime = -1;
-	sbi->options.errors = EXFAT_ERRORS_RO;
-	exfat_set_iocharset(&sbi->options, exfat_default_iocharset);
-
 	fc->s_fs_info = sbi;
 	fc->ops = &exfat_context_ops;
 	return 0;

-- 
2.98.0


