Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965168;
	b=KxsuLWpPLK1LQHzvv+hedwmfQ52b8o8EDYrvru6tVmJqM/o7MDcORoTCbR4mxZw+S/vB
	 CzWbN5zmcmbp1X6IUuCbiPwcq1TlkvRN3gaqTmeUO4GFsDrEkCvY/MguiV26sk8nAjONd
	 Eu0GaxvlRLFZl/LqYiSJXqS3JkcxZ/ldPiFQ09rxdHCunydYTVtQ/JCpUQKzvZ5DEj2uU
	 ewZ+aKuUS4NQSZNxJE4gmFjTIn2O55LGmZOePewLbyBma2w2xTbgZtSBQONJ0roiU8iRf
	 P/xQYWrlUVpKGbOujk8Gqp+Q7VkHSGUcm2Oq4+TxC6EclzZ37dLUtGruKBMJXEtgl2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965168;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=SwkZH29HGpYKiQ2Xd+d3/UM3wnmg3Ogl3HxJ7zJSIRw=;
	b=Qg+GSYt1PFP5gi6oo4q2ui+Tbp6Zd2yr+590p85fUWFKvMTE3CwPdY1Oksc6/3yuNl93
	 WsavBSHs3AzoqDowZFcJVTLdZn0nX6PwBBzJATtp2Qga9hxV7nK6Df6qx0XIPqH9l8uoS
	 el6tMEz/+EDdtmip43Wb0PoLXHh7VjVmrN+P1yRzh3aNjZBkYU/luwZ02JYaq5PLiksus
	 64m+3SS/dLKQk+D3LVtbtAtzAJWYjjcPiot+Wt/LLZjS8AmVhGDyXyheyrgTyOch3E3Ns
	 lEMKn22yJkYIANdc721iduX/jE/8T/gvpKUquXtIswWxwvOJLQOovob9ZnQ5DD3DEcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CF7606A31A;
	Fri, 11 Dec 2026 04:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00CF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jly6F2mkrz8vpH;
	Fri, 11 Dec 2026 05:59:17 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Cyrill Gorcunov <gorcunov@gmail.com>,
	Andrey Vagin <avagin@openvz.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+1237755f15774cab431f@syzkaller.appspotmail.com
Subject: [PATCH] kcmp: don't take ep->mtx under exec_update_lock
Date: Fri, 11 Dec 2026 10:28:57 +0530
Message-ID: <20261211045857.689640-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jly6F2mkrz8vpH

syzbot reports a possible circular locking dependency:

  &sig->exec_update_lock --> &ep->mtx --> &xs->mutex --> &dev->lock -->
  &nft_net->commit_mutex --> &sb->s_type->i_mutex_key (procfs) -->
  &sig->exec_update_lock

kcmp(KCMP_EPOLL_TFD) calls get_epoll_tfile_raw_ptr(), which takes
ep->mtx, while holding exec_update_lock of both tasks. Everywhere else
ep->mtx ranks above exec_update_lock: vfs_poll() under ep->mtx can reach
arbitrary driver/subsystem locks, which in turn can reach VFS inode
locks, and procfs takes exec_update_lock under the directory inode lock
(proc_map_files_readdir() -> mm_access()).

exec_update_lock is only needed while checking ptrace access and
resolving the file descriptors in the target tasks' file tables. Once
the epoll file is pinned, looking up its target item does not depend on
the tasks any more. So split kcmp_epoll_target(): resolve the fds and
take a reference on the epoll file under exec_update_lock, then drop the
lock before calling get_epoll_tfile_raw_ptr().

Error precedence is unchanged: the user slot is still copied after the
ptrace check.

The analysis, patch and changelog were drafted with the Claude Code AI
assistant (claude-opus-5-5) and reviewed by the submitter.

Reported-by: syzbot+1237755f15774cab431f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1237755f15774cab431f
Fixes: 0791e3644e5e ("kcmp: add KCMP_EPOLL_TFD mode to compare epoll target files")
Signed-off-by: Brahmajit Das <listout@listout.xyz>
---
 kernel/kcmp.c | 71 ++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 53 insertions(+), 18 deletions(-)

diff --git a/kernel/kcmp.c b/kernel/kcmp.c
index 76476aeee067..0dd31a63b5e6 100644
--- a/kernel/kcmp.c
+++ b/kernel/kcmp.c
@@ -95,26 +95,40 @@ static int kcmp_lock(struct rw_semaphore *l1, struct rw_semaphore *l2)
 }
 
 #ifdef CONFIG_EPOLL
-static int kcmp_epoll_target(struct task_struct *task1,
-			     struct task_struct *task2,
-			     unsigned long idx1,
-			     struct kcmp_epoll_slot __user *uslot)
+/*
+ * Resolve the file descriptors involved in a KCMP_EPOLL_TFD comparison.
+ * Called with exec_update_lock held for both tasks.  On success a
+ * reference to the epoll file is returned in @filp_epoll; the caller must
+ * drop exec_update_lock before calling kcmp_epoll_target() to avoid
+ * nesting ep->mtx inside exec_update_lock.
+ */
+static int kcmp_epoll_get(struct task_struct *task1,
+			  struct task_struct *task2,
+			  unsigned long idx1,
+			  struct kcmp_epoll_slot __user *uslot,
+			  struct kcmp_epoll_slot *slot,
+			  struct file **filp, struct file **filp_epoll)
 {
-	struct file *filp, *filp_epoll, *filp_tgt;
-	struct kcmp_epoll_slot slot;
-
-	if (copy_from_user(&slot, uslot, sizeof(slot)))
+	if (copy_from_user(slot, uslot, sizeof(*slot)))
 		return -EFAULT;
 
-	filp = get_file_raw_ptr(task1, idx1);
-	if (!filp)
+	*filp = get_file_raw_ptr(task1, idx1);
+	if (!*filp)
 		return -EBADF;
 
-	filp_epoll = fget_task(task2, slot.efd);
-	if (!filp_epoll)
+	*filp_epoll = fget_task(task2, slot->efd);
+	if (!*filp_epoll)
 		return -EBADF;
 
-	filp_tgt = get_epoll_tfile_raw_ptr(filp_epoll, slot.tfd, slot.toff);
+	return 0;
+}
+
+static int kcmp_epoll_target(struct file *filp, struct file *filp_epoll,
+			     struct kcmp_epoll_slot *slot)
+{
+	struct file *filp_tgt;
+
+	filp_tgt = get_epoll_tfile_raw_ptr(filp_epoll, slot->tfd, slot->toff);
 	fput(filp_epoll);
 
 	if (IS_ERR(filp_tgt))
@@ -123,10 +137,18 @@ static int kcmp_epoll_target(struct task_struct *task1,
 	return kcmp_ptr(filp, filp_tgt, KCMP_FILE);
 }
 #else
-static int kcmp_epoll_target(struct task_struct *task1,
-			     struct task_struct *task2,
-			     unsigned long idx1,
-			     struct kcmp_epoll_slot __user *uslot)
+static int kcmp_epoll_get(struct task_struct *task1,
+			  struct task_struct *task2,
+			  unsigned long idx1,
+			  struct kcmp_epoll_slot __user *uslot,
+			  struct kcmp_epoll_slot *slot,
+			  struct file **filp, struct file **filp_epoll)
+{
+	return -EOPNOTSUPP;
+}
+
+static int kcmp_epoll_target(struct file *filp, struct file *filp_epoll,
+			     struct kcmp_epoll_slot *slot)
 {
 	return -EOPNOTSUPP;
 }
@@ -136,6 +158,8 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
 		unsigned long, idx1, unsigned long, idx2)
 {
 	struct task_struct *task1, *task2;
+	struct file *filp = NULL, *filp_epoll = NULL;
+	struct kcmp_epoll_slot slot;
 	int ret;
 
 	rcu_read_lock();
@@ -204,7 +228,9 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
 #endif
 		break;
 	case KCMP_EPOLL_TFD:
-		ret = kcmp_epoll_target(task1, task2, idx1, (void *)idx2);
+		ret = kcmp_epoll_get(task1, task2, idx1,
+				     (struct kcmp_epoll_slot __user *)idx2,
+				     &slot, &filp, &filp_epoll);
 		break;
 	default:
 		ret = -EINVAL;
@@ -214,6 +240,15 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
 err_unlock:
 	kcmp_unlock(&task1->signal->exec_update_lock,
 		    &task2->signal->exec_update_lock);
+
+	/*
+	 * Look up the epoll target only after dropping exec_update_lock:
+	 * get_epoll_tfile_raw_ptr() takes ep->mtx, which ranks above
+	 * exec_update_lock (ep->mtx -> ... -> inode->i_rwsem ->
+	 * exec_update_lock via procfs).
+	 */
+	if (filp_epoll)
+		ret = kcmp_epoll_target(filp, filp_epoll, &slot);
 err:
 	put_task_struct(task1);
 	put_task_struct(task2);
-- 
2.56.1

