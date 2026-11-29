Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795988038;
	b=DaDeUJzubbIaLK4QaEitiSkF2QFViLT8Kb0y03z3AwXefakCqPQrhTHSae8LAC7gtslI
	 nKQg+N9cfjlQcZPvmhX1r+vG5/Pxfzkp1BXs5F9mND534ldZuY4sOe4iy3wnL4bitIPG5
	 BRS0A0ld+fJ1GE4Hg5/u8pdI56aTBHDH5S4DJ1O/ooaCsRA/BRL63mk38P8+rVHafLcXS
	 rhfvpPRkkVzLhwL9ZfHC6U6fasXhPRzrImFAkkR9SoPmSMa/NmBxeNjz/gN1GEWqNTpvV
	 RqIFDXq5Mq1lSLZ/SWE4l2ceFV0C+FK6jOSErOZh8L5RMuZpB6iAn4MqpWBqKOAFe7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795988038;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=fHCZsIPfB/liLRyEtDWGNBd6fsUyXSw0qwdRZDbhjHk=;
	b=2IOZ8xHl373kntFJJ9Pap32DpVwjRqHNMM+hgrTraILRnfFEcAgFv1aWLBcfPiuTJs00
	 hIftEoXQUXDu84PefZzOKw/JIiPteNLKYJcJs31uUeBV4G9suz0Cc04Aq8KRu7L1q7585
	 U1mJ9oVfB+XcbqCogkRdtqCl+DfkzKNqrKYYoxExubRiiTNIHYttDHtiKI9OkZQE+Zcmp
	 7qdkzeot0Yp8TwzRkNy3WqFVRO8WNILqFE49Tljs4NXJIaskntglanCIj9DfSTkLCn1Mx
	 B7EeFE8yNTcDyRwx8YCuV++PUmtGPo/aW5nfb9zszEaormbRLU3iCjXMgKAmAdzySfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=hRfquarS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HK3vFGVF;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B738606A32E
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 21:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B738606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=hRfquarS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HK3vFGVF
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DA88A7A0506
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 16:33:55 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Sun, 29 Nov 2026 16:33:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1795988035;
	 x=1796074435; bh=fHCZsIPfB/liLRyEtDWGNBd6fsUyXSw0qwdRZDbhjHk=; b=
	hRfquarShZm43VddYe2frhB9TgZMugSNAdSV2mI3EgpXwrN1Y3CulhaXAkC9RcME
	Kig06tJVjrAfvbe4zL0ezMhOneqXdiY7uBt2fKpqSvlwSvrAIjVXY2GstJabdxlJ
	m63/v3MC2G3Pl0ObXjPBT850cHvLimou92ZCah9F2GQVt+iU7SclYcWmjPBOwrpz
	ZOxzMYHLQixwW5j32mMqDI+WFQTHRf6O2H6ca4Xsk8752TIBvn80xNcGLsAJUpfh
	4O0C6mnq2q0uQK+r7KKHbVVI6q3U5tW4BNz3F46wy1CArsYEQ/y+wSlgGP5KqZpI
	cpno+Q0XkFBZs+FPykxSbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795988035; x=1796074435; bh=f
	HCZsIPfB/liLRyEtDWGNBd6fsUyXSw0qwdRZDbhjHk=; b=HK3vFGVFEhSRdxVTc
	brEsK9kcDrkQ9Gub9BESvxX8DIndZO+8y4OWcgFl4dq4gv07tllH5ImvIbRUcS2J
	8KcIeDjIr7ezt3wNPkUmDIUn6W1Ldj53atK+V7busdJh3adutDGsv3eBeUL3KVGG
	PZK5kVzRtz4rWDTehmSnY2GXDwl0AgAgR01dkAZEvl1UgA+umiptfb7j2fADfSBN
	yRPpBik6b5NPYNWyb01oOyHXXiGsdYAEqyP4j1aiXy+5BdgdekstCrgrn1WxOMDg
	oHuDEbwqafIiW2guxjaQVCFPZv2Ala/TQP+xERtxvXaLMfSjWC257dJuwWnV7zFh
	H4JDA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795988035; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:mTAuamzeWoqfdGCIDjG8JcbLUIZfOrlQuCTPHrPhsZQVsl9
	jsZ1u7I2hKIaIJHWi0jY4PWEjp/9/RPUA37j38TG72coh7XTwVgHJyIUECQPysww
	pbaUesfsjfbR9jT++wtfZeTY/4RmYUvU7pfBJNfhBqFnx471sOrvJz3GALVQex3m
	n9D18tS6IbtKhhVqKfyTzukQbqDB0b0dlC+5d5Wou66ftWkcWP0l+/J7VmTcSFSH
	6tILKn7HaNJndeBAs+fMZqjDBegwvZ8sLALL7jXcvh2xFbC4rkseKbSPhERAMOUi
	FhCQs2Wq3qsNYUWhrS4hvmxgHj43PdYudjLSYGg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:dmnUEe6ZlRi1o9ZwrVFW6Aky5HA/aML+b/kJ4KQ1Q1Q=:B4k0f5FqyLCu5THmQjLgvy2ZDW3PjUQXTCp9+nDTYrU=;
X-ME-Sender: <xms:Q5oMa9z5q5AXJEcKYuzrVsdj5GtAYmWS7aqBx7LqvcvjA46R5PRzJA>
    <xme:Q5oMa0NoaE8CCvqab0v7YdOnTaiPYT4FlGifw8bvOoyvf3k2HOn1r2XJ7-MjXpyef
    HBc5if-Qh5aKHcB8DpzyAS4o5PHvFPwuiABJ6FCwgKNHky1>
X-ME-Received: <xmr:Q5oMa8bo04ZRCrwK1Fn7bJJGTMEGVnKPqSf7P7IP6o6IP3vFHnvsiIcpikvnBxToA_KEFL4IEZyko75fAW2FVSp6BqYsP2c>
X-ME-Proxy-Cause: dmFkZTGfp+6UBLGiiDzhhvWZmQgOIh1cOq5mJlXMIt9t8f7mgPkw9O54UqDYx8m+G8xM/o
    Glp6CyspmZznXyFFGTCiv0+krGDh55+K3LA9NTcd2lLQv7PKNzaQhv27TLlWxE8jja9yt/
    eWlUFkLA5Mr6taIlfz0dk/M2LK2EBEcXYVypLDPkiTTWLeGvj4LSG0FLNy+RdJxiQyRXZn
    Wtdviy/lwLA5MUDNqsONoZ0BA3L1qr3jXexL1MpEbyY/vX4FIEohn710ZVd5tExKi7b4rL
    GDdjuLOQekOyngfsMy6xhvW4PC8qoH2NEz/5pIsvLOSQuF+h6FUmbTSUtapjYLQKLuF1dw
    ZetXscgjBeUnQTiVuglbXTV7q0b2+itJZhcV40TzgZ68Wte8Vrhr2a/cp3j6ocTtsZp9CA
    vCqj0HC1ilgeTFrohuFnNNqB9QF/i2iRT6kH82UzVUIPuu9mPw0SnF774Odgva99p05cs5
    GW4pwiQEtB71KTR3O+nWfiRnp1R5+uonNQLkFbOk9ErHB9owvg56O4/gFFkK+eP7sO6+0Z
    kKNqfiGKS1Nys857kbdXnNZkcmXdTHmi4Pmwv5iCNY8FgowIE+AjrxFwyWKrxWopkjNUop
    HB0yEbyeRCDQOsSWOdJMG0Cb5u4tQnuMaxlaizMcYed8i0/wtkrk2SDy0A3Q
X-ME-Proxy: <xmx:Q5oMa2o4mjpJkEZSrnWhn5tE2V9dS0pPjaN9OSy7ZPuYt48GazPDGw>
    <xmx:Q5oMa5w1cIoM9U8MsxBVcp47SDuh4eBU1yr1YhVauSO3OQiVIfamlQ>
    <xmx:Q5oMa-LSkvLcw9u9hU6XhnWf_t_iH9Gjcx7mlzRpBX-kyso6jIWGDw>
    <xmx:Q5oMa74en8keOnCFdP0ALtSOrzH9cn2djqRRp01gZg_rrxoY2DqHdA>
    <xmx:Q5oMa5uIuIhxqmHTEskBIREN_ZjCfcFIiJXzkGNMm8N415YQnB9tNZ-q>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:33:50 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	coda@cs.cmu.edu,
	Jan Kara <jack@suse.cz>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jeff Layton <jlayton@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-kernel@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-fsdevel@vger.kernel.org,
	linux-um@lists.infradead.org,
	linux-afs@lists.infradead.org
Subject: [PATCH v4 4/8] afs: use d_splice_alias() in afs_vnode_new_inode()
Date: Mon, 30 Nov 2026 08:21:40 +1100
Message-ID: <20261129213259.2837044-5-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261129213259.2837044-1-neilb@ownmail.net>
References: <20261129213259.2837044-1-neilb@ownmail.net>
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

As afs supports the fhandle interfaces there is a theoretical possibility
that the inode created for mkdir could be found by open_by_handle_at()
and given a dentry before d_instantiate() is called.  This would result
in two dentries for the one directory inode, which is not permitted.

So this patch changes afs_mkdir() to use d_splice_alias() and to
return the alternate dentry from ->mkdir() if appropriate.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/afs/dir.c      | 26 +++++++++++++++++++++-----
 fs/afs/internal.h |  1 +
 2 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index e76a610ce89a..a98cf2059394 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -1258,7 +1258,7 @@ void afs_check_for_remote_deletion(struct afs_operation *op)
 /*
  * Create a new inode for create/mkdir/symlink
  */
-static void afs_vnode_new_inode(struct afs_operation *op)
+static struct dentry *afs_vnode_new_inode(struct afs_operation *op)
 {
 	struct afs_vnode_param *dvp = &op->file[0];
 	struct afs_vnode_param *vp = &op->file[1];
@@ -1275,7 +1275,7 @@ static void afs_vnode_new_inode(struct afs_operation *op)
 		 * the new directory on the server.
 		 */
 		afs_op_accumulate_error(op, PTR_ERR(inode), 0);
-		return;
+		return NULL;
 	}
 
 	vnode = AFS_FS_I(inode);
@@ -1286,16 +1286,27 @@ static void afs_vnode_new_inode(struct afs_operation *op)
 		afs_init_new_symlink(vnode, op);
 	if (!afs_op_error(op))
 		afs_cache_permit(vnode, op->key, vnode->cb_break, &vp->scb);
-	d_instantiate(op->dentry, inode);
+	return d_splice_alias(inode, op->dentry);
 }
 
 static void afs_create_success(struct afs_operation *op)
 {
+	struct dentry *ret;
+
 	_enter("op=%08x", op->debug_id);
 	op->ctime = op->file[0].scb.status.mtime_client;
 	afs_vnode_commit_status(op, &op->file[0]);
 	afs_update_dentry_version(op, &op->file[0], op->dentry);
-	afs_vnode_new_inode(op);
+	ret = afs_vnode_new_inode(op);
+	if (IS_ERR(ret)) {
+		afs_op_set_error(op, PTR_ERR(ret));
+		ret = NULL;
+	}
+	if (op->create.ret) {
+		*op->create.ret = ret;
+		afs_update_dentry_version(op, &op->file[0], ret);
+	} else
+		dput(ret);
 }
 
 static void afs_create_edit_dir(struct afs_operation *op)
@@ -1342,6 +1353,7 @@ static struct dentry *afs_mkdir(const struct mnt_idmap *idmap, struct inode *dir
 {
 	struct afs_operation *op;
 	struct afs_vnode *dvnode = AFS_FS_I(dir);
+	struct dentry *alias = NULL;
 	int ret;
 
 	_enter("{%llx:%llu},{%pd},%ho",
@@ -1362,11 +1374,15 @@ static struct dentry *afs_mkdir(const struct mnt_idmap *idmap, struct inode *dir
 	op->dentry	= dentry;
 	op->create.mode	= mode;
 	op->create.reason = afs_edit_dir_for_mkdir;
+	op->create.ret	= &alias;
 	op->mtime	= current_time(dir);
 	op->ops		= &afs_mkdir_operation;
 	ret = afs_do_sync_operation(op);
 	afs_dir_unuse_cookie(dvnode, ret);
-	return ERR_PTR(ret);
+	if (ret)
+		return ERR_PTR(ret);
+	else
+		return alias;
 }
 
 /*
diff --git a/fs/afs/internal.h b/fs/afs/internal.h
index 578fe7d35ab4..6690df4f092a 100644
--- a/fs/afs/internal.h
+++ b/fs/afs/internal.h
@@ -899,6 +899,7 @@ struct afs_operation {
 			int	reason;		/* enum afs_edit_dir_reason */
 			mode_t	mode;
 			struct afs_symlink *symlink;
+			struct dentry **ret;
 		} create;
 		struct {
 			struct dentry	*unblock;
-- 
2.50.0.107.gf914562f5916.dirty

