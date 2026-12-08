Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751985;
	b=vunuamXGQ1/B+/xs6BxFF6P1TuaOKXGi/Gl8cybhjXdOTA4N2c4RXroR4vJvKMbNJqND
	 iHICGWvx53b0VM/RUXJlm8uZLG89X0CgYxxNLgH7T8xb68+gNnXnd4JnsUfvQ4r1V8n+d
	 Zo3cqBqtiZIH9A1bWSylM47rVog1JHGt0If7DA2yxauDd6hutulWjelrJjR0VHmxHXQcS
	 CqjWcJw0M9TGWpNtimv2Hr0qItT01jeNSRA4bnKetIDkFkTpAimhnhHGzbmhd32K1aFST
	 PP87eKXhWuNmrifiyKsRPQsY8euxe4fDM2zjDWH9zPmj5tcoPEuGbULXgK3OWecvVYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ho795B/Fr6cW0gg+smfILrDBu/5AXXv7tW7267R2HMc=;
	b=DNOt73RJim8Dc1WJ8EW8O7v46wJqgM8CnAHU68ao3m2tflqeqcK1Tk5UOZK02FNPU57D
	 2hReXSl7sSFnCZjrd0PyDszay5VUmanLX8NAxM/GtY4bZcjNch0OTVWY/+fwl8jI+cnWH
	 MW7mV13f3moIaLmk8Sv3uhfbDEqOGot50/O2Ckts60bd32cpcPdAQ36HOKCIgRizau5Bk
	 TeixFp8zgIHNyJzp6FNXy4xe1GWyq5PZJgDWDjSodElfzOD0PA3AGz5CZaVa4atCMUVNf
	 cRW3sO5R4MQ5Q7F7dCByR3DKxZpHOdUBbV6n84XRP1SAgbO0L+Fahp27COZnxFGZuKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaQeJ3Qh;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88985606CFC2
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 17:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88985606CFC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaQeJ3Qh
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so71432f8f.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 09:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751984; x=1797356784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ho795B/Fr6cW0gg+smfILrDBu/5AXXv7tW7267R2HMc=;
        b=IaQeJ3QhH3fp42mFmh2/4M4/gys9Lt2WmIoUxCwadqxLbpWHfYMv2D/v7Esf7tPljg
         sJ6H+qoHlddRy+yEjlUn5OCUmdZC4YX/x7UVlQBnXLGtrYZrksW7arFv4m0/cLlpRnrp
         0YWdb/pAL8XF/zcqc89VflbDxryZLAUyqkuZBd67AVHdV8taEcLXplCEDLLA43CbHW11
         T17QZt3LDXxrdr32XugbyB31Bv20JVPf31bCzqaHi+QB5JOWB0U5712hgTQynxIMLevi
         K11z1WynBBID4V41nWqvydqvex0LD2MKL5qbiCaMKnwA4fa0RyNaqWqXPMFydlj2RCCM
         XeDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751984; x=1797356784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ho795B/Fr6cW0gg+smfILrDBu/5AXXv7tW7267R2HMc=;
        b=DKuBaM+fbsBLIk+N1dldK5ZXWIF8G3ZJ4s9bFvmasnw7DujBFjGJnAP27i1/THWy6n
         iroekbJj44O6dXqMHy590lvn6sgQy286wC/9rXgnnS/JjZA2ogDuouDhgiZXnfBs9Jt1
         Yvvm00EQUeiomG3kFc0D6TpWcbdAGL64SZ7w4dFXd1yTks6z+Y4F+MEcBMyfuhsM2e2x
         5BRMVqYvfD3Z5wsmmHPVeZLRIl7ULubnylr4Mxf2iAAxnVgb0T3gWNmhT6irW297Vtkf
         eOoMy42lmRF/60ajiPaV/4pm3tEHGM5Bc8t+U+vlVstRewuaQZwWgI7Pf/D0SqQxNlFc
         nWRg==
X-Forwarded-Encrypted: i=1; AL+hErE1dkf4fkPXfhMURIpi6AlofFnLo49SJv1irz5BP7A15JRbLTZiFEMBDa9mQQwpVeSQG0Hld2rLIwFlUTHM@vger.kernel.org
X-Gm-Message-State: AB4q+uEBVBY/s105N9tVfws4FapXCfPKkwzKTp4dKj6Mf2JMo2MN6aYp
	NAxoGxH36M1UDWAMzdQgtdC6+J+Ul6murbd6jF3zq26YxYL/3MkCLyQT
X-Gm-Gg: AZFdTZcYKuNrNjuYYi3u/kFuG7UxGkRgAQCymwQlK7QdBXvB2NUFoDjqYpq2ElClUh5
	hVlOWDsKQJz9pNLz3VvaWNh1ezEMUKnk8xecSr42LqXWEr5Kmn+E+inJxjCS+M0r+biWMved9NI
	KZ8/XK37Es8khuyaAwU2E05xJa4sq33YKE2dfJnCWO63lcGeYAhKeCcS2gCqNWPh5gdlcdpnJc5
	us5m1c7jpLAzroAeoc03Ghj5vnhBySORQtYchSBwtGtrTwLc4rwarw7BNsMkqgp9tIxLUEzWwlF
	+3UwtvJPhbKcYsa7XVdizK6aYN/pZynoTq/TA9YQKhHuFWQW3ir+pxI6SrOtN953ZVIRt2uzG8S
	AJuGFXVUJg9LuFgegH0SDjITLYKvIiX2Ji7xJl5Tpq2siRVjSpvqgpNMaIKil0svOB0XKSIb+eb
	0MXd0fzZHvzB2d/iyCsOXqaRUFNYLNpZkH6FL7wlhj1TWFsUqM4caqYudhfBPdYQSHMZG6nwcpH
	QPNP8yVrCmO7Iv0y42thuI/O+rIaOkYIPhAHh+m0PlVhkBl+/nk1a44r+ECJQ1pSoqeYZ8TZQik
	8Lk5464I1fQiMRjirqosPw19
X-Received: by 2002:adf:ed44:0:b0:498:88f:14c8 with SMTP id ffacd0b85a97d-4e045d5d700mr166166f8f.9.1796751983808;
        Tue, 08 Dec 2026 09:46:23 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:23 -0800 (PST)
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
Subject: [PATCH v7 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Tue,  8 Dec 2026 18:45:54 +0100
Message-ID: <20261208174557.468649-10-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
advertise them too, in preparation for upgrading ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
encrypted files and rejects the operation. Fix this by checking for
fa->flags_valid. (This doesn't happen with COMPR because it's preserved
by not being in COMMON).

Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v7 changes:
- add FS_XFLAG_COMPR to cifs_fileattr_get();
- correct commit message for fa->flags ntfs fix.
- (drop RVB because of these changes)

v6 changes:
- remove ",ntfs" from title.

 fs/file_attr.c           | 8 ++++++++
 fs/ntfs/file.c           | 3 ++-
 fs/smb/client/cifsfs.c   | 4 +++-
 include/linux/fileattr.h | 9 +++++----
 include/uapi/linux/fs.h  | 2 ++
 5 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 1ae4cf0bdea8..12a7fff252c7 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags)
 		fa->flags |= FS_VERITY_FL;
 	if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
 		fa->flags |= FS_CASEFOLD_FL;
+	if (fa->fsx_xflags & FS_XFLAG_COMPR)
+		fa->flags |= FS_COMPR_FL;
+	if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
+		fa->flags |= FS_ENCRYPT_FL;
 }
 EXPORT_SYMBOL(fileattr_fill_xflags);
 
@@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 		fa->fsx_xflags |= FS_XFLAG_VERITY;
 	if (fa->flags & FS_CASEFOLD_FL)
 		fa->fsx_xflags |= FS_XFLAG_CASEFOLD;
+	if (fa->flags & FS_COMPR_FL)
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
+	if (fa->flags & FS_ENCRYPT_FL)
+		fa->fsx_xflags |= FS_XFLAG_ENCRYPT;
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 50be49f4c913..7882e256133e 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		readonly |= FS_COMPR_FL;
 	if (NInoEncrypted(ni))
 		readonly |= FS_ENCRYPT_FL;
-	if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
+	if (fa->flags_valid &&
+	    ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 3ff7295908f4..3c3ec5ec198a 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1305,8 +1305,10 @@ int cifs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	u32 attrs;
 
 	/* Report the cached SMB compressed attribute as FS_COMPR_FL. */
-	if (READ_ONCE(CIFS_I(inode)->cifsAttrs) & ATTR_COMPRESSED)
+	if (READ_ONCE(CIFS_I(inode)->cifsAttrs) & ATTR_COMPRESSED) {
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
 		fa->flags |= FS_COMPR_FL;
+	}
 
 	/*
 	 * FS_CASEFOLD_FL is defined by UAPI as a folder attribute,
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 724a71287b74..3c5727fe45ba 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -11,17 +11,17 @@
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
- * and read-only in another (e.g. CASEFOLD).
+ * and read-only in another (e.g. CASEFOLD, COMPR).
  */
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
 /*
  * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
@@ -29,7 +29,8 @@
  */
 #define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FSX_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 337bb00b0e64..54d970dd30dc 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -295,6 +295,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.1.dirty

