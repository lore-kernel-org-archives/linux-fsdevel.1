Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269897;
	b=elNXE2Op220KWhieIagkGAfCx2VAWzbM5/HSIo5oZEpfdcAxoG6bZ6r0DBOcL+YJZSco
	 +b9XsLMabwn8kQUqSBQYaqu7xTvTFPH+/s7eShfrvhaEQ+j//j8ShFrnCGphX0kWzAKHe
	 cuxXXzpBmp0iVjtEvXnj+ZS9mfwIHwG06EgzImt5PYXG5Xm/s0nP1Bxu2pm54I1cAjTPs
	 knMV3varZzA/FA4VZCjj/oAJaU+FFfN5q+GAZgg63GdEjRRDLJtAtWe/yfKMiR4PQPmnX
	 QX99effzgl1TIJkrgWlzlh9o74UCl9lhDRdkLFB/0nK1aVG/IkWmc7PiedteMzewKNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269897;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=g9g3fN3qssFqq4q8RaBGPvGrdMMXE33qXZevfd7TXUA=;
	b=exdTeVs1HSqN3YOJTHuLbuabc5YZ6Gcjh15JDecJ0aO50pdTyXI9XOKbrjdNZj/1h4fh
	 qg2CrVHSRjBJbWOHeCCYiuIQNvS1GR52hq+IjwffOhGd6MNghjHoejDFWCFzBDEhSZVfA
	 Aie/+lHAuMUKxee3dTNDibs+J/u/aVHOcPq4ysY4g5keThBS/Ah41hFY1E3D1Uu26s6aK
	 xRvcUnh0o9tnXvtCY/Uoqwh6nHMW807ojRQQibCLylPXVVrEZ9oT9fqKg2QP/5o6MGPdg
	 sB1cuatCaLL+fV2GvBBHW2H5vEAnMP4N59sF4HSrnlRyiu/xqERluyAMg4gypX3U3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=eDW+HUnS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ltFNKC0J;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC40606A334
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 03:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC40606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=eDW+HUnS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ltFNKC0J
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E26BD7A0106
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 22:51:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 22:51:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796269896;
	 x=1796356296; bh=g9g3fN3qssFqq4q8RaBGPvGrdMMXE33qXZevfd7TXUA=; b=
	eDW+HUnSiYJXCs+SFM0XLE5yml6s5Fth0DKO9R1R+79XD+r504d6IOlobCwrFuvE
	IFu0iUt1CMPAgFjB2KH93/k+MELCDyDuNkZkaTLAShJnECXUAUXeNFvno2oCSQly
	KXKOmepJhUkLh0CCpuNvQpC56ZzuH7LpVPNQXYhF2Zd0r5vgef842x0cJEBYttLz
	d+av/XENmNGT47Lu4iZyyM76Nu9L+Z7sgEcGGn792Sd09QB7D8FN8DCYqjRjJ3bA
	qGumjO6tJ0/psCkmpEN0X1tnDOCmC4yxZrv+LOn6M1obTA3ggUHJfmfSUK1n4e5y
	VFahKRWf44L91CXW7U4Xmg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796269896; x=1796356296; bh=g
	9g3fN3qssFqq4q8RaBGPvGrdMMXE33qXZevfd7TXUA=; b=ltFNKC0JmAiBPbp1L
	J7TG+iSG+iUzKZQwTkFlR6L89aCd21mrRGiGjSiZMp/WIGJ6l2OQIkKxBcBvJ2FI
	6MIEWJB/kn3iPiOii0jHa80OWJLR6hsAVDjgCaux7F+jvQ28tGn/OLjrzcEgMcTu
	ME/NkEBpdNDSuYPbluqeoFcKEdXOepCrgHcfTogzMc+DbIiIiVa0dR9WGDVRzNIS
	XYYBIvHoJbnyvIUdqdiZiTc1sX35QZhpHWIx+DYw63sGUK0zd5/gyOvkFU2CsitF
	0wAFXZpLXrIvmkdWSTL7LmquWLGxyZBKHw62HtAPYuI09aIZJPJw1xjIJDyFyc9c
	XI6NA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269896; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:rYHmzG3BBlg6tPztxZHc0f9Q32PsEIQ85jFY/sWpMcZ8hND
	xeD96j5biQwnBKOM6DXOoFZHCmzhYaDF2aYbd+gKboifSBHnbY7A7T5g3h/MPEQY
	+lna9nDY1oh/GfZlyWJuTFbUMU+mU3dmXBfmTrwj6uuIFLC2zVICdhXdItQDBX+9
	SXKzsn6dKlB5RrkhPw66ZXgAWRBKLcMU/dpn8+vVPN77CWOTwr2i9FYkG8/+5NZz
	1eQ08eQ5gto6dgTmvOzgZRA9cCfVIwKYbJfAJd3vpBEQW0dmDkI4CT0v41dpfedD
	uadxnho9GG0vMMH2v1AUirxL1irZ71Gxx37pyRg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:DHIzUutoGr8wlGqkqgo/x0D0cnhFVtEuDYXhx7Qgkcs=:T2PecsMf9WBqIPYU1eO2N2G9j5OFhsH8pdMfxwQOdXc=;
X-ME-Sender: <xms:R-cQa3uFH5DZjvbroVjWZcnxAc-VZjGdqgBDHyLLHpszZNtCp2HvnQ>
    <xme:R-cQa0TC7SNCvr4M9lGlapyIcYzBk7rXq4u8Ek0Cxbzb9cnjXpnz4urEh8Msg3Czd
    8arBdgw6MOhYXWOlAyutYQHEyvnDmDAcdDV_l9hdU81QNZd49Y>
X-ME-Received: <xmr:R-cQa2IIxr_KlLXKqFB3hiByfVlsp_47pJnXYFOJtqVQe6g0-6PiwTf3wfZuQbue95nwt2Pvs3pR5YE2qqEILFDPHpDr2XQ>
X-ME-Proxy-Cause: dmFkZTFyqI9zkowXNE1eK6fs2A2k27GiUePcLEwQ3vaXD34wFLcjjnNGs46JOpjpgh6/43
    KyQdtvR1sT1vOntwAxwvYJeelKadX4Ct1JsI8c6u/3P1UyrxQjoOLBAEJcPRvkR2SCqcEr
    IIXB1QRQp8doiBrkIT6RMdW6BggL359LTJLri8E7pmaOwFpFNq6BFOKuEICWe9xsL8y8xb
    HwZDnpKYtyutasYneIrJDi1KOq6V6bUxzC6Y6nJEpp9mIel15PRrFnLXKHINtp4kKWRub/
    Bx8vzKK29GDr+21boQ/30B4Q45ZazgwYPbcaIucdoKYEGwhrezqDH03CgZG1fvn9Zbb4Fk
    PAqDC583a5w3j8WW1TsaRi9yD2oT0b9VCRIW1cOcnseBYv/IFhXKyjjVV845ZESup4NYv7
    2PETqUqmh3Olqd67uN2uGblxfsYum8RAT2uMTvsKqw9J+vzpMHJkvCeFf3lCaUAO0OE38g
    B2MmNcN6le4OmxUgBfambQGAi4w16JcNx8XFngw0X/6jEw8I7L9zcXounmm6uK9rhH6s6u
    uel2kbeRF8gNZV2LNq02CO6XNh6F1GR2CMPPKBTyOAX/3/SnH40e8WtyrHTBtMbFg8Et+x
    ZZ05p7M0KqfQMFYjznsmORGADM9upa+pVGf5AcoD7FZz03woD8/pgWCo71Ew
X-ME-Proxy: <xmx:SOcQa_va33t3ja0Eb_Va98cRXzvGryqhUGfD5OFdTPUr2ki6FmJc4Q>
    <xmx:SOcQa19V_KyBYITPUvAc_PZpsClVVaHEIYqW_9AwBqX2ouwaZ6q27Q>
    <xmx:SOcQax2FtpyjUnClaT7pA2TcycSdsGqwucTEcrF-GsmLHv8N0y9z5A>
    <xmx:SOcQayjJo1vmOEGAqapoK6dPuK6kOGrTClDLkItR1xgPJwzqjZGCTA>
    <xmx:SOcQa0QAOvb11jqyO-kd3f_pEywhBKYN82fONxFV2F5xKJZ1tgx66wtk>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:51:32 -0500 (EST)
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
Subject: [PATCH v3 2/9] vfs: revise and expand documentation for atomic_open.
Date: Thu,  3 Dec 2026 14:43:04 +1100
Message-ID: <20261203035012.3171433-3-neilb@ownmail.net>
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

atomic_open is a complex operation which different filesystems implement
quite differently.  The available documentation doesn't give clear
guidance on how it should be implemented.

nfsd has a particular need to open only regular files, but to get
precise information about what was found if it wasn't a regular file.
This is slightly different to the syscall calling needs.  In particular
it suggests that __O_REGULAR shouldn't always result in -EFTYPE.

In any case that does involve creating open state, using
finish_no_open() is simplest as it reduces the need to check
__O_REGULAR, O_DIRECTORY, O_NOFOLLOW.

So refresh the documentation to give guidance on the choice between
finish_no_open, finish_open, and an error.  Efficiency always wins, but
when that isn't an issue, prefer finish_no_open().

Also clarify the required behaviour when __O_REGULAR is given.  This
should return -EISDIR if a directory is found as nfsd needs this.  If a
symlink is found then __O_REGULAR does NOT apply: O_NOFOLLOW must be
used to decided if it is safe to not return the looked-up dentry.

Assorted improvements thanks to Andreas Gruenbacher <agruenba@redhat.com>

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 Documentation/filesystems/vfs.rst | 68 +++++++++++++++++++++++++------
 fs/namei.c                        |  6 ++-
 2 files changed, 61 insertions(+), 13 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index 9ab182dbbd73..c1f3ea7aad67 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -600,18 +600,62 @@ otherwise noted.
 	inode.
 
 ``atomic_open``
-	called on the last component of an open.  Using this optional
-	method the filesystem can look up, possibly create and open the
-	file in one atomic operation.  If it wants to leave actual
-	opening to the caller (e.g. if the file turned out to be a
-	symlink, device, or just something filesystem won't do atomic
-	open for), it may signal this by returning finish_no_open(file,
-	dentry).  This method is only called if the last component is
-	negative or needs lookup.  Cached positive dentries are still
-	handled by f_op->open().  If the file was created, FMODE_CREATED
-	flag should be set in file->f_mode.  In case of O_EXCL the
-	method must only succeed if the file didn't exist and hence
-	FMODE_CREATED shall always be set on success.
+	called on the last component of an open.  This optional method
+	can look up, create, truncate, and open the file in one atomic
+	operation.  This is needed if the filesystem content can change
+	asynchronously and specifically, if a negative dentry is not a
+	guarantee that the object doesn't exist.  It is also useful if
+	combinations of revalidate, lookup, create, open, and truncate
+	can be performed more efficiently than with a sequence of
+	individual operations.
+
+	If the object found is not a file or directory, or if
+	lookup/create succeeded without establishing any "open" state,
+	then finish_no_open() should be called to indicate that the
+	dentry is ready to be handled by normal VFS processing.
+	FMODE_CREATED should be set in file->f_mode if the object was
+	created; this will prevent further access permission checks and
+	handling of O_TRUNC and O_EXCL.
+
+	If the lookup/create operation established some open state for a
+	file or directory, the operation should be completed by calling
+	finish_open().  Passing NULL as the "open" function to
+	finish_open() is unlikely to be useful as that assumes that no
+	open state has been established.
+
+	atomic_open() may generate errors related to O_DIRECTORY,
+	__O_REGULAR, O_EXCL, O_NOFOLLOW, but is not required to as the
+	caller will check those against the resulting dentry and
+	generate any error needed, possibly closing the file if it was
+	opened by finish_open().  atomic_open() is encouraged to handle
+	these flags only when doing so is more efficient than not.
+
+	If __O_REGULAR is handled, it should generate -EISDIR if the
+	name is known to be a directory, and -EFTYPE if it is some other
+	non-regular file other than a symbolic link.  Handling of
+	symbolic links should be guided by O_NOFOLLOW, not __O_REGULAR:
+	-ELOOP can be returned if O_NOFOLLOW is set; otherwise the symlink
+	should be returned through finish_no_open().
+
+	The focus for atomic_open() is to provide the correct dentry and
+	to set FMODE_CREATED as accurately as possible.  If O_EXCL is
+	set, FMODE_CREATED should only be set if this operation
+	certainly created the object.  If O_EXCL is not set,
+	FMODE_CREATED should be set if it is possible that this operation
+	created the object.
+
+	This method is only called if the last component is negative or
+	needs lookup.  Cached positive dentries are still handled by
+	f_op->open().
+
+	If the dentry provided is negative (not in-lookup) and O_CREAT
+	isn't set, then there is no guarantee of exclusive access to the
+	dentry - another thread might call ->atomic_open() on the same
+	dentry at the same time.  If needed, a filesystem can ensure this
+	doesn't happen by returning 0 from ->d_revalidate when that is
+	called with LOOKUP_OPEN on a negative dentry.  This will ensure
+	that ->atomic_open() only receives an in-lookup dentry, which
+	always ensures exclusive access.
 
 ``tmpfile``
 	called in the end of O_TMPFILE open().  Optional, equivalent to
diff --git a/fs/namei.c b/fs/namei.c
index 3dc2cf170aa2..b65cf552ec3a 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4932,7 +4932,8 @@ static int do_open(struct nameidata *nd,
 			return error;
 	}
 
-	if ((open_flag & __O_REGULAR) && !d_is_reg(nd->path.dentry))
+	if ((open_flag & __O_REGULAR) && !d_is_reg(nd->path.dentry)
+	    && !d_is_symlink(nd->path.dentry))
 		return -EFTYPE;
 
 	if ((nd->flags & LOOKUP_DIRECTORY) && !d_can_lookup(nd->path.dentry))
@@ -5133,6 +5134,9 @@ static struct file *path_openat(struct nameidata *nd,
 		error = -EINVAL;
 	}
 	fput_close(file);
+	if (error == -EISDIR &&
+	    (op->open_flag & __O_REGULAR))
+		error = -EFTYPE;
 	if (error == -EOPENSTALE) {
 		if (flags & LOOKUP_RCU)
 			error = -ECHILD;
-- 
2.50.0.107.gf914562f5916.dirty

