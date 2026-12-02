Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230211;
	b=YhOdUx0/GCDZ3sQzeQCfQKxogVkKAh4dfO/mSDVaZjtbV6bBwGrDKlFQ3Rlc4RodSKrm
	 jeWCgvtEGUBmckQ97NSkhCsjBZs1LJQUIJnNGB8KEPfyqj4Ic9oWfV1ozmBVTTsflZQI6
	 xu7YxONozByheiED5wGJPq5tQu7vj/goWp320O0wcFTC5J8/+Wlxg2+H4dNh3sUEZcs5s
	 GAdgL9oRCqsOBO3sroM31J7+3N0dPISNOENB5FSzHf8uKlKQDy+M+MtG7mbC7vvmoPvgd
	 3fnATefTZMIvpyl71r/0pHB7aRLmMQgPHIQQuzb1gn8Iyyi48W8C+nhBM73Fa6o3UpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230211;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=U4J9sdR78es/13ac+T6mgAwZHHm6Ds4rA9AZsrMRU7o=;
	b=P/yiuy1d6aPNecIp5jHC3Dz6XwrEIqpIGsNNKh2zs3z/Qf//+gjv7oWidX3Bnnv/xRNj
	 PUYQyYtIjXVf6926kkUtwYo36uiR4UoOVMXWuzSPvqaJrz4t8/GgvovVeW8S4YuKHCicv
	 h+5/zBge2OYjowm1DNxTtBVhkmSKCFm9ErwKjou93LF1HEYKu7zZYRakES2RxAvpXfv9t
	 h2XK+GpuWy/qrZPrdeHSoe6hhRQt0dP6tLZrm62TrW50B3N5s2yfoWiTsUkt5tS8Y4jeG
	 r8FvlG/yuGhhw8og1WZBmGV05KDKX2K9HN3ugF8LMWx1E6/yClFn+iXeVJ7xVz8n9EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=eXIasg4I;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Yxm5Aq9P;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF8A606A327
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 16:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF8A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=eXIasg4I;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Yxm5Aq9P
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 5AF2413003F1
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 11:50:10 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 11:50:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796230209;
	 x=1796233809; bh=U4J9sdR78es/13ac+T6mgAwZHHm6Ds4rA9AZsrMRU7o=; b=
	eXIasg4IHL0mR6riJP4gFxQ8IE3j9xF8ryz8hb1lYVaD+OQlc1HkO3bBbjiuc4al
	sSf9UPZ76DjPZNFNDKtbzQZC8ogWb9uEVqTExxUjhebOxdfq6YfjBayUCQTG47RE
	rQ278QcrKG27K5SpV8YtbmnVafYQD7oSIKHF9FddMLITqoSdIdDVOzp2AHfdrYeM
	7RQssCtcZSDGMydXR7ZhZGNFpaoBO8huaIKuGlw+oR9s6DJUHH1HMNiZv1doquzi
	2TBjTEMEnWFwIqCOyr9xltBTQVhjhYDaiY5yYsuuiSgCy4x1bWtLhxhhtETR3xcS
	PyXSw2Y3a458h02R8jJTIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796230209; x=
	1796233809; bh=U4J9sdR78es/13ac+T6mgAwZHHm6Ds4rA9AZsrMRU7o=; b=Y
	xm5Aq9PdslAiRUskyJy3jOsDDBEctXTxmrRSmQ2fEli6sQzAk4TJcFrB5Pps8a65
	Rle6XehbeGI5BZsz50rrvbWMEPGemeOhgHJraG6rbtlQpoWTX7HSiRueab8eIToc
	vJZK1e8vrbClfbGII8SzYnDeXbZWbQTIx9+J+rq3EdJ7H5/12uzLAFfpijXfdW8z
	ni3DUTmHuZ8nAJPqW7Lper4SIQtyFCe+yabCudfL6K9cT2gQlUYQNEmPEezTuJGR
	iee6TdLoYL0zcIo0q0DcPr2MIc1rLZfy8Gy++h5Px5AbABTQdyvmZSKSXSoZ+olk
	OdIAWeHlmJkr1CdjKTVVw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796230209; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:JFCksyTC2UFx/KBkhnnDlid+uMJEek/KrVyVbzkJ319k+eL
	ozAyoUCa7J4s2+J7NknMZXe67eeCBMYREdoDB7n+pZ31++loSzG3b4gEhA8ru14q
	XOhRnHLAkEKFVFXSyZuzqLZMGD014iUy62973OSg49tMNQxSAA9n4U4U7EabnQVa
	9s6bNC4U4coP/Jo4+JhI71SKaSx/RdyiWtJaTvoaKjCWihhx7hIIZB8cQ0pc28T5
	AnkuRsqIbUdJkvFKJS7d1jC6R+5O2MDeNxbuPg7Y2XyDVBFfL9iHBc/xfazr6PGL
	8bA0Kjbcyk+P0KVUigVx5KHu+HHsnkDxkCF1j9A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Jq3lAHtpBmbX391/yXnBpajs9IWTqqzOEH2NsNKscH0=:zeYl4xj3/j1A3iIKE+KNCP84qnVRFXyac/FGWQs9hIw=;
X-ME-Sender: <xms:QUwQa2k0XURRoMva9xAAvHydhFRs39AGhUtoVUsTV4AqJoEg5nWLXg>
    <xme:QUwQa4p6IBPJWl-YR_iCq2sbxDSfKdwXat4hRw6NRr9_pGJRCwC43YXBre46J2lrs
    41yLXaih8IWlGZp-CyBKbMQxoYh9GBhPFrzoKTjWyLeodJqSX2xzER1>
X-ME-Proxy-Cause: dmFkZTEWWpDrEIXk/GcNeTAglrMZUNg8I/41L3ZB6BabA6dNjYu795J48cXPkeVRDrXKGR
    bF0ncZY4R5td0w9S6cc3C4mooKKO/S/0elGEg3FLnWVG1+QleidBNNPJGsAtMjIC/nNcQl
    mNDRZaAyi54d4qhnEocv2Vm+P1l1kfkX5CsUTLGkeKKZdk/JazApJTeC7GlCP0MMKUOkwV
    w6B9yLXCPumf249E4EqJ0T1IK7uKhm47b3hWpLakkH1rUuPx8kpzLLm+NX8JrWCNYL0zkD
    E4Ekoo22FLdGx558GcU+wlGT27rBrlsDDMUkpz15GTai+ClQK16I2PAxuVps7BZZ3TrJgT
    3lZxIX79EyRKyLNLW3kE4NpzK4epKWW3nAx6SUWZgaYcUWqxZXElUkfKyHeO7CsmVW+nmB
    u11eJy7ef60nmjH20EfkBJtoJL6r1pb7YGNqyGyjhZWRZE7XgzspFb27Fhm8lZfXgMgk0p
    0hXy1gawetY2xP/v+SZ7jJYLofh1XS4H1JlqmEERexb6ryfq46/OJwCiAzrkAs7Tbp70zZ
    ZGj0DJbNmVa7tK+FBdmqoAd+aIUQMCIyZL44RQ++p3+xfCzzxHnhy1RXBj68IlDogkEifs
    2ePuqKWD7H4NtTktZQwzA2Nsh42foqfMCSIeiKTRn4YnA+VQC4a20tyTIdBA
X-ME-Proxy: <xmx:QUwQayIp2p4QEyVPpNhLi3SfWmwNbqxPaQwP76DqvP7JIoRdJHKL1Q>
    <xmx:QUwQa8YT_gnyseT-4v5tshYS3BfQMkaaysM34Q8IiMTcLZ8516U0Qg>
    <xmx:QUwQa08rvmCwauLDVlH77bnrqlM6RU1rYGwxtW318PMapMQQTHdx1w>
    <xmx:QUwQa9bYZAn_C4EmccDzUm55fBh1iUebe7NtoDzU-4Ay8zrjsJH-zw>
    <xmx:QUwQazjGO8afP6kciYHeqBfvSqgVQCiZV6LK92ER0JiYiAcoNm6icDrz>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4B9D8B6006F; Wed,  2 Dec 2026 11:50:09 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, driver-core@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] kernfs: RCU free a new node that was already in the idr
Date: Wed, 02 Dec 2026 16:45:13 +0000
Message-ID: <20261202-b4-kernfs-new-node-v1-2-25b4eb0468a2@bacik.io>
In-Reply-To: <20261202-b4-kernfs-new-node-v1-0-25b4eb0468a2@bacik.io>
References: <20261202-b4-kernfs-new-node-v1-0-25b4eb0468a2@bacik.io>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

kernfs_find_and_get_node_by_id() can read a node after the error path of
__kernfs_new_node() has freed it.

Commit 4207b556e62f ("kernfs: RCU protect kernfs_nodes and avoid
kernfs_idr_lock in kernfs_find_and_get_node_by_id()") moved the lookup
from kernfs_idr_lock to RCU and made kernfs_put() wait for a grace
period. The error path still frees the node right after idr_remove().

Fix by freeing the node with kernfs_free_rcu() there as well.

Fixes: 4207b556e62f ("kernfs: RCU protect kernfs_nodes and avoid kernfs_idr_lock in kernfs_find_and_get_node_by_id()")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/kernfs/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 9569588aac751..257c6082f1a82 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -718,14 +718,16 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
  err_out4:
 	RCU_INIT_POINTER(kn->__parent, NULL);
 	kernfs_put(parent);
-	if (kn->iattr) {
+	if (kn->iattr)
 		simple_xattrs_free(&root->xa_cache, &kn->iattr->xattrs, NULL);
-		kmem_cache_free(kernfs_iattrs_cache, kn->iattr);
-	}
  err_out3:
 	spin_lock(&root->kernfs_idr_lock);
 	idr_remove(&root->ino_idr, (u32)kernfs_ino(kn));
 	spin_unlock(&root->kernfs_idr_lock);
+	/* a lookup by id may still see @kn, this also frees @name and iattr */
+	call_rcu(&kn->rcu, kernfs_free_rcu);
+	return NULL;
+
  err_out2:
 	kmem_cache_free(kernfs_node_cache, kn);
  err_out1:
