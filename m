Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269952;
	b=yTN+iK+fD3fcv2SB6gjcuK1wbhyGFnw8xdoO87IHLy+KdrIbkmbJzqsIP6S28nCnG3ww
	 fhO2P9NVhx6FxVJHMZ3aO3L4Z2D6yB1+4aYDLuxvvAFxh3iFRhfAnPPErZmRT24EmGbm+
	 CJPAr64TDlUvtK490XTTbuuupFPXosOEPwrXFrEfYee4S2rVZj00GKsGtMcugdp+cVuDp
	 zw/G0GuRpl0l6TRgBt76M1xAn9CXSaUNdMYwMORayrbG1cDlelSZWhwjRMXwBOcz04aXh
	 d4sKOQd9SP15dOTo+uYgMEmYz3HhDFDcWn/OWD0/3jzwyB2TniXsQH7pp2wexjVaAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269952;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=gZQPtAQQeqpEuH36jPRcVL4inuioSuvAkN2GQtXf3Fg=;
	b=Mw1qJQ5uY8pHSJU31nOU2fll2eIr/beJs6ZOdFQN7Ikj1L0VpcCDesVcNNxofh7/cwEZ
	 xReUl8+ahh6ObOCLmQm2OjEB+6t74Ezu7EQthmwJncd+4OtCdkfkHnuxSK3Ya3+Wnx43l
	 a4mpb4rrfbPtOw92IvQzZbrfUqGWollwqqG+ayN38wUPW398vfPTqXhhTNP+m2NBMlnkj
	 YIjqevibZwmOLTOVm+NiXDmEoh8U60yTs9vzTih8VbCZU7ZrsQMsuyeQnVF86S0aFn7mg
	 l0EWiFtc4Tjagqt3twqE5r9HWbAfbB6Xj5sDN5G7e9mt/1sypY+X2i72YSS/ID1WSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=DJeF0JDd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1TxrJrDv;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9503606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 03:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9503606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=DJeF0JDd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1TxrJrDv
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2D3357A01DD
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 22:52:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 22:52:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796269950;
	 x=1796356350; bh=gZQPtAQQeqpEuH36jPRcVL4inuioSuvAkN2GQtXf3Fg=; b=
	DJeF0JDdAHDpgR32jENpK+PgT57pKS2IhYsHPQpI7nD6JYFmsCY4bS2+O9m3/l2J
	1/ZeG7u5JmZBDi545i2a6hJgl3mdwICBKCKZ/A/8d9v7Ray5ybdEs966qRc1J1YA
	qneLRZfAAkAX6J3LGLCT1TnZReR4Y059E1OptK169q25Mk9lf4/2dFN+oYXLJyyl
	fnkfNvT0JxC0+amVNzxCdabDsUEVhf/OWeZfuKXI/XWSiveaIrUf+5uho1L2tqC0
	+tYdhUQh7H/lYcSBnHpCN8Mqw8cFsO8xjfVtbm1IgSX9AMQfT1PGSB2fuV0k2xXy
	DREjqL2WRDY1OUaSBTOQMA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796269950; x=1796356350; bh=g
	ZQPtAQQeqpEuH36jPRcVL4inuioSuvAkN2GQtXf3Fg=; b=1TxrJrDvNhB7unJRG
	zG2cNWAp1mQORxsW1XL5F0kU+UaCw+m6l4tBH6NM/zcnVz7wtLi5a7Te5XEdsRaL
	LOElmWYJsdie4zJNIoIq6krWS1i50ABsWC29kdu6bqlWvgSKHwawORarfFX7Pqk+
	HxvEXq21qsCcMpbowMhj1Ib+FMBX4KNdQdcdVfgcolz16q05pzi7bETR9w+iD2Kk
	1lbuVDhgKZ95rfQaU4EqY5izHdGPRw/irkope4D0Rqy/dKm1esNqSSo3Xhh84HaZ
	oxdA0wvgsscSxuLPNZq2PraGRk399YAgHfYCCdciUHVIqZx02UojOihXwpl6nBwf
	qc9/w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269950; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:g/oC1VbNvsjravlJztFnara3K91+sbIIrcOYWkZpjiJBAaE
	RlAkweqBuemMKKILbOcA4MrDWmp861VUHkM6KfS/rRuC2T77hpcdsxB/aZpJ4hTJ
	W78v2x6L36G1nwUXCoTCTYuI4KW3MlnGYb5DSpnMcaZXGQ9/m5pYVJwfUcIc6Rbl
	CXBPJIYOMulDAl+cHLS+zHNZHDxRkMwOP62xk2xbzTClGKKPTu1InxI0iASR+JqT
	PNRFZXs3+aZXckqB6SFkh+tFbyGlvi8o/V9+ZeJbH6HHkuBdrV+c8+NKwsv2H3CO
	gEfji7IXLdc7h8tFqj+kTM+s74F7i/I68eLkOqg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:V8EJQnXm12oAzVt3bOwu5cubtIRhM0zhdeS/Kv1ehRE=:Y885cZ5lRRrstDO6zaby1J3mFzyzneLbukXUoTuv8Xw=;
X-ME-Sender: <xms:fucQawA6crzgr6r4NVrb5eX0phzMFEiATSqT3IKAp6xPd-Ju4jWfFw>
    <xme:fucQa-Uc8BEIAVh-VTx-SkOQvtv1vMsFV5P8Tr_3KeJwuYsKuRAWwEPHDfSvazQG-
    Hp1E-0t4JRt9KgI-gC-JtIXhzObjB7Mm88eBdfZSr4ExrGZbpA>
X-ME-Received: <xmr:fucQa-9En15zsWjuFeNv1NygOpYDy8Wga2OjdEdHsBZ5p3eEk5MqOgVAiRkJRcz9Y4UK-BRolREvyiLvE2OvH5woTT5GgR8>
X-ME-Proxy-Cause: dmFkZTFyqI9zkowXNE1eK6fs2A2k27GiUePcLEwQ3vaXD34wFLcjjnNGs46JOpjpgh6/43
    KyQdtvR1sT1vOntwAxwvYJeelKadX4Ct1JsI8c6u/3P1UyrxQjoOLBAEJcPRvkR2SCqcEr
    IIXB1QRQp8doiBrkIT6RMdW6BggL359LTJLri8E7pmaOwFpFNq6BFOKuEICWe9xsL8y8xb
    HwZDnpKYtyutasYneIrJDi1KOq6V6bUxzC6Y6nJEpp9mIel15PRrFnLXKHINtp4kKWRub/
    Bx8vzKK29GDr+21boQ/30B4Q45ZazgwYPbcaIucdoKYEGwhrezqDH03CgZG1fvn9Zbb4cI
    +iXUrBv9lBIFyqcqsbOp98OLFZf6SVgmiFaAs6Kc09BZYlHS3BflWN/jvw+K/+f9FRV2nb
    dPoyql+uNO/gnAUXQOJdmu7tHDU1MjKkMKq5oKR8aXn02TLhthmhN2t5KMYTo+7946/uLK
    wA2PYmKg554AoN4Lw1t76WLHS1IW0bErYIBt69eFk/z66XWrbzpiIZDglc0UcDw9G9y/5f
    +hyeahObuQD+vi+GbdMC9DWJwSvmnwovN5bj55BTY9imrSouU4LpEiR5bAmiat4qnwO6iV
    UyzOZC41lBbRTfm92RPNDo27NP7ML0llcsbbW/QvGKt+GMwSkL8ioRXdrQLA
X-ME-Proxy: <xmx:fucQawRRwWJUcYJgcPQV3LuT8nPDt8eliWfbli5brX04D1r6-Q5tIA>
    <xmx:fucQazStUykJJkNc7XvDpyasHcnUl8ZeUWBFKplvC3H8VKxe04EnQg>
    <xmx:fucQa85ILLVpWJDiqBGS76DLa2fT0De-1fjPkZy4_UZXRSBgfRln5w>
    <xmx:fucQa4UhxXhD8BWYOKBWtWi_8n9dmZew9C897YKVC7nhGeY63qmJMg>
    <xmx:fucQa5VXgz6UsX8hH7hQ6LN84yMveSkWg6dJl8arL6-boywCLUTfSnBe>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:52:26 -0500 (EST)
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
Subject: [PATCH v3 9/9] vfs: add MAY_SERVE_FILE and FMODE_SERVE_FILE
Date: Thu,  3 Dec 2026 14:43:11 +1100
Message-ID: <20261203035012.3171433-10-neilb@ownmail.net>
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

Most access permissions have security implications, but some are for
convenience.
In particular:
 r/w/x access for the owner have no security implication as the owner can
  always change these flags.
 The different between 'x' and 'r' permission has no security
  implications.  A user with 'r' could find a way to map the file and
  execute the code, a user with 'x' could execute the file under a
  debugger and extract the contents.

When serving files over the network, the client can provide the
convenience of imposing these permissions while the server cannot
in general impose them.

A server must allow a client to read the content of an execute-only file
so that it can be loaded into client memory and executed.  A server must
allow a client to write to a file that was created without
write-permission - at least as long as it remains open after the O_CREAT
open which gave it that permission.  In this case the creating user will
be the owner.

nfsd already manages these permission requirements in most cases.
However the need to use ->atomic_open interferes with the ability of
nfsd to allow extra permissions.  To provide complete correctness we
need to instruct ->atomic_open to bypass the convenience permissions.

Also if core VFS code understands these needs we can achieve more code
sharing between nfsd and VFS.

So we introduce MAY_SERVE_FILE which instructs permission() functions,
and generic_permission() in particular, to allow read-access to
execute-only files and to allow all access to an owner.

We also add FMODE_SERVE_FILE which is passed to ->atomic_open so these
functions can handle when needed.  No ->atomic_open functions are
changed to make use of it yet.

Setting these in vfs_lookup_open() will mean that nfsd gets the
permission checking that it requires when it is changed to use
vfs_lookup_open().

Signed-off-by: NeilBrown <neil@brown.name>
---
 Documentation/filesystems/vfs.rst |  6 ++++++
 fs/namei.c                        | 27 ++++++++++++++++++++++++---
 include/linux/fs.h                |  6 ++++--
 3 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index d1d32540e85f..700d176936ae 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -644,6 +644,12 @@ otherwise noted.
 	FMODE_CREATED should be set if it is possible that this operation
 	created the object.
 
+	If atomic_open() performs permission checks, it should
+	check if FMODE_SERVE_FILE is set in file->f_mode. If it
+	is then it should assume MAY_SERVE_FILE and not deny access
+	to an owner, or deny read access to a file for which eXecute
+	access is available.
+
 	This method is only called if the last component is negative or
 	needs lookup.  Cached positive dentries are still handled by
 	f_op->open().
diff --git a/fs/namei.c b/fs/namei.c
index b7fc8af15076..bab5a979ebc7 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -441,6 +441,11 @@ static int acl_permission_check(const struct mnt_idmap *idmap,
 	unsigned int mode = inode->i_mode;
 	vfsuid_t vfsuid;
 
+	if (mask & MAY_SERVE_FILE) {
+		/* 'x' permission grants 'r' permission */
+		mode |= (mode & 0111) << 2;
+	}
+
 	/*
 	 * Common cheap case: everybody has the requested
 	 * rights, and there are no ACLs to check. No need
@@ -466,6 +471,9 @@ static int acl_permission_check(const struct mnt_idmap *idmap,
 	/* Are we the owner? If so, ACL's don't matter */
 	vfsuid = i_uid_into_vfsuid(idmap, inode);
 	if (likely(vfsuid_eq_kuid(vfsuid, current_fsuid()))) {
+		if (mask & MAY_SERVE_FILE)
+			/* Owner always gets access */
+			return 0;
 		mask &= 7;
 		mode >>= 6;
 		return (mask & ~mode) ? -EACCES : 0;
@@ -474,8 +482,20 @@ static int acl_permission_check(const struct mnt_idmap *idmap,
 	/* Do we have ACL's? */
 	if (IS_POSIXACL(inode) && (mode & S_IRWXG)) {
 		int error = check_acl(idmap, inode, mask);
-		if (error != -EAGAIN)
-			return error;
+		if (error != -EAGAIN) {
+			if (likely(error != -EACCES ||
+				   !(mask & MAY_SERVE_FILE)))
+				return error;
+			if (mask & MAY_READ)
+				/*
+				 * eXec permission allows us to Read for
+				 * file serving.
+				 */
+				error = check_acl(idmap, inode,
+						  (mask & ~MAY_READ) | MAY_EXEC);
+			if (error != -EAGAIN)
+				return error;
+		}
 	}
 
 	/* Only RWX matters for group/other mode bits */
@@ -4777,6 +4797,7 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 	file = alloc_empty_file(open_flag, current_cred());
 	if (IS_ERR(file))
 		return file;
+	file->f_mode |= FMODE_SERVE_FILE;
 
 	nd.path = *parent;
 	nd.last = *last;
@@ -4791,7 +4812,7 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 		op.mode = mode;
 	}
 	op.open_flag = open_flag;
-	op.acc_mode = ACC_MODE(open_flag);;
+	op.acc_mode = ACC_MODE(open_flag) | MAY_SERVE_FILE;
 	if (open_flag & O_TRUNC)
 		op.acc_mode |= MAY_WRITE;
 	dentry = lookup_open(&nd, file, &op);
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 79c376d4bc57..4337a77d051f 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -99,6 +99,8 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 #define MAY_CHDIR		0x00000040
 /* called from RCU mode, don't block */
 #define MAY_NOT_BLOCK		0x00000080
+/* Passed by nfsd - owner may have any access, X access gives R */
+#define	MAY_SERVE_FILE		0x00000100
 
 /*
  * flags in file.f_mode.  Note that FMODE_READ and FMODE_WRITE must correspond
@@ -121,8 +123,8 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 #define FMODE_WRITE_RESTRICTED	((__force fmode_t)(1 << 6))
 /* File supports atomic writes */
 #define FMODE_CAN_ATOMIC_WRITE	((__force fmode_t)(1 << 7))
-
-/* FMODE_* bit 8 */
+/* File used to serve file to a client, so MAY_SERVE_FILE applies */
+#define FMODE_SERVE_FILE	((__force fmode_t)(1 << 8))
 
 /* 32bit hashes as llseek() offset (for directories) */
 #define FMODE_32BITHASH         ((__force fmode_t)(1 << 9))
-- 
2.50.0.107.gf914562f5916.dirty

