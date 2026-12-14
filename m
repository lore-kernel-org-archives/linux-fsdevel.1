Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255123;
	b=sbV1EWgjFOd6mCxBdIDa3acIqle7gyL1+37q2nzOHQXj7TheqatVgVbx5uPEVaQ6tTmb
	 HD2oCLyUuwW9h76LgBQtqWt2XnKqipU/mxv3139BKA75lPxsDuJOFsyMvbpktD8pZJIgn
	 Cpb9SaGDgKsPkx1DHFPA0540FRSP4lb2eMsRxHNKkDUx7Tl1USW+01p1omw7KBK6N/xlV
	 Xhp54QkRS5dgL6/3zK5UVopYh2BjXsN+ZYEuZvybXMYPhVb1Bz1PhUqBBGekWM2zE81tH
	 e63KwNuu6jeDNkICqbA4MMFT6NfWQiWimwQUhJkc1bjMI3hCmEcV2PxVfn2rfocKrOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=hoHl277v3ycqQCIojxRjY6yQ40CJdp029i0DY6bpP5w=;
	b=D+ftt6X7K76z+PuR5n0Ra5lZkSEWbkG+FlwJ+9WGX96TA7NmL4dV//sIVwPdgsOnjaPs
	 ioWASEHoVzi+kKEUDz3KD5HvJMN2DyHdI3lKFlWCpwHd1FI7DSG6E7HJoeCYytqqsZVsj
	 8SoWzXmxNS2mPQ6BouVgqOESsSLOVVfH8nGIY21gDoxpYM6ZgI36MhPuFdTfogJQKxlBY
	 wqKXn1+9XJY9MncgCaOcMdIy06JMr/nNO36MSlNQ3a+TYJDlGKPblCXa3RICSXe8YnTjJ
	 QwzG3b5D4Ns9zxzDPb7WZ3EpGDIylctEDE8vDhwlT3U/q5UInZBxaoWV5CJivJsMg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKsIVV1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8677606A330;
	Mon, 14 Dec 2026 13:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKsIVV1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CFA81F00936;
	Mon, 14 Dec 2026 13:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255123;
	bh=hoHl277v3ycqQCIojxRjY6yQ40CJdp029i0DY6bpP5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oKsIVV1Hzl+7jvaU/XNzWz8SfkgfPLUzyZZf2g3yhICtuba/0mBOn2WVXdA+pGXLT
	 NDfFLoZP94XAo93kwkjE9LDE7pVcsuEKAdUTP8Km9HN0THiQGeYMbsV8RAsfzkz3bz
	 9ragDMGMA78zKhZuipilUfdBKRxYlE11ea/fHuoKDPNADZ+F9+tdTLKAqYg+N/zyV0
	 hZcdEjcV6D9UME/kBSGZQBNvSE/BTi2xLINdstvzS+5iqVbWmjUR9Vu0lY48qst8NT
	 tcEknCxSZhRvIVt6XuPmeUxImYV6viCILDc6V0N3B6pUG2UkkkCG/bqGx/3/58EyqK
	 JslitVK0RamaA==
From: Christian Brauner <brauner@kernel.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
	peterz@infradead.org
Cc: Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	shuah@kernel.org,
	kees@kernel.org,
	viro@zeniv.linux.org.uk,
	jack@suse.cz,
	oleg@redhat.com,
	bestswngs@gmail.com,
	xmei5@asu.edu,
	xujiakai24@mails.ucas.ac.cn,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kmehltretter@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 01/13] sched/mmcid: Move the execve() hooks into exec_mmap()
Date: Mon, 14 Dec 2026 14:31:51 +0100
Message-ID: <20261214-kursrutsch-zeitweilig-betuchte-c948d0597b4e@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <be70a178db85ef74c1c8366e235ed43ecfeac546.1796169827.git.mathieu.desnoyers@efficios.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com> <be70a178db85ef74c1c8366e235ed43ecfeac546.1796169827.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5443; i=brauner@kernel.org; h=from:subject:message-id; bh=LtmDoSF/6g4hz62WjLzCShbS5l1lY5j/FXmnxNnIrTo=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrH+/IVt93NTrA9T6Zrob/fPrp7bJZnnQrGiwXU HduzkpYNs+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCax/vyAAKCRCOsFbVPuyx LSvLD/kB6LNXsIhGKV785a/MUirkowv9HqUYeOFSpN5yqKBwrzLtjJdx2e1jAQT+6pyO/772Uzc NPcB4au/dPtQBiBG7BvUDDoy6PFsxX36yZArc0kVRe38vJvJxLyTIjxDeA2uRFvm8/xj1THYWY3 mPmguplBNrlcqjFWPsj+PBxhVjPilpzcvHmk4sg2YFnd8djc3vt/vIrle2bxO6Qmuvpr7F5Yl8r PGQqRaY2X8NQj6021JL5Y2ZUwXo9KZz4Dt78ArUjo/Pba/NH8AMgWH8+HC+feLc80nLntUScx5J /BYKkDfMijpModGBrjlPn6zixBe5ZMKWq8HeeIcEltBrCFgJM/sZEc/L+tOwZstJLejWNtPuOgL OWhYzDchwOwjmV1nqwHapigIKivNycGMA4BceDX7oez0BygjWbTgPqbnFBQM8p99ULRSOu8p19a NTl2L0/FL4i/1SO2Miu1y7GEuNyNYLoho1W1h6kxZYz6aWQxj3MV1Zi7Ob9fp/kXttihAUSBPcu DBWzOHYV9Bw8vAp9gzX9DUKuLDbeF4bKQim+ED0YrvStoltLIFYMq43vxkDiZwnTZoD5SKHlEMb ysAew2C3EgpMyl5jtHYa5y+6+YZV/+CMsXVwcuIeYogQxNrad3CpTYErsCNHW/Qs94Ck7NPkgY7 O7MIAmJRxD
 SgQ+g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 07:27:49PM -0500, Mathieu Desnoyers wrote:
> @@ -908,6 +917,7 @@ static int exec_mmap(struct linux_binprm *bprm)
>  	} else {
>  		mmdrop_lazy_tlb(active_mm);
>  	}
> +	sched_mm_cid_after_execve(current);
>  	futex_exec_done(tsk);
>  	return 0;
>  }

Sorry for being late as this in tip already. The placement is fine but
this now takes mm_cid.mutex of the new mm with exec_update_lock held for
writing.

I have a series that moves most sleeping stuff out from under
exec_update_lock (cf. [1]) and that I plan to merge for the next cycle.

We've been piling work under that lock for a while and every reader in
procfs, ptrace, perf and so on waits behind an exec that sleeps there.

I know the mutex can't be contended at that point so this isn't a bug.
But I'd really like to end up with no sleeping locks under
exec_update_lock at all at some point so that we can keep it that way.

The join doesn't need the mutex in the first place. A task can only join
its own mm and the exec'ing task is the only one that has the new mm. It
has no user yet. So there's no fork(), no exit() and no mm_cid_work_fn()
it could race with.

The first user doesn't switch the mode either so it never gets to the
fixups. All that's left is pi_lock and mm_cid.lock for the affinity
changes. So sm like the below on top of core/rseq?

I don't care if it's done differently. I mostly care that there's no
additional sleeping locks under exec_update_lock.

-- >8 --
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH] sched/mmcid: join the new mm after execve() without
 mm_cid.mutex

Commit 0d47f7f041cc ("sched/mmcid: Move the execve() hooks into
exec_mmap()") moved the join of the new mm into exec_mmap(). It is
called right after the mm switch and so with exec_update_lock held for
writing. The join goes through sched_mm_cid_fork() which takes the
mm_cid.mutex of the new mm.

The mutex is never contended there and exec doesn't need it. A task can
only join the MM CID management of its own mm and the exec'ing task is
the only task that has the new mm. The new mm doesn't have a user yet.
So there's no fork(), no exit() and no deferred mode switch work that
the join would have to be serialized against. The first user never
switches the mode either. All the join needs is pi_lock and mm_cid.lock
to protect against concurrent affinity changes.

Add sched_mm_cid_add_first_user() and let sched_mm_cid_after_execve()
call it with only pi_lock and mm_cid.lock held. The join stays where it
is and no sleeping lock is taken under exec_update_lock anymore.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/sched/core.c | 40 ++++++++++++++++++++++++++++++++--------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index fd441faade46..48b38dfc2515 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -10700,7 +10700,9 @@ void call_trace_sched_update_nr_running(struct rq *rq, int count)
  *
  * mm::mm_cid::mutex:	Serializes fork() and exit() and therefore
  *			protects mm::mm_cid::users and mode switch
- *			transitions
+ *			transitions. Not taken when execve() joins the new
+ *			MM as its first user because nothing else can get
+ *			at the MM CID state of that MM yet.
  *
  * mm::mm_cid::lock:	Serializes mm_update_max_cids() and
  *			mm_update_cpus_allowed(). Nests in mm_cid::mutex
@@ -11080,6 +11082,14 @@ static bool sched_mm_cid_add_user(struct task_struct *t, struct mm_struct *mm)
 	return mm_update_max_cids(mm);
 }
 
+static void sched_mm_cid_add_first_user(struct task_struct *t, struct mm_struct *mm)
+{
+	sched_mm_cid_add_user(t, mm);
+	t->mm_cid.cid = mm_get_cid(mm);
+	/* Required for execve() as the task is running */
+	this_cpu_ptr(mm->mm_cid.pcpu)->cid = t->mm_cid.cid;
+}
+
 static void sched_mm_cid_fork(struct task_struct *t)
 {
 	struct mm_struct *mm = t->mm;
@@ -11103,10 +11113,7 @@ static void sched_mm_cid_fork(struct task_struct *t)
 
 		/* First user ? */
 		if (!mm->mm_cid.users) {
-			sched_mm_cid_add_user(t, mm);
-			t->mm_cid.cid = mm_get_cid(mm);
-			/* Required for execve() as the task is running */
-			pcp->cid = t->mm_cid.cid;
+			sched_mm_cid_add_first_user(t, mm);
 			return;
 		}
 
@@ -11234,11 +11241,28 @@ void sched_mm_cid_before_execve(struct task_struct *t)
 	sched_mm_cid_exit(t);
 }
 
-/* Reactivate MM CID after execve() */
+/*
+ * Reactivate MM CID after execve() switched to the new MM.
+ *
+ * A task can only join the MM CID management of its own MM and the
+ * exec'ing task is the only task which has the new MM. The new MM has no
+ * user yet. So there is no fork(), no exit() and no deferred mode switch
+ * work to serialize against and mm_cid::mutex is not required. This is
+ * invoked with exec_update_lock held and therefore must not take a
+ * sleeping lock.
+ */
 void sched_mm_cid_after_execve(struct task_struct *t)
 {
-	if (t->mm)
-		sched_mm_cid_fork(t);
+	struct mm_struct *mm = t->mm;
+
+	WARN_ON_ONCE(t->mm_cid.cid != MM_CID_UNSET);
+
+	/* Protect against concurrent affinity changes */
+	guard(raw_spinlock_irq)(&t->pi_lock);
+	guard(raw_spinlock)(&mm->mm_cid.lock);
+
+	if (!WARN_ON_ONCE(mm->mm_cid.users))
+		sched_mm_cid_add_first_user(t, mm);
 }
 
 static void mm_cid_work_fn(struct work_struct *work)
