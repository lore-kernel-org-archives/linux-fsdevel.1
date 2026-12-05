Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480696;
	b=YwLMek+oMuZ/4MwnkX8ZEOpt5+3QQuWPXp32UzmN4Y+BjKoZM4dKrzugYEvhSZYm7amo
	 xVO8lMIGl1p5AkJuYQYi3h8eL/8eYGmCTYY30Zn7oBHgFh1B30k/Jp/7/6GGRFRKdIkOj
	 +DVxPC5TAtmGGLXYjHaBF/ZthOF9BNsK7BfWxpcPjPrP5w3i1LmI4vDrkB3VEyTr67V4s
	 Qo/C0q2MkALkFAzLqpE9CB5NzYtGJRuOhq4LxpkQINf+BqXcCHTC4mnbKPxShaYk17HJ3
	 CWRIwZQgJVWEFeDq+4hoPCDe1uiwlR9w9mEIg59u2XtEjzTFSCiFeAI8kjj6uQQ1raw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fDJnUkG7FvdmRzIT/slXXJNfhxARKcayWNK2CqOC9jE=;
	b=Cuc0P3mvtOT0is25jhGGl6po2qe0oYo3snGceOL/ZSYX6whs3ZuY794kQmczR7aji2Ba
	 yOfxBoOA9aDEwR8289QSw8A37SI6zmyAx8nhFnHPKceOlb9HfVDxfBRXIGsloG7O0vk7n
	 DuieYRwMcKYnDTylEEo2Zc5PtnHzUwoaN6s4Ow31dRNUueReD7AaA64qvSTHCMW9JC6l1
	 gxjL7oHIebnPLW6s/uHAaT03KoDAs+wqr6LLbZHMFRyZIFUcJ4HdvcPJvtLwudyBhWTvX
	 7x6gL/dDGYEYEpa8awZHLE2noa+++y0G9WawdAy3CXCooFmxcJhSYgvivzRjiT/8vAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZslVd22X;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB42606A330
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 14:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB42606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZslVd22X
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1583544f8f.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 06:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480695; x=1797085495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fDJnUkG7FvdmRzIT/slXXJNfhxARKcayWNK2CqOC9jE=;
        b=ZslVd22XK0vsK/TCBg0xlITYaDa1Aba+M7ihTH560N/zNPnmMfh42aVuEYwYLcR3oG
         LIk7QzdzejOVnP4HGyIQ+dFUbaMpsf/Tr4mSTa6hd8zSH42zeM7g2JVtbvjemE2UdTwD
         M2dtYbE3Ogz+Xz0VqIRoLpFt1s+9bGU2RGzR0gowQks8aKiHFWgI+WbsMiOPfiRTtzPE
         Nr0/IFN3wOad9CWwcePPQuyengl76Fr8OfGjDzeLyxJWg+0JSZyXr9rQfV901hL7s17u
         FBIgpxB8PLwr+SufTYXG4728kTPbUACTF2Sp2BYQ1Guz4wozRAe1TzIE6VDhZNDvh4Oy
         Z5aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480695; x=1797085495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fDJnUkG7FvdmRzIT/slXXJNfhxARKcayWNK2CqOC9jE=;
        b=he8lQHYpmLwxrHkW5e1Vic9NBDCcGjXVfJY3K0OwvUXX7cTC4mhp8Ird/3sAA+eS/Y
         PSzpvXzzZDEC5WUIvfqPb7664yQh8dvTxmsK2lWmi6A1RBUw7x5tP8VWXcoz5DlOX3mY
         5yOfLwexViyoVVBQj+mia/c1cHLMv/d5uies+C0k9b8NeRG1snQYJnH+hnyY4j/Qnkhm
         tnkfgthNx+vRLcS9vuccGMVq6ELnXCnhCU8rrgBbIH/VF9is1sexYCibHNwPI3+rK6p2
         K/FKfuzlZWOAW9N090NYGGjmcdmw9GbLqbiviXZrckhqk3UlFhlPgB0wtlxyvsxYeJVy
         WpGA==
X-Forwarded-Encrypted: i=1; AL+hErEGL7wXqJAXS7NzDJ1pOb7t8bVy0iNCK64kwaumNPw576am1eptWrtHT+UMBKeykYqbAtoKBrJPg5RoLZ2e@vger.kernel.org
X-Gm-Message-State: AB4q+uE2LZYtMWxx9INgHoYHpzNgHCICCN1OgOMOfDldWTmPvFGIR4gx
	F8q7T2p5yoBJcACNccbOWJ/MkDaQau7rjylyu6jkLViL2WUZnmeHKkc5
X-Gm-Gg: AZFdTZeBTl6MltjZvawiPybEulxs5w9BRcSlv4K5YYWJxCDHRnV/f7wKboF+01oiA+5
	FpUdPefCky69HLu/Nv0u7ft7MkVdLS0uAJ2aNIZ1ORrtd9eDjwONZF6J7RfCyLNVzcsMXcisSd7
	0CzcoN8yGkoh1GRS6T9YcsZlrQFgDgvKxQ8D0yzVSiCA4V5DLTJ0y7IhSZuoVXqiZ/uNdfE51Qv
	Jf1rW7R7BZ53xJBsKiz19T7YYIFpqs7GoPZmFYWBog/ZIeGfHaQOSrHfNgMoEWK2sORGDphEFeZ
	0iYQhMGHlTRTdZ+wJmEkF3xDCWAkkqd6mcSOR0m+KzLUKJ1mISxWsThG89tHrFcKgqqWmlulo9V
	xEqsn86NMTFfjH00bflmdyZqY62n44NPCEHLD2kK1a/tlrT+yvbZyVjp9pluAQn5mZEfroLyjxq
	xSs26yoQpGX75BJkWD5pBTYcXz10cXwPzr+vGhu+akwZ7opqfWPuAnLZRNM7dzZLoXrHx1057Ms
	+qSbJtidV0uLYc4CMtGgt7XrLqTDu8BdgAAe+8wq6weynxlpHXZVVkrHx+KU0k/Ru58cOMCcY/H
	w3SiN3OedwV+m4FyIBUlvZ7+
X-Received: by 2002:a05:6000:98b:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4d382e474c2mr7658636f8f.39.1796480694594;
        Sat, 05 Dec 2026 06:24:54 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:54 -0800 (PST)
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
Subject: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor out set_preserve()
Date: Sat,  5 Dec 2026 15:24:02 +0100
Message-ID: <20261205142411.164484-4-koray.fra@gmail.com>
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

Move FILE_ATTR_SIZE_* constants from the user-facing
include/uapi/linux/fs.h to the internal include/linux/fileattr.h.

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           | 26 +++++++++++++++++---------
 include/linux/fileattr.h |  4 ++++
 include/uapi/linux/fs.h  |  3 ---
 3 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..77e2f1bc22ad 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 79371aa93a61..d9e89e171f3e 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -3,6 +3,10 @@
 #ifndef _LINUX_FILEATTR_H
 #define _LINUX_FILEATTR_H
 
+/* Version UAPI's struct file_attr based on size */
+#define FILE_ATTR_SIZE_VER0 24
+#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
+
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index a13c7b32a1bd..f77e2b929f6d 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -240,9 +240,6 @@ struct file_attr {
 	__u32 fa_cowextsize;	/* CoW extsize field value (get/set) */
 };
 
-#define FILE_ATTR_SIZE_VER0 24
-#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
-
 /*
  * Flags for the fsx_xflags field
  */
-- 
2.56.1.dirty

