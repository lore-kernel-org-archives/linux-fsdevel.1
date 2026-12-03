Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269914;
	b=M1Dh0GXpzigHiVP3B1Qvk0AxJHc+sMKW6zsD4uY2/Z16ph11EaxvEG/QEtb2LkuMJxO0
	 Rg2AG/qzYFNwD/4TVG+aHDzovnNOQr7911uYOtmq29Ez8XA4Zn5g5XWSHn+Zi0uIa8ilD
	 8SdWb94Nm5RcZdVWWYqyus9NUzazQPnD6qlG7HO19u7JcHVi7hmOSeQP8fVTnaEEkP7Yt
	 GjOXdame7bZJnFn+SbE/WPFTW0gfxuQwkhY4Smm5MIVmic1VU3LVFB1X19vD1Llczwfuc
	 mck+ix4xp+UaooJ2iMzmipwb+AZBXp1fnN7oXrJC/8GCHSXOU/sgfkOtWvueY8sj3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269914;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=pwEs8ZIecviLo2XEACz04X68CNcmXms3YSOXqy9SnE4=;
	b=SOMi1GGuCY2aEc0D1PHjl89BT5mI5aEHLOFyAa5P9uUNQhUTnOyTAlXPZS6Wi/JZBbcH
	 Y98Nha/dQaW2auG5Bieexf7DCv5qn+Hj+jVBx0P2bDu432d/Vv2ynNE1TRPu9dWnCpJ41
	 B45lA8Tx4rIOusOfzw79AtLy1zm2hnMZBp5AXMSI3aFgHxAX5errxpr3xKlwKts0Cje/U
	 sKxAaquGKwzMHay9JC73jO25mMbtQBGFWhfadcD9DaSDG9ovaGrzE9sQ6319SlwtVY20w
	 5DAzN4SL8qn7K9cxkxvTjNJhU38vAMyT10V0NDv88YudwEH9OVVq77SQEfD3PoasLaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b="Y4M/2vE4";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ulNBKPmp;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA69606A330
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 03:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA69606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=Y4M/2vE4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ulNBKPmp
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 94AFB7A0063
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 22:51:52 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 22:51:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796269911;
	 x=1796356311; bh=pwEs8ZIecviLo2XEACz04X68CNcmXms3YSOXqy9SnE4=; b=
	Y4M/2vE40IULxs8W+3QRNydc+G42hpyW3ysc9V3IuVNhftma2PE+6oKF5IgNbn2V
	mkrHPDeLTJLPB5JCnmbbiQdRLcVs2JgHXgpxmaKlpBy8wslktJ0A+A2NyR9StGro
	51GO75Hn0ovu/GBTCFZybNjDYJwpnw7KK5VCudK+MY1j9impq8gEv54GY3iJr4pw
	cZxuOr1d0odfMRazKbXn1bgEvw4JZtFo8pf24IWGk23CkwAeVhOgWhh4GL4J9QZu
	GK5JCM+w9+a6iHmnlU0vzo3VDv8tKAlisMOJLDK9Eu46qJmLfhYcid7ZPcOG17+b
	h3OxHVLsRV2gVm9ur+8/HA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796269911; x=1796356311; bh=p
	wEs8ZIecviLo2XEACz04X68CNcmXms3YSOXqy9SnE4=; b=ulNBKPmpA/w3cu4FJ
	CKD6bVokPOYbtZVvPXHp9aGMzqmElgvQlgMdBBVaGZiPPGNZ+ZrNEc26lTP1tj+Z
	KQLUjTHNgixvprACyCFfALt5ORY9xriUOQQ8zek69ywR/xhR48GFjnPoTLB5ugwv
	k2++FGL5oR/zjpk44q4XAoi+7syBpnD7Cx/GlztZqmuI4TnJ0owaiP9AgawAVf+v
	eX1jHHXjtJoa33Mx8PiQiTyrd6Zme56xzrDcr3eFpyOkDxVB11oLRPrKXDVHzx+i
	hqDTWNkExsRpyYL0LRn6BO9Lwx4pntfUYlmkU8015B+GKHpqR1rMgUnU0MAxqivG
	ZIRAg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269911; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:dplLeX8QAlu9Vpr09YHBlEoHlcQESWwhims9MujKcTMgnTa
	IZ1NhYJp8IqOQKlc4wkOdEYaQEZyzlCl51rU4Y5umuL5lZ7xvnpdzJJJJgHfVRep
	skTLqnEKxyWraV0UATMD14NAch8XNxwdOtBBgpf9Gt1sdnqPkWNI2C9jeuV29LG9
	EYz9jmbplnmJ2HP2NOdbJvStSTlNtQ5zbZdneWY8z4ncZ9J1n5zQ1CDgAfa9SoMx
	sfOKzdaQzuAbIBEAafHB4gCLamv1k3ZCsvM7zZ68HYP/qytpsV9hSzxQPP4CmsMO
	dtAvu94ZXRd8KOzCZpM1yFtBOubXXJtaACoqs0w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:v76k0D9QJK7rHTSYD2v6XjcA2wTI5FJOFhgW+DXUizI=:bZBKzopYSedVKDEGaIatSDh2GtdVSKGPPwLAFj1/1VQ=;
X-ME-Sender: <xms:V-cQa-WPzBWpt5fz49fM9eyr0hTpUTdouOPgPABtRvRF2ewsqbj6Kw>
    <xme:V-cQa2Ztrgu53p6BFO9w_O3N_PmphlQ9-eVfeENv-PrBHpB3Ze252m-vjthvlJi32
    IWH5QD1Yip6a68pGgVbI1jHMpRPfufN8CLMXuOxAcRF3_-w-mE>
X-ME-Received: <xmr:V-cQa9xx58UPhHssp3R_tntTcK4fm6ayfgEzZqzy2n6buCfUzdKM38vMqXWNX9f0e_nrNzah2T6NKtNOXt5ZNgWI_rAtAKc>
X-ME-Proxy-Cause: dmFkZTFAuHs52AtvqpF75e9F0S8HwqnFmej8R2fg6yA96nHm6Ox61VzHPh7NIJ8pxn1WGu
    ZbLkXrcSkXZXNEYchbDhlVSPZtm+yBhYYqPZVhwyUpoQ5aSI2VTw5avO8xJLkJsoyspa0J
    U4/VxU7GMl8ORRLfYxMlSstRDOYr0VHR/O0CBnLTAJhBAzQpEjxTJYGmDSYOJMUARc0bvD
    qbHTP1uTiDYWgeuCaDg75Nom4sLUp8vto3xuLPTp+p/gY44P83vGP0/v04FcV+/CiiKnga
    yvsPLTnS9rytjpQRf20LpJG3lcZ0cCofW2nIqujq33XeA/btLLuOgoKrtB9HaXOAiv/GmB
    DP+qNlBWoI26Y3LbmdGXEx/hpBWUdvMVfq1PiTqHqhlnJ6qAElgQo1WLsJVbcaP499qiZT
    jATX6SHk7i44CTXsd+fJ44rC85z3cVdxqlTqiJ6FFv+1h/ZkLvqRaPwGFjhqxrhjNRiM4l
    Id+xxFzbwLfh0xj+sdCIGRYLY6E129nijqBtqy1c8ckU/qrPVpJRH2YtnxCaRxKBM6FBfN
    XyuqSGEJT0WMSXBdm3JOhYQ3fpgmyTVjXVVSPfblCcES7jBm1I6dIMKdJBsB/y/TtxzWJJ
    oO53KS0/YZXMW0z6F1DcCz3EKWtNktX42gT+DMrHNdbNo6WN9x/0oFa5dtfA
X-ME-Proxy: <xmx:V-cQa-1fVSWJBfZ0uf0RAAeDXI996ia5USuu5AdJRr7pR3dV7BVU5A>
    <xmx:V-cQa2lcj9TVabUNAPP3CCfoIxgJCHvqyYbhZDXPJkOfhCO-jZmRPA>
    <xmx:V-cQa1-A27dNkptwmOz5h3a5K0D68numAbACUgq41gIPZm9U58zi9A>
    <xmx:V-cQa0IQ-AAdA2Jl25NASHLlE-_NUnO3jz2wPFY1wS_Z9FA7chSotQ>
    <xmx:V-cQa8bud1t1yy_gFmbk1pDM4GhJHBwEIL3P8W795eqhXeuq3Pf6y1u1>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:51:48 -0500 (EST)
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
Subject: [PATCH v3 4/9] vfs: don't call ->atomic_open with hashed negative in non-O_CREAT case.
Date: Thu,  3 Dec 2026 14:43:06 +1100
Message-ID: <20261203035012.3171433-5-neilb@ownmail.net>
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

If lookup_fast_for_open() finds a hashed-negative dentry and O_CREAT
wasn't requested, it will be returned to open_last_lookups() which will
bypass lookup_open() and no call to nfs_atomic_open() will be attempted.

However if it doesn't find a hashed dentry, but lookup_open() does find
a hashed-negative, then that dentry *will* be passed to ->atomic_open.
This is inconsistent and somewhat problematic.

When O_CREAT was requested (even if it isn't passed to ->atomic_create
due to permission issues), ->atomic_open will have exclusive access
to the dentry.
When the dentry is d_in_lookup(), ->atomic_open again has exclusive
access.
The dentry cannot be positive (that case is handled in lookup_open())
but if it is negative but O_CREAT wasn't requested then ->atomic_open
will not have exclusive access.  NFS currently has code to handle this
which should not be necessary.

To provide a more consistent context for ->atomic_open handle the
hashed-negative-without-O_CREAT case in lookup_open().

Signed-off-by: NeilBrown <neil@brown.name>
---
 Documentation/filesystems/vfs.rst | 13 +++++--------
 fs/namei.c                        |  4 ++++
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index c1f3ea7aad67..d1d32540e85f 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -648,14 +648,11 @@ otherwise noted.
 	needs lookup.  Cached positive dentries are still handled by
 	f_op->open().
 
-	If the dentry provided is negative (not in-lookup) and O_CREAT
-	isn't set, then there is no guarantee of exclusive access to the
-	dentry - another thread might call ->atomic_open() on the same
-	dentry at the same time.  If needed, a filesystem can ensure this
-	doesn't happen by returning 0 from ->d_revalidate when that is
-	called with LOOKUP_OPEN on a negative dentry.  This will ensure
-	that ->atomic_open() only receives an in-lookup dentry, which
-	always ensures exclusive access.
+	It is guaranteed that this method has exclusive access to the
+	dentry.  If it is not in-lookup, then O_CREAT was requested
+	and the parent is locked exclusively.  This will be the case
+	even if O_CREAT isn't still set in open_flag (it may be cleared
+	if permissions checks show that creation is not permitted).
 
 ``tmpfile``
 	called in the end of O_TMPFILE open().  Optional, equivalent to
diff --git a/fs/namei.c b/fs/namei.c
index 55ade0626f2f..f2c7a69f4fdd 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4608,6 +4608,10 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
 	if (dentry->d_inode) {
 		/* Cached positive dentry: will open in do_open(). */
 		goto out;
+	} else if (!d_in_lookup(dentry) && !(open_flag & O_CREAT)) {
+		/* Cached negative dentry without O_CREAT */
+		error = -ENOENT;
+		goto out_dput;
 	}
 
 	if (open_flag & O_CREAT)
-- 
2.50.0.107.gf914562f5916.dirty

