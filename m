Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687550;
	b=zN94ritDBCssI7UNco0mfSfcCSxHpnTj/Z6QembRgab4IRvcCkccFe9nVE3urO3vDfZk
	 LsvKhNngo32zBx/W7OrdfF5bJAqbPVPMobEAwIW++9LcaLVG1Rj3/cOchcrMqI9whJCmq
	 NgrWbNd0aItyAVGvuGtvyXS8ojMuce7oo0A2QbFlnHeTNu/gc0b/UOfzIE697xkDvul5B
	 3CA+hUVKKxaNTg2zdOouddQpFT7DxSpdrGs1apGDMnvvZ2p03Nodv6sm2vtSKIEiUU0hm
	 AvaQYaYQzHdoRWuYZNHMv/lYHuJQspO56BoyaxdozLF033fJGjonH+KBPSUqHbY7PoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=t6iFv0uMmsil4XX9uJ1IdHgxxgdYkqUeLZjJy1zgUTG/fZLPwWb31SQjLHilQQxK07HA
	 oY+/0vv2L306aZKCqPxq+VQHm54dsHAhdmmW8/myGy+UIgUJDMPUorA851oVi073Rfhzk
	 p/0FuZlQJpwfL+62cU8Kql1baZjYSwIkZkLMYluGkOb344E7Phnwq484E1y4HXsUbd2jM
	 PdpoKuh/r3zh5bt0YWss8haTP1mFMroUj/89f5SOszHmE4IIvtFxfn1so9GvDj5ZjumLO
	 4ML8ZfXBtzSMGcQ+sSMaC+9Q1IgEsCSfMeebxk6CuTRGK73p433j8tPWIu3cd6WcAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EADA60A260F
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EADA60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2730981f8f.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687548; x=1797292348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=nmnkAw0sc84TmUXzIB5F2oqaOe9by838raqOptigHswPstAinZHHSt/B9q2fdLHNsn
         x4HCMrYKS4WS4zdUzmI+I88CTV87B226TOWVXL1yqVN2tpO9HZ+VXfYECXPchXc2SZID
         Q5arCvyCGJKcqU1qRlnwl6Uk0vxsgx6MDujPc8tSGUL2WSSW2FR4hLVyzrUTiqRyLZRT
         HIfswyOFLn76Jb3YtunB5jGXREOFOmSk5i2jqj6fqST85L9Xii0K2QLFNwj6yYa4moZn
         lMhFg0WaZ8BjOZVuMhWZUzHV7NeeYKWiwjcoBou2cIctL5KyrGaA3mDp9Fo0aDzy4whm
         kQZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687548; x=1797292348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=h3UreTJcufha3gAdBrs6+YoCmYLRLiBFr6mrXnETR0BgZhA5/erXaqjqV1JGufhNfg
         LJhsFCN5t3mHJ2qHo2P8AiAv6Q+MslUmYgo4V6QLELz45nO/zuQhF16iqxDhqXpHoBnf
         PRyPBAl8tavFC76Bob30rEZ468Rg24GkwZWh+rxeUtnO1pvXbyc6VbhpnbzWeiUGO2yD
         Fw7yUgxAI7SuXE7wMFu/zFNTSCQKTQjrEuRPj/7tHQ7/ryTrAPyMDBp+ytEyp0/zc6cu
         L7A7aV1uC6cA7xa8LhvzROR3KvSHbojDB1anY1RnF0KSDiUfB/7tgzZG64oOSY/jLrgO
         r7ng==
X-Forwarded-Encrypted: i=1; AL+hErGRkUuAfOJz0cfpkpM3nJCa7MfUc8W0fq9wvT3csSTXwx+VVhjMqv6WATUD/sXvjjk9djYE1jF5vK44XpNz@vger.kernel.org
X-Gm-Message-State: AB4q+uHVau4atxwqGpWKV/bUsq5tMMg1MyEIvgwyEOty4giQ/7EPYLi9
	yPqTiX3hQKEBHyYPe9ORraAQosBcuJho2FY7vXp7kDKXTwdLQkGapF6H
X-Gm-Gg: AZFdTZcFoAMh6nU+PPAgh849WcvJhQ7CVoF+SzudSL7s4tV56If5utlau6hRakY7Wb/
	9493TLYxjwa5t/+Eu88x3FDDsgqi4AF+1+SyEJJ1SoNAiEtCDdyhLVD96iHcjTegzHjCtlOlmlE
	rNuXuEc64rI6/npU2LYCArBQNalPqWX6tkSRsIaAYFwMn45KQ/zKYpvVQt78pIhXW3bCwHrcChQ
	t+D5Twgt8zbxRPmWD3DjqxZTi9Lj8prN8uh68Qz09DyFZpe38TrmkM+mQ+QpstOazrKm72FFodJ
	mU9CVSOyyD98PDZ/5WpAbPUYEhgCgwWqq9B7rLwEcCHebcTS9Dhm17b7afT7oEOCzzoBEuZTQYi
	GyLxqj21ZvfEBqQJpDUpKxbhXI5XlMBmmuiyozjSvEwgQLx/EoPp3cK2nDsrenVQyeFbylqBfx0
	Y1L3PqcOlC1NGqCaVMwZG1jC2dbEiQQ/XxDHNZMtilT/BHq7nZ9QlEy/X29Qgtmutf6FJW+2zk1
	VMUmq72/wFwkRGx3H2TS+gQtQ9mAC23Md0qQQDtE/FputuDAtABj+H3/M2AZya3v5O8ZNjt0wpE
	4kkGMca7sQ4NA6lctYMTudkk
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr16544403f8f.33.1796687547583;
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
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
Subject: [PATCH v6 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 00:51:57 +0100
Message-ID: <20261207235205.2180813-5-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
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
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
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
-- 
2.56.1.dirty

