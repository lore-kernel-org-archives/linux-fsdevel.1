Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075640;
	b=LLse3bS4zK5FD7+6fRXszhSM4/KHhjpSFaArio3vR5kyKfnrWCwLqzNZeUjUdnxnV58U
	 avjo3r2iAihIh8X6Cn//z+w3O3Whq8OMwxpN+WlyXYxMMeXbsS3umPgRFh5E6ZilTXXpm
	 EQr9vQB2U12xAZceuYkAHQHyONX8rAOyioPH/ihAdMtNuBfqxyqk5wCI+eYa7QZEG+2tA
	 gsh0uawyjZTTl0iGPK81xkvY9TLNK6qDNDzM4EcwP5FXu9hK9gz1xqhv30yZEP3ww2th5
	 B54FtktGAECOu/ivz4goTSGzS8A3Eqw0iOTBxlhLnNfKFnyFhBxLnl5BMpmV16/518w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vmria6VU44B+ggSc6cTG39tYw16YADBxRkfw3gfp8sE=;
	b=V59lUkbYypaEHX1dVF0Tf5iwf3Gr48FffCZnbObI43/CwBvqM5lFK/Q97cql5VTp6kZt
	 lMBXLObY8+fm3qDQRvRlBsMxtvm1KQjelmFcgD51ZiDVpbutVJa9xkOcUB0vXxR2I+VGB
	 5CUqxWZ/tq2ohvmnHhqN+soO+bBIWe6vjVgfwWCAN9gJ5wJtxk92tQsaYgUM/HnVniFQ1
	 NebkEd6K/x/gfe2S/FrURMeRV/zLYMgaxFm+HVkMJI95TsybQWxpY6f7oq9t7u0h5ljlG
	 UpY2zSt2DRT607MLiX50BBMjsTYGmYTUtVIxi0bS9/xhcWLapSB8SU3Q4dAWL8BncKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vipL7QIC;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB8C606A33D
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 01:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB8C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vipL7QIC
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab327ff1bso1531983eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075639; x=1798680439; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vmria6VU44B+ggSc6cTG39tYw16YADBxRkfw3gfp8sE=;
        b=vipL7QICQvBfPDBkzbrvfmJqtaw1H2IX4fS7k1te1XReudhNRKdgid7KPbs2jNOT//
         4uWbLT325dVPzS0CqdBvw9Gt1GnjfCIgv6A9TbClVCLfe59pjftfnDX52QPK1y6vJapi
         K9Y9q0pYOtM8C/mO/cD+Nnu88yunZ2Fq6FGVeRtEEQK6p7AMBXSkVLLiGxF04Z5Gc49s
         lImpuevbc2B2HSPwsWj+ffOY4OxzNjuDi6Ts3Yt1HFPC75sBNL5HAn6aT1yoyvY2RH/b
         ucKpRsmbMwRk9/bRpYVMJCgKwFkL/2smzualc1RCwKThlv3CgcWPSy+7FYxTjXoAByJB
         5w4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075639; x=1798680439;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vmria6VU44B+ggSc6cTG39tYw16YADBxRkfw3gfp8sE=;
        b=h1wdfZ4qMKlNYzEO+9riTiqWw2+7v/EJ0c4rtt944F2aa4dFBmlgZ6fbfB0VMtdHti
         LNKn7xW6jtHb0eXMtNQCjZ/cVy/nXWrbcE+8I42rWkQb4nJ36RlTJiRPkLa6UklIdIN2
         4l5RzVoqnJ8lKkWEXQDHyXQTdxOPPM2hKtKivY+ICi3WhITzbWs7X1QkuN2wsUYosliv
         TUihg1Rwahv7TOi+2qTk1WZ9OdkfEB/wovlekyX1ioxkPpOjsk/BSZsIOgk8X0ZdD0jF
         sLJqrHZr1zF4mFkXikuMY7+MYBQ4LOzkoKIGNDFkT0DFupYYKXP0tJVHEczRYN1RJhfD
         ZdBQ==
X-Forwarded-Encrypted: i=1; AL+hErGFQW4pb5Ti8BauQ29oZLtAH2PvPvJjaHq+v2SLfsetTn5q6fEwob8838B7UrJYba69JCLWr2vbeYm3Jvoj@vger.kernel.org
X-Gm-Message-State: AB4q+uFcqOxQJC7nGpkPUmN9I4lNNkweMcf+zeHwFNblxMojZzfyB4mk
	Vx2pvfb9Bb8fwXwHFnn3HslvkmiRYz0Ae4V8X6YHQhh+7bOgQzdRh9Cb
X-Gm-Gg: AZFdTZeD28JKAq1hQIffbYrqEVgnZE79ud3p6oop6pd+prqmsWQiZE1PPZ4csVfIJQa
	KnhmPxnXoxYExTOLAKBZrq+mBQIcRJpvUaM0BVIkue0puU5UVu9EtijeNBn6QJjcJvOR51PARij
	EIqJzd2gjQplonPXLh3jW7HudR60hBhl71ynJtRQFFCAthEK1DwMxXyql3C0Tp7mg84kn+l0dDJ
	BbRprFmO7ezJn32/wAwwGckVdijfl1aHdRxU7Gnr5+xmWjlK8WqGPh9y5vAwcupPc7TFZzjUWvF
	xVfwIZ3p9d/tQpmDhdEl+L9Sr137cyWD/XJqm2NcdyYJ3noA/a8oJUZg6MrVyMfmm2G3G9+llbg
	UuQUu4rsgbMXQoK3G7jPm38d7ir/EdAtCURsrbfjaDuW/2dnEDHNuVyhINXgSMjMu4vHe2A/wTP
	tx2isJfe+FXbwK5no5rZLVb6wTKuxEN5x5ejThBieYnEQXiuZYkOJdO/5Crp+cN+s0XIVra41hm
	ArqhQx8TTskbiuLI/tlA5sz98BFb04GNzyG2rKGdU5/HK2IJ1xvS6RDBO4vJrenWub8NSnb5WuX
	qT2yGvEKkqyDsb8UoA2qJ7hgwfVIO8a6rWKZjnxClkD1RsHb3luVEQPb6K8No98ZMiVnJYrcP3l
	SPv5sLQ==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr10922436eec.3.1798075638669;
        Wed, 23 Dec 2026 17:27:18 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm49228989eec.13.2026.12.23.17.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:27:18 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] io_uring: defer request file release for task completions
Date: Thu, 24 Dec 2026 09:27:15 +0800
Message-ID: <179807563564.84257.4255806979003968176@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

__io_submit_flush_completions() holds ctx->uring_lock and calls
io_req_put_file(req, true), which can invoke __fput_sync() and block in
a file's ->release while still holding uring_lock.  For FUSE with
writeback cache, fuse_release() waits for writeback and the FUSE daemon
needs uring_lock to process the ring, creating an ABBA deadlock.

Keep the synchronous release for SQPOLL, where deferred task work would
delay the release until after the completion is visible to userspace.
For task submitters use deferred fput in the completion flush paths so
->release runs after uring_lock is dropped.

Fixes: aa001b5a2660 ("io_uring: put request files before posting the completi=
ons")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 io_uring/io_uring.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index ce264b3..9e0bfad 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1254,6 +1254,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx)
 	struct io_submit_state *state =3D &ctx->submit_state;
 	struct io_wq_work_node *node;
 	bool drain_done =3D false;
+	bool sync_fput =3D !!(ctx->flags & IORING_SETUP_SQPOLL);
=20
 	/*
 	 * For a lockless CQ, nothing is visible before io_commit_cqring().
@@ -1271,7 +1272,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx)
=20
 			node =3D req->comp_list.next;
 			if (!io_req_shared(req))
-				io_req_put_file(req, true);
+				io_req_put_file(req, sync_fput);
 			if (!(req->flags & (REQ_F_CQE_SKIP | REQ_F_REISSUE)) &&
 			    unlikely(!io_fill_cqe_req(ctx, req)))
 				io_cqe_overflow(ctx, &req->cqe, &req->big_cqe);
@@ -1283,8 +1284,10 @@ void __io_submit_flush_completions(struct io_ring_ctx =
*ctx)
 	}
=20
 	/*
-	 * Drop the files before the CQEs are posted, so they're released by
-	 * the time the completions are visible. Not for requests that are
+	 * Drop the files before the CQEs are posted.  SQPOLL needs the
+	 * release done before the completion becomes visible, but for task
+	 * submitters defer it so a blocking ->release (e.g. FUSE writeback)
+	 * runs after uring_lock is dropped.  Not for requests that are
 	 * requeued or still referenced, those aren't freed below.
 	 */
 	__wq_list_for_each(node, &state->compl_reqs) {
@@ -1292,7 +1295,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx)
 					    comp_list);
=20
 		if (!io_req_shared(req))
-			io_req_put_file(req, true);
+			io_req_put_file(req, sync_fput);
 	}
=20
 	__io_cq_lock(ctx);
--=20
2.50.1 (Apple Git-155)

