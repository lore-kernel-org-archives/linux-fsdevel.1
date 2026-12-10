Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914424;
	b=M++pKgTvvYIxNeEqAxlI23JjMJRZJXn750t9HJOfPF8BGd0YBfjQ9Hh5QoaRrRnA4Mek
	 qgosYqfHmwRkhOUHVAQiUfnOg1chzer4JAC3uqs+E6LsZtgzip3qCblARBH7rqh19ZATg
	 gbcd1rRrS2PsVNFg3lrn6QPgWJXUIL6l/HHI/Lpb5gyxRacX2/KSFEMfkwqieONpcFOhI
	 UWwgbJiljmkyf9UkZt18wDO77CqRYYnD/urhpc8zSdiocC6xqyWsm65Dq/FrCI4YWIshA
	 ji66SYp4/Q6facM2DyvqI3tiavzSa8GgRx9EqwG59Y+t/jezvnCt8TS+1EEiKn9X58A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914424;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oq/DHlvfVx/OPr8IEgcXWiKNooYQlvo65ugCBHSCNgo=;
	b=FGJTQOg8V8ABTVrxSTnt7mVUuOL2Eq8E9aWuuUx0mW7i20lupPREK9QwjL3T2pso+XsL
	 6v47APO5zsrKCJYLjrlSqMsnd3z06W6ncFpI/wRq3WMlu9WKUMI3mBxq7A6nEWFJVP6d7
	 4cocZZ33lgtm7CHsnrF78roBORUnpnskKz42Gn7U7vQgq72QMKOoy4MmDBSqR5szIhJNM
	 wymMKqCTlmcBlvDCYPdMjryBiecDg+GHdcGJpdX9hgi0sykSrjiVf0rP4WHgJx+8g77Rh
	 l2JK4UenH1Hl4r+4+QEGXNIxiAIa761rfY5KbVjcOGFhS3JMTnGaB/Dmp/twYp+irYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=vK5x2u8y;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC77606A31A;
	Thu, 10 Dec 2026 14:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=vK5x2u8y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Oq/DHlvfVx/OPr8IEgcXWiKNooYQlvo65ugCBHSCNgo=;
  b=vK5x2u8yU8HCVTiYXv5Va+yFJYc1NjOSHMz3RXaTEtxg9Kc+/UxM7dDc
   TwnzxAu0sOqzrv/Mgi6Q2xMyx11QsFSB6iV8C2pm2fPt39kTKWuy82zsN
   td0f2H/L7Lyz/ksnqf8I7halAyCLGrTpEn2ANg5l2RTaWBfJs6oKQ2jWM
   I=;
X-CSE-ConnectionGUID: GHkqZpGdQJKA0PmNnPQYrg==
X-CSE-MsgGUID: UJ1uAtLCSaC6QBlPU09vbw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,90,1794870000"; 
   d="scan'208";a="309907069"
Received: from nr-lil-536.grid5000.fr (HELO gros-12.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:53:33 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Kees Cook <kees@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Jann Horn <jannh@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jaime Saguillo Revilla <jaime.saguillo@gmail.com>,
	Jinliang Zheng <alexjlzheng@tencent.com>,
	Juergen Gross <jgross@suse.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Hongyan Xia <hongyan.xia@transsion.com>,
	Marco Elver <elver@google.com>,
	NeilBrown <neil@brown.name>,
	"Cen Zhang (Microsoft)" <blbllhy@gmail.com>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Thomas Gleixner <tglx@kernel.org>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	Deepak Gupta <debug@rivosinc.com>,
	linux-alpha@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sched/cputime: Adjust children's user/system cputime after accumulation
Date: Thu, 10 Dec 2026 15:52:19 +0100
Message-Id: <20261210145232.362843-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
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

cputime_adjust() splits the scheduler runtime into user and system
cputime based on the ratio of the accounted user and system times. For
children's times, the kernel adds up the adjusted values.

Short-lived children may exit without receiving any accounting ticks. In
this case, cputime_adjust() attributes their entire runtime to user
time. This biases the accumulated children's times.

Accumulate the raw times and runtime of the reaped children, and adjust
their sum when it is read. This reduces the bias of user time from
short-lived children.

To measure the effect, I ran UnixBench (spawn and shell1) and the GNU
coreutils 9.5 test suite ("make -j1 check-TESTS") on tmpfs in a QEMU/KVM
guest. The workloads ran on a vCPU with tick-based accounting in an
isolated cgroup v2 cpuset partition. UnixBench throughput is in loops
per second (lps) for spawn and loops per minute (lpm) for shell1. For
coreutils, the last column is the wall time of the test suite. The table
shows the mean of five runs.

                    GNU time        cgroup v2 cpu.stat
Workload  Kernel    user      sys      user    system   Throughput/Wall
spawn     Before  20.57s    8.97s     3.46s    26.10s         13054 lps
          Patch    3.41s   26.15s     3.42s    26.15s         12967 lps
shell1    Before  44.60s   15.30s    26.76s    33.16s         13338 lpm
          Patch   26.50s   33.39s    26.52s    33.40s         13284 lpm
coreutils Before  31.89s   19.48s    19.78s    32.58s            87.92s
          Patch   19.52s   32.20s    19.82s    32.89s            88.54s

In GNU time, user+sys is about the same on both kernels. Before the
patch, much of the system time is counted as user time. With the patch,
GNU time matches cgroup v2.

This issue was found with the help of verification and random testing. I
used coding agents to help write this patch.

Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
I build-tested the arch/alpha part and fs/binfmt_elf_fdpic.c (on arm,
with CONFIG_BINFMT_ELF_FDPIC=y).
---
 arch/alpha/kernel/osf_sys.c   |  5 +++--
 fs/binfmt_elf.c               |  7 +++++--
 fs/binfmt_elf_fdpic.c         |  7 +++++--
 fs/proc/array.c               |  6 ++++--
 include/linux/sched/cputime.h |  1 +
 include/linux/sched/signal.h  |  5 +++--
 kernel/exit.c                 | 12 +++++++-----
 kernel/fork.c                 |  1 +
 kernel/sched/cputime.c        | 14 ++++++++++++++
 kernel/sys.c                  |  9 +++++----
 10 files changed, 48 insertions(+), 19 deletions(-)

diff --git a/arch/alpha/kernel/osf_sys.c b/arch/alpha/kernel/osf_sys.c
index 61d806176213..b101a1fee3c5 100644
--- a/arch/alpha/kernel/osf_sys.c
+++ b/arch/alpha/kernel/osf_sys.c
@@ -1083,8 +1083,9 @@ SYSCALL_DEFINE2(osf_getrusage, int, who, struct rusage32 __user *, ru)
 		r.ru_majflt = current->maj_flt;
 		break;
 	case RUSAGE_CHILDREN:
-		utime_jiffies = nsecs_to_jiffies(current->signal->cutime);
-		stime_jiffies = nsecs_to_jiffies(current->signal->cstime);
+		children_cputime_adjusted(current->signal, &utime, &stime);
+		utime_jiffies = nsecs_to_jiffies(utime);
+		stime_jiffies = nsecs_to_jiffies(stime);
 		jiffies_to_timeval32(utime_jiffies, &r.ru_utime);
 		jiffies_to_timeval32(stime_jiffies, &r.ru_stime);
 		r.ru_minflt = current->signal->cmin_flt;
diff --git a/fs/binfmt_elf.c b/fs/binfmt_elf.c
index bf7f8f47548d..6bcceb0643ff 100644
--- a/fs/binfmt_elf.c
+++ b/fs/binfmt_elf.c
@@ -1483,6 +1483,8 @@ static void __fill_note(struct memelfnote *note, const char *name, int type,
 static void fill_prstatus(struct elf_prstatus_common *prstatus,
 		struct task_struct *p, long signr)
 {
+	u64 cutime, cstime;
+
 	prstatus->pr_info.si_signo = prstatus->pr_cursig = signr;
 	prstatus->pr_sigpend = p->pending.signal.sig[0];
 	prstatus->pr_sighold = p->blocked.sig[0];
@@ -1510,8 +1512,9 @@ static void fill_prstatus(struct elf_prstatus_common *prstatus,
 		prstatus->pr_stime = ns_to_kernel_old_timeval(stime);
 	}
 
-	prstatus->pr_cutime = ns_to_kernel_old_timeval(p->signal->cutime);
-	prstatus->pr_cstime = ns_to_kernel_old_timeval(p->signal->cstime);
+	children_cputime_adjusted(p->signal, &cutime, &cstime);
+	prstatus->pr_cutime = ns_to_kernel_old_timeval(cutime);
+	prstatus->pr_cstime = ns_to_kernel_old_timeval(cstime);
 }
 
 static int fill_psinfo(struct elf_prpsinfo *psinfo, struct task_struct *p,
diff --git a/fs/binfmt_elf_fdpic.c b/fs/binfmt_elf_fdpic.c
index d3872169f55e..5ded69ab6fd7 100644
--- a/fs/binfmt_elf_fdpic.c
+++ b/fs/binfmt_elf_fdpic.c
@@ -1306,6 +1306,8 @@ static inline void __fill_note(struct memelfnote *note, const char *name, int ty
 static void fill_prstatus(struct elf_prstatus_common *prstatus,
 			  struct task_struct *p, long signr)
 {
+	u64 cutime, cstime;
+
 	prstatus->pr_info.si_signo = prstatus->pr_cursig = signr;
 	prstatus->pr_sigpend = p->pending.signal.sig[0];
 	prstatus->pr_sighold = p->blocked.sig[0];
@@ -1332,8 +1334,9 @@ static void fill_prstatus(struct elf_prstatus_common *prstatus,
 		prstatus->pr_utime = ns_to_kernel_old_timeval(utime);
 		prstatus->pr_stime = ns_to_kernel_old_timeval(stime);
 	}
-	prstatus->pr_cutime = ns_to_kernel_old_timeval(p->signal->cutime);
-	prstatus->pr_cstime = ns_to_kernel_old_timeval(p->signal->cstime);
+	children_cputime_adjusted(p->signal, &cutime, &cstime);
+	prstatus->pr_cutime = ns_to_kernel_old_timeval(cutime);
+	prstatus->pr_cstime = ns_to_kernel_old_timeval(cstime);
 }
 
 static int fill_psinfo(struct elf_prpsinfo *psinfo, struct task_struct *p,
diff --git a/fs/proc/array.c b/fs/proc/array.c
index f6f75d206762..0c241588a948 100644
--- a/fs/proc/array.c
+++ b/fs/proc/array.c
@@ -478,6 +478,7 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 	unsigned long long start_time;
 	unsigned long cmin_flt, cmaj_flt, min_flt, maj_flt;
 	u64 cutime, cstime, cgtime, utime, stime, gtime;
+	struct task_cputime children;
 	unsigned long rsslim = 0;
 	unsigned long flags;
 	int exit_code = task->exit_code;
@@ -547,8 +548,7 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 		scoped_seqlock_read (&sig->stats_lock, ss_lock_irqsave) {
 			cmin_flt = sig->cmin_flt;
 			cmaj_flt = sig->cmaj_flt;
-			cutime = sig->cutime;
-			cstime = sig->cstime;
+			children = sig->ccputime;
 			cgtime = sig->cgtime;
 
 			if (whole) {
@@ -567,6 +567,8 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 		}
 	}
 
+	cputime_adjust(&children, &sig->cprev_cputime, &cutime, &cstime);
+
 	if (whole) {
 		thread_group_cputime_adjusted(task, &utime, &stime);
 	} else {
diff --git a/include/linux/sched/cputime.h b/include/linux/sched/cputime.h
index 694126411dfe..b0fc5e9d9aa7 100644
--- a/include/linux/sched/cputime.h
+++ b/include/linux/sched/cputime.h
@@ -47,6 +47,7 @@ static inline void task_cputime_scaled(struct task_struct *t,
 
 extern void task_cputime_adjusted(struct task_struct *p, u64 *ut, u64 *st);
 extern void thread_group_cputime_adjusted(struct task_struct *p, u64 *ut, u64 *st);
+extern void children_cputime_adjusted(struct signal_struct *sig, u64 *ut, u64 *st);
 extern void cputime_adjust(struct task_cputime *curr, struct prev_cputime *prev,
 			   u64 *ut, u64 *st);
 
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..c0fea347818c 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -188,10 +188,11 @@ struct signal_struct {
 	 * in __exit_signal, except for the group leader.
 	 */
 	seqlock_t stats_lock;
-	u64 utime, stime, cutime, cstime;
+	u64 utime, stime;
 	u64 gtime;
 	u64 cgtime;
-	struct prev_cputime prev_cputime;
+	struct task_cputime ccputime;
+	struct prev_cputime prev_cputime, cprev_cputime;
 	unsigned long nvcsw, nivcsw, cnvcsw, cnivcsw;
 	unsigned long min_flt, maj_flt, cmin_flt, cmaj_flt;
 	unsigned long inblock, oublock, cinblock, coublock;
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..dcdaa60c5637 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -1216,7 +1216,7 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 		struct signal_struct *sig = p->signal;
 		struct signal_struct *psig = current->signal;
 		unsigned long maxrss;
-		u64 tgutime, tgstime;
+		struct task_cputime tg;
 
 		/*
 		 * The resource counters for the group leader are in its
@@ -1232,14 +1232,16 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 		 * psig->stats_lock also protects us from our sub-threads
 		 * which can reap other children at the same time.
 		 *
-		 * We use thread_group_cputime_adjusted() to get times for
+		 * We use thread_group_cputime() to get raw times for
 		 * the thread group, which consolidates times for all threads
 		 * in the group including the group leader.
 		 */
-		thread_group_cputime_adjusted(p, &tgutime, &tgstime);
+		thread_group_cputime(p, &tg);
 		write_seqlock_irq(&psig->stats_lock);
-		psig->cutime += tgutime + sig->cutime;
-		psig->cstime += tgstime + sig->cstime;
+		psig->ccputime.utime += tg.utime + sig->ccputime.utime;
+		psig->ccputime.stime += tg.stime + sig->ccputime.stime;
+		psig->ccputime.sum_exec_runtime +=
+			tg.sum_exec_runtime + sig->ccputime.sum_exec_runtime;
 		psig->cgtime += task_gtime(p) + sig->gtime + sig->cgtime;
 		psig->cmin_flt +=
 			p->min_flt + sig->min_flt + sig->cmin_flt;
diff --git a/kernel/fork.c b/kernel/fork.c
index 5efceb8d58a7..6c812026bb16 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1780,6 +1780,7 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
 	INIT_HLIST_HEAD(&sig->multiprocess);
 	seqlock_init(&sig->stats_lock);
 	prev_cputime_init(&sig->prev_cputime);
+	prev_cputime_init(&sig->cprev_cputime);
 
 #ifdef CONFIG_POSIX_TIMERS
 	INIT_HLIST_HEAD(&sig->posix_timers);
diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..9b41f12d3176 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -860,6 +860,20 @@ void thread_group_cputime_adjusted(struct task_struct *p, u64 *ut, u64 *st)
 }
 #endif /* !CONFIG_VIRT_CPU_ACCOUNTING_NATIVE */
 
+/* Adjust the raw sum of the reaped children's times when it is read. */
+void children_cputime_adjusted(struct signal_struct *sig, u64 *ut, u64 *st)
+{
+	struct task_cputime cputime;
+	unsigned int seq;
+
+	do {
+		seq = read_seqbegin(&sig->stats_lock);
+		cputime = sig->ccputime;
+	} while (read_seqretry(&sig->stats_lock, seq));
+
+	cputime_adjust(&cputime, &sig->cprev_cputime, ut, st);
+}
+
 #ifdef CONFIG_VIRT_CPU_ACCOUNTING_GEN
 static u64 vtime_delta(struct vtime *vtime)
 {
diff --git a/kernel/sys.c b/kernel/sys.c
index 755bfa5ccd92..f8b887f55b11 100644
--- a/kernel/sys.c
+++ b/kernel/sys.c
@@ -1053,8 +1053,7 @@ static void do_sys_times(struct tms *tms)
 	u64 tgutime, tgstime, cutime, cstime;
 
 	thread_group_cputime_adjusted(current, &tgutime, &tgstime);
-	cutime = current->signal->cutime;
-	cstime = current->signal->cstime;
+	children_cputime_adjusted(current->signal, &cutime, &cstime);
 	tms->tms_utime = nsec_to_clock_t(tgutime);
 	tms->tms_stime = nsec_to_clock_t(tgstime);
 	tms->tms_cutime = nsec_to_clock_t(cutime);
@@ -1854,6 +1853,7 @@ void getrusage(struct task_struct *p, int who, struct rusage *r)
 	unsigned long maxrss;
 	struct mm_struct *mm;
 	struct signal_struct *sig = p->signal;
+	struct task_cputime children;
 	unsigned int seq = 0;
 
 retry:
@@ -1873,8 +1873,7 @@ void getrusage(struct task_struct *p, int who, struct rusage *r)
 	switch (who) {
 	case RUSAGE_BOTH:
 	case RUSAGE_CHILDREN:
-		utime = sig->cutime;
-		stime = sig->cstime;
+		children = sig->ccputime;
 		r->ru_nvcsw = sig->cnvcsw;
 		r->ru_nivcsw = sig->cnivcsw;
 		r->ru_minflt = sig->cmin_flt;
@@ -1914,6 +1913,8 @@ void getrusage(struct task_struct *p, int who, struct rusage *r)
 	}
 	done_seqretry_irqrestore(&sig->stats_lock, seq, flags);
 
+	if (who == RUSAGE_CHILDREN || who == RUSAGE_BOTH)
+		cputime_adjust(&children, &sig->cprev_cputime, &utime, &stime);
 	if (who == RUSAGE_CHILDREN)
 		goto out_children;
 
-- 
2.34.1

