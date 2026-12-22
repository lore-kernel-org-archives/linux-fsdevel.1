Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972797;
	b=Z+XFDJxrx3GvSSgiQz7nC93LAcFzZHSYO1zUtsKgFuMIEvRD83FXOHQ+TbZzvC4nHjxz
	 3ThIW3KEK0k1hbyJreCTXjuel1oH7XhT9hN9dNC3Al+hbt9dGFAACC5ktgPZIGDQlGRWz
	 4HKhTP0dRT+UUDCSmqFJBoGSy7sY3MNNbD4BrymfAKfy7CNe+zUTZR13if3k4TNUHQuNZ
	 MChwo4989GAhfFjyGE/O+wXFkLEnK38BFJggLQj4sZi23v/sK9h0neyW3Wok3I+0LiJQr
	 cELAxYKObWaLRXADZfcDruP4S6ihz6ry6LkiwTIHdcZH+FtJ5qqtZyM2X7okliDFZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6luiRh7paTUXWw8wGELFTwhhQkV5cGqHlMCL+mp9NZ8=;
	b=DvVje/9mdy+QQiTJelfVImDnB//e1vLGQSLyGrCKDc1NYNGn7LkpNrMutMv3Y+qhM0RD
	 RQ2qMV3hUiFcIo9M9FTDlM2EjxpkpIgpK0Q/O8MylcZdOEUxhS0hAMo1be3klQpznNk2q
	 VTs/dVctWTNFrX+S3rBrrClweSwQIBM4CCFYiGy1A019HL/67LV8En8/fD6pAG2CnV/xb
	 4zeu+lljgnDyMF8X273OxLJnDYBTjdKrHuSUGICd8lMvX64cKRB5Q8Qed1TgkBxmdS0Uo
	 4vf2ulOqmXVN6VmjyWYGU2lhwm8hVb5sAjlfwqu19LFcILxvZ+OMZwj4k9JOC81vbsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DUhgkIcx;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A016606A6AB
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A016606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DUhgkIcx
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so2454084eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972796; x=1798577596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6luiRh7paTUXWw8wGELFTwhhQkV5cGqHlMCL+mp9NZ8=;
        b=DUhgkIcxeY/1yF1ksxExaQrT49E8QFhN0sVXVcWrBTdeANdXKXVe8b8siFef0vXBCV
         Q/XhtrtyACxCPYPlONdZpfS8UTqB4i/NoEgYPL5hlbYZLfeAQuvjARKeiBeJgLT1/0iv
         WeClw6L0YlGgARIhHkvjSapQ0dyNmz5nHA4t7LORabR/ewNxt9lHb25qaMwg88WjYI9R
         WjicwBI+VxEUjV48eDZxpVhFTdZqi/5w68YQ6nW7XV1uzUJmsfGZGEgVZS01w78CGqqx
         pH9NGtgUeTsbZuCIzyQ4ESRLOTMTTYrZumAPEjgH8Y2z3yMpvAYH3pamccyV1drPtqTx
         5woA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972796; x=1798577596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6luiRh7paTUXWw8wGELFTwhhQkV5cGqHlMCL+mp9NZ8=;
        b=dtqZ0R8q2DfeZNdWXVRDBrgGV5s5/wHNu6RRDN6eQvAdYfih5TZUUaU4J/F4tA028I
         vhNcMJnSBORbisjI6G3/2+lg7Y9THir3/8597SECnwt4cY29JrJiIH3wgkONGZnAzswI
         4RSz+CFt5r2T5RQHtfFcEM2CYeTAmnb9So0ZlL1KwqSJFG45T1deJIuHLHCiVTSAYHAn
         04+M8TRE10T//fDsmC8tyY/4WkokJF6UxGB2H4AdCyxYHYvAt57d3hoAY2plV3zlpaAj
         MYwGKfv8l5Y9/SJcPMsZCv1nhN9Xh0Zx/+sjqWXfSlx5geVf+NaUOgkS7B4po2Ag4hpN
         kBbQ==
X-Forwarded-Encrypted: i=1; AL+hErFG0AbTevYWqJNNnKS97tImHrSU3uteVhMPkYaUr3Rgdq0Pke/ZYlVoVMY12JeFVHwKNonYQwcVaTnu1b0v@vger.kernel.org
X-Gm-Message-State: AB4q+uGNYgLIdZuFgQlrM+kEeqo22/ApgU270HyfEmLMH6NZLN+WKxOf
	Pf7P+Gf2OJrosboaUsMPjZklaXnDwY95XY8p5GzTwP2FpnCuJ02WcaWlAqcDeF5BTss=
X-Gm-Gg: AZFdTZfMfV0yZwRCpk10Cq+om8Td46rQ78WkqCTX1afpYaQxpglYcEiVvw087uF4bCB
	TOSCZGpqHwIcVX1esM0W1NDHYJBlT4U+TSirt44rliAhX11Erb0uan4uA3kHhSnijlVNMnJXurG
	UCnCrEHmTD0kZS7egYG5Oq0mShoh4jlCtnpm1PfKJcso3uw/UubP/KcL8g4ngr1h+WjAG0g5x8x
	1IrKhGRZJCSDakIm784jds4lchKh+vtninkoORyO6joH0CMBKjcPE1QBBCR2fBmMZ/9WVVG7Cnl
	TIDWemuzdm7fRjcyUea9knd2bSr585zqNvi5EbKuFcM2yeOROUeJPPIidzCmJXFESr0mlDBN9jh
	IX3TF3gVZIoV0LskeTS9KO2sxYeYensLeYhE7v3+Qt5P7aNMHH4/C0NkmL9U57FYDD9QCTkdEsC
	z1uuPJDiIEMT8JGB+LXZ6wNkGdhCrKcQroYiftMvC4wi3RxoDk/UvLiIY5+DETNG5tFfQ2Xm/WU
	zLPqU7VDdauaZjDr/i8E/YLhoB9bKbXXWak5Wy3XE1aUwpVquPsWLFRMjQe5R5Gzr+GKiHY0R+g
	ToRebQvKlQvCWXW+G5mSJtisH25vonfD9H7/hysOkzAGp0aFoJgvxa5Ltm45UUbWLAsX2Xmo1Q2
	Z4wD2eAXl+7RYzRb7ntJ108CjWN0dv4i0DPGyGjTKVNjhJYoawO5cbnUCSN7YwJtVvneaMNm2Q3
	xDM3HFuuL0s9aegvggf4CAD33CiwcBeEHmOL38EyFw
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr4553133eec.20.1797972796318;
        Tue, 22 Dec 2026 12:53:16 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 04/13] exit: take ->wait_lock to release a task
Date: Tue, 22 Dec 2026 13:44:45 -0700
Message-ID: <20261222205311.269442-5-axboe@kernel.dk>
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

release_task() takes the task off the list of children and of tracees,
and clears ->sighand. If it's the last thread to go and the leader is
a zombie, that leader can now be waited for, or is marked dead.

Take ->wait_lock of the parent and tracer of the task for that, and of
the leader if that's a zombie.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index 707099626457..ef3360a676ea 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -243,6 +243,7 @@ void __weak release_thread(struct task_struct *dead_task)
 void release_task(struct task_struct *p)
 {
 	struct release_task_post post;
+	struct wait_locks wl = { };
 	struct task_struct *leader;
 	struct pid *thread_pid;
 	int zap_leader;
@@ -263,6 +264,12 @@ void release_task(struct task_struct *p)
 	thread_pid = get_pid(task_pid(p));
 
 	write_lock_irq(&tasklist_lock);
+	leader = p->group_leader;
+	/* a waiter only sees an untraced sub-thread through a zombie leader */
+	if (thread_group_leader(p) || p->ptrace)
+		wait_lock_task(&wl, p);
+	if (leader != p && leader->exit_state == EXIT_ZOMBIE)
+		wait_lock_task(&wl, leader);
 	ptrace_release_task(p);
 	__exit_signal(&post, p);
 
@@ -272,7 +279,6 @@ void release_task(struct task_struct *p)
 	 * group leader's parent process. (if it wants notification.)
 	 */
 	zap_leader = 0;
-	leader = p->group_leader;
 	if (leader != p && thread_group_empty(leader)
 			&& leader->exit_state == EXIT_ZOMBIE) {
 		/* for pidfs_exit() and do_notify_parent() */
@@ -288,6 +294,7 @@ void release_task(struct task_struct *p)
 			leader->exit_state = EXIT_DEAD;
 	}
 
+	wait_unlock(&wl);
 	write_unlock_irq(&tasklist_lock);
 	proc_flush_pid(thread_pid);
 	put_pid(thread_pid);
-- 
2.55.0

