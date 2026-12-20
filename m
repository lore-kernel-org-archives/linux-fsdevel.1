Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797767330;
	b=5exS+3qjDDpSSL23CFVI/OM+N48Dr1M/of4PP4BZYZY4Muu0wUxx0xw5p+12okvuluPc
	 QPnogQKmchSUwgq9dnG2jN1A25W1dATaIquZpcYwAS4xNdG9iuxJTeAwFq+uYulK5AxG9
	 UiKC6sbuV2P4yqVXgWLhK8WJGHnRy13Lj/tkjTWFPTJ1y2zi59amihp/gl55Vx8bjx5RL
	 23iZswQfBLlb2SmTCwxC32bBhoJRNnC9eJpnKv+zrtB4pJ9IFA2Lcv6clgo7ii7wG1iUa
	 cj62rsfjCjg87Bj9z1ekk3qVQ4g4OW8aLv90egEoyxNhqTjkUsW3HZD6Jd03ZVGLMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
	b=lxoxMNrC3/nJTRlOnGhJIMEoCBMcV5ReHfTI+5xAcsAuOMzee/ehae8mPUQlNrUU5UQZ
	 5bwamQOe3ZVtCSWRCum9xnGB/lYIeIhRETd4zkFccFhpQ1Jlk1sTkuJ8ZeAWFvPjpXSYI
	 dS4GjvL+2JVvcHFdQF1+UTzCp2I6wTS20416N7TFo2+e05hPUM1qrLWQC/gaiNVQCdG4S
	 Z2Ovrh7bKZPnVOP89sEcIq439VjEPaot3GUstNCRwPM1vfwL/WVCmnr/bvIOEzNL2RJfS
	 5SkbhPd6PMoE6YjfJPul8oRbFDA3njtnhcB4LMP7dW9Vh6u8S5jqxtqR7HVRF61XWMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CsU6dkgE;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DB3606A31A
	for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 11:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CsU6dkgE
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f557f9bbceso22077375ad.2
        for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 03:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797767329; x=1798372129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
        b=CsU6dkgE8Dy/5h/EPNIhau3eOZGCAIaufCK2uq1ndlOP+5uW+enbtMzQexckhg+MnI
         wDJWPLJnIoPQQkYwUgLW0iLyAbjYlFWRR52ofGhk06rLwurypkszsViQ+x0AlnGOWUvj
         77bu9MHM10O/pHkbF3EN3Zt5Jw97+sxdIqGNVnTiJryQd6mKfFpe/cYgp3r5nq6L/VzH
         Jleu3N1O2kOrHlKvP7R4EtQvUn0d/OPmYj/34tc9j+UfPKy+4igAEH4Ub4PEqU4YXINW
         3IR4mzx7T8SL7zJeVJ9MPRU6SKrXMQOq3cE0t3HlVex0+kWSjQBnd0PYWGH8y5jWSfak
         8sUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797767329; x=1798372129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
        b=BULrXhrl6Pjwx5Fk558++wt7x9ifjppgmWJRrJTfv73zM+cQtajYxieI6ONmLMSSsD
         6RmZIOdNWgaOIXdacD0MgX5sCf/Rgf3WwiTdSqIUvg/gcslDmMihAeztcUhv+pRvSZwH
         HtkGZbTd5GMWpVp4CTFFoCt0Sij6hADlNI16V7qzBcsGWPQWCHPm6Gw/mIoG5VPyBVAJ
         RJR1iO4t3EcXazviBreLDJ8XvimLx46CfBSKbyvALmqXA4biHf/lF7tg9F6w04lLF1wz
         nYrNrJLNoxiOm40yh6mf5vxAA6ZVZ35mthmsArpv0qaNK+w8T/7XiX66x6y124nilU/3
         pC8w==
X-Forwarded-Encrypted: i=1; AL+hErFKiGjvRrdCk+u1cC1xU8+rw7DwC9mGTzK/sZ+ldE1d83GoY34qc2mHdOCHoRVigeMKiX+UtUCgab0MgvFz@vger.kernel.org
X-Gm-Message-State: AB4q+uFjVpd5FWrRpA9UYsqLd0xnxfLMfTwy9ZL+TrSIKTF4cd5CaCW1
	nk8sHqcwdZWR31fYjE+zMQAnjnTCDEp5ESePAWGO/ExKGmyyOrwIhO2MlCHwkfauz0E=
X-Gm-Gg: AZFdTZfR3Nswkt1cdflsKj7KJIXV6d93VD/hrKmaMbGZ4Ljvb7uoGb4BrSYKbCytWoC
	mdJbf5G6hdz7lcEsbo+31v9238vskTZhI6s+12YYe35wyiIlchjwj5n7O9cHJpm45wm6CjsawJK
	K9nDnNhyOcWBfmW42AJ3MnbhA6mZQ7dX+nhBGrbI+NsxGoELcvSZF6OuxnEmZ7cPi75NXVR8prP
	CAH03CycZMU4B3gdTQ3gG/Llkm01cuwmz0IBN9+iYoZo2fCvCWSfVyCyutLKagFrWkzSutFfgtI
	wSR8Dz+oSjWfsW1qIoAcqvOJWyqaVaAQLetjk84SZzKslVcGoMrbK113UXhW1TjFFGGpLpcMMR5
	oHeOYQ/WyabklrllmdqhxIen52VFNCLn+0/ElOupIlMpFOpaluZSXm9en73Sp4bS7oiBoqyWUqB
	pbn0eTSU1mBoty2O62RZVqcaGRuCozu+txV+Gw/SCZlu4nUbwRb2nkfDrquHJ3/bbPKLvKhs1rL
	iErbh2hvPTIZ4sfNxZGHIs3HaUh62hZZNSVKf1vvBhE74A1fDDhK9vGr7y9noHLwGyoJ7kkbFZS
	SOvJEMBS33z7LnpdoZ2BsVsJxQDs8Ai4CQnnB8/YgWwwiOoNbjSmcKu388A9CstkI6J3zz+RH9n
	U
X-Received: by 2002:a17:902:fc4f:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f590d50c16mr34509735ad.28.1797767328907;
        Sun, 20 Dec 2026 03:48:48 -0800 (PST)
Received: from localhost ([116.132.239.98])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm2677455ad.29.2026.12.20.03.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:48:48 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Tejun Heo <tj@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] backing-dev: convert cgwb_release_mutex to rw_semaphore
Date: Sun, 20 Dec 2026 19:48:42 +0800
Message-Id: <20261220114842.3175722-1-sunjunchao@bytedance.com>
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

Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
concurrent cgwb_release_workfn() executions.

Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
writeback structures on the same bdi can execute concurrently across
CPUs.  Using a mutex serializes all of them: if one worker stalls in
wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
cgwb_release_workfn() workers on that bdi block behind it, delaying
memcg/blkcg teardown across the host.  We have observed this in
production, with multiple cgwb_release_workfn() workers blocked in
D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().

All operations performed by cgwb_release_workfn() under the lock act on
per-wb state or are already synchronized internally (wb->work_lock is
per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
exclusive synchronization against in-flight cgwb_release_workfn()
workers.

Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
the read lock in cgwb_release_workfn() and the write lock in
cgwb_bdi_unregister().

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
Changes in v2:
- Fix bogus From: header left over from a temporary git repo.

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

