Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398538;
	b=w+Oq8w0po8Ezo65KJJD3cu381XudO3MXNYJVMG98T1vQ1oEisouY65/oB9zjWTwRVzp4
	 VP0xpIbVbP1fgvpt6DxMnOG21ng/Btoajw1tR7oPG+FNyEo4eEyYHAOMpuOOCBBSsfl0L
	 ZwCE7Kd6riSERlwg44zv6+iKE3qEMt0O5tHDXV0BIA3T+aq1QteGl3Ofmf4QnE9cJDTSO
	 jO1F3j7i2Iyws1mWrGP3RHXcOpypWIK+yvo8Gb3cSxkEoyQheNbYpvQfiZBR2epT7mET2
	 oUZjpbo0Z14/EaThPEYT7d7DghUUFcySAYNXd+yQUXBArAD52XYOPlrpXFzNIQO5TTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398538;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=1dUM6wPL35PlQBP+zP7RfQqgcvetqSMX2sgI9rsglsw=;
	b=iRSOw8CBnQftQSlZAmQikOKgWVdDFl2GW5dMVeiuHBSLkNYHCbAbC4NYYRnO3QJsuuPt
	 fNm++wJH8mPKhRoPgODd4u/Fkp0U3lNha4//9CHqm24NOnDGwLf3ZD+GUoJv5VCu93B0U
	 vrqsCajmZfwgjMNaUm+4YnAST1ce1egPg1iEZPxzSeoqfjluoWlaaPzSJnvFxcfM53VhV
	 V1EU8anIiuODqKrMhfBBhjTRPlZ7CGjALe0g+wQilLyaGP6f+zWwQfbCMsXgv3RWm7VcL
	 XiUN+JmElNNm8TqhCtYkA2JFJ4XIMaR9pvbXo0Xd6l1Vsiktz0hfqg6EYBXdh0xEUcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=o8vfyUyz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DP2wm9Ij;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF453606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 15:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF453606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=o8vfyUyz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DP2wm9Ij
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 233A11300383
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 10:35:37 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 04 Dec 2026 10:35:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796398536; x=1796402136; bh=1d
	UM6wPL35PlQBP+zP7RfQqgcvetqSMX2sgI9rsglsw=; b=o8vfyUyz+LgB46hRUH
	FfnXEtzophLi/ws0tbmQQ7cgrhqQhJwa4GqYA84wtwrbVIbTY+TPIybXbbm06IiP
	nFjH18DndfZ87HYiWLg3SJPcO5sANyd7dpj9e0wmiMolLw1y9n/MIc2KiC+zTRIL
	NrYJn8EcunE5zVWY2T6LT83MsF0sRFleH1vl705Qm5T9D/Ad7xicOUfJ+dOP7/fu
	tDANqrY2qRX8h6P+BBn6Yg2kAjIAuXT19eIalNcvJvEdwFXvhtPeIkbduAJsgT+/
	UyqA1iG46sy4GJx15Hg0p/5w4dob6c3alsPzHXtJFtNDwZp8Ld4VA1ANLV5s5bZL
	IYBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796398536; x=1796402136; bh=1dUM6wPL35PlQBP+zP7RfQqgcvet
	qSMX2sgI9rsglsw=; b=DP2wm9IjQw9K/SJXAefOvrZ7qzVVvxK6JzUuroKdSE6g
	Ac9JIO3/XMe6lMNdxIF2p6ajRgy4mLpFHx8lQOCCTzlgNYUWAxl4xpqfDxhUYYgy
	VXlSC3zkrasLo1+8bq+dGDdUNOKag8ox7WTpL6L9l1tiGBuc4JYJNzl7HbGYipFv
	9mTPlYkdpZFv5yZoLLZCLdo3Xt6lM5Xx1O7gge1fCr40hx9g5Ahvt2Fa/pWt71Op
	j/ja+3dc+mbh5UtlOoQSbvsOoSlGXHAim/3qSgAc2mZJFJfUoHJBrjxrmj5pf9wO
	sp/EcNa46WwBi/AfBdWUSWQaYMcZRW1h9cUEZyReLA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796398536; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:FPK220eGsBnHIWw8J2ISbL6IFVzef91L7AHCL2g6OffSuep
	jh4pYKOcC/+NsCt+wxgwSxw7T6c25ZxjHol4FG2UDYUTpvjIVxt9J9RqODwOg+dn
	KP2u/dhTy3HMZLpraltEcYp30XqFIcNVty4ZSqzimVun977rSZbY5vinXxJeyKz3
	+X9Bo0+TBNubqqviT2bCndeUl/MjBLS75ixTaaDjYwNzp9aKKSoi1B6X30CIhj8Z
	ekVw+NJhx1XM2GkFdkRRMYPfOETtmgQ266/JX8EJglRS4zXVkCfsOrB4WI8QOwXx
	F3cecAboD7d7jPf4jNJl4XqKbgJccvS6Udf/AHw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:htK2WQ2WQdYpk9MydmMSz6L32xFxudBAk1+BsyQPXJc=:+hZ9+Hxrgu6LMTXlwdL2ZccBeOmpURnGH5MyEqv4/bo=;
X-ME-Sender: <xms:yN0Sa1ISBTQh6HjdFWTMroZPbbC9PckF3iB5ErueyG557dqtzISzHA>
    <xme:yN0Sa79MxY_wBAcvulVPtyWHTNyK831a_0xNPToUffX3zd5LsVYhjE3c3hsf3zavz
    Rfp_8UvIehkZ2W5Lfzr47t3zCWhB6kUyUiX2WUexv6h7tzaW-_fJMMK>
X-ME-Proxy-Cause: dmFkZTEXWTk3vbfO2ZPJvU99Mi3EHh0qp/LrbZlRCtzVEB6IikEHluPmnnjLESor+Bqj2T
    o9tVIH1va+jMW5KAYiwxknu8F2ZFFzc0gpfs9azIje+hpUdF4vWJgtD/NMaEu8JTSlVMBn
    WNxopAfMXu4CAOcgOmc9WWpFaV/BwdzjzAKcKeZZ6H1mcm5ZX5jImoVlrma7Ort8DICWBW
    vn5MS+cVYbxyHWTgR6woYXP3ttBeJBrw0E++QxBRQ4PRNzpi75zNdZgSbmFBgQla5okEaA
    6hIX2Mw72lAJ3r5dDdxp6HptHz9g3t3Nh8PnKffeTlU6NiYQ3Q+O8Nd2FuMBuXiutZl9mN
    mudJ58u8932zg8NgWpXGrqBVYlmZYnBiS15RyQc5sZnMdrDLA1/v0OnnXPrlqoKgrW2XuR
    oYaXg1jE3e9Lg2h/JpQxq/d9bVPejrTteD/Ngg9uQ1WveMrrsfeKQB3xe0D3ZgFRS07Il6
    brMyNU9KWagSNpnsPg9X5lqOmn4ZKkxmPUxbH76vWKroNSTYPKGVCbiaV4DbpnI8IxFFbd
    4xWE7pTqftKgY2uUpshI1b+X2IXCODpZ77JafS2FYZ49V3deXKocFv/2OKGyV/9GpEKxZZ
    MypfPsQ8y6sCgKYrsVal7ewGKA8ME3B7b8tTkKuLQUF6pcB8maInuZgqpm/w
X-ME-Proxy: <xmx:yN0Sa2tWx704IrZteLcA0b8cb82fJt3N-fYyyShkNTmdURSHUD8A0w>
    <xmx:yN0Sa5DJa0XZhjE4z91f2iMz-gJMOkyPDoMk_akaJwBNisNj70Ne1w>
    <xmx:yN0Sa4Oga6XHanxAye21pyHct-imqLI4liNuKi8jJF6QDzx-KOkpyA>
    <xmx:yN0SayzegfsWgkIgHq2-AZvCtdvxvldoMLQ8DG9hFKLHw49aFP2PyA>
    <xmx:yN0Sa2g9p_qHdDlZSsoYbuA2IZfj3vvmAAHyjkQiUXAcKxUy7H_veJCc>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 00A9AB6006E; Fri,  4 Dec 2026 10:35:35 -0500 (EST)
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
X-ThreadId: AnOZWMQir22N
Date: Fri, 04 Dec 2026 10:35:15 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Tejun Heo" <tj@kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>, driver-core@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261203-b4-kernfs-chown-mode-v1-1-8dfef37010fb@bacik.io>
Subject: [PATCH] kernfs: use the refreshed mode to drop setid on chown
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A chown through an inode with an old copy of the mode can leave setuid
or setgid set on the node, drop a setgid bit that should stay, or fail
with EPERM for a caller that neither owns the node nor has CAP_FOWNER.
All three reproduce with sysfs mounted in two network namespaces, a
chmod through one mount and the chown through the other.

notify_change() sets ATTR_MODE only if the copy has a bit to drop, and
chown_common() goes by the copy for ATTR_KILL_SGID. "kernfs: refresh
the inode before changing attributes", which this builds on, computes
the mode again but keeps both decisions.

Fix by making both decisions again from the refreshed inode, which also
means EPERM for such a caller where only the node has a bit to drop, as
with a current copy.

Fixes: 3ff195b011d7 ("sysfs: Implement sysfs tagged directory support.")
Reported-by: Tejun Heo <tj@kernel.org>
Closes: https://lore.kernel.org/all/1347ee3f0a83e14e2ef5db37147e3966@kernel.org/
Signed-off-by: Josef Bacik <josef@bacik.io>
---
Applies on top of
https://lore.kernel.org/all/20261203-b4-kernfs-setattr-refresh-v1-1-b66a2529427e@bacik.io/

 fs/kernfs/inode.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/kernfs/inode.c b/fs/kernfs/inode.c
index 88d0c0c875184..ef0c0093e1c50 100644
--- a/fs/kernfs/inode.c
+++ b/fs/kernfs/inode.c
@@ -117,12 +117,25 @@ static int kernfs_setattr_refresh(struct kernfs_node *kn, struct inode *inode,
 
 	kernfs_refresh_inode(kn, inode);
 
+	/*
+	 * ATTR_KILL_SUID without ATTR_FORCE is a chown, which picked
+	 * ATTR_KILL_SGID by the cached inode too.
+	 */
+	if ((ia_valid & (ATTR_KILL_SUID | ATTR_FORCE)) == ATTR_KILL_SUID) {
+		ia_valid &= ~ATTR_KILL_SGID;
+		ia_valid |= setattr_should_drop_sgid(&nop_mnt_idmap, inode);
+	}
+
 	if (ia_valid & (ATTR_KILL_SUID | ATTR_KILL_SGID)) {
 		iattr->ia_mode = inode->i_mode;
 		if (ia_valid & ATTR_KILL_SUID)
 			iattr->ia_mode &= ~S_ISUID;
 		if (ia_valid & ATTR_KILL_SGID)
 			iattr->ia_mode &= ~S_ISGID;
+
+		iattr->ia_valid &= ~ATTR_MODE;
+		if (iattr->ia_mode != inode->i_mode)
+			iattr->ia_valid |= ATTR_MODE;
 	}
 
 	/* may_setattr() would take kernfs_iattr_rwsem again */
---
base-commit: b8e026b973764a52b92c0cdc1d3cf96f2abc1058
change-id: 20261203-b4-kernfs-chown-mode-8dfef37010fb
prerequisite-change-id: 20261203-b4-kernfs-setattr-refresh-b66a2529427e:v1
prerequisite-patch-id: bccd06fdcc285b16afbaea74d74e5a7e77c2518d
