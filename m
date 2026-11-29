Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920212;
	b=5g5vxdCiuE58ED6HlpCDoM+hkd5U3s3w4FYGQ7jS6sSBXuBDQPZtYA0+lRfM5y8lRnLC
	 xRvEYWQz745MM6ecurvmhy5lJZLZKt11CqKPct1kcOEXNE2Vx+v4YKUClLHNmRFZ6wsA3
	 Jl0DKVAZ9aDdf44/CmddconBKMZXfTkF3VrEd/48sYvHxguB4e6xE41NsobMyM7I2p764
	 Bbr+CBnKPD7OxGjMhE0bzPHNDs6ID0X181qwu8J3Mp6Yo2+gpkj8Nb/CVuA4Prm1wRGxb
	 bIrpDY7zIn2jXWOstEMWbX+SYrDIWF5r0F/V/QhA/aqVQn3BJi5XcM73yE+B1LeG02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
	b=dpkGlkMqtcxX2oreeymbLhaWfr2awjKlV74qNpRCoGbvjfQu7wI2AjBV3AgDkwhXOwRa
	 yNnGN00GVxweGkxl4tPg6ilAyv6ImjgqFVVzkXVpJ4u91JrHh9K2eU8bXt+IP6MHyy8WK
	 /6Dvb4h37+QaLsSNjl/Kh71PfpFDxYdlW4MhNkryhHFN/MTu+OINaK6sfyTh4eEXL99/E
	 A9eb5AjvcsNabosidc3Or/Z+JsVWeoUSmD+Y2kz8+tfCfS4XQoh5emM1E7fv2qJqW+USd
	 Au/ySLYKGAzrWddgL8oJVcFQuUwPM1Y5WfPLm8pJ8s9ZpefASYGwZWO9WPd3w91GIfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5050606A68D
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5050606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso66282815e9.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 18:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920210; x=1796525010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=0fSQRdE7qkwEoPatP0uwNSzPwAcK54OhJ7HG6Lsa6xE5WIHGK674gIWkcgdBYFh9Co
         uT825bCjE+f2QDnx45FLOQhL3QGAOWZv5m2epeyCxL58fVQZkeJ8Nt2OIJ7upmBopfgc
         bvVmpcCQGr1JyLejGGhxtT0Nf7DwRvmuJLDqI6EoVTsyxrI0ia6ZqlvHJHaAzF7qoy8e
         kF5KaoYQG44Gt3xvCDxl60rvQhico7bK/zbXfU3CH+DjGumhTJq8eLTJuCxNtkaWBoIT
         NSwWE70LcabHGd45eLsGL2DEUrpoFSRDwK0f4U/0g/QxGLXvoG8WNnLI809U5XNQZHxD
         Vsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920210; x=1796525010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=rkVP7vcHB7FVC+OWVn+iEXPw4PI7nvg/VS/cbG2jMbyaS+41KZP1B5No0Tvy721lGp
         StZBPKROWzQLMVdM3X/ocDwTk5hBhLB/mChxnxyke2k+fc4azEbRKCYN+u4Nma8a5BdI
         u2wH6FVq2cduwDA8RLcKhdlV6TqZl0zuEnIuuu7cd6+DWIG+ZXfetAfvnKquzbYJStyf
         w6NiTScEekXlmcRz8XaozALt9RwpjzH2yUoFas3pm4Zy5uqy2mpR0tvrnf8cdilWbwn/
         ghIaGS0SwHcsM+Bouiv+hEkxBfjudV1fgegTslVPtaJMEpttACxlS2aUkeTSz6hNsMD0
         5GjQ==
X-Forwarded-Encrypted: i=1; AL+hErGjciB1fshJyQmNo69MHV9Qd072kAs7h5TkAzbYUomwCFLvonV7VtvYlUxkpf9WMRw+97wogDN15pTO9BB4@vger.kernel.org
X-Gm-Message-State: APuU4Z8UazmlEzaBsFa6Ybkz+lF9R1tJ8dpKL2ObwN7RguJ7cuTJYieS
	Lto5lAn5UaoNmCLxih6yeXf4qJuSjpPeZl2U3lyiiOLjoauNHTny5vT9
X-Gm-Gg: AZFdTZfH9tUbd9fh5E5aLnO8zV5lJSHurLYaNrxkEbCEaOqNeo5iOImFLfadCNg17qB
	cvWF2s4evK+SWP6LtiQI57qITFmqHX6piKXvhVcTbepP0b40WYAzZZG6TlYGpoYaOMUoy+VVi3W
	Fo6kEnbBnjSTYhzRs9qumbbuvEBooXFsBhe7rAcZh7z4XcgRZ7tVqdHLhwzznqkeusD8ISyMbLg
	X9cW1v3EUHiTFrAA6ZERt/l6eAWPfxHs036/4J3GwLX5tKCO2yFr2TE/eNinkKRqaR2U96IjGwO
	elP88vXQv5nnl+nGaeaAE3qpfzbGx+IchkZzZVz/qt6ScI01J71GBhnDhwpFK6x8GjRlLEcxbwQ
	BKbHAY8o7oS1kIGdFRMi7OBVKIlgOjph/nxwuz5QhPCrHyTgaFRQInpORe5NITICTHaI5ySENT0
	QLjJyDiSUtZM6NOLosq0TgJd5Y5mRJMkhdkQz2kbh4NWSKJygoqWLkMmRMxyaUDD4mqEWYFRdIK
	OAWFMbATvAPT7z/MEuFY3rL2aWf36UoEY0G71PXspQ6+DGFDw8qi/Q4Vp4IADdLKZuOs1Bi5b8y
	byU54+vXbJklQieD7kUqdhaIJhfkrEUTzj7wUBcVb7tAqg==
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr622456625e9.21.1795920210127;
        Sat, 28 Nov 2026 18:43:30 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:29 -0800 (PST)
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
Subject: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
Date: Sun, 29 Nov 2026 03:42:29 +0100
Message-ID: <20261129024233.2361718-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 833e03810b24..40d6518f1d8e 100644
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

