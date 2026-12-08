Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751972;
	b=QqmKDc/t4o+5mvUGfTK0yTvB2dn00dDpO3rRzwQhpZiUkypEDKttMECIAJob5jHKWxWe
	 RdpgPqf8lbzpUdRn4g/N5uewst+nWEjv1SzeW85QvWn1FEy3GlrTAHGjttPKo0Fmgtsm1
	 nmlntjsXCSUYZ7do6c+tSEEOS8JTeph4Z7L9AA//mMIHQFEWV1ZyIh9Pw2JrFfCr0wTtE
	 SGgsZgNwoJZiVhq/LgLZAojMlwvj5Adp/+nUA6L7rVNDOyBfwdJCkW+oarFX4TZESyn+H
	 2ivCwm+TrOcrAnX58Gg0DDH0Ne2Vaf62MfbIZOJpgbx0aVxKSUr5+oHBVKCM8+zWswA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=rLqxTCNYstWLP1vltxfIaGztmChAHJgZivcbNQNpGjtOLkhof8ZCK/kHi20DrJqjKeYi
	 51ZgqYLDUdMnvkCVZuj8kQND8u4fbPpMVJPgxDE+oRDF/mVNQOGdimknWsaMSShsplmU/
	 ClEak7kgRO9nbOMM1C+IvkzdVEat9DecVkY5iTAU4ft3Od97SOxaQ0QvI46nlsy9WuMI9
	 Lknaf7ZLYarlDg2KhCvX1D7eTQ7vPlESsKzjV4+bN5NPXkIhJVqW2jY2hQvi4BC8RwVbC
	 FSy5M+CDkHMz9ZB7/uukA7bnCnnTA5wOJHJ/g1IM9YItHgPDXw8SzuuaxT93lvj90Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2B5606A6A1
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2B5606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so83493f8f.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751970; x=1797356770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=yO+KkTvFKhSm86vap6UgVGnn9orOSO6btrddtaF/ACZfNE5PXAGrrPhOkmlMstae5d
         XYt/Dj5iWl/AmoNO9AtH4paUnG4g1v1dN3OJUa599AQA9m9Pm+2yB2vdSnICfpTmykZF
         HZqS5DqQ+BB299Tgs3XDvBxT9I7cFeE6Gq+0KFJizUl4M4YPpZl0ovP1nL6ccYtciDUp
         GbnHGbnhCiu0xhefJlMSjOisCIlNwfIuhazUdmsjSUZkbxgEAcPlKUJ6/wLH9N93ziQl
         6iM0+oZIvW5C8+HbdgU366HKqjLyxybfV/498rGrfkbhNqUTHmzv27pMZglUdMa5iYTE
         0Zeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751970; x=1797356770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=KQhboDG3X6EL4Fbbqy6kTLgIbC+3NT1qdOHJKbwAaFejcUvXX/oUegbZNrP/NEXC+v
         7CAMoAkPGMIMmEOzDRj/mJrlQN4BIm8+JE9l4z1fYQuVvCOuNNTf06NTZzcz9uhJjebE
         oBtPLJBxjdtWbD9q7PpfaUMXDHBJxyyNWj9rlhHJSdxQZoztBN2AzB3ZJnOOArCZFz32
         IMZqFcgm8ruPmdNn/phIGuLGEnEBldcxH7Kf1bK25OIS5T+9xbiUIhgVG6HQKesOCIZI
         0Q3asdNTCJjJWryTNmPDl+vx7nmaeBo9ErrO4zCECLglUhO51+Qn9l5jSEFfTgwDX6Ej
         SBjA==
X-Forwarded-Encrypted: i=1; AL+hErHRotdd0RGrgCy0dZ8k89yJUeJqQ8KhoMBplNbVZPXOqpms6CMqfewPj0AAYbVq/cKdNT1I60vajl6oVW/o@vger.kernel.org
X-Gm-Message-State: AB4q+uHbci7SzcPaWC7ytOcH+C6yhYmLfx4rC3BPT+j947GZF6RG8Kbl
	2BqQPsk1+DkIq86Suw2K6DGtXsYOelqTGkfYZX/zHVl6lxVrAE0z6Ya9
X-Gm-Gg: AZFdTZe8clHB+tihGFLe+06D3EcxDy8hcWr2jpGECE5PMLuDavpUqCUUuh2dISkYZI/
	Vrti/0UrhyaI6i34CYu6VIbtfxc8KJiGUJJaawL/6WiVg7TPITeEz62Dpv6HMqChZI+pOjPWDzD
	UqaD5PPTgPdYz+35UIl6VbDOr4CpznAhmedokMJhguR53kdGOgHLph8EwAG59hia7dZStHemV5B
	QwAmNLo42XzW7agz+ze5+/QH0j9/7xjwqejRCFAtw0PRfQu72BSeFvrVnEh/hCuCf+O2aYcWS3I
	ZIMBWHKKqavKEKdXYgEmshT+d4C7xwTg7I8XsLKQsY+PjF8RBnWqqso2toBJjLO7Uqn65pZ4RJ1
	VfbjuYc6BiLH9f4VHL44EF4BNxtHsBq6rPo7Oac2t44eIjdGg/TNlkjw4gkj+5KbA07sQfbJNvD
	nTW9VO+bVXp1RUpsxWAMtCQmSTjcFkPGt3VO4UndTVI42ewolBYEL82faY8cSXW42n5ILqxz4cN
	pYN0izXSvD2p8HwZ+mTklA4ez6v5i8oPffTrAUGH9BvbsOV2PkCcJH1vGZNTQyaLicBa5tJ+J5S
	ZqY167UkYU5oect/oeoOCFDO
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e04c020eddmr83806f8f.26.1796751969981;
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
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
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 18:45:46 +0100
Message-ID: <20261208174557.468649-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

