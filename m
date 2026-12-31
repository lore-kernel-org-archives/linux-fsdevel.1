Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728460;
	b=luPeM7h7h53dilPn2URweJWdITSLakDHuIPHpLIzNBybzusAbg2Z7rG7Z3m1fV/l6Vp+
	 KYIxPd/yCUqN3UdnZqxIrpZT8ulPRp31ct9u1WA3DVsK5w2CGxp1wjhyKYYEiLRMCuPJz
	 hbv52nmi2nIaxe7miPthS7C36DL3XEVmB0HQj9HvWBwk5GHxkJCP+9JK+BTgQgjib/cfF
	 iOXSyItBQ7iuaEN4lJfUZ8iR5oZvTBSUSWqlTHBM/iIiQn+h5EK7Gl2y+5K3uI7YaEkNl
	 b3C8t4A4qk3iL+JQrqHQPZmJmJs68faegUkDKbvTntmzg3nka2mNvEjQf69VgqJsEOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728460;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lCx36WF4KHUWjECWE/9/zogfRTeFkVwKfBS/2gpGNbo=;
	b=mjlRYv8TDaTvL5sq8liIatLIPuXFzFKiR0GFiHDgVR1sN6+pe/o1hqa+qo1/XfMV1ZSF
	 yNv2SHBFee4ofwii8BWdcuxyo8LFho9tanZ/gkS1VzGtpNIKuxo8UZQlg/SwgXQW4N4fZ
	 TwFWxstwj+U9IcoSl609sW77j2em/+i77lEZ3yL0GrmbhFctNMjBzv0BxUGvzjS7elrI5
	 AHY7ecX64Tr+12ozgsB1l+t4T3iPTRa4550MrclfmSnCirnFzVpp4Q4ko7JxPn5/Nx1qZ
	 zbJElwrwU28oMdZR5hjBe+FcKmM+5XPFDlKPGlpIP3i4rp8lPafc01NFbZqLlnS64HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmKHYRSW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB822606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 14:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmKHYRSW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728460;
	b=UXLZCQ3al6kCfKWRZdR6L3YsxvV53mxEHTNcUNSQtlDduzyO/DoeY/IFegaq2hjboNQU
	 N7jgTC6m+WX9wPvfwg356awjJ99JybwAXFgOzOB9rB8QMGnXdwd4rX6IsvzFjzygBu20E
	 kmZMJBbn//r7+eB+zaiXYi5L4oOEUPpsY+Yz5a38fhK1aE5rAwiXxoa7Ra4ihmUmlJCEj
	 zK1hoZwEwR7Ne2yr923K41BkE94oLwJ5a24/wNhNeZCclf8fPdRxI+iNoOIvMNUb4REsW
	 LIXXf8FSthmqP/xRJzxh4pkzAJephi999/sPUH0jaKuzJQym3YEcKsdtyEMbZjT7zmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728460;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lCx36WF4KHUWjECWE/9/zogfRTeFkVwKfBS/2gpGNbo=;
	b=uVLbB/ec/tGbR9ICYopgnI8DWcL0Axtoo+jk7WfdyT1Iay1aShNS0TTxRF2WQSbV+Pd5
	 ypi8W8MEtAH7CPP9nF5MNipWwxBHrAGWzo0F2yCzINDsvsmPp9rPZAt1l4Xs5hFuEIElR
	 cdR6ilWen44Rl3KbuVUDdgXJcHDj98qVkUhSY4i5rN9uEhEp1wsFgDHcMHMbIBcOKiSbM
	 pHZyWmKpneSr0OAO6v2o1JqA70KRPBYId/4gB6vipYGPDX4o8WWVeIm2tu+fiJxCUhmlQ
	 bvReIhs+IMpHMX/iaqBROgypcDvJ7pBSDMuAZI0z7Ik0ismK5TXPBK8r2Bw06d5UnJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E92B31F000DA;
	Thu, 31 Dec 2026 14:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728460;
	bh=lCx36WF4KHUWjECWE/9/zogfRTeFkVwKfBS/2gpGNbo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lmKHYRSWPtacRgrFC/AEqchNN+qWQRbI8OrT/jQ6zVq//6+xnBK5X+uIDnrzqaCYQ
	 3jFmIP2ngdGOWnawg6LgPl8U4TEaMxx2zzp5JUi6tSqd6uHnT1d7QV3NX08Sm6HIYO
	 dM0yAp+ObpmKsvvCaB5NndLUIgoN16XT8znLU3qAICH77Eg/twpFxUpegfrR5FzIUY
	 4jMzRHTlEr++u6c4JkXXVyRz7q5Hbq1SVo2x94augsULAGwf6SZefbLSv0dDJV1R5x
	 T9CvcZ5a7bAnlvssASQnP7TyjU51KQqnBEjELlIs3MpSf4DYpn5ySLMWInz13AcsmH
	 it8EvxSTgFenQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 74EB658ECB;
	Thu, 31 Dec 2026 14:47:39 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 15:47:34 +0100
Subject: [PATCH] eventpoll: reuse the insertion point found by ep_find()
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
Message-Id: <20261231-perf-epoll-reuse-insertion-point-v1-1-33d3b37013a2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAVrNmsC/yWN0Q6CMAxFf4X02UY2hKC/QnzYZic1ZCzbMCaEf
 7fTx3N7e+4OmRJThluzQ6I3Z16DgDo14GYTnoT8EAbd6kHpTmGk5JHiuiyYaMtyD6Io8oZx5VC
 wHwfr20t/HZUB0cREnj+/ien+57zZF7lSvbVhjWhsMsHNNaoLqjvXFI7jC3EzfzWiAAAA
X-Change-ID: 20261231-perf-epoll-reuse-insertion-point-586bf045981a
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728458; l=4578;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=rPD6D31T9iTKQb1xeA1URUpsM367gTAeu17rDMwDXng=;
 b=b2fjD0KJj34qKTJEsI5WxxXmQhPtgzJuQwnubiujghNlfSMTNW5+zprJuiKgNqO92csAgKCfr
 IBFlBZ/BSsRDh3VJOew4tsotUEszGM87Ins0vR3hiedcRPBl51elkSR
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

EPOLL_CTL_ADD walks the watch tree twice for a new watch. Since
ep->mtx protects the tree throughout, reuse the insertion point
from the duplicate check. This keeps duplicate detection ahead
of watch accounting and allocation.

I removed and re-added random batches of 256 eventfds. Across ten
pairs of single-vCPU x86-64 KVM boots, median paired time per add
fell by 18% at 4,096 watches and 16% at 65,536. Small sets and
eventfd creation through close showed no consistent gain.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
OpenAI Codex assisted with coding and testing.
---
 fs/eventpoll.c | 77 ++++++++++++++++++++++++++--------------------------------
 1 file changed, 34 insertions(+), 43 deletions(-)

diff --git a/fs/eventpoll.c b/fs/eventpoll.c
index cdc9defb482e6f..e5e906f1bd755b 100644
--- a/fs/eventpoll.c
+++ b/fs/eventpoll.c
@@ -418,12 +418,18 @@ static u64 loop_check_gen = 0;
 #define PATH_ARR_SIZE 5
 
 /*
- * Per-do_epoll_ctl() scratch for the loop / path checks. Allocated on
- * the caller's stack; populated by ep_ctl_lock() and the downward
- * walk; consumed by reverse_path_check(); released by ep_ctl_unlock().
- * Only valid while the caller holds epnested_mutex.
+ * Per-call state for do_epoll_ctl_file(). Only the loop and path
+ * checks require epnested_mutex.
  */
 struct ep_ctl_ctx {
+	/*
+	 * ep_find() saves the insertion point on a miss. Keep ep->mtx
+	 * held and the tree unchanged until insertion.
+	 */
+	struct rb_node **link;
+	struct rb_node *parent;
+	bool leftmost;
+
 	/*
 	 * Outer eventpoll for one ep_loop_check(); if the downward walk
 	 * reaches it the insert would form a cycle.
@@ -1461,26 +1467,33 @@ static int ep_alloc(struct eventpoll **pep)
  * are protected by the "mtx" mutex, and ep_find() must be called with
  * "mtx" held.
  */
-static struct epitem *ep_find(struct eventpoll *ep, struct epoll_key *tf)
+static struct epitem *ep_find(struct eventpoll *ep, struct epoll_key *tf,
+			      struct ep_ctl_ctx *ctx)
 {
-	int kcmp;
-	struct rb_node *rbp;
-	struct epitem *epi, *epir = NULL;
+	struct rb_node **link = &ep->rbr.rb_root.rb_node, *parent = NULL;
+	bool leftmost = true;
 
-	for (rbp = ep->rbr.rb_root.rb_node; rbp; ) {
-		epi = rb_entry(rbp, struct epitem, rbn);
+	while (*link) {
+		struct epitem *epi;
+		int kcmp;
+
+		parent = *link;
+		epi = rb_entry(parent, struct epitem, rbn);
 		kcmp = ep_cmp_ffd(tf, &epi->ffd);
-		if (kcmp > 0)
-			rbp = rbp->rb_right;
-		else if (kcmp < 0)
-			rbp = rbp->rb_left;
-		else {
-			epir = epi;
-			break;
+		if (kcmp > 0) {
+			link = &parent->rb_right;
+			leftmost = false;
+		} else if (kcmp < 0) {
+			link = &parent->rb_left;
+		} else {
+			return epi;
 		}
 	}
 
-	return epir;
+	ctx->parent = parent;
+	ctx->link = link;
+	ctx->leftmost = leftmost;
+	return NULL;
 }
 
 /*
@@ -1648,29 +1661,6 @@ static void ep_ptable_queue_proc(struct file *file, wait_queue_head_t *whead,
 	epi->pwqlist = pwq;
 }
 
-static void ep_rbtree_insert(struct eventpoll *ep, struct epitem *epi)
-{
-	int kcmp;
-	struct rb_node **p = &ep->rbr.rb_root.rb_node, *parent = NULL;
-	struct epitem *epic;
-	bool leftmost = true;
-
-	while (*p) {
-		parent = *p;
-		epic = rb_entry(parent, struct epitem, rbn);
-		kcmp = ep_cmp_ffd(&epi->ffd, &epic->ffd);
-		if (kcmp > 0) {
-			p = &parent->rb_right;
-			leftmost = false;
-		} else
-			p = &parent->rb_left;
-	}
-	rb_link_node(&epi->rbn, parent, p);
-	rb_insert_color_cached(&epi->rbn, &ep->rbr, leftmost);
-}
-
-
-
 /*
  * Upper bound on wakeup paths emanating from any one watched file,
  * indexed by path depth (1..PATH_ARR_SIZE). For example, we allow
@@ -1896,7 +1886,8 @@ static int ep_register_epitem(struct ep_ctl_ctx *ctx, struct eventpoll *ep,
 	if (full_check && !tep)
 		list_file(tfile, ctx);
 
-	ep_rbtree_insert(ep, epi);
+	rb_link_node(&epi->rbn, ctx->parent, ctx->link);
+	rb_insert_color_cached(&epi->rbn, &ep->rbr, ctx->leftmost);
 
 	if (tep)
 		mutex_unlock(&tep->mtx);
@@ -2719,7 +2710,7 @@ int do_epoll_ctl_file(struct file *f, int op, struct epoll_key *tf,
 	 * Look the target up in ep's RB tree. We hold ep->mtx, so the
 	 * item stays valid until we release.
 	 */
-	epi = ep_find(ep, tf);
+	epi = ep_find(ep, tf, &ctx);
 
 	error = -EINVAL;
 	switch (op) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-perf-epoll-reuse-insertion-point-586bf045981a

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


