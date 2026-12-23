Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026476;
	b=sP9583/zsXPcNDj+BzJHrFrC7YMLwTkoTGeSpW0Js6CA7uK+x099WCFYLJ2pgm5nqQ4V
	 0R4/B8Ung6284g8/rG4S7QPMs+Bge3nIEHmeQ/HlDdr0Suv5NTr108C5rzuslp4LemKz1
	 SuBqZ5MhnMGLzW3f+0N3MIW99G2ydDcH+FeSjFhLqhNLRspSH3pNnJ+x2zE2e0jqcNrIE
	 zgS0Zq9X0sP2nvNqaEhKieFAuOoW19RxSsvfqCYdJxGjhl5HDqPIfbXoUUtULWQr/8k9n
	 +/zskENGr0MIKehcGitNvzm5c27Cjl1nqt5H143VjwTH9bHZ/3se1KNRBI/abpM0PNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026476;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KJ023bstnJuGAGgGFBTPZ2pZQODCQbjVTYNW6DZqjl0=;
	b=seao/jEP9DseJ5IJU5PPB1jycuLGKJ43PYx73zxpWCN4dnoxZ+Y+2KXLBZN8cgDKUyjD
	 25SFLs50c4lBEE+1R3xkEaE0zqJ8PggppA1x5rgtQB/3Zy81l7shwTPqJsTsii3d1/ltG
	 VhFd1zUya+aP8Z9uTfBmdOxQRkSgoFrTPKO/5dMGWuOPu/YCo/jVxhObi3ZCVej6E1y7m
	 FMahMyvOOxqhAdRVCHLDZvi7zDYErAFzwislRY/fO+jtzKvmtYhnGC7JmOK1edbB2aXbO
	 DSiLPMBc4NKONYV08Qx4Q2h/59EFfK1tWtXWVHpEe8rXoAUXZVbMXqiV0XNiM0JpMjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=ojX1MVh+;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDA20606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 11:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=ojX1MVh+
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 09CC0C9341; Wed, 23 Dec 2026 20:47:54 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798026474;
	bh=WTfAkqc/d1a4zw2CW1S2sUsG8hQ1ogYi3+LK2orhVe4=;
	h=From:To:Cc:Subject:Date:From;
	b=ojX1MVh+EIto8dMSaM/bArpija9oMFh0j87JaHg0goINZfEXmUVKTfbFt91NDFOuN
	 t3PPbO2W+2GHieBcmex6vSOwz5Trng0NHYJ/6qS22qIorW8FoBAfJnQaFK7P5ej88w
	 WYl7hKIgmTNrTo51f1Z03LapvJTowk/XXKW37cz0vcCKOVy2AwP37GBu3jk5f5cuHd
	 u/akWRmy/e6nOJ6SwEJi7saG3tbeTuWHo5A+znQBZLW8+xf3zAMD4JP6aqHBk10li4
	 S3dP+aMcj6YwEExL+iQ3kKTGd/lx9iUdxi2rkzbHjsRWo3sASWw4gxDmIO8sNWkcqr
	 4PCDkc8kWS9/g==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] fs: check the POSIX ACL if only others have access
Date: Wed, 23 Dec 2026 20:47:25 +0900
Message-ID: <179802644504.35098.2436083420735752389@bambi.snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

acl_permission_check() skips the ACL if the group bits of the mode are
all clear. If the ACL has a mask, those bits are the mask, and nobody whom
the ACL names can have any access then. But the function goes on with the
bits for others, and gives those to the users and groups that the ACL
names:

  $ setfacl -m u:1001:--- file
  $ chmod 604 file

User 1001 can read the file, if it is not in the owning group. The
algorithm in acl(5) only gets to ACL_OTHER if no other entry matches.

Only skip the ACL if others have no access either. Nobody but the owner
has any then, with or without the ACL.

This takes access away from users and groups that an ACL names, on files
and directories with access for others and none for the group. It never
gives more access. The ACL is now looked up for those files as well.

The check has been like this since the start of git. It was reported
twice in 2022, and a patch from then, which got no reply, removes the
check of the group bits. This one keeps skipping the ACL for modes like
0600 and 0700.

Link: https://lore.kernel.org/all/CACy13oUKeff65Sf_SGjyS5Xy7DDxY3mYnvSZajxiBLuBAObGww@mail.gmail.com/
Link: https://lore.kernel.org/all/5e404aede1284bacbcd96fa180e4fdf6@huawei.com/
Link: https://lore.kernel.org/all/20221110123744.10827-1-wangboshi@huawei.com/
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/namei.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index de0b71dd3..df2f986d7 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -471,8 +471,14 @@ static int acl_permission_check(const struct mnt_idmap *idmap,
 		return (mask & ~mode) ? -EACCES : 0;
 	}
 
-	/* Do we have ACL's? */
-	if (IS_POSIXACL(inode) && (mode & S_IRWXG)) {
+	/*
+	 * Do we have ACL's?
+	 *
+	 * The group bits are the mask of the ACL.  If they are all clear,
+	 * nobody it names has any access, but only the ACL can tell who that
+	 * is, and keep them from what others are allowed.
+	 */
+	if (IS_POSIXACL(inode) && (mode & (S_IRWXG | S_IRWXO))) {
 		int error = check_acl(idmap, inode, mask);
 		if (error != -EAGAIN)
 			return error;
-- 
2.56.1
