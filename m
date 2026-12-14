Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252071;
	b=44U9j2C8F+E+BOJfI3sWJnkZ34LkzDXeIGA56lrYof0m6VgfGUpi2JA/oJKBHIdXRp7I
	 VwDFszQ8nk4BkT/u+0uNPeuV2MwUr4l/v3avbh7hL1TED4GIJfpEXcn4K2WVAiZnimGWw
	 h7s0PvsuhX+V4DINwzfUsKrSgNjqviBeXIiiEkWqEWNlDb3YjBpbHT/dFj/XJqHQcWoc8
	 IvczRKCzV0F9jpFyDVbK7JWOrNGRfxZofNL91mkYvucOZ/Bg6gCcb8LoDwn2h3KFJx/Dc
	 8MBybX3j+KMCpYbXr0XkPRABjguNGHFuBCaUXUJ8dlXOmN6NdIW+5U95bSJHrmaNS9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252071;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=hTm8eLP2hZygeID2ux//VR62gKvg+Ir4FB4Q+ISIgEo=;
	b=eqKQEj7ouNTOlJK0D0UAmTuQhRS2ow4J99bdlZ0Bj8s3G1AeuRKAFjRVnSjxTEX0n7ca
	 HVlxKFTRNkHTL3IAfNXqM+do5c89RnFD9tDXKKw1TDq8ap6smCDkonPOtb820wjDf7i49
	 Z9wLgewUGidhDGUwt86rEe+dXWeRX9WFMYQAeStTd552aPnSyds5gBNL9uN5GOfljj9FA
	 z3e/62ddc7yz5Lf4avTtLktTUq6AzOs5jOQG9YGoXVdcPyEodmKPK1uui5lOkHH0kDFGH
	 cytzvwRV7stcOorAdXZtgo63J91Am1GrP8+7yRblPacqxBELZReB3G7iUUhpmmwqMww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RLrMDkF3;
	arc=none smtp.remote-ip=95.215.58.44
Received: from mta1.migadu.com (out-44.mta1.migadu.com [95.215.58.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE1D606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 12:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RLrMDkF3
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EbHgEp5zhARlhMehECtCpnDLcxBBS+5qPhsudePE+HE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797252068; v=1; x=1797856868;
 b=RLrMDkF3sbfNeEDFOagFDxbq27wAFt11W+QbCEIw4k1B+ekK4tHzX4Pc4nHytT56UEbXkC68
 zdyC4AIHuHU1W4ou7f01+Y4Obmv6kHi31kDChmnEqfg7rpCeeEfvimDap/qnn5N0qGp3lixCjiz
 iAwn6qmucEhc699/xe7yL+Vo=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 132a9f0f2133074b;
	Mon, 14 Dec 2026 12:41:03 +0000
X-Mizu-Trace-ID: 132a9f0f2133074b
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 07:40:43 -0500
Subject: [PATCH 1/2] rcu/sync: Add rcu_sync_enter_nowait()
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
Message-Id: <20261214-feat-freeze-gp-v1-1-8d918c36ad7f@linux.dev>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
In-Reply-To: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
To: "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: rcu@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

rcu_sync_enter() forces readers onto their slow path and waits for a
grace period with synchronize_rcu(), so that every reader has observed
the change by the time it returns. freeze_super() enters the rcu_sync of
each of the three sb_writers levels this way, one after another.

These grace periods are independent, but there is no way to start one
without waiting for it, so a caller that needs several rcu_sync
structures entered waits for their grace periods back to back.

Add rcu_sync_enter_nowait(), which makes the same state transition as
rcu_sync_enter() but queues the grace period with call_rcu_hurry() and
returns. A later rcu_sync_enter() on the same structure waits for that
grace period, or returns at once if it has already elapsed. The caller
drops the extra reference with rcu_sync_exit().

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 include/linux/rcu_sync.h |  1 +
 kernel/rcu/sync.c        | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/include/linux/rcu_sync.h b/include/linux/rcu_sync.h
index 3860dbb9107a2..110442a03b561 100644
--- a/include/linux/rcu_sync.h
+++ b/include/linux/rcu_sync.h
@@ -38,6 +38,7 @@ static inline bool rcu_sync_is_idle(struct rcu_sync *rsp)
 
 extern void rcu_sync_init(struct rcu_sync *);
 extern void rcu_sync_enter(struct rcu_sync *);
+void rcu_sync_enter_nowait(struct rcu_sync *rsp);
 extern void rcu_sync_exit(struct rcu_sync *);
 extern void rcu_sync_dtor(struct rcu_sync *);
 
diff --git a/kernel/rcu/sync.c b/kernel/rcu/sync.c
index da60a9947c005..7bae8e40af3cf 100644
--- a/kernel/rcu/sync.c
+++ b/kernel/rcu/sync.c
@@ -87,6 +87,26 @@ static void rcu_sync_func(struct rcu_head *rhp)
 	spin_unlock_irqrestore(&rsp->rss_lock, flags);
 }
 
+/**
+ * rcu_sync_enter_nowait() - Start forcing readers onto slowpath
+ * @rsp: Pointer to rcu_sync structure to use for synchronization
+ *
+ * Like rcu_sync_enter(), but start the grace period in the background
+ * instead of waiting for it, so that a later rcu_sync_enter() finds it
+ * already elapsed or in flight. Pair with rcu_sync_exit().
+ */
+void rcu_sync_enter_nowait(struct rcu_sync *rsp)
+{
+	spin_lock_irq(&rsp->rss_lock);
+	if (rsp->gp_state == GP_IDLE) {
+		WRITE_ONCE(rsp->gp_state, GP_ENTER);
+		WARN_ON_ONCE(rsp->gp_count);
+		rcu_sync_call(rsp);
+	}
+	rsp->gp_count++;
+	spin_unlock_irq(&rsp->rss_lock);
+}
+
 /**
  * rcu_sync_enter() - Force readers onto slowpath
  * @rsp: Pointer to rcu_sync structure to use for synchronization

-- 
2.43.0

