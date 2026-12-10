Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.226.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903044;
	b=OcyOsFN4GEavZaUQjL5AOYetOTiGAe1lXUgf7qbX1TCXEm8gz7uAywFPywG/2WpL++Rw
	 h94yvc8EwzV3KsxY9nHv4vuwK1s3sRNENl6Cbb8fKBGujfZjxccc+LCK7VQKIJ5Ww5eRc
	 zY3lV7GZ6HKVfYz0Q7aqBViW/JMP7xdlKa4ibHwcnyEqk1SH04QZdCKOUMk+j97Icij+S
	 yUMTPY4PZ9tlHDsnsDIv6bRCBuJeDqFKX+8X6lNJ8GFXopnohYopSJQfdoXc5N3SL4+O+
	 WDYxsqK3LJLLL0ZhjhpER1DU82+uHB2EtCNsXdOwfHrTsFOiPxUYrRCFtYmuKDQnY7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903044;
	h=DMARC-Filter:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=0T0mEPjbLd/xd9XFRpCpvpTvql9buPLxAhnaOJR1T50=;
	b=37+czgUbyeEcbkX35SL7uJSlvzjVFRd7XW7aSV1NmO88M3/vfisFIRxY1ZpW1Y+3VH/u
	 P5gJ5meJqeFYZcAEUMyIR3l81upClo33tYoFbGVvAodWlio99VpSFxINVifL0LgsRX7J5
	 u0S6KKywRsUc5C+pn621bFbx9XG7jw08zjSQfwI0IuVzxEFVXD23W88s6ceJErqcyCZza
	 4PQyFEpezZ9Je/g8VIlzD7UWVxRN+bqxRmb7qPeGZMTyuIYuZfvKOGNr+HCdK9BLSfKWP
	 FHsy9kVNaDQNS0jhXNlstys+tzhxFmZqT3IX/isG/tknTx3Z4zqh3tPtN5SeL9Kz4mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xiaomi.com;
	spf=pass smtp.mailfrom=xiaomi.com;
	arc=none smtp.remote-ip=207.226.244.123
Received: from outboundhk.mxmail.xiaomi.com (outboundhk.mxmail.xiaomi.com [207.226.244.123])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 307D0606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 11:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307D0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xiaomi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaomi.com
X-CSE-ConnectionGUID: RyHyH7+QR7mEggjMLofEIA==
X-CSE-MsgGUID: leNERDmtTB2YR/dTKDN9+w==
X-IronPort-AV: E=Sophos;i="6.29,89,1794844800"; 
   d="scan'208";a="198570634"
From: Hui Dong <donghui@xiaomi.com>
To: Matthew Wilcox <willy@infradead.org>, Sebastian Andrzej Siewior
	<bigeasy@linutronix.de>, <linux-rt-devel@lists.linux.dev>,
	<linux-fsdevel@vger.kernel.org>
CC: <linux-mm@kvack.org>, Andrew Morton <akpm@linux-foundation.org>,
	<tianxiaobin@xiaomi.com>, <xiaoyaoli@xiaomi.com>, <ningzuobin@xiaomi.com>,
	<ningbo1@xiaomi.com>
Subject: [RFC PATCH v3] mm/filemap: wait for the xarray lock instead of spinning on a frozen folio on PREEMPT_RT
Date: Thu, 10 Dec 2026 19:43:52 +0800
Message-ID: <20261210114352.2936-1-donghui@xiaomi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261208101743.Wu0lGvK9@linutronix.de>
References: <20261208101743.Wu0lGvK9@linutronix.de>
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
Content-Type: text/plain
X-ClientProxiedBy: BJ-MBX06.mioffice.cn (10.237.8.126) To YZ-MBX13.mioffice.cn
 (10.237.88.133)

Reclaim and migration freeze a folio's refcount while it is still in
i_pages, under the xarray lock, until it is deleted or replaced.  Without
PREEMPT_RT that window runs with interrupts disabled, so the lockless
lookups that fail folio_try_get() on the frozen folio retry only a few
times.

On PREEMPT_RT, xa_lock_irq() is an rt_mutex that disables neither
interrupts nor preemption, so the window is preemptible.  A SCHED_FIFO
reader can preempt the SCHED_NORMAL holder (reclaim, kswapd) mid-window and
retry on the frozen folio: it never sleeps, so it never joins the rt_mutex
wait list and priority inheritance cannot see it.  A SCHED_FIFO task on
another CPU blocking on the same xarray lock boosts the holder to the
waiter's FIFO priority; the holder and the spinning reader are then
equal-priority FIFO tasks on the same CPU, and SCHED_FIFO does not
round-robin equal priorities, so the holder never runs again.  The reader
also keeps its RCU read side open, which stalls grace periods.

Make a failed folio_try_get() sync with the xarray lock before retrying: the
reader blocks on the rt_mutex, priority inheritance boosts the holder, and
the retry sees the final state of the slot.  This is the same fallback
mnt_get_write_access() uses for mount_lock.  The lock is taken only on
PREEMPT_RT, where blocking replaces spinning, and non-RT kernels compile it
out.  Each lookup annotates the lock up front with might_lock() so lockdep
can catch a lock-order inversion against anything the caller already holds.

These four loops are the only ones in mm/filemap.c that go back to the same
index after a failed folio_try_get(): filemap_get_entry(), find_get_entry(),
filemap_get_folios_contig() and filemap_get_read_batch().
next_uptodate_folio() steps to the next entry instead, so it needs no
change, and ksm_get_folio() has no mapping to wait on.

Tested with a deterministic in-kernel reproducer that forces the race: a
SCHED_FIFO reader is woken inside the freeze -> removal window and looks up
the frozen folio through each of the four loops, while a second SCHED_FIFO
task blocks on the xarray lock and boosts the holder.  Without the patch the
reader spins forever in every loop; with it, every window hit took the wait
path (87k-396k hits per loop), the longest wait was 100 us, and no reader
spun.  A 7.4 hour run under continuous reclaim completed with no stall and
no warning, and a PROVE_LOCKING kernel that took the wait path several
hundred thousand times reported no lock-order problem.

Signed-off-by: Hui Dong <donghui@xiaomi.com>
---
Changes since v2:
- might_lock() is now unconditional and moved ahead of rcu_read_lock(),
  so it also catches lock-order inversions on non-PREEMPT_RT builds.
- The helper is reduced to a bare xas_lock_irq()/xas_unlock_irq() pair and
  renamed filemap_lock_xa_lock(); the xas_reset()/RCU-section dance and
  the preemptible() wrapper are gone.
- Everything is now compiled only under IS_ENABLED(CONFIG_PREEMPT_RT), and
  non-RT kernels compile it out.
- Commit message rewritten to spell out that the preemptor is a SCHED_FIFO
  task and that the task boosting kswapd is a FIFO task on a different CPU.

One thing left as-is per your call, just noting it for the record:
filemap_get_folios() and filemap_get_folios_contig() are exported, so an
out-of-tree caller could in principle reach these loops from an atomic
context and now sleep on the xarray lock where it previously just retried.

__folio_freeze_split_file() already takes xas_lock_irq() before
folio_ref_freeze() and keeps the folio frozen until the page cache entries
are updated, so it needs no change.
---
 mm/filemap.c | 42 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 5895c9a7b..9d15f8dec 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1913,6 +1913,28 @@ EXPORT_SYMBOL(page_cache_prev_miss);
  * folio_put().
  */
 
+/*
+ * PREEMPT_RT: whoever freezes a page cache folio (step A above) holds the
+ * xarray lock until the folio is deleted or replaced and unfrozen.  Without
+ * PREEMPT_RT that lock disables interrupts, so the lookup loops below that
+ * retry on a frozen folio end quickly.  With PREEMPT_RT the holder can be
+ * preempted by the very task that then retries here, and a retry loop that
+ * never sleeps is invisible to priority inheritance: the holder may never
+ * run again.
+ *
+ * So on PREEMPT_RT, when folio_try_get() fails, lock the xarray once before
+ * retrying: the reader blocks on the rt_mutex, priority inheritance boosts
+ * the holder, and the retry sees the final state of the slot.  The lock is
+ * rare, so the loops tell lockdep up front with might_lock().
+ */
+static inline void filemap_lock_xa_lock(struct xa_state *xas)
+{
+	if (IS_ENABLED(CONFIG_PREEMPT_RT)) {
+		xas_lock_irq(xas);
+		xas_unlock_irq(xas);
+	}
+}
+
 /*
  * filemap_get_entry - Get a page cache entry.
  * @mapping: the address_space to search
@@ -1930,6 +1952,7 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	XA_STATE(xas, &mapping->i_pages, index);
 	struct folio *folio;
 
+	might_lock(&xas.xa->xa_lock);
 	rcu_read_lock();
 repeat:
 	xas_reset(&xas);
@@ -1943,8 +1966,10 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	if (!folio || xa_is_value(folio))
 		goto out;
 
-	if (!folio_try_get(folio))
+	if (!folio_try_get(folio)) {
+		filemap_lock_xa_lock(&xas);
 		goto repeat;
+	}
 
 	if (unlikely(folio != xas_reload(&xas))) {
 		folio_put(folio);
@@ -2109,6 +2134,7 @@ static inline struct folio *find_get_entry(struct xa_state *xas, pgoff_t max,
 {
 	struct folio *folio;
 
+	might_lock(&xas->xa->xa_lock);
 retry:
 	if (mark == XA_PRESENT)
 		folio = xas_find(xas, max);
@@ -2125,8 +2151,10 @@ static inline struct folio *find_get_entry(struct xa_state *xas, pgoff_t max,
 	if (!folio || xa_is_value(folio))
 		return folio;
 
-	if (!folio_try_get(folio))
+	if (!folio_try_get(folio)) {
+		filemap_lock_xa_lock(xas);
 		goto reset;
+	}
 
 	if (unlikely(folio != xas_reload(xas))) {
 		folio_put(folio);
@@ -2308,6 +2336,7 @@ unsigned filemap_get_folios_contig(struct address_space *mapping,
 	if (*start > end)
 		return 0;
 
+	might_lock(&xas.xa->xa_lock);
 	rcu_read_lock();
 	for (folio = xas_load(&xas); folio; folio = xas_next(&xas)) {
 		if (xas_retry(&xas, folio))
@@ -2323,8 +2352,10 @@ unsigned filemap_get_folios_contig(struct address_space *mapping,
 		if (xa_is_sibling(folio))
 			break;
 
-		if (!folio_try_get(folio))
+		if (!folio_try_get(folio)) {
+			filemap_lock_xa_lock(&xas);
 			goto retry;
+		}
 
 		if (unlikely(folio != xas_reload(&xas)))
 			goto put_folio;
@@ -2504,6 +2535,7 @@ static void filemap_get_read_batch(struct address_space *mapping,
 	if (index > max)
 		return;
 
+	might_lock(&xas.xa->xa_lock);
 	rcu_read_lock();
 	for (folio = xas_load(&xas); folio; folio = xas_next(&xas)) {
 		if (xas_retry(&xas, folio))
@@ -2512,8 +2544,10 @@ static void filemap_get_read_batch(struct address_space *mapping,
 			break;
 		if (xa_is_sibling(folio))
 			break;
-		if (!folio_try_get(folio))
+		if (!folio_try_get(folio)) {
+			filemap_lock_xa_lock(&xas);
 			goto retry;
+		}
 
 		if (unlikely(folio != xas_reload(&xas)))
 			goto put_folio;

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.25.1

