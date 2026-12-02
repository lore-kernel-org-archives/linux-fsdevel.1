Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248485;
	b=U9Pe8cWhe+W4vfMYZV+YqPHmwCss9N1gkL05TsGXgyCsVgj9Gm+MrUGumC42jlZ8PVUn
	 EmZ2PzV7ql0xzI8o03B//ooIT49TE3VEepumGETpvw/BQ8z9FqeVY9NQYSkWl/JZGGn0h
	 o9AGadhyyPz+XRIbHdBG8tiDaiT/9DZtqaqD1osa0ei1eOvbn9k7+4Aiv93/oJbWmaLyu
	 AIM1mSUanGdWcO6KkEUxDqNF3AXLx8WAOcZ3WriAAf6YyRi9XT5ggn6dYbtqDHu5tti7J
	 Qp/QAqF/S+/OqzSEhltnp2AOyQIW6pdOvlz1O0E9vIH7Le4xM08H/1JyalIUgGIGxAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
	b=kNfjIjgea7e08DNpC3wtwSFsOYqafTf8QRxo2wKmy8a924ELglb9ZwHLgsDHjtj0melH
	 N29tcFXqhlHon1Kb6xuArI4j3QS0o++8WX62xdT4YxIXnZBQV1PkJ8+wekdJBs8xPZIGX
	 quUiC/x7Tnho/ojxcj7MsRo1sOTNiYLSpn4GSVXh5M6YSv4m/3KL9coQsfeur51x6SIky
	 F/A0fKHRsMZej2/vqeuD30coo/v55mfws3hQhYxFWz/zvoWADA7KuXER3e55CmBUxHi5w
	 lSIYPkF60UDG3ji0R7QtF6MpzuruT1DCrR03o6Ax0mJkZUKw1/WFOzBhlvaturwcR0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66956606A68F
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 21:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66956606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2949557f8f.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248483; x=1796853283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=HkPelISgKBAp0VItIYb3vpViniUpCMPmKtFUkw8eeES8S+vGqLjiVGUjArQbwDtfQK
         HIQTm8MC5G0E2m+aBCkKmo3KGhx0lNwxeBPOZE6rWQx0TFtY2c1kjIsNOA84S0jHd7rJ
         CcoQYFKRmXo3R8Bfz58HuPW1NxHFuuRVHPe7o6LFe1PpJs56ZKdr1XVKF3yeDMI2hJkL
         cvxhXqRYkQbATF74oInkgVB5eIMNI3Sy+ul0lz/9poe+aNKawcnWM/TZqPT1AvkgVKtA
         1Lua68TPNc0+4UvmNZArwOtlQC457zztQx/PBQUWNU1iI1L/5HRya3DDhUSBhGXDHtH6
         HHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248483; x=1796853283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=C9q7VPu/KXCGmXP3SS6avYwSBO43P+3hAhBsKBVRqJmFqx5AX6kmEaC3TQMmRDaeQS
         K5adp/0b+HilooDY0qNGlPHLiOe7yQrfxKKomuifFfq1+8mRdJJarYoI4OE8RYUW2BsW
         gp8k5NCXHs3iyqCqi5PyH9n2sVm7gUnzj9V/AoELbUNDNfNVprVAgAatwqgTdnf1bJH1
         3lffkWI8gMt87p8yDJiyiwg9HBRisDqA4/KY+zjMLybTHWldI1Dk6Js9/71HXs4xw+5u
         vn5cgPcd7WdNscfM7iDptrEdWHQgWj1rZxlv3GoveeRyEJ3sJr0oQB4ikbiD3rQ04QNi
         sGSA==
X-Forwarded-Encrypted: i=1; AL+hErHJCcWl8Xqof3lNDoSzIpDJbFpHQnGqiCnTBlvFT56IljR6sR08/UzVKiz0Bn7YCER8Z/73pOKLbI5sf+Vr@vger.kernel.org
X-Gm-Message-State: APuU4Z9foVOOnsmpFOKUx5X0OuVEaJ0zCvwfEtJG41yxysAAVlpYf8Ud
	4PhAXPh0VZHZ5+WU8H2zmpfw6PYYVal4tdSqOQVSjxZ5b6bu4lkI1aFR
X-Gm-Gg: AZFdTZcMDY00i0WYt372f5nbb0eql94o7L4WvkB7gPcHOTxMpOgebvuFyQfU0GAtGA5
	cz6+kKWTD3DyEpdYeaShuDQYFi1ZltK4tQ5Mb7i0CxKoHdvqHCu0RdDKlFTbFrxqulIQJr8v9U8
	/vFJTdbDkwe8Qh0CE/UcG4Eh/SxrtCpoBF1Z0Sd62J7PgheFCO6V/znn3kYv7Z8frohOP0bJacq
	ZqySG+/N784nC0LOmeC5T2zoc2zqysALrrMm5Ch/yaYQUgbjyns1H1XLaxG8RWqRMnqbqM55JZM
	T8MjKx/TKivcSE90SogLmbZI/7Q144f7wulawB0J7ilIrUbSOG9NR+3bTwCh0PsXrSzWKVf1bmh
	wles0YBx3HKorL2VfcRpfJCExcubuGfAgrw+5h2SmgmGfr30pZ/JqG8sbLZsSCAcIUqbv35qpsp
	TSiwHKDioQqdV8Gb+6JqmPnnrabERptLuo6DgEu/ghx9BoucQf1xLPUBZAmWWA6T7NlVVRTfMiU
	G9AEe8wTwSq4+cDaJ7vhhc1vMz//c90sfCzAGmCRwWFTYPtpZweqUANvudU+3IldEE8VbQI3LJB
	rdLN9PVCnd7f8VgOPso9E+KL
X-Received: by 2002:a05:6000:2f85:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4abb8ac1227mr71116094f8f.53.1796248482749;
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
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
Subject: [PATCH v4 1/7] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  2 Dec 2026 22:54:21 +0100
Message-ID: <20261202215427.798262-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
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
2.56.0

