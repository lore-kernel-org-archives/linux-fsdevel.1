Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972795;
	b=FZQiiPBgQV1JHrKm/kG/mVwH7FJRH63v/tsH2HxNJk4bnweumZQA/vll3AD88HUH1UEi
	 ZLil2uWt24iAvelS272vaaFFKh5wI3cFi984Yg2CHsIa5T6w5JrVDjbJIlkSi57whbo2i
	 FTCukjHdIhXKrxxNyCPZRi5KfpcnrzfCdlZnoh64ESpg6aA5Ld7Am54OpV6COAJWdbgz6
	 VvNWPHTYKUQMnC/+9/xviT7KFnSsyonruvQ2BMzMKhOSWAkCIBQY9q10ai3EVjMrl9uZg
	 6nu3/yojMFpTdEfvEe3XyWPe03fY4JtOWwhlJa3wczPrmRJaVPTkGfZ6UfB778vouAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6tIWPpIeBjPJVWXu6MAppwDfodLbYBjvYUJHxdz6zYY=;
	b=CzwMbWo11OE6YixsQgOM5E3G4A5le3dpBZWz30qOCUuKuAUFfc719CoQTiAxHC/1v02y
	 Rcn4SaiKHldzL0NSOy12I0zk6G0SwngDO52ltYbD6vZLXnKwoqdFxGjooMVYb352JbS2r
	 BK3wj10S39L5J32VxXm47qRpMUh7wkCzb7D4oyyBQ+9ly7za7ZFTunbun9dA430EreWjE
	 at7mxjXC2p4K+r9kTL/nLxhWIepwEXk/0h8q9ErP25HjtcUW6FzBH2tBRMrVr84M6QqwX
	 FsKKjaYLY4Px5hgc/77sw45knMzZ0qF4eC7db+/nwTpgVbStQE0RVY1D/4uCw7Xy2pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b2FV4B1B;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AB5606A338
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AB5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b2FV4B1B
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2775697eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972794; x=1798577594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6tIWPpIeBjPJVWXu6MAppwDfodLbYBjvYUJHxdz6zYY=;
        b=b2FV4B1B35OTQ1hWBm/CxU3XIaeczHv3jMZhAfkzWJzR1E2plLJjfH6KrhkEuyCadK
         QXBcvXF0FQJVqu73WNd3xXmn6hKWN4nCKrV84fHWNmgu/UljN7oQQRJ5we+rG06cOqIr
         UnXHcRflFmX3fSk/5uDc3V89ADeSW/jxHj+F6CfgqTY80VmwDgFVDxTtpcifmh/K5XJK
         wF7T4ZKmlxfLI8Zz19+lfWN/1Jhg9HHZQ6OyI06AaIbhOy7TlM2N+cbmWGCaZYLCitW2
         ExVhGlRs5tzDPumHmg/RlNCu2AiQseUudcuNR1bdMPtcXmIvkdvkpJmc8xvKUl6YuEuh
         Hb7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972794; x=1798577594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6tIWPpIeBjPJVWXu6MAppwDfodLbYBjvYUJHxdz6zYY=;
        b=PKCejo6pAKAM4iTxB0wkI7OgM7QDZJyFqWPvlSRaCMpUIc9vplVzZaXZtvcsPKZffP
         GKfT7V0zj3Yo0bJJ6TWLeKjKL7NOmj2BLrDGukrO4oiiboYEZJ+XXiAF3TKbLLXZHd5o
         2unF1bo7r3wHd8OhHTJVjfx3DDCxbA4xyZknoI90DG3dW2jtBWDFt7+v9vIfVKy+N8GB
         Zfrrj8IRBt1myQYtuEg9T9gmwP0ym7g19kCystZk/54TpG+2q06YjnoDABTtWIxA2z+Q
         VzGIyodVa+tSSU13E5h/oAEgX6xV/YPRuQ+sBHY/ArcL3mA0bGyU9abaqgxycH5CQeGC
         pNgQ==
X-Forwarded-Encrypted: i=1; AL+hErESg2e7baGYlrI3+ITtGqAHm0WJsjmA1MIo0s1+uUfJXkX/RfDmECMlRAaHAeHbw+QjtbAJtzyQ7CYz/Gi5@vger.kernel.org
X-Gm-Message-State: AB4q+uEy/I/xF1aPIWfFyDWbfi/1ZJ4t7EwKbwFElqu9sVH0RZ2Ag2+e
	bIoFFAVunmbRvDpVNm/11n+HG86CB4HMLjGyI9QSJUFJF7kSn3tj0U6uAz+4okUeNJk=
X-Gm-Gg: AZFdTZcxlZjJe34p/9Plc75QvCxmMiErmv8ZS1b8ICdC1JyamL+kw6tBph0wRJ9tlxu
	0e8H+EwNXtvEVNeWujJIVKwx44TpqtpRykafg4x0Ed9MEd8tgwfupVcGwIWQYZsy+qreR1UsciP
	wYxyzllwXt+vbtiOdv1+fLM8eGlqCihpXM3d1jLr84za/JSVs1AzqixXA/nQOO3JYuEJcvWd1+/
	StsEjNzZD3/lH9ah7GrEZbieSXAkDTFaHF1vmRn7LIXnvgpIGy/6EXTP4wT6KxELDkHAzajurUa
	tldrAKUAYvjaKx3oWNLypE5Ga97JtWSxh4DfN5E5xwyKFMLOZtGJ1QsuBSKdr7yQN7VFUWc1Zu9
	46xOIVfZtcUJZ0QZ5HndEwFienEHBbJlAAWDiBhwFBxkUu+CcC9MXDPLWaVMKlblDbB9iU+gmZ6
	AHT2Nn1s0g+DGU0d1sU/BEW4mQYJxVlDPQksin3TmB8uhEcGTkjlyEu0N+evVpDJEzd80Z4YRop
	uzBTerz4JQx6h1//okqAslmPu26qebkha5qgMRaJ9zSpP8x1//RuUOtnx1L4LokQ8TzXhfCh8Hh
	bvp4elEqMSTkZHpeHK4jint0eJmXhBnEWCqCxpKdCM+F/3vYcnpowloUovRZfGHGy/yxux8nk16
	eteNE5UJ1/4RuOMYuSUMmPxE3rmts3mRRON01mjhpgVdN4rz4HGJVtQzZFT/WG0ujythRoaG2b8
	8fBHSKhD/OFYreg1UXLYI=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr4357741eec.26.1797972793860;
        Tue, 22 Dec 2026 12:53:13 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 01/13] signal: add signal->wait_lock
Date: Tue, 22 Dec 2026 13:44:42 -0700
Message-ID: <20261222205311.269442-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

A wait takes tasklist_lock for reading to keep its children and tracees
from changing while it looks at them. That's a global lock for something
that's local to the process that waits.

Add a lock per process for that, signal->wait_lock, and helpers for
taking it for the processes that can wait for a task: that of the parent
and that of the tracer. It nests inside of tasklist_lock, and outside of
siglock.

Nothing takes it yet.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 include/linux/sched/signal.h | 44 ++++++++++++++++++++++++++++++++++++
 init/init_task.c             |  1 +
 kernel/fork.c                |  1 +
 3 files changed, 46 insertions(+)

diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 2868b970607f..fb1136c72ad6 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -100,6 +100,8 @@ struct signal_struct {
 	struct list_head	thread_head;
 
 	wait_queue_head_t	wait_chldexit;	/* for wait4() */
+	/* held to change the children and tracees of this process */
+	spinlock_t		wait_lock;
 
 	/* current thread group signal load-balancing target: */
 	struct task_struct	*curr_target;
@@ -751,6 +753,48 @@ static inline int get_nr_threads(struct task_struct *task)
 	return task->signal->nr_threads;
 }
 
+/*
+ * Whatever changes what a waiter looks at in a child or a tracee is done with
+ * signal->wait_lock held, for the process of the parent and of the tracer.
+ * It nests inside of tasklist_lock, and outside of siglock.
+ */
+struct wait_locks {
+	struct signal_struct	*sig[4];
+	unsigned int		nr;
+};
+
+static inline void wait_lock_sig(struct wait_locks *wl,
+				 struct signal_struct *sig)
+{
+	unsigned int i;
+
+	for (i = 0; i < wl->nr; i++)
+		if (wl->sig[i] == sig)
+			return;
+	if (WARN_ON_ONCE(wl->nr == ARRAY_SIZE(wl->sig)))
+		return;
+	spin_lock_nested(&sig->wait_lock, wl->nr);
+	wl->sig[wl->nr++] = sig;
+}
+
+static inline void wait_lock_task(struct wait_locks *wl, struct task_struct *p)
+{
+	wait_lock_sig(wl, p->real_parent->signal);
+	wait_lock_sig(wl, p->parent->signal);
+}
+
+/* drop all but the first @nr */
+static inline void wait_unlock_to(struct wait_locks *wl, unsigned int nr)
+{
+	while (wl->nr > nr)
+		spin_unlock(&wl->sig[--wl->nr]->wait_lock);
+}
+
+static inline void wait_unlock(struct wait_locks *wl)
+{
+	wait_unlock_to(wl, 0);
+}
+
 static inline bool thread_group_leader(struct task_struct *p)
 {
 	return p->exit_signal >= 0;
diff --git a/init/init_task.c b/init/init_task.c
index ce7c2b07d855..7629f3261386 100644
--- a/init/init_task.c
+++ b/init/init_task.c
@@ -23,6 +23,7 @@ static struct signal_struct init_signals = {
 	.nr_threads	= 1,
 	.thread_head	= LIST_HEAD_INIT(init_task.thread_node),
 	.wait_chldexit	= __WAIT_QUEUE_HEAD_INITIALIZER(init_signals.wait_chldexit),
+	.wait_lock	= __SPIN_LOCK_UNLOCKED(init_signals.wait_lock),
 	.shared_pending	= {
 		.list = LIST_HEAD_INIT(init_signals.shared_pending.list),
 		.signal =  {{0}}
diff --git a/kernel/fork.c b/kernel/fork.c
index 082f2cc19515..6037e972d6a1 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1784,6 +1784,7 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
 	tsk->thread_node = (struct list_head)LIST_HEAD_INIT(sig->thread_head);
 
 	init_waitqueue_head(&sig->wait_chldexit);
+	spin_lock_init(&sig->wait_lock);
 	sig->curr_target = tsk;
 	init_sigpending(&sig->shared_pending);
 	INIT_HLIST_HEAD(&sig->multiprocess);
-- 
2.55.0

