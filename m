Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451009;
	b=luXkyKlWdLZPaFGgEQKE9SJLVfo9YCTndEsGLFUIIvE/YZz0Dd8/+bdjRgHa6sgl3fy4
	 7HLzShTIIbch1EFuQBT2LI/VC0PwbO2DrOapEAkYWEYGizkL1sh4/xIjYKKIti/sCLHTp
	 oR5cJ3JKUU1Kcnb/Nl1NYfyBZOTuhwtNPtDQvkZWE30LbRlRn4IvKK7ytCFu1rKPabHzi
	 f0eU7SMPq7rM10TN/WMbW3J2iXYEuuNIWoQUb247nKS4xiTr1CbkLwWpzBu9mtnHpiYqn
	 VceTU7t/4eMEQwm1XWmf8cg4tlk9pKA/fU6dGORPWMyg+z3A7u+gHVazJfpWmSmCdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451009;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3xWINit0Wl+WN/OLOW2VKCn0ThIjooHVhvujGCsn4iM=;
	b=KtTBMe+U0HjBH3M1h0ciz3eLb3/OCUzDo8cbVuAzeWclTlRXwN9s3Tqpp3AsB7AErGvs
	 k0JCeZpqbla3Wa0dl1UhkS+YcXXiAa9l1uisW08YbIgj9j7L+za7ncuJThQdkZi7Nlxy1
	 V8lFVcBHFEA4CwPksQs8V+OJEjDUpnTa+0B8tqkGTUFBntGGD38nNdL3LRZASKXXBiQpY
	 GiKoTjIIIq6r+GBCADbyORuWTb8j5apiaka/UzvaHorrdnu8ewPEapwij80nd4ySLj4zE
	 96uFFfYuvu/4BLl3Uu1QV/Dn37fsXLfXwqfEybdlwc/eluRgaSoE7bSW1jBZC+kBWJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=M67wAdHG;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217A4606A31F;
	Mon, 28 Dec 2026 09:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=M67wAdHG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798451003; bh=3xWINit0Wl+WN/OLOW2VKCn0ThIjooHVhvujGCsn4iM=;
	h=From:To:Cc:Subject:Date;
	b=M67wAdHGhWmfqwew27eD6efNWKgh7Kv750T9exGrBjmSCsCbiJhF379HS1GF9zc9f
	 teP6K4JLSwdRIt2+9a2HTmacAQxEAzf0hE40GE/j7via9TIA2Iudboqryfx7amdIhk
	 bvTY19e6WNAF+uBCUwUz44/niPVwJitslF7ECDI8=
Received: from server36.. ([2001:da8:b000:6213:fa3e:acc2:1112:d8e8])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id AD42C234; Mon, 28 Dec 2026 17:43:20 +0800
X-QQ-mid: xmsmtpt1798451000twmp6kavj
Message-ID: <tencent_E21C57DD858C7ED1CF68B799923239DFF107@qq.com>
X-QQ-XMAILINFO: Npb+f4q7yCDRhKv1OSG0j8emqbnhg5smxD/4GGNZQvgk+INYuq+tbK+rqgCUGf
	 4O3xAZUezxkUsWRCcfoWqDvgLqYgC5hmjDAZxXFvk1OE2MYMwMYRylbtP6vLUZ6wa/0DVHL5bblO
	 l+tCga7rDr4NU13GqWZgJBFFSaZ/YjISPZcS4VXopiqUsoLIwqZ5V7OfMIeT5kYA0WPSXolsimKk
	 Kkgjc0sBY9MimTNzktpcVAbnM+YmHyAUBdNOmxZBtzUESaS+ZcDi3lHKpluEdq5bSSxVSwmnRZk6
	 CBx+Pbtnzi8CHLo44hGf26CF/637ZpHwxzdCr8HotcgEf0Pp739pK9x0d9ecEtI8UonIva0M/gr3
	 Aoct0/I50QZyd4plva1iRtcYf4tVt2Zb9/nMtx8syB4ea3wjQbaSMYxIOXj7hVkQYyBuAIp3aIhP
	 Rklg347iKyo1moIhcU33nVeBCgwex7X+TSDyhSiQ0D7JyrX/OkLyer8H68Q8dFoBCKkVmnR6qTIF
	 WuuaA9mkMm3qudPQklrv96tyOu9r2Lw7JPDRdSVgqgJE2t4O9RVfLURLiDuQfHarPvRR34cQ1j9H
	 woOqBLyqGancyrqX6c17pFCeJtM/rjsy3UuHoSX079hejjVAIwQkmrlOHk8LkByvihiu1iIK8gIH
	 FO8ZsA28bA4rxD1SX6A9AF4Ah+QDR57vl/HkEB6JUFo9nhUnkB8yB18c1g/WgInwM3kUkOwyQED5
	 rOD6OzmgeOi1HnRP52BsYcOR9mNKM2TLP0zKmTdzHFE1ycwjRc/MBhhTpy9K4vT62vOkfMu07Ka+
	 92qjO3t19dIFicnIhHxKi5fJkchlA6TbqWBCi94mOIEimIns2YSSkB6ZAJjHJ8YCo7r7NP6tIQok
	 7HnvD4gfk/Dc11WyMEa9a5PYiw+257hYM2GSasmbJq5Z1Gvi5/ydltFsLB4UqvEWTCbNBoLkF1Zc
	 zY8yitoVg6qV1UJXGHY6muEX0wlM1KzqS7cO4fqKuWDRhbUaA1tJ+se936sH3L9WVHT48bvTMJMA
	 mBVoaDisbMXTLWzlkzWXnxa9609AQNAdWNz3HKVHNNOUtnPo4zL/6Vjfvty1OqZfyns92MkIyx53
	 IhNDEK
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Syh-Xiong <1850029304@qq.com>
To: brauner@kernel.org
Cc: ptikhomirov@virtuozzo.com,
	alexander@mihalicyn.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH v2] nsproxy: fix pidfd setns() TOCTOU between access check and snapshot
Date: Mon, 28 Dec 2026 17:43:17 +0800
X-OQ-MSGID: <20261228094317.41879-1-1850029304@qq.com>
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

validate_nsset() checks access to the target task with
ptrace_may_access() and then snapshots the target's nsproxy and
credential user namespace. These operations are not atomic:

- ptrace_may_access() only holds task_lock() for the duration of the
  check. The target task can concurrently exec(), setns(), unshare(),
  change credentials, or transition its LSM credentials between the
  check and the snapshot.
- nsproxy is sampled under task_lock(), while cred->user_ns is read
  afterwards under RCU only. Credentials and nsproxy can change
  independently, so the resulting namespace set may combine state from
  different points in time.
- pid_task(pid, PIDTYPE_PID) can return a different task if a non-leader
  thread executes and takes over the thread-group PID in de_thread().

As a result, the state checked by ptrace_may_access() may differ from
the state whose namespaces are installed, and by the time commit_nsset()
runs the target may have changed again. The active pid namespace is
fixed for a live task (setns()/unshare() with CLONE_NEWPID only update
nsproxy->pid_ns_for_children); get_pid_ns() is only needed to keep it
alive during validation.

Fix this by pinning the target's cred and nsproxy before the access
check, deriving user_ns from the pinned cred, and verifying after
ptrace_may_access() that the pinned objects are still the current state
of the task and that @pid still resolves to @tsk. The pinned objects are
immutable and cannot be recycled while references are held, so pointer
identity proves that the check and the installation refer to the same
task state. If a concurrent change is detected, fail with -EAGAIN so
callers can retry against the new state.

Fixes: 303cc571d107 ("nsproxy: attach to namespaces via pidfds")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 kernel/nsproxy.c | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 2dcf105e8ee2..117cb596e600 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -14,6 +14,7 @@
 #include <linux/nsproxy.h>
 #include <linux/ns/ns_common_types.h>
 #include <linux/init_task.h>
+#include <linux/cred.h>
 #include <linux/mnt_namespace.h>
 #include <linux/utsname.h>
 #include <linux/pid_namespace.h>
@@ -409,6 +410,7 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
 	struct pid_namespace *pid_ns = NULL;
 	struct nsproxy *nsp;
 	struct task_struct *tsk;
+	const struct cred *cred;
 
 	/* Take a "snapshot" of the target task's namespaces. */
 	rcu_read_lock();
@@ -418,11 +420,6 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
 		return -ESRCH;
 	}
 
-	if (!ptrace_may_access(tsk, PTRACE_MODE_READ_REALCREDS)) {
-		rcu_read_unlock();
-		return -EPERM;
-	}
-
 	task_lock(tsk);
 	nsp = tsk->nsproxy;
 	if (nsp)
@@ -433,13 +430,14 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
 		return -ESRCH;
 	}
 
+	cred = get_task_cred(tsk);
+
 #ifdef CONFIG_PID_NS
 	if (flags & CLONE_NEWPID) {
 		pid_ns = task_active_pid_ns(tsk);
 		if (unlikely(!pid_ns)) {
-			rcu_read_unlock();
 			ret = -ESRCH;
-			goto out;
+			goto out_unlock;
 		}
 		get_pid_ns(pid_ns);
 	}
@@ -447,8 +445,26 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
 
 #ifdef CONFIG_USER_NS
 	if (flags & CLONE_NEWUSER)
-		user_ns = get_user_ns(__task_cred(tsk)->user_ns);
+		user_ns = get_user_ns(cred->user_ns);
 #endif
+	if (!ptrace_may_access(tsk, PTRACE_MODE_READ_REALCREDS)) {
+		ret = -EPERM;
+		goto out_unlock;
+	}
+
+	task_lock(tsk);
+	if (tsk->nsproxy != nsp) {
+		task_unlock(tsk);
+		ret = -EAGAIN;
+		goto out_unlock;
+	}
+	task_unlock(tsk);
+
+	if (pid_task(pid, PIDTYPE_PID) != tsk ||
+	    __task_cred(tsk) != cred) {
+		ret = -EAGAIN;
+		goto out_unlock;
+	}
 	rcu_read_unlock();
 
 	/*
@@ -522,11 +538,15 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
 out:
 	if (pid_ns)
 		put_pid_ns(pid_ns);
-	if (nsp)
-		put_nsproxy(nsp);
+	put_nsproxy(nsp);
+	put_cred(cred);
 	put_user_ns(user_ns);
 
 	return ret;
+
+out_unlock:
+	rcu_read_unlock();
+	goto out;
 }
 
 /*
-- 
2.34.1

