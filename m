Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343983;
	b=WcssdpEER8SgXg9Ng3uS94Qhxws6P2mRFfIW9qVZWOP6b7ewrGLUfn6Uv9HsgvzlJ666
	 w/E+CwGJEww21EKnjj8ik35DvoTqP3ilLQie9KYeXVNIyYA3CwQvf651d/ZvfPZwgat2c
	 qDbggkt3iNrfG2+imfan+0nKjyVFJOQMxjWXgPbnDgacQrfZ28BlpY9oVytuJTR469Ed0
	 14Z4UfsBkjCSgciBV+roZ00EHRVunBBQa0BBYx9o3kLBY/7d/5E8nZx9dnWp23GVj18oj
	 jvjpGgFf402cedMGXMB6HvVJN0gQbU7AOd5TdoB9xSkhAc/+JuBOjis344JGW4svUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343983;
	h=DMARC-Filter:DKIM-Signature:Message-Id:References:X-Mailer:Date:
	 Mime-Version:Content-Transfer-Encoding:In-Reply-To:To:Cc:From:Subject:
	 X-Original-From:X-Lms-Return-Path:Content-Type;
	bh=UvnfpHbHC9zguuaw/EXKnR26xFs1ricX6JW+/qrcyo4=;
	b=ZWxkdlcmJ73iD62wpmWK72h5LtqWe7vxmpxgwr0JmKqfTltPTt2zH/+m5EU3NAqzjILj
	 TCBjm5oI6WyrG2CbwKuM7LhZ9mgBk4W1CbvRTv/37dAVY0ts+Ww6fngHWKo7MD2nCZr/v
	 qfMRf3esZk9SAf7mzgIm/polQ1sp2YmjArMxc8Q1w37IG/imDVQMq2+8NjwYTZOGsA6e8
	 Xmuc/qJNakMDwW2Rivkllsr1leaTcoLvCbPUOcBDZJto5j0UBLu14ejd7Bqq+PHJHj4n4
	 1OfZW4nyK12Eu5nrOM++rS8P+gZF/0AkwZTFiqPAqoz77vvgiZ3vdnp0rfcDfhE0eFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=agwekykJ;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BBE606A324
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 14:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BBE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=agwekykJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797343978; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=UvnfpHbHC9zguuaw/EXKnR26xFs1ricX6JW+/qrcyo4=;
 b=agwekykJ7RHuAvRcGjFTzNhxzOwE9E17L9usNvNyKbX9SQovs0gK+y9j9VhUR6P7nV0nqu
 70MkWW/wMcWkFC2CLMv+3o7VUB8uLxNJ83OFhkbHmDh43XtMkKnrO/bhqeJhoF1Pz54217
 GZ1RMI/FtUHPwDBzRBOdZ7LwV9x1IO757Te2UHdI4rcBcUkxFbWpZLj6tNQDkVgx0KxrpF
 c2hY/PCsU6dO6zU+ounP/4iQJcOi0sZk1Zrw/1qqX2Xq5GSUh75bDYo7H4CefKGRfUY/Ts
 p43bpVIeRBIVbj6cZvhn5KFcP513oNWI/sMUOg2RdKLxvaXGvfKjxSAG08MinQ==
Message-Id: <20261215141252.22749-1-zhujia.zj@bytedance.com>
References: <20261214124906.60735-1-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Date: Tue, 15 Dec 2026 22:12:52 +0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261214124906.60735-1-zhujia.zj@bytedance.com>
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, 
	"Tejun Heo" <tj@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: <linux-fsdevel@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH v2] writeback: yield wb_switch_rwsem in process_inode_switch_wbs()
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
X-Lms-Return-Path: <lba+26b214ae8+12abf2+vger.kernel.org+zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8

process_inode_switch_wbs() holds bdi->wb_switch_rwsem for read across an
entire isw batch, keeping it held across mid-loop cond_resched() and any
preemption between unlocking the wb list_locks and up_read().

On busy storage/container colocation and short-lived container hosts, a
batch of up to 126 inodes with many dirty folios can be rescheduled or
preempted repeatedly while scanning i_pages. The accumulated runqueue
delays keep wb_switch_rwsem held for seconds, or even trigger hung-task
warnings under heavy CPU contention, stalling sync_inodes_sb() writers,
subsequent switch workers, and cgroup_writeback_umount().

When need_resched() is set with inodes remaining, break out of the loop,
drop both list_locks and wb_switch_rwsem under preempt_disable(), and
cond_resched() before reacquiring the locks for the remaining inodes.

4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):

                                        Before           After
  sched_switch holding read lock            51               0
  wb_switch_rwsem hold p99/max   4.7 / 11.4 ms    0.5 / 0.8 ms
  sync_inodes_sb() wait p99/max   3.5 / 8.7 ms     11 / 181 us

Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Changes in v2:
- Defer wb_wakeup(), wb_put_many(), iput(), and cgroup_writeback_unpin()
  until the full batch finishes instead of running them per chunk,
  avoiding redundant flusher wakeups/refcnt updates and mid-batch iput()
  blocking while I_WB_SWITCH remains set on unswitched inodes. (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261214124906.60735-1-zhujia.zj@bytedance.com

 fs/fs-writeback.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a29b0..de1ba8dbafd50 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -524,17 +524,13 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 {
 	struct backing_dev_info *bdi = inode_to_bdi(isw->inodes[0]);
 	struct bdi_writeback *old_wb = isw->inodes[0]->i_wb;
+	struct inode **inodep = isw->inodes;
 	unsigned long nr_switched = 0;
-	struct inode **inodep;
 
 	/*
 	 * If @inode switches cgwb membership while sync_inodes_sb() is
 	 * being issued, sync_inodes_sb() might miss it.  Synchronize.
-	 */
-	down_read(&bdi->wb_switch_rwsem);
-
-	inodep = isw->inodes;
-	/*
+	 *
 	 * By the time control reaches here, RCU grace period has passed
 	 * since I_WB_SWITCH assertion and all wb stat update transactions
 	 * between unlocked_inode_to_wb_begin/end() are guaranteed to be
@@ -544,7 +540,9 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 	 * gives us exclusion against all wb related operations on @inode
 	 * including IO list manipulations and stat updates.
 	 */
-relock:
+again:
+	down_read(&bdi->wb_switch_rwsem);
+
 	if (old_wb < new_wb) {
 		spin_lock(&old_wb->list_lock);
 		spin_lock_nested(&new_wb->list_lock, SINGLE_DEPTH_NESTING);
@@ -558,19 +556,26 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 		if (inode_do_switch_wbs(*inodep, old_wb, new_wb))
 			nr_switched++;
 		inodep++;
-		if (*inodep && need_resched()) {
-			spin_unlock(&new_wb->list_lock);
-			spin_unlock(&old_wb->list_lock);
-			cond_resched();
-			goto relock;
-		}
+		if (*inodep && need_resched())
+			break;
 	}
 
 	wb_io_lists_depopulated(old_wb);
+	/*
+	 * Release wb_switch_rwsem before enabling preemption so a pending
+	 * reschedule on spin_unlock() does not preempt us with the read lock
+	 * still held.
+	 */
+	preempt_disable();
 	spin_unlock(&new_wb->list_lock);
 	spin_unlock(&old_wb->list_lock);
-
 	up_read(&bdi->wb_switch_rwsem);
+	preempt_enable();
+
+	if (*inodep) {
+		cond_resched();
+		goto again;
+	}
 
 	if (nr_switched) {
 		wb_wakeup(new_wb);
-- 
2.39.5 (Apple Git-154)
