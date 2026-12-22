Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972806;
	b=uFmSbjrrnrRqZ5Q0Quepi5xfhXg3bvj6kHPSr+2Xx7NQmz/tYnPe7isGvbSh3nn9K416
	 zblGw9TVf60A57EuiwOwgDVGJAsaotrvxeSwpQoUTHAF1BvuDnTXHibqLssMSj/YYPylk
	 pHFo/oShNZSTJHlvYj3+MSYUMiom1IW6m+auqj7SyAJ9dDFkswvxPanJI21Or6VcISWvd
	 OjXHHNz7NrPlmpRT8AqrQm8vIGVKtLbzvDLq+knj0FlZN4GidbEFVzQhMWvfaw4xn2FYV
	 IkBVZr8JEbZMDVjOAq99KH5e4xzqCIuv6yqRHc4Nbl4hJLUG9Q5SdRYAPDocmBiiGmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nhPuCd6HR75+Ak070M70ypO048de2tY4qTs5kB637DA=;
	b=AGwqTe+xF7TNQD5rcIZJjsT4EdvXgJdewAgCxuB+o2+XMMNUPlM8pEgEH+Pm/VAp97TG
	 IEGfbOrRe6Vk2Lautt5dxH+PaNukEPZp7JnnzGsyQKVFFgFkYBr3HNhsC5Y4E3ZfGG5ij
	 t7JJreGVXRSDDhe9o5nCXxeeqd6Pf7GtOZoVIoRdPnE2prv6HUeUYnrYA8kTYjfuThFID
	 UF4aTRlK1LE5vTFP4oNSIat7kTVzztoZdoVtKXhXo9OEGthAU8SlMjC3bNxttGo1/3vro
	 caTArHdKeF4qB6P/Z1QnWR1UQFBj9VxHvZrfdxWteLBBq/1TSGGiYXd7/XMlH9aT3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YFGg9Ec6;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66237606A33E
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66237606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YFGg9Ec6
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so1571017eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972806; x=1798577606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nhPuCd6HR75+Ak070M70ypO048de2tY4qTs5kB637DA=;
        b=YFGg9Ec6jiM8D6wZDNM219XwPHyMxkewLjhwsa6OgQS45NGG+TwWvwXGTefnH1RARH
         8v/R6cq8S/M2L9qzyLl7TlC7eeeMnGO00MHexyyIIWozn+AMgChA/6rEENrWE8G/RWjg
         b/tg9ieC5ydpXZFsmPv/8MRhhz99keIUp2xnVvzmCYqHTmEkjRqxp1FjVy1waNo1Ckau
         1UOTyHQiJqyfgEZu1RfHL/3Nuntwm2mZWucabUo4l1CiaAVv6R/jJHb+36lCWHzeeTy8
         PUtiNoYMGXc/UzNiEoE/sigdhtutFOQVb1tmB6NaYrvdcCV90zmQKpBpFC9NdR7AwUzA
         V07A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972806; x=1798577606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nhPuCd6HR75+Ak070M70ypO048de2tY4qTs5kB637DA=;
        b=V5h4zL1gZpTBMfgagRl156/aXw3TU+x/NlVGcpK6rmPMcQJdx/7UEntRpYFRVvgjSH
         F/TLFjiogzg4lRDJwIuXoQ0+/ob3FObRcQAU/KCiv7AmxgH20acJartWyovIoHcKFsyd
         ou4DOgIoHQQ4aZqtdwiwyRm1uPh81ZKIzKfrYRo7c9UmrAbVpCF43gxMcuprkarwVQXy
         i8OTbgyAKWNDA8dRFeOeRG4E8nhiUk6ia04EvhnYnFdIQ6T0FpZao1Kqx+Xqd+YP2Hql
         uUdRSmS/BZqXOYdC6DAGj6sJT0YTCTGWMCfJIyfBZWxgQwVg/KVeKU0OnnuDZ6vGvgvb
         GgaA==
X-Forwarded-Encrypted: i=1; AL+hErFY9GrDwlizb3hUyRqT//OoECOA4+rkcckao7XwFmFCIKtRC2Zz6SPuamZNVaO8uaczZCIQVLUX0SyFOTUU@vger.kernel.org
X-Gm-Message-State: AB4q+uEC5T5jor8XSp9lQs5vZwATZ7nTNM7PCfM6cOWoQtxAX4zpM6DM
	Of4nk7YG6n64gBS8k//xjDucLf9KsRrRzzovs+P6plqmuJAzapm8AHPnl6B4hY5zpPM=
X-Gm-Gg: AZFdTZcfAQqTcZnFR4IpVO/vN6ttqTUuzdgkKDn1fAUTVTi1p40iRnD89VwVsH4K2Kl
	Npwb9lcdbiSZmiIinrrbsgYpHWvAnjkYgfSpO9v/s8qiAGFvoDbuLWWS45fzYgX8AxAkhIcbAwg
	GcpUWIOPUBNHaOmbZZgv0Pkk61FmLeJQPVWVH4JAZFg0Wmkpi3kPup+dbCm3cr2jTjW795ojoh/
	4h+KXg0wzc79KIoO+TDgjDTOSRPWAMIeL8GMV/7h6P+SdYYVIb84iEiV/my7/xwHiKAuZN0yJ1J
	+O+Do1wiF5lkqHvcQzN9CwCDJZbc//sYVgHV8Z8zlg+IY3O75bQPk9P7FZrJi1kzAin6ixAWENJ
	NU/O1kw6M1bhDJ8lco5RF0oYtGQQjn6pam1OG3hrV0KWewTKE8Ddj++dMHH70zmInjD/XPrmmGM
	OdYuOVHBhT2pXY5LxHqFlIK9v/Dy7+QVtbFWtdnOlzVaIf4msM5a83jfmIZOYuYzIvMlMGfZI5+
	Xuit1U/mOW692CK3Q4DqLEyjsh7H6AUIJxbZcYpbE07WX0P4b6GiGFbcvNk271S0sYCn+hKpMCI
	6PFUcP+MXjHtT+2hkaybBKmQ7wSFheKvZdJFvX4kCCBJ/8gU6RKc15qh/HOrTQEIOwQoQR43TAh
	3jE/WBLpKBfOlKd1VpBa/yEgEjGxn8JYq7kKYKkzh+6G3Gild4tTzhz2w69p50eWWt94oUxZeWc
	X7noYQblychq3bB+enyiM=
X-Received: by 2002:a05:7300:4351:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38b1822e6d3mr4948452eec.11.1797972805394;
        Tue, 22 Dec 2026 12:53:25 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 12/13] exit: split release_task() into a locked and an unlocked part
Date: Tue, 22 Dec 2026 13:44:53 -0700
Message-ID: <20261222205311.269442-13-axboe@kernel.dk>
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

Move what release_task() does with tasklist_lock held into
release_task_locked(), and what it does after that into
release_task_unlocked(). The pid is now pinned with the lock held,
other than that there's no change.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 63 +++++++++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 22 deletions(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index c3138465ca6c..01410cd9fd69 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -129,6 +129,7 @@ late_initcall(kernel_exit_sysfs_init);
  */
 struct release_task_post {
 	struct pid *pids[PIDTYPE_MAX];
+	struct pid *thread_pid;
 };
 
 static void __unhash_process(struct release_task_post *post, struct task_struct *p,
@@ -240,38 +241,30 @@ void __weak release_thread(struct task_struct *dead_task)
 {
 }
 
-void release_task(struct task_struct *p)
+/*
+ * The part of release_task() that needs tasklist_lock. Returns the leader if
+ * that must be released as well.
+ */
+static struct task_struct *release_task_locked(struct release_task_post *post,
+					       struct task_struct *p)
 {
-	struct release_task_post post;
+	struct task_struct *leader = p->group_leader;
 	struct wait_locks wl = { };
-	struct task_struct *leader;
-	struct pid *thread_pid;
 	int zap_leader;
-repeat:
-	memset(&post, 0, sizeof(post));
-
-	/* don't need to get the RCU readlock here - the process is dead and
-	 * can't be modifying its own credentials. */
-	dec_rlimit_ucounts(task_ucounts(p), UCOUNT_RLIMIT_NPROC, 1);
-
-	pidfs_exit(p);
-	cgroup_task_release(p);
 
 	/*
 	 * Pin @thread_pid before __unhash_process() clears it. The last
 	 * PIDTYPE detach can otherwise free it before proc_flush_pid().
 	 */
-	thread_pid = get_pid(task_pid(p));
+	post->thread_pid = get_pid(task_pid(p));
 
-	write_lock_irq(&tasklist_lock);
-	leader = p->group_leader;
 	/* a waiter only sees an untraced sub-thread through a zombie leader */
 	if (thread_group_leader(p) || p->ptrace)
 		wait_lock_task(&wl, p);
 	if (leader != p && leader->exit_state == EXIT_ZOMBIE)
 		wait_lock_task(&wl, leader);
 	ptrace_release_task(p);
-	__exit_signal(&post, p);
+	__exit_signal(post, p);
 
 	/*
 	 * If we are the last non-leader member of the thread
@@ -295,13 +288,19 @@ void release_task(struct task_struct *p)
 	}
 
 	wait_unlock(&wl);
-	write_unlock_irq(&tasklist_lock);
-	proc_flush_pid(thread_pid);
-	put_pid(thread_pid);
+	return zap_leader ? leader : NULL;
+}
+
+/* The part of release_task() that's done after tasklist_lock is dropped */
+static void release_task_unlocked(struct release_task_post *post,
+				  struct task_struct *p)
+{
+	proc_flush_pid(post->thread_pid);
+	put_pid(post->thread_pid);
 	exit_cred_namespaces(p);
 	add_device_randomness(&p->se.sum_exec_runtime,
 			      sizeof(p->se.sum_exec_runtime));
-	free_pids(post.pids);
+	free_pids(post->pids);
 	release_thread(p);
 	/*
 	 * This task was already removed from the process/thread/pid lists and
@@ -315,9 +314,29 @@ void release_task(struct task_struct *p)
 		flush_sigqueue(&p->signal->shared_pending);
 
 	put_task_struct_rcu_user(p);
+}
+
+void release_task(struct task_struct *p)
+{
+	struct release_task_post post;
+	struct task_struct *leader;
+repeat:
+	memset(&post, 0, sizeof(post));
+
+	/* don't need to get the RCU readlock here - the process is dead and
+	 * can't be modifying its own credentials. */
+	dec_rlimit_ucounts(task_ucounts(p), UCOUNT_RLIMIT_NPROC, 1);
+
+	pidfs_exit(p);
+	cgroup_task_release(p);
+
+	write_lock_irq(&tasklist_lock);
+	leader = release_task_locked(&post, p);
+	write_unlock_irq(&tasklist_lock);
+	release_task_unlocked(&post, p);
 
 	p = leader;
-	if (unlikely(zap_leader))
+	if (unlikely(p))
 		goto repeat;
 }
 
-- 
2.55.0

