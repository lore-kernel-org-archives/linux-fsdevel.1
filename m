Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269944;
	b=gPfyXtTODqro6idbuGzQ3xM+Fqq4CHzFfhF8SaB0Pt03syiLrdkPYms9GiHmFISrtSHR
	 vFE14LUuZS+jVgm/Cbhjt7KZsbbxn8Cu95WnuaScKlQn8zBOvjBBLzD91+dLgPu6hsWiP
	 0+remGptfZnSAYSw9pOkwyMmJqDEv9z01HqcmPPX8vOUJ6fn3wPWLRXmWzv0KLrODWRub
	 sWiFRGRVGFk83WIN5XA/lueSRIVCE7GV6X94O/9qGln9lq5anUj0ZU09xsind8GQA5ddH
	 EPO1yGZaQsJeGgz46Lobo1JtEuAwxkeA4xxgNsb51Rht7ixQYY7a3Vs6SX29V3zcDxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269944;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=zPuLShPLHyXFi6sGD6nZEZ13BhcalutVJ6t3fUg17kQ=;
	b=zrWFxVspGt0hvrTcId9sR+1bh13vguRqkQC78i2EbGYS/N/hgBvg6HWmUc6oXA1cdqEy
	 oQprOEXb0vp0cQZKsuEk7KyuwzzikWcjJtDNiM4TvGJEWzyHjD6EmKswx1A4PqU8Gai4G
	 fPoQ1Xo79jTSEdrvA5TLYwIeWG2pdaKTC1Fp9RFteBS6n9B8aBBO4/jbvP1LOt17GsjUP
	 JQHLzOQcbSYUB6X8ODUkav3/vROJMRwrc1KOlDwOtB1/v6GKx4efzij/j2okmSZYkxANM
	 CnUjKOHg8sg/nTrVx1cWOoh4snawRX2xEj/TnXtvU57qh7LXhwK+6pj7rZB5vNvc/FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=KYW2fS+C;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="1519J+/N";
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D21606A334
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 03:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D21606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=KYW2fS+C;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1519J+/N
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 555F97A01DD
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 22:52:23 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Wed, 02 Dec 2026 22:52:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796269942;
	 x=1796356342; bh=zPuLShPLHyXFi6sGD6nZEZ13BhcalutVJ6t3fUg17kQ=; b=
	KYW2fS+CROzdlTeMcrNXkQUZ2ZruIZffODM50HC2BzzXtfcz44QvNQRr9Z2iZzM7
	FW8Gy3Gpm9PloVd+Tsh/ZzBrvcuV9GIiF0iNg34+eXqTKC+Vlx3jM6jWgkH5LToJ
	heIucelkq8htii9lE7qZVNKG4dkXJmRyIWj3osYGcm/L86Ma1qLEe2MMm1pGZkh9
	axBvRTH1DnEGN+BNcq2P6rnDf1yy80afk4BXPhMUVGqxeg+6dFCrTxOY98E+I/tT
	z+pgvu0YUlmK39PpUARZd5MQkTKCgKiFKjUAvosZgJ+cUMjeJSlFwXrgVGAoirIC
	greAxzXDX5yPtnKhJtvwPA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796269942; x=1796356342; bh=z
	PuLShPLHyXFi6sGD6nZEZ13BhcalutVJ6t3fUg17kQ=; b=1519J+/N28kQmQE2i
	la+hyS55UjIv8lqi5DqbLGJ9mRjLUg9q6r/BrcF24JO0KB2HN1qAfR3e9qPGvxzX
	7l1/JmRFNRzU3bmzO45EOaAEKk6/GZcavfmDZNroTCBoon1BdV/ifGn9bE+/+MTg
	EW8RPWc4+mxjq7bkzcH6yQg9ZItmxctffTmgECcOgtRzdfozVyV8DkablKxFb2wW
	iFH5KrQkwXzA3N43irrrXzdD+/c5qXdlYhAv97oVsA4GpUrg/LrzveDNxKImTXxx
	UwJXNbP/qMBfGujGiUj3pyFA2ecGoy+M3yCcHRnZScFTI0e6cM9Y0V9Y7HCZdNye
	ju2xg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269942; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:YyLs9tkNUOA6qEn5E0F5VTXM8BZYWKQYbqwYggdRNnIJSCm
	CfQVCQSdUCYXT6U5Cm7bsAtjg8lkJcrEqSpkYsW2e6tf3AO2vzL2K0ssNxrwJ4j4
	0JL6rTn5zxGsR8uL/RbBnVw7lzUeYhAnFM8EV/rvnM/4Iv2FhfxFfygc9QxBfSlS
	9lpxZOCKx9bUDoKRpB3oKcKd9OTK0M0Xf2gza7S+kqg53F05xW5SSLthH9aLuhSI
	q3oGQecZTduSQqD0iLGSL8CE7sU6R4z0TjXIN4prNf1+TJSc73R1QXids2Gd894P
	MEHZh6ka8kVWS5WXPjN/apjQ6EzB1GS3j+3/Klg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:MWUn/eL4d9QvbOrxJa6c3biXnQhTRZQzrkJV7GrxLPY=:/enNRTTUNtad6jEGbZtKLu2JjA3UNiD2Q4BTj9OrafM=;
X-ME-Sender: <xms:ducQa3lwUG2fbRpNhMh_-ZG8DYgHOQviqsXPZq_XNRaega-_zP14pw>
    <xme:ducQa2oECiuvw2f80wxjbqJ0rXwf42b4E0pz9Ouu5sZsniqCiCYCIw1fyg8u-GRMB
    yLVD_T_wb1u2SvKHu9RJm6c-Hve-dx07HGjdiFsLCYKxOIlPgY>
X-ME-Received: <xmr:ducQa5BWRBkSTWn3O1eb_jMnGKPn-T4PSNVtm_ft16Sl5cM1FDdXdrwNE_Lp4yg_jlianpMh8M4-12AaGhtkkIS6g8RtCU4>
X-ME-Proxy-Cause: dmFkZTFyqI9zkowXNE1eK6fs2A2k27GiUePcLEwQ3vaXD34wFLcjjnNGs46JOpjpgh6/43
    KyQdtvR1sT1vOntwAxwvYJeelKadX4Ct1JsI8c6u/3P1UyrxQjoOLBAEJcPRvkR2SCqcEr
    IIXB1QRQp8doiBrkIT6RMdW6BggL359LTJLri8E7pmaOwFpFNq6BFOKuEICWe9xsL8y8xb
    HwZDnpKYtyutasYneIrJDi1KOq6V6bUxzC6Y6nJEpp9mIel15PRrFnLXKHINtp4kKWRub/
    Bx8vzKK29GDr+21boQ/30B4Q45ZazgwYPbcaIucdoKYEGwhrezqDH03CgZG1fvn9Zbb4BT
    84vkyvnjK9U7tnUo34Yev3MQdIO/MOic3kUpRVYK/uqKJMle0RSapvvM5hsJYY//WsvGqU
    CdZHDtiwHElQht4upYJchF/YVwfLY/MxppLb40aVydFuVGIKiWjxb8EelYeMpeo6Ld6e72
    3B+idAXjO9gWMgieF5OltmU4vkdVcipaUuJ5dcGV3oYis4tUGFcJMMvtecfBWkc61OAPE/
    lu6rUcSdbgj5ryDf8kUTx5juPtPB1UiF4XuVJCHw+AFNbVt7r5RfJw2WUu8mBeWwdny/47
    p4jZ+aUP+jVphUnDUnfCtQOg18ZvQ7SqTWl+JfB1bi97RIFaPDHbhpuujHog
X-ME-Proxy: <xmx:ducQa5F4TAfEKf7pla91-9Z8VRgyEvTfzXFt8rJSwy3qsDpCrvFmhA>
    <xmx:ducQaz0yGPrdnIbaiDqDA3JWPfzuq4Y8zk6JpFBX-YVn3yXB4nwF0A>
    <xmx:ducQa6MDq5qJ7Q-CwemNG-x7je4jtRh_GxxXDlpqcffazN-H0TyMZA>
    <xmx:ducQazYM8v1JesHwBWWmriboiT1I6W7lTYcUXYwn71XiWwBfmjpt6g>
    <xmx:ducQa4oQTYmVTnC-PUWBOZwUqapP6vfIP7N_UuTp5KhRpcSCTXp07NOr>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:52:19 -0500 (EST)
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
Subject: [PATCH v3 8/9] vfs: change vfs_lookup_open() to use do_open(), not vfs_open()
Date: Thu,  3 Dec 2026 14:43:10 +1100
Message-ID: <20261203035012.3171433-9-neilb@ownmail.net>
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

The vfs_open() call misses permission checks which should happen before
an open is attempted or accepted (Some ->atomic_open functions do
separate permission checks, others complete the open unchecked and leave
the VFS to perform the checks).  This can be addressed by using
do_open() instead of vfs_open().

Much of the code in do_open() will have no effect as the relevant
LOOKUP_ flags aren't set.  Truncation will be done (which nfsd is not
expected to use) along with some audit logs and security hooks.  The
important benefit is getting the may_open() check.

So change vfs_lookup_open() to call do_open(), having first set
op.acc_mode to the appropriate combination of MAY_READ and MAY_WRITE to
be checked by may_open(), and op.dir_mode, op.dir_vfsuid to allow
for stick-directory checks.

As do_open() will consume nd.path on success (and some errors)
replacing with a NULL path, we must get an extra reference to the mnt,
and put whatever do_open() leaves in nd.path.

do_open() must be called even if FMODE_OPENED as some ->atomic_open
don't do permission checks - it checks FMODE_OPENED before calling
vfs_open_consume().  While it does perform all the type checks that we
need, it doesn't guarantee the same error codes so we keep the existing
checks and only call do_open() on a regular file.

Fixes: 536227b814bd ("VFS: add vfs_lookup_open() for nfsd")
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index 45292c152c75..b7fc8af15076 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4729,6 +4729,9 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
 	goto out;
 }
 
+static int do_open(struct nameidata *nd,
+		   struct file *file, const struct open_flags *op);
+
 /**
  * vfs_lookup_open - open and possibly create a regular file
  * @parent: directory to contain file
@@ -4777,6 +4780,9 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 
 	nd.path = *parent;
 	nd.last = *last;
+	nd.inode = parent->dentry->d_inode;
+	nd.dir_mode = nd.inode->i_mode;
+	nd.dir_vfsuid = i_uid_into_vfsuid(mnt_idmap(nd.path.mnt), nd.inode);
 	nd.flags = LOOKUP_OPEN;
 	if (open_flag & O_CREAT) {
 		nd.flags |= LOOKUP_CREATE;
@@ -4785,11 +4791,18 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 		op.mode = mode;
 	}
 	op.open_flag = open_flag;
+	op.acc_mode = ACC_MODE(open_flag);;
+	if (open_flag & O_TRUNC)
+		op.acc_mode |= MAY_WRITE;
 	dentry = lookup_open(&nd, file, &op);
 
 	if (IS_ERR(dentry))
 		return ERR_CAST(dentry);
 
+	/* do_open() may consume nd.path */
+	mntget(nd.path.mnt);
+	nd.path.dentry = dentry;
+
 	if (d_is_negative_acquire(dentry)) {
 		error = -ENOENT;
 	} else if (!(file->f_mode & FMODE_CREATED) && (open_flag & O_EXCL)) {
@@ -4800,11 +4813,10 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 			error = -EISDIR;
 		if (d_is_symlink(dentry))
 			error = -ELOOP;
-	} else if (!(file->f_mode & FMODE_OPENED)) {
-		nd.path.dentry = dentry;
-		error = vfs_open(&nd.path, file);
+	} else {
+		error = do_open(&nd, file, &op);
 	}
-	dput(dentry);
+	path_put(&nd.path);
 
 	if (error)
 		return ERR_PTR(error);
-- 
2.50.0.107.gf914562f5916.dirty

