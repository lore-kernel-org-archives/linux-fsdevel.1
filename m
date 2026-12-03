Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269906;
	b=DSXPEdiPKwhWJl7pQRAwQFs1RdzWi4Z1YPF6jKzdtmUWiVY0LmNDqX5SxdIgIbmtwKue
	 JnI1EhfrkYAy5HuQTl/Vv8vQOv5iQwL5D4FMeZktaqh2Xqpu/TVj/acgHVVOeZiwFZa8b
	 DFmNO3JZk81vu3eH76iFDeQIWDzpXaAOW/4kw4Gz4pMo4Xv0a+2/9DZJQkmNW2+l04BuE
	 8PRPBk3XAdF6f0uC4L0Akte0bzYgJbHXMNTShExnOigrdVJq4QIjqRTihvrLEBSd/s+BI
	 ZmYxJHzRwx5aHGmrirIaKfNDdnDXaYahcpFjN5CwB6bEbZiL8Mrp0Z9CNhbHya5L65w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269906;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=c5Hekur/EtS7255ZaKS1FkfOhhR8Jo/qi+knjGOTLNw=;
	b=m3Pphg2buS+7YWgxnwF+CvKVsiQBIFhTHwew0OEy4IUbRhM1oDQTShEWjyo0F2Zvj7ER
	 E8hpgjlLJzOR5DQNruj43qLelBZTTWGQETmvQRc2r47JsMgtDCmSIGRlK4jo8sJMmzIT2
	 eOH4cUGSlYduyTslcExtqp8mskpisdIov+vUe99CVgDR81m4dLIVJ2RFBn2dd7SvHBJ4p
	 JcV3VD06oJd7jWZ8WQxySQbNYRHXuEsz7lfhVP3sAwCrh9cdVts73aEfQ6qj7dXrIsmVH
	 O97gv/8b9cQfuDFoMfIILcd3neyK0tcNAd1d5g70vraPYCKQNuT/uo7raWDqx0JFU2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b="CR5/9bZN";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=rWKQio7C;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8404606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 03:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8404606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=CR5/9bZN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=rWKQio7C
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 32FF47A01E0
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 22:51:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 22:51:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796269904;
	 x=1796356304; bh=c5Hekur/EtS7255ZaKS1FkfOhhR8Jo/qi+knjGOTLNw=; b=
	CR5/9bZN2h6Z8snzFcyfDMPguxZM2TQHEUS+FujXpWAKL94+vbY2OAeQst+4nnUG
	AOBWtA2VUZ8NypkH26yRYHi9+dGeii8pqsXCQYPVOY5xkW5SHxaCEI4XQCQzG/Ei
	KzVR6BcfWDtoc3XgG8tPceZm8J1U4yD/gM0ZpLgPhyereUrb6DrdNx1NXVz+4gwO
	9sib+/+GdKP/mpYPqor8r2+Zc980QACB0+uMbI5oWEJ4ZJUxzzKm86Vgpm5KIdCj
	37AhXXQDuKYJaXnJlZyH6AaRImSfUhJkaGoS/H2XU1nx5EqtyHd8pXyNhQewTpcb
	Kn9P22yecmgWLXgctSNJZA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796269904; x=1796356304; bh=c
	5Hekur/EtS7255ZaKS1FkfOhhR8Jo/qi+knjGOTLNw=; b=rWKQio7CH1v73DZ0g
	PuueK8p6JS4oOBzxg8nEBFn9nSHvQOA+dNbZK8AaPsB7dU+TAcp1ODB0siezfE5n
	VUvvraOHV9IXSrEUDJZ7XCINoh1XvZTyqxjFbK9H5Jff7VsS/EnpahECrPAkLxLI
	u4CXsEyJoWg9Lo8cP6VN+ll3ulbvtNpC0isUgPZBXurm85GBkSmzukfOw0Xx8MMo
	sC7LZoCv41OuaZlFBvkhc5qkBhD6LKddAX/l4mit5HXemtXMF8ipB0sZjUo/VTfc
	3IOGu6om3BFO98nPZQE0jI5UfwPZEM2GNSQ5tqTycd17/EYLCRcNRdjHTzQYXYzK
	fB4UQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269904; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:GgoRbwvp55Y5RAtZurlvJBuyg8MzG6ino3pvAr4mhrc2KJM
	5B1ZFETuYp3M+N1veYEP7BGrYW7AI5tF/SjZcNBHUr/rZnDfT0V45kruPwXkvGJ6
	kCz3yQT3h/7bch3QoO1Kq9Bse6ZOUk8YY4OPlnjbBiBCxlt4MCioE9dM1/q2rd+7
	1uzkieC2TF86w1z81YWzVVZ6gJ8iXp6TzX+xRcVr3QabauoGtKowT4o3ShLRG6MV
	jVRPVagycxsE8fgA0JIFBuxpYqftwiNhkR5vc1WFO0U4zRSOM+LV8cyTaYT1nwTJ
	VyO8Nvuwoou3mNaBF0ntb9/UzXX/djYjjCejzAA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:PszQWivFDFBy3Y4Y6F9LcDr5rxmRTO6zZSlZQqUViKg=:fXhlv9vggdZ06ktVDmBWOwql6KKPZM0HqM+Sht39A8c=;
X-ME-Sender: <xms:UOcQa2edDLrRAaYfIcGAq8YI1Wig6Ay0bXuzTddm6lvszd8tNki5Gg>
    <xme:UOcQa0nIDsIc-wry8eUzkSWItbUqxKX3ufmLMpf93yq4ZSukRMi0vKu4CzgKyP7f7
    FFpsZN_OXpn1TgXyKTiPtKM7Ns1yTxX9HzkHMRUx4OWVcqfJA8>
X-ME-Received: <xmr:UOcQa1YaNwz35SPumbR5ulNOGyXGMxbCYF2vAgPtTppGYviUuuIwMHX38cOQLNuMUnwMVhd9I_408rzQIw06oTNcUSkvAGE>
X-ME-Proxy-Cause: dmFkZTFyqI9zkowXNE1eK6fs2A2k27GiUePcLEwQ3vaXD34wFLcjjnNGs46JOpjpgh6/43
    KyQdtvR1sT1vOntwAxwvYJeelKadX4Ct1JsI8c6u/3P1UyrxQjoOLBAEJcPRvkR2SCqcEr
    IIXB1QRQp8doiBrkIT6RMdW6BggL359LTJLri8E7pmaOwFpFNq6BFOKuEICWe9xsL8y8xb
    HwZDnpKYtyutasYneIrJDi1KOq6V6bUxzC6Y6nJEpp9mIel15PRrFnLXKHINtp4kKWRub/
    Bx8vzKK29GDr+21boQ/30B4Q45ZazgwYPbcaIucdoKYEGwhrezqDH03CgZG1fvn9Zbb4bl
    Ry+5/jGqhox0PiGpk1hiCiY+TjtB/6aZ+g0oWP8wTlIPm2DMLPvgvQUND3aFCuZ4JEKBTL
    SQrZQNZ4/JfL4ZNdevS75NCJl5+hiXweL0yUv3t7Hg7Hdp1vF7VlIvMFfVoGCKQfrqggNf
    QE0YN/YhIB2r49cDXAkBVPl+ha2L7Kn4nFlEL32mrGGBA6ZHG3AiMvIQN3Ex/kCKXEVj07
    1GJJqFKEPkH6X25MUYosk8qpZvNX+sUxR6X50rzTrSlQP6lDFQ+2fFKj/ZqDpB9JrFbwmm
    M2M87DkYxrSCkihTeNrM4r2gWON0qpedog61MztmVfcZjQzBjgCgubOBnlrA
X-ME-Proxy: <xmx:UOcQax4R8tZuuaP0WCC2lnHmQ6tZjNVHs_3qzo4Kxc43UcTzVGotvQ>
    <xmx:UOcQa3APGfd1-DLePOQYRoOLt8OmZ-XcFmO1qDFCor2XREcHcwj3dQ>
    <xmx:UOcQa39AY9620sPbrKPSgE7RIPgcjbaYO2_P8resUaOrD7e1aUQVpg>
    <xmx:UOcQa6EOs8W6ms9TpZNxRgNuSczD8L7JvEtieqls_JU0o4gmVXKo0w>
    <xmx:UOcQa4vvdDYezzZszYLs9IB-KttOYbi14N3zfleox6AJ17QWrga1aEJT>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:51:41 -0500 (EST)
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
Subject: [PATCH v3 3/9] vfs: only set op.mode when O_CREAT in vfs_lookup_open()
Date: Thu,  3 Dec 2026 14:43:05 +1100
Message-ID: <20261203035012.3171433-4-neilb@ownmail.net>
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

build_open_flags() only sets op.mode when O_CREAT (or __O_TMPFILE).
Change vfs_lookup_open() to follow the same pattern for consistency.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/namei.c b/fs/namei.c
index b65cf552ec3a..55ade0626f2f 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4767,9 +4767,9 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 		nd.flags |= LOOKUP_CREATE;
 		if (open_flag & O_EXCL)
 			nd.flags |= LOOKUP_EXCL;
+		op.mode = mode;
 	}
 	op.open_flag = open_flag;
-	op.mode = mode;
 	dentry = lookup_open(&nd, file, &op);
 
 	if (IS_ERR(dentry))
-- 
2.50.0.107.gf914562f5916.dirty

