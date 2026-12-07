Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687555;
	b=sZeVIHbnsxiq1Zce9XwBncXX3aFj4H+0pXitWOo/CNdZm43FSTtdh5+ksYPc3/ReIB+/
	 CZ09SXdklD0Vq23zTO1n0VWeFYpKWv4tvWzFylg5HdrutJJ8nLFN9+ZKwAKrynsG9WjLc
	 FYTVc+cqMivTO3LVm1cDsqRMl30MypjMZrQRkTLLQBI7UFt8q09mCgAY6E8tpticl41a1
	 fQg7T8WSS5zyJLWpw4/TkO4kBey43TWzG3KqFjZnUbhRt8IvlCA55ty7IcIdlIMxfos+d
	 eNqHqpTBkdKbt8GEeDWiumCordBKJzrC0ekl3oxrsheJVv+UNpvtPWa+sRFo2t0bjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+xrrHXF67jXl/35X4dFaGFLBspODVbTYoYTwEotPo2E=;
	b=4wFZ0g6Sx2WvafGv3PadFHxQECz3yznjlhBCo2ftg1m/D6/gtIGoEJuU6drXi1bOtKau
	 Sku629UeM8LhLF6PitHYkpdZMrOz+t/7CwrqhRUZzdYWzS6QLVAfLYjTG9PyfLYhwalOC
	 BwxvSkiV6WBJBdqssaBHeyUz5UQ5+0X+ZYg7Ksr8hS9jFCrfH6NbhyVdcpVqID9P2AjGh
	 maWo+k+a+qp4C8zQLpvZS5H/pTRCpGi9lrk72kYrE0g3UV/IMjYfdfdj8rt5xz6540jNJ
	 rV/i9EMc3S+9aPkQqmtZC68nd1cna2ulk7J5wOfzhO740AyNtZma11WC+AVV6Uy+t3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oyumh8Y0;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8788B60A5BE6
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8788B60A5BE6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oyumh8Y0
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so2285497f8f.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687553; x=1797292353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+xrrHXF67jXl/35X4dFaGFLBspODVbTYoYTwEotPo2E=;
        b=oyumh8Y0pIlyA6DgPEEbLbeBVKyP8+j5CY6f9zrfJORRMy+BypmTSEa8NSRQOB069F
         ccUcmuja4Z7dW0pwblzhz8l8gfMYJF0HHGcFBavoEKevK7gejg8sMxZ7MWa0ig2DHBYQ
         +CzdwkDzWzL8FmHAJEKZxxlJYWHLtfVgsYMdUa5My138umnTx57vPi+6myW9/f2xsBr+
         /kCBIY0lbJZnzLEPFT4/e7FxYM6msWss/I4/NEcyHDKadZuxvc8vcTku3i0zDfjLrlvk
         6ZvYeoGCxw3xuM1sa2tyRmesVRMo2ynf7DfxP27Q2Csr7ksHQZzVtjgrFXCO1/RXwZbe
         6t2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687553; x=1797292353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+xrrHXF67jXl/35X4dFaGFLBspODVbTYoYTwEotPo2E=;
        b=oF3g7JXo76r7xo/rf6BauxjuBdFbZkaIDpXDbdFBudgOsqFQZDbJPFijqSlXk604tE
         Mp3Yxncyy7CUrWS6Sue3E8jkLq6lXg9j/dYVyHtsPITLLeF/r9+HhitXetRiYfzm2rXm
         821n3sPIecI4IEr5MH7khrUXBnjJ7epT8xD1UTjEHlClnphFfu5nnxlzqaq1KyWBgii/
         /xXz+N5geFzwxdN7Cb6lSPVSrMyhC5jOHCxhjDPb1B3DITT1AY6K/xvp9hGQvQsDDhCc
         xsaupZPiS7kBa9QiosqnTbBuFtt/IkdB6vDnHMC5+D8L3QZAMeI2sgEF/KGl0+IxlBnY
         GwvQ==
X-Forwarded-Encrypted: i=1; AL+hErF+fcf1VPg4eftYsqHXANLcBaCxwJoOZIQRTKQ8AeTmAxsZeOxcXRSeKjE8ZWUEj+Va0munEm4OVSAeORl0@vger.kernel.org
X-Gm-Message-State: AB4q+uGGsViKZhZZpDRpRKKAvPq72vofYIgvBbWZA1y4+MzKIC7t4pQA
	LfpM1YaOw/5TSF12GXBduHEwhFnA17HLoGhlyeh0GUajQc8BV816XFx1
X-Gm-Gg: AZFdTZfHmmBzpc+bZJLgQjDZPahz1Got+kV7/J9jOluBVt+YBy54oq31U3Plgf5HMd7
	Pzf88IS2jxJbZvA5aAPaDoogI6/xcWAidvPs8POeum4qBqnOhgsMjkmW2cEmjKCEJSNMiyLVRY2
	/ouXim/ZDUvb/FzeADLvOFgzrilkC5cblhqQj5OEIiccuvkeSiQlkUvSIHc8Ysw++YPhXRYkh2j
	vYS9cg7ENYZt9laKvtgKNzNMJ5umwE/ePZXuU70R2WgPxrqFJSPUiu55fYiTyU73xTqXpHBz21u
	BPdTKkkGliy6H56GSfW8SflFHSR2WbImnzKQWIe5I6z2FYj8SIKgkM2WIQYkmqpy6s4Uxx/X7wq
	Xmw6ftbUZG6pOZknXblede1OO0j1bbO1dinKnx0AcSd+txlkZJYgspYF/2mFcUPtkHqdrYGPLzx
	N9UzxpDvbLfGgu2d4sHyJ6mzXOLt5XTK5bUxYKcI/O8OAazXbZH9v/SRev1UdnDzoigfssGz8Ka
	tsQ+DNAvISp0/35cfWQY577uuFsZGwM+M2c4yh15zKSX2dHrpW9UfdhCYrA2tnkaX+zDTvtbDz7
	/biC9PRNT+5Ls0KvlvMh4i/Y
X-Received: by 2002:a05:6000:2b89:b0:4a7:593a:f421 with SMTP id ffacd0b85a97d-4d1ec0764d1mr16314821f8f.47.1796687552913;
        Mon, 07 Dec 2026 15:52:32 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:32 -0800 (PST)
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
Subject: [PATCH v6 07/12] fs: add missing FS_XFLAG_PROJID xflag
Date: Tue,  8 Dec 2026 00:52:00 +0100
Message-ID: <20261207235205.2180813-8-koray.fra@gmail.com>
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

Add FS_XFLAG_PROJID to the UAPI header and include it in
FSX_FILEATTR_MASK and FSX_FSXATTR_SET_MASK so file_[gs]etattr() with
AT_FILEATTR_MASKS can advertise, set and clear the project ID using
masks, while keeping it out of FS_IOC_FS[GS]ETXATTR and
non-AT_FILEATTR_MASKS callers.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move FSX_FSXATTR_SET_MASK initial definition to the VFS masks patch;
- change `fa->fsx_projid > 0` to `fa->fsx_projid`.

 fs/file_attr.c           | 28 ++++++++++++++++++++++++----
 include/linux/fileattr.h | 12 +++++++++---
 include/uapi/linux/fs.h  |  6 ++++--
 3 files changed, 37 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 54e8eed4a10a..0294ce4c5bab 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 	fattr->fa_extsize = fa->fsx_extsize;
 	fattr->fa_nextents = fa->fsx_nextents;
 	fattr->fa_projid = fa->fsx_projid;
+	if (fa->fsx_projid)
+		fattr->fa_xflags |= FS_XFLAG_PROJID;
 	fattr->fa_cowextsize = fa->fsx_cowextsize;
 }
 
@@ -207,6 +209,13 @@ static int file_attr_to_fileattr(const struct file_attr *fattr,
 	else
 		fa->fsx_extsize = 0;
 
+	if (fa->fsx_xflags & FS_XFLAG_PROJID)
+		fa->fsx_projid = fattr->fa_projid;
+	else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
+		return -EINVAL;
+	else
+		fa->fsx_projid = 0;
+
 	if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
 		fa->fsx_cowextsize = fattr->fa_cowextsize;
 	else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowextsize)
@@ -294,8 +303,11 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		if (fa->fsx_extsize != old_ma->fsx_extsize)
 			new_rw_mask |= new_xflags & FSX_EXTSIZE_MASK;
 
-		if (fa->fsx_projid != old_ma->fsx_projid)
-			return -EOPNOTSUPP;
+		if (fa->fsx_projid != old_ma->fsx_projid) {
+			new_rw_mask |= FS_XFLAG_PROJID;
+			if (fa->fsx_projid)
+				new_xflags |= FS_XFLAG_PROJID;
+		}
 
 		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
 		    fa->fsx_cowextsize != old_ma->fsx_cowextsize)
@@ -361,7 +373,12 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 		}
 	}
 
-	fa->fsx_projid = old_ma->fsx_projid;
+	if (!(rw_user_mask & FS_XFLAG_PROJID))
+		fa->fsx_projid = old_ma->fsx_projid;
+	else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
+		fa->fsx_projid = 0;
+	/* Strip PROJID now that we've used it, old format doesn't have it. */
+	new_xflags &= ~FS_XFLAG_PROJID;
 
 	if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
 		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
@@ -445,7 +462,8 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (!fa->has_masks && old_ma->fsx_projid != fa->fsx_projid) {
+	if ((rw_user_mask & FS_XFLAG_PROJID) &&
+	    old_ma->fsx_projid != fa->fsx_projid) {
 		/* Caller is not allowed to change the project ID. */
 		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
@@ -490,6 +508,8 @@ static int fileattr_set_prepare(struct inode *inode,
 		fa->fsx_xflags &= ~FSX_EXTSIZE_MASK;
 	if (fa->fsx_cowextsize == 0)
 		fa->fsx_xflags &= ~FS_XFLAG_COWEXTSIZE;
+	if (fa->fsx_projid == 0)
+		fa->fsx_xflags &= ~FS_XFLAG_PROJID;
 
 	return 0;
 }
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 164d8273d5a5..8dcabbb294fa 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -52,13 +52,19 @@
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
-/* Writable xflags for filesystems that don't support masks. */
+/*
+ * Writable xflags for filesystems that don't support masks.
+ * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which lacks
+ * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
+ * Include FS_XFLAG_PROJID here so masked callers can use it to select project
+ * ID changes on unmasked filesystems.
+ */
 #define FSX_FSXATTR_SET_MASK \
-	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
+	((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
 
 /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASKS */
 #define FSX_FILEATTR_MASK \
-	(FSX_FSXATTR_MASK)
+	(FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index d402db1a2254..337bb00b0e64 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -236,8 +236,8 @@ struct fsxattr {
  *              suggests a preferred extent size for new allocations. (in/out)
  * @fa_nextents: Number of data extents in the file, read-only. Filled in by
  *               file_getattr(2) and ignored by file_setattr(2). (out)
- * @fa_projid: Project identifier. Used by quota systems quotactl(2) to group
- *             related files. (in/out)
+ * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quota
+ *             systems quotactl(2) to group related files. (in/out)
  * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value of
  *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred extent
  *                 size for CoW operations. (in/out)
@@ -294,6 +294,8 @@ struct file_attr {
  */
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
+#define FS_XFLAG_PROJID		0x00100000	/* project ID */
+
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
 /* the read-only stuff doesn't really belong here, but any other place is
-- 
2.56.1.dirty

