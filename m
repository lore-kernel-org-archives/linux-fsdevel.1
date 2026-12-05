Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491905;
	b=5k36kwgE5t4tTEzXtg7yNgzLvlSbNR2ib6xPvROUdfHlaPa6lq9lU62Gc35jiaQ/Y/Uk
	 i/wM7m6pXBIRmODeF7aLmCUP2bccGNX/jcQ9m05iwF5mO6OlJupXCqpNXdXd7CIo9SLxA
	 qYk5ezD9mGYdPpAoB7V5pb44qyzxKIwxX0u/R9B1mmtdr9v/t/DTsqLal8u+CqKq2qOH5
	 aEG4lf0UXF2ux1HJEX/djLbQ893InGIv6T5Z6jWe0JtzdV28QYuzbo6BwCXchDK2ZSI+e
	 rtNNR2PoHDi+N0dUK0G8d6xFCknZNfciP5Pd9sJvAvFFIKrmjl4ast0A4l4C61iPwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=1/gevMNaN/4/mzj8OcBdAuLmnCDkOprGqyE3lg4OXhU=;
	b=PE3G2loumkmPE++FxcV23hhs86bdJONUUR+mF637s1Fxof8xch9W7RerP1AZES5m8Y1e
	 yry4ltgIUDTEBz+GHNbKQ0qUm6GQ3Gu1lbj+Ty7ApIiW7/GbTt3g5/AI6/rHuVyEXUbax
	 fUL99HazWAxEanvOE57UTSc6cQbN5yMK7Do4jdDbqTYCYLF47rb4tMjoZeVwdWkXPQDh+
	 aKHuhaC6SFb77g/bB8mJKxV/YF3e1ZChoGLA7A9nAypJMKYp4PXn8WozGTo8SxsbNjPu0
	 MV6K0CbWH2zy08vnkJDP0f9BgN3eth5pXphWQcg+4MwW0d8JbYU4DKcBzgSPCnL/fuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PpQtIzaW;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B093D606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 17:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B093D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PpQtIzaW
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-6f4d828b9eeso1550449eaf.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 09:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796491903; x=1797096703; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/gevMNaN/4/mzj8OcBdAuLmnCDkOprGqyE3lg4OXhU=;
        b=PpQtIzaWQTCPaxSVnMOqvMSC1mtCPxlTqz7s7CY1/+x7vUcloPlZv2C6c7Et6X+TUf
         0uTo3eDj1r9qRHhfdoVbPfOPkaaLus7B8EA9WOf/p1r5bBOTi9O7G1lyjvmfYbqvb3jy
         /PY4aKVipTAnl+4FEWvBO84cBo8EdpNB4yXXPvRhUGw6c4s1ahymCTSKztD8jWFdSrYw
         sDV+oCuS8pLr0ahhEjsaxndF7P/THqBq5Mky7Zwjj+flXSSjijzjXdIpebBbz0fz0giY
         My0H027ZzZbcAYR+LgcCB/lJ8E4UmmE2Et3Lz9zgldN7Af7fKyGdQdLqf7XwumgYifo5
         325g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491903; x=1797096703;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/gevMNaN/4/mzj8OcBdAuLmnCDkOprGqyE3lg4OXhU=;
        b=Cw6xFoeLzvE16MpUv272Ef0ML2jSjxNZAWLLFWDYjtgjC+gelbkeVqzfxIdLuKbF3P
         Woczs9AAxe6MSBvuOHNaNie3hPNNJChi6oaLLYwp4ikrEau1gHdE4ezztQySjqxAmicY
         7v5q6eOjP9joHT6FpvkTWwuIqsV6pQYyF2JgN3UrgctFjssJ5nfCJceBFkSbuHUAB9+B
         aK8a/frKEnUjy7PRdWIyu2SnTQ+nMFTpNzopKb8LceupIwW22YDxfbcI5722Phl+Ip9a
         ZXLWJCCgOo0LOLlUEdSm4Q21n7ygsi0nHL5ruuc/Pc/E5sqrqGenDzdK1QDOKusvLoGb
         SgHA==
X-Forwarded-Encrypted: i=1; AL+hErGPqoOcbLa4+80unwj5uGDP2xScQnqci2aMRUBurlarYqgD6aMvOVQoQbBbWt4cDjMV2DCiK5uVBqp50FzH@vger.kernel.org
X-Gm-Message-State: APuU4Z8MG/USbtokfRdiQ9cv/+HynPzoFlERbHtCXZ7z5HVgar/dmP7c
	VM496dznhztXc5Tv4wBpdcuOL7g61bdxByJD503kg6/7WiR4dSMmmB20zSuVE+lhgGZ0aUBcDUc
	lUsyUuwadyw7hUFr6iiL9QbkIQcgPXQ==
X-Received: from jabem13.prod.google.com ([2002:a05:6638:4dad:b0:622:9529:ee52])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c7cd:b0:71a:ef4a:8693 with SMTP id 006d021491bc7-71bf20739c1mr3371357eaf.21.1796491903488;
 Sat, 05 Dec 2026 09:31:43 -0800 (PST)
Date: Sat,  5 Dec 2026 17:31:40 +0000
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205173140.231384-1-zhenwenliang@google.com>
Subject: [PATCH] netfs: Order the issued_to update after queueing the subrequest
From: Zhenwen Liang <zhenwenliang@google.com>
To: David Howells <dhowells@redhat.com>, netfs@lists.linux.dev
Cc: Paulo Alcantara <pc@manguebit.org>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

netfs_prepare_write() queues a new subrequest with a release store and
then drops wreq->lock, and the issuer then advances wreq->issued_to with
a plain atomic64_set(). netfs_collect_write_results() reads issued_to
before the subrequest list, so on arm64 it can see the new issued_to but
an empty list, jump collected_to past the in-flight subrequest and end
writeback on its folios too early. Not reproduced. x86 and POWER are not
affected (TSO, and the lwsync in the unlock orders the two stores).

Use atomic64_set_release() for the issued_to updates and
atomic64_read_acquire() in the collector, as David Howells' unmerged
bvecq series already does.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Link: https://lore.kernel.org/r/20261008102253.1003776-7-dhowells@redhat.com/
Fixes: 288ace2f57c9 ("netfs: New writeback implementation")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
David, would you rather carry this ordering yourself as a separate fix
(so that it can go to stable), or take this patch?

In linux-next, 6703bfa120ef removes netfs_write_folio_single(), so the
last two write_issue.c hunks drop there.

Compile-tested only (arm64, W=1).

 fs/netfs/write_collect.c | 3 ++-
 fs/netfs/write_issue.c   | 8 ++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/fs/netfs/write_collect.c b/fs/netfs/write_collect.c
index 6e8ea53..efad395 100644
--- a/fs/netfs/write_collect.c
+++ b/fs/netfs/write_collect.c
@@ -230,7 +230,8 @@ static void netfs_collect_write_results(struct netfs_io_request *wreq)
 	trace_netfs_rreq(wreq, netfs_rreq_trace_collect);
 
 reassess_streams:
-	issued_to = atomic64_read(&wreq->issued_to);
+	/* Order reading the issued_to point before reading the queue it refers to. */
+	issued_to = atomic64_read_acquire(&wreq->issued_to);
 	smp_rmb();
 	collected_to = ULLONG_MAX;
 	if (wreq->origin == NETFS_WRITEBACK ||
diff --git a/fs/netfs/write_issue.c b/fs/netfs/write_issue.c
index f233641..f00f1f4 100644
--- a/fs/netfs/write_issue.c
+++ b/fs/netfs/write_issue.c
@@ -505,7 +505,7 @@ static int netfs_write_folio(struct netfs_io_request *wreq,
 			iter_off = stream->submit_off;
 		}
 
-		atomic64_set(&wreq->issued_to, fpos + stream->submit_off);
+		atomic64_set_release(&wreq->issued_to, fpos + stream->submit_off);
 		stream->submit_extendable_to = fsize - stream->submit_off;
 		part = netfs_advance_write(wreq, stream, fpos + stream->submit_off,
 					   stream->submit_len, to_eof);
@@ -520,7 +520,7 @@ static int netfs_write_folio(struct netfs_io_request *wreq,
 
 	if (fsize > iter_off)
 		rolling_buffer_advance(&wreq->buffer, fsize - iter_off);
-	atomic64_set(&wreq->issued_to, fpos + fsize);
+	atomic64_set_release(&wreq->issued_to, fpos + fsize);
 
 	if (!debug)
 		kdebug("R=%x: No submit", wreq->debug_id);
@@ -721,7 +721,7 @@ static int netfs_write_folio_single(struct netfs_io_request *wreq,
 			iter_off = stream->submit_off;
 		}
 
-		atomic64_set(&wreq->issued_to, fpos + stream->submit_off);
+		atomic64_set_release(&wreq->issued_to, fpos + stream->submit_off);
 		stream->submit_extendable_to = fsize - stream->submit_off;
 		part = netfs_advance_write(wreq, stream, fpos + stream->submit_off,
 					   stream->submit_len, to_eof);
@@ -737,7 +737,7 @@ static int netfs_write_folio_single(struct netfs_io_request *wreq,
 	wreq->buffer.iter.iov_offset = 0;
 	if (fsize > iter_off)
 		rolling_buffer_advance(&wreq->buffer, fsize - iter_off);
-	atomic64_set(&wreq->issued_to, fpos + fsize);
+	atomic64_set_release(&wreq->issued_to, fpos + fsize);
 
 	if (!no_debug)
 		kdebug("R=%x: No submit", wreq->debug_id);
