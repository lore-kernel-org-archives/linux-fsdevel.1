Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911383;
	b=jBJ7owfKuRE5wYJI2YJ8z0OU6fVlIbSF9w5od4xCIxZYdrAik/kVsNMg3WrB/+PXfnNX
	 /dZUk/csvXi0M7zu7fMqlIaNRKYzumT1EJV/y0EH4Ses+Z03C2RbLg9LMk7UdM5xJx2iC
	 PbqCK/fO8Q0xlUlXpRbW9WwgvnF0o3ZR9Q9fybEVAyhIPYciijoMg+UMCOrkG3CdDjK4y
	 YLb8EPdAqUDevMP08QLEZEUKf46FFe4FGInItDzqq4PJ+yxMpwxdSVI73fhR+aH97B+6z
	 81XTKAvbk9oYYUT4XuEW6dvYmJkQLZITR8WvBq52YzfQFHzOJDrOrC5+QQBLDLR6fpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911383;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DjT4dTt+G8L9LAVqy9u+3jmZB6tE9zlrk53tVxl5MxM=;
	b=NRauNKeeHrGXMNV2Vh01QyzAH0b6zjz+Wv4px97Hke7psDYexSSr3UTyTaj8CO9vW7DQ
	 Cc6TimLKmjHrPaJK6as2LFbUIIyQYnXmIpOXrlalySeEHA3UECliHvGBPYpB636+b4Xns
	 XONR3+4aO0E0/Mu9UzBPQXzVLXhd7ybowTu8Rm+UIWwymqWbd3EzpFlP5D/aSBFCrd6v3
	 y5LNtSiLiAKZi3wSuJ4vVCEuEO3yUKfVDsqoozVBjwA+qOQnXtvX6YcHxR2OPsbym/b4O
	 pxhfhTfJQxsTLYLOzWgfDnr1kcsknxtSFg2gxEsjhbt8n9ORILbMVOnCholCHmJPcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDD3nsfK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4F3606A32F
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDD3nsfK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 163771F0092B;
	Thu, 10 Dec 2026 14:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911383;
	bh=DjT4dTt+G8L9LAVqy9u+3jmZB6tE9zlrk53tVxl5MxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lDD3nsfKp9qNwUMGnRGiQoAMpsu9vLSnQwzUEsZR4RFnES046/NWwKdiKGnGl4W5T
	 RX305PpkdWiBD7d+sYmEqeSr8y1NTYi9y55t7LF6UlUFxW5zKPLzgX108FPb9SGmfD
	 di9eX3DMsy+QHrMqJbl5DdCsootjc8eGPbYpP4MZimO+eMKbM2wHY6Hy1+FI+TzOWZ
	 iIaMGMZoRIxUzKIikSM8C26g9gh2Z3krbVAGvJmJK/F+JYepQS2drAnrem8516Vrny
	 MgphqG1vp/SZC0066lUPfTK5CbVlsnO1PKJ9/NW0ViUlm7mqcinnxmn+Rdha9csLyf
	 MQikEraeWK3/w==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:21 +0100
Subject: [PATCH 07/32] alpha: fill a kernel buffer in osf_getdirentries and
 copy it out afterwards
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-7-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3516; i=brauner@kernel.org;
 h=from:subject:message-id; bh=/P1EfdEd3uzeoPF0UfOLMVl/6uo4VFqG1jaUV7OTGiE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDbJ7Y7IvJcK/XNgJe4Kh8R0Yi1RX6i+mLl4
 dg/2+fHu/OJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw2wAKCRCOsFbVPuyx
 LQCHEADJFbxj3KY0Q4UgRMyB34V/0Zu95mw78P3WCxVUjr+sDRpQSv7gqSqT5sRf/aYQ+6L3CsU
 XDW/dWyGmifXRkevgqMJfPmuHPY7O4XRiC2KxAp05bxXypdPf5gJ78fQhs4Hj4cyrRsowBtXtku
 JPEvjF5ESuupfEornDPFHShN/xVITlGcF0Fk4NlHAfxaDOIbmrgmlENHC8fcp9xKHeeszDXvHQT
 +RV0Jd0it8NxX7j8mBz6NyGyYwnFcFLd21kedAH4aQoL+4idmyh3y5iSvY5Mm+VJk5h66Jrirh9
 vwkvJbj6TpRxZEFCwITtFYrBZkq515P4yY3D+dtaGrRokmeDegFaKru5Yn9JLTyHEOd/cZwZg5r
 jtbCVy23B+GhD7ncLtsaGY2mIE5pziKFoT81pqnrDf9ga1G6NUuAm+Bt50m3RU8CuR3xYaQLjnY
 HoiSHrWsHho/e1xgSyJqnzyUSZzRtA820DsHK7Ec3X3LCo/62Vuz53dpXhxsit47ubTZrRLfThv
 8lJDX/pONN6tBAdWkYOpJHSjYV32e/L6yeS2LXFVuHXX+RZpAnfIQzjj2Z7GKJH7CPDA+C3DNXw
 1iKE98i1FkScWhlKOqXW9LQJDDln+lt2lN9tAosmf9jPt8rqPLCDPfNfFBbUJMoVwzhGIVLmFo0
 xGBp8z5a3Zn8NbA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

From: Linus Torvalds <torvalds@linux-foundation.org>

Same as getdents: build the entries in a buffer of at most PAGE_SIZE and
copy it and *basep to user space after iterate_dir() has returned.

Christian Brauner <brauner@kernel.org> says:

Same fixup as for getdents64. A failed copy returned 4294967282 instead
of -EFAULT.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/alpha/kernel/osf_sys.c | 68 +++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 27 deletions(-)

diff --git a/arch/alpha/kernel/osf_sys.c b/arch/alpha/kernel/osf_sys.c
index 61d806176213..fb2f74cb9ba7 100644
--- a/arch/alpha/kernel/osf_sys.c
+++ b/arch/alpha/kernel/osf_sys.c
@@ -103,8 +103,8 @@ struct osf_dirent {
 
 struct osf_dirent_callback {
 	struct dir_context ctx;
-	struct osf_dirent __user *dirent;
-	long __user *basep;
+	struct osf_dirent *dirent;
+	long *basep;
 	unsigned int count;
 	int error;
 };
@@ -113,7 +113,7 @@ static bool
 osf_filldir(struct dir_context *ctx, const char *name, int namlen,
 	    loff_t offset, u64 ino, unsigned int d_type)
 {
-	struct osf_dirent __user *dirent;
+	struct osf_dirent *dirent;
 	struct osf_dirent_callback *buf =
 		container_of(ctx, struct osf_dirent_callback, ctx);
 	unsigned int reclen = ALIGN(NAME_OFFSET + namlen + 1, sizeof(u32));
@@ -128,49 +128,63 @@ osf_filldir(struct dir_context *ctx, const char *name, int namlen,
 		return false;
 	}
 	if (buf->basep) {
-		if (put_user(offset, buf->basep))
-			goto Efault;
+		*buf->basep = offset;
 		buf->basep = NULL;
 	}
 	dirent = buf->dirent;
-	if (put_user(d_ino, &dirent->d_ino) ||
-	    put_user(namlen, &dirent->d_namlen) ||
-	    put_user(reclen, &dirent->d_reclen) ||
-	    copy_to_user(dirent->d_name, name, namlen) ||
-	    put_user(0, dirent->d_name + namlen))
-		goto Efault;
-	dirent = (void __user *)dirent + reclen;
-	buf->dirent = dirent;
+
+	// Clear the padding and update for the next entry
+	void *end = (void *)dirent + reclen;
+	memset(end - sizeof(u32), 0, sizeof(u32));
+	buf->dirent = end;
 	buf->count -= reclen;
+
+	*dirent = (struct osf_dirent) {
+		.d_ino = d_ino,
+		.d_reclen = reclen,
+		.d_namlen = namlen,
+	};
+	memcpy(dirent->d_name, name, namlen);
 	return true;
-Efault:
-	buf->error = -EFAULT;
-	return false;
 }
 
 SYSCALL_DEFINE4(osf_getdirentries, unsigned int, fd,
 		struct osf_dirent __user *, dirent, unsigned int, count,
 		long __user *, basep)
 {
-	int error;
 	CLASS(fd_pos, arg)(fd);
-	struct osf_dirent_callback buf = {
-		.ctx.actor = osf_filldir,
-		.dirent = dirent,
-		.basep = basep,
-		.count = count
-	};
+	long base;
 
 	if (fd_empty(arg))
 		return -EBADF;
 
-	error = iterate_dir(fd_file(arg), &buf.ctx);
+	if (count > PAGE_SIZE)
+		count = PAGE_SIZE;
+	void *kbuf __free(kfree) = kmalloc(count, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	struct osf_dirent_callback buf = {
+		.ctx.actor = osf_filldir,
+		.dirent = kbuf,
+		.basep = &base,
+		.count = count,
+		.error = 0,
+	};
+
+	int error = iterate_dir(fd_file(arg), &buf.ctx);
 	if (error >= 0)
 		error = buf.error;
-	if (count != buf.count)
-		error = count - buf.count;
 
-	return error;
+	count -= buf.count;
+	if (!count)
+		return error;
+
+	if (basep && put_user(base, basep))
+		return -EFAULT;
+	if (copy_to_user(dirent, kbuf, count))
+		return -EFAULT;
+	return count;
 }
 
 #undef NAME_OFFSET

-- 
2.53.0

