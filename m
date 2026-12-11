Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004601;
	b=ZVMx8Pzx829BTZ3gUnZVuqksCoRyYWqoXZ6v4IzVPRzkkbF9Y3sMN/zU1KjXiF2aXcV8
	 OGk3MINhxOPxcZT1Pe5o7qb1YHE7Uw6RSHTeinaWz2OMFc0n7/nHDxuY5xJISTOi2Onq/
	 8QTLT+pOYtTj7s2r49sm6iCPYshUkk0hAkxUdvDIzBrn/wJB1SodAMhBTEKXjAtD3UP/e
	 Ps5P7y6VdhOokYEOVA3ABimnVE7s53qQ2VT0qNcGlO9FxOgr7vYtfnHJJRlnQwfEqgyQC
	 JVY6B+2wZZxQD6ZZuvIp+ppQio91vfjkOMGctet6KBNc7YwnmMcvW0LswJiOradV7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004601;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p8sD5ILHZxn8QxAgDaUT5nFb2FTIJK/tEEYFdToU3ts=;
	b=2MjH30/Y/5K8913dTh+g8lGNVAZzLYFQOjo3VbbnJQUOPfa68KCN7pR0/dayzmjf5+tV
	 TYgESA+U2Bl2VLmTjAtG/M6LrEWczOuv/+TCcHK4/7RztJ+BU6uHAgVYv0u3qklq1Mi58
	 7ryprWUkye4kYe2jFbawSZc/jVaTDghnlmQkzEjvllDkcJVqEvdfS73dfAV1YDroioBwH
	 JaTRkUzqE2puADt4S+ikixsQLdUqLZKhcre0vHjoHD8uUZYndQYo5DcBoRAYo/GKpf4Ut
	 kPxB9f2pfW5UgjsKQKyCDFoeTTD72BpCChXSTwRj3kzYQFbnxkdAJrOT+9itdBG9/MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ns9rz731;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB03606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 15:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ns9rz731
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PFPtx6t3BRZ1K3Gzp+FsTDf6RdziXI/BMuPEGPCAI3c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797004598; v=1; x=1797609398;
 b=Ns9rz731hfGxCvDL7UanOkyC+Ra9PJ3ovCRTy3hAljpYDpJAds+bhyKk6oKa2hxtWJ/QMqjm
 jvmWrmsvRX/USlKiXHzQf4nK8274DylcZ1Ny4TvUIksJeUo+AysTg+RDC7Ll9hvUbpJyjfmuLLs
 miSVofzTiqz6r/RQv3qrZaJA=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e281f890af633a11;
	Fri, 11 Dec 2026 15:56:37 +0000
X-Mizu-Trace-ID: e281f890af633a11
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 15:56:38 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: listout@listout.xyz
CC: akpm@linux-foundation.org, avagin@openvz.org, brauner@kernel.org,
 gorcunov@gmail.com, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+1237755f15774cab431f@syzkaller.appspotmail.com
Subject: Re: [PATCH] kcmp: don't take ep->mtx under exec_update_lock
In-Reply-To: <20261211045857.689640-1-listout@listout.xyz>
Message-ID: <787014EE-90CF-4BD4-8EDB-BF5DD73DF9B6@linux.dev>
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

On 11 December 2026 04:58:57 GMT, Brahmajit Das <listout@listout.xyz>
wrote:
>syzbot reports a possible circular locking dependency:
>
>  &sig->exec_update_lock --> &ep->mtx --> &xs->mutex --> &dev->lock -->
>  &nft_net->commit_mutex --> &sb->s_type->i_mutex_key (procfs) -->
>  &sig->exec_update_lock
>
>kcmp(KCMP_EPOLL_TFD) calls get_epoll_tfile_raw_ptr(), which takes
>ep->mtx, while holding exec_update_lock of both tasks. Everywhere else
>ep->mtx ranks above exec_update_lock: vfs_poll() under ep->mtx can reach
>arbitrary driver/subsystem locks, which in turn can reach VFS inode
>locks, and procfs takes exec_update_lock under the directory inode lock
>(proc_map_files_readdir() -> mm_access()).
>
>exec_update_lock is only needed while checking ptrace access and
>resolving the file descriptors in the target tasks' file tables. Once
>the epoll file is pinned, looking up its target item does not depend on
>the tasks any more. So split kcmp_epoll_target(): resolve the fds and
>take a reference on the epoll file under exec_update_lock, then drop the
>lock before calling get_epoll_tfile_raw_ptr().
>
>Error precedence is unchanged: the user slot is still copied after the
>ptrace check.
>
>The analysis, patch and changelog were drafted with the Claude Code AI
>assistant (claude-opus-5-5) and reviewed by the submitter.
>
>Reported-by: syzbot+1237755f15774cab431f@syzkaller.appspotmail.com
>Closes: https://syzkaller.appspot.com/bug?extid=1237755f15774cab431f
>Fixes: 0791e3644e5e ("kcmp: add KCMP_EPOLL_TFD mode to compare epoll target files")
>Signed-off-by: Brahmajit Das <listout@listout.xyz>
>---
> kernel/kcmp.c | 71 ++++++++++++++++++++++++++++++++++++++-------------
> 1 file changed, 53 insertions(+), 18 deletions(-)
>
>diff --git a/kernel/kcmp.c b/kernel/kcmp.c
>index 76476aeee067..0dd31a63b5e6 100644
>--- a/kernel/kcmp.c
>+++ b/kernel/kcmp.c
>@@ -95,26 +95,40 @@ static int kcmp_lock(struct rw_semaphore *l1, struct rw_semaphore *l2)
> }
> 
> #ifdef CONFIG_EPOLL
>-static int kcmp_epoll_target(struct task_struct *task1,
>-			     struct task_struct *task2,
>-			     unsigned long idx1,
>-			     struct kcmp_epoll_slot __user *uslot)
>+/*
>+ * Resolve the file descriptors involved in a KCMP_EPOLL_TFD comparison.
>+ * Called with exec_update_lock held for both tasks.  On success a
>+ * reference to the epoll file is returned in @filp_epoll; the caller must
>+ * drop exec_update_lock before calling kcmp_epoll_target() to avoid
>+ * nesting ep->mtx inside exec_update_lock.
>+ */

Ehh.

>+static int kcmp_epoll_get(struct task_struct *task1,
>+			  struct task_struct *task2,
>+			  unsigned long idx1,
>+			  struct kcmp_epoll_slot __user *uslot,
>+			  struct kcmp_epoll_slot *slot,
>+			  struct file **filp, struct file **filp_epoll)
> {
>-	struct file *filp, *filp_epoll, *filp_tgt;
>-	struct kcmp_epoll_slot slot;
>-
>-	if (copy_from_user(&slot, uslot, sizeof(slot)))
>+	if (copy_from_user(slot, uslot, sizeof(*slot)))
> 		return -EFAULT;
> 
>-	filp = get_file_raw_ptr(task1, idx1);

eh?

get_file_raw_ptr() does fget_task() and then fput() straight
away, so filp is just a pointer value, nothing pins that
file. 

Before this patch it was compared almost straight
away, still under exec_update_lock. Now it sits there while
you drop the lock and then go and take ep->mtx in
get_epoll_tfile_raw_ptr(), which can block for as long as
whoever holds ep->mtx wants. In that window task1 can close
that file, it gets freed, and something else can land on the
same address. Then kcmp_ptr() is comparing the target
against a file that was never idx1 in the first place, and
you can get a false equal out of it.

Pinning filp for real would close the first half, e.g.
fget_task() in kcmp_epoll_get() and fput() after the
compare in kcmp_epoll_target(), instead of the raw pointer.
Is there a reason not to do that?

And is the exec race
above something Christian is fine with, or does the target
lookup need to stay tied to the ptrace check somehow?

>-	if (!filp)
>+	*filp = get_file_raw_ptr(task1, idx1);
>+	if (!*filp)
> 		return -EBADF;
> 
>-	filp_epoll = fget_task(task2, slot.efd);
>-	if (!filp_epoll)
>+	*filp_epoll = fget_task(task2, slot->efd);
>+	if (!*filp_epoll)
> 		return -EBADF;
> 
>-	filp_tgt = get_epoll_tfile_raw_ptr(filp_epoll, slot.tfd, slot.toff);
>+	return 0;
>+}
>+
>+static int kcmp_epoll_target(struct file *filp, struct file *filp_epoll,
>+			     struct kcmp_epoll_slot *slot)
>+{
>+	struct file *filp_tgt;
>+
>+	filp_tgt = get_epoll_tfile_raw_ptr(filp_epoll, slot->tfd, slot->toff);
> 	fput(filp_epoll);
> 
> 	if (IS_ERR(filp_tgt))
>@@ -123,10 +137,18 @@ static int kcmp_epoll_target(struct task_struct *task1,
> 	return kcmp_ptr(filp, filp_tgt, KCMP_FILE);
> }
> #else
>-static int kcmp_epoll_target(struct task_struct *task1,
>-			     struct task_struct *task2,
>-			     unsigned long idx1,
>-			     struct kcmp_epoll_slot __user *uslot)
>+static int kcmp_epoll_get(struct task_struct *task1,
>+			  struct task_struct *task2,
>+			  unsigned long idx1,
>+			  struct kcmp_epoll_slot __user *uslot,
>+			  struct kcmp_epoll_slot *slot,
>+			  struct file **filp, struct file **filp_epoll)
>+{
>+	return -EOPNOTSUPP;
>+}
>+
>+static int kcmp_epoll_target(struct file *filp, struct file *filp_epoll,
>+			     struct kcmp_epoll_slot *slot)
> {
> 	return -EOPNOTSUPP;
> }
>@@ -136,6 +158,8 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
> 		unsigned long, idx1, unsigned long, idx2)
> {
> 	struct task_struct *task1, *task2;
>+	struct file *filp = NULL, *filp_epoll = NULL;
>+	struct kcmp_epoll_slot slot;
> 	int ret;
> 
> 	rcu_read_lock();
>@@ -204,7 +228,9 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
> #endif
> 		break;
> 	case KCMP_EPOLL_TFD:
>-		ret = kcmp_epoll_target(task1, task2, idx1, (void *)idx2);
>+		ret = kcmp_epoll_get(task1, task2, idx1,
>+				     (struct kcmp_epoll_slot __user *)idx2,
>+				     &slot, &filp, &filp_epoll);
> 		break;
> 	default:
> 		ret = -EINVAL;
>@@ -214,6 +240,15 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
> err_unlock:
> 	kcmp_unlock(&task1->signal->exec_update_lock,
> 		    &task2->signal->exec_update_lock);
>+
>+	/*
>+	 * Look up the epoll target only after dropping exec_update_lock:
>+	 * get_epoll_tfile_raw_ptr() takes ep->mtx, which ranks above
>+	 * exec_update_lock (ep->mtx -> ... -> inode->i_rwsem ->
>+	 * exec_update_lock via procfs).
>+	 */

why so long?

>+	if (filp_epoll)
>+		ret = kcmp_epoll_target(filp, filp_epoll, &slot);
> err:
> 	put_task_struct(task1);
> 	put_task_struct(task2);
>

--- Thanks!
