Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348851;
	b=q1bnqCGBoLcpjelUkPg8Gi0FtgVLvOp1f2eAW46nCcNLij3667Ep44F5A/6D4m4EivZq
	 B2LImg1xTSWqbtKukw6DiUeJ4qyjWPR5L9Vv5ngQvGLYU0h+YpxFc4iZ6QwUC3pDqCsyt
	 n1KyOLKM/E3uP/dVicZdAIIrR00DKbeOCRE3Rkn3PGYqKRP/J/k+VVzXxd8GmideuOxQM
	 LHt3oZmgzCXREMlw4HWRG8Mqmre+7VlJHD6mz/esIVUDumIzNHWvNqV73I2voV4EbkPpe
	 10hI1MDwB3x/T7vkw73ZU674nnbUkdSBGFZuAMKs3kvC/zdfCOXADXhxexS7izeDWSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348851;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pyEFEJxSkz7pHpRGNMYYmJRhuMDcf7hqEaAPxLCDlfM=;
	b=wrLQDoetl1/y5qy/tyqAjsQJHy0vkeEnm72YcofASnfJ9x3zkRtdHSuo0PGsg95tRwTO
	 wHnrEzGvG0nb3MohRBQOWcgMX51SpOKDr9XZbZmah7ArQVuxGTsuhC8Zdz9oio094EboU
	 8dFzxfsbfY4+B6ZnZTRFRoMb947R6uDABZNKOx3q9bYQJ+wOPrsH8MpT1zVmR4OTHH2OO
	 D4pHakTHD6sneEuuKskdM3eHgyO2tduaKMoeceJlgv9AZaJiLpNU/rBmDujWK726MC/Oq
	 EUAv1tkxH9j9edBgsionFceaf9zdfniZv6LHcWDxv7nC2fdtjKzQIz5KTTjpUp+uFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="GUDN/aPF";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4313D606A6AD;
	Sun, 27 Dec 2026 05:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4313D606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=GUDN/aPF
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 80169C9313; Sun, 27 Dec 2026 14:20:49 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348849;
	bh=npzb4BxIjySzlWECG4J1K5/bz2bHL2/zzeonSxprNbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GUDN/aPFwH268aTNSLJZRcLPp3vW4ZkiLBZ7V0KOoiM3BZdrhquzkl5fsYzelb2tf
	 6ArZgBnf1YknzH0NRnhXZOYRZu7Ll7/5rfBsQXNaobJwwM+Cr6UpErfap63l8klhM1
	 xR3QzcJgt8FH3A65u/uETRedwWp4EtzkD4xgrJHYWCBUdLKu1EuoNNI4nqZNPyUHa4
	 gE7WSNqWdxtLchFMtQrgZmrQucedFnSsKPC/cW5nsLLWi7M1IbHkJhF6Vp4lydw50K
	 vvvsaJ1VehKvcTDpbCZZGhFbGTkiKbY/libc6yHa1hzanCC+2SpAmwfh4rJHqHbUv6
	 3rivdAJK3NZjw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 10/11] fs/ntfs3: read ACLs of more than PATH_MAX bytes
Message-ID: <20261227-ntfs3-stream-names-10@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:36 +0900
In-Reply-To: <20261227-ntfs3-stream-names-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

ntfs_get_acl() reads the ACL into a buffer of PATH_MAX bytes. An ACL of
520 users could be set, but after a new mount the file could not be
opened any more, except by its owner: open() returned ERANGE.

Ask for the size first and allocate what is needed.

Fixes: be71b5cba2e6 ("fs/ntfs3: Add attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/xattr.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index 4d6c1cd5397..49d490e626f 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -554,7 +554,7 @@ struct posix_acl *ntfs_get_acl(struct inode *inode, int type, bool rcu)
 	struct posix_acl *acl;
 	size_t req;
 	int err;
-	void *buf;
+	void *buf = NULL;
 
 	if (rcu)
 		return ERR_PTR(-ECHILD);
@@ -568,10 +568,6 @@ struct posix_acl *ntfs_get_acl(struct inode *inode, int type, bool rcu)
 		return get_inode_acl(&ni->base->vfs_inode, type);
 	}
 
-	buf = kmalloc(PATH_MAX, GFP_KERNEL);
-	if (!buf)
-		return ERR_PTR(-ENOMEM);
-
 	/* Possible values of 'type' was already checked above. */
 	if (type == ACL_TYPE_ACCESS) {
 		name = XATTR_NAME_POSIX_ACL_ACCESS;
@@ -583,7 +579,13 @@ struct posix_acl *ntfs_get_acl(struct inode *inode, int type, bool rcu)
 
 	ni_lock(ni);
 
-	err = ntfs_get_ea(inode, name, name_len, buf, PATH_MAX, &req);
+	err = ntfs_get_ea(inode, name, name_len, NULL, 0, &req);
+	if (err > 0) {
+		buf = kmalloc(err, GFP_NOFS);
+		err = buf ? ntfs_get_ea(inode, name, name_len, buf, err,
+					&req) :
+			    -ENOMEM;
+	}
 
 	ni_unlock(ni);
 
-- 
2.54.0 (Apple Git-157)

