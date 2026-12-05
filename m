Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476364;
	b=sx8CTXUgFulcf/y1jw5vY7nRnFh8hbtl0Mo/rZ/9S0eUvyioeP453ZVZ//eZRxZdAvFi
	 RM/H+CYNrLALFry0SQgSX808KzlvCW7Xk+RZF4Qi0fAjfau9mfL488KTr/Md6/C7CfbER
	 P8py1E+jVTADQzn0zUSH6vcqaAPcmgNMSjiorOjiaIgZZEOw8Jb11j/Brg5QvM+NfiLoX
	 YUaIrwo2/emzywj6CnmhmmhZApJWmKkpslcaO7nHUF7V4MyOGmQB32WRbK4f5JNwvL2Uy
	 cgFWsA0oVfaD5iRw+IatjbvZiM9Ug82tsL3dnF6W6JC8do/ZHCy3GSRXl/SJXtmhPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476364;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=APkkjFh/oorYhaTqZOdWNo35Ysq14hrzI2Y9QfS/2oY=;
	b=uxI4R4n0eZYTAEECxcjfokWmm1n5NHFq4dd8wjAFjbmRHwv8O6DPcMHX1c6F7WLaOavE
	 5eHR85EkZyqJ3NGUx9MRlZLpjl17CQXKGeSdk2fOIhtyC9f5lQt0YzSx8eEmLzIZ1NjYH
	 ZCrvhue99dlXjXE/1LkjkBXTmg80qG17e99DNtwVYSH6onMK+Qbf8FqDSvTkqI43ke+9c
	 2JmX+/M1GicBd8gLNNDgV1MuMJp0iqGy6uJaNyfEpioxCZOcS3t9xt5QmiWNl9oel1K0w
	 yM1CKTCYBWTdT4j++LtG/DCboBIewt7GUwRMvF3B/GEjOq0YsHDwo+AaqIMrinrAxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcPLMX+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B41606A336
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 13:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcPLMX+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9AB1F00A12;
	Sat,  5 Dec 2026 13:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476364;
	bh=APkkjFh/oorYhaTqZOdWNo35Ysq14hrzI2Y9QfS/2oY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=DcPLMX+0seUCj9V1Oa7MGlK7JR4kapRminzDU/Exw3xrX1keiu/pp1JcuqB1if7dD
	 CDVL+2LEIwzfKzq0qA+LFZgIPdqL50bnbalEuqqk8w/ldW2TVllbM4xxZ1DBxRb5ga
	 ICXdc8xlk/NUtC1xibDRzXs0/efTWoaMHolmsiO31KQl32OpggVOEdrkS9WI5zGbtd
	 CMXvPWGheL7TzzJ/nvCoJ7KCInFH2Z0xo23VckT5LZxhaIlyGT5lQxvVPvZ1vqU+B4
	 f7JcS8/FgeApVjsa/3hyxTpH4T7q8kvo8cwwU1QyQ424qRva1EWWH2qdUWacVf71/a
	 nkoT9WaHcoomQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 8D0AD780043;
	Sat,  5 Dec 2026 08:12:42 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:12:42 -0500
X-ME-Sender: <xms:yg0Ua1IjE5fJvM7y2mcpXIw6TP46Yhl1c4b61MIipnLc6XG64MFrNQ>
    <xme:yg0Ua7-JCAzLG0W6RAy_2v7Lm-mlBk8ESmEFMloSG4Vm3kXyCDVKoyy_qF4oG_gFd
    LOSjgPhDPrkmMHo1HJpF7DxmN2VoraRzrqj-yUciZVnvyOVhnfuci_h>
X-ME-Proxy-Cause: dmFkZTGFXPEuTh8OfzYWlpgNU666EqVdWej0dwx/sai8uj8Y5yvDTR3eEPjOvYWwiYOsQU
    +0EfldFR/VqbU4vitKwXiHflJUtl2OqgS17NDIMSoGbdyCoWe0bDU8/M2+bAA9kAojSH30
    IBUFTNIzoUWUVra8LMr6cGXlcXnfQvyKiLcbC4E9NEaZuFgUcPLWpRHZ4dPcnyY2zy8tAm
    vU4elHb3IHeP3Wddg0hxkcFAScvVDMsUAhqqNNYI2jHD5hJeym+fDjyYGCJvOmqHuRbgaC
    EyCxWxoapG62XCTbDEAke6AxZVgmFjoilrvoShF5lNFwNzCcf2AoNQ5C/aiTF0Iir+yQF3
    5dDRvVh2wE4O62NAvhP9NdCWYNN9vOQGtj8I4wPw89VrqqCDzsf36UwYamaHEeDFwMF3MX
    oa6JnF2OS/Q9StkM1yH+rBt39Cgtax7xraG6VSVl+Csyeth0LI5lYUole3WB/+F185dSfo
    OMFPoM0hO60/JEUm44okLC+ALgSGRTxFMP0enzAO0+wFJIQa8CrXmyEpCXWg8z00FaWYui
    ml04gHjxXxmLkDNuY9hTbugdqL29UFSnj1o7QOMfcYKybri/HU5MaI+Rcn/2cTLS4GmEdD
    itLT8f0IswJcwMlY+DHQ+FRZRH2KYdCeV3mVpuM8n2Guq/g2Q+JH0vzsEnVg
X-ME-Proxy: <xmx:yg0Ua0sBlgkwjxmpj3a0TRLWhlzbMRdA4RBwiH-Fzirpef_fqqOapA>
    <xmx:yg0Ua6ReP2xREqpBg_UfXuhxetx96AXmHw1VH_Jj2zcLkRbZr3meFA>
    <xmx:yg0Ua2teB39i6cqs02bgtlMgQPrHz8p47CG5KkdFlRGcFfCwcl6Ehg>
    <xmx:yg0UawyLDlR95dJCNAHcT8yjEs2OhJD8e7ZfqTYkk4QnnXyr9QZEbw>
    <xmx:yg0Ua93z-847LI8Xm6gNUowErqCZjA31t2ebIn-AO_-M3u1BxR8pmX6T>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 5CFDBF60088; Sat,  5 Dec 2026 08:12:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:12:22 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-4-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 3/8] exit: reset a released task's parent and leader
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

release_task() causes a use-after-free in BPF programs if a released task
outlives its parent or group leader.

real_parent, parent and group_leader are never updated after
release_task(), but BPF programs can dereference them without a
pid_alive() check:

    release_task(p)
    release_task(p->group_leader)    /* freed after a grace period */

    BPF program with a reference on p:
      p->group_leader->pid           /* use-after-free */

The fix used here is to let release_task() reset the parents to init_task
and group_leader to the task itself.

A lockless walk up the parents can now end early, at a task that is being
released. A BPF LSM program that denies something to all descendants of a
process can then miss one, and Yama can wrongly refuse a ptrace attach.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 include/linux/sched/task.h | 11 +++++++++++
 kernel/exit.c              |  1 +
 2 files changed, 12 insertions(+)

diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
index 90ed5bc3c7afe..b30a66748af2c 100644
--- a/include/linux/sched/task.h
+++ b/include/linux/sched/task.h
@@ -80,6 +80,17 @@ extern void fork_init(void);
 
 extern void release_task(struct task_struct * p);
 
+/*
+ * Nobody updates these pointers if @p isn't in the process tree, but BPF
+ * programs can still follow them. So don't leave any that can go stale.
+ */
+static inline void reset_parent_and_leader(struct task_struct *p)
+{
+	RCU_INIT_POINTER(p->real_parent, &init_task);
+	RCU_INIT_POINTER(p->parent, &init_task);
+	WRITE_ONCE(p->group_leader, p);
+}
+
 extern int copy_thread(struct task_struct *, const struct kernel_clone_args *);
 
 extern void flush_thread(void);
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804a..8a5985821e17d 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -288,6 +288,7 @@ void release_task(struct task_struct *p)
 			leader->exit_state = EXIT_DEAD;
 	}
 
+	reset_parent_and_leader(p);
 	write_unlock_irq(&tasklist_lock);
 	proc_flush_pid(thread_pid);
 	put_pid(thread_pid);

