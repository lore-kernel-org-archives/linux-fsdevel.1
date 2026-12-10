Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911385;
	b=SQHWChXklmRFkhSp0w0AyoaMTcwMt7DD7vLg6h9zs1Pi/lRhnOycQmo7Ml2IL/DKpTix
	 G076r35pXoomppMfzBjhLltYtEkoKa1ktpa8DA5yTyN73VDk4TGQ0bFIdRTPy9qCL1BVG
	 WNa1mMLeQJVRgug2+YoGQ0O/NLdfv6a3emkr0wcAmibCrwVsmuHQsw07NklxLvnppeAin
	 0o6Ai/WxC+fRktCCZkiy6Ik3G0q5yNZKx7dmE18GfffdTht5aJkqlqpJ86V1Kfpa4EXBy
	 OIHtBFXiwbjUreydS7ECurKD4j2reTLsr2ZVVUOqhghQFin6FNzwlQ5RWXXR7ssheMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911385;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oGI+mdWlGSl5iO2h8zOexA+9VkXAIRhgE4ZVoQ30Mvk=;
	b=GhfJIUvyLhptINI/vC1u7pmKXXRxRoxmal5nZwPTwPpb9tJrxdZcs/CEReVsfliH5Cgq
	 w4zHgt+tB27Ptsm3Wh3Vgtt8rIAnbUFD0Us9REDOTMdUc0N6Tv65N6+RlN5N3NZXaK+dU
	 5DTA7mZiyQj2Kdb4MiiZaOIwlOcFEXkavXUin9Jlq3BFt4/DlRUGs2iVQuoMl+xJe3GUI
	 4t6m47ZImBQP+kKzGByhnxI0kQlvDo/JoiMtHBGeoX5Pu3j/AiWWzy8VPBYtdAPdyp/0S
	 gHn+Sy6t9k/6XWen/zJ7BtLmWbKH1GY9upK92B2RThZrtgxtBieSuxoXMFNLsZYVfzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjAPlGwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FD1606A336
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjAPlGwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D763D1F00A07;
	Thu, 10 Dec 2026 14:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911385;
	bh=oGI+mdWlGSl5iO2h8zOexA+9VkXAIRhgE4ZVoQ30Mvk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VjAPlGwvN3m60Gozx0dguG2Ml+kSNF0h83oR0HsQ0zrHrTcIu6wkE3NPxVQmb42FR
	 XELfSLVwW3FV+rrclKd7k1pLhlN3Ck3ehWIZdgPJVQgmmiwJNAP3CwuAik73xm2tc4
	 T8bWa+3bUA7NYH9QfLqf4LXR3MpYyl5up/zDU7j9BCP/wBkExxf7+OvC/F2/4K5w/A
	 S3aqSjaUnV38hyxbMry9gerxpFKFKNklp+lzT7nw7w2iRDvpfsfgs1sGfiBHZ2y9DG
	 lOmO547Myfzz70hfGViFMeMrzpPYqpfkQhpiKo62vjrFY4Zk3e2vXeHgXSUrHAVfR1
	 I7xn+3Hl4utHQ==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:22 +0100
Subject: [PATCH 08/32] fat: fill a kernel buffer in the VFAT readdir ioctls
 and copy it out afterwards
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-8-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5181; i=brauner@kernel.org;
 h=from:subject:message-id; bh=FJgjPlfHI2Fzk5Kov4xo3h+Mps6b4eWPJ0e8FNca/j0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDc6RNY7D2OC6Cz4V/rKb1H4h17JUGkmg7wD
 0pg3UhIA4qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw3AAKCRCOsFbVPuyx
 LXHiEACZlyQf38QStaeLk9/PBnNSG5ezRWGu5oBxAZoAyOIuHIcLk4EJ1+TJqhf7hj0BxO7tiIx
 BSLSynB9VDwiFmE3UQs9GEjOwJlVNdo1bxf2Z2dg4ls+l8A05S4uxlX3O6UfSWx4WhlQoNf0Z+g
 pFMfUIEfV1XYQU9A3gBpYTMXdzh62zd6WEogm45DVYn7Y2IcCz6Fs8UVpEDXdB3F9iG5jb6zKlt
 kxub1cpAQdlCs1KT7dg5wRBCvGLPG/xhkB3/ZeUper1QuBS4663ST7eaiTKsw5yhKNKxTqsz8JR
 6s8ypaw6vXMtevgO8w1fUAMwinQUJAf8GIhrvPesMZmBoP2oqiAi700u/esKhQ6FrU72sanOveD
 VmFy7ZjiVxehUgnBRsvXLKH8L1y3MvJmHrHu1zB+f9cN7q8DMWu3zrJSa35P9/QFmTWMPVtdZ5x
 MNXkteh0jfUshp47jyRSiXWeeXaAixahuzH5N8EQPeeAfjFQyCOR8OZupj5HJzaF1rm9IjG+Zyr
 WBY2lafVKhQ5lO+wyeKjIjgkpJWRQNN3AczwgavkQYD9byVT0CzA8V/NPjWq82KTeSDkJinf685
 UfDpki+LUzDt3ns7MtuOvFpWFwsorqknvxSZZ+JDbutsjR3qBGx+29/WbMVYNjhoAkALeC1XHv9
 s66AiaXhPbBURag==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

From: Linus Torvalds <torvalds@linux-foundation.org>

VFAT_IOCTL_READDIR_BOTH/SHORT copy to user space from the filldir
callback, under the directory's i_rwsem and with a buffer head held.

Fill a zeroed kernel copy of the two dirents instead, and copy it out
after unlocking. The ioctl now writes the whole of both dirents: the
fields and name tails it used to leave alone are zero.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fat/dir.c | 54 +++++++++++++++++++++++++-----------------------------
 1 file changed, 25 insertions(+), 29 deletions(-)

diff --git a/fs/fat/dir.c b/fs/fat/dir.c
index 0cebcaf82426..49ea9e43fbaa 100644
--- a/fs/fat/dir.c
+++ b/fs/fat/dir.c
@@ -580,7 +580,7 @@ EXPORT_SYMBOL_GPL(fat_search_long);
 
 struct fat_ioctl_filldir_callback {
 	struct dir_context ctx;
-	void __user *dirent;
+	void *dirent;
 	int result;
 	/* for dir ioctl */
 	const char *longname;
@@ -743,14 +743,15 @@ static int fat_readdir(struct file *file, struct dir_context *ctx)
 	return __fat_readdir(file_inode(file), file, ctx, 0, NULL);
 }
 
+/* The dirents are zeroed by fat_ioctl_readdir(): the NULs are implicit */
 #define FAT_IOCTL_FILLDIR_FUNC(func, dirent_type)			   \
 static bool func(struct dir_context *ctx, const char *name, int name_len,  \
 			     loff_t offset, u64 ino, unsigned int d_type)  \
 {									   \
 	struct fat_ioctl_filldir_callback *buf =			   \
 		container_of(ctx, struct fat_ioctl_filldir_callback, ctx); \
-	struct dirent_type __user *d1 = buf->dirent;			   \
-	struct dirent_type __user *d2 = d1 + 1;				   \
+	struct dirent_type *d1 = buf->dirent;				   \
+	struct dirent_type *d2 = d1 + 1;				   \
 									   \
 	if (buf->result)						   \
 		return false;						   \
@@ -761,12 +762,8 @@ static bool func(struct dir_context *ctx, const char *name, int name_len,  \
 		if (name_len >= sizeof(d1->d_name))			   \
 			name_len = sizeof(d1->d_name) - 1;		   \
 									   \
-		if (put_user(0, &d2->d_name[0])			||	   \
-		    put_user(0, &d2->d_reclen)			||	   \
-		    copy_to_user(d1->d_name, name, name_len)	||	   \
-		    put_user(0, d1->d_name + name_len)		||	   \
-		    put_user(name_len, &d1->d_reclen))			   \
-			goto efault;					   \
+		memcpy(d1->d_name, name, name_len);			   \
+		d1->d_reclen = name_len;				   \
 	} else {							   \
 		/* dirent has short and long name */			   \
 		const char *longname = buf->longname;			   \
@@ -779,36 +776,33 @@ static bool func(struct dir_context *ctx, const char *name, int name_len,  \
 		if (short_len >= sizeof(d1->d_name))			   \
 			short_len = sizeof(d1->d_name) - 1;		   \
 									   \
-		if (copy_to_user(d2->d_name, longname, long_len)	|| \
-		    put_user(0, d2->d_name + long_len)			|| \
-		    put_user(long_len, &d2->d_reclen)			|| \
-		    put_user(ino, &d2->d_ino)				|| \
-		    put_user(offset, &d2->d_off)			|| \
-		    copy_to_user(d1->d_name, shortname, short_len)	|| \
-		    put_user(0, d1->d_name + short_len)			|| \
-		    put_user(short_len, &d1->d_reclen))			   \
-			goto efault;					   \
+		memcpy(d2->d_name, longname, long_len);			   \
+		d2->d_reclen = long_len;				   \
+		d2->d_ino = ino;					   \
+		d2->d_off = offset;					   \
+		memcpy(d1->d_name, shortname, short_len);		   \
+		d1->d_reclen = short_len;				   \
 	}								   \
 	return true;							   \
-efault:									   \
-	buf->result = -EFAULT;						   \
-	return false;							   \
 }
 
 FAT_IOCTL_FILLDIR_FUNC(fat_ioctl_filldir, __fat_dirent)
 
 static int fat_ioctl_readdir(struct inode *inode, struct file *file,
-			     void __user *dirent, filldir_t filldir,
+			     void __user *dirent, size_t size, filldir_t filldir,
 			     int short_only, int both)
 {
+	void *kbuf __free(kfree) = kzalloc(size, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
 	struct fat_ioctl_filldir_callback buf = {
 		.ctx.actor = filldir,
-		.dirent = dirent
+		.dirent = kbuf,
+		.result = 0,
 	};
 	int ret;
 
-	buf.dirent = dirent;
-	buf.result = 0;
 	inode_lock_shared(inode);
 	buf.ctx.pos = file->f_pos;
 	ret = -ENOENT;
@@ -820,6 +814,8 @@ static int fat_ioctl_readdir(struct inode *inode, struct file *file,
 	inode_unlock_shared(inode);
 	if (ret >= 0)
 		ret = buf.result;
+	if (ret > 0 && copy_to_user(dirent, kbuf, size))
+		ret = -EFAULT;
 	return ret;
 }
 
@@ -851,8 +847,8 @@ static long fat_dir_ioctl(struct file *filp, unsigned int cmd,
 	if (put_user(0, &d1->d_reclen))
 		return -EFAULT;
 
-	return fat_ioctl_readdir(inode, filp, d1, fat_ioctl_filldir,
-				 short_only, both);
+	return fat_ioctl_readdir(inode, filp, d1, 2 * sizeof(*d1),
+				 fat_ioctl_filldir, short_only, both);
 }
 
 #ifdef CONFIG_COMPAT
@@ -889,8 +885,8 @@ static long fat_compat_dir_ioctl(struct file *filp, unsigned cmd,
 	if (put_user(0, &d1->d_reclen))
 		return -EFAULT;
 
-	return fat_ioctl_readdir(inode, filp, d1, fat_compat_ioctl_filldir,
-				 short_only, both);
+	return fat_ioctl_readdir(inode, filp, d1, 2 * sizeof(*d1),
+				 fat_compat_ioctl_filldir, short_only, both);
 }
 #endif /* CONFIG_COMPAT */
 

-- 
2.53.0

