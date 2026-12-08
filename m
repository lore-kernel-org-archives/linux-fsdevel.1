Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731501;
	b=YUefmNIVlA0ZDumUnY1LEDd2K42ARWrmi2WaVcY/+2jzsCNGref8pPS14pvJfkK6YyG0
	 vwNDXHjWwaQ0RFZ/QeKkC7jWFAkKKeINXZCjWvMvUQUJgbMBb63jmfWmlqiIwWtIX9ylC
	 6nsV6sQEByvyypEywCxt0ifBA4aWF06IwnQxoCUr/XWYf7sR2gkOtt3Ze0r2LJ1iYXQZf
	 WAjwbaOLa0L2LIXwbjUb9MoRtH5uKY7c9MsjYmYhJzHTY7ZClOsG+nZR7Reym7INRM7Sx
	 PYmZMHvNew/9Vb35vz2ovtBNd5GMCYAyFql6A1vQnh1V1TOorHoqqaQ8xA3Mdg6wm7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731501;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=khw4zdETf6pW4Up8d/eg0wMTdNs4cK1gppWQhgo3MtM=;
	b=i2RI7rmBS5iZCVKhYae9vMhUbiMRkq7VJMVJUKCANpFhOqG61oPTk1eX0AGKryG2VSg7
	 gfDVl/4vZjtn85ANeIXTpJNG1G1l4X0htYUSP427rwexi41M3ayrzaypIr8tZQukx32qa
	 xZw17buTn5P40Y5D3xjIsaucrCL/3+4D0LQIJz02Kb51q35kBljB/MJazETWnycn+MJEU
	 qKosn94Jybk1qeHNjDYUPkgLlzmYQ13gGpKWXnUsDOReC1NzSxtptSxG9HklB4vcO8kup
	 y/WKZKQ6xoBqWQ2QBttmHGIv4Lwvk050R9twLUNzHhp7umkvRKl4zQk4hbe1QOXFkQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCcndV9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD50606A680;
	Tue,  8 Dec 2026 12:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCcndV9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7BF1F00A10;
	Tue,  8 Dec 2026 12:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731501;
	bh=khw4zdETf6pW4Up8d/eg0wMTdNs4cK1gppWQhgo3MtM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GCcndV9xK7nHsH5Z07/W1LJIC1qeHF8TtwpE92tBLsg3OkRc0HRTvbWysX75rRVfs
	 JXgqa7rBvFk2/CH6oHJYkG55Y5gPS4Bh9nxwF70rAn0OCFFGLSIt7mwukrys9Q+w8u
	 Bs15cUX22/mLYTPfactamFcHWwBmMkIpr+InOuWdMX6LIoVU4fmamFfAXh/GwOnu9O
	 CwKlPQK1K/fzlZ1yb+SEG7pQfMDv8uhUT9F/bhJRnsDYhvEA1YNDyhY1ewPkBy06d/
	 CvZLufZdSc6vn8jbds6jb2qSp09xbRqLhr0qHl++8ZQkOyIFzW5d0BXeekBX6IAyeB
	 DgZy8H6qBIANQ==
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 08 Dec 2026 13:04:29 +0100
Subject: [PATCH v3 3/4] landlock: serialize TSYNC without exec_update_lock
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
Message-Id: <20261208-work-landlock-tsync-v3-3-1ae3f5699eff@kernel.org>
References: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
In-Reply-To: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
To: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, 
 Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=9567; i=brauner@kernel.org;
 h=from:subject:message-id; bh=hRD5y0fGqmGjb+XsDOEpFJDHjXyJcerRlILN5CmUGlw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrF/JdyaspF6iKMetJUAcVgVRNnPcXFilQ5GS+N
 ieXAslSRb6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxfyXQAKCRCOsFbVPuyx
 LXCxD/40sr8hAmEYzWiTHOIT7CbpjpvmOo9lGqSFaWtzjZd1ulGyaZB+sy8lUlYmY28kQTg7y5Z
 AK7psvXs7Hblldnmx+MM2YmSYSF6ZJTxM/rqhV02c9q9vxGWAAZzoVKoPIQcFeJf+7KYD0XLBv9
 mkdj7k6UMZ3Mje1uuc+H72NUtRcfCCOV3egAe2Zp+LUYrNxW35NGZCm5AwWezEyu3TfmCKteL5W
 vq6Nxu1jkJstYRtNlQzWwFU3rJm4w/yNlcz9Ty+++Jzc7Fbhru7FioGc0oI/KUSl963TGuGbiin
 +tcBErhR+m+zp4axOkMYzMIWqNvCIChIUcPyrxi/hLX5td5AH+ISn3k7BIZBMUTGrbIT9c1QEQq
 +Gc2aOms5X8dOnhQMmVP2u+qCCLvze2Triee8oxRcUo3U+tnZzTXpSGkrP1z5DlhU32krD1+AR4
 T0zrnqMWXMCGtnVuj8Izpi6P0bg+eUb8Bb+r8BzgbSJmWGjSuz2mXEviZ6ZA+xhUw5Ob2HCQIvp
 byyp+t35I0Fke/BAwjpjyo8bknRYdzlX/YhoweiAB+brKlydEEi1N+w8EAlI8MXcZl4hrvfGkOR
 msA1ZAojasHE0GvQqVDeidyhVLVCTg+eUDZEacGiSD/EjriLmdUtl65L1NuHKH7KQ99VnPDP51Q
 6bs4IZ8vILQ8k+Q==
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
Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/setup.c |   2 +
 security/landlock/tsync.c | 139 ++++++++++++++++++++++++++++++++++++++++++++--
 security/landlock/tsync.h |   3 +
 3 files changed, 138 insertions(+), 6 deletions(-)

diff --git a/security/landlock/setup.c b/security/landlock/setup.c
index 971419d663bb..8da8870a08e0 100644
--- a/security/landlock/setup.c
+++ b/security/landlock/setup.c
@@ -21,6 +21,7 @@
 #include "ns.h"
 #include "setup.h"
 #include "task.h"
+#include "tsync.h"
 
 bool landlock_initialized __ro_after_init = false;
 
@@ -73,6 +74,7 @@ static int __init landlock_init(void)
 	landlock_add_ns_hooks();
 	landlock_add_cap_hooks();
 	landlock_init_id();
+	landlock_init_tsync();
 	landlock_initialized = true;
 	pr_info("Up and running.\n");
 	return 0;
diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index 34ba7d109f81..aa87b745ac93 100644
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
 
@@ -484,6 +487,129 @@ static void cancel_tsync_works(const struct tsync_works *works,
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
+} tsync_buckets[1 << TSYNC_HASH_BITS];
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
+void __init landlock_init_tsync(void)
+{
+	for (size_t i = 0; i < ARRAY_SIZE(tsync_buckets); i++)
+		spin_lock_init(&tsync_buckets[i].lock);
+}
+
 /*
  * restrict_sibling_threads - enables a Landlock policy for all sibling threads
  */
@@ -492,6 +618,7 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 				      const u32 restrict_flags)
 {
 	int err;
+	struct tsync_op op;
 	struct tsync_shared_context shared_ctx;
 	struct tsync_works works = {};
 	size_t newly_discovered_threads;
@@ -511,12 +638,12 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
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
@@ -643,6 +770,6 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 		wait_for_completion_state(&shared_ctx.all_finished, TASK_IDLE);
 
 	tsync_works_release(&works);
-	up_write(&current->signal->exec_update_lock);
+	tsync_op_end(&op);
 	return atomic_read(&shared_ctx.preparation_error);
 }
diff --git a/security/landlock/tsync.h b/security/landlock/tsync.h
index 2ae4f938ca00..f1d84b84951a 100644
--- a/security/landlock/tsync.h
+++ b/security/landlock/tsync.h
@@ -9,8 +9,11 @@
 #define _SECURITY_LANDLOCK_TSYNC_H
 
 #include <linux/cred.h>
+#include <linux/init.h>
 #include <linux/types.h>
 
+void __init landlock_init_tsync(void);
+
 int landlock_restrict_sibling_threads(const struct cred *old_cred,
 				      const struct cred *new_cred,
 				      u32 restrict_flags);

-- 
2.53.0

