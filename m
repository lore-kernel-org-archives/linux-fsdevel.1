Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190387;
	b=cOzt56jWG7CXV7Oy7Pe1xdv/7N/U7nMKUfe61sWhJI5r8AwnWVzKOjh6+xQt/w5+RBvJ
	 21vrNZYte3WaExeSXqHosFpDrD2M8omzjISJ9I5uV0mQJzEi8CspsvFVFo3tG/uqWpQfZ
	 sRqiUpgK+E4qautT/0Qd5LNK2U+Uh5nbBsW8Zu9zwxlWEYNNRrCVMwa7w9favLSQXnuqc
	 o9MeklBieoJmfqUkzg+8zEb/FiTtRk0hKKc5zGUt52ahYkdDZTYiVooHkzYGLlWx8/T7v
	 zkCHWdi2nZoPc57HhJ9oszwrC1IC29bal58cHmWhOtd61TvG/zuc/Np4X4T1CbuvlDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190387;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1PN17T+cVyYa6JFQHyy5+FIvpJtkfjjC0hyjZU03bgs=;
	b=eDojk6wUczXaTjpwx1bhEVbMip6625iwTiKi/Bx56z5iF7WbVBi+6RV3JT/DIwOV3Us0
	 90GpjDKe0bM7piNWaN8sqD2K/navKJKtyeFDBuwY5JwPU1KViAK4jDhqT3Ec6ZYcbHBiu
	 RvUlZDuCel4zGrBTiLA083qaMZWrxNERxwPxqJIoDhXoygJ297gVi4mPlVaIsQgUC2gRp
	 1R3jq8NDoi2W9AQ99hP9yTF6FGBnVvxE1qajSHDCuKQBZ0G2UwVjRLrkKoawCsZO9Qevp
	 KhCIqrJkJ/IgNCPrHMv03/kYuU8nT791fj9mBS0kLzFK5gO/vsLhoOZf3nO47Iky/+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jTbGCojt;
	arc=none smtp.remote-ip=91.218.175.166
Received: from out-166.mta0.migadu.com (out-166.mta0.migadu.com [91.218.175.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA48606A339
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 09:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA48606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jTbGCojt
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bPkadYGF6Q2wfQ3OC3Jd8MxWiR+RZZMoulT1XuB0jZk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798190385; v=1; x=1798795185;
 b=jTbGCojtl/c3MrKAzn6WtgW1/KVxlzIeQQz/+nN0ve6/Zf4CPc2cmMJiO2TUaGjIzWFZuupB
 xqZAOSEIyQk6IDAnPDN/rFN43Lyb0hMc3Q9kOKgS5OokpUmM81u6WXHl2qxtQD2zffQsNc5zP9/
 lEsmLt/t9fiVpGuPNZ9JDTyI=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 53b810a0823d5f1f;
	Fri, 25 Dec 2026 09:19:45 +0000
X-Mizu-Trace-ID: 53b810a0823d5f1f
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
Subject: [PATCH 3/3] fuse: add fuse_unique_refill tracepoint
Date: Fri, 25 Dec 2026 17:19:12 +0800
Message-ID: <20261225091912.3691160-4-baokun.li@linux.dev>
X-Mailer: git-send-email 2.55.0.427.g3ec1f9b5025c.dirty
In-Reply-To: <20261225091912.3691160-1-baokun.li@linux.dev>
References: <20261225091912.3691160-1-baokun.li@linux.dev>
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

Add a tracepoint that records the connection and base id whenever a CPU
reserves a new per-CPU request id range.  This allows measuring the
refill rate per connection (~152 refills/s at 10M IOPS with 65536 ids
per batch) without adding a shared counter to the hot path.

Note that CUSE never sets fc->dev, so its refill events report
connection 0 and cannot be distinguished per instance.

Signed-off-by: Baokun Li <libaokun@linux.alibaba.com>
---
 fs/fuse/dev.c        |  3 +++
 fs/fuse/fuse_trace.h | 19 +++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index a1e51b0e1306..95985658b505 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -200,8 +200,11 @@ EXPORT_SYMBOL_GPL(fuse_len_args);
 static void fuse_refill_unique_cache(struct fuse_iqueue *fiq,
 				     struct fuse_unique_cache *cache)
 {
+	struct fuse_chan *fch = container_of(fiq, struct fuse_chan, iq);
+
 	cache->next = atomic64_fetch_add(FUSE_UNIQUE_RANGE, &fiq->reqctr);
 	cache->end = cache->next + FUSE_UNIQUE_RANGE;
+	trace_fuse_unique_refill(fch, cache->next);
 }
 
 /*
diff --git a/fs/fuse/fuse_trace.h b/fs/fuse/fuse_trace.h
index 60baa10bbcb9..55e678988acd 100644
--- a/fs/fuse/fuse_trace.h
+++ b/fs/fuse/fuse_trace.h
@@ -77,6 +77,25 @@ OPCODES
 #define EM(a, b)	{a, b},
 #define EMe(a, b)	{a, b}
 
+TRACE_EVENT(fuse_unique_refill,
+	TP_PROTO(const struct fuse_chan *fch, uint64_t base),
+
+	TP_ARGS(fch, base),
+
+	TP_STRUCT__entry(
+		__field(dev_t,			connection)
+		__field(uint64_t,		base)
+	),
+
+	TP_fast_assign(
+		__entry->connection	=	fch->conn->dev;
+		__entry->base		=	base;
+	),
+
+	TP_printk("connection %u base %llu",
+		  __entry->connection, __entry->base)
+);
+
 TRACE_EVENT(fuse_request_send,
 	TP_PROTO(const struct fuse_req *req),
 
-- 
2.43.7

