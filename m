Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687547;
	b=Xziqj1RXke6muYZjYeEz14XabEhMNS59MZ0Eb5hcNv3SBIUpnKofeAH3dRvIuF3F08p0
	 rVvG+Zw8UrDMWrcetYw2JWprVZv4roZ0gJyHJIa4YM+YA/IOyuGyMfz78FRdbqMR6iB1/
	 InHRL3ewsEd8SNHRbnNks2jLNKXoC93Zas/h0YX8AeKV0F7jYth20CGl8pm8aG13+sCeG
	 dZjeoXyJ2TotehiRH2tFD5svgi3t7VTEoX+Bna8jJOBK/kbuAXza5Dj9JqCMMgaMvFc6k
	 GUIB1fl/hEWnAqwBf0F5zDOXbSjtqoNp5eynK2xkRo6Voh4sXF0xM1slW7zxFoTOBAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=wN5fZQjursEGn+XOMztINKGr/3BJGSUdRDWX749yt+LvAw05MqbUisjtAfPqX2DdTRC/
	 CKOD35MBJo2Y7giv7Aiskv5My1ayOgfZYaj0JNkkGa92jagDK86hRISOu9iNH67M6vxGe
	 oLXiUpdCBTDEaOMvzx/M3oU1cNAwtvDFRJ5U7dianfqGTTkcCAsHdXTXl9jxnvXmF5FU7
	 uDTEGULav4gdsZ57UbogNbuzuxQEGmmPUvGVnng7DRwHEVRTi6ZEcR16Ks/S2QqmvZgGF
	 ukUZ0PwvzRy++ZBs8DhmcMoBL6mveHvNxMMom+Xs0TAOSloAiXAGZpedSDBhMtviLcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C18760A2611
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C18760A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo272843f8f.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687546; x=1797292346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=mTWrggDisZSw5cbOz1wsaXIQSq2h67tmEN8ND43V6KnMHd6jTROpe/5X1kpmtpXjUn
         gxXFZB9QUdYQr52R07ZVPPEvVbi6yqfkdGT9cStAS+IAVnYPEGGGe+QpeX3Xc3hCL+DL
         OjBrrD1mHQua0/VW3dd7pukdDv9Cu8PZxYwS9+inxCGxe2e+Qwvfl3+ITxYIrGHyhHuz
         TALJaYMR9NI5k4nSydNx1hPH97cV7aGYdbr4MksodNzzdvsGXBRzdOmugtX8sr6QhQYD
         he1DGVwnINmgyn+N7vwvMOJ0y0w6ybhFwYONmdjGJVxIGe3zDa6/UzT2RejhMuvogcAC
         sBUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687546; x=1797292346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=TUc+7wSYxiXqxN0aSw/8tKwmN7j+3RyJwl8mCUrIe2S6HJvbkUkAEz/T8IGHTdJPzp
         CB1K4EsmM9W6rCmYXUPCUDAL0g4/L0ZCBo+FpM5zbG7ptgiaOBKIuHBO0q2+0K4AsgIG
         GRzYixxx5q4gviq9UjO0FHCPrK0s5gr1VSO+E7bwF2tIGhBOeYbjNI67U+ljsXjFfnVt
         7X9ws0trfCJVluF+afMfLKgA2oKM2TD5epi29zLJdiRMSAuKCJlLeZbTSV1Alq/CjdHw
         ByOueVG1eH/FMJNyuljFp7Q2SQhg0jjgHsQd7gwEzdHdHLFtH5SXzuzoTOPHtUV7t3wN
         iu9g==
X-Forwarded-Encrypted: i=1; AL+hErGu/LlybmTtW78ADMmgfygc3/rqczppvAxDSGZeT0X9l6LxOe1MoDOsf4YCUJdDBYQx5ZJ8yTYbH+VaA9u0@vger.kernel.org
X-Gm-Message-State: AB4q+uEFfyak7/18RW9GrKUmijwIUGDA5ryzIlmTxnN1y91wq/LcfM4F
	8ervH7ryFJCPH8jck3G5rYYx1E7ZK+JtwpJFFy6+4ZJkRUO4jIiFH5dc
X-Gm-Gg: AZFdTZeD26rmYZc5i7Xcd8YBRaLaBKUNxQ7abetGHx/Q8y/jsa2xtdsC2Zk5YGk0mi4
	Sn4Edpwx3B1OqrYwj87uTHfVBNtraXhnruX4sqCLOCmGgbnmi1oHem2x0GZoXKtZl5C8ftIN0Ue
	dcJ4ef5BHlUqZJ7ifjlRANeJTVnh/lwI21LWEBqGUkMsaO8me0qw652rK+uxXnWPlWoZk3bM091
	wtT1l5jY45rF0mlzEaz3afpGQCl84GTH9s/wqXd82/dCefwFKF1vO08vSMId6XiAhCu46SxMAEe
	LZTq9ud89Z/ueC8ftBq7cI44C+E8xQPRGJ/cgRkPAa3b1gqQTgvnROvqDve3jNXEd2XExEvq0gT
	GNElbY407Du4A0O3OVTBYyCRPEFhg83DqOkTR+cTe3k4Gpecuo8hs4GTC8D1t30KALDBbS0B8nK
	h8pfmGw/OvUQoXsEqY1sX/pNwJCQvmP1pJm4LIi4fR9q/hX6J5WXGdBBCvyRL06rGUZvXZOsOfn
	6JiQnmXw6hxsjXcB+JCKaDzIXoJfU0eae6M8IfRkQXqPi0TbkOD224PtwnP3ztMGqgAE8TOC4MZ
	f6hU8fFxEAAnb9b4VTa4HUwB
X-Received: by 2002:a05:6000:40e1:b0:4bf:2fa1:3c44 with SMTP id ffacd0b85a97d-4dd81a5c860mr1916072f8f.14.1796687545929;
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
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
Subject: [PATCH v6 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 00:51:56 +0100
Message-ID: <20261207235205.2180813-4-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

