Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269937;
	b=U5jglo/xXFSzc0cMayFQdyfeDpPnyoAyobVtGI5i+feEbZuipJtkhGGnf4341clsXyNA
	 yv+sJYxj05gd8SGMst7xVkai4ti5Wr05TyOD1ymgfSyjMqd4k5h4VubF1BozOwrkFtoRv
	 rnSHZ9v1PKF/R7Oz5b4NAzwvB9u9IeZisAoWHVPkTazdCVPjHUMliYVmNWsrjJasrfIe0
	 r26mbHDqwZnYi3B5XqhacsopydPcfeFobYDeuK6by5NpadhSVisUzqhUbB3C/9eN5TqTd
	 j/vVrO8iEPDFzrslz0POfAE7I0rFngRGvdYjDq8JpCeA92TSMoXRGm2LMvWysFNfivw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269937;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=XBQV5myavDrwLg6zHkF0rZXTnZlLPYdCvNXuFqE+qcc=;
	b=ytNw3IhgdNHePVOqsSq7BSREbSkQXD1B2dtZY51mbNyJKsbUvBL5I6l+T1ho5madRVJT
	 LKcQUHW0AvnZUaioQa9wf2oeWJXGM57WDRkKCwSh6bCVYjTc1Jso1tm3SyvrlcyoQpHf7
	 c6tcjEYL10WfUyvUpiuzS9MZ8fB4U1jRV7GwEQ5oG1znmcHrKL9MkXSDir4xT8C3R1Frr
	 9PK2ZwJLWOQXUlIVyk4dC8z4pgOT9iUofYS1fcepPL8QG+8IljDyIFYMxIi561RWaYzoA
	 znuHnD5I+9WbHOuFsGlqZhzn5/4XOu25kFaocDNwQ9Y8vn8K3RN3euzOahIGSYX1BYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=KEbvdDVa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NQiUhoGy;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D7F606A33D
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 03:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D7F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=KEbvdDVa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NQiUhoGy
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 9F7B11D001A0
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 22:52:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 22:52:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796269935;
	 x=1796356335; bh=XBQV5myavDrwLg6zHkF0rZXTnZlLPYdCvNXuFqE+qcc=; b=
	KEbvdDVavK801ZcR0VMBlcYEtwJ2jbN2BOYwwruHo3DyrbuBTZmEu1hOskQOEcwt
	plKZyZmG+8nwVGQ2ehs//An8bEv/YNBvpzarB+ZkD2LPMNDa5eP4N3z/twulRIj3
	UFyNr+540B+vziFiN0LKuX23otclboLjb+KmJTQrqgLoXpSVhzYAp3ox27X+0SEs
	G2+IHp//lfFMRXL1kcga5N6BxMIJ9vHlyNIIcHMhBXxLspP4upOYn/xgFGaqCJJt
	Z5w4OPix6vXM+ApU11N8Sls7bTXi+k0b0DH+NQChlgd19Sl0BUD8z3yzRScTp/1Y
	rPVbVaDF08QRaZ8w0eZpmw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796269935; x=1796356335; bh=X
	BQV5myavDrwLg6zHkF0rZXTnZlLPYdCvNXuFqE+qcc=; b=NQiUhoGy/ca7M1lWB
	TciIuqg46IHbMY4GTMREQpsImmELhdDbtNjyuTqGjQkQMqlr4VyTprAW+dAR0IB/
	vFlMEgbie9BHuqndghLUABNBoR2waA6tXgL4T1p85vSOpMbrS+xorrkpQ2TyNUzv
	12dagTFeWVsLcf4zZBST5IZ25JOtoqqkSAKd28Bzi3hxqwPxbTY5xuAhI7JT+Xyo
	C3ye7FC9RwuIV8rdh0JyEPbBr5mMO/dd8e8Y6L/p8AIIhH/Y2pe7waHAI5VTpVOb
	NF294YBow55NmN0i7IIgt90xpRYYY2KkvzlYId43DqOMvZGO+2Ea16DUdqHkZ+UA
	P1SJA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269935; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:Pf40Hkp30uUCswrlmhuXy11tV58mHb0HO6F+JUcLmF9WZLx
	YG9Nb//ytORxr2r5EgYVQZWeg9rKmOLSao7l/gLsB6LzlZ1YvvID0UfmeVP0meUT
	Lhpk19OefRdAeoTbipaGYu6z4lsPqNJNIuT0G341GMrN6r+Kxy2aFr3aUU2Oq5dJ
	Cb5qYCgs9OQMi7X6lCQKTVB5niZc3GuVHFABlcmb1HSv/TEK7oAVFomPpIFE6Uk+
	TU8Z5emAiL4CvRJQTHtn4xauAi6RtA8OtJDQzHityKIGmetKe9nlhkQ3C+ba1RYX
	FgdagsQHU/NgECmcqFEAyJ9l+kiBP0RwwsHoPOw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:cz9J2bbB+LKWc+Db7kJCgjsQB4lcQdmw7/wwMwoF6y4=:jMd9RmJ6JLx/1PXnUP4g9LXeohGhd7qBcXh7byS9z54=;
X-ME-Sender: <xms:bucQa1r3TNP1EwI-xWLJxuTQdmFoGQLKRjm7RiplZ_-Mr3pvjtkKgw>
    <xme:bucQazeYKe5YQIVrNQtx4fAlOJ6GOanZs2h9ReVW5cS429P1WfnyhHZFc6te84sFd
    a6GVm3TJOy5FnZb7m_sZRoH4TFnVs7aipJfKpJU8UMsU45rq3jt>
X-ME-Received: <xmr:bucQa9lyfJPbGPOc43v3sQ7c_Da3_zesL-qyDHp4ZTcSufkDh2oFx2yB_dm_yMBOuAKl5PxO7uBbzcdbPKfexQ1cwY_WQFk>
X-ME-Proxy-Cause: dmFkZTFyqI9zkowXNE1eK6fs2A2k27GiUePcLEwQ3vaXD34wFLcjjnNGs46JOpjpgh6/43
    KyQdtvR1sT1vOntwAxwvYJeelKadX4Ct1JsI8c6u/3P1UyrxQjoOLBAEJcPRvkR2SCqcEr
    IIXB1QRQp8doiBrkIT6RMdW6BggL359LTJLri8E7pmaOwFpFNq6BFOKuEICWe9xsL8y8xb
    HwZDnpKYtyutasYneIrJDi1KOq6V6bUxzC6Y6nJEpp9mIel15PRrFnLXKHINtp4kKWRub/
    Bx8vzKK29GDr+21boQ/30B4Q45ZazgwYPbcaIucdoKYEGwhrezqDH03CgZG1fvn9Zbb4Z/
    iOO6LWs8zhgqUZIGhjtYCsmgZ+Tx2iWlh2cS6q85LFCA00WRCVlRHjijjfWhBD5XkvtQ+W
    VWK/rn7ibv/Uo+cfKxo/pjVk3CeDJ2GWEOxX9CB2+rToI/UfHuOastkCZo4IYgzFQD5PdD
    vUFr8q/ZDsfQed+R/YNUAw6kauvdUGD05T3ih8mKpo9OR7GHfZCSb1L9n3s6h9Wst5AbXH
    29YMAldf2QwnlM5S4nC/dauvPYJ/5WHJOo5RHIL4T3+b9wnEoSmidHJyxhASLani2ieeD/
    MVbaY2cUlMclRjlKQ8EQKR7eQl9CXC8HCE7sJ2gmJ0ZPRQXjdZ9mosIBo0GQ
X-ME-Proxy: <xmx:bucQa6YZ5tuj9HJo0Bk9l0jfRGNOI-Df4watrHrjA7RZxA6WbUqh0g>
    <xmx:bucQay6mljsEDeZYjLLC5OREJghXMF010cXbP5JnYBVu7EFaOnhCgg>
    <xmx:bucQa0Dn2PkkGa51p-8H4hJ628ttRhbRPNCChNMgG-4TDyJY8TkPPA>
    <xmx:bucQaw8Et7ljleenyitWoyBPCwQb-xp5mR7Hrx0KXEZSiPXHq6fInA>
    <xmx:b-cQa0fXJU4ubu3zOSQnJu1AjqLkWIw0KsU6-caW2c4cfKZihiPx1T_4>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:52:11 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jori Koolstra <jkoolstra@xs4all.nl>
Cc: Trond Myklebust <trondmy@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 7/9] vfs: don't return -ENODEV from vfs_lookup_open()
Date: Thu,  3 Dec 2026 14:43:09 +1100
Message-ID: <20261203035012.3171433-8-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261203035012.3171433-1-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
Reply-To: NeilBrown <neil@brown.name>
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

From: NeilBrown <neil@brown.name>

-ENODEV is not generally an error meaning "the object is a device"
and nfsd - the only intended caller of vfs_lookup_open() - does not
benefit from knowing it was a device file.  So return -EFTYPE in
that case.
Also switch to testing the dentry type rather than dereferencing the
inode to get the type.  This requires d_is_negative_acquire() as no lock
is held.

-EISDIR is widely used to mean "the object is a directory which is
   not what is wanted".
-ELOOP is sometimes used elsewhere to mean "a symlink was found but
   cannot be handled".

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 26 ++++++--------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index 11e3e1bee05a..45292c152c75 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4746,9 +4746,7 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
  * determine the type of file found from the error.
  * -EISDIR : a directory was found
  * -ELOOP  : a symlink was found
- * -ENODEV : a block or character device special file was found
- * -EFTYPE : any other non-regular file was found, such as FIFO or SOCK.
- *           or ->atomic_open responded to __O_REGULAR.
+ * -EFTYPE : any other non-regular file was found, device-special, FIFO or SOCK
  *
  * Returns: the opened struct file, or an error.
  */
@@ -4792,28 +4790,16 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 	if (IS_ERR(dentry))
 		return ERR_CAST(dentry);
 
-	if (d_really_is_negative(dentry)) {
+	if (d_is_negative_acquire(dentry)) {
 		error = -ENOENT;
 	} else if (!(file->f_mode & FMODE_CREATED) && (open_flag & O_EXCL)) {
 		error = -EEXIST;
-	} else if ((dentry->d_inode->i_mode & S_IFMT) != S_IFREG) {
-		switch (dentry->d_inode->i_mode & S_IFMT) {
-		case S_IFDIR:
+	} else if (!d_is_reg(dentry)) {
+		error = -EFTYPE;
+		if (d_is_dir(dentry))
 			error = -EISDIR;
-			break;
-		case S_IFLNK:
+		if (d_is_symlink(dentry))
 			error = -ELOOP;
-			break;
-		case S_IFBLK:
-		case S_IFCHR:
-			error = -ENODEV;
-			break;
-		case S_IFIFO:
-		case S_IFSOCK:
-		default:
-			error = -EFTYPE;
-			break;
-		}
 	} else if (!(file->f_mode & FMODE_OPENED)) {
 		nd.path.dentry = dentry;
 		error = vfs_open(&nd.path, file);
-- 
2.50.0.107.gf914562f5916.dirty

