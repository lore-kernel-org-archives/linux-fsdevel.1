Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592836;
	b=XggmD/K0kxibBvKxFGjBzWFO8bB3jjcsGNLv45ABLa1XqMMNbFqNOvpOcV5fHXei4D6h
	 G/rpST6KWZU8IKIpwac+RXGEUW4yecP6Yma8Py6BnEujr3xZ96GggpBqjLoWjNKE/ZRW/
	 Km5LKI0OL9h8lISXophWlRJzjVu1thyUul0LnBnc2LHvQniJrvOgxvJiQPgUg+CHUyPBb
	 +JI1ibKSBZ6oEWDsvSAEUrcPzjY+zzO0u74Ij+sFiEpGiBdal/Rf+QDI49A80MeYZ3UWV
	 Sg5DSDQm7s/1qt9biHMwDr2A3wwVSHxC3TmyCJ/HtuVKGh4Dsdo8ILdsD1GUGxzNCGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2tD91WQkginQhAUte1Anf3Q6Yh9UHxur7uIOtMnDANM=;
	b=HIMVaQ5qKJAY+EqKYz0AsoYNifKmiUNXwE67m/M45WoRD+9M8VTCwjunDGU2xuHj0A2N
	 g9m/73JDZNy7bzBhAvR+L7lg/eBMmlAEPcrosUmFqJ5xo+dOIBXXvcN4ip5nP/rwNHd5K
	 qTtExbmgiFN6b4lKMpVBWPKAeKs3PeuEPQqJ94INp+8JPZKn1zkSew7GzVAqur9ZQa2sc
	 oCUxqOaSptb0ejQ8eA7C6Fgr3rh605ny8JOYXSEHVpGYLU99spKPY4m4eCrJgLLuUcvpW
	 FABdZc9/PBgqjmGiD55x8sDqP9TZgy9XG+8U39LqpoySMJbP1kDh5idGwn49R5tbdNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WDL/3A/b";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7066606A331
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 11:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7066606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDL/3A/b
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso858967f8f.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 03:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592834; x=1798197634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2tD91WQkginQhAUte1Anf3Q6Yh9UHxur7uIOtMnDANM=;
        b=WDL/3A/bU5CcHDvygLSW7J3nSxs38QCcR++ylz9sI2F8XLk49PBn3JGAosw27bywgu
         dx+qVdf++eY0Rzbg8SmMNiO7lpPpijIUGuw8AD6k1gTnnGSvitclzm6KTZ+JrSSZGtcz
         6B6Tej0kp0HQxsszpQG35xNXmQeli8QZ9uj94fR5ItsD2uJ9yZ6VyIOJ80085+Fg4TaM
         7GLTbgI0vH/BFB+kKW/XuJJYt9eJCnFlNjwqtTL5CqpPwNtXaD3sbUhhYBMYm+uLz77t
         up4N3rU/CKg24CEyTnwmoMIY2acVDXdBPlR2udo1bKrBbCv99Qib7g5C8xdtyA4P1MRe
         wfLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592834; x=1798197634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tD91WQkginQhAUte1Anf3Q6Yh9UHxur7uIOtMnDANM=;
        b=rArjdQTgZRPFxW0vFUmHtGLO+vTjE1fNVGyxZ65sxBUIk3zcVC4ENSylTa8MXKug9d
         J9xb8cDHMCEqAJVJM4WuJHQ+b7Hdgt6jsMIch6yPL/is5+X6jxlQKXGShRSb5krXP1gT
         EgkzmZwjQY0BAGPGc8NHmboRW9SHRShF97J/ETAlJ8sNHEDYDctZIaJdkDj5Daq/pC0l
         82grX3h05EzUqQ1Qv9HQi6IYFed2cqgEWAi+cwaPknrxOsiWk6c1Imgs51D7ekyV9Rwt
         CICjuKJmRg0pCNVH5EMo77OKVxXiGce6GHZUagZ22OmrTWSzuHy6yQR0C/0kEJFyHifP
         VJ4A==
X-Forwarded-Encrypted: i=1; AL+hErE8ENKge3d2EzwBgKVANUsWoL85Z5iJ0qYL6KaDzmsU6qTgKj6/Ihy45Tx33qig5dUd8LI1so8MrKk3GNlh@vger.kernel.org
X-Gm-Message-State: AB4q+uHw4ANjMEEI3Meb7qpNDNFYsUREztmvT1gMHfKfzMQjfRX/DdrQ
	5FrxHEQZVuW0bdGEOBk09kEnRfnfHuy/YFfriWAtszTNsRut5apAZH5/Fa+dpKI3Pj0=
X-Gm-Gg: AZFdTZfOlNLqmcqbgvV67wNnMpZuV14ncHsaEUYt3jTm7aGSffvw5M7GL5F58jLKVHR
	c6eguYx8zWLp8tWr2g5ZcrwtD3g+SR2NPGt3pGqrVj46AU5GNhlDvF/cW/mdJVVBXdoxohNvk9l
	B/IjWrv5Z02ugRX+YYFWi4/iBZpS8Tr12QaWMH7b1pkaAdNVLEDli0Ledxuf+ki1sLOYt0CUl6x
	oVktoLXymvUYuNjxVI6BRmyFvkh5A1qeXV2n4P/hRIZqULxiDgQL8Fm3PA1QIasAcJNLcPc8wdL
	VhNjGlf3+Lsgkl0iXDIF9eke31CYugAkyDoq5F99N0598izijrX14Kcv2lkdaQAXyQIinPgE8Tl
	ZHietRlxTbtBhoCXH5xqOPPVnambL2wCb1xRWjB8h75ckBlEyzwnAEeeW9F2Jfw7u+H801a1aJO
	2eqmm+N4ZKjZZfavHq4+ICIDbbd2+6nRAXUwfOuOLJ9UKxFK/89W8Qnz7Czc5YT1akScz1GvNXn
	ePCSlZnaaW7rD0l4Qdwm2kFqmGitDugb4C6p7OukBhQB5KeEsAVNJJtMW830KJj6iMFcbr/0tYP
	7J0aavsmG+G/zP7ZdBuQpHDVLxZzBSMfxhv7PZsnE/h6iU9G/BlHBLhi5pCWXOssxqae85nYDjH
	XQcxBigsRdirQqGfSDw==
X-Received: by 2002:a05:600c:3510:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bd9e0ced10mr92754775e9.23.1797592834036;
        Fri, 18 Dec 2026 03:20:34 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm288433705e9.9.2026.12.18.03.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:20:33 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] ovl: check ownership before changing system.* xattrs
Date: Fri, 18 Dec 2026 12:20:32 +0100
Message-ID: <20261218112032.4010454-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Chris Mason <mason@kernel.org>

A missing permission check for system.* xattrs can let a task copy up
files that it doesn't own, and change xattrs that the upper fs reserves
for the owner.

overlayfs works on the layers with the mounter's creds, so it has to
check the caller on the overlay inode first. But xattr_permission()
leaves system.* names to the filesystem, and only the POSIX ACLs get a
check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:

    vfs_setxattr()
      xattr_permission()                  0 for system.*
      ovl_other_xattr_set()
        ovl_xattr_set()
          ovl_copy_up()                   as the mounter
          ovl_do_setxattr()               as the mounter
            f2fs_xattr_advise_set()
              inode_owner_or_capable()    tests the mounter

The copy up stays even if the upper fs doesn't support the name.

The fix used here is to require the owner or CAP_FOWNER on the overlay
inode first, as ovl_set_acl() does.

Other tasks can no longer set or remove these xattrs on a fuse or NTFS
upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
EOVERFLOW, they now fail with EPERM.

Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in mounter's context")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/xattrs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
index acc54f6138ef5..8f3d3f51fbeeb 100644
--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct xattr_handler *handler,
 			       const char *name, const void *value,
 			       size_t size, int flags)
 {
+	/*
+	 * The VFS leaves system.* to the filesystem, and the real filesystem
+	 * only gets to check the mounter's creds.
+	 */
+	if (strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) == 0 &&
+	    !inode_owner_or_capable(idmap, inode))
+		return -EPERM;
+
 	return ovl_xattr_set(dentry, inode, name, value, size, flags);
 }
 
-- 
2.56.1

