Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709758;
	b=3hgnyLuaw24Alr8oQVs11MwUd9QMJBLjygV48ySocgWa5SqiucLbC3LksxVXFr1WMjo7
	 rRbqcmhcZ293nAbpVYFvTx7ak8YXoIWW4zAx3Ix4yHCR1KvfwLqDiao2bqb1mZQQhGBUV
	 hQDAdCpgUfiKmTZbwYiQARYBl67lE8CzecqST/08QiXlpop9aEgoGxyo6Mx7i+4exi1Yj
	 akCnXGegoMjs5UAg1pRkC/OZcfqYOsVz7TBreNST7QKaBkz41accaol1UQq62+D8T+4Xv
	 Ay44As4eCJwjI7YSi5Awmh1bFMFPKrBadIUMmTH8CQnsdtjv57g9YGPgqGKX5VVvDew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709758;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xTwJBb7A7ryDhpdoImmsElPjnfgSG1NURXAdBY8suRM=;
	b=cxGs+SDhPtXm9QNvmTYglz2HWxoSH44s7ty5SK74pMDDTJn1jV87yRYiRG3XoHkWsTTQ
	 mSygQX8/DpCtJfcT8rriA3lxhsxDT9xwojP5xqB+oo4i1ZcH8kQVz0r54cQhIn68IhBHg
	 jHSCxCKiwPjXaZrTPrFw600j4+2iT+pNNES4jS7N/yccvV8Fb/vXklgXdtPWqOw/L8w5V
	 onrY91GUI5goRm8mgJLmcQgsIXKizap1Q2USv0Hgtdrz5r1fZfv3d/0H/4qBVGSp2pUbY
	 vn0s4gl5ldMIsaTS9R/1yK6ZwIEnnYhkfSedrNh0Eb+s5rBUgMGYvIaWT0783kyqRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=LNL+SX5Q;
	arc=none smtp.remote-ip=115.124.28.82
Received: from out28-82.mail.aliyun.com (out28-82.mail.aliyun.com [115.124.28.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3316606A31F;
	Thu, 31 Dec 2026 09:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3316606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=LNL+SX5Q
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798709747; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xTwJBb7A7ryDhpdoImmsElPjnfgSG1NURXAdBY8suRM=;
	b=LNL+SX5Qoq1aQ7bzfWkxDpFVqDjJ4sQAeuNSYCvgPlPGBQE5+P1Pc91HCYAhznlS4r/k6TZXVNDvfAfn4QXk1xnM3a4UrCxKTLyukuTstKkzQOqUPV0KHGs4fiWnXYbKaLZbcBMhuZ9Xm60cewC/rDUIj+syifio5U61WA/+4G6PS0PNM9GcLCyfZJ880fhsPfPnr7xyDyMmtiHHmR/ZW/yx3ZhKX2riRIiL3AvVE/1DMzqIE+7/u1yo8IkpSE5L5ybbVbO5fls6nhzLlcnOh3OglKvXkMhuwRuWqstC9Q8xU+ZgqnzAG8eUslLzbgbu/2HOmaKzUKQozLGsgOyoJA==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.340667-0.000117393-0.659216;FP=4327170118278319350|1|1|1|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=ck@hitmux.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kaRkyML_1798709742;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaRkyML_1798709742 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 17:35:46 +0800
From: Cao Kai <ck@hitmux.com>
To: Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>
Cc: Alexander Aring <alex.aring@gmail.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH] filelock: avoid second scan of flc_posix list in posix_lock_inode()
Date: Thu, 31 Dec 2026 17:35:38 +0800
Message-ID: <20261231093538.468621-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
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

For non-F_UNLCK requests, posix_lock_inode() currently traverses
ctx->flc_posix twice under ctx->flc_lock: first to check for conflicts
against other owners, and then a second time from the head of the list
to locate the first existing lock owned by the caller.

Factor the overlap and conflict check into __posix_locks_conflict(),
check posix_same_owner() explicitly during the conflict-detection pass,
and record the first same-owner entry in first_same (resetting it at
retry: in case an expirable lock drops ctx->flc_lock).  Keep the
separate owner lookup only for F_UNLCK requests.  When no same-owner
lock exists, skip the owner-processing loop and jump directly to
insert: (handling tail insertion or the FL_EXISTS -ENOENT unlock check)
using an explicit list_head pointer for insertion and split placement.

This is a small, zero-memory-overhead cleanup that removes an
unconditionally redundant list walk and shortens ctx->flc_lock hold
time on every non-unlock posix_lock_inode() call, independent of any
future flc_posix data-structure rework.

Verified on linux-next (next-20261221) with W=1, sparse (C=2), and
regression suites on both non-debug SMP and LOCKDEP+PROVE_RCU+KASAN+
DEBUG_LIST kernels (0 warnings/splats): local tmpfs and ext4 POSIX/OFD
semantics (merge, split, downgrade, upgrade, multi-range replace,
deadlock -EDEADLK, concurrent multi-process/thread stress), NFSv3
(NLM), NFSv4.2, and cross-protocol NFSv4/NFSv3/local lock conflict and
wakeup checks.

In a 4-vCPU non-debug KVM VM with N distinct OFD owners on a single
inode (10 symmetric AB/BA interleaved rounds per arm), median latency
(ns/op) for separate lock-only, unlock-only (unchanged control), and
combined lock+unlock operations:

  N owners | lock-only (base -> patch) | unlk | lock+unlock (base->patch)
  ---------+---------------------------+------+--------------------------
       256 |  3904 ->  2509 ns (-35.7%)| +2.7%|  6397 ->  5075 (-20.7%)
      1024 | 14193 ->  7800 ns (-45.1%)| +1.5%| 22048 -> 15892 (-27.9%)
      2048 | 28172 -> 14576 ns (-48.3%)| +1.3%| 42406 -> 29204 (-31.1%)

(N=2048 row reports tail existing-owner medians; new-owner lock-only
baseline also exhibited cache-thrashing spikes up to 61.7 us vs steady
15.2 us patched, while unlock-only stayed within +/-2.7% across all N.)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
 fs/locks.c | 68 +++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 50 insertions(+), 18 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 9968ad600..e44859406 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -952,26 +952,34 @@ static bool locks_conflict(struct file_lock_core *caller_flc,
 	return false;
 }
 
+/*
+ * Determine if lock sys_fl blocks lock caller_fl. Callers must have already
+ * verified !posix_same_owner(&caller_fl->c, &sys_fl->c).
+ */
+static bool __posix_locks_conflict(struct file_lock *caller_fl,
+				   struct file_lock *sys_fl)
+{
+	/* Check whether they overlap */
+	if (!locks_overlap(caller_fl, sys_fl))
+		return false;
+
+	return locks_conflict(&caller_fl->c, &sys_fl->c);
+}
+
 /* Determine if lock sys_fl blocks lock caller_fl. POSIX specific
  * checking before calling the locks_conflict().
  */
 static bool posix_locks_conflict(struct file_lock_core *caller_flc,
 				 struct file_lock_core *sys_flc)
 {
-	struct file_lock *caller_fl = file_lock(caller_flc);
-	struct file_lock *sys_fl = file_lock(sys_flc);
-
 	/* POSIX locks owned by the same process do not conflict with
 	 * each other.
 	 */
 	if (posix_same_owner(caller_flc, sys_flc))
 		return false;
 
-	/* Check whether they overlap */
-	if (!locks_overlap(caller_fl, sys_fl))
-		return false;
-
-	return locks_conflict(caller_flc, sys_flc);
+	return __posix_locks_conflict(file_lock(caller_flc),
+				      file_lock(sys_flc));
 }
 
 /* Determine if lock sys_fl blocks lock caller_fl. Used on xx_GETLK
@@ -1208,11 +1216,13 @@ static int posix_lock_inode(struct inode *inode, struct file_lock *request,
 			    struct file_lock *conflock)
 {
 	struct file_lock *fl, *tmp;
+	struct file_lock *first_same;
 	struct file_lock *new_fl = NULL;
 	struct file_lock *new_fl2 = NULL;
 	struct file_lock *left = NULL;
 	struct file_lock *right = NULL;
 	struct file_lock_context *ctx;
+	struct list_head *before;
 	int error;
 	bool added = false;
 	LIST_HEAD(dispose);
@@ -1237,16 +1247,23 @@ static int posix_lock_inode(struct inode *inode, struct file_lock *request,
 	}
 
 retry:
+	first_same = NULL;
 	percpu_down_read(&file_rwsem);
 	spin_lock(&ctx->flc_lock);
 	/*
 	 * New lock request. Walk all POSIX locks and look for conflicts. If
 	 * there are any, either return error or put the request on the
-	 * blocker's list of waiters and the global blocked_hash.
+	 * blocker's list of waiters and the global blocked_hash. Also record
+	 * the first lock with the same owner to avoid a second scan below.
 	 */
-	if (request->c.flc_type != F_UNLCK) {
+	if (!lock_is_unlock(request)) {
 		list_for_each_entry(fl, &ctx->flc_posix, c.flc_list) {
-			if (!posix_locks_conflict(&request->c, &fl->c))
+			if (posix_same_owner(&request->c, &fl->c)) {
+				if (!first_same)
+					first_same = fl;
+				continue;
+			}
+			if (!__posix_locks_conflict(request, fl))
 				continue;
 			if (fl->fl_lmops && fl->fl_lmops->lm_lock_expirable
 				&& (*fl->fl_lmops->lm_lock_expirable)(fl)) {
@@ -1294,13 +1311,26 @@ static int posix_lock_inode(struct inode *inode, struct file_lock *request,
 	if (request->c.flc_flags & FL_ACCESS)
 		goto out;
 
-	/* Find the first old lock with the same owner as the new lock */
-	list_for_each_entry(fl, &ctx->flc_posix, c.flc_list) {
-		if (posix_same_owner(&request->c, &fl->c))
-			break;
+	/*
+	 * F_UNLCK skips the conflict loop above, so locate the first existing
+	 * lock with the same owner here.
+	 */
+	if (lock_is_unlock(request)) {
+		list_for_each_entry(fl, &ctx->flc_posix, c.flc_list) {
+			if (posix_same_owner(&request->c, &fl->c)) {
+				first_same = fl;
+				break;
+			}
+		}
+	}
+
+	if (!first_same) {
+		before = &ctx->flc_posix;
+		goto insert;
 	}
 
 	/* Process locks with this owner. */
+	fl = first_same;
 	list_for_each_entry_safe_from(fl, tmp, &ctx->flc_posix, c.flc_list) {
 		if (!posix_same_owner(&request->c, &fl->c))
 			break;
@@ -1396,6 +1426,8 @@ static int posix_lock_inode(struct inode *inode, struct file_lock *request,
 	if (right && left == right && !new_fl2)
 		goto out;
 
+	before = &fl->c.flc_list;
+insert:
 	error = 0;
 	if (!added) {
 		if (lock_is_unlock(request)) {
@@ -1410,8 +1442,8 @@ static int posix_lock_inode(struct inode *inode, struct file_lock *request,
 		}
 		locks_copy_lock(new_fl, request);
 		locks_move_blocks(new_fl, request);
-		locks_insert_lock_ctx(&new_fl->c, &fl->c.flc_list);
-		fl = new_fl;
+		locks_insert_lock_ctx(&new_fl->c, before);
+		before = &new_fl->c.flc_list;
 		new_fl = NULL;
 	}
 	if (right) {
@@ -1422,7 +1454,7 @@ static int posix_lock_inode(struct inode *inode, struct file_lock *request,
 			left = new_fl2;
 			new_fl2 = NULL;
 			locks_copy_lock(left, right);
-			locks_insert_lock_ctx(&left->c, &fl->c.flc_list);
+			locks_insert_lock_ctx(&left->c, before);
 		}
 		right->fl_start = request->fl_end + 1;
 		locks_wake_up_blocks(&right->c);

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.47.3

