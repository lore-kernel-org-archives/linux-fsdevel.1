Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220847;
	b=d6cZB7mT+LOEwdtppo2psym1E+tTaWUunfEVKp6dYGn0/UzR5D9nQsnKME1F5uudxpAO
	 uvyxdGfUf6jtvH5qIxpYk5YoYKVZXEAiQ6MKag3OfhPFEWKWL9lzD7z1n87RnbiBNSIF+
	 ZJqSVv3lymCRkNvzpCP+jB7LEQeuovGm9CqKWqHBprYuXPk4QNO0ToOJR5/2JKDflefMm
	 naIzcHGtRjiUgC545M3KKoUDtVfu+hPX01U6vL1bnyH6e1f+vc1x19YqXmjzPADne4db5
	 VZOsrhOkhH7FbQEg5ZtbRxuTbLZxHyIRLnV1eW56897egyyecgfz1ShVWrx7mBlxN8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
	b=ExQvYv/SnacJUpkVtNM1e8W5JOdUIqLh4rkje+DrNntXFJ7yyXqYpChhb5ru5M9qapqp
	 elchtkSFhYqd1q6f7edH98GF4+md/uoB8T2s86uVCNqgDuecEvPpCFxvW7tiSEgy1OPZK
	 72OkviP1l/+3wQWf+w5fyeK/FVbL4mncwHhR4A9ClzTMn2jPwvB8mXynMv0lHpPTwgARZ
	 MOkNXowGPiIzDoVNVETdbCi7uL4Sk9pELk1pX56YBMCmuMajOeFQesmcXb8QUXOWKwlvg
	 hzwHtTmmmc7pmnKseNrM7gxVKTBcX2dwj7lgqXcQOylAZ93co77HoPrK8zef/2iT4mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=FTsJthOf;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50B8606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=FTsJthOf
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1619305f8f.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220845; x=1798825645; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
        b=FTsJthOfp/vTpAH7iaRXN2Yzrv5oWEDUY3U1tyIrA34/wMSPguut0SxqoddJvA8lRN
         XRa+KXZ+YTElRxPYFpUEA5Td+iV9pfQVd4+PG+33HIyjGBxdLK0YjzTa2pCI0ssnLCYk
         db9fWaR1EIUiW2Leb6HsVeBzCCRflqnmcvNa7bqwQMz7xKv3vWYLR9JD7/Uwwn0XTukY
         KfaQJG4Xetua1KFRYVnnR1lg1f6pGO9XkK/UPDHYOlpvE3atMZUQRtAntPLdTvZOTiBx
         lX3ivTsIQCXwacS4lHdFB62EgwgcZBhvIcjQsWMGQqvSd1tLhRnGyXytyLeicgOp8ghz
         3H/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220845; x=1798825645;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
        b=jGPV/3UDskt5ccyAiHyNS7JXFy0l3H2Vv+dzM9wRc/Lu/VeEJjMEFNSAbfZJwoGEmG
         m0/PxUAdn4Q52IggRtrkHextI1pQ7M0O3+yIPo1D/xbaST3UoVqx8SqHVBSMJU7/unS6
         y10nMDmJW9rLn24aWLJSYHmBPSttXBcL7QJdZwXXtq3Q99sxdmS8u09NnNgjyJQEH4El
         ED0P6YLQVGUalaubMCBvuFhMnPKLTi48Mc6ksDYtwQnR90fL30p5/BEylQY4FbJZ49h4
         9+Qb1WLa//cYXlpL6qthSYnX0KnHV3j1qTJ2JlZpkBXjgUIyZpu9zUQ3FOi9VdNx2pSJ
         S+BA==
X-Forwarded-Encrypted: i=1; AL+hErFmlqCme4N1vLp6lo/djawoz6oAuRyhE5v3J5b15azIR3oqzWlPeEpMCFASn6nIyEfkNkrtdiOio5ogJK70@vger.kernel.org
X-Gm-Message-State: AB4q+uFScPfJU8FkuI/IP7r8v/Tz3VyWolcRI0ypxysCFuG3VnPAq5zu
	k68Yov+E5f4B+jLc1ZAPfPUWjPUHpGT5s42+JUup+/nvokbep5b4HqDdzV+TLRc1tk8=
X-Gm-Gg: AZFdTZfwWRy7zI/D/CAb9igrIeOweGPhADDpNdEL0yChIOQmY2hCFB1nL2hvnSlO+qp
	CT7phuRRjCP87Xi+qgdV+1gwYcyvO1z99f/2gExe7rCdBHcmAfi9Xe9K+yc/Qyj9eAi7FT2Lw9k
	t4oN1VGe7wjUkhX6xNx5ALS/K+ZamFiTFvPcLKGX6g0lDVCCJymeR7JHSPdsKIrnSIHUuIygtrS
	YqQaE9P6ikgqqviT4zblWmsKPs2x0pNPsW/IlI+RDEBzoQdTd6KsPps85XoBq3um6meMW6AmfLr
	mndcB7sbXY1FBmLs209nEnuw1Q9AHyvzOEnRzwm5z3wARQtFQXh1C3pcCI8oTFQCH2mvwZ3fz4D
	n4BtCUdAJm2zORgOhWBMHBAVxLDcV1aiZh5lVsG9S855/99AI6IFAnwPTqJ+UWjBTdTh8KTwbqP
	jatyW598ebw6IOW967jbDZdM6OJ2af3AyQw3ZIQTRvutvoKezcBmaHyDwxKr4MOMk6zNItfuTJc
	4MHk6KJ55OaNKL59fhyQ9cphwmN7tp1LIJIxon7gclwJFISwwn/cWhwvcuErJhnfDwAVPUrfWgL
	27cLof1IdzBtHGOiRIRowFYeSCtLeKQ5h8u+W6ezHo1xHCbSbDyQvxoLST9u1NX1CXui8p84sx9
	QfQRPLcq03aKUK+WacmaM7w==
X-Received: by 2002:a05:6000:2383:b0:4ef:d4dd:44a6 with SMTP id ffacd0b85a97d-4effbcc1efemr21459302f8f.30.1798220845234;
        Fri, 25 Dec 2026 09:47:25 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm17950711f8f.11.2026.12.25.09.47.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:24 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:23 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 7/9] dm thin: report unmapped blocks with SEEK_DATA and
 SEEK_HOLE
Message-ID: <fee4b95b0082e3eba5b67545d0ac70c958bccec5.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A thin device reports all of its range as data, so tools that copy or
back up a thin device read and write every unprovisioned block.

Implement ->seek_hole_data() for the thin target: an unmapped block is a
hole, a mapped block is data. Holes are whole thin blocks. SEEK_DATA uses
the existing next-mapped-block lookup; SEEK_HOLE uses
dm_btree_find_next_absent() in windows of 64k blocks, so that the root
lock is dropped and fatal signals are seen during long mapped ranges.

With an external origin, an unmapped block below the origin size reads
from the origin, so the query is forwarded to the origin for that range.
A pool in fail mode returns -EIO.

dm-thin inserts a new mapping before it completes the write that
provisioned the block, so a completed write is never reported as a hole.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-thin-metadata.c | 34 +++++++++++++
 drivers/md/dm-thin-metadata.h | 15 ++++++
 drivers/md/dm-thin.c          | 90 ++++++++++++++++++++++++++++++++++-
 3 files changed, 138 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcbe53..f97ad0446cad 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -1638,6 +1638,40 @@ int dm_thin_find_mapped_range(struct dm_thin_device *td,
 	return r;
 }
 
+int dm_thin_find_next_mapped_block(struct dm_thin_device *td,
+				   dm_block_t begin, dm_block_t *result)
+{
+	int r = -EINVAL;
+	struct dm_pool_metadata *pmd = td->pmd;
+	struct dm_thin_lookup_result lookup;
+
+	down_read(&pmd->root_lock);
+	if (!pmd->fail_io)
+		r = __find_next_mapped_block(td, begin, result, &lookup);
+	up_read(&pmd->root_lock);
+
+	return r;
+}
+
+int dm_thin_find_next_unmapped_block(struct dm_thin_device *td,
+				     dm_block_t begin, dm_block_t end,
+				     dm_block_t *result)
+{
+	int r = -EINVAL;
+	struct dm_pool_metadata *pmd = td->pmd;
+	dm_block_t keys[2] = { td->id, begin };
+
+	down_read(&pmd->root_lock);
+	if (!pmd->fail_io)
+		r = dm_btree_find_next_absent(&pmd->info, pmd->root, keys,
+					      end, result);
+	up_read(&pmd->root_lock);
+
+	if (!r)
+		*result = min(*result, end);
+	return r;
+}
+
 static int __insert(struct dm_thin_device *td, dm_block_t block,
 		    dm_block_t data_block)
 {
diff --git a/drivers/md/dm-thin-metadata.h b/drivers/md/dm-thin-metadata.h
index 2f64f48b5f19..f09d0fcb1719 100644
--- a/drivers/md/dm-thin-metadata.h
+++ b/drivers/md/dm-thin-metadata.h
@@ -156,6 +156,21 @@ int dm_thin_find_mapped_range(struct dm_thin_device *td,
 			      dm_block_t *thin_begin, dm_block_t *thin_end,
 			      dm_block_t *pool_begin, bool *maybe_shared);
 
+/*
+ * Find the first mapped block at or after @begin.  Returns -ENODATA if
+ * there is none.
+ */
+int dm_thin_find_next_mapped_block(struct dm_thin_device *td,
+				   dm_block_t begin, dm_block_t *result);
+
+/*
+ * Find the first unmapped block in [@begin, @end), or @end if every block
+ * in that range is mapped.
+ */
+int dm_thin_find_next_unmapped_block(struct dm_thin_device *td,
+				     dm_block_t begin, dm_block_t end,
+				     dm_block_t *result);
+
 /*
  * Obtain an unused block.
  */
diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
index e695fc356c4d..8c98f8f242ca 100644
--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -4468,6 +4468,93 @@ static void thin_status(struct dm_target *ti, status_type_t type,
 	DMEMIT("Error");
 }
 
+/* Unmapped blocks below origin_size read from the external origin. */
+static loff_t thin_origin_seek(struct thin_c *tc, loff_t pos, int whence)
+{
+	loff_t origin_end = (loff_t)tc->origin_size << SECTOR_SHIFT;
+	loff_t ret;
+
+	if (!tc->origin_dev || pos >= origin_end)
+		return whence == SEEK_DATA ? LLONG_MAX : pos;
+
+	ret = dm_bdev_seek_hole_data(tc->origin_dev->bdev, pos, whence);
+	if (ret < 0)
+		return ret;
+	if (whence == SEEK_DATA)
+		return ret < origin_end ? ret : LLONG_MAX;
+	return min(ret, origin_end);
+}
+
+/* Bounds the time that one metadata walk holds the root lock. */
+#define SEEK_WINDOW_BLOCKS (1 << 16)
+
+static int thin_next_unmapped(struct thin_c *tc, dm_block_t block,
+			      dm_block_t nr_blocks, dm_block_t *result)
+{
+	dm_block_t end;
+	int r;
+
+	do {
+		if (fatal_signal_pending(current))
+			return -EINTR;
+		end = min(nr_blocks, block + SEEK_WINDOW_BLOCKS);
+		r = dm_thin_find_next_unmapped_block(tc->td, block, end, result);
+		block = end;
+	} while (!r && *result == end && end < nr_blocks);
+
+	return r;
+}
+
+static loff_t thin_seek_hole_data(struct dm_target *ti, loff_t offset,
+				  int whence)
+{
+	struct thin_c *tc = ti->private;
+	uint32_t spb = tc->pool->sectors_per_block;
+	loff_t block_bytes = (loff_t)spb << SECTOR_SHIFT;
+	dm_block_t nr_blocks = div_u64(ti->len + spb - 1, spb);
+	dm_block_t block, next;
+	loff_t ret, mapped;
+	int r;
+
+	if (get_pool_mode(tc->pool) == PM_FAIL)
+		return -EIO;
+
+	/* Each pass looks at one unmapped range and the mapped block after it. */
+	for (;;) {
+		block = div_u64(offset >> SECTOR_SHIFT, spb);
+		if (whence == SEEK_HOLE) {
+			r = thin_next_unmapped(tc, block, nr_blocks, &block);
+			if (r)
+				goto fail;
+			if (block >= nr_blocks)
+				return LLONG_MAX;
+			offset = max_t(loff_t, offset, block * block_bytes);
+		}
+
+		r = dm_thin_find_next_mapped_block(tc->td, block, &next);
+		if (r == -ENODATA)
+			mapped = LLONG_MAX;
+		else if (r)
+			goto fail;
+		else
+			mapped = max_t(loff_t, offset, next * block_bytes);
+
+		ret = thin_origin_seek(tc, offset, whence);
+		if (ret < 0 || ret < mapped)
+			return ret;
+		if (whence == SEEK_DATA)
+			return mapped;
+
+		offset = mapped;
+		if (fatal_signal_pending(current))
+			return -EINTR;
+	}
+
+fail:
+	/* the metadata lookups return -EINVAL when the pool failed */
+	return r == -EINVAL ? -EIO : r;
+}
+
 static int thin_iterate_devices(struct dm_target *ti,
 				iterate_devices_callout_fn fn, void *data)
 {
@@ -4504,7 +4591,7 @@ static void thin_io_hints(struct dm_target *ti, struct queue_limits *limits)
 static struct target_type thin_target = {
 	.name = "thin",
 	.features = DM_TARGET_PASSES_CRYPTO,
-	.version = {1, 24, 0},
+	.version = {1, 25, 0},
 	.module	= THIS_MODULE,
 	.ctr = thin_ctr,
 	.dtr = thin_dtr,
@@ -4516,6 +4603,7 @@ static struct target_type thin_target = {
 	.status = thin_status,
 	.iterate_devices = thin_iterate_devices,
 	.io_hints = thin_io_hints,
+	.seek_hole_data = thin_seek_hole_data,
 };
 
 /*----------------------------------------------------------------*/
-- 
2.53.0

