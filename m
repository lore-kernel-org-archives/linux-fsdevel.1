Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230203;
	b=VsL1NWNQ1BHUlKyAAp9lHVm3Z5AbvaCcqnhzRU29rJ6opf8GMFLOFqJ81wnUvfhHoIdH
	 7h4q5XkVJQGPTLYojPtBXG4WMY8JhtHbWp+LfRoekGll9sfhBIoMGXwe1AMRw9R4kPctH
	 3AqwurJpNGAL/EJ/6kaX1ruFn+fkz7a/UNPE7LPpcbV8jAdyabQQkWgnFBTVz54smiIUG
	 NP09N+Quuxj2cH6z5RD28BXq6MvwGfjul870Dqjvzc77IliapViV6VqrA0ml8TwpwcHI9
	 l8+axuB++u/X8gXOGJYLZzCwR4KmdtiCiJ/PJsi9hQ0qE/P0Sg7PXnaWODSYuYjR/WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230203;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=NvZwe2AtXRF3AVJ7vvT8qAI1ShkdA39lIvKqr+4DB8w=;
	b=vahiV7O73Vu/RTXraj9ukI/LQmrulVX20ZsgCiuw/bQMYLe4rCBwcdJn+QRc+cjwCdvx
	 7OqSY6PJRjyDgbw8xGPy2SglaOpNCDm1RkX1I6ShGJCH8F4/tUbNksrpEEbIVqJy18CGC
	 GhRxPi0bdAgG0oX9nDqVi6FDoHWvNUrmoLXVrxKbWy8psIb8oWDhUKB79jM2aVtQJPZo7
	 UkRhrumr0NlfNkUeVAdicB7ncXkRK/4oQ34+68T7Me+zdZq0m9kw2X4ffs8BS5xzhVSru
	 m60r4u3bdPCdtAbrxsie3ztS/xlIn1hCjHCLbpUJ2bVAoUDblVq5geRZeDAyFpCbhsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=bsrQRHwM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=LF65otUy;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14ED7606A68F
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 16:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14ED7606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=bsrQRHwM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=LF65otUy
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 95FAE13003E6
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 11:50:02 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 11:50:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796230201;
	 x=1796233801; bh=NvZwe2AtXRF3AVJ7vvT8qAI1ShkdA39lIvKqr+4DB8w=; b=
	bsrQRHwMUJXKNx5G9zboTjOKm4B4AexAq2RRqrWof7CQmxc64AI5+krXVNR2WjDz
	MooeoFDwKhYEqngN+7Ypfxojlbcv89ka6+jw7uzwBnKZz2TeK1zI1KBjj0/MOPHt
	hUZaTNbwTOQjnUIxXqQSQ4isOh3wM3RwGs9ljNVZ45FgdUKCfQ4atqX+JcmUou5r
	CMCf/YnTGnHRjAmena3b/6acZgYaqwais4xaZ3ZDqdMM2snNuu4k/OjMnul822Qm
	6zqZvSo5tIfUNlhRvytncWwOFNx50hTeVLNpOqTm3u95BvRqXOmDD2PpFHIwQaC5
	kjs4WI0dHu+YuxmgA1/hAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796230201; x=
	1796233801; bh=NvZwe2AtXRF3AVJ7vvT8qAI1ShkdA39lIvKqr+4DB8w=; b=L
	F65otUy5r2XFtu/BP8BAEaxp8WT/UFuX4V00oRN49Iw+doSfui0igHSPBiSX/ZLB
	a+82qezZGdZdTso8ylzQHPscExpUozADt4zNiJ/22Md0YU8+CkwwHU8yjW/sbZ2g
	thRLtjONCQvs9lr2x9FbvixRqSDnGaP2TIj6xWKNJldCohRdgfVQACglSWa4twr/
	1VHjiqUj4K/NROSRTH6ZUpZiWV80BHw1Liri+eBp1J3O/IveUUhSg8GUOBlru7Uh
	fR4UPMppehkFoopYC/LNN5ldSgyOEq6jAwMo2xNz5DYf2dPUK7KnjRHiOa8DLMlE
	fukOlZpucIqO+EYFhU7ng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796230201; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Dw4cAMNxIlS7bkE6tl22sYN0921ROaff5lb0dlVm7OAnKV6
	1XQmW9nDQOzfuJRts4GO2odsPvTSSk1BW0oNbeK3cU6eeu4WXNPo3v08ZNFbgVW8
	n21uICYvsyKwrb/VM4PA3Hg+yK3JWvXmy3MnlA4ruSONzuGigi4fFf/nDoIwE21y
	PjJk2mPMIq8oruisQYn3qCQ7QeL6OU+hg4V7LEOVadlXPdI7GDZP2E3GLi58GgyF
	dfmisxMmXDqadfxme8U3k/9t0VrcCG5npVkAqqCqL9mHKDanwEvBTIk1gv2MZ6iE
	qbpVOq+EAFa+cVS2adk9+mBq9esrtcI1Y9gK29Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JIGu/NAjpCN8UMjuRDjvbCGFnX4FOn37XiDpqJ2BKYg=:Ql9Fsq+NyQRkGGq4QyK4lO9U7RikEjpFVynYUN8FkHQ=;
X-ME-Sender: <xms:OUwQa_BpVRbLkWwPsB0dv_q3D8yjHCpNSN0AKf1HkJxCix21BTM6Tg>
    <xme:OUwQawWPWuQopx7rpyFXGBpza98etgw6GuCWZvRbw543O62smZe5Eq-WFzFyJyLO0
    Idp89ZotiNOSXR35p8RD7dyn0EhSqCdFOhnw7pfPRABzuG9saiHDCWY>
X-ME-Proxy-Cause: dmFkZTGGz2hw3k5REP7FW/mhiL650e2CJNhtC26MZHPbk/zp5OpOk9YWTrq5IQPyWH4D4E
    3P8OVOJ2c9rDlYpzmuyw5o7LDHHpC5HlH2YnU1n/pKU3qYpgwe90Vw6PJsYTK/UR/5Kqkf
    VuviMD7aa0AsZby/7MH8/ywWkqbMr0Sm5te4X5IRmU7T7a532eqo/XKFdzbxnEDX7MpbO3
    pglweyYeYyxhNOGdgSK8gEUB4xelRwFttp/MIP+EkyNT2XMAdG1N1YhrUkBWQaS0LwAkyD
    Sk2nym+YYjN5lSdgMKFIcDLg4fLJf69mBs2/0i98+wVqupJxWe56YKub9oJon83oehhfWw
    cKHdRaY1JTe+vJ8cidlND35dh8+Wd1f9t/851BfOw6+tadaW4yT2dzaIkjITYgDD+AFdgP
    54usw8tnv0Yp77UhtspeHr2WdtxcQI6uI4XhuuTur87AXuDDbAZ0jTwxMtqciAKsQsvo4z
    BAjI4hvCOroMIJH/9yv/IXJpedNBIzKxYenF/HBhkuC+pDwuC2Hy7d689zUU8KzOcIh7th
    IA+b5+i8hzw6qpf00pkL09nB7L+CnhxZ9gc8ApD6GzcYaMDvA4DS1LPXhgtB7qi+swKS/h
    HwMpVWLDMK+zHRcVO2BWTTEid7p1fceH2k5KfQU3vhWH2HxQ1+mGUEqzuTfw
X-ME-Proxy: <xmx:OUwQa3lPDd46znxdaO7_1b89m5EABcKuQuN-D_XTvPLBbl1-nYf1zQ>
    <xmx:OUwQa9GQa7GHL34w0eUifacYlQv5hAE3Jcn6rdITEs4__juWD6upBw>
    <xmx:OUwQa_5K2Ng551qA5hXfiWWbSA8mnNQoRz1DaTJsi_VaI6VgXtEQ-w>
    <xmx:OUwQa1mQT5xTwHfGTVnewS6A5ILRLKzUtVYS8njMLBxsztvQijxsAg>
    <xmx:OUwQa18s2LhoG_KqPIrX0oqAdswILlFprvLZST1PdRASJhFTHfrG-1La>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 10114B6006E; Wed,  2 Dec 2026 11:50:01 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, driver-core@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] kernfs: deactivate a new node before publishing its id
Date: Wed, 02 Dec 2026 16:45:13 +0000
Message-ID: <20261202-b4-kernfs-new-node-v1-1-25b4eb0468a2@bacik.io>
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

kernfs_find_and_get_node_by_id() can return a node that is still being
initialized, although it must fail for one that was never activated.

Commit c25491747b21 ("kernfs: Add KERNFS_REMOVING flags") made it test
kn->active instead of KERNFS_ACTIVATED. The flag is clear in a zeroed
node, but an active count of zero reads as active, and
__kernfs_new_node() only sets KN_DEACTIVATED_BIAS after the node is in
the idr and has its reference count.

Fix by setting kn->active before the node is added to the idr.

Fixes: c25491747b21 ("kernfs: Add KERNFS_REMOVING flags")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/kernfs/dir.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511e..9569588aac751 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -668,6 +668,9 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	if (!kn)
 		goto err_out1;
 
+	/* must be set before the idr publishes @kn to lookups by id */
+	atomic_set(&kn->active, KN_DEACTIVATED_BIAS);
+
 	idr_preload(GFP_KERNEL);
 	spin_lock(&root->kernfs_idr_lock);
 	ret = idr_alloc_cyclic(&root->ino_idr, kn, 1, 0, GFP_ATOMIC);
@@ -683,7 +686,6 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	kn->id = (u64)id_highbits << 32 | ret;
 
 	atomic_set(&kn->count, 1);
-	atomic_set(&kn->active, KN_DEACTIVATED_BIAS);
 	RB_CLEAR_NODE(&kn->rb);
 
 	rcu_assign_pointer(kn->name, name);

