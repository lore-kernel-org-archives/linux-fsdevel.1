Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687558;
	b=0S6pfOPtuWMVrRN2/jDe/1WlBOfaVtakShfOBdpIR4R4w32dS5IIia5nDg1VVnBq1nvU
	 GvT7Ae6dKIychWxgBuOJaX6CRzzEVVTgBOcS2DLZoi4hm5YlypagvJ0nHseIph8qc5/Gx
	 ilTUElCS5wzcgOaskfjlQ3KAfipEBU202EeujS6j/csAs++QLckhwHx5mlR6PNub71alO
	 S9ulNu39WfUEoecW9zYuPgMKHcRbSCi/ek1+wdNQ5UI08fkjYxwYrV7j1vvSwuoYv8v6L
	 U4s4UGX4+0b8UBNPRCFF9lU0KM8bimbG1MLU1KsV1H9YyiAotFgd+KDNCJDsCJp/uwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PgdEAR1ciGovVGFFvIFJAGv96KZ1EOoAmEpgbpeSZz4=;
	b=lwMPCUfAV3yprxxmAGuopX2iVM1lNAHq1bOmpmG7GU5IFEPCc7jyCjzSYNTxL0ttxjSv
	 zb8wkESX7Xov8BZZfW2W2Uwk3488ikb8cHu8Q3dP+brb1Ao25rtPwXE2scdkBWpgAyBew
	 1H4pYQC3jau/6jAJtjKCIgyWpe4NmbC7Xuw0NjLzZSl+wFDfg0Q2C0r84wvlC9SuR0RYg
	 yTbkit6Ah+suTjf4JHGFSlHLSn1yVGIWgt+xmC9Vu4Lnrke4B+j1QdlVq4sS5W/559xoC
	 QXMPLQl+wCWIJm+x2v8/JMVbVFH3zbko2fuuVr0m46GTIj/isAo7drEXnjM0jBTJD3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOJhi496;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB33560718CC
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB33560718CC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOJhi496
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3247897f8f.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687556; x=1797292356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgdEAR1ciGovVGFFvIFJAGv96KZ1EOoAmEpgbpeSZz4=;
        b=dOJhi496v9PoQ382g6izQpqATATCqhMCufFPGUnnf+t0Tw3/DeVcsWrmoJfO0xc1P7
         8tin5/FDD1XN0xg3I0K6WoRT6RmHQwdbBZy7f2IxUz9foO2+MAQV6jijmE7+ygP93Ncp
         i2zeoZgM6+Ft4Re9brlBEukpOXaym2UZKNvLMn1DfdKnxs+/nW/zvl800oo4HmZN5c2P
         tnwk2pDIJIXQAwT1/bwsVsVbxYjx9uUaM2ZdpjMhoD+kAhDWc5HDNWlKO7jLatY+832x
         kb94lxWtDZset5VpRGBExBr2u5qIPsdUZrVfCo9u+dumaWL/3yJq22rUyeaJ7bOc8jw1
         npNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687556; x=1797292356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgdEAR1ciGovVGFFvIFJAGv96KZ1EOoAmEpgbpeSZz4=;
        b=AaMvqEmdwTHoQ6I+LxxZjMd5z5tFFGiEVph485eQ2ciRj5YMjGkJjzeaud9ISQvQoM
         Lf1qZQg1KXHnyrcyCtV1aiUY3Jo7hUx+KTSOjHXis8ICEAUy1LNrZO+hs3G0wPO6VAbl
         ddKdW0XVjX0QaAU3I9njqIlnj6vNozcDSr1hs/fekcaXmxhiUK46n7dB5JibHXtJLjjB
         DTWq9hYzuZKzxUDcG+DXnOKVBUcOu17Re9VkieoPfMoy9KQWJntDO92BG8UIVJl3Z4cP
         4lyQADaBmfLgqTbNawIuueKLTLLokapBYsaYj0V2BvUGUf2gRlzpnYCFD9Elg7oulcG1
         SmEg==
X-Forwarded-Encrypted: i=1; AL+hErFq8D/XxjIr3IpS0IewUmy+xPVO3BlTPN87OpfwGkgtz0o4duhsQ82bF5qm5ookameDSHH/i2d+4ZEOILxO@vger.kernel.org
X-Gm-Message-State: AB4q+uEk8WGKw6db7+SgZJ4BlVT/H1oqiL2ux7tMS4/w/qoLTQGEdtkM
	odyaItAm1d9XFzmTrh9Jl60ByrMTfyPrrxFEXdrQS7TBPIut7Q7Rgalp
X-Gm-Gg: AZFdTZdF598larhVlmM2sUUG3qUrRXLYIowgU7bpzjLZVcUxWG+w6w080I5O0R9W1Lb
	CSIsgzST5hixP/C+fXJD0bjacTk8pgOHPaEdmI521oH9w4cWkcenoKlPuTK8Fz1O8yDzENvYjnh
	plkDxIiYOWjTjljvtrBUkSIghnH/O096ePjFBUsTBxlkQRQpmBMar07zFwAgLRj3yICn8ksPmhW
	+ysOLTXIpFeLRDZBrSeZGuaNyPlBU9GzWKmFYdrsLhPdqVrp8ov3O+qFQfkuRGGeVju3xYejcan
	O0ZF0BwA7W2JxWnRvbEp3CMKF/1bPPuzdx3gBM/uEg1xNLhSGsJqXSfETFdD0Q2+L5yNASrCqjx
	VZJneLiW1w6M4aJHDQ/U2OZTt7e+RMjmHBYzd+rJqQwI6L1KyYitUygCOOTPsin3d3Zu0fGmqSd
	7qiDh/FMX2qJrGLCdaI3xLF++1+exRHLqeNo2QYieSJkP+K92YtZ1Lqa8O1Pk4r68dfi/lyyveP
	cOkqXFjCN8xKm7K+XYwDZuxQ222gvIzT5lSbCHilXlnCa4tCEIVqkCHVF+cAV29r4hyFwljqJ6+
	rXQDMTBgQKzxdmk2HSMoEIdj
X-Received: by 2002:a05:6000:2881:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4d1eb8cd405mr23158583f8f.46.1796687556343;
        Mon, 07 Dec 2026 15:52:36 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:36 -0800 (PST)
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
Subject: [PATCH v6 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Tue,  8 Dec 2026 00:52:02 +0100
Message-ID: <20261207235205.2180813-10-koray.fra@gmail.com>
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

Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
ntfs sees this as a change on already compressed or encrypted files and
rejects the operation. Fix this by checking for fa->flags_valid.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- remove ",ntfs" from title.

 fs/file_attr.c           | 8 ++++++++
 fs/ntfs/file.c           | 3 ++-
 include/linux/fileattr.h | 9 +++++----
 include/uapi/linux/fs.h  | 2 ++
 4 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index feb67b464373..a294ee814a2c 100644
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

