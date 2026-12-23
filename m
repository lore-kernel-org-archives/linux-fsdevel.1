Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045325;
	b=VSSuKvewGLsm1EFjYXLba1u/AmpxqkdzciCyG1wLBR3hG3H9PK8Rz+F+yQVJw0iJHwIA
	 mf7Ilc3EVFHCgQn9O6AzrNYrcjd/pWPIJ8U4ehDdv1BUAH1k17lvVaaSorJ4eH7z2poN6
	 u+T9ZKFAYtwRjY4Fj0yssKRr4i0xU80xCq2CycOQeno2jWXN1EyK1OIVEk34nGkXxf0cs
	 KZxWs9OMGUp72RGjApBd0CIs3CrtSWVmLLO+cjE4YKCAezQvPpwQOq5DL7JmKOXiIZHPh
	 PYyZqVcC1YsduAyZlfBUR+hov4nA1/1Ag0iHfCmTbpM7gh/dW0I9/Neyz/tusKMstbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
	b=dl7Jp5f4GuhU/36edkSaAFr3YW1gem5kaPWMLic9H8j2oYmxfSB7sGZ/vXbdlvirN5t2
	 lXr4nGpRG+YEduMFMcRP8XUkYlRvMVH8Iri44pqkudwSwbciW9iMWPGbysrxWP6lWhrrM
	 pNi3Aau4cddv1EawVD2XG2SXj5RQnyy52KsTA49PaevRxFDsFiEiuLkA30tzZOuFmfzVH
	 2XlYl3cftng9YlZZGibU44arBcqsEg1qMFOXVqYbWn9ZPxnM6ZZTwSXsX8IFzUk7npjBY
	 GLgnbGWeWYVgR/fP2Cyfrr2yfd8j4l/WxVDkmc5wKYmTz9mguNfi3hXHu/DvzH1BHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GupZ5pEC;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B461D606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B461D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GupZ5pEC
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d60183f9so1963228c88.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045324; x=1798650124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
        b=GupZ5pECPzz6wTYFkAKi5CeHuFhMmOhCUMvYmLby1JETo6xENacF4jWDQIomOdFE4H
         Xk4qa4WnrEPziSeIc0XhtKNHQmd75bUgst8Krb4UtNYe8tsIZ/F3mvIjN1Nt2M9T2OOl
         4iqvFCq9wERV7yBbKmwn8Iv9HNchsHXVPIuhoDOhO4fUYblCk2sOAvu7zCGBZXk6yQ90
         cXOaza+DOtb2dKpmLYqyAz3xG9Csd3PhBDGiu1WXq1gYQGnJM4rTHIDKX6iy7tbPIIET
         FmhzLmZU/4uwUspm317JPNlCt6yZsnsUKU2UzpK+205gnIfS2r1vl+dVUN0p7bChaQ91
         bSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045324; x=1798650124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
        b=oJQRzGfq12CuFQ5xmHJ8QIev7AMvI52hRT7xCcUdHe+lsQBOemEJupVeMmkp5HnPBF
         RCvHzfkoHfAISnvCvMHn6MkEVEIucTOXJ2Dcf2UZhqvlZw6CaMwZy22FeM61i7mS21Vh
         0iQy9PduMU9iuhyBI1B/sE/DP5rIEkmnGQK4y3LlC1IX+UXNAMeIYCCYFmifHbVkTeAO
         EdIABEspG5il4zAy1VfvYUACgOC6SwJugt2GAdXDFmbhirXPiBZOFnb9H5qBvTAziU8B
         qbx3mksvR9Q8OpSl8ODdPUz5ym8LxhloSjwnNnkU8M0JiOAacALWb+1dL+F9gCv5JS/Q
         q4GA==
X-Forwarded-Encrypted: i=1; AL+hErE7hQN+/O1+rpY47qanH5ddS9szgj9rbyWGQwQxP0PtVQp65bgaKe/Rn8D9UMglc4geBIUTH/O0kCL0HJ78@vger.kernel.org
X-Gm-Message-State: AB4q+uEQTm83MeholT8Lr9HGacJGxMeMi4Kfapw/QB6VFxRB/XG3saV0
	BZlDHYzg5Z8x4t9rndnycnw83AdX58oQ5n7Nec/gyiJVu3rcPB+x39XC
X-Gm-Gg: AZFdTZeg/Cdk1OXpa9sbCbIpxP20sfBEhhsfEP93iXZf3e8WFU/u8Kba8Fr6Fhzz61P
	lH29OttuJ08WueHcWeqiG1g9YqIlvs5On6LAQ9RLyNVPkq8sLW6NH85eC0tgoAo0nnBMMIjuzco
	AV4cZWpXerF3K9kJ1NwGd3TUo2vHYx8imZxC19KRM+hE2b9NXuJkgh6a34yf3U0BB9pDPcdH+Gl
	9aAzJgLecet2pQanka6E1aqQP1u/0WpBMFjuwBaLe5FtEvOX4w7CDCoMPUowLZ1H6X1sDRhiRWu
	UML8D1UIr0wEKebwf1auwQnzarfPz6pYd9RltuKwy8gYMf+vi/W0nlBj9YOmUoUOLRM3DGDXHPP
	LtI1EjsEpC9CQdXthxchQAtkzxZ/KwfAI0TtjDc3+ULCReYUgDV1bvYVXYl/kqSzW154pV2k0xi
	Llv7LR8l4OF9t2bgwIc/wEvFeC9+uNdmI0HSFxeh9fZ0IgrmK6dXhgqh0gtK3BVHXMusSiazYvz
	K0LzBx3qGgDk6gUxqMF9U9GePWBr4WOJOw783Mdzg7tNdv4iXokV96SqAaX/WZHERg4tcP4Cka0
	oKS1qgDlVIk4LGVZCWEHs8xiNC8QWnb4JyDie4yUugOkh+NBB9CT8mvzgRfFHS0pvZqIt3PRf+i
	Z5pV8a+I+5Nwy4ks=
X-Received: by 2002:a05:701b:2410:b0:1b7:8093:dd49 with SMTP id a92af1059eb24-1c9b8c277bbmr5388728c88.22.1798045323762;
        Wed, 23 Dec 2026 09:02:03 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43744032c88.5.2026.12.23.09.02.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:03 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring: defer request file release in completion flush
Date: Thu, 24 Dec 2026 01:02:00 +0800
Message-ID: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

__io_submit_flush_completions() holds ctx->uring_lock and calls
io_req_put_file(req, true), which can invoke __fput_sync() and block in
a file's ->release while still holding uring_lock.  For FUSE with
writeback cache, fuse_release() waits for writeback and the FUSE daemon
needs uring_lock to process the ring, creating an ABBA deadlock.

Use deferred fput in the completion flush loop so ->release runs after
uring_lock is dropped.  Task work still runs before returning to
userspace.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 io_uring/io_uring.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c869..43e2353 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 	bool drain_done = false;
 
 	/*
-	 * Drop the files before the CQEs are posted, so they're released by
-	 * the time the completions are visible. Not for requests that are
-	 * requeued or still referenced, those aren't freed below.
+	 * Drop the request file references before posting CQEs, but use
+	 * deferred fput here: this runs with uring_lock held and a
+	 * synchronous __fput_sync can block in ->release (e.g. FUSE
+	 * writeback) while the FUSE daemon needs uring_lock to make
+	 * progress.  fput() task work runs before returning to userspace.
+	 * Not for requests that are requeued or still referenced, those
+	 * aren't freed below.
 	 */
 	__wq_list_for_each(node, &state->compl_reqs) {
 		struct io_kiocb *req = container_of(node, struct io_kiocb,
 					    comp_list);
 
 		if (!io_req_shared(req))
-			io_req_put_file(req, true);
+			io_req_put_file(req, false);
 	}
 
 	__io_cq_lock(ctx);
-- 
2.50.1 (Apple Git-155)

