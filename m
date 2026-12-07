Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687544;
	b=kTTHKkFlF44cbhymNW9OuhEVz645H3MDG11RCFEM3kbj9M53oG7CQeJ9YAA7WWdDd873
	 xZODBAzIn+Z809H76yuxVKryyAR5CHLUEYVDPFy83IZlDIlTYX4uU+jHl2U5pIqP+df8Y
	 Z0WVQJFh6JEElL0wzoqvcu/iRkiGF+t7Krtv+3Gvlxmg0wun2dWa6p0nqU77m/WdrD6vf
	 yZl049wx7ZEbLhj2U4p69ipqpF69alkUAvyaoRi00/P+1zoGXpqPCHp196nAL6oi/yndZ
	 gmK3orKndQFH7mElkTs4Ol4Mh0BgT0yELhBmwYXC7Z2WY8FUDkJ06xom1GHhC8iNZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=monlk1lEWkYE6j4mKob0Jbt9jRc6e/mGTfIokEx5XRZsTLFCkwrDQTfusH8Pwqr0C9Go
	 3Zms+w1v6xwHXvHDeT4D2m6GUJExGcndI85dMamta1ldFyjMJvM3cW2gA0Y5R2d3m9p3R
	 vQqpw7nMphq2Kyc84yIchTEXWL+OOWyEdL5WJfdCuYoGykunYRImMhtCXgzj4OEVvcnEH
	 Ff8L5BWrMW4cBS2p8O5UF6zDdMByg0/mk/b5efsDMqa23BhJho6wS3STaXrRIwpZVzlHu
	 O3GxjKJwm7oUe2tUSS+OkmEzPnJnZhVUIZnO/aN9ylWrI7THQicmXd3nhgb//+ePGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5773A606A699
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5773A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso33105795e9.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687543; x=1797292343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=sZ2LuH0cdc3eTX2n2l50+9Pr5nX7rbVDmP5CUkOxpOv/2s3aor4lkWbhSeSPYp7QxL
         EXKy6CGDZSvMf6ZuS681o+yYhe+2T7jqhAUv1IwKO6+OqvKu5e5pHZzGCivmO1OU/LYn
         Um9ogZBePhS/1/Mb79x+pVmmkKqsaWCAH2JJFXIl7tdFv64Y646ZOyXaK0pAspLWsVDC
         gG2R1bveRpVXJrNOq1H/E0euaAbDGK++qRUsJsmIJwt4x1dhP2oz8uI8LOVHykhLaPX0
         cNIhSlOSsW3S+3p+REyg4F7uQnXNnjiEC0e02dwTTBrcTsLmCy5yjcJZ3W+/k855r6KU
         3sog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687543; x=1797292343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=KaANOsf/d5MyhUag76gjONG4Rd/I5h0Ca5mqtHP7W3xDTw/1pNig32GgwaBAlUvotV
         f5ekxNqCC7SEuSSoDnBk6Mg34Wm0b8mFivj4OGLcWXPmHooOEh4AwI8aehlM0/s9aZJy
         SOIRD8RTHQGl5KhoeplBDQdanJsvXn6oYW0uKzhVCZdadjyq5PHsCWjZxuzcRq8AmM2Z
         qG8lCCX8ZH1xcvA6KoBx3zrVLnnPVp6PRdLXIflkmhaTZrQaGHyi1UtkWY13DCeoZpmQ
         wUoRCNQlZ1kLmV4rZDeAa6K60L/Nztih8V204OX7h23IHOxzGRqNH4fvKLa4gU1u6p3F
         fThQ==
X-Forwarded-Encrypted: i=1; AL+hErHE6HXZ7uqx9LlysKqde0Xvy4ERhOAddv5qbvC3INyMNQxxz5SR2qE1cK2YUE74PpgecgmbEXaFwNDm8Nhg@vger.kernel.org
X-Gm-Message-State: APuU4Z8jXOZUy9Cs9CAGLHfrOH8hlLg8MBpFTLABB3iClDmqQQaXVnFB
	zTTDzpslFXy6V4Hp0MhplJKrXFyRkLsI8WkQMuFb6J4T+hOJPTlu+AYh
X-Gm-Gg: AZFdTZdyUx7++eVBYIJzfiJj2rMkX7jUAaBBMQunZs/q+DMBOoX5KwOvY+GSMS9EKu0
	CN02C+64dMQx+NJV8xOzWMg3YZbN5Dz+BxhddyCuSTjOpcGWWOI/BqLa/gH7L5ce6CvFud0W4Jp
	2tCuMQd3FHAP669B3DcTrrDDCn7OTINAV42A2PdBmwL2l2yNcQMT5P0Uw0DeQPtkyGa3w1DAGw/
	TU/GENimG1f+n9zcJ2WYAkuShLG/2eegLjUytDQKeesO0iI1KXzYXvAA/MxY/iip4NL8rlK72YM
	cfOSmMrmy6ZeWYOSakuVE6mlDwSCmcBjKS6sxMARELXazlOmeNIg5XnYRx1ielpaqSahE9JTpBP
	TA4QfudNEruFbRka+UQTSYBXRMt9uHdECu1CB4pg9OVvGGVMmXaE4u0xoHJ+BhyoQqw9xFYpMc5
	B9Vr8rqqXEek9uzomJO8pW/k/B85NChm0dBbj+atLQHKGXuo8dOfPDGRKi5u4Pen/v7kKAISYmh
	iH3c92rpK2zFA+G1jjRYoeBAVfBoitjfRwv8h9ZQnFx386wYY1MVTYJPogKec6/Oj5mWXXjgPU9
	0WcToUAKlDCqVUsXZMMwO1Kd
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr217844065e9.25.1796687542579;
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 00:51:54 +0100
Message-ID: <20261207235205.2180813-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

