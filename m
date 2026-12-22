Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949042;
	b=EIy46N+DMx62nxQQe9S5URP/6+rBKSARNIGYLlBL6FJyMdRpEkZc4FC4P3AXleBhk4s/
	 Och2zbcwQKWCZacIxYh+/eohLEcjlG+sMhoFFcTnxRhLkV7+kKirYEns+AokwqEyl6yYy
	 6zPPKMw+bKh0SEa6dOZ48yK9feCvN8KYrtWtDek6Lsw8ih6rAUmz9Pb9/vzXBoTMs9cP8
	 SZWldt/3EhSrqk/IAxittl+0Ik3zT3EHcdsNKOFFRQblhDgDF3au4Cs3pS+tg+WU4Tr8J
	 D7Ugg9XGPIuStPkj8F5AU1xZGP4/5xmZ+0mlngVxrvWO9ZOz1zhwTmMiRF1QPb7KcrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949042;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kKkM0XxwqejX+X7g7I/errwG9ZpwEwdsd2CjRU8AyLI=;
	b=tRLrPqtu77cMNR3TavbziEm4OCxHGW7T+v4KNGh7J8ex7SRE+Q7SZzSdOgXd3EstIQSv
	 nTePRSZYa6ZEze0XE1UbJyIyoeisxgMqjDXWx8cJsW0vVsBIiSqx6pIyTEQB09efYwYCM
	 ZfPI9oaNQT9t0QZhqcNC5r3O1xRJc4zZfsil/C3NoI2c2DaIFzaSn8Ni6lfiTJIE27ybD
	 9YLKlsXW+w83GmnAXTN2xRR9tdcjQCOketI9wzuqmou+A7lCDFsX7zEMIUnbVADak8JPh
	 h9JRZYDzAvIVGUHLUyq7gAITxpF6pt/Sj33QtmM4NIndB9O64nYOmyDDjLQl3V1s/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Jfy2un9I;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061DC606A31A;
	Tue, 22 Dec 2026 14:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 061DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Jfy2un9I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797949036; bh=kKkM0XxwqejX+X7g7I/errwG9ZpwEwdsd2CjRU8AyLI=;
	h=From:To:Cc:Subject:Date;
	b=Jfy2un9IUhIpifu2T1isOXSRflgLxQNm7Pg927DS0pOg0aTh23dQTVvOAgi6XS4WC
	 SKSSUy5JSbvbYzqwLyy8I3ud75JpRWWhBxQEbrGqE0Dsy7c2QdmJ3iMGe6YiMJtnyQ
	 4TfRqOdv+r5mbS2gd/8dsazILj8jVpomYeX9Oy40=
Received: from server36.. ([2001:da8:b000:6213:a00f:43e9:a344:9fa6])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 44D80CCC; Tue, 22 Dec 2026 22:17:13 +0800
X-QQ-mid: xmsmtpt1797949033t7ycg0glh
Message-ID: <tencent_567FF1E7BADB5A499E9CFD7884ABD0024106@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeaOtqbwSIIQPsO/sMOVMXtkvK4X4V3CZAFbvLZArYxk5sESDlkc
	 t3tIys9/TdZYvhq3S2D8NdJKLY4dzCvjpsDmEN6RfL+OVCz9qXlVsVmMiyX6nBVd1V9A/7h9Yew9
	 U/ljSKKF87a6rKFrRbekapaz36ZUlDgFPQIGk7s6v/fvxsvm1TKgU/nqVcKqrChPBeu03FpyxNlo
	 VkibgyEbS9pY8XFsYb7oZR0u1RSzyaWF/I6xcuCTXsWdx/Lxjfhl1sFuOZ/d5A2MjgS5SgeBwx8j
	 XGRBwYsHUXbLB4hSOmHcQEcEbBDwPFUAn58iSm9JNRbcjNb021C46nGrIdSigR7pni7uPpDJbFBJ
	 5FI3XrmFXlxMZ0SC0zEhrOEntMZFSgylnVx/SHtJbHJVjAA3EhcyQ5SEp1ZO0Vyup1dOzIaHrTgV
	 aezwF+aJRR3DUYJUCHmcNVa/wQ+sCWTPW4gBHEatNVKdaxLhdDhb+8C04APg2iFsn79bGJ+9vTfL
	 S9DQMNdD5LlurCi7bMXpPPHFq8DoKu1RMRpKisjXqTgRo9sHoWKbXfw2i7tefDAP3T9dpKH0oLmW
	 xwLbhHMHWIaNUxY+/5tM3gu9oFq51OJSxpHmnk2r9gC8ED9qXzCDwqyDkVma7cYywvZvLmA+hAaG
	 xoh1VMYEA+lghCIGmh95Iumyp6OkZCQNkdNR92hj5HkUZ0QOIAT0Yap9zSwTHgd0bYcPTnykWqHM
	 zY0tY1XxtqotNpVq5r70sDHvNz1guXqYAOcuWQY0QBbqaDgig4vEg1O76oDNu6XMkyHY08sJFoY+
	 8xpJMzcuCO4ckRtKVvP+w7o6x34dhfruX/+Y9qftw0G7ugucgS/cGVlM/Jq7nxXZKt1O0XtD386k
	 1SRWdWvv71sTHy4RKk446mgojFQUnUBtF6YW5angb1CIlNzzgEPa/3sR+F5m61Elh8hiwl2I8qMZ
	 tUtmh9NTGUnLCqGJJGvmsfvT+JfS4iQu0Ln5FoWhT9JuKaIuS0zSCXJI/XVTY6wgMvaqJ7h7tcLY
	 +A/c2aJqJqlavYg5H6fMvCFmpNUZhFSVOMEjgnlN3q4R+LG4tmLahS7cRbLqk1+epEXYrAHhLZMs
	 tzu7efnDTbjnBEQIB0syNVvPLSbA==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Syh-Xiong <1850029304@qq.com>
To: brauner@kernel.org,
	ptikhomirov@virtuozzo.com
Cc: alexander@mihalicyn.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] nsproxy: fix pidfd setns() TOCTOU between access check and snapshot
Date: Tue, 22 Dec 2026 22:17:11 +0800
X-OQ-MSGID: <20261222141711.1392721-1-1850029304@qq.com>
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
ptrace_may_access() and then snapshots the target's nsproxy, active pid
namespace, and credential user namespace. These operations are not
atomic:

- ptrace_may_access() only holds task_lock() for the duration of the
  check. The target task can concurrently exec(), setns(), unshare(),
  change credentials, or transition its LSM credentials between the
  check and the snapshot.
- nsproxy is sampled under task_lock(), while cred->user_ns and the
  active pid namespace are read afterwards under RCU only. Credentials
  and nsproxy can change independently, so the resulting namespace set
  may combine state from different points in time.
- pid_task(pid, PIDTYPE_PID) can return a different task if a non-leader
  thread executes and takes over the thread-group PID in de_thread().

As a result, the permission check may apply to a stale target state and
the namespaces installed by commit_nsset() may never have belonged to
the task state that was checked.

Fix this by pinning the target's cred, nsproxy and active pid namespace
before the access check, using the pinned credentials as the source of
the user namespace, and verifying after ptrace_may_access() that the
pinned objects are still the current state of the task. The pinned
objects are immutable and cannot be recycled while references are held,
so pointer identity proves that the check and the installation refer to
the same task state. If a concurrent change is detected, fail with
-EAGAIN so callers can retry against the new state.

Fixes: 303cc571d107 ("nsproxy: attach to namespaces via pidfds")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 kernel/nsproxy.c | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 2dcf105e8ee2..2b2746cfd33f 100644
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
+#ifdef CONFIG_PID_NS
+	if ((flags & CLONE_NEWPID) &&
+	    task_active_pid_ns(tsk) != pid_ns) {
+		ret = -EAGAIN;
+		goto out_unlock;
+	}
+#endif
+
+	if (pid_task(pid, PIDTYPE_PID) != tsk ||
+	    READ_ONCE(tsk->nsproxy) != nsp ||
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

