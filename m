Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652598;
	b=so8tBKplalXpiiqlCu8S7m1NhHccKKmntYSsMbS+AAHGyKT8DztEHNOwKPxC3lzBuXCm
	 QxNZguTsQAD5So920Y9yA2oYZFWLjyBEfvTEd04lchdXvOHwyM9eebbi8/CW52QrjO7jl
	 UcbSReZ0Ak9HyI+QBeUBxIssyTsNzhP5WgGnwuZccCjgTiMttf+YvMI/s9eSSxSmUQK0v
	 J7jpw9GjBBQ67Uh92KR48eBfPYvKr+yMuPAGmyJ2U7ppM0q4LZDcU3QjgTofjIb2jVH7S
	 t28ASFmhZJBZDx/JzeKNoj260bDI0DWOZThDpWLsSXR94IMvXcwolcD/dROJwOqayCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652598;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eRZQFK25fg0kq6E3ZyFW9mxWS3hRYrC88f/myxIfS9E=;
	b=aJiOqcEq+p09cFka4YP/rnf+xiu5oLXBdUxfqlGR1V7M3czBM3V1IAkuIhgYt37DYn1v
	 2YprLfNtfHMOzn94eVp8HynJBm0AucAalIb191aZtpcZRTy4YRLU8P+HMXuzd5P81K03v
	 2oLY31WdJ8FoLs2TqZ41WAPHA3eScfA9IXFt+vJXrOXE9HstStWLzZcLjY83UrToaxsju
	 Tvg/1Gtohs1WcZZ5Bt6zA3rAy1v5ftAHq1xQ0RNPdoaXKWPGnNaH44Y9hvMdUEX3XKz9P
	 vhlSO35XF3oMcyHyToo9rqeH6DdLGGtaouktYQ982pNYMXW5Ud/Zh350cSXqgqs8h7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mgbj5l5y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03313606A333;
	Mon,  7 Dec 2026 14:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mgbj5l5y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793ED1F00A07;
	Mon,  7 Dec 2026 14:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652597;
	bh=eRZQFK25fg0kq6E3ZyFW9mxWS3hRYrC88f/myxIfS9E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Mgbj5l5ydAfFfL1zXan8BZQKOsM74av8miLpBE30a2KTVvPqvHXSNBHyNyhvqBz5g
	 nWidc7Rm63iA0E3TLhgdsH/zN6F11Y0xD2hSypoY/sQgG99goCB9TXDV391hArgRUr
	 +8c67D+uhr38egTk2rjFUe3qFidCzxYOB5beXI22yI4SoSoNn6+9J7dNfVDrHNiwt5
	 HRJpg4XBSrqWTFmfwixA3gpmNWEz6WthQDolt5LovFOZ6sht87+OOKvRtxbKDfFChn
	 3+XNNeFrOoWt898G79AsP4q22WsH8fkjomuqiFpfmNHwnCYABqWc66cRyj0k8sHPst
	 w19UR40GBbl8w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:09:34 +0100
Subject: [PATCH v2 1/4] landlock: don't sleep uninterruptibly in the TSYNC
 task work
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
Message-Id: <20261207-work-landlock-tsync-v2-1-c81abb696388@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6118; i=brauner@kernel.org;
 h=from:subject:message-id; bh=31/fOyIkxBGKoFIwPWtvCUuwSbepWd0lVb2Deg5hKKA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFr4nkNQLNhV4JA3LZBDpjZpOqmAHRLbzOOO7F
 9cnY+D95v+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxa+JwAKCRCOsFbVPuyx
 LTDhD/sHgFRYs8lbiCiC2ih2yZIP1dsEV9Bk7Y/WwtbPuy7Hcfu8ZfLADkYpwqFkBPpVaBb1Rvb
 N14B5pE5e//rXMCwl9hUluz5I14dDTAPd/G4DeHcemoMLxu34B5IXIi4Sp7oqMzNO76V2QiqkG1
 bkqT1bngr8GhwsHCiO6zt8Jhf1Z72NlUcg/9G2gK5tgVoDK9//cmKyLv3C2R3vw/5S40r7WXV6H
 5w+usPD1skBJlnsf9fplf56386rYs72Dfpi7qzyVBB4ZVt5aAM/dUFPbpr6lhDSxwoYMYrPuwGp
 aN4yU+aurQmSUNIjP3qR1NWzUE101dhKy5TjwFCm27ckUa0nF72Sq2em9MXLnv36oSLjTYECTLk
 DpUlXKMTHGj3gh/spWbLPpeStE+UkS2vYGTc+5+CQIwutzNJASsBdOcqbw3p+o48AucKLCymbIS
 G3H+IZAB/FGwgwH1f6Wo1HHpe9JtYyTv5Y51yHsdRzZ8vQVcStdEHgQW22RFJDBQtMfQaab0x72
 S0UHzmvl3l1U7Uc4aPEDN0FUKKJLNe2Rn3hL6fLsbuQTTcBOJ2VN5uSFqdZMIF35z/Ay7oiJjj+
 RKoZubUz1tgQU6cOYumGBS9FOT/Jt5FuzGpil8DcZ1M5Kc+sH+0K5rG0wWk2kQQkJZNEff8831o
 +TfqD1pvyu6uG4w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Once a sibling prepared its credentials in restrict_one_thread() it
waits for the calling thread to tell it to commit or abort and it does
so in TASK_UNINTERRUPTIBLE. But the calling thread only gets there once
every other sibling prepared as well. A single sibling that sleeps in
vfork() keeps all of them waiting for as long as the vfork() child
likes.

The hung task detector reports TASK_UNINTERRUPTIBLE tasks that weren't
scheduled for hung_task_timeout_secs. So an unprivileged task can
produce hung task warnings at will and panic the machine if
kernel.hung_task_panic is set:

  INFO: task P-S1:183 blocked for more than 5 seconds.
  Call Trace:
   <TASK>
   __schedule+0x1694/0x4b10
   schedule+0xe0/0x2e0
   schedule_timeout+0x1ab/0x290
   wait_for_completion+0x199/0x3b0
   restrict_one_thread_callback+0x451/0xab0
   task_work_run+0x12c/0x240
   get_signal+0x1ab/0x1e80
   arch_do_signal_or_restart+0xc8/0x700
   exit_to_user_mode_loop+0xd8/0x560
   do_syscall_64+0x412/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

Wait killably instead. A fatal signal kills the calling thread as well
but the sibling can't just abort its credentials and bail. The calling
thread wouldn't notice and would still commit everyone else. So let the
calling thread record its decision in preparation_error before it tells
the siblings and never change preparation_error once it's set. A killed
sibling then aborts the whole operation unless the calling thread
already decided to commit. In that case it commits as well.

Fixes: 42fc7e6543f6 ("landlock: Multithreading support for landlock_restrict_self()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/tsync.c | 43 ++++++++++++++++++++++++++++---------------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index cfa73a2a67ca..948acf679b70 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -36,7 +36,11 @@ struct tsync_shared_context {
 	/* True if sibling tasks need to set the no_new_privs flag. */
 	bool set_no_new_privs;
 
-	/* An error encountered in preparation step, or 0. */
+	/*
+	 * 0 until the operation is decided, then either TSYNC_COMMIT or the
+	 * first error that a sibling or the calling thread ran into.  It is
+	 * only ever changed from 0, so whoever gets there first decides.
+	 */
 	atomic_t preparation_error;
 
 	/*
@@ -59,6 +63,9 @@ struct tsync_shared_context {
 	struct completion all_finished;
 };
 
+/* The calling thread decided to commit, see tsync_shared_context. */
+#define TSYNC_COMMIT 1
+
 struct tsync_work {
 	struct callback_head work;
 	struct task_struct *task;
@@ -83,7 +90,6 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
 {
 	const struct landlock_domain *new_dom =
 		landlock_cred(ctx->new_cred)->domain;
-	int err;
 	struct cred *cred = NULL;
 
 	if (current_cred() == ctx->old_cred) {
@@ -105,7 +111,7 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
 		cred = prepare_creds();
 
 		if (!cred) {
-			atomic_set(&ctx->preparation_error, -ENOMEM);
+			atomic_cmpxchg(&ctx->preparation_error, 0, -ENOMEM);
 
 			/*
 			 * Even on error, we need to adhere to the protocol and
@@ -129,14 +135,18 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
 		complete_all(&ctx->all_prepared);
 
 	/*
-	 * Wait for signal from calling thread that it's safe to read the
-	 * preparation error now and we are ready to commit (or abort).
+	 * Wait for the calling thread to decide whether we commit or abort.
+	 *
+	 * A sibling that doesn't get to run its task work holds this up for
+	 * as long as it likes, so don't sleep uninterruptibly.  A fatal signal
+	 * kills the calling thread as well, so abort the whole operation
+	 * unless the calling thread already decided to commit it.
 	 */
-	wait_for_completion(&ctx->ready_to_commit);
+	if (wait_for_completion_killable(&ctx->ready_to_commit))
+		atomic_cmpxchg(&ctx->preparation_error, 0, -ERESTARTNOINTR);
 
-	/* Abort the commit if any of the other threads had an error. */
-	err = atomic_read(&ctx->preparation_error);
-	if (err) {
+	/* Abort unless the calling thread decided to commit. */
+	if (atomic_read(&ctx->preparation_error) != TSYNC_COMMIT) {
 		abort_creds(cred);
 		goto out;
 	}
@@ -560,7 +570,7 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 		err = tsync_works_grow_by(&works, newly_discovered_threads,
 					  GFP_KERNEL_ACCOUNT);
 		if (err) {
-			atomic_set(&shared_ctx.preparation_error, err);
+			atomic_cmpxchg(&shared_ctx.preparation_error, 0, err);
 			break;
 		}
 
@@ -595,8 +605,8 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 				 * In case of interruption, we need to retry
 				 * the system call.
 				 */
-				atomic_set(&shared_ctx.preparation_error,
-					   -ERESTARTNOINTR);
+				atomic_cmpxchg(&shared_ctx.preparation_error,
+					       0, -ERESTARTNOINTR);
 
 				/*
 				 * Opportunistic improvement: try to cancel task
@@ -621,9 +631,12 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 
 	/*
 	 * We now have either (a) all sibling threads blocking and in "prepared"
-	 * state in the task work, or (b) the preparation error is set. Ask all
-	 * threads to commit (or abort).
+	 * state in the task work, or (b) the preparation error is set. Decide
+	 * and ask all threads to commit (or abort).  A sibling that gets killed
+	 * while it waits for this aborts the operation only if it gets there
+	 * first.
 	 */
+	err = atomic_cmpxchg(&shared_ctx.preparation_error, 0, TSYNC_COMMIT);
 	complete_all(&shared_ctx.ready_to_commit);
 
 	/*
@@ -635,5 +648,5 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 
 	tsync_works_release(&works);
 	up_write(&current->signal->exec_update_lock);
-	return atomic_read(&shared_ctx.preparation_error);
+	return err;
 }

-- 
2.53.0

