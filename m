Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864056;
	b=aM0shJmyEsC+NZx5RdXdAdjtacazeM0IvPZOoCpJsnqjoELeHZv5b2PW3AmagZRoGvu/
	 qeH/Wfxvc76q2elExN3SWJXjPZTDSXHcoP2TzdgdkBZrBU8ken0zdM3KsDViFXcIYPJd8
	 pU8yINL0yjWOUTOZxo1qlcyPy9tqfvjs6+BDaTcCiwtUUayVtwD2+fHm8lkTk1dFfR04J
	 g55lQhAwkQiFcYWAXo2MkJuuNyGUPKgoqOCzrin9QsRQjWM+85YWDwN3gFpiEbo56L4Ao
	 NAskMfY23hBfMvC8KyZjMW0SibgT5acK2Ij5lNfgLucfanZXQ4YcrR8a1qzL0VGTMcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864056;
	h=DMARC-Filter:DKIM-Signature:Subject:Content-Transfer-Encoding:
	 Content-Type:X-Original-From:Cc:Date:Mime-Version:X-Mailer:To:From:
	 Message-Id:X-Lms-Return-Path;
	bh=X+H6e/DV3uLug5wx/yhstLtFBo05M5S4wzdhwrbR76k=;
	b=qn5XwIQDH2cruC5ZIcKN6q1bFMlGmm+tEr8A4IlJMQ+3OJBvmHeQHNoqsDuNtpBK124S
	 fzuOAj6U0KtlIVdZpSjZ9YvxrjpvLwtJ4Z1zLGbpizbMhrp42/6sKKf7TIXm7EKaJuvRM
	 +PwS5Zecgz3x7KWault5gSCOv6CDmN0mQZ0bF4FKAFBK6tlEh1AE65228EJzcDgin0wv6
	 9Ko4nWkAYYsBvm0skKmMvVLDf1n+/LIh5IYMKo+OsFoPvfNH4mP++NP8+/Dq957tIXQsf
	 746+8NI8UAdYfsE2FJiNkCMZYVVskB0mur+yihJQ1FWHY1cLFRDBo5oaCS2+U2VKztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=keG5qwur;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7226E606A333
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7226E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=keG5qwur
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797864050; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=X+H6e/DV3uLug5wx/yhstLtFBo05M5S4wzdhwrbR76k=;
 b=keG5qwurVOUth/aWHwhTRYCBcruwFJEV0VPto7Mz1HZMJWgSyAvKPWX0wdo1WbrHgfMacI
 6YAGF1tbrW85HawxFz3pSJayUHeEdkivx7yjFwcA1pePQbK7SxIGwOig7SC4QH3oFTFIdo
 aQ16fBhQd9ojDICvPZsX23FPel5TGiIXZBidZsuN+ex2mHJUAayzg5vDQddD9FqS7zlZ3v
 yZ4NqAceV6fKpqpqTP6fDKG56AAE6g9k0AKqW7epbRKgGo1l3Ph2r1OOLBtEzUnAHWSMx+
 aBGeAYYcXNGqpQfNUtZlOyXJ153B9x7bnIK6Jof2QNQSEZEkloHTgHSWt1NuTQ==
Subject: [PATCH] writeback: wake queued completion waiters on writeback progress
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Cc: "Tejun Heo" <tj@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, 
	"Julian Sun" <sunjunchao@bytedance.com>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	<linux-fsdevel@vger.kernel.org>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Mon, 21 Dec 2026 22:40:45 +0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
To: "Jan Kara" <jack@suse.cz>, "Christian Brauner" <brauner@kernel.org>, 
	"Alexander Viro" <viro@zeniv.linux.org.uk>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Message-Id: <20261221144045.20429-1-zhujia.zj@bytedance.com>
X-Lms-Return-Path: <lba+26b293a70+c994c1+vger.kernel.org+zhujia.zj@bytedance.com>

Commit 1888635532fb ("writeback: Wake up waiting tasks when finishing
the writeback of a chunk.") prevented false hung task warnings during
slow writeback by waking waiters on the active work item's ->done.
However, it missed waiters on work items still queued on wb->work_list:
when the active work has no waiter (e.g. an online memcg's
WB_REASON_FOREIGN_FLUSH or done == NULL) or uses a different waitqueue,
queued waiters such as mem_cgroup_css_free() still receive no progress
wakeups while waiting in FIFO order and trigger false hung task warnings
or panics.

Track the earliest enqueue time in wb->work_list_stamp and scan
wb->work_list in writeback_sb_inodes() only once it ages past half of
sysctl_hung_task_timeout_secs, coalescing wakeups past a quarter-timeout
to keep wb->work_lock off the normal writeback path.

Fixes: 1888635532fb ("writeback: Wake up waiting tasks when finishing the writeback of a chunk.")
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Tested in QEMU (CONFIG_PROVE_LOCKING=y, hung_task_timeout_secs=10,
hung_task_check_interval_secs=2, 2 MiB/s throttled virtio-blk), queuing
waiters behind an online memcg's ~49s WB_REASON_FOREIGN_FLUSH:

Waiter                   | Wait | Hung warns (before/after)
-------------------------+------+--------------------------
mem_cgroup_css_free()    | ~45s | 17 / 0
syncfs() (bdi->wb_waitq) | ~47s | 17 / 0

With the dm device suspended (dmsetup suspend --nolockfs, 0 writeback
progress for ~26s), syncfs() still triggers hung task warnings after 10s
on the patched kernel. No lockdep warnings observed.

 fs/fs-writeback.c                | 47 +++++++++++++++++++++++++++++---
 include/linux/backing-dev-defs.h |  1 +
 mm/backing-dev.c                 |  1 +
 3 files changed, 45 insertions(+), 4 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a29b0..d610989cfb44d 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -188,6 +188,8 @@ static void wb_queue_work(struct bdi_writeback *wb,
 	spin_lock_irq(&wb->work_lock);
 
 	if (test_bit(WB_registered, &wb->state)) {
+		if (list_empty(&wb->work_list))
+			WRITE_ONCE(wb->work_list_stamp, jiffies);
 		list_add_tail(&work->list, &wb->work_list);
 		mod_delayed_work(bdi_wq, &wb->dwork, 0);
 	} else
@@ -201,7 +203,7 @@ static bool wb_wait_for_completion_cb(struct wb_completion *done)
 	unsigned long timeout = sysctl_hung_task_timeout_secs;
 	unsigned long waited_secs = (jiffies - done->wait_start) / HZ;
 
-	done->progress_stamp = jiffies;
+	WRITE_ONCE(done->progress_stamp, jiffies ?: 1);
 	if (timeout && (waited_secs > timeout))
 		pr_info("INFO: The task %s:%d has been waiting for writeback "
 			"completion for more than %lu seconds.",
@@ -227,6 +229,37 @@ void wb_wait_for_completion(struct wb_completion *done)
 	wait_event(*done->waitq, wb_wait_for_completion_cb(done));
 }
 
+static void wb_wakeup_progress(struct wb_completion *done, unsigned long thresh)
+{
+	unsigned long stamp = done ? READ_ONCE(done->progress_stamp) : 0;
+
+	if (stamp && time_before(stamp, thresh))
+		wake_up_all(done->waitq);
+}
+
+static void wb_wakeup_queued_progress(struct bdi_writeback *wb,
+				      unsigned long now, unsigned long timeout)
+{
+	unsigned long wake_thresh = now - HZ * timeout / 4;
+	unsigned long next_stamp = now;
+	struct wb_writeback_work *qwork;
+
+	spin_lock_irq(&wb->work_lock);
+	list_for_each_entry(qwork, &wb->work_list, list) {
+		unsigned long stamp = qwork->done ?
+			READ_ONCE(qwork->done->progress_stamp) : 0;
+
+		if (!stamp)
+			continue;
+		if (time_before(stamp, wake_thresh))
+			wake_up_all(qwork->done->waitq);
+		else if (time_before(stamp, next_stamp))
+			next_stamp = stamp;
+	}
+	WRITE_ONCE(wb->work_list_stamp, next_stamp);
+	spin_unlock_irq(&wb->work_lock);
+}
+
 #ifdef CONFIG_CGROUP_WRITEBACK
 
 /*
@@ -2120,9 +2153,15 @@ static long writeback_sb_inodes(struct super_block *sb,
 		__writeback_single_inode(inode, &wbc);
 
 		/* Report progress to inform the hung task detector of the progress. */
-		if (work->done && work->done->progress_stamp && timeout &&
-		   (jiffies - work->done->progress_stamp) > HZ * timeout / 2)
-			wake_up_all(work->done->waitq);
+		if (timeout) {
+			unsigned long now = jiffies;
+			unsigned long thresh = now - HZ * timeout / 2;
+
+			wb_wakeup_progress(work->done, thresh);
+			if (!list_empty(&wb->work_list) &&
+			    time_before(READ_ONCE(wb->work_list_stamp), thresh))
+				wb_wakeup_queued_progress(wb, now, timeout);
+		}
 
 		wbc_detach_inode(&wbc);
 		work->nr_pages -= write_chunk - wbc.nr_to_write;
diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 4f10849373150..67ca66af17ed1 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -142,6 +142,7 @@ struct bdi_writeback {
 
 	spinlock_t work_lock;		/* protects work_list & dwork scheduling */
 	struct list_head work_list;
+	unsigned long work_list_stamp;	/* earliest possible waiter stamp on work_list */
 	struct delayed_work dwork;	/* work item used for writeback */
 	struct delayed_work bw_dwork;	/* work item used for bandwidth estimate */
 
diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b200..1601e0f1b3992 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -536,6 +536,7 @@ static int wb_init(struct bdi_writeback *wb, struct backing_dev_info *bdi,
 
 	spin_lock_init(&wb->work_lock);
 	INIT_LIST_HEAD(&wb->work_list);
+	wb->work_list_stamp = jiffies;
 	INIT_DELAYED_WORK(&wb->dwork, wb_workfn);
 	INIT_DELAYED_WORK(&wb->bw_dwork, wb_update_bandwidth_workfn);
 
-- 
2.39.5 (Apple Git-154)
