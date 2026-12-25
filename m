Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220860;
	b=fbYS5ngdR+/01j6Too0VIrOm27sEXR0vITdzv/MkLWaN/uzbjQxkvbLQznGhDYIMGzyd
	 Gv7m9hjzjV0xT7B5Qf8d2ZVBXNR4Pr+ulcRlGsCSgEl7SLw6v15KayB56NQgGss2iPWEc
	 lC3GwMLlDmcEQdy+Sm10k42g4bdimkw/4RG6cVsLW0nN/JPHakbYWUb4F3/oO9C6x4M2o
	 mEjs0MGkOvEduRrD8it+R6Eh2+Cyg2TwU0qmtI5cAFChLGFjbcU61HvmrggxbrYByTkHD
	 Dtvtvyc+jtPFMU+yGYEGgIboS6R2sD6wnVhj39nVYN7N6axlwMH+bFUL5YE8eKGoJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
	b=XJJLA/T+EIC8TGoEnY4tJaEaLiIK9pKRX7ArH0yvmqWyu8RM9VbF8EXWZphgMkRuxsqG
	 OYjh/SqNWoFN5Mdh22t4TqiaSuRBRG/Tim6ptXjLVjymNMD3zDizEDreSfVcbEXNrKBnL
	 vL0YDnbecdq0DzZbQ9jBdES0HgCJxjckyzh/XsNq3du9/LX8J6LsP15mkxICrtJpKrq/r
	 NjO9nEIaqqJf1Rq9mBCm00guHFLAIfj4WZOCaKs3Rj21tSxc/dq6rVuz4ix7N/x130V8z
	 1mpkZDRYvxg7JMneigtIWbUNQR4B/oRjhfaYQHxNjVBFUoPWRkgZd755TRWZLdB2E6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dpmeQ2e0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE63D606A323
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE63D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dpmeQ2e0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so25717155e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220858; x=1798825658; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
        b=dpmeQ2e09nB8UZjavjdC5QD0nYcFIp6JyXQ6qL9UGMPKva4MCf0HIL2tgK7k2BUGo1
         ew/cp8YHSyqQ4ue8Ooxhr+EfNGgQ1uIfGNFZvlsTK5jLLxLpVUWzZZcQrCuGqXI4j76e
         CgSetgU8wTBw5c4g/OV0K8Yw4zSqYLdks7B7PegYpftc2D90kdofypK/NRkU9VZOGiQo
         ZfkZnbbSrKCITs/PlfFcJ2TidwSwoaXcLHHM1tb1zgHYfWfrehnANCr3HPgg6uGn2e9A
         XFzdBvZCd4jZ24x85eLJstdLI3FI94DxiHL50AKHXlmkvBD1QIf6qpxmkUoJmKPEuYYn
         HL/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220858; x=1798825658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
        b=UkeP+uGJcgBB/+yhXa69axE9a2qygSz6ZY3DBzWeFkG/N4I/pjDaUKxUfrOYtgpOcp
         lYSfZcUeOCvze8CVn0aYMq2jwiaOf0yZTCP1Z204oky2kp/iqd9sHehPczBnUeRAQgha
         n8qbQ3g+ReOM509sbKPu0gOGhUsO4+aBOzpOVLuVBFvtqUMk7BIEYirWqejSOslYGf/e
         e3c077JvqMDO1QPwkhgXKdtP6H7BE8fdBHsZJyIRHe8HvWM9Z79ZbzQg2OxpU2XQvq6i
         IPIXIUiqL8Nw92kxoSCyMb5w/gM6avOTBdjnv+hqSPdvQOWfiV84L2dZjMgpmLOC2do9
         7inw==
X-Forwarded-Encrypted: i=1; AL+hErEsm6+bsI917e317KF4QcmoV7tVBTW+SPLA50OIwNCzFcr7FqfNWTrBnlFU7FtEWnsmSagGY2qSAfYqW52u@vger.kernel.org
X-Gm-Message-State: AB4q+uGDLrPXT3nASKoWlOE4XCiI/DR3Mf8pugoFF3cR6EwC7VzO5xKn
	JxnDZcYgsdoJObNZ9Qy6ApDpeF9UNUfJCyMzELBjPFZo4LeI/KV34GZEIhE8TGQWMT0=
X-Gm-Gg: AZFdTZdF8qvDA+mKCnnzUDMjnhxaRnDPpMpLpOgsUKaScWavKpg6aJfYY1ML6XL1cJ6
	ONKjzykTXZUM97d8xi3e4NoXFJQ63RtDuQIIq5RT3x3n0GusHlgzOoOkDn47eWy2LtY/azPCKSm
	HeqPOwnQ7c+BYk4uiB2HzPwg29kl9OndTMeHyeAimKhaFc3Hu61xK648a80y/+yOJXZzuJKTelZ
	sUlBZYFA/y9v5TgEeQf+NLm6/XnX+H6FbTbJ5YUgGbbsEFOSmW58MJz/FRCJBI2V9Szxh8STt9a
	gaGtA4l/2C17yHoPk/oVwgMOY3oeAAjI61uXYHlxF3FzY58qRgltORasMGPhfPguvoLr+H2tzl1
	jCZschKM5vyd0E5NNev005R5F5iXsIsZKC5S9nAfJVXeABsIMzj7LrqcCG4O5f2IF7i73q35Xx7
	p8Snb+562x+vbZPUWXllycKZcroRNx2HPeFQn8D8USgZlo41/eAmc42sU3VAXg6NKsw/w5PmgUT
	225ULIcDz7eRXR7IsN1hDFg8DnCV6KvAkvMCLGnmmfHpiUlG65duo0PLPrxA9dYdbTTh+ODd/Xs
	KuHaaInzifI+Y2FsjBbY5HglNWKZV9vsPU4nqLqzWBpPCMuR8iViGi4c9Nk350iyQMV8AHqG4Bm
	copvDhaO5ahuqkzDkHiWTDg==
X-Received: by 2002:a05:600d:2:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdcf85bcdbmr166100755e9.4.1798220858418;
        Fri, 25 Dec 2026 09:47:38 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm80545145e9.9.2026.12.25.09.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:37 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:37 +0100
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
Subject: [RFC PATCH 9/9] loop: read the range past the end of the backing
 file as zeroes
Message-ID: <4aab309db8c529036f409e84efa754167e1c3662.1798220518.git.lars.ellenberg@linbit.com>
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

A read of a loop device at or past the end of its backing file fails
with an I/O error. That range exists when the backing file shrinks
after setup. Before v6.15 only direct I/O failed there; buffered mode
returned zeroes. Commit f2fed441c69b ("loop: stop using
vfs_iter_{read,write} for buffered I/O") moved buffered reads onto the
direct I/O completion path, and the error comes from commit
f9de14bc7e7a ("loop: handle short DIO reads"), which needed a way to
end a read that makes no progress.

Treat the range as if the backing file were sparse up to the device
size: a read that makes no progress at the end of the file completes
with zeroes. Real I/O errors from the backing file still propagate, and
the buffer is still zero-filled before completion, so stale memory
never reaches the reader (commit 306df0716aa2 ("loop: zero fill bio
instead of return -EIO for partial read")). Writes there already
succeed and extend the backing file.

SEEK_HOLE reports that range as a hole, and SEEK_DATA skips it. If the
file ends inside a sector, a read of that sector still fails.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/block/loop.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index cf44d3a36c7f..52350caf1998 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -354,8 +354,10 @@ static int lo_req_flush(struct loop_device *lo, struct request *rq)
 
 /*
  * Short read or write - if we get some data, advance our request and retry it.
- * If we get no data, an oversized completion, or a non-sector-aligned
- * completion, end the request with EIO and zero any remaining read data.
+ * A read that gets no data is at the end of the backing file: the rest of the
+ * device reads as zeroes. End a write that makes no progress, an oversized
+ * completion, or a non-sector-aligned completion with EIO, and zero any
+ * remaining read data.
  *
  * Unaligned completions cannot be passed to blk_update_request(), which
  * advances rq->__sector in SECTOR_SIZE units. Backing files can legitimately
@@ -364,18 +366,21 @@ static int lo_req_flush(struct loop_device *lo, struct request *rq)
 static void lo_handle_short_io(struct request *rq)
 {
 	struct loop_cmd *cmd = blk_mq_rq_to_pdu(rq);
+	blk_status_t sts = BLK_STS_IOERR;
 
+	if (!cmd->ret && req_op(rq) == REQ_OP_READ)
+		sts = BLK_STS_OK;
 	if (!cmd->ret || !IS_ALIGNED(cmd->ret, SECTOR_SIZE))
-		goto fail;
+		goto end;
 	if (WARN_ON_ONCE(cmd->ret > blk_rq_bytes(rq)))
-		goto fail;
+		goto end;
 
 	blk_update_request(rq, BLK_STS_OK, cmd->ret);
 	cmd->ret = 0;
 	blk_mq_requeue_request(rq, true);
 	return;
 
-fail:
+end:
 	if (req_op(rq) == REQ_OP_READ) {
 		struct bio *bio = rq->bio;
 
@@ -384,7 +389,7 @@ static void lo_handle_short_io(struct request *rq)
 			bio = bio->bi_next;
 		}
 	}
-	blk_mq_end_request(rq, BLK_STS_IOERR);
+	blk_mq_end_request(rq, sts);
 }
 
 static void lo_complete_rq(struct request *rq)
@@ -1802,7 +1807,7 @@ static void lo_release(struct gendisk *disk)
 		__loop_clr_fd(lo);
 }
 
-/* Reads past the end of the backing file fail: report that range as data. */
+/* The range past the end of the backing file reads as zeroes: a hole. */
 static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
 {
 	struct loop_device *lo = disk->private_data;
@@ -1820,19 +1825,17 @@ static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
 
 	pos += offset;
 	ret = vfs_llseek(file, pos, whence);
+	size = i_size_read(file->f_mapping->host);
 	if (ret == -EINVAL || ret == -EOPNOTSUPP)	/* no hole support */
-		ret = whence == SEEK_DATA ? pos : LLONG_MAX;
+		ret = whence == SEEK_DATA ? pos : size;
 	else if (ret == -ENXIO)
-		ret = LLONG_MAX;
+		ret = whence == SEEK_DATA ? LLONG_MAX : pos;
 	else if (ret < 0)
 		return ret;
 
-	size = i_size_read(file->f_mapping->host);
-	if (whence == SEEK_DATA)
-		ret = max(min(ret, size), pos);
-	else if (ret >= size)
-		ret = LLONG_MAX;
-	return ret - offset;
+	if (whence == SEEK_DATA && ret >= size)
+		return LLONG_MAX;
+	return max(ret, pos) - offset;
 }
 
 static void lo_free_disk(struct gendisk *disk)
-- 
2.53.0

