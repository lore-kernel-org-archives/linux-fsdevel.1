Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854063;
	b=WorA+UeDdk+KPGc2MS7mW3HH2yYnAGhXpCHPUAOYiglIEruyAJdvaGNkGYK6SX+BBgQF
	 4ElHMHDmvTNjQkKC5wIIz6bBVQeod3FQ+rKqgVxy0aqFpFc4cIk9ou+zefVbT+t5aNZR2
	 nGmjNDuf61JcczG5aJGufI0lisIjboT3PQZ5/5tUXfrKlJeFHoqccJH7Qt8vEc25ocgGI
	 xrO4uYyk1zesGaaXyJ6PFRi3QUPbxuqfY8B8V5qiEIk5GqUh4GcUp1Za0JuvPLITxrEpU
	 tHet8BpCYbmvk544JZG++YTDRlAPWtu07Dza4rpgW8vU6jEDyUg/NBz6w9hWawiELnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VijhtswuFZOG+ZcbjFYuaS4Wk8AFLqKCM3Z5ql2rArU=;
	b=VtV+FS570Vtryt17H+tgcrVdU5nR9lBABrSTuMOtPshhnwFExocVWKmEu5a3lwIkf8HC
	 hrW8YMwQj4/TOvbIIBIPTw9MMWy9wuERN/zto410kppoxNoado2QuVJZ74UdhwjVCTGv9
	 ZcZ+wsR1lzrHdji4ktd2CHhqcAYz9nBLlTJ4tbr6lUX/l7pjnCAVoigH7v8NDwSjYUiCd
	 3X8oW1kisyOnVUxtvUXyhAr9tCpOwEBcCEebkY0PLK6ueEmC9vHaRsqErKr4HM/oFWzck
	 +1vnoZ6dEl7fncf7wHVJQ8dLXQk5bIFzUmaYfIAZcm63UZWx5eHXPuLXW2+M46MGWOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=SLmCE3sj;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0C9606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 22:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=SLmCE3sj
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b2382bf051so846510b3a.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 14:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796854061; x=1797458861; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:message-id:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VijhtswuFZOG+ZcbjFYuaS4Wk8AFLqKCM3Z5ql2rArU=;
        b=SLmCE3sjXXikfCephLNX+TLAQ/XSUYixX5YlysIxYnxfY/AuLQ/B9+3E0PqsSJLpcF
         k7E5pDmU3UM5OsVhrDK4BWoKC26M6TqetxLNErbvZ3/kChIQwozRE/OZPlAtnrx3eQSU
         g6Dr250G0PuXfhl0NLgKxBjiZIpjLDX3HUREI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854061; x=1797458861;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VijhtswuFZOG+ZcbjFYuaS4Wk8AFLqKCM3Z5ql2rArU=;
        b=xQKR7tKS5bS+2olXLOLpFLQkyrqfzeg5h1pj+ckOQoqDEv2qqd4VGyS/F9jliE7w25
         9VFCCcvlET1/6aflem72yrgkmHxVskSI7xjlnWiC3XmohsNl0LJORDE+mWpA6Tl+OGXg
         PJljBwhUJ3x7042tOqWyqGE+l1wT2u4qqBhsQcZbj836iUK2rpEsHydSXVlfCn7u6E3Q
         myyT8dgjYe1wWfWbyvOd6XqiYJFv8z47gy440p9TBY+v1RS1mJr9+w/0lKAdSi6l/jrY
         RaLegxGMllc6OYK7Jzmb/5P8mRzN68PpOFA2NRVnUEA6xBTb0HjzkzlhAB6kEqehAFxz
         z4dw==
X-Forwarded-Encrypted: i=1; AL+hErEq3JsSq7FOtyfuHMgnW4k/K8FksB2EkhQw67vuCxYp/sSodw2LOvrYbIc+ShnNOz8fAhXc+TbhgOhvrnhf@vger.kernel.org
X-Gm-Message-State: AB4q+uFIeRpbG30vOfeucuyTx4Q06s9ad898Rayhi1tgdvTxF67ZQg9p
	lLIDhFNGqW2YT6LHwS+X0dpKN39eN1Ut1HljRQ0wpQb4YTrTXCp9P5erqzDYbhCiI28=
X-Gm-Gg: AZFdTZcv0Extrvpks72iRcnr05KLVeLL9tCvqAXMHC9/aT9bViAmqopbGSnc+rV8BBs
	JmxrVgSojuN0Fa6qeL0Hk3Hjd4Mc7kWdUlIw34BusgLnH4KMHGKwL9wXtXjYhrUVoPEh377cFjZ
	YrMPrZI2sS4Ec81529JVAMHHddREYHCRUjV6MmZG0ncMBANhr9+H7eerPZmeBrTDAtQtBJO5y7S
	eBkaFaC983ARreCOc6mK+uZrtkLI6M76Sguak4FUdUXeUrjmDHrdRNTeTo7zrl6BNGNw561fy5B
	gDRF946qCPUgGJzqqxpI6w5AzXlvrgWO6tEHflB58V7U+lSJ/63UyjCsO/r0yVJ7iRLSX4o8S8d
	uIeK5hBphllxBejysG6aPEU+BNJFg9dFI0DEPVRu1BFdGNvCheJnY/GzMkF1NDnPTNe5zK1YW6q
	pcd4tD/QfjfbfUYX/+W1pxwxLFWv3NnaB+KSBMolQCzFO2yk8fYkfl7SQfvWNMfbfUHtaK6tfud
	sBXD5bQGpn6WbX2VLaVj9NUNJFwHQFbZgvjNKZ9Y7Ni/7Mbrb5bDnTx5ZoTYByej81w6aI5junF
	1KLqsc3IzMkDj5t0fev9fPW3RSdsJcZArEMgC9YBG06qAFfOEAdE9YIGOQs061ZZUhpIR8zX6PV
	Nk/CYpmccFmNS5L6uPmhTFFjSTQ==
X-Received: by 2002:a17:90a:1546:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b86f39c63emr3236273a91.6.1796854061213;
        Wed, 09 Dec 2026 14:07:41 -0800 (PST)
Received: from localhost (c-71-236-167-169.hsd1.or.comcast.net. [71.236.167.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d398a1bsm933953a91.8.2026.12.09.14.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:40 -0800 (PST)
From: Linus Torvalds <torvalds@linux-foundation.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Date: Wed, 9 Dec 2026 14:07:39 -0800
Message-ID: <gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
In-Reply-To: <CAHk-=whsgmBJoAxvu2byAYL2s_HAQ2qU-GT8d55Sfac+4pjsrQ@mail.gmail.com>
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org> <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner> <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com> <20261209-haftbar-rezitieren-zeitdokument-a04be71f339e@brauner> <CAHk-=wgny=0YHw5=ptM1=9V3jVTG4Spm9bcpgUy-017jdwnx9g@mail.gmail.com> <20261209-vertragen-testphasen-morsen-2a898122c40c@brauner> <CAHk-=whsgmBJoAxvu2byAYL2s_HAQ2qU-GT8d55Sfac+4pjsrQ@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On Wed, 9 Dec 2026 at 11:04, Linus Torvalds <torvalds@linux-foundation.org> wrote:
>
> Honestly, from my "run strace on real loads", I am 100% convinced that
> it would be a much bigger win to say "add a flag for EOF, and return 0
> immediately".

Note that while I'm sure something like the appended should be a more
noticeable win, I'm not entirely convinced that we need to do this.

But here's a test patch in case anybody wants to try it (and find issues
with it).

NOTE! Making EOF sticky changes behavior: if you do a readdir() to the end,
and then somebody creates new files in that directory, a second readdir()
will not see those new files.

That's not a new situation: it's effectively what already happens anyway
in most cases (new files get put into random hashed positions that the
readdir already walked over etc), and anybody who expects 'readdir()'
to see new files is already wrong and will be disappoitned. But this
test-patch makes it even more obvious.

And by "test patch" I mean "somebody else can test it, please".

This should make the "allocate kernel buffer" less of an issue,
because we'd not allocate it for that final "you already got
all the data" case that everybody goes through.

            Linus
---

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 95c9530554d0..960696c493a7 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -6359,6 +6359,7 @@ static int btrfs_real_readdir(struct file *file, struct dir_context *ctx)
 		ctx->pos = LLONG_MAX;
 	else
 		ctx->pos = INT_MAX;
+	ctx->eof = true;
 nopos:
 	ret = 0;
 err:
diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 6eb5b1cb039b..8d94d449ad3d 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -238,6 +238,7 @@ static int __dcache_readdir(struct file *file,  struct dir_context *ctx,
 		dentry = __dcache_find_get_entry(parent, idx++, &cache_ctl);
 		if (!dentry) {
 			dfi->file_info.flags |= CEPH_F_ATEND;
+			ctx->eof = true;
 			err = 0;
 			break;
 		}
@@ -611,6 +612,7 @@ static int ceph_readdir(struct file *file, struct dir_context *ctx)
 		goto more;
 	}
 	dfi->file_info.flags |= CEPH_F_ATEND;
+	ctx->eof = true;
 
 	/*
 	 * if dir_release_count still matches the dir, no dentries
diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..7417aaa58d27 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -320,6 +320,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		}
 		folio_release_kmap(folio, kaddr);
 	}
+	ctx->eof = true;
 	return 0;
 }
 
diff --git a/fs/ext4/dir.c b/fs/ext4/dir.c
index 43f4f2d451aa..8ba3b235ef09 100644
--- a/fs/ext4/dir.c
+++ b/fs/ext4/dir.c
@@ -334,6 +334,7 @@ static int ext4_readdir(struct file *file, struct dir_context *ctx)
 		brelse(bh);
 		bh = NULL;
 	}
+	ctx->eof = true;
 done:
 	err = 0;
 errout:
@@ -652,6 +653,7 @@ static int ext4_dx_readdir(struct file *file, struct dir_context *ctx)
 	}
 finished:
 	info->last_pos = ctx->pos;
+	ctx->eof = ctx->pos == ext4_get_htree_eof(file);
 	return ret < 0 ? ret : 0;
 }
 
diff --git a/fs/f2fs/dir.c b/fs/f2fs/dir.c
index 97f7fef6b068..8fdb2251362b 100644
--- a/fs/f2fs/dir.c
+++ b/fs/f2fs/dir.c
@@ -1146,6 +1146,7 @@ static int f2fs_readdir(struct file *file, struct dir_context *ctx)
 
 		n++;
 	}
+	ctx->eof = !err;
 out_free:
 	fscrypt_fname_free_buffer(&fstr);
 out:
diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511..58c91541c79d 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -2055,6 +2055,7 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 	up_read(&root->kernfs_rwsem);
 	file->private_data = NULL;
 	ctx->pos = INT_MAX;
+	ctx->eof = true;
 	return 0;
 }
 
diff --git a/fs/libfs.c b/fs/libfs.c
index 46e0205154e7..023c44f81c46 100644
--- a/fs/libfs.c
+++ b/fs/libfs.c
@@ -216,6 +216,7 @@ int dcache_readdir(struct file *file, struct dir_context *ctx)
 	spin_unlock(&dentry->d_lock);
 	dput(next);
 
+	ctx->eof = !next;
 	return 0;
 }
 EXPORT_SYMBOL(dcache_readdir);
@@ -532,6 +533,7 @@ static int offset_readdir(struct file *file, struct dir_context *ctx)
 		return 0;
 	if (ctx->pos < DIR_OFFSET_EOD)
 		offset_iterate_dir(file, ctx);
+	ctx->eof = ctx->pos == DIR_OFFSET_EOD;
 	return 0;
 }
 
diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948..0eabcd4d249c 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1317,6 +1317,7 @@ static int nfs_readdir(struct file *file, struct dir_context *ctx)
 	memcpy(dir_ctx->verf, desc->verf, sizeof(dir_ctx->verf));
 	spin_unlock(&file->f_lock);
 out_free:
+	ctx->eof = desc->eof;
 	kfree(desc);
 
 out:
diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660c3624..66748bd98b3c 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -3598,6 +3598,7 @@ int proc_pid_readdir(struct file *file, struct dir_context *ctx)
 		}
 	}
 	ctx->pos = PID_MAX_LIMIT + TGID_OFFSET;
+	ctx->eof = true;
 	return 0;
 }
 
diff --git a/fs/read_write.c b/fs/read_write.c
index e74f350d13b8..54693e3a6950 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -368,6 +368,11 @@ loff_t vfs_llseek(struct file *file, loff_t offset, int whence)
 {
 	if (!(file->f_mode & FMODE_LSEEK))
 		return -ESPIPE;
+	if (unlikely(file->f_mode & FMODE_DIR_EOF)) {
+		spin_lock(&file->f_lock);
+		file->f_mode &= ~FMODE_DIR_EOF;
+		spin_unlock(&file->f_lock);
+	}
 	return file->f_op->llseek(file, offset, whence);
 }
 EXPORT_SYMBOL(vfs_llseek);
diff --git a/fs/readdir.c b/fs/readdir.c
index 7a7ec816f7a0..50ad472d629a 100644
--- a/fs/readdir.c
+++ b/fs/readdir.c
@@ -393,6 +393,13 @@ static bool filldir64(struct dir_context *ctx, const char *name, int namlen,
 	return true;
 }
 
+static void dir_set_eof(struct file *file)
+{
+	spin_lock(&file->f_lock);
+	file->f_mode |= FMODE_DIR_EOF;
+	spin_unlock(&file->f_lock);
+}
+
 SYSCALL_DEFINE3(getdents64, unsigned int, fd,
 		struct linux_dirent64 __user *, dirent, unsigned int, count)
 {
@@ -400,6 +407,8 @@ SYSCALL_DEFINE3(getdents64, unsigned int, fd,
 
 	if (fd_empty(f))
 		return -EBADF;
+	if (fd_file(f)->f_mode & FMODE_DIR_EOF)
+		return 0;
 
 	if (count > GETDENTS_BUFSIZE)
 		count = GETDENTS_BUFSIZE;
@@ -417,8 +426,11 @@ SYSCALL_DEFINE3(getdents64, unsigned int, fd,
 	};
 
 	int error = iterate_dir(fd_file(f), &buf.ctx);
-	if (error >= 0)
+	if (error >= 0) {
 		error = buf.error;
+		if (buf.ctx.eof)
+			dir_set_eof(fd_file(f));
+	}
 
 	count -= buf.ctx.count;
 	if (!count)
diff --git a/fs/xfs/xfs_dir2_readdir.c b/fs/xfs/xfs_dir2_readdir.c
index 577f7a581043..ead9f8cb460d 100644
--- a/fs/xfs/xfs_dir2_readdir.c
+++ b/fs/xfs/xfs_dir2_readdir.c
@@ -130,6 +130,7 @@ xfs_dir2_sf_getdents(
 
 	ctx->pos = xfs_dir2_db_off_to_dataptr(geo, geo->datablk + 1, 0) &
 								0x7fffffff;
+	ctx->eof = true;
 	return 0;
 }
 
@@ -229,6 +230,7 @@ xfs_dir2_block_getdents(
 	 */
 	ctx->pos = xfs_dir2_db_off_to_dataptr(geo, geo->datablk + 1, 0) &
 								0x7fffffff;
+	ctx->eof = true;
 out_rele:
 	xfs_trans_brelse(args->trans, bp);
 	return error;
@@ -487,6 +489,9 @@ xfs_dir2_leaf_getdents(
 		bufsize = bufsize > length ? bufsize - length : 0;
 	}
 
+	/* Only a full buffer stops with a block and short of the end. */
+	ctx->eof = !error && (!bp || curoff >= XFS_DIR2_LEAF_OFFSET);
+
 	/*
 	 * All done.  Set output offset value to current offset.
 	 */
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..e2e35049fda2 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -122,7 +122,12 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 /* File supports atomic writes */
 #define FMODE_CAN_ATOMIC_WRITE	((__force fmode_t)(1 << 7))
 
-/* FMODE_* bit 8 */
+/*
+ * Directory: getdents found nothing past f_pos. Set by getdents and cleared
+ * by vfs_llseek(), both under f_pos_lock; f_lock keeps the other bits intact.
+ * Only getdents tests it: in-kernel users may move f_pos by other means.
+ */
+#define FMODE_DIR_EOF		((__force fmode_t)(1 << 8))
 
 /* 32bit hashes as llseek() offset (for directories) */
 #define FMODE_32BITHASH         ((__force fmode_t)(1 << 9))
@@ -1866,6 +1871,13 @@ struct dir_context {
 	int count;
 	/* @actor supports these flags in d_type high bits */
 	unsigned int dt_flags_mask;
+	/*
+	 * Set by ->iterate_shared when it ran out of entries. getdents then
+	 * returns 0 without calling it again until the next seek, so entries
+	 * added in between are not seen. POSIX leaves those unspecified, and
+	 * many filesystems already ignored them after EOF.
+	 */
+	bool eof;
 };
 
 /* If OR-ed with d_type, pending signals are not checked */
