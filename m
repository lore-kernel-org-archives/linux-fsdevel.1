Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972795;
	b=zqAit2wJ39L6Fp1UAvPMdK4bUDu6BIM2O3/AFwX9CVqjBUROdpHq1TnphUWc4vic/Y/j
	 LOt7pUjJ/e7z6qMdVC60PwDjFr4AOhOckgGgFzbrk/Ns70X41Xp+Eg2nnFKRF2wIzzfl1
	 y7b+azA2DIHvdosfWjsvgOyuj2TEFER0UOfMXECuX2cU5ukxvq92anzX4h6KSGk7uIin1
	 JJuUcRJHJjvjbH0qczcXXxsRcxzoUBcVxPf9+ruJugdQO2CHmyIEMyO57Q7TGi5lkVN06
	 YNhNLNaqx/0F7qBoEIddqiht4laKsWY0dShIGEBtkKyNcxcPCpLwBJRzwAhkRLvtUKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1R88t9pSqAnYqobASjwndGKXidUxXguCRXvb1d42JiM=;
	b=tDxGlx/EBimrm5SOh4pGdCPbkN/fUHby7+Ntct9T+n1YIOyPZQw5AjZiWiPTEXz8d3c3
	 Yieb2Z0QuG1iaB6VE3WyWX0ao8XmrnW38da0DCon08mxMeqcNmjMZsynLBFSXOe0YdLM3
	 VJqp5egjpYNWkvgIQnAgLdjTav4QzfAmfeJ8GcHN4XQtClmJELvBuQQg3uB+JkzLAuhUW
	 Sj3NCDbzHB32nbwGwEjQqaAPBGuFrlI/40DfrSaA1fu6JrMELPdd7sCYBZgbmt9AwF+Ik
	 zhrsstSqpPaYDu+O9mId2VCYRVWVPVVzgWiXLCelp3wqG+/YlsLGGXOsCi+xDeUe7XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CDRarYVv;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CB1606A33E
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93CB1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CDRarYVv
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so2454032eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972795; x=1798577595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1R88t9pSqAnYqobASjwndGKXidUxXguCRXvb1d42JiM=;
        b=CDRarYVveMauC2W3cA0HPE7CcWzyuoovQepKWjZGtZ4ap0/JBKyrrH9jwnaDj5jiVy
         4dSUhsopL8yCFjBvFO0jeJNYYWrR5tL/mBFkT+RIFkTRVc8EitCRoL5wkos5nFwf6Kzs
         7I0/Y24jDOpFbOnu5h1PTBLzypDg/2BofHwaf3eSVH/ZycwnE6uGesf27rKFPIhSE22l
         Looib5L492MqdqkLWkwZzJaZcIy8tOuSX54JAvuKg7imQ1tximOoVe4aai60e+2hixpE
         BCEx+yfXh3os6dhvJQgtkibli+MQChS23zAEjfiAAQHjR6uhbkKSfv4tIGEX5GKyvhAV
         us8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972795; x=1798577595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1R88t9pSqAnYqobASjwndGKXidUxXguCRXvb1d42JiM=;
        b=LbC9xteij2PIZSuGNQqj5NKQj+STnXpa3KVJKE+0aEQtgiKlQsX2SBZwRWv7Nvlx+7
         aixY3fABXmX6GsL6XMiWRD/xunrhkqHaJ5c+tMHbdisaKq9hqGeouRCKUmQIQgz1bFkP
         t94bngsv8qPjK7x/l+NN/p9VJaRA2elpSelqaQJvOLsRRRBo6txrOO+GprCnVSK76X3C
         bfmFcS8WViXRxgFSeyHFfoGDXuzahGHndF+Ep3MjBqb4X98mLzXVecouFeOeVHRn3q+m
         Bxb83IScJEbTAUBBA86z4tVn8b1z7CGBK/cLCFvFGs9Nrto7tsj2NHgc6FhnNK5NKYPv
         0HhA==
X-Forwarded-Encrypted: i=1; AL+hErGZcPiBwJDb9cFO67YzW/racYl6eZ+tqr5gGQJ0V8QiLumxp4kLfZ864yv04xepKIRSZz9YOk1YhDRNqHHC@vger.kernel.org
X-Gm-Message-State: AB4q+uF7gMJcrnZzUtUerZHFlnI04HvgxlSLcFIppYkLTNQkDfyBDhkA
	Cfk+GseqnuqBDmo5ye8VWeTKlnYcMeTLjsV3VNIA90UhEsHEpoEhBON7HcWTVpOtey4=
X-Gm-Gg: AZFdTZeC9KSG9iab9zwN+8f4DeN5sziTyYF+s/qt3HywxSXS9vOue3/qP/on1wEOAXG
	0cxPWZoi6rZ8fb7JqTXfRD0Esoog6pO0FRyF/S/cjZQkVLvlcGQiXDlcxlf2LvIK7+7h6DlNpK9
	cR3TX5/trvachAENdn02E4xawjaThdhDH8UaIXMutFA6ImyT8uv+bZEgIuutvFHjqHaX3LwU2+4
	VPfEoMjBV45gLGD6jkLw0O6kte2FJbcE6mAHbJIFCl7Xjy802Bm5JpG9GIUi7NLMQb7LgVoaW7s
	uG7CQSsO7fiCr4035k07YlmaR3pHawbKPmckumz+WmJ43gr8LiybRHU79B+Uq4opwADh4taUlaX
	PpIP4UvR3HVBq3WPoN3wfGcVGxaJ4/uk5T37U4gMfhKA7kJ/a+OYz350CLRdVetcxbh/YHCxOON
	J8uCJi9nsMgrJpT16/EgDWxqlRBk6ZCGV63/VSbSko1NtJ00dFk2Z7DhjXwMctsar6nQ+mDMda9
	TqLVFNJRlGNI6IcuD0dpZPmGIOmp1ncbGQwSKhl8wi4nO0j7Dsm3BA9W8X64dFve1kkBMnfT2Pc
	sObWt8i5R0ltSRkM8XsE0Lp+fAIbGwZTJgwSPCGVukzPkO/pg4UoK4e0uX1rBHxoHBQ4VTsaFFJ
	LLjujxiQY/MjrBr0mf3g4bc/egCRiWGP8qhcBhs/mK/oP0O+X3GOn30/63+sMgv8Md5tt9+YzSH
	WxOZVrtO6Q9z5YMoV1cCM=
X-Received: by 2002:a05:7300:d70b:b0:38a:9f0f:35df with SMTP id 5a478bee46e88-38b27aebe58mr4518253eec.28.1797972794628;
        Tue, 22 Dec 2026 12:53:14 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 02/13] fork: take ->wait_lock to add a child
Date: Tue, 22 Dec 2026 13:44:43 -0700
Message-ID: <20261222205311.269442-3-axboe@kernel.dk>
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

A new task goes on the list of children of its parent, and on the list
of tracees if the tracer of the parent takes it over. Take ->wait_lock
of those for that. It's taken before siglock, to stick to the order.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/fork.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 6037e972d6a1..f5d789a464c9 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2051,6 +2051,7 @@ __latent_entropy struct task_struct *copy_process(
 	struct task_struct *p;
 	struct multiprocess_signals delayed;
 	struct file *pidfile = NULL;
+	struct wait_locks wl = { };
 	const u64 clone_flags = args->flags;
 	struct nsproxy *nsp = current->nsproxy;
 
@@ -2515,6 +2516,11 @@ __latent_entropy struct task_struct *copy_process(
 
 	sched_core_fork(p);
 
+	/* a new child for the parent, maybe a new tracee for the tracer */
+	if (thread_group_leader(p))
+		wait_lock_sig(&wl, p->real_parent->signal);
+	if (unlikely(current->ptrace))
+		wait_lock_sig(&wl, current->parent->signal);
 	spin_lock(&current->sighand->siglock);
 
 	rv_task_fork(p);
@@ -2602,6 +2608,7 @@ __latent_entropy struct task_struct *copy_process(
 		attach_pid(p, PIDTYPE_PID);
 		nr_threads++;
 	}
+	wait_unlock(&wl);
 	total_forks++;
 	hlist_del_init(&delayed.node);
 	spin_unlock(&current->sighand->siglock);
@@ -2630,6 +2637,7 @@ __latent_entropy struct task_struct *copy_process(
 bad_fork_core_free:
 	sched_core_free(p);
 	spin_unlock(&current->sighand->siglock);
+	wait_unlock(&wl);
 	write_unlock_irq(&tasklist_lock);
 bad_fork_cancel_cgroup:
 	cgroup_cancel_fork(p, args);
-- 
2.55.0

