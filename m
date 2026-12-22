Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972805;
	b=NHf/bC5PXm5NfI9fFlIXSSXBd6ZTN4yAIK1gzNbxf7Ie9zbfK3/+qOCnMVyv5PLrcQdQ
	 UyQeqnlsixRN8xb3pHcrp2RuPLODDI1TBWHv/IPIxtxZt9iB2BsZ0k/B6pszmOIDug69P
	 uIUDswU3hUcZwd/S5FGEMIvpjN2Tg7rwWY0sKm13JXFMd6R71ZuAA6z2WghJvE4wJLF+w
	 RquLsB5LAE/KuS8+9M2rfZhV1IyIUYHQ98GNxogxxD6CfL1yF7wWAhLeSnFqQR58cZRsc
	 qDifyrDyOCmR2QvpNexC6d+P8YN6a8NtZpnNFBcw0tHS64R9GhdeGVqj5FTGYzPNsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t9EBjlCg7hTOTrjdjq6Wiwf8+qsY+A1eFgwg7L/EG6Q=;
	b=QRfqHwTnI65azw0kS8aEc56ezj0X0XXsI4voTdzGRxN/3644z80UjtAd5Fu++RzLU6+S
	 A0X4NZ5tQcb7gMilJxg1nvQ0TyPOOsJUsCP/dfkVKU+OLY3HbFkjDbMHogIUIrBXyIFFz
	 P6vUmHGQ47ZfcPermqth+6CmUnVgdjFQYbNtZRDzJVjHmRf/OF0r8YBpOgIS7/m/qJwpt
	 P9yQu5OCfIUqr7kltPZNpcC2iRHzkqNzCzByjpiJ9NHmL7XuHUv24tyCt3cIOtnDJ858I
	 My7tTZ+p5eEB8oZ1c/iPjFnXKRPe6aCkSGFmw/m9MfQMX7RJN3m49Bq+dvUfXp1PRuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BHqQasJf;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EE960A380A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EE960A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BHqQasJf
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab58f2d41so2761898eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972804; x=1798577604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t9EBjlCg7hTOTrjdjq6Wiwf8+qsY+A1eFgwg7L/EG6Q=;
        b=BHqQasJfzhzzV6ekHXQS4SvN5Azge4QJh2HTZIfiGelTjFTHXcGhj+01poWoaiLR4a
         jyk+iF1QML0oldS2J5tsYzOzjpg9BBAKdXK4K3cePhwtS+O4uVBLMetAU2Op62sf8mMi
         L5MRaLXTs6FZ0PxgwUurlkfhNODj55c2ZOq0aqaRQSQo2vML7Qgd1M34Xv7Y0BVv9PFn
         rxYCMYey0TWhIRQSBJCWKtViRfrrAnKk7ELa7y/X/RwZqfwmQCXc70QUQVxNm5+cfBpk
         GCsvw4WUXeFAVMke7kZnYPVVnixbQ9MvOKdV9nENoHjPnNXxidbT8EbzntmevMbnF2fW
         zj0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972804; x=1798577604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t9EBjlCg7hTOTrjdjq6Wiwf8+qsY+A1eFgwg7L/EG6Q=;
        b=AAr0sI0THEuemTm5fZdnbTV9qgInusEq13SseWYRXQVAVBA6okAVwnhNkUec7JRI/k
         8bmFPQis4gSbSMBMkUhye+EOCSyCq3TMf4YRQddi9lKfIq2D68WGFgCcnM2X310/Pu3V
         pMRF6/dNvczmH0lVYPnaCkpYnXDJ9BiW4NGN9Hecwxu8Q5y+dqyXMuXWNA/nDM9Liyyh
         3AeAWw1Avuka/75/A0/UimAbVkfjFSjLT3tk0OvuSHqud56FrY8L2beG5vBzN1nK7XYf
         ug4TOVS3bfPk4M6rUmc8gtkA/XOMGWzc2NNiMeB6AokHY0JL4YVM0MvSoasMAkijEAQg
         pDJA==
X-Forwarded-Encrypted: i=1; AL+hErGICZhq4+GBAxFe/zv6lTzWUvQbQA28hpE7yEgqWj1u7EKJpE4v9yxwvVX9v+Iw5rfeDrnE1Z5RLOtvtnsh@vger.kernel.org
X-Gm-Message-State: AB4q+uF9nTBM+NuQF/JySLTJUUulN1owjgXxGoEgF2amwPcqjgvsEdKw
	4645aDzDiFlXwonq7VdAHWbyPAbaYi4OblmC9q5EN1dvwOlXlqCDgWRAkDsougEDtmk=
X-Gm-Gg: AZFdTZd80d0y7U3Y62NZ6vm1LBGl1Hx54+J2sS1I2fV/lsooBoo3Sp1tVOTKmw/EN0j
	/L1AyDoJmiCbLZqsK+Wu63OuAZpopXvMou8UbtiOY/iWdpHER9quoIW3duQQbn+xoxPU4xPc9ma
	vJxPmVU1PBKvA1mYqHYhzG7bLgW+72f7Elslv+AnGTWu3ZCt5VnMyvskd5tgPNHj94SzXtVt6v7
	qGNQQgwu/eruv7Nxr11E9Up3eKggLkStzqCNNWLfDhpnxyUoYkDv27qfevDq7tegpBxpDx429Zt
	3hNd+SC+/OJG/Tx/5CZbiikN6gOOSF43DT/yeYkC60CZd8Ut2PCEh9I6s96l3yHUo0bzcJOdIfA
	wdDtVt+QPSR8xI9iD1tOW8RfaVxgs74LGDbNoG47XKb8LH7v71RoHA9y7ke3TIFvOHRfLti6iqJ
	D5khG3mVxN1VCkUNpZW68zejT4EPu4El3p0Fd2OlTC/j8N226elb2s54WQxmApb/dfVi5F5Z4to
	mQPyPdR0+9GBPgvFWBWKrloBuGirqi5y7oNcyJGN+8GrWPt+0DnqwVmn7RKqWjhGchrwL2eRmDK
	GrdUJTc6dnS5cfbxXc7rG8/JCPysLXjaq3wF3PCdDn9bNdVlbm03S3DXZGzstNjEv9iK1na7qp6
	+ZGJLrxybZ3t9ciRgWJC+E9JUEwaBaHnSutBk0+BpOXix1+t3QkhNceMdid6cVy2s13wNRTgh2S
	HmzkNtNs2/LLBTo6wa+pY=
X-Received: by 2002:a05:7300:80d0:b0:38d:9b2:6eb4 with SMTP id 5a478bee46e88-38d09b2715fmr515322eec.1.1797972803601;
        Tue, 22 Dec 2026 12:53:23 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 10/13] exit: hold ->wait_lock rather than tasklist_lock for a wait
Date: Tue, 22 Dec 2026 13:44:51 -0700
Message-ID: <20261222205311.269442-11-axboe@kernel.dk>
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

Everything that changes what a waiter looks at in a child or a tracee
is done with ->wait_lock of the waiting process held. Have do_wait()
hold that rather than tasklist_lock, and a wait no longer contends on
a global lock with every fork and exit in the system. Reaping still
takes tasklist_lock for writing, in release_task().

tasklist_lock also gave what RCU gives, which is needed to look up a
task by pid and to walk the threads, so hold that as well.

->wait_lock is held with interrupts off, as it nests inside of
tasklist_lock which is taken from interrupts. Hence the siglock of a
child is now taken without touching the interrupt state.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 54 ++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 36 insertions(+), 18 deletions(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index 79181f09e61c..c3138465ca6c 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -1168,6 +1168,24 @@ SYSCALL_DEFINE1(exit_group, int, error_code)
 	return 0;
 }
 
+/*
+ * A waiter holds ->wait_lock of its process, that keeps its children and
+ * tracees as they are. RCU is for looking up a task by pid and for walking
+ * the threads. Interrupts are off as ->wait_lock nests inside of
+ * tasklist_lock, which is taken from interrupts.
+ */
+static void do_wait_lock(void)
+{
+	rcu_read_lock();
+	spin_lock_irq(&current->signal->wait_lock);
+}
+
+static void do_wait_unlock(void)
+{
+	spin_unlock_irq(&current->signal->wait_lock);
+	rcu_read_unlock();
+}
+
 static int eligible_pid(struct wait_opts *wo, struct task_struct *p)
 {
 	return	wo->wo_type == PIDTYPE_MAX ||
@@ -1203,7 +1221,7 @@ eligible_child(struct wait_opts *wo, bool ptrace, struct task_struct *p)
 
 /*
  * Handle sys_wait4 work for one task in state EXIT_ZOMBIE.  We hold
- * read_lock(&tasklist_lock) on entry.  If we return zero, we still hold
+ * ->wait_lock on entry.  If we return zero, we still hold
  * the lock and this task is uninteresting.  If we return nonzero, we have
  * released the lock and the system call should return.
  */
@@ -1221,7 +1239,7 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 		status = (p->signal->flags & SIGNAL_GROUP_EXIT)
 			? p->signal->group_exit_code : p->exit_code;
 		get_task_struct(p);
-		read_unlock(&tasklist_lock);
+		do_wait_unlock();
 		sched_annotate_sleep();
 		if (wo->wo_rusage)
 			getrusage(p, RUSAGE_BOTH, wo->wo_rusage);
@@ -1238,7 +1256,7 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 	/*
 	 * We own this thread, nobody else can reap it.
 	 */
-	read_unlock(&tasklist_lock);
+	do_wait_unlock();
 	sched_annotate_sleep();
 
 	/*
@@ -1358,13 +1376,13 @@ static int *task_stopped_code(struct task_struct *p, bool ptrace)
  * Handle sys_wait4() work for %p in state %TASK_STOPPED or %TASK_TRACED.
  *
  * CONTEXT:
- * read_lock(&tasklist_lock), which is released if return value is
+ * ->wait_lock, which is released if return value is
  * non-zero.  Also, grabs and releases @p->sighand->siglock.
  *
  * RETURNS:
  * 0 if wait condition didn't exist and search for other wait conditions
  * should continue.  Non-zero return, -errno on failure and @p's pid on
- * success, implies that tasklist_lock is released and wait condition
+ * success, implies that ->wait_lock is released and wait condition
  * search should terminate.
  */
 static int wait_task_stopped(struct wait_opts *wo,
@@ -1385,7 +1403,7 @@ static int wait_task_stopped(struct wait_opts *wo,
 		return 0;
 
 	exit_code = 0;
-	spin_lock_irq(&p->sighand->siglock);
+	spin_lock(&p->sighand->siglock);
 
 	p_code = task_stopped_code(p, ptrace);
 	if (unlikely(!p_code))
@@ -1400,7 +1418,7 @@ static int wait_task_stopped(struct wait_opts *wo,
 
 	uid = from_kuid_munged(current_user_ns(), task_uid(p));
 unlock_sig:
-	spin_unlock_irq(&p->sighand->siglock);
+	spin_unlock(&p->sighand->siglock);
 	if (!exit_code)
 		return 0;
 
@@ -1408,13 +1426,13 @@ static int wait_task_stopped(struct wait_opts *wo,
 	 * Now we are pretty sure this task is interesting.
 	 * Make sure it doesn't get reaped out from under us while we
 	 * give up the lock and then examine it below.  We don't want to
-	 * keep holding onto the tasklist_lock while we call getrusage and
+	 * keep holding onto ->wait_lock while we call getrusage and
 	 * possibly take page faults for user memory.
 	 */
 	get_task_struct(p);
 	pid = task_pid_vnr(p);
 	why = ptrace ? CLD_TRAPPED : CLD_STOPPED;
-	read_unlock(&tasklist_lock);
+	do_wait_unlock();
 	sched_annotate_sleep();
 	if (wo->wo_rusage)
 		getrusage(p, RUSAGE_BOTH, wo->wo_rusage);
@@ -1435,7 +1453,7 @@ static int wait_task_stopped(struct wait_opts *wo,
 
 /*
  * Handle do_wait work for one task in a live, non-stopped state.
- * read_lock(&tasklist_lock) on entry.  If we return zero, we still hold
+ * ->wait_lock is held on entry.  If we return zero, we still hold
  * the lock and this task is uninteresting.  If we return nonzero, we have
  * released the lock and the system call should return.
  */
@@ -1451,20 +1469,20 @@ static int wait_task_continued(struct wait_opts *wo, struct task_struct *p)
 	if (!(p->signal->flags & SIGNAL_STOP_CONTINUED))
 		return 0;
 
-	spin_lock_irq(&p->sighand->siglock);
+	spin_lock(&p->sighand->siglock);
 	/* Re-check with the lock held.  */
 	if (!(p->signal->flags & SIGNAL_STOP_CONTINUED)) {
-		spin_unlock_irq(&p->sighand->siglock);
+		spin_unlock(&p->sighand->siglock);
 		return 0;
 	}
 	if (!unlikely(wo->wo_flags & WNOWAIT))
 		p->signal->flags &= ~SIGNAL_STOP_CONTINUED;
 	uid = from_kuid_munged(current_user_ns(), task_uid(p));
-	spin_unlock_irq(&p->sighand->siglock);
+	spin_unlock(&p->sighand->siglock);
 
 	pid = task_pid_vnr(p);
 	get_task_struct(p);
-	read_unlock(&tasklist_lock);
+	do_wait_unlock();
 	sched_annotate_sleep();
 	if (wo->wo_rusage)
 		getrusage(p, RUSAGE_BOTH, wo->wo_rusage);
@@ -1486,7 +1504,7 @@ static int wait_task_continued(struct wait_opts *wo, struct task_struct *p)
  * Consider @p for a wait by @parent.
  *
  * -ECHILD should be in ->notask_error before the first call.
- * Returns nonzero for a final return, when we have unlocked tasklist_lock.
+ * Returns nonzero for a final return, when we have dropped ->wait_lock.
  * Returns zero if the search for a child should continue;
  * then ->notask_error is 0 if @p is an eligible child,
  * or still -ECHILD.
@@ -1598,7 +1616,7 @@ static int wait_consider_task(struct wait_opts *wo, int ptrace,
  * Do the work of do_wait() for one thread in the group, @tsk.
  *
  * -ECHILD should be in ->notask_error before the first call.
- * Returns nonzero for a final return, when we have unlocked tasklist_lock.
+ * Returns nonzero for a final return, when we have dropped ->wait_lock.
  * Returns zero if the search for a child should continue; then
  * ->notask_error is 0 if there were any eligible children,
  * or still -ECHILD.
@@ -1716,7 +1734,7 @@ long __do_wait(struct wait_opts *wo)
 	   (!wo->wo_pid || !pid_has_task(wo->wo_pid, wo->wo_type)))
 		goto notask;
 
-	read_lock(&tasklist_lock);
+	do_wait_lock();
 
 	if (wo->wo_type == PIDTYPE_PID) {
 		retval = do_wait_pid(wo);
@@ -1738,7 +1756,7 @@ long __do_wait(struct wait_opts *wo)
 				break;
 		} while_each_thread(current, tsk);
 	}
-	read_unlock(&tasklist_lock);
+	do_wait_unlock();
 
 notask:
 	retval = wo->notask_error;
-- 
2.55.0

