Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985026;
	b=C1bSC5Yil2s0NIOPuYvlYJ5CGJbwSbO6giI56i2ZoAPEKc7YuLXUM70gBqYfFGXIZ8b0
	 sgjl5XxjF2o67xa6SM4RSbWK6E9Pofe3duoX+jVU/tIgiOi0zB+YuZ0Kel5VzSIigIY4z
	 56SO9x7RHMpqYaB+cU3m5+aURQtpSKEcYtkgjk0m5vQj4TZsmIDkc55r8HH4Hqsm9qxop
	 VUfFavj3hYv2qTAiZ70EWIMpgZ91DvLeGouGu2pNpA9ukEnJHOKXJybD3gIWnsG79xl+e
	 QS+RaqZM0wxlJd1KjtSp0i6MBc5A/l+vNULkaMfiipVx58fr3imJgWuGrKyW+R1sryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YIJPuAdnOV085GtiIApNnvUU4MpWkOoPJ6NycMHN9W0=;
	b=h1Lz4qEGfjqNAGDVE/USszP/1fKYuyyk7qy6oK86HNn2I3F6j3j/BcS0+A/vF5EfGu/E
	 ffcw3gXqZoS4IAh3sROcQKHGnaJ6K32iMNJU93QXhkWy0o76TTrFyOkvhrmM7bGByiuaq
	 s0eTXsYdT/8IpvV+1hF0LldHLrFvhElgQd5OX42tM87J/5eT8vFcx+gzrbAm6OSzRHeMH
	 M8X729H1hgGZqCHL+W0fDviVLz+Q6fC0nGeYP+YjFLlE9CQVwb0drkIyXu/uxlMgLe7jq
	 daK6Co96J8flSwFhPRcF6H3J8/9JPdwCc+BoqpSQvpwSITmo92yQ64Ae6J/AlsokD1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcpNd7Xv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 34509606A31A;
	Wed, 23 Dec 2026 00:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcpNd7Xv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3576C1F000D9;
	Wed, 23 Dec 2026 00:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985025;
	bh=YIJPuAdnOV085GtiIApNnvUU4MpWkOoPJ6NycMHN9W0=;
	h=From:To:Cc:Subject:Date;
	b=XcpNd7XvSHstyXfubSufeAsNcbOiyZ6dXqbr5XclyadkyeXDpeWyMZQhIL5Zh7Bqj
	 QKOCew0z5TU4nqLhnpU6LFNo99tkHGpd506OwCF+N6ien7MV1lp4Xtkail43L5rLKt
	 +pD8lQ+4j9Y/W9xAYV8x41qmpBkuUEQ9ec9+Z0P0orXoYL434Lvy4R4CbdQjzWOH/0
	 XG7sL5LbLSOhOhhJhLnuQYb0hFCeNNhXI5kWyGAS5GJLjfnHnPk4ueX+iocPbYLEm3
	 fJ9tqvYZO84MDERuRJ6LnAwFUMFNP1smi/y+Al38VlcLmT4Uxyd8QjutxvNpTY0XHW
	 3eSwT2gDTWDYA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: luto@kernel.org
Cc: tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	vincenzo.frascino@arm.com,
	avagin@gmail.com,
	0x7f454c46@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH v2] vdso/timens: Publish frozen offsets after vvar initialization
Date: Wed, 23 Dec 2026 02:16:52 +0200
Message-ID: <20261223001652.3530561-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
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

Two single-threaded processes can pass current_is_single_threaded() in
timens_install() and race in timens_set_vvar_page() when they call
setns() on the same new time namespace:

  Process A                                 Process B

  mutex_lock(&timens_offset_lock)
  ns->frozen_offsets = true
                                            if (likely(ns->frozen_offsets))
                                                    return;
                                            Return from setns()
                                            clock_gettime(
                                                CLOCK_MONOTONIC_COARSE,
                                                &ts) = 0
                                            ts = { 0, 0 }
  timens_setup_vdso_clock_data(&vc[i], ns)
  mutex_unlock(&timens_offset_lock)

Call smp_store_release() after initializing the VVAR page. Use
smp_load_acquire() to read frozen_offsets on the fast path.

Fixes: afaa7b5ac7c8 ("time: Allocate per-timens vvar page")
Link: https://lore.kernel.org/r/877bh6dytw.ffs@fw13
Reviewed-by: Dmitry Safonov <0x7f454c46@gmail.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
I went this through a few times to make sure that I think that my
thinking is right.  At least, if there is a mishap, it should be easily
to noticed as a false positive.
 kernel/time/namespace_vdso.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
index 5ac7b6a6d3a8..a61e5cb63e41 100644
--- a/kernel/time/namespace_vdso.c
+++ b/kernel/time/namespace_vdso.c
@@ -93,8 +93,8 @@ static void timens_set_vvar_page(struct task_struct *task,
 	if (ns == &init_time_ns)
 		return;

-	/* Fast-path, taken by every task in namespace except the first. */
-	if (likely(ns->frozen_offsets))
+	/* Pairs with the release store below. */
+	if (likely(smp_load_acquire(&ns->frozen_offsets)))
 		return;

 	guard(mutex)(&timens_offset_lock);
@@ -102,7 +102,6 @@ static void timens_set_vvar_page(struct task_struct *task,
 	if (ns->frozen_offsets)
 		return;

-	ns->frozen_offsets = true;
 	vdata = page_address(ns->vvar_page);
 	vc = vdata->clock_data;

@@ -113,6 +112,9 @@ static void timens_set_vvar_page(struct task_struct *task,
 		for (i = 0; i < ARRAY_SIZE(vdata->aux_clock_data); i++)
 			timens_setup_vdso_clock_data(&vdata->aux_clock_data[i], ns);
 	}
+
+	/* Publish the initialized vvar page to fast-path readers. */
+	smp_store_release(&ns->frozen_offsets, true);
 }

 /*
--
2.47.3

