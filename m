Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369945;
	b=ljzkEdJ3S4pCUwtaHFZUk60aNpiVClrHFrY9yVzglwfVCM/lSIkF/XGYqbXdtxVrRfol
	 6UJ7Mg1qoKWsouXnU8nYlFLiRIZaHlV92FOj+/mlKZRGGSmM61cdtnAuiZ2g/cxCOh6Op
	 mwVAlAbHd5OjQE+rGiV1dkVPHVrxQh16Ex4awJ1/1mI8agFIouElb0xkQLZwmYkkwL1Gz
	 TDa/fYkg0WbrXZ7y56O+pAn+frkO1fSotVf7CQ2e5tZiIJe2Ks19ULfpqwSJBioVIfIxj
	 kfT7YVo2IQGn+CujWt+2mUBnVAfLfNMGMlMWR9QpXHcYe4XHu5zcGqvAsIYJvFkSDPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369945;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QwQ2NFvGjIhj7Mz+GUb8m9xey6c3dAd2IeeSW7LMI7s=;
	b=lrqZtc2YX8W8cGAyDlRxwA6bSbMEx4ahW5NyuLkkR0JfZyE1teVDQtY6L5965SXPoxQ8
	 /p6r4Zub1ID0gmw0h4s47D8gksEB2yJ00DXrNY4wrNJXL+6aXiIczO4hB5SoAcv/TLX4p
	 k6T8L44tdt6QQi8/hLkn1rMReuuRdOfpCEEA1/QmLP6Dx0kcndKlmxOEJs1KXvbjeAqYa
	 A60sdqWA6+GHkPTo0dOtItcj28ffSDTRuZCS3fzeGpCKgsyCyLqlcKqkmha6Gvo5HJrsJ
	 BR0ME1NyL1M0E2n7ctmB4tMJqQzF+RBmbeDFKloZzPpgHHrkZLznF4KwBqf6lW6lZ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbvPkXnQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD23606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 07:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbvPkXnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2CB1F00931;
	Fri,  4 Dec 2026 07:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369944;
	bh=QwQ2NFvGjIhj7Mz+GUb8m9xey6c3dAd2IeeSW7LMI7s=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=lbvPkXnQ/UFWMGrKLhg5qiLQL/gGVTwxmKm6Ahs4CmpoeaicE19ASrUu2yk5A+iXD
	 SeHVGGwSLPHI+nQAJh6RrLkybT8LmfJURoKQfnMnsefp29YmGHgWuJj6V6Fehz9/XL
	 cPNBmkfNZLMCfsxYCxV5Yr4D4ACO+wL5FGjDUvtqgWONpjM7mrjFm/Ekg5HVVyR0tT
	 GIIKQHWmOZheDiUZqYW7klbTgVXPcCIx9saS4Pq3N80HIUsUfVzf8daeRnhuJxWCJv
	 z2pDYrHaUgCPBwOhZestsLfUYsVGjww3DjaibGzMzHWYSMwz7yV18dv5amxZqH4uru
	 NoNm84nCsTLWg==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 3/7] mm: expose WB_DONTCACHE_DIRTY in bdi debugfs stats
Date: Fri,  4 Dec 2026 02:38:52 -0500
Message-ID: <e44228a04ceeeea0458e086b857c121aa24b8a41.1796367526.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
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

The per-bdi_writeback WB_DONTCACHE_DIRTY counter drives how much the
flusher writes back in response to an IOCB_DONTCACHE kick, but it is
not reported anywhere, so the DONTCACHE dirty backlog can only be
inferred from MemFree/Cached movement.

Report it as BdiDontcacheDirty in /sys/kernel/debug/bdi/<dev>/stats
and as WbDontcacheDirty in the per-wb stats, next to the
Reclaimable line.  Use wb_stat_sum() rather than wb_stat() to fold in
the per-cpu batches: the flusher targets the summed value and small
backlogs would otherwise read as zero.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 mm/backing-dev.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b200..a09c21759fb9f 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -46,6 +46,7 @@ struct wb_stats {
 	unsigned long nr_dirty_time;
 	unsigned long nr_writeback;
 	unsigned long nr_reclaimable;
+	unsigned long nr_dontcache_dirty;
 	unsigned long nr_dirtied;
 	unsigned long nr_written;
 	unsigned long dirty_thresh;
@@ -78,6 +79,7 @@ static void collect_wb_stats(struct wb_stats *stats,
 
 	stats->nr_writeback += wb_stat(wb, WB_WRITEBACK);
 	stats->nr_reclaimable += wb_stat(wb, WB_RECLAIMABLE);
+	stats->nr_dontcache_dirty += wb_stat_sum(wb, WB_DONTCACHE_DIRTY);
 	stats->nr_dirtied += wb_stat(wb, WB_DIRTIED);
 	stats->nr_written += wb_stat(wb, WB_WRITTEN);
 	stats->wb_thresh += wb_calc_thresh(wb, stats->dirty_thresh);
@@ -125,6 +127,7 @@ static int bdi_debug_stats_show(struct seq_file *m, void *v)
 	seq_printf(m,
 		   "BdiWriteback:       %10lu kB\n"
 		   "BdiReclaimable:     %10lu kB\n"
+		   "BdiDontcacheDirty:  %10lu kB\n"
 		   "BdiDirtyThresh:     %10lu kB\n"
 		   "DirtyThresh:        %10lu kB\n"
 		   "BackgroundThresh:   %10lu kB\n"
@@ -139,6 +142,7 @@ static int bdi_debug_stats_show(struct seq_file *m, void *v)
 		   "state:              %10lx\n",
 		   K(stats.nr_writeback),
 		   K(stats.nr_reclaimable),
+		   K(stats.nr_dontcache_dirty),
 		   K(stats.wb_thresh),
 		   K(dirty_thresh),
 		   K(background_thresh),
@@ -163,6 +167,7 @@ static void wb_stats_show(struct seq_file *m, struct bdi_writeback *wb,
 		   "WbCgIno:           %10lu\n"
 		   "WbWriteback:       %10lu kB\n"
 		   "WbReclaimable:     %10lu kB\n"
+		   "WbDontcacheDirty:  %10lu kB\n"
 		   "WbDirtyThresh:     %10lu kB\n"
 		   "WbDirtied:         %10lu kB\n"
 		   "WbWritten:         %10lu kB\n"
@@ -179,6 +184,7 @@ static void wb_stats_show(struct seq_file *m, struct bdi_writeback *wb,
 #endif
 		   K(stats->nr_writeback),
 		   K(stats->nr_reclaimable),
+		   K(stats->nr_dontcache_dirty),
 		   K(stats->wb_thresh),
 		   K(stats->nr_dirtied),
 		   K(stats->nr_written),
-- 
2.52.0

