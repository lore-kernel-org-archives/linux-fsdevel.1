Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592599;
	b=hrkMitkZBa1Lh5czt7IPKbZzST2QcGPKr3sSXY5DcoEKf1lGIALhura454Savxfigniu
	 a3Epbg4iKUntDzVxoIygdCZhppMFGai408B43ehcr8yljEVLhumxvbSsuz2ap+2oc13fc
	 9kjSP/d5TJUyt+xpb/EtohbDyy19wVqvyXwI1OmGQ9ppCeQcF5KcFlTfncvdkUzbbAeEC
	 hBjsTLRB0HO+2Cnl4Jno3fPTuMjNTY9ddCp/MuNf1IBsXOkAY4d0ASxR99HSKapeub2gJ
	 OJYZHwTgc9OFeGizdWXiS8xVtA4bi7CN1wZirgtPhZOQg9+3WC0AaJdJOdigpVHKBYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592599;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F6mbLwr4pqekxWy44VsZoSwScfYB1851T1qRe+l1p3k=;
	b=igygaQa1R4mU96BtHYZ4vp3W6tpv4OnUbC2PywK8sw7oPwv3lHQco/t31WkMVSwnm5Mz
	 SeAC/lBrKsy23r35z15mFR1NlSChYSFJAa79AYJeh9nw/wq4ewOZzCjM1QAJ27SXnuY7H
	 4tJC/Y2LmSEHEdFrICiyGIyT90EPwL8VmM/WAzWodvwqaV/vj/ubGyOnSgZqcG6rwRfmT
	 09aviPAOELKdQ3eeIz9aAIba03gegfE7vywwTIMquG0YJJ+mRN+/X64BGTMDfPTVQTgPJ
	 Pf2cjy9fJt2zmooyKhendPxrAC8AQFnUcTE8zp7hF0egfZ58AE4nfnuXb2o3A4u8IiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBeEbd2f;
	arc=none smtp.remote-ip=95.215.58.209
Received: from out-209.mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C510606A68B
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 01:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C510606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBeEbd2f
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=v6g4a0gCgM7arAjW6th8NcUSxe2Y48QW8QLaILyTKhU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798592596; v=1; x=1799197396;
 b=gBeEbd2fNd971dSm4f8cyJcehHHbuXD7YH+Jw+GVckqJplcIGvPcba4hU5givMgXJGfn2vtl
 +0HrJCIdJOAk6pjVni3wnJytHRF7ZnNg0yq9sH5T/muOzaR2iZ3kfa+e+TkeJWN9+iCg3TcMiE6
 PMzUtAi9fJOvPyRF91CzRj88=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 834b218a486b907f;
	Wed, 30 Dec 2026 01:03:16 +0000
X-Mizu-Trace-ID: 834b218a486b907f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 01:03:17 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: 1850029304@qq.com
CC: alexander@mihalicyn.com, brauner@kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, ptikhomirov@virtuozzo.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_nsproxy=3A_fix_pidfd_setns=28=29?=
 =?US-ASCII?Q?_TOCTOU_between_access_check_and_snapshot?=
In-Reply-To: <tencent_E21C57DD858C7ED1CF68B799923239DFF107@qq.com>
Message-ID: <15C1939C-5881-453C-94C9-A8993EE924BF@linux.dev>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 28 December 2026 09:43:17 GMT, Syh-Xiong <1850029304@qq.com> wrote:
>validate_nsset() checks access to the target task with
>ptrace_may_access() and then snapshots the target's nsproxy and
>credential user namespace. These operations are not atomic:
>
>- ptrace_may_access() only holds task_lock() for the duration of the
>  check. The target task can concurrently exec(), setns(), unshare(),
>  change credentials, or transition its LSM credentials between the
>  check and the snapshot.
>- nsproxy is sampled under task_lock(), while cred->user_ns is read
>  afterwards under RCU only. Credentials and nsproxy can change
>  independently, so the resulting namespace set may combine state from
>  different points in time.
>- pid_task(pid, PIDTYPE_PID) can return a different task if a non-leader
>  thread executes and takes over the thread-group PID in de_thread().
>
>As a result, the state checked by ptrace_may_access() may differ from
>the state whose namespaces are installed, and by the time commit_nsset()
>runs the target may have changed again. The active pid namespace is
>fixed for a live task (setns()/unshare() with CLONE_NEWPID only update
>nsproxy->pid_ns_for_children); get_pid_ns() is only needed to keep it
>alive during validation.
>
>Fix this by pinning the target's cred and nsproxy before the access
>check, deriving user_ns from the pinned cred, and verifying after
>ptrace_may_access() that the pinned objects are still the current state
>of the task and that @pid still resolves to @tsk. The pinned objects are
>immutable and cannot be recycled while references are held, so pointer
>identity proves that the check and the installation refer to the same
>task state. If a concurrent change is detected, fail with -EAGAIN so
>callers can retry against the new state.

Looks good, cheers

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>
>Fixes: 303cc571d107 ("nsproxy: attach to namespaces via pidfds")
>Signed-off-by: Syh-Xiong <1850029304@qq.com>
>---
> kernel/nsproxy.c | 40 ++++++++++++++++++++++++++++++----------
> 1 file changed, 30 insertions(+), 10 deletions(-)
>
>diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
>index 2dcf105e8ee2..117cb596e600 100644
>--- a/kernel/nsproxy.c
>+++ b/kernel/nsproxy.c
>@@ -14,6 +14,7 @@
> #include <linux/nsproxy.h>
> #include <linux/ns/ns_common_types.h>
> #include <linux/init_task.h>
>+#include <linux/cred.h>
> #include <linux/mnt_namespace.h>
> #include <linux/utsname.h>
> #include <linux/pid_namespace.h>
>@@ -409,6 +410,7 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
> 	struct pid_namespace *pid_ns = NULL;
> 	struct nsproxy *nsp;
> 	struct task_struct *tsk;
>+	const struct cred *cred;
> 
> 	/* Take a "snapshot" of the target task's namespaces. */
> 	rcu_read_lock();
>@@ -418,11 +420,6 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
> 		return -ESRCH;
> 	}
> 
>-	if (!ptrace_may_access(tsk, PTRACE_MODE_READ_REALCREDS)) {
>-		rcu_read_unlock();
>-		return -EPERM;
>-	}
>-
> 	task_lock(tsk);
> 	nsp = tsk->nsproxy;
> 	if (nsp)
>@@ -433,13 +430,14 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
> 		return -ESRCH;
> 	}
> 
>+	cred = get_task_cred(tsk);
>+
> #ifdef CONFIG_PID_NS
> 	if (flags & CLONE_NEWPID) {
> 		pid_ns = task_active_pid_ns(tsk);
> 		if (unlikely(!pid_ns)) {
>-			rcu_read_unlock();
> 			ret = -ESRCH;
>-			goto out;
>+			goto out_unlock;
> 		}
> 		get_pid_ns(pid_ns);
> 	}
>@@ -447,8 +445,26 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
> 
> #ifdef CONFIG_USER_NS
> 	if (flags & CLONE_NEWUSER)
>-		user_ns = get_user_ns(__task_cred(tsk)->user_ns);
>+		user_ns = get_user_ns(cred->user_ns);
> #endif
>+	if (!ptrace_may_access(tsk, PTRACE_MODE_READ_REALCREDS)) {
>+		ret = -EPERM;
>+		goto out_unlock;
>+	}
>+
>+	task_lock(tsk);
>+	if (tsk->nsproxy != nsp) {
>+		task_unlock(tsk);
>+		ret = -EAGAIN;
>+		goto out_unlock;
>+	}
>+	task_unlock(tsk);
>+
>+	if (pid_task(pid, PIDTYPE_PID) != tsk ||
>+	    __task_cred(tsk) != cred) {
>+		ret = -EAGAIN;
>+		goto out_unlock;
>+	}
> 	rcu_read_unlock();
> 
> 	/*
>@@ -522,11 +538,15 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
> out:
> 	if (pid_ns)
> 		put_pid_ns(pid_ns);
>-	if (nsp)
>-		put_nsproxy(nsp);
>+	put_nsproxy(nsp);
>+	put_cred(cred);
> 	put_user_ns(user_ns);
> 
> 	return ret;
>+
>+out_unlock:
>+	rcu_read_unlock();
>+	goto out;
> }
> 
> /*
>

--- Thanks!
