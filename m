Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911396;
	b=ROdO276+ExnshLxMQ97FPIsqdu8E3Xx0D6blMNPGF3sBQ9DMYSWvAG9e6J6I85eS96Ag
	 gCh6r2XVItK7dePNb9ld5TTWOHAnzNAvi099Zgf0jkHJmE1P+1fhhBJAvfbnITbmhK/kO
	 hQ9OFvnHBDnQ5kog/5YW90tJ1c1PGKvPoMWBcrbnsRMj4lyl3PQBt6B7p4JiIKNdohKbP
	 SaYNeiRd9bX3YeOKbLYRIbcljkraegeJe203iTR8nLiDsSk0IOl5c/SrkC8oP2ck1pSbE
	 AlsutZ/XXxrKZNZ+X32sGn6m/8cvLg6I4Xy2x8aHGcsZM6PsSmxx+6VBeUJ7VivGV0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911396;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wtRphYUWzA8j4s4H7v20GDE84Vo6Gbg6ymSPR9t4BP8=;
	b=33TaG7BfbULuXWCIZRiqVhwrJ/pPfgktIZ0wMu9ElFNujFnmfsDm9hdwcUjLqYKrSV7W
	 9au92GoW5Hx2TcqXPNOM8Miz9phGkYDUpVU/nL0QEf0spG/Z+17TQoBtXw/BjzJarzOZP
	 JEarH0Jeu2H8T8H7t358QT1JilAUYKe49RiFQgPplxzS6L3L/15Ubzq5LbPyNDtsE2pKr
	 NMnDxxAO/CR2YQhtyjEKFIgdCgRkvDZBkJhJxtmB+Ha1PD5WYzpFCmG/8njU1QipbuSj9
	 GIQJlEztsqrB3+EGrKxdQt8pZGCUXJwNIgG/CJMtbco5qiUjIJIv/UNZwITIsSUaUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmR5D5Wc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC09606A336
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmR5D5Wc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97FFB1F00A11;
	Thu, 10 Dec 2026 14:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911395;
	bh=wtRphYUWzA8j4s4H7v20GDE84Vo6Gbg6ymSPR9t4BP8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CmR5D5Wc3L7BKCr/8SKhWVI8/1g0TPpVxBHkMeuqN28wxlMkXCugOVCs/0+XKIaMK
	 Id8u4U606cpy+QoAsNRIv9hPY01BB9cqxp+hFF26c5d4IjjVceWtUKDJb9FIHYqUPm
	 gLSIq9GOwzDsScOfBhAfXV3oLqK6F/eQsQt5QIFe7qpvkpMwV0VJGLWGTi0AxuLVlL
	 UONVxVTku6n+A6MNMEFH7ypLfefmC3PRdNJ5akY3Ju7twuCW+4ZduO6Fs4W2sJs/ui
	 OQpQW2TU6qzfoV9RkMkJG06MuIl6YuxraXmLHFff7xwWc1VMzfZxIj6yMYMag+PYht
	 K/7zySvqc/pzw==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:28 +0100
Subject: [PATCH 14/32] readdir: tell filesystems when the actor doesn't
 sleep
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-14-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2517; i=brauner@kernel.org;
 h=from:subject:message-id; bh=kiIbQP/3YkAL4bRBrZ6BLSdkpgb/G7NC5DZHvA2m1n8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDmrK6KowdhJrJoHhPyEElu1ag8fvc6py3LO
 UUKlpspa3OJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw5gAKCRCOsFbVPuyx
 LVctEACeJaQCwEfefP2u9i3DuEh4pa1uCLZKSGKAt/kXsPhkqsdoPrwSGxvTN4ngHiI9REiz9Y/
 d4uusQ9hCUnBqiw+581KHgo2cHpR5G1xIQuN/SGIkbiTOMRTm5HvjOv8uZT5xjFruMIcNHFuY8n
 u8WznfSDcR+og31XXNr9LOCWqJxqbNG59E9N6pFfsK0cvim6Fwmdxg9/Yk3q4TMpOuDyr0W9BRo
 O8k1YTZ4fziEsl3a7ZfKy5PuP7Nd7ZpfeXx2Ss0EQSh8PeD2jBsW036asSNxa6KoSnTxunNfTdU
 KoV/+IW1HW4BxoUmNlUR2WA1cw/KfmZd1pTiL9XHclWx3/dU7ktoG/yQpdTFWvvBpfvXymC435q
 uS3mZErnP3oYigJU70QRusU0E+2fruBirLZErqH1x7niG71qmWmC1jt84U+HzeBziEu/vkB4BzQ
 SP5UONrfNlU9plYmSeRxGSlmrefgOROm2Zly4dUNzB8mIHmyFXWjXAdZIY5HCRHeSGPc1lU2Akj
 uY5AR9vEz/Ulg+MoLtjlb0UY1Pg1cui1/9OgU4uwt9boQ/kevLue2ZCHP3ewF36RMK9Z2Ru2oZd
 tG5LvHSMraL7pOzqHb1F/mpmdVmy3skjf1w35IJrPC2nX5VpaPQ0M6r73FAPOVKDM9DbJ3LPlGC
 izNhXAAN8l99TVg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

dir_emit() could take a page fault and sleep. Filesystems that can't
accept that under their own locks work around it:

* btrfs copies the entries into a buffer of its own and calls dir_emit()
  only after it released the path
* kernfs and procfs drop their locks around it
* xfs doesn't hold the ILOCK across it

The actors of getdents64(), getdents(), old readdir() and alpha's
osf_getdirentries() write to a kernel buffer now. They don't fault,
they don't sleep and they don't allocate. Add a flag to struct
dir_context that makes this explicit and set it for them. A filesystem
can call such an actor with its locks held.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/alpha/kernel/osf_sys.c | 1 +
 fs/readdir.c                | 3 +++
 include/linux/fs.h          | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/arch/alpha/kernel/osf_sys.c b/arch/alpha/kernel/osf_sys.c
index fb2f74cb9ba7..3c2a435466e7 100644
--- a/arch/alpha/kernel/osf_sys.c
+++ b/arch/alpha/kernel/osf_sys.c
@@ -166,6 +166,7 @@ SYSCALL_DEFINE4(osf_getdirentries, unsigned int, fd,
 
 	struct osf_dirent_callback buf = {
 		.ctx.actor = osf_filldir,
+		.ctx.atomic = true,
 		.dirent = kbuf,
 		.basep = &base,
 		.count = count,
diff --git a/fs/readdir.c b/fs/readdir.c
index 620b941909dc..ae08e9f71d27 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -267,6 +267,7 @@ SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 	struct readdir_callback buf = {
 		.ctx.actor = fillonedir,
 		.ctx.count = 1, /* Hint to fs: just one entry. */
+		.ctx.atomic = true,
 		.dirent = kbuf,
 	};
 
@@ -310,6 +311,7 @@ static int do_getdents(unsigned int fd, void __user *dirent, unsigned int count,
 	void *kbuf __free(kfree) = NULL;
 	struct getdents_buf buf = {
 		.ctx.actor = actor,
+		.ctx.atomic = true,
 	};
 	int len, left, size, copied = 0, error;
 
@@ -552,6 +554,7 @@ COMPAT_SYSCALL_DEFINE3(old_readdir, unsigned int, fd,
 	struct compat_readdir_callback buf = {
 		.ctx.actor = compat_fillonedir,
 		.ctx.count = 1, /* Hint to fs: just one entry. */
+		.ctx.atomic = true,
 		.dirent = kbuf,
 	};
 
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

-- 
2.53.0

