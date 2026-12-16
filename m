Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452279;
	b=RF9Gk8yseYNDWOxgYdqmLxDGNV3a+ER3YEI1maiX6KNBQOdqvq+4fazc4y27O5uXt02j
	 +dTbAYZ65V1yLBmFOEhZsSYa57l6GjuF4suLYdKaVuwWuR0fTbJDBImJrFIZZWvhmcqVf
	 +cV+b1tlikn2LO6mrzV5EWMTLjuBkHUkP2n5+ZhnznNcOqcIlB3TjQqIcA4cOmKvgDEkh
	 0+/CvnoiQuF9pd2bimLdF+qQVMydKpqSKJazGjbWVTlyr5k9B4dYSRv66plc9s9p9RrP7
	 yMD8Z7mtfosKZZKOtAX+JHg6t7wGXE/S7WufS4sI7em4YHKxhCJcbXW3F2tPpAZqnMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452279;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=sc3RxihWw0luYzKkIIzoQ2IiZ23x9z7dMWctInuRAz8=;
	b=jwbDWDD5MI1i41uX14uvuBEOm2L9SKQJrhRveaGEnoUw6UmwToctVnvTBohYhbIRpgF9
	 dXGYgE4wzs5VNKesqzjvcNj8SEpTropCOOf55XGUkbv4afeSFnR6K/eBQmHcgyMEp17LM
	 WaY87zTN92+8PdpUtu6qN1FQdGSMfm9tEUdHw0uOOv2e7eu2/VJ/AIei/LGmO5FOtRCyp
	 L2k0FgMN8jVpF2j6feyFmLdqkSY81jUzdvKz8dBhQfkCdMnWcl9yjHwQAfMja8cB3D2VY
	 AICaiSzJbvqscvk6yFGCuPnr/kGBMXhsbLW9hwKuO5WrwJs4MxfL9khDTCMz1Y1ir5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=MUDQVvds;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="zTIB/c9p";
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F001B606A6A9
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 20:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F001B606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=MUDQVvds;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zTIB/c9p
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 4BF7A130017E
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:17:56 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:17:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452275; x=1797455875; bh=sc
	3RxihWw0luYzKkIIzoQ2IiZ23x9z7dMWctInuRAz8=; b=MUDQVvds9X1T9A1ecS
	9ST04AElNlXkvgnSbST/d9BsJ+i59eTy0h4RfEHPPD/PDNV0jnl/igFDZHH0AbjB
	n2mG5kvvUcGHMC79x1guSfIOljghvvvTNFX1xUXBenOxjGnDUiVzpNYnsVvy4fvg
	Xjzmr/OMVvagKx+nR2IYs/tiZHe5efWk7NxBVxjqT9dN4rg33bx+mBNGT49zczF9
	nf0eMYbWJV8jXjGm0tyjKBcgc81N0KjGrDx8VkfcGdRKLhIaV5EMuUbSZXW0HXOE
	NOt13A2OPUjrU/NKaNx/lY8wftSe8//ERwDiV+u9k24wdbfI3xFBBqx1ibhuOvnf
	7Cvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452275; x=1797455875; bh=sc3RxihWw0luYzKkIIzoQ2IiZ23x
	9z7dMWctInuRAz8=; b=zTIB/c9pAaGHUaWfvkQgYpmL6eT4o1aSp+SJ4htOuBCQ
	uotIDEcDU2OTYPxoI7528l2eSdhM4dnFInhxwW5F5nvyqNBYeHy6tpT51NRijKJq
	mMRTYZUcQio3Gpj8on6XrFwx0f1UeNIjrPKvp8JROt2kjuDOWU0z5cUKMSlWgp80
	0n6hcUEOo9fOLKfPoKmsfelHGSk2DrK7xmZNbHi4k2UGPVFnDoVwAWYR4DDSnycu
	Ft8jIRwP0A3ODJgv72H0xkWYccCEtwdJinnsMEYKEwGsm863Qyn53Jc3n39HwlMA
	qmWiQAvmZxMXlX3Hg/t7NJBmTLWxeFW4ATFHkajGOg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452275; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:BB7QWS2pBcJ1sM054qDGqQRvDIIC3TIaRGh7sgYUqxfOHV/
	keMmI+C/3EIepbZBG/vQFYGWsJQ8gJ71jVZhmziapW0Axn+6YpXYvnPdEmTu2+/6
	HFKGQfWFauIx/aBt4j2AqILlqo/Zf1Lfywvxb5BLv3sa8MOeQo/1DJYyU32qjdb/
	Ek65pdf65BYgoZUmQN6wIOi9TPJYZGUipKdnjAFFEqXLufMnKKLSCV3s3vfTJ+K9
	5gbpMeUkLwhpkZmXQZ7y6KawUO6U5pUfrh+i7GnB2NjC1Dur/3Ha3JSXsGx00OK4
	MnDM1XI8yWQFaiRhYNTIrujCOW+jNnIA/1Wug9g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:j5O6hQaX2+veifEvBZ9jA2FuG2W1k8W7B/LUX+FB5KY=:0LPvw+pEN0lZ+NlG4QoX9Rz0LrRqsBktEgLu241mFhg=;
X-ME-Sender: <xms:8vEia4mlFAUtaOtqvlk_oc2hZalAnG7kZeGIfuk9mw1zYj7pluJ1lA>
    <xme:8vEiayplXvo6IRCkltWJJoT8-WAnB5ObsqYaf2CWpSbNLdX1b3z-R7jsY9G-2OrZC
    PrSiz7sFCMYXD_jm6pLS2BLY-ZvxlqxZrZEabiJ13ZwMNmfEndDniE>
X-ME-Proxy-Cause: dmFkZTFh2ftxj+xG15Jvmk3qVgEPbvz2FUqWxRu7JHPURh6xvQeE8/vvWkMVrqKn0rG7HA
    ilv0orhz/EIfDWHLJTDX1U3FCfEsWsb8hJt/1CkmpkO6tV+UmJa1RB6JsTX+zl8kAL5hxx
    tV64k5WVMschMG13f/YqLuvJOfaxKUpX10pCVcBPPCVADyqLywqSMBw/5KgA2Z9r7Fwp0R
    hQce11SLBZRHo/Dxq5cCB7bfiGgMZkUkhUGnb00cgfnMWPHBOCb5YUWLLia4LbDquJ9Nwp
    4HZIbQnnhHDPUFIFxnk4wIdGHhlL7HRXQWgCEd0Y6/uW2xYrBhB0wupaavAnOtcb8XOdf8
    tooq83Yztdf6alu1ZnzMwT/EgMfC7kcknSoUVfF4+aJomY7r74DoXrrm8pqoMH3jumJ57t
    KGZVeIvqzJDnpM44J9P2XyFRzbg2IoJZL5pPVRfxFr4OBYdXnFr/xK2XZeXyLJcUqo/0K2
    WDGp1yg5JPZC3Pao67vuf/KN/gb6mgC++NigXrvrI7nX48g6aW4O/gE5+0lB+sZoy1NxOr
    kUk8cwTx/kcb6uJ7HVf0sDc52nqc0FKoWrtazDda1/pTcpXbwfNIMz11QOY+SRHHQ6OBeC
    ELjmPn/zw7kaTiA8+SfUvryCpeuURYAL5CXfx3LLHOw9dnPHeJ++QZ/3N9nA
X-ME-Proxy: <xmx:8vEia_7fJiZTuVdUG1momYDymTguenWbtm98MKdfN--a3UNsR_3Gzw>
    <xmx:8vEia-6w3GKQ23EA0V7cyt2d-GteFVa2dZiNM63swxtMWeUbwCiv5A>
    <xmx:8vEia9G3kwb9jqYV2oBlfdCj1Ysgk-7xPsWkZUElRtRF09CmaHI2cA>
    <xmx:8vEia-UHbxfxP-6o-vvyG6fRviH9aYWDdymhU4yh1hukmrBPWAAFdg>
    <xmx:8_Eia8VuvXY5KHw0ZykqkHbn-yGd0UBkzTu_zR8PSfsVMMl467uhe-qD>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id AB66AB6006E; Wed, 16 Dec 2026 15:17:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ApRlyPfEQTVo
Date: Wed, 16 Dec 2026 15:17:34 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Seth Forshee" <sforshee@kernel.org>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-rename-whiteout-v1-1-5e646a093c03@bacik.io>
Subject: [PATCH] fs: refuse RENAME_WHITEOUT if the caller isn't mapped
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

may_create_dentry() makes sure that the caller's fsuid and fsgid are
mapped in the filesystem, but vfs_rename() only calls it if there's no
target.  RENAME_WHITEOUT always creates an inode though.  For example, on
an idmapped mount, a user who isn't mapped can rename a file over another
one and leave a whiteout without a valid owner.  Then nobody can unlink it
until root changes the owner, they just get -EOVERFLOW.

Check the caller's ids for RENAME_WHITEOUT too.

Fixes: 036d523641c6 ("vfs: Don't create inodes with a uid or gid unknown to the vfs")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/namei.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/namei.c b/fs/namei.c
index 895dfe2a9ef8b..78c8bae0c00ec 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -6231,6 +6231,11 @@ int vfs_rename(struct renamedata *rd)
 	if (error)
 		return error;
 
+	/* The whiteout is a new inode that the caller owns. */
+	if ((flags & RENAME_WHITEOUT) &&
+	    !fsuidgid_has_mapping(old_dir->i_sb, rd->mnt_idmap))
+		return -EOVERFLOW;
+
 	if (!old_dir->i_op->rename)
 		return -EPERM;
 
---
base-commit: 4ee2c390d71c910f9d981bd18b895e6b85f572b4
change-id: 20261215-b4-rename-whiteout-824271c706e1
