Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252340;
	b=eXDeeF1oNEXd71/Rupw+9pN9bZHyivK73lTbR2lZ1oCdMqMJSBPJJlAs7xcZfC66FPU6
	 W45sgsYBMLa+XIoDwF5RqmcgFvmaVBDd0GmigSxep2JFgvhG22Gj0oAAoyARjG8jTWyoo
	 NIOYAdH8/fMwEp4kDjT/NWzPIPncVVhtSZ/L0hR9Z490Z7B0EFnWnkSnRS0R7qhunF8Y9
	 gKi5vM0fNdjL32Pq/1AB8aArVgsrQC82YiUkEg7u1MnHZ3Pjxtr/OAgCQImfQD0eFh/pI
	 SWBdCNsaF+IKnk7iHExMUsDI/r8KmtANTwVShgnpdbmGvxcpTVetFx6WlNeQa1VfvQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k6Qfc5yGWYzxLd1PQdoNeviWJkULudyI/COU9tiWx0M=;
	b=Q8+GTfYCOurBzj9TZpYgH0QR0HtTHX6hCzgyvj7xfJzRx7VEVwsa/nrubD902IrYvtJP
	 JnBNQlwtYSdiiGq0AVQlvbRtISeKmzfWJj50WwBnR1sSODjn6+Rbp/sEldfwYVe9lD0RD
	 E8FbxhZR00ztNFky1i3wRvwjh1Q4WZz1i0zP8WQxeM6Rh4rc55FschGLlNzjndL36TIHq
	 rYayjL/3ZO3sVwCjHLim6B4g5L8hoIkhklGYLWp9pp8dKFTaUUYp1MNdI0+mUAGpLy/RG
	 xu8IsIcSzZdp5HVpQidQZ/UNZ666F2K1ExP8lfheZ+kJNWh/17Yip6i9oVgWNNMZmhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6sFNx8H;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E7D606A322
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 02:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E7D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6sFNx8H
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so5561344eec.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 18:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798252339; x=1798857139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6Qfc5yGWYzxLd1PQdoNeviWJkULudyI/COU9tiWx0M=;
        b=k6sFNx8HMBU2AqT+Q2uOCodaj25YzaFbnQQ5sv45bjRS/OY29kT4U92SAyXeE73PVB
         y9xhEWdk9V3WpG+W3GMqFS2B+0xRuKKslIBCz3Y0WQn4vJZpvpFojLtp4fDaP9S/zBxw
         9FZB5E+iPLjtiC8GRAiSQ8IqE4hqqy3M2sMy+BYu9NITYkbnVGhR0w7gcSo5w2LrGanV
         m3cqTx4Zzuzjj2RZiJf1A3WGYWXuRBEzPTBga41toRJtpJclYs3Yx56t2PiaTzuxDuuI
         rWwNOMqTKTOh/tQVsqJkJVxOfaag89VVyIUsOkskJMt9tXbWgx1TOQ/Egg7sPE45y3Rc
         OAiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798252339; x=1798857139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6Qfc5yGWYzxLd1PQdoNeviWJkULudyI/COU9tiWx0M=;
        b=CZ7QYgbdQvWEOpBvdRqoqWyQHR7YSSETr88c3Cnt+BXvERl8actPxkejcLHfj9fW6m
         4o7GYg2bl3djfaFt0j4KdQoXiLjvznJgYXzJb84Nh7bTDkt8X4xd2GffqnF83LePHrCK
         mGcd9uu8ePX2ckeiN4MRmMyE+W6NrEJpckg9LVFKSHbzbz8E2IZNHXArqmXc7EMmiB6b
         cOfn2Ie1G+I0k7+hyqc8UhnxOc5WbkV9ujUh05WNsNPbuSTqPtwiOiUusD1X9weCjnbi
         CWkHFNWNXX0gKUw0sJc5de/VAg4zZN5OBE9ZIilo04UmQEH1jBCG3k0Ooh4+8LnD5osB
         Hk7A==
X-Forwarded-Encrypted: i=1; AL+hErG/SD/8i0w2WhK/OmwuafIYr09OGLKehkf6pDY1GNaefCwLiKjJjjd+0eJ19ZByDC1bAyXxAaelvpsHz6Gp@vger.kernel.org
X-Gm-Message-State: AB4q+uEqXrMFNLhwq7aaJ8ITsQjtgR6F1sOy9Qnpj/EEI2QbgkRstLcT
	xOfQrkn+U9/hrHqF5S4OeBqHXWGnPtLKBTvfGnsCz4AFPa9ty1DVNSD4
X-Gm-Gg: AZFdTZcl6+z0ks8G/Sah820vclJ6yjH8xitTad8dvTvGXyl7i+QRhcHr2Y820WLsZWp
	q2xC0xTSLbFjMPpvfIocyR4rvDS3AMqbW5PufaeizxawJSMuOs2i3JC5igeb/ySRfsXEyZGS6Uv
	HrpbC0SVZgkh4zdW/smsPBu+nFV525SDlp6nv3C0uw+8Q4EztI7RYpdKBqZowne+vuI4omWiogf
	DbuuRf23eAl35JPopsy8hetmlnuGt8Y2Cw9kV7ekudzmAaF5+xS/rFtGetgF8r8SNs7mrvuXbib
	e5q8M1MsJ8Xe31pREx0RaXulLiyzoVF+YKzKfmEz78SqzE9f2CHKVG62VgQT8JSVKtcGsdtnJGv
	mMZXfyP+Goz5DYeaXRF/QIZUxh537AYJZlmlra7bbz9hZ8lCMfWroyjW06Bx22ojLM95tYtdo6/
	aVizOhR/35mGXXJ89BE0a+7ZEzkUMUzdy7LGOgNTRuH1FOEcJ6Hwm8D2tGvUPw8HJlsNUR7QLyU
	JXtD8aHC0JOyfppRlvpqpD22dlXmn2iAglHn/ugF8j1FsM/UKdXQWDxqqLEkgy/v0K9zPM+2rBq
	YPa/55YWv0oipvFT/ojiWgNQ7lm/xFyzbVSjKbQz8FMMQueYcbyZ/9E9w0D1lRD+UwDQSCIUKcC
	+hUV8839ZfsYjjS0rq9ROFsGXCVUDMwWaG5Dg91FQx58ciZ0LBbql36+ikch1e4VF/FlUV57bAW
	3smlkHXAJiyV23EygenTXnXbFUpblLuC/gTF68aRuoOvgVDk1W4QKQHT2dq4RgfQ==
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr16204317eec.25.1798252338821;
        Fri, 25 Dec 2026 18:32:18 -0800 (PST)
Received: from ubuntu ([149.50.212.226])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm3184709eec.26.2026.12.25.18.32.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:32:18 -0800 (PST)
From: Omer Oz <farukozderim@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org
Cc: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>,
	Jeff Layton <jlayton@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Alejandro Colomar <alx@kernel.org>,
	linux-mm@kvack.org,
	linux-api@vger.kernel.org,
	linux-man@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] fs: add RWF_WRITEBACK for early writeback without eviction
Date: Fri, 25 Dec 2026 18:29:49 -0800
Message-ID: <20261226023008.542985-1-farukozderim@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>

RWF_DONTCACHE couples early writeback with dropbehind. When readers
follow closely behind a writer, dropping newly cached folios can force
them to reread data from disk. The alternative, sync_file_range(),
requires a separate syscall and submits I/O in the writer's context.

Add RWF_WRITEBACK to reuse the RWF_DONTCACHE flusher wakeup at buffered
write completion without marking folios for eviction. The hint neither
targets a specific range nor changes durability guarantees.

These writes do not contribute to WB_DONTCACHE_DIRTY, so estimate their
share of the per-wb writeback budget from the number of bytes written.
Cap the combined budget at WB_RECLAIMABLE when adding this estimate.

Link: https://lwn.net/ml/all/20260511-dontcache-v7-3-2848ddce8090@kernel.org/
---
Repeated overwrites can inflate the estimate and trigger writeback of
unrelated inodes on the same wb. Should the hint be scoped to the inode
instead?

Testing: arm64 build only. Runtime tests on ext4 under QEMU covered an
earlier prototype without the cap.

An AI coding assistant drafted the patch, changelog and tests, and ran
the prototype tests.

 fs/fs-writeback.c                | 46 +++++++++++++++++++++-----------
 include/linux/backing-dev-defs.h |  5 ++--
 include/linux/fs.h               | 18 ++++++++++---
 include/trace/events/writeback.h |  2 +-
 include/uapi/linux/fs.h          |  5 +++-
 5 files changed, 53 insertions(+), 23 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index e94a4f8..25a6289 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -2545,20 +2545,30 @@ static long wb_check_start_all(struct bdi_writeback *wb)
 	return nr_pages;
 }
 
-static long wb_check_start_dontcache(struct bdi_writeback *wb)
+static long wb_check_early_writeback(struct bdi_writeback *wb)
 {
 	long nr_pages;
+	u64 bytes;
 
-	if (!test_and_clear_bit(WB_start_dontcache, &wb->state))
+	if (!test_and_clear_bit(WB_start_early_writeback, &wb->state))
 		return 0;
 
 	nr_pages = wb_stat_sum(wb, WB_DONTCACHE_DIRTY);
+	/*
+	 * WB_DONTCACHE_DIRTY counts pages in dirty folios marked for
+	 * eviction. RWF_WRITEBACK doesn't set that mark, so estimate
+	 * how many pages to write back from the bytes written instead.
+	 */
+	bytes = atomic64_xchg(&wb->writeback_hint_bytes, 0);
+	if (bytes)
+		nr_pages = min_t(u64, nr_pages + DIV_ROUND_UP_ULL(bytes, PAGE_SIZE),
+				 wb_stat_sum(wb, WB_RECLAIMABLE));
 	if (nr_pages) {
 		struct wb_writeback_work work = {
 			.nr_pages	= nr_pages,
 			.sync_mode	= WB_SYNC_NONE,
 			.range_cyclic	= 1,
-			.reason		= WB_REASON_DONTCACHE,
+			.reason		= WB_REASON_EARLY_WRITEBACK,
 		};
 
 		nr_pages = wb_writeback(wb, &work);
@@ -2587,10 +2597,8 @@ static long wb_do_writeback(struct bdi_writeback *wb)
 	 */
 	wrote += wb_check_start_all(wb);
 
-	/*
-	 * Check for dontcache writeback request
-	 */
-	wrote += wb_check_start_dontcache(wb);
+	/* RWF_DONTCACHE and RWF_WRITEBACK share the same flusher. */
+	wrote += wb_check_early_writeback(wb);
 
 	/*
 	 * Check for periodic writeback, kupdated() style
@@ -2667,8 +2675,9 @@ static void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
 }
 
 /**
- * filemap_dontcache_kick_writeback - kick flusher for IOCB_DONTCACHE writes
+ * filemap_kick_early_writeback - request early buffered writeback
  * @mapping:	address_space that was just written to
+ * @cached_bytes: bytes written with RWF_WRITEBACK, zero for RWF_DONTCACHE
  *
  * Kick the writeback flusher thread to expedite writeback of dontcache dirty
  * pages. Queue writeback for the inode's wb for as many pages as there are
@@ -2679,8 +2688,12 @@ static void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
  * writeback and reclaim of dontcache pages, it keeps the amount of dirty pages
  * in check. Over longer term dontcache pages get written and reclaimed by
  * background writeback even with this rough heuristic.
+ *
+ * RWF_WRITEBACK adds to the same writeback budget based on @cached_bytes
+ * without marking the written pages for eviction.
  */
-void filemap_dontcache_kick_writeback(struct address_space *mapping)
+void filemap_kick_early_writeback(struct address_space *mapping,
+				  size_t cached_bytes)
 {
 	struct inode *inode = mapping->host;
 	struct bdi_writeback *wb;
@@ -2689,11 +2702,14 @@ void filemap_dontcache_kick_writeback(struct address_space *mapping)
 
 	/* An inode which was never dirtied has no wb and nothing to flush. */
 	wb = unlocked_inode_to_wb_begin(inode, &cookie);
-	if (wb && wb_has_dirty_io(wb) &&
-	    !test_bit(WB_start_dontcache, &wb->state) &&
-	    !test_and_set_bit(WB_start_dontcache, &wb->state)) {
-		wb_get(wb);
-		need_wakeup = true;
+	if (wb && wb_has_dirty_io(wb)) {
+		if (cached_bytes)
+			atomic64_add(cached_bytes, &wb->writeback_hint_bytes);
+
+		if (!test_and_set_bit(WB_start_early_writeback, &wb->state)) {
+			wb_get(wb);
+			need_wakeup = true;
+		}
 	}
 	unlocked_inode_to_wb_end(inode, &cookie);
 
@@ -2702,7 +2718,7 @@ void filemap_dontcache_kick_writeback(struct address_space *mapping)
 		wb_put(wb);
 	}
 }
-EXPORT_SYMBOL_GPL(filemap_dontcache_kick_writeback);
+EXPORT_SYMBOL_GPL(filemap_kick_early_writeback);
 
 /*
  * Wakeup the flusher threads to start writeback of all currently dirty pages
diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 7713fd6..1f308b3 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -26,7 +26,7 @@ enum wb_state {
 	WB_writeback_running,	/* Writeback is in progress */
 	WB_has_dirty_io,	/* Dirty inodes on ->b_{dirty|io|more_io} */
 	WB_start_all,		/* nr_pages == 0 (all) work pending */
-	WB_start_dontcache,	/* dontcache writeback pending */
+	WB_start_early_writeback, /* early writeback pending */
 };
 
 enum wb_stat_item {
@@ -57,7 +57,7 @@ enum wb_reason {
 	 */
 	WB_REASON_FORKER_THREAD,
 	WB_REASON_FOREIGN_FLUSH,
-	WB_REASON_DONTCACHE,
+	WB_REASON_EARLY_WRITEBACK,
 
 	WB_REASON_MAX,
 };
@@ -121,6 +121,7 @@ struct bdi_writeback {
 	spinlock_t list_lock;		/* protects the b_* lists */
 
 	atomic_t writeback_inodes;	/* number of inodes under writeback */
+	atomic64_t writeback_hint_bytes;	/* RWF_WRITEBACK bytes since last kick */
 	struct percpu_counter stat[NR_WB_STAT_ITEMS];
 
 	unsigned long bw_time_stamp;	/* last time write bw is updated */
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5fe20b3..bab1fec 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -347,6 +347,7 @@ struct readahead_control;
 #define IOCB_ATOMIC		(__force int) RWF_ATOMIC
 #define IOCB_DONTCACHE		(__force int) RWF_DONTCACHE
 #define IOCB_NOSIGNAL		(__force int) RWF_NOSIGNAL
+#define IOCB_WRITEBACK		((__force int)RWF_WRITEBACK)
 
 /* non-RWF related bits - start at 16 */
 #define IOCB_EVENTFD		(1 << 16)
@@ -370,6 +371,7 @@ struct readahead_control;
 	{ IOCB_APPEND,		"APPEND" }, \
 	{ IOCB_ATOMIC,		"ATOMIC" }, \
 	{ IOCB_DONTCACHE,	"DONTCACHE" }, \
+	{ IOCB_WRITEBACK,	"WRITEBACK" }, \
 	{ IOCB_EVENTFD,		"EVENTFD"}, \
 	{ IOCB_DIRECT,		"DIRECT" }, \
 	{ IOCB_WRITE,		"WRITE" }, \
@@ -2702,7 +2704,8 @@ extern int __must_check file_write_and_wait_range(struct file *file,
 						loff_t start, loff_t end);
 int filemap_flush_range(struct address_space *mapping, loff_t start,
 		loff_t end);
-void filemap_dontcache_kick_writeback(struct address_space *mapping);
+void filemap_kick_early_writeback(struct address_space *mapping,
+				  size_t cached_bytes);
 
 static inline int file_write_and_wait(struct file *file)
 {
@@ -2735,8 +2738,9 @@ static inline ssize_t generic_write_sync(struct kiocb *iocb, ssize_t count)
 				(iocb->ki_flags & IOCB_SYNC) ? 0 : 1);
 		if (ret)
 			return ret;
-	} else if (iocb->ki_flags & IOCB_DONTCACHE) {
-		filemap_dontcache_kick_writeback(iocb->ki_filp->f_mapping);
+	} else if (iocb->ki_flags & (IOCB_DONTCACHE | IOCB_WRITEBACK)) {
+		filemap_kick_early_writeback(iocb->ki_filp->f_mapping,
+				(iocb->ki_flags & IOCB_WRITEBACK) ? count : 0);
 	}
 
 	return count;
@@ -3592,7 +3596,13 @@ static inline int kiocb_set_rw_flags(struct kiocb *ki, rwf_t flags,
 		if (!(ki->ki_filp->f_mode & FMODE_CAN_ATOMIC_WRITE))
 			return -EOPNOTSUPP;
 	}
-	if (flags & RWF_DONTCACHE) {
+	if (flags & RWF_WRITEBACK) {
+		if (flags & RWF_DONTCACHE)
+			return -EINVAL;
+		if (rw_type != WRITE || (ki->ki_flags & IOCB_DIRECT))
+			return -EOPNOTSUPP;
+	}
+	if (flags & (RWF_DONTCACHE | RWF_WRITEBACK)) {
 		/* file system must support it */
 		if (!(ki->ki_filp->f_op->fop_flags & FOP_DONTCACHE))
 			return -EOPNOTSUPP;
diff --git a/include/trace/events/writeback.h b/include/trace/events/writeback.h
index b7dfc9f..a2b93b3 100644
--- a/include/trace/events/writeback.h
+++ b/include/trace/events/writeback.h
@@ -45,7 +45,7 @@
 	EM( WB_REASON_FS_FREE_SPACE,		"fs_free_space")	\
 	EM( WB_REASON_FORKER_THREAD,		"forker_thread")	\
 	EM( WB_REASON_FOREIGN_FLUSH,		"foreign_flush")	\
-	EMe(WB_REASON_DONTCACHE,		"dontcache")
+	EMe(WB_REASON_EARLY_WRITEBACK,		"early_writeback")
 
 WB_WORK_REASON
 
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index a79c44f..14cad78 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -461,10 +461,13 @@ typedef int __bitwise __kernel_rwf_t;
 /* prevent pipe and socket writes from raising SIGPIPE */
 #define RWF_NOSIGNAL	((__force __kernel_rwf_t)0x00000100)
 
+/* Request early buffered writeback without asking for cache eviction. */
+#define RWF_WRITEBACK	((__force __kernel_rwf_t)0x00000200)
+
 /* mask of flags supported by the kernel */
 #define RWF_SUPPORTED	(RWF_HIPRI | RWF_DSYNC | RWF_SYNC | RWF_NOWAIT |\
 			 RWF_APPEND | RWF_NOAPPEND | RWF_ATOMIC |\
-			 RWF_DONTCACHE | RWF_NOSIGNAL)
+			 RWF_DONTCACHE | RWF_NOSIGNAL | RWF_WRITEBACK)
 
 #define PROCFS_IOCTL_MAGIC 'f'
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
