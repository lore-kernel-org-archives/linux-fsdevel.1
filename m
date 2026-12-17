Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550868;
	b=Wmv9yEP+eIlLjFPKjh3hpy0mXXUwLkCn6IF/QnVp/qzhGLDfn3BLTezkqgb3Xn8wGs+6
	 qdZFa/U/BX8jKSEjc8/T1JWuw95Nt9CQvK20ukgsimuwdSiCWlR5S6mffbVQBdfZnGj8Y
	 3STGjfCdO+dSR/X8cyvF1XCXWrm/01TlSh+I4wRSdgMwMz4ItkBTDLwwBlnaMp5kvBgwC
	 3INstf0iWpoIk10pjW6FJ3cocSv5Bqs+SXOw+J8jpoZo8jdfl2AiS1oiKOts5YLF0St63
	 aPP0z0QIsoEtJ42FQ3YRvCTwh6v+9gSVomzdw0JEeSkLhvVPNrr7woJk6j3qcr4VFcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B/hIsrXuxSmMLADB5TyPP0ERRKiO5O5FQZqGEgMMz38=;
	b=Tx7dHfXCO9LmdIDBDu2kwTO0wEWL2V1WnmM3ccNQhi3+Uagvl2K9h9owM7qv0Ruira1f
	 Ip2tIMGxdPJKtvAHXdk1mkjc1Dj1up0G8YETcEOb9hRsmBKi5zfpb+TfaTDbnGIXoPhQQ
	 4KlDbCxTkj3gEJ8klNm6sgGvDtc5pHLXTj50UKrNhnkxCd16K00wKukRjIMO9fUG7aZjW
	 isQUamIbaV2W7rGceeCed64MK6b+YQhTcYjR+QYDgbzM2KtisZuYFLeBzXRCxp2UcKy92
	 XoEpcyoqcghvT0HcR2/HqjMPf/d5gT7tEotim1rmTInA1OlWlBtXUpAGBZjxp8mEofg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipOSyt6K;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEA0606A337
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 23:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEA0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipOSyt6K
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1777255c88.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 15:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550867; x=1798155667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B/hIsrXuxSmMLADB5TyPP0ERRKiO5O5FQZqGEgMMz38=;
        b=ipOSyt6KLYxF6cTd9xcv+SSwKol6Mtrnz36m7OJKbrTJEbAI+Kn/NFzv1suLjoFJ1P
         HT10oZ+54GRFx1JDwyk0Yy0KI4J0dcKPjOThbP7KGpuRouN5WVAXlRFiz5RXGupf5SIl
         Yg7DHMqKoJzev4e7r1knf4p8FVkX9DeyjUnMw5OJlWrHlsYgWz3egUdHhu5a3eq2WS/m
         ELna1bBAkdeHOVu8AF2v7jxGurEjCYyQl8UZ2M9blbVXNUb5+asVjOhMEtmXkz8yqeq5
         FwLS9HvkKN2vgTFzF5Os8d0TaAouCKvgbixc61IlChg+jeYO8qmsW7hSxZnL8XfaToeT
         dCGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550867; x=1798155667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B/hIsrXuxSmMLADB5TyPP0ERRKiO5O5FQZqGEgMMz38=;
        b=h6T/AuYnwp79evFB/A95piPbrowaBNlYVYq7CRN02cJ7YFTMYRMTGfyAqhofGvoSed
         fRIXrCWYvoZWiX2l2cpynLj3AQC5NqcheWm1OXBBdh8j/YuwJM/UHmBQQvF4yhecJdcG
         HNiRTe8ZNQfZIKmZb+gLCXsFnJSzls+RAQsVO+WjzUDsvDnChLnoy0PlfUTSaOCPEErK
         Zb3P2/DmvY4o12JEMy6FLhw2S4+3dWcWi2u6Z6oRdOZZYQ58O4BJxrUtkSlARsv6vbBA
         UBepy+hCT+fCczuWpTV0O/PQkyZj8A14IEOSEv4vms0yggAtfHEoR32WRAaQMqqQ2d5P
         VN0w==
X-Forwarded-Encrypted: i=1; AL+hErFS5HCe4yfJmWHkuTjjFxPNulAiO7YqT5BP340AA+eG47VWN3SIKD/SMuG5wUYWyC6rVJaBHrgSuvFNr+wi@vger.kernel.org
X-Gm-Message-State: AB4q+uHE+V/tgQEkf/bNewzpW5Q+4QxtAjs1wuZj99tu5yil07u6GLrD
	5BOP50FxZyHYY2h1pkeJF4Qcq6REcIbp91OF8Dg9zptqoQY1KWMPfopt
X-Gm-Gg: AZFdTZcZBySnJO/AncT/E6oi43PgNE/znQ8BxWn/3L5QkeT5BI4veKe3HDC9bSsbBwF
	apTtqvJU+55S2F86+6GDPKJUFzCl9hieYKESMHkV5wQQUgT6Bzfv4/TtWccJvfAUHb/0qm15xX+
	pmmYaGdaARXgn/poXrILNNl8+6iXoeNNwApTJcrdn86R/ooj8qs16ipzMhUBz/N+uR8A6+qHgRk
	kZ+CqvpWr2nj9P2xgpcMok6Y5woifFyIYKmbtoMJNIdKKYM6BVQHHwzB3GeEHTZwoI+ZExbW0uj
	dJaczs8+JZTwahmh391nhjvxZTCKLK/Nqljrdr0lYHGdFsjJgAkhn56N1vCm66oufdvO40bUtNi
	BMIAjapYYmK+XLFsKGLh95hub9ns2ndexs/yWUmmYaOJyvQOouWniNV6RJhpowO4xkF346qbo2A
	ZA/OAG6ie/+7ge2PkenQRpi5Sy5bNa2zOfypH3ARPFEDvFAZreg9W3/fJmpaZ+eRhXSsuraQa9T
	u6B0BoU41BIU+V+AhSRLZ/oeKsdP1SbaNiATZoJIYc46iuVoRKP8cfBCO0ywYIxXMzxHnnoFPaX
	UCLsD+R9av5+2qfa7YZrZtMXX9mCj2KyLBARgWKQ9zUmNboGAI5RQZ4itiK/P5BOUzAXk1jrKPs
	8AilHZNA2SRhtb459nwbAcgqbnT34
X-Received: by 2002:a05:7300:5408:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a725b2c9fmr3837069eec.12.1797550867222;
        Thu, 17 Dec 2026 15:41:07 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm5002586eec.29.2026.12.17.15.41.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:41:06 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Bernd Schubert <bernd@bsbernd.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Henriques <luis@igalia.com>,
	Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 2/2] fuse-uring: keep active rings enabled after REGISTER errors
Date: Fri, 18 Dec 2026 07:40:49 +0800
Message-Id: <20261217234049.29580-3-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261217234049.29580-1-fanjingbo1@gmail.com>
References: <20261217234049.29580-1-fanjingbo1@gmail.com>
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

When fuse_uring_register() returns an error (such as -EINVAL, -EFAULT,
or -ENOMEM), fuse_uring_cmd() unconditionally clears fch->io_uring and
wakes fch->blocked_waitq without locking or checking ring->ready.

Clearing fch->io_uring on a fuse_uring_register() failure is only valid
during initial setup before ring->ready becomes true, so blocked
ordinary request allocations can fall back to /dev/fuse. Once
ring->ready is true, fiq->ops has already been switched to
&fuse_io_uring_ops and requests continue to be queued to the ring.
Since commit 1f59015e9581 ("fuse: Fix the condition to enable
over-io-uring"), which shipped in v7.3, a cleared fch->io_uring causes
all subsequent FUSE_IO_URING_CMD_COMMIT_AND_FETCH commands to fail with
-EOPNOTSUPP even when enable_uring remains enabled, leaving requests
stalled until the connection is aborted.

Checking ring->ready without synchronization also races with a
concurrent fuse_uring_do_register() finishing the final queue: fallback
can clear fch->io_uring and unblock classic /dev/fuse allocation while
the concurrent registration still switches fiq->ops and publishes
ring->ready = true, or vice versa.

Serialize startup fallback and ring activation under fch->lock so
whichever transition acquires the lock first prevents the other:
- In fuse_uring_cmd(), clear fch->io_uring with WRITE_ONCE() and wake
  fch->blocked_waitq only when fch->io_uring && !fuse_uring_ready(fch)
  under fch->lock.
- In fuse_uring_do_register(), reject registration with -EOPNOTSUPP if
  !fch->io_uring under fch->lock, and guard switching fiq->ops and
  publishing ring->ready with fch->connected && fch->io_uring &&
  !ring->ready under fch->lock.
- Pair WRITE_ONCE(fch->io_uring, 0) with READ_ONCE(fch->io_uring) in
  fuse_uring_cmd() and fuse_block_alloc().

A REGISTER that passed the admission check may still queue its entry
after fallback. Accepted registrations remain pending and cancelable
until IO_URING_F_CANCEL or channel abort (fuse_uring_abort()) drains
them.

Fixes: 3393ff964e0f ("fuse: block request allocation until io-uring init is complete")
Cc: stable@vger.kernel.org # needs adaptation for 6.18.y
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/fuse/dev.c        |  3 ++-
 fs/fuse/dev_uring.c  | 50 +++++++++++++++++++++++++++++---------------
 fs/fuse/fuse_dev_i.h |  2 ++
 3 files changed, 37 insertions(+), 18 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729..c8067c299 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -96,7 +96,8 @@ static bool fuse_block_alloc(struct fuse_chan *fch, bool for_background)
 		return true;
 
 	return (for_background && fch->blocked) ||
-	       (fch->io_uring && fch->connected && !fuse_uring_ready(fch));
+	       (READ_ONCE(fch->io_uring) && fch->connected &&
+		!fuse_uring_ready(fch));
 }
 
 static void fuse_drop_waiting(struct fuse_chan *fch)
diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index c3a0e9dc2..08f929048 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -1365,13 +1365,15 @@ static int fuse_uring_do_register(struct fuse_ring_ent *ent,
 	struct fuse_iqueue *fiq = &fch->iq;
 
 	spin_lock(&fch->lock);
-	/* abort teardown path is running or has run */
-	if (!fch->connected) {
+	/* abort teardown path is running or has run, or io-uring was disabled */
+	if (!fch->connected || !fch->io_uring) {
+		int err = !fch->connected ? -ECONNABORTED : -EOPNOTSUPP;
+
 		spin_unlock(&fch->lock);
 		if (atomic_dec_and_test(&ring->queue_refs))
 			wake_up_all(&ring->stop_waitq);
 		kfree(ent);
-		return -ECONNABORTED;
+		return err;
 	}
 	spin_unlock(&fch->lock);
 
@@ -1386,9 +1388,18 @@ static int fuse_uring_do_register(struct fuse_ring_ent *ent,
 		bool ready = is_ring_ready(ring, queue->qid);
 
 		if (ready) {
-			WRITE_ONCE(fiq->ops, &fuse_io_uring_ops);
-			smp_store_release(&ring->ready, true);
-			wake_up_all(&fch->blocked_waitq);
+			bool wake = false;
+
+			spin_lock(&fch->lock);
+			if (fch->connected && fch->io_uring && !ring->ready) {
+				WRITE_ONCE(fiq->ops, &fuse_io_uring_ops);
+				/* Pairs with smp_load_acquire() in fuse_uring_ready() */
+				smp_store_release(&ring->ready, true);
+				wake = true;
+			}
+			spin_unlock(&fch->lock);
+			if (wake)
+				wake_up_all(&fch->blocked_waitq);
 		}
 	}
 	return 0;
@@ -1679,15 +1690,12 @@ int fuse_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
 	if (!fch->connected)
 		return -ENOTCONN;
 
-	/* Once a connection has io-uring enabled on it, it can't be disabled */
-	if (!enable_uring && !fch->io_uring) {
-		pr_info_ratelimited("fuse-io-uring is disabled by module parameter\n");
-		return -EOPNOTSUPP;
-	}
-
-	if (!fch->io_uring) {
-		pr_info_ratelimited(
-			"fuse-io-uring not enabled on this connection\n");
+	/* Disabling enable_uring at runtime does not disable an enabled channel */
+	if (!READ_ONCE(fch->io_uring)) {
+		if (!enable_uring)
+			pr_info_ratelimited("fuse-io-uring is disabled by module parameter\n");
+		else
+			pr_info_ratelimited("fuse-io-uring not enabled on this connection\n");
 		return -EOPNOTSUPP;
 	}
 
@@ -1695,10 +1703,18 @@ int fuse_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
 	case FUSE_IO_URING_CMD_REGISTER:
 		err = fuse_uring_register(cmd, issue_flags, fch);
 		if (err) {
+			bool wake = false;
+
 			pr_info_once("FUSE_IO_URING_CMD_REGISTER failed err=%d\n",
 				     err);
-			fch->io_uring = 0;
-			wake_up_all(&fch->blocked_waitq);
+			spin_lock(&fch->lock);
+			if (fch->io_uring && !fuse_uring_ready(fch)) {
+				WRITE_ONCE(fch->io_uring, 0);
+				wake = true;
+			}
+			spin_unlock(&fch->lock);
+			if (wake)
+				wake_up_all(&fch->blocked_waitq);
 			return err;
 		}
 		break;
diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
index a8eba46a3..8eaf48f5c 100644
--- a/fs/fuse/fuse_dev_i.h
+++ b/fs/fuse/fuse_dev_i.h
@@ -194,8 +194,10 @@ struct fuse_chan {
 	/** Lock protecting:
 	    - devices
 	    - connected
+	    - io_uring (post-INIT fallback/activation)
 	    - ring
 	    - ring->queues[qid]
+	    - ring->ready
 	 */
 	spinlock_t lock;
 
-- 
2.53.0

