Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050797;
	b=Tjrmm5cBdABRjHpMMWuiyF9aVyBZA8Nny4Zy7NjhLqm25q67rOBMja06oG4fubkqXlKS
	 MJ2iRYtYyz9rCX8JR1MT6OC9IThw4WdbB5yZszna0nK6m4XzILO7PoncgzJrzzbCtV7Ss
	 s6t7iyolr7whIT0uh3TeDyJJ1scSVmz/Zb4ts0pnyodRTv0WRfHjfIf6U7Y3o91G4Icur
	 fqvRNbAeX3GXxjL5qLxhJDxXv6dfTH5tfAuhhqQ5eui2dMX7i9FWxJsdGc8iVsCZ25eLw
	 /ahMoxXmULk5QwbqRRU8+Eve6Jm8Wb/v3Mn0fsek1pYOWPDuPO948/Lsf6SEeiHOBhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050797;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=P3Bg3J8nM18q7dLL0JZaEPtkMyIzpekqxYnfeU+jJXM=;
	b=113llEv9AbIxOtz8qfAV/oBRZM/h5sP2ypD0Haq1zA6XuCAGE1oRhLkYks8tfLbPzhSI
	 iPXFnDrKwRg0OhuFDcupIjj2gLsrqXjy5kQBQ3CM4ENusN1nPkjVvhw/WCKLnFVQYeKJ8
	 YMG9WDdbwk7F5lXCikkId6O6RP2bUCXOR58WhbtbCU3QRTOKCIaL28OQ+0K0re1s+Jz4D
	 S4FgKCaxIYuF/+NIximJmSShOy+qNmdY8+R0d0B0pBGdYmKi4J1dZ7rnScFEDTd5lXKCO
	 rcjdu27Qog/wyGF6dfJ0Qeu4ptdv5/F9kWXvQ+h2+9M7bOBjv8J+/3ECLBJN0SoU0rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByjcyjUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1BA606A31C;
	Mon, 30 Nov 2026 14:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByjcyjUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402031F00897;
	Mon, 30 Nov 2026 14:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050797;
	bh=P3Bg3J8nM18q7dLL0JZaEPtkMyIzpekqxYnfeU+jJXM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ByjcyjUEG7YQUs4kXEuxMuUtwxFwn4IZa9cmtjQsle2+ECOpkKpAR22B7FX7/9vZa
	 0z7SNqGkaFwN8VjMMdTZqUwcfcTYE7WzWUwOY+5tNk87A2+9m+Zj75CXlgEt3Pzmc1
	 UXvIygJfca2uFZVEMu4wcprijXU6US+3dHwlSxf7cqdYeBM4CeAeGw90AJldQoTW5H
	 e3YvByra4zOhUDpK850HofjmGaKEgw9DZE42q8GSEg8bnixAFAknezoxUNApnBJMMq
	 03+jMzWzQMMt6lpRVPiF/eQLljjwbHUEfIMaZYxCUQabLbvXZQcaJ7bnOuKTRbzFRc
	 dg//zTH3QMpaQ==
From: Thomas Gleixner <tglx@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 peterz@infradead.org, linux-kernel@vger.kernel.org, mingo@redhat.com,
 juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 paulmck@kernel.org, boqun@kernel.org, shuah@kernel.org, kees@kernel.org,
 viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
 oleg@redhat.com, bestswngs@gmail.com, xmei5@asu.edu,
 xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, Dominik
 Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and
 affinity
In-Reply-To: <awyrCYBrJS-CuBE8@gmail.com>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <87bj79s11m.ffs@fw13> <20261128192202.93895-1-kmehltretter@gmail.com>
 <875wxgshou.ffs@fw13> <8733sjs408.ffs@fw13> <awyrCYBrJS-CuBE8@gmail.com>
Date: Mon, 30 Nov 2026 15:59:53 +0100
Message-ID: <87ecc2qs9i.ffs@fw13>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sun, Nov 29 2026 at 23:54, Karl Mehltretter wrote:
> On Sun, Nov 29, 2026 at 10:48:39PM +0100, Thomas Gleixner wrote:
> vfork() and CLONE_VM without CLONE_THREAD breaks that assumption:
> de_thread() only terminates threads in the same thread group, not other
> tasks sharing the MM.
>
> When execve() fails in a CLONE_VM child before the MM switch,
> sched_mm_cid_cleanup_execve() modifies the shared MM locklessly while
> the parent's threads are still active. Allocation-failure injection on
> x86 KVM hits:
>
>   WARNING: kernel/sched/core.c:11198 at sched_mm_cid_after_execve+0x309/0x3a0

Groan. This MM sharing is a real pain...

> Could both hooks move into exec_mmap() instead?
>
> Leave the old MM after mm_exit_exec_release() and join the new one after
> mmap_read_unlock(). The only failures in between are killable lock
> waits, which require a pending SIGKILL, so the old MM never needs to be
> rejoined. This removes new_mm and sched_mm_cid_cleanup_execve(), and
> avoids holding the locks across irq_work_sync() and cancel_work_sync().

I thought about that and then discarded the idea because of your ptrace
overriding signal thing. My tired brain obviously did not see the
connection to SIGKILL. Thanks for pointing it out!

That makes the whole thing even simpler. Updated patch below.

Thanks,

        tglx
---
 fs/exec.c           |   13 ++++++++++---
 kernel/sched/core.c |   14 ++++++++------
 2 files changed, 18 insertions(+), 9 deletions(-)

--- a/fs/exec.c
+++ b/fs/exec.c
@@ -858,6 +858,15 @@ static int exec_mmap(struct linux_binprm
 	/* Clean up futexes and release the mm */
 	mm_exit_exec_release(tsk, old_mm);
 
+	/*
+	 * The below lock acquisitions can only fail due to a SIGKILL. In
+	 * that case the task will die and even PTRACE won't be able to
+	 * resurrect it. So this is the safest place to leave MM CID
+	 * management as there is no way that this will go back to user
+	 * space.
+	 */
+	sched_mm_cid_before_execve(current);
+
 	ret = down_write_killable(&tsk->signal->exec_update_lock);
 	if (ret)
 		return ret;
@@ -908,6 +917,7 @@ static int exec_mmap(struct linux_binprm
 	} else {
 		mmdrop_lazy_tlb(active_mm);
 	}
+	sched_mm_cid_after_execve(current);
 	futex_exec_done(tsk);
 	return 0;
 }
@@ -1853,7 +1863,6 @@ static int bprm_execve(struct linux_binp
 	 */
 	check_unsafe_exec(bprm);
 	current->in_execve = 1;
-	sched_mm_cid_before_execve(current);
 
 	sched_exec();
 
@@ -1866,7 +1875,6 @@ static int bprm_execve(struct linux_binp
 	if (retval < 0)
 		goto out;
 
-	sched_mm_cid_after_execve(current);
 	rseq_execve(current);
 	/* execve succeeded */
 	current->in_execve = 0;
@@ -1885,7 +1893,6 @@ static int bprm_execve(struct linux_binp
 	if (bprm->point_of_no_return && !fatal_signal_pending(current))
 		force_fatal_sig(SIGSEGV);
 
-	sched_mm_cid_after_execve(current);
 	rseq_force_update();
 	current->in_execve = 0;
 
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -11063,7 +11063,7 @@ static void sched_mm_cid_fork(struct tas
 		if (!mm->mm_cid.users) {
 			sched_mm_cid_add_user(t, mm);
 			t->mm_cid.cid = mm_get_cid(mm);
-			/* Required for execve() */
+			/* Required for execve() as the task is running */
 			pcp->cid = t->mm_cid.cid;
 			return;
 		}
@@ -11161,10 +11161,12 @@ void sched_mm_cid_exit(struct task_struc
 		}
 		/* Last user */
 		scoped_guard(raw_spinlock_irq, &mm->mm_cid.lock) {
-			/* Required across execve() */
-			if (t == current)
-				mm_cid_transit_to_task(t, this_cpu_ptr(mm->mm_cid.pcpu));
-			/* Ignore mode change. There is nothing to do. */
+			/*
+			 * Ignore mode change. There is nothing to do as the MM
+			 * is going away in the common case. A potential execve()
+			 * failure which requires to re-join the MM's MM CID
+			 * handles a stale transit in sched_mm_cid_after_execve().
+			 */
 			sched_mm_cid_remove_user(t);
 		}
 	}
@@ -11181,7 +11183,7 @@ void sched_mm_cid_exit(struct task_struc
 	cancel_work_sync(&mm->mm_cid.work);
 }
 
-/* Deactivate MM CID allocation across execve() */
+/* Deactivate MM CID allocation across execve() switching the MM */
 void sched_mm_cid_before_execve(struct task_struct *t)
 {
 	sched_mm_cid_exit(t);
