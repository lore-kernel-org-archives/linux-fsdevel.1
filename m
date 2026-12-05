Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480693;
	b=rXfQ0aNrqps+QJ36vnMTrbAOf4bEI2hoZ6gR+abPn+cBYANLwTzCYaJekfY4wEfAGSW9
	 yOyMc4edUBPkyU2A5yglqGwafkzCQpyOXjEV8qGsoNuwt9jDD6o4W8GkPpjz1PT83yefc
	 ZqUI3U0h8I8WdGOlbjIMxibLRSkyzwEP2GNdr6biqy/sawJ449yP29wFkbp4srprRCztX
	 wWSpitiKpNmc15o9Apps0x03iOYAL0UmhiedTrEmZ8hCvDJ+aq+Omy0sa6WCOnL9S/Znj
	 Y1rOQnQTxsmJKXKiEKKE1q9iKe43jaNXP3A/xGScxKmRrvK/kbpxVgbM2IlqI9kPENg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=hDgzH0vftfI57CW3MijBI4q22enqPmwQUcmB7zgdeWZAD3lmsmJ0JvD38d6wi38zDmWq
	 fEgp9ABUI2iNF+eXELFqXobfzZRveK2yhLe6KRcmjtszLpCpOTYSAWI8+DsecMzW9oRL8
	 LfqcRtcX0UuMeUjkmXIclI5dWYQWP6ABkw0m/K13quL/oVhGLIxeIp7tK85iKN3FUyAqm
	 iQvNHseSwZwICpHHdIvOU7yB4ruplgfO+27tO0vVFg0LRu4OUlgOtxjkw7UCYzv6vXdPr
	 xBBNmvy94/o5rS+qTNPAXUObLyoDYDNWO2EatCQis3UcUmasiPdEaXjex8smwUyTt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y//Px3HH";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48FC606A68D
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 14:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B48FC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y//Px3HH
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso746331f8f.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 06:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480691; x=1797085491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=y//Px3HHdFWz3y7tZIO4/Oj/6ovrqwoOz+qO6XargpWcsRaai5WWsnU2aRohONFUB9
         4Y/5sWR3ztaYxxNl8gT/kHdqobWjWD17hdq6aIvQeTF3aEcVJhhaiPGAlkNUaNjCTrt1
         rLmkE+UHwzMSHQkav/SILivZAyMXtReUPBC+G2wvNhloud/dGiAjmtlSNA7z+zNhvPGI
         JKu+TEiDuo244Iz+ltwHD7XsESeX0O4H027JdoGCcNZlQ5s/5vnXA+7P4jePg5fcvt4Q
         vw2Q3AWbCgDF9phliB+9ked38smzPlk68DT1e3s+D3e6ACEgp11AXcNDEekgz6iO8UYM
         /l8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480691; x=1797085491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=vMvGIwDqZa7uHRSDXwRX3FfPtL/TOZF1UouoeZZcHfzAzjRtlkAsHy5p+iNK3k1Fez
         fY98DkHJIgb4twvPn2dx7HbIYCzAu5sfzjWnbOBBcTjmu55r8vkJRCyjaamxIz7+/evp
         FZ1UxeG1Abjdw/pHUayQ0EapPKLp15IaGdrr7OFoF9bVvPDljadclj5seqJZaMWwLs0D
         468cF3bAqSa+hW+1TTcBthcGI+mTgOc3JVCxRRgrq0W0YyfD+4TFfOiXd433h3Jx3+tW
         haySOE1XUmUrVbnth17k96CmFJL0dIY4O1e1dijmhjgeJ2bBhOg1H7EVjcyEwSGaH/Ki
         6OyQ==
X-Forwarded-Encrypted: i=1; AL+hErHn/hdTUX5d7w7ttls1C2pXQZktwVyeXphNy4YfzP/m11n5sUPsZzUGy5eW2BYnlluRI4rbfSLkSXS244Qk@vger.kernel.org
X-Gm-Message-State: AB4q+uE5ew6qF+BsUHw7x5iAELZt5VzEUsr+P8sMR8Aij4+DZyxYKutb
	XVFYh9R8Shrb3vSPzmW15ggHXI5tkI2EWPILRSy2369XYurA6f56zRmO
X-Gm-Gg: AZFdTZdssMW8uU431bkOeF++xbpfVCM/pDotgRSpmVPVG5Gk6la/91/LKhCROgPd0fQ
	zcHZ55kvt33hPfBXDFxFgAAMs0Mee11VX8VPvay5COpsz/UrgJ30y0kpU1tOICoo8EScBDMxJSD
	B8yA0138wwigj4QFln7IAUOrbmGugD6xlBLa+BclztLLNR8ZApx9TqsmvrCFiobpqWGZNMVxmfk
	EjpR8DG5tHpo4VN2rgLxDGQ4EIKpKMF4qE7rutucPOK2dIUFQqvd/c+SkKcroewyncuqrcFGbPd
	YDn1x/UspdTdB0IjSqrw8uF4JqEG4Th5hijRhk3fKxm52jX0iNZmiXG2P4nghWgrdyznZdn0Ori
	Gmknlazo3chudr7qFyuiMnTT9RXFp1J1OXnsmPddfPkvcRjcC9jpfDjpPN4GYq3fBzAIvPX8Shr
	5cd8emyJdRYs44aSeBfW7fpjonM3XNV+Y4n/GnQ5odrO31dHQfWBq49IOZ+wOUxiEwnuQPF7afG
	St3ENstCXmQA2HkHgwihL/1A44LJNuHcs7LAQg6axc5VnfGDshHObc8ykN0+DakYvpfxnKxO2mE
	u4W+6PpMUFz4ttyFN2XmrpxD
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr7656366f8f.40.1796480691154;
        Sat, 05 Dec 2026 06:24:51 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:50 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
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
Subject: [PATCH v5 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Sat,  5 Dec 2026 15:24:00 +0100
Message-ID: <20261205142411.164484-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

