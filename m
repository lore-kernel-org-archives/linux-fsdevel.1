Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480707;
	b=Z43hjvvs3L/nCsd9IbBi0rXIJDITNAY8MprptONEvu46IFmn2R5bCipe4n+cI5d23Vm/
	 ne2jlhK0V0aMrJQKnNmZMMWDf96pQHVSrGGN5t7qZFQgZj+wTeJRGWSr6s1PoVybqXtsv
	 nllMtRZNt8MA76QA+1mX2l75MPBTIEf++rdhxN7rx1n6OFUJviJztZA/tqSBrke4CdvGI
	 z15Xm1AER072BfEvIV8wyXL+mrxh+PNj0lmO5j2I6YZVq36h5v5kHD5solETVhXR3dzra
	 O3sELO3XDfQlyncvlaHylazhuwS4wCA00+WnOatCe9GVaxlGqEtllT/NNAQYTu1mErw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cBSDOEpHp6fGnLhu/JvbA3a/VYza8KhbvdWc4wLZSb8=;
	b=cZUxkThPvoIFkxFiMWnN0BupcSv2pOqth6in6Tpp7Aj+34GCkLsdzHJ2B7OhoxfbePQs
	 rzdC9SSh4ZXGNoBHPvk/efTOZvDdgUBMlR825buP2WgB2CrVW3OW1WnyDUX9YTmY2g7QD
	 aYA8TvEM7+JkiNZCZdoza6eG3yKNr4dvxUH+sNuRc9AlIlPChOxRWGi+nDRfbuCW/getB
	 F2bSshcmHX5g8m6WBZVc+hZpJxuDkzv3UMjdP3I0ewcXk6549kKnrx35qbH5N80HysL10
	 0aUeWt3HUTwTJIGlD/vj3yvHKoqab+Z/mhbFped7bq7r2Btmuv/Ra92IwWRPvEzwr8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQNB8+2Y;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92856606D051
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 14:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92856606D051
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQNB8+2Y
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e47347279so1284786f8f.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 06:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480705; x=1797085505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBSDOEpHp6fGnLhu/JvbA3a/VYza8KhbvdWc4wLZSb8=;
        b=kQNB8+2YuSZwZkSnq3Zm+X9wpIyyMmh6/jPdzUWIqUa1+7a9AmaQmyJiKJx4lP0XiU
         DRfTH9rxX9wJ9zb2J6scEIxIXzrG7GyCO381EsqhwdI9QDhYo93OGjTKrjQ5Da/VZOc9
         M/tgS6BnqQoP4Qehl8D9bBNCgtGfnf6IXAPWhHy5SAORZL/d7LuapfENU8DlBQBJJdss
         CfIVAdZPfis5XEd6idJuj794PLAurr//BFFK/8nInguGWuVc3ssP/ofGK9d6371iZ7Kf
         F+TYOAzlqqT0sOdA6Y2C69VB/Ix7QXL0r6xr2pfSftf5G3HrcT1SN3y6S20feQCor9+z
         796A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480705; x=1797085505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBSDOEpHp6fGnLhu/JvbA3a/VYza8KhbvdWc4wLZSb8=;
        b=koP1HA/z3Rji2SHmH+oUu2GuRrX9OGiCTAqNXzAqo8+XG0WqlwyYH385f30edcvglt
         6iamM+RFVw51fSue7R0ADoKc6bkethXG+7WfhCHj9liS3XtGBXelRImiimE/N67pOHn6
         jD8V0kYSadh32CSAf4lEvTBTB/8LU3ixfVJ7Q0QYY/tzm2EJka1WbcRDE5EVOHJwlFNV
         aPL9d+r9F84Mand/fCuUegt0hG+g8Gsj0ieOQIwuokOi9a39J2czqwspea+BKykBDjGx
         AACsiS4iXW2qOLEItxevAhK+Sh/nZWtLuk9CZnYBStUOw5BWgCHmKaVx+ShiYxD4besM
         W8Yg==
X-Forwarded-Encrypted: i=1; AL+hErHZfJrAsPi1o9rddS30+E4pl65m8LWJmmEbacZUMyTk3N0GfHxIwh5WxAvEjeWWlO/6yxKuoMrbzgT3w6BP@vger.kernel.org
X-Gm-Message-State: AB4q+uGu98fPQ0WpmL+CEW9zxWLsZLWeutksnt2TBnsLlWnawNo4vJ0s
	uY5s7+SWesS8X6bvrFMsyPxz1SbzGjugmxLbGL0QkhcNw8IqEU07+7B2
X-Gm-Gg: AZFdTZeWJ/4Ocv59sXSyAehUsYVs5ACzcbTdJSbpzjCbHmka4yaZSLVfejrvYUZ3JjC
	sia2BRVUlT/Tk7RQvURWzw6NRtz9C9XWiKKkSVFhZqoklBFpnTd/s1ns3TyGxaF9lBNeUOMdTes
	7ULdxnCZR0JD3xEkE9ui1YmARSjYf4jLnf1YD9kXD7pCyokokB8rHx1yDIt1EjEm9omqIlyRfAB
	Mey+foFaMYZsduy+O5pgZV3e0/q0yRa4xgeoyy9ErZI3tCv1/9ybz7Al88HhtWj7UubJt8t3emR
	710FXWgKyDRqoqXhOU0A8TMd5CuQd2CMbNYDfMd+G13MNQGqt5YAavJ65U+EAiB+TNJH4I8dgV+
	1gmqMQ8cbZoI3z9mSDYWjbYBQ8jx3x3RKPAy9GbbtvKoKRit6bldkZ3DB31n74xTiRFI/BVdhay
	VM2bokX30Z7SndiR/DZfiyVLst73ThSli2O2/ANK0BoN0Ct0I1zKCoKNwKQ11SpO8Z+4nW0+tsW
	HGrUMywb0omgUwbzgPZ1KOMME0nXcs1kKulhEgmVMTRZR8Qa0P7uBnH6fj/amEE7vyvhfG/RSf5
	AFLs+6kX9i/s4I8mXDnYF6CHzOWQQNFUGPzyyXzVeR2tTg==
X-Received: by 2002:a05:6000:298e:10b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4d1eae453b1mr6993929f8f.53.1796480705072;
        Sat, 05 Dec 2026 06:25:05 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:04 -0800 (PST)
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
Subject: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Sat,  5 Dec 2026 15:24:08 +0100
Message-ID: <20261205142411.164484-10-koray.fra@gmail.com>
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

Amir, I kept your RVB since I just copy pasted your change, but tell me
if I should've dropped it.

Thanks.

 fs/file_attr.c           | 8 ++++++++
 fs/ntfs/file.c           | 3 ++-
 include/linux/fileattr.h | 9 +++++----
 include/uapi/linux/fs.h  | 2 ++
 4 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 7ca19364d8c9..fe420e350bc7 100644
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
index 3a8a00545686..4779aaf81b9f 100644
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

