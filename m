Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652603;
	b=O9EziQPsTHAD8zi4T1Wq4bY2il/9IVbj3DRWRKilRHyA6TcX9Ya3TR/uFr9J9aonBI7c
	 E5VI76hCeeibYvZgbjGthXtatZzXexQf0XEtWgZ79LVThXBlY/yQaBSmQA7RV6opah836
	 Ui1oFERUvlQmwVvlXDIVXu+xHRkCCC8zRgBleg2J4+CRJiGr7Stj+bhu+rS98KsLWmjkr
	 lP5/zcX3PgqC6caD9u+oV9Gn9TWlDb9vu2QY6w2k+xfC5X1iUrscMBAoNLPlkQG5YxeKz
	 E22Cz15kGwCGbwG3cJsmQlMp/sGwhNfMGu2sVpfoq6mTiwqF/IYM58YXppOQ4pWZSBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652603;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2ZuxTYbEfIu28G/D2cbbHMxt72SiKBdFnQjf+tj1MDQ=;
	b=wfHzzVBHo9yANfoSuO9swZttKRiBshIVewN3nxSh/gAcLNsodeu5bU5vUB6tW7lnOX4u
	 2R3Sq9WvUI6epOaqftbddK4YVXnq9OFMf33wrMeseoTi63bh9VoPyDpTIXnxa6rJiS3wv
	 Oc7G1tYOoKfVi3BdrHsVm09bN/C5tB7RNRWaXmhzdFmyPqspEgPvR8ux7AZMY/z5z0B10
	 uOpr4TTohSP+wdH0T7hbFDXXql/aHnV9XwSSS289BaBUcT6Khq8z2dmv9NU6eyOQwGipJ
	 OFeGtmO1BvfK0ce5L7CrXXf10KU7VVxP6Wnenkbj5uxSnvhTvA1Li9VNxnqz61YKusA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFdRmeXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09AB606A338;
	Mon,  7 Dec 2026 14:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFdRmeXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A4691F0093B;
	Mon,  7 Dec 2026 14:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652603;
	bh=2ZuxTYbEfIu28G/D2cbbHMxt72SiKBdFnQjf+tj1MDQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WFdRmeXI/sl3z4TVkxw1glK8cVkPEuRpSbyIiDbXeaqd9nrcOT0RAMhslcFvGmhh4
	 Pd3IQu4Ro01TVYPdX/P2vfEsVPcp02xwqgA1ccA7eyYoCmBtz1HCuQGNv5veXp+w4Y
	 Zf/1Q86ysoEQIeTlW6K4EGtxS7A2XFvCHLyunAaK7PMMiAqXbjyBYruMCJwvt8E9uX
	 lJI7j7cUO9g9brYiu3oDl4/gSS5qjawpC4GnERC6E6G0lGa4U0/7bhnvDU4f0fsO6l
	 VvRwY54WHuqyvDGsVFjHL7fuzGNsBUQFVJE3QulC5Z5jHd2L+xgEB24x4b3Xb+efrQ
	 5SdYutN1yvWNQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:09:36 +0100
Subject: [PATCH v2 3/4] landlock: serialize TSYNC without exec_update_lock
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-landlock-tsync-v2-3-c81abb696388@kernel.org>
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
In-Reply-To: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
To: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=8287; i=brauner@kernel.org;
 h=from:subject:message-id; bh=WNf5tKonDsT/N6YWdmkT0nAmPplMghwTfkq9rY+QBc0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFr4rIMSAGVwkFeUW/39o+LrZb7AmDRDdv4mrX
 kZ84s2GSXaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxa+KwAKCRCOsFbVPuyx
 LcomD/9Bg5CLCH+jdFIk4DRQ9OYb170eK9rh8REGJUKfX9EZ3vcxF8hKrMcqjRVsHtV9qVfVhFZ
 uZ3RftuSkxF0whE4tVpVlQ0yeU83zWOKAyoVDXXKVQ0NrhVn2UegLcixG56bRoK+xaVcDt6TWHB
 MSEaEZH1m9KJVQbn2nVTD9R/zwJynf8XMN3//C+04b00sNq4XXsmWUXcVlU0aDFaK8ocXVWAiz6
 95R1Q+hzew1sMBluCE5N9iZAqszbvwawiZUx/UzxiVg5pCbdV7e5VR8RfN8t81hYVdXCHkYCl2t
 uJT8r23UA50T8WPgEk2Lz+UC9vNj/YZKBGFELmlPo2FRFMalgnRchXbR5rCrg1yd22UbrqdgKGg
 hO1jIS+QuIyZfOl7UGMHDpX8ih73qW2vrEqheIZgospBWTUBqeYg0/d9BubX17FHu3awp2Rho80
 B6bMrJzjousOhPzBFf6VLoAMPIp+2RG7bzoYuc4e2QX96mNiwntgVKfj5S/H/MfB7MWU4FzN4+5
 PM3HWBtpqu+vUTcZ/C6lolbN0VsxY+uKL5zfsIitSVnNlWiscgVxswIgU0uR40EeXaIJjfRsjyH
 +8RHxfzSaAXW6P6oaE+7K4TE7o5+yNSOd3dtg/v402Nmy8PoJndYqfAl23mXgzB7fSDiWcBMADZ
 +CosUlbtXUSOnWA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

landlock_restrict_sibling_threads() write-locks exec_update_lock to
serialize TSYNC callers and holds it until every sibling ran its task
work. That can take forever. TWA_SIGNAL doesn't wake a TASK_KILLABLE
sleeper so a sibling that sleeps in vfork() only gets to it once its
child execs or exits. In the meantime every reader of exec_update_lock
blocks, mostly in D state: /proc/<pid>/{stat,io,syscall}, mm_access(),
pidfd_getfd(), kcmp() and so on. So an unprivileged task can hang
root's ps.

The loser of the trylock doesn't wait either. It restarts the system
call and if it has no task work to run it's right back. That's a busy
loop for as long as the lock is held, by the winner or by any reader.
And a realtime loser keeps the holder off the cpu until the fair server
lets it run. That's about a second of spinning per round or a livelock
if the fair server is off.

A loser doesn't need to spin though. TWA_SIGNAL wakes
TASK_INTERRUPTIBLE sleepers and signal_pending() reports
TIF_NOTIFY_SIGNAL. So it can just sleep interruptibly. When the winner
queues its task work the sleep is interrupted, the system call is
restarted after the task work ran, and the loser goes back to sleep
until the winner is done.

Nothing outside of Landlock needs to know about any of this. Track the
TSYNC operations in flight in a small hash table keyed by the
signal_struct of the thread group. An operation lives on the caller's
stack so there's nothing to allocate. Losers queue up on it and sleep
until they're woken. Ending an operation wakes the first loser and
hands it the rest of the queue. That loser either starts its own
operation or takes the others along if another operation started in
the meantime. I started out with a hashed waitqueue but then thread
groups that share a bucket walk each other's losers on every wakeup.

Fixes: ff88df67dbf7 ("landlock: Serialize TSYNC thread restriction")
Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/tsync.c | 137 ++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 131 insertions(+), 6 deletions(-)

diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index 2a209c9f5411..9a5d3e7c14ce 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -10,12 +10,15 @@
 #include <linux/completion.h>
 #include <linux/cred.h>
 #include <linux/errno.h>
+#include <linux/hash.h>
+#include <linux/list.h>
 #include <linux/overflow.h>
 #include <linux/rcupdate.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/task_work.h>
 #include <uapi/linux/landlock.h>
 
@@ -489,6 +492,127 @@ static void cancel_tsync_works(const struct tsync_works *works,
 	}
 }
 
+/*
+ * TSYNC operations in progress, at most one per thread group, hashed by the
+ * signal_struct of the thread group.
+ *
+ * An operation lives on the stack of the thread that runs it.  Other TSYNC
+ * callers of the thread group queue up on it and sleep.  When it ends, it
+ * wakes up the first of them and leaves the others queued on the operation
+ * of that one, which either starts it or takes them along when it queues up
+ * behind an operation that started in the meantime.  The queues are only
+ * touched under the bucket lock, so nothing refers to an operation once it
+ * ended.  An operation that waits for its siblings indefinitely only stalls
+ * other TSYNC callers of its own thread group.
+ */
+#define TSYNC_HASH_BITS 6
+
+static struct tsync_bucket {
+	/* Protects the operations in the bucket and their waiters. */
+	spinlock_t lock;
+	struct hlist_head ops;
+} tsync_buckets[1 << TSYNC_HASH_BITS] = {
+	[0 ... (1 << TSYNC_HASH_BITS) - 1] = {
+		.lock = __SPIN_LOCK_UNLOCKED(tsync_buckets.lock),
+	},
+};
+
+struct tsync_op {
+	struct hlist_node node;
+	const struct signal_struct *signal;
+	struct list_head waiters;
+};
+
+struct tsync_waiter {
+	struct list_head node;
+	struct tsync_op *op;
+	struct completion woken;
+};
+
+static struct tsync_bucket *tsync_bucket(const struct signal_struct *signal)
+{
+	return &tsync_buckets[hash_ptr(signal, TSYNC_HASH_BITS)];
+}
+
+/* Wake up the first of @waiters and leave the others to its operation. */
+static void tsync_wake_next(struct list_head *waiters)
+{
+	struct tsync_waiter *next;
+
+	next = list_first_entry_or_null(waiters, struct tsync_waiter, node);
+	if (!next)
+		return;
+
+	list_del_init(&next->node);
+	list_splice_init(waiters, &next->op->waiters);
+	complete(&next->woken);
+}
+
+/*
+ * Start @op unless an operation of the thread group is in progress, in which
+ * case queue up on that one, followed by the waiters left to @op.  Return
+ * true if we have to wait.
+ */
+static bool tsync_op_queue(struct tsync_op *op, struct tsync_waiter *waiter)
+{
+	struct tsync_bucket *bucket = tsync_bucket(op->signal);
+	struct tsync_op *busy;
+
+	guard(spinlock)(&bucket->lock);
+	hlist_for_each_entry(busy, &bucket->ops, node) {
+		if (busy->signal == op->signal) {
+			list_add_tail(&waiter->node, &busy->waiters);
+			list_splice_tail_init(&op->waiters, &busy->waiters);
+			return true;
+		}
+	}
+
+	hlist_add_head(&op->node, &bucket->ops);
+	return false;
+}
+
+/*
+ * tsync_op_begin - start a TSYNC operation for the current thread group
+ *
+ * Sleep until no other TSYNC operation of the thread group is in progress.
+ * The other operation queues task work for us that we can only run on our
+ * way back to user space, so the sleep has to be interruptible: the
+ * TWA_SIGNAL notification wakes us up, the system call is restarted after
+ * the task work ran, and we come back here to queue up again.
+ *
+ * Return: 0 on success, -ERESTARTNOINTR if a signal or task work is pending.
+ */
+static int tsync_op_begin(struct tsync_op *op)
+{
+	struct tsync_waiter waiter = { .op = op };
+
+	op->signal = current->signal;
+	INIT_LIST_HEAD(&op->waiters);
+	init_completion(&waiter.woken);
+
+	while (tsync_op_queue(op, &waiter)) {
+		if (wait_for_completion_interruptible(&waiter.woken)) {
+			guard(spinlock)(&tsync_bucket(op->signal)->lock);
+			/* If we were woken up, pass the waiters behind us on. */
+			if (list_empty(&waiter.node))
+				tsync_wake_next(&op->waiters);
+			else
+				list_del(&waiter.node);
+			return -ERESTARTNOINTR;
+		}
+	}
+
+	return 0;
+}
+
+/* End the operation and wake up the first waiter. */
+static void tsync_op_end(struct tsync_op *op)
+{
+	guard(spinlock)(&tsync_bucket(op->signal)->lock);
+	hlist_del(&op->node);
+	tsync_wake_next(&op->waiters);
+}
+
 /*
  * restrict_sibling_threads - enables a Landlock policy for all sibling threads
  */
@@ -497,6 +621,7 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 				      const u32 restrict_flags)
 {
 	int err;
+	struct tsync_op op;
 	struct tsync_shared_context shared_ctx;
 	struct tsync_works works = {};
 	size_t newly_discovered_threads;
@@ -516,12 +641,12 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 	/*
 	 * Serialize concurrent TSYNC operations to prevent deadlocks when
 	 * multiple threads call landlock_restrict_self() simultaneously.
-	 * If the lock is already held, we gracefully yield by restarting the
-	 * syscall. This allows the current thread to process pending
-	 * task_works before retrying.
+	 * If another operation is in progress, sleep until it is done and
+	 * restart the system call whenever we have to run its task work.
 	 */
-	if (!down_write_trylock(&current->signal->exec_update_lock))
-		return restart_syscall();
+	err = tsync_op_begin(&op);
+	if (err)
+		return err;
 
 	/*
 	 * We schedule a pseudo-signal task_work for each of the calling task's
@@ -651,6 +776,6 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 		wait_for_completion_state(&shared_ctx.all_finished, TASK_IDLE);
 
 	tsync_works_release(&works);
-	up_write(&current->signal->exec_update_lock);
+	tsync_op_end(&op);
 	return err;
 }

-- 
2.53.0

