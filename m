Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670839;
	b=beHZik5ZoMLh3XKNEvbe/S0tm9g8fbojuLHmsshPgKkRGRaOPlhIqR+7Re46B3884MyR
	 t1Zutj0Rn1FzAavUVpG/zG2BztUILw3Alm3D0f5bsO5fvT5f7uWM7/qIa0qiwZO7zvDJU
	 Ly1EyOBWfLaEvgjwhgmmYo+jg0QecSnj+09tGx4x4mujFkHGt1ft3de6z7rmKEta4J0RH
	 ReoCWEXabCkra1i0tgQcLr57TWiGDpGtmSNcywlTZFwnJXWilkShyPCnuqwkO/fhPQ+Tl
	 QO80emjXBqLFaYe/aaLvsL5pG4YRlv09famvaWwYI1tB4xTbP/xQTa4LSrGcc/BDUOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/vk117B/ZVvVQsZ0SD8R6HZOVziGxjo1niu4pKvq9Ms=;
	b=vgBCINiv1DMmBEWAu+t1RX74vjQrG28btb1RMgKBFlaLd5Ug4l5nYx+91JIuYf5s8rS6
	 QfKNuWUt/dw979Ue2JXF59+0Kj7Rl3er3bPPOnpqqL8u0fmBmyP+v1lK5bXqovkfSo4/D
	 DGHN06d3s2+CtsjSb0Gca3YlW2z5AN9gTNGQcsjxXQi88//Dgm0yQTiPtgaGAlzJ73/GU
	 y8lBmfnEYVkDXvT5o1F5dVG0E1eFzrsJZSWylfCd04wbi0V8gZ8vH7MtGQttMdGYmrelh
	 WUCBDJBRyqEKf0ctC7l9B3FkPblNJh5whKwpRqOdXF2iYPSXt6b1JUi5fx1wFrqukBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ma4bN6XH;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9838606A33D
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 09:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9838606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ma4bN6XH
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1901273b3a.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 01:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797670838; x=1798275638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vk117B/ZVvVQsZ0SD8R6HZOVziGxjo1niu4pKvq9Ms=;
        b=Ma4bN6XHlUdl8LbQrTgMxjth6sXSGsWt3GHF2ZxziTC7wY08wocVQOlK7VXOygrdTN
         4jnRe7wSETqCzShpkyiyZkHu7qg2VtZdls3ADr8y4CzGTIlegQ2STH7HZWg1FBsYSaRg
         VpgC0TdMQYcwy3UfWnSSrT9UpBW6+PPpYxUQlVE0KGyLOi1Mq36qD66ovTO1vVD4seuf
         aRjNsfjcz2PolJ/RxTmDE2bFdePekgI+wZ6TzWXXSrddDK/VJ352Oo1o1Xa2RUydx+BB
         wIyoVHOE4ZWY3yx0m9BeSyvufV20HSX/YB36qgQ38xqA9KbzcdwNg4jCJYSW4RFCXa2L
         J3wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797670838; x=1798275638;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vk117B/ZVvVQsZ0SD8R6HZOVziGxjo1niu4pKvq9Ms=;
        b=NdBdhuR3iV/lVcYtnprVMC7dJvjUtOwyt8xeegixnEV6hsgq/+lZmQ4gRZTmykN8uF
         giuczenrel8COM08ybBWI7xLY7yBAas23Sv9LoxafmxBiHSdYMNKMkR/9uK3sSwhWmht
         UBeuM4kTVaRwKbMjdpHBi0ZEuorvok9Yma1/kJx1Roq+cNkjDGyn46fTNreDwXtXogLJ
         UdnQ9qKPjBT2DyM984qYJf9k7i4JMKX9FO2bQ6W799Y5r7MG9lYlBqGFvMPFQgprAP9x
         FP2U1/976a3xd/OsNcpq+2wXlLOjTu2nvwkT/AroDRd2D2j+5D7F69ILnAUvkd0TaySA
         paug==
X-Gm-Message-State: AB4q+uHf6+FloHinwlqH8GOkQaB/QLchALdN/uJs0W434aF4nKUjiqi0
	y25gKAZO5/6+lEC32mlOH81o45pwx5pk2vjfZxcBdtBJZlDWrjNstmV6d6Kh4YcC2T20dD1cnZJ
	TcLFNO1A=
X-Gm-Gg: AZFdTZcvVWvx2nP52yBIZldWUDMJ0Xx7OVJYiXp9JDAb8rKZCyW0ST3ieI56V64Br+0
	a7t+bMJa3/q20ZZ7l/ylw0fxmJxppElZ34U3FqhVwSIerDUcucYd4dEm5A+qJdo9wGEa6VzxGud
	CgfdnP0rQkvbNG4LcdnzvVWFz1Pmp3Q458WdZ5qJlNQnFrD6ts9B9J+7V/W677nwS0BKb3gbLOs
	l/K7hHtCnKWM3gq5BWFEdWOfvTUxjrJSPnKtRIMBK4p4HtB1hwqXsLYD8v81QLD3xQa5wYeEhnF
	P2NhG8VsIiHOVDESdY9nuLmC3YHqm+LRnURQ+dukrmaPki3YLIztAi9iiZzj/OfIY7ToD2r3fnd
	oTU2qC4I9HhGid1G2TjmJeeNznXkj0XMjx5vXb7BbJ/vhssZ+dQFrlb6rsJvQPSMOClQl7PNhmk
	HQkuenkOwSlsfOaHiyfFVVVG5su/JSm+DrH5b5n8gZPj3xIQaloP5hXtUF+20zXbmen3t1oJ7vz
	ZBjacAz+yyXhcJvCXXDVQhykwmck2C/yZ/iPkZ8/usJxFIrmKYLUW8vd7UssWbhB8hD9Tr5/00U
	T7hnkeDQEnxfeiWhtb2iY4djw+0ZrVbpkTZqzTKX/3dPUgE4tM00lRo=
X-Received: by 2002:a05:6a00:348d:b0:8e3:beab:f56d with SMTP id d2e1a72fcca58-8f2460c9e97mr968700b3a.41.1797670835400;
        Sat, 19 Dec 2026 01:00:35 -0800 (PST)
Received: from localhost ([116.132.239.39])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm821630b3a.39.2026.12.19.01.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:00:35 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org
Cc: jack@suse.cz,
	tj@kernel.org,
	akpm@linux-foundation.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org
Subject: [PATCH] backing-dev: convert cgwb_release_mutex to rw_semaphore
Date: Sat, 19 Dec 2026 17:00:29 +0800
Message-Id: <20261219090029.757805-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

From: Kernel Developer <dev@example.com>

Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
concurrent cgwb_release_workfn() executions.

Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
writeback structures on the same bdi can execute concurrently across
CPUs.  Using a mutex serializes all of them: if one worker stalls in
wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
cgwb_release_workfn() workers on that bdi block behind it, delaying
memcg/blkcg teardown across the host.

All operations performed by cgwb_release_workfn() under the lock act on
per-wb state or are already synchronized internally (wb->work_lock is
per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
exclusive synchronization against in-flight cgwb_release_workfn()
workers.

Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
the read lock in cgwb_release_workfn() and the write lock in
cgwb_bdi_unregister().

This could fix some of the hung tasks we've observed in production.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 include/linux/backing-dev-defs.h |  2 +-
 mm/backing-dev.c                 | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 4f1084937315..0fc4f15a3e14 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -197,7 +197,7 @@ struct backing_dev_info {
 	struct list_head wb_list; /* list of all wbs */
 #ifdef CONFIG_CGROUP_WRITEBACK
 	struct radix_tree_root cgwb_tree; /* radix tree of active cgroup wbs */
-	struct mutex cgwb_release_mutex;  /* protect shutdown of wb structs */
+	struct rw_semaphore cgwb_release_rwsem; /* protect shutdown of wb structs */
 	struct rw_semaphore wb_switch_rwsem; /* no cgwb switch while syncing */
 #endif
 	wait_queue_head_t wb_waitq;
diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b20..7e413483ff7c 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -614,7 +614,7 @@ static void cgwb_release_workfn(struct work_struct *work)
 						release_work);
 	struct backing_dev_info *bdi = wb->bdi;
 
-	mutex_lock(&wb->bdi->cgwb_release_mutex);
+	down_read(&wb->bdi->cgwb_release_rwsem);
 	wb_shutdown(wb);
 
 	css_put(wb->memcg_css);
@@ -623,7 +623,7 @@ static void cgwb_release_workfn(struct work_struct *work)
 	blkcg_unpin_online(wb->blkcg_css);
 
 	css_put(wb->blkcg_css);
-	mutex_unlock(&wb->bdi->cgwb_release_mutex);
+	up_read(&wb->bdi->cgwb_release_rwsem);
 
 	fprop_local_destroy_percpu(&wb->memcg_completions);
 
@@ -836,7 +836,7 @@ static int cgwb_bdi_init(struct backing_dev_info *bdi)
 	int ret;
 
 	INIT_RADIX_TREE(&bdi->cgwb_tree, GFP_ATOMIC);
-	mutex_init(&bdi->cgwb_release_mutex);
+	init_rwsem(&bdi->cgwb_release_rwsem);
 	init_rwsem(&bdi->wb_switch_rwsem);
 
 	ret = wb_init(&bdi->wb, bdi, GFP_KERNEL);
@@ -862,7 +862,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
 		cgwb_kill(*slot);
 	spin_unlock_irq(&cgwb_lock);
 
-	mutex_lock(&bdi->cgwb_release_mutex);
+	down_write(&bdi->cgwb_release_rwsem);
 	spin_lock_irq(&cgwb_lock);
 	while (!list_empty(&bdi->wb_list)) {
 		wb = list_first_entry(&bdi->wb_list, struct bdi_writeback,
@@ -872,7 +872,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
 		spin_lock_irq(&cgwb_lock);
 	}
 	spin_unlock_irq(&cgwb_lock);
-	mutex_unlock(&bdi->cgwb_release_mutex);
+	up_write(&bdi->cgwb_release_rwsem);
 }
 
 /*
-- 
2.39.5

