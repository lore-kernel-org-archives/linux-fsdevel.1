Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190370;
	b=BdL5YTQExEj8dJbmwgIDrLIpvDNMoJzAr9fK6D7UmM0DnQK34EICZVQa6MCd7GcjTORF
	 Rtc2YC6bCvaNO3+A/wyQCXMz1xAWqpbUJ4pJEpTKbqqtG4ING10c3W9mTf9niHrtNHUuH
	 CwQtHh3HFn/VCX4FdIuQFzlISYXozq/3VL6Rpt4fkeX3PfOzLT7mU6IoJsie6p2Bfss9J
	 mbWPyM1PKugozX8fByMalVzyYW+UZO79tooH6UKUtrMWoS2Q3M0EXqIvBrXIqlEhRlOxS
	 YAGwLBKRuG8KmgxIA8umN06p+CxpbilDaj0w0Kj20Nb2v6Npc1jFkbxRCAn7gh/wx7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190370;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vg97HijF93hgUg6sbmAGr7yyWVeqsfr/Co/5+ZeH4lI=;
	b=TbagJT5hmGDj+0wsyUJuOvdASB6SFOh3dczUv7HFhOHCBbycKLouecrrHqLXSmBMWhn5
	 I+9txQCUmC/kNcATD8mAARqu7s3bdMgCq0xYjRfCCs6M3UKFUC2JNjZf31AgGihLRCR/r
	 jSLKaXvkjTP5lInsdrYUox7gZNqERohGTI8GmB8VadKJ3RH8IFqmTfrQlNMEhgsHkjfoU
	 lAj9JgziE37tbRvzVMRtU+I5nrzKHhC7cOuxTROuH/M1nFCqWe4VgMNqx0lXYXxhJ83kq
	 ph/1Te9Eyd++161PgFDUFUCsk5IpcxxwddFXiweDq+fG4+DR2QIKI5tI/fO4jfZhkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PkVlFQLN;
	arc=none smtp.remote-ip=95.215.58.19
Received: from out-19.mta1.migadu.com (out-19.mta1.migadu.com [95.215.58.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECFD606A320
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 09:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECFD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PkVlFQLN
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/8v9UFs2m9KzhKoJQfUdBLdIo2abp+lwETbTWJpDrSw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798190367; v=1; x=1798795167;
 b=PkVlFQLN3SLEGMountjqADWlcBMcv6S4b4/BOWN2AtZF77M0/6K95NC12wjLhm76ggSx1L6k
 sOmbZGql3eCyLrVzRjZhEvO91SMn3cj9J6b2y+WzCKRTuF4/0ffKfmTznUUKbXnCRaNtH1eT9gD
 UJRYG4yQeAlMT6Tpvvor4hns=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3e497544825eac6a;
	Fri, 25 Dec 2026 09:19:27 +0000
X-Mizu-Trace-ID: 3e497544825eac6a
X-Migadu-Flow: FLOW_OUT
From: Baokun Li <baokun.li@linux.dev>
To: fuse-devel@lists.linux.dev
Cc: miklos@szeredi.hu,
	bernd@bsbernd.com,
	joannelkoong@gmail.com,
	amir73il@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baokun Li <libaokun@linux.alibaba.com>
Subject: [PATCH 0/3] fuse: reduce unique request id allocation contention
Date: Fri, 25 Dec 2026 17:19:09 +0800
Message-ID: <20261225091912.3691160-1-baokun.li@linux.dev>
X-Mailer: git-send-email 2.55.0.427.g3ec1f9b5025c.dirty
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

From: Baokun Li <libaokun@linux.alibaba.com>

Hi all,

All FUSE requests on a connection allocate unique IDs from a shared
fiq->reqctr protected by fiq->lock, which becomes the IOPS bottleneck
at high concurrency.  Switch to an atomic counter and per-CPU batched
ranges to remove the contention.  Also add a tracepoint to observe
the refill behavior.  See individual patches for details.

Performance
===========

64 fio jobs, 1 KiB direct random reads at QD256 over a single
FUSE-over-io_uring mount on a 64C/256G VM:

             IOPS             P50 (ms)   P99 (ms)
  Before     3.77M            4.31       4.62
  After      5.98M (+58.6%)   2.69       3.12

Comments and questions are, as always, welcome.

Thanks,
Baokun

Baokun Li (3):
  fuse: allocate unique request ids with an atomic counter
  fuse: allocate unique request ids from per-CPU batched ranges
  fuse: add fuse_unique_refill tracepoint

 fs/fuse/dev.c        | 64 ++++++++++++++++++++++++++++----------------
 fs/fuse/fuse_dev_i.h | 19 ++++++++++---
 fs/fuse/fuse_trace.h | 19 +++++++++++++
 3 files changed, 76 insertions(+), 26 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.7

