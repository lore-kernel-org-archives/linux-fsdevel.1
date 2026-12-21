Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892197;
	b=VN6MCmkeAD2s3B2ipVnXU2c3FIEV+6l4nb2w+rm6+bhNDR2BXDWprtvPvsoBvC/hIfoq
	 ps+HA9fvI7h4LzGfGtKnHYWfseMVqeHDZMt7MjcWb4d+F59jTTGjV+TE/BbD8RjlmcEUQ
	 sNX5n6ZjSEw34RDxDzEw4C3j80lNmp5/hvXTikS4nXdS2MKcVFvkfY5ro8linozUhwaGr
	 Bi1/NrMIoxzsb8pGOyBYcEo0owJpMfbGfzcSQd2Bamn815X8q/WKTAVpET4skawVkV12P
	 SAwXN3zmiImPB0yMs/NG4h1a95QMQ7an/tUDurd8rFVs13/jCjiRN0Eg6AnK6Gl+rBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892197;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pmk4XnBmUq7JqjjVdSsELD47vxQsFjTSZ03AdF+lVMs=;
	b=RfzDJbMr2Vu3UCGchdbL0JmuZqRJkDIJ9/Hg/+TfUTeh3Z6veUmysheVp151kKYw3XNj
	 9aVEcnWlsalc6bFUEUJwLtTXSiLiV7UOV0HiWw5yYlVYCkadz+g+7b5bOSLkacfw3l19+
	 /kxJ7w1CQ2HNUFVQfLuuclGZv2Ss/tqFGx51QG/VtwS5wJDK/LIFGkU+vJzbtRkIZViRk
	 AxBHzRAcabJzJsDrTL15up9I2JANTGLQHmiFbl+inih8BUuO/5Q09tKlvwnQV9qqKn2uz
	 sCJ2CyQRGj1GoeNtjtrEORK0FStOWgKDahb0wI8YYGwtRnqH53ZZU4mr2ESOF2nVHwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqT1mL0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A76606A337
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqT1mL0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5D31F00AF1;
	Mon, 21 Dec 2026 22:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892197;
	bh=pmk4XnBmUq7JqjjVdSsELD47vxQsFjTSZ03AdF+lVMs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bqT1mL0E39AuYMaYPNv3W6zh+H05wMXW5+U1KOP7tHKnUCKYE80A1mKBIavroJUtl
	 saaqdet/Li+An8XxiWz3KYAjWtNfM49uW7oKI8flzW/S0A/nCBRh+IwSQ/paoqgC1Z
	 5nfD7G53D+7QQoWXKkN2ghwm/0Osr7WEtiFyjMmAQ8kdpOlZefNy8TNX/ImJtSk//7
	 WpKDB1Jy5PNsSPf/KJfrZzgZ1wJp4rEhz+9f1dqkEVYl0ZNStJ/KpfSNF6DOMXDeJP
	 pN77v1l/H0QSLPZPCD8v6xUdCjVbCT/vhk32frFtzktc1xl6ESlrVz2ga2VawWx6nt
	 oCPFVgLIzV3mg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:39 +0100
Subject: [PATCH RFC 20/30] dcache: split dentry_unlink_inode()
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-work-dentry-atomic-v1-20-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3098; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Rqaivd5xzfhm2HG6rlk0HD51H7RO69My7f7UYZcs1bM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagKvvROkmdEm09P0V1iJwYEBmtectuyEe05D
 jg3/0HDxAaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoCgAKCRCOsFbVPuyx
 Le4READnx2kXODOtkkx8JeDJ1g2TwlDifJ1J6vhkrHbLkWH8GnL7u5wYDkO/hXuE3J0VSYzAzIb
 TPVY8BTPTJGBKojl9mXZu8Wnrv5bvmCAOmgQiY2ORuFyE3AyLHDdfTdT4TOb8Vf4/tFlhf1Z6nt
 +nh2r5jaSW/Nc6RXmcHwC3X/yqKsfA5zW/XjE+lRyzpt7H1VjzP0MEXp55WWL1MqrLCNee3nSAP
 WORoZzwAsqZG9vtpiI62ULFpq8vpbchpSNLx8HLR7uerRr23Mk1qeq9DhiFd6xw4/1V1/iu5D6g
 zOSjIIhSNLG0eQbByMWDdeiS4jlPp6su2XK6kLzR+AXnows14nMYfqzHppjvoxshyK+xVQAeATm
 oMoMrCJxPt0RQN52X1Vwyi/khRLfGmPgZktdxLf0lRXdVVtjsYW7bZoGdZ6kt+H0cUfGh53yF+1
 s0wD1UuHlqzAwP67TL49jDpUrBXIDfZDPZly1N+daJ4oL9mwZ+WS7Ub6/pbaT71hvYlPBuBYGGd
 mT4Nnto7nKzRk8Z02BqOVjvqyBApTZzgo/FIs1hKqfLKxnOvUrZbDApzE/W9gybKxeO44NxZSQ8
 GETyoxsCG/ebevrTeZiXtXQeBR44he2ZxONkDD/XKCKxYm+aDd+/HpSPDV1vDJuhfOfplogJHSz
 D6L2JE2BWIDADfw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

dentry_unlink_inode() turns the dentry negative with ->d_lock and
->i_lock held, drops both locks and then releases the inode.

Split the part that runs with both locks held into
__dentry_unlink_inode() and the part that runs after they have been
dropped into dentry_iput(). The next patch adds d_unlock_frozen() and
d_delete() has to call it between the two.

Mark __dentry_unlink_inode() inline. With a second caller gcc doesn't
inline it anymore and that is a function call more for every positive
dentry that is killed.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/dcache.c | 44 +++++++++++++++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index bcd52a965525..2898994b778f 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -489,16 +489,13 @@ static bool inode_notify_dead(struct inode *inode)
 }
 
 /*
- * Release the dentry's inode, using the filesystem
- * d_iput() operation if defined.
+ * Turn the dentry negative. The caller must hold ->d_lock and ->i_lock and
+ * has to call dentry_iput() after it has dropped them. Returns true if
+ * dentry_iput() has to call fsnotify_inoderemove().
  */
-static void dentry_unlink_inode(struct dentry * dentry)
-	__releases(dentry->d_lock)
-	__releases(dentry->d_inode->i_lock)
+static inline bool __dentry_unlink_inode(struct dentry *dentry,
+					 struct inode *inode)
 {
-	struct inode *inode = dentry->d_inode;
-	bool notify_dead;
-
 	raw_write_seqcount_begin(&dentry->d_seq);
 	__d_clear_type_and_inode(dentry);
 	__hlist_del(&dentry->d_alias);
@@ -508,9 +505,17 @@ static void dentry_unlink_inode(struct dentry * dentry)
 	 */
 	dentry->waiters = NULL;
 	raw_write_seqcount_end(&dentry->d_seq);
-	notify_dead = inode_notify_dead(inode);
-	spin_unlock(&dentry->d_lock);
-	spin_unlock(&inode->i_lock);
+	return inode_notify_dead(inode);
+}
+
+/*
+ * Release the inode of a dentry that __dentry_unlink_inode() has turned
+ * negative, using the filesystem d_iput() operation if defined.
+ * @notify_dead is what __dentry_unlink_inode() returned.
+ */
+static void dentry_iput(struct dentry *dentry, struct inode *inode,
+			bool notify_dead)
+{
 	if (notify_dead)
 		fsnotify_inoderemove(inode);
 	if (dentry->d_op && dentry->d_op->d_iput)
@@ -519,6 +524,23 @@ static void dentry_unlink_inode(struct dentry * dentry)
 		iput(inode);
 }
 
+/*
+ * Release the dentry's inode, using the filesystem
+ * d_iput() operation if defined.
+ */
+static void dentry_unlink_inode(struct dentry *dentry)
+	__releases(dentry->d_lock)
+	__releases(dentry->d_inode->i_lock)
+{
+	struct inode *inode = dentry->d_inode;
+	bool notify_dead;
+
+	notify_dead = __dentry_unlink_inode(dentry, inode);
+	spin_unlock(&dentry->d_lock);
+	spin_unlock(&inode->i_lock);
+	dentry_iput(dentry, inode, notify_dead);
+}
+
 /*
  * The DCACHE_LRU_LIST bit is set whenever the 'd_lru' entry
  * is in use - which includes both the "real" per-superblock

-- 
2.53.0

