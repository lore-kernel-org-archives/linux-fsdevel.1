Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728999;
	b=vCiNRb7SxZvyOZ1TO9B8RZvo84kS+ZSHkyK7FE/hcoa6o3kVoM7IikMwauIR2Ju2snGj
	 7SOsJQoZMlx4jaG+TZGcFvM4EnCqfgPoEk4h4iBs/1ZSbQjsWkNQXdtmY9/tVSozX/SBy
	 0Lp1sv8ZT3ovaPGnvPJIuVVXAE2pvCnyrRhVzj8iZKjNi2mEg8ZwVB5LPI8ou0XjLQQQR
	 7icGA9iz7vzwPuZMOSMnQMToIxpns3uB2TkUZJ9b05JVE2L4/tW6YfgVt9OrcAMUUA73q
	 +55ELlGlVgztjCrDCzqMI8xqj1gMEm/XtqSX4RApCLzc8TZcUXHlWEGwwnBWrmDYEqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728999;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3n50Oa/uZRLiSwpUYIEqquyC1he9vXx9++bwIHCgyzs=;
	b=peZWktLVtwMRIJaBGNAXW6BRTU0zHMgVoMFYm4QpvX5bK9l+lewW4m9azvqRkmmKmatY
	 UdAhqkTDyud1ct/UtpLjTdPn1aNHw3oWsq27vssre3zPQnd113Z3W061pIkko17Ap5QFM
	 WkSjhgL0F2vy1WAwR0zZA38yO+AkVsNsk00RnicZbwglvzJUkMwkViivqk87NFtL8vIR5
	 7YQfB1CtMi4ucarxIloKeaE1uZF7WHyHd+Uyb0k/H89YZPk5JCz/pdCZQSnE759p/dQBq
	 MBlB4J2TAfXO++6DBl/whon+8pTVHiia1qtmxZ+hGXIqJrVYvDVamS9fPRLgolCdHTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmUeBW7f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B384A606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 14:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmUeBW7f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728999;
	b=yHVSqipBrgyW6krmtTlY4YKrZPzvtbzUw8jZj0E66daQNdBbJLYZgb3SvMiR9JMkCtDB
	 37zhzQLVnJ7A+fK3TBCas+hgK4v0U3LFOY0xoLUU5bfjgjUOtAZ9J50L5u6PBtnT2BVhr
	 lbX+ZWXWznWzW953CI+zx3cB3cVDxuxGWoivQEhkN7kyCZEuAOmzhZq245TFDLbeEQ4VQ
	 F7ENcI1jqaLUfq/72dRipG3SzWWujSh15AQ8sW4sQm+Evz5Dw7TUFegCkgkiaBDmUTFL0
	 P4KtvG6iCDB+ORy6USh9CQp3YImD1796VuLQgj7/wLCoJjMGzDCgdvyqn0bHDKKr+mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728999;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3n50Oa/uZRLiSwpUYIEqquyC1he9vXx9++bwIHCgyzs=;
	b=Eo7nOpe6wOo+4MHkMPLGLx2eIeB3WqXws1wS3jEwjdnAhGo0bvePqU8IYSWlLMun32Wi
	 iUhBZya6Jg74t6xuJ9dRm9AcJSKLwOnwbzDJXLFJPq9DqCrMmrOPN02rF7oJLHMOAg4Ys
	 BvjNfJY/vlz8BJ243wv8Gk571XTrmaIpZkmmZ31bNZUhu/nxZDH26eWtvv794HDBDxsUP
	 Crrv1D2FSLHiECIlWDAwPWDLId3WdEix21bjcgxaPZ30NKhlGtqaE+T2lxoAutrz3KL+z
	 wyxqi6a7+agWZhJdXvVVYqBzZOv5DJfa/OdAzIKeH4LKtVYljhIRm4c4f/ntsS/g03w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D7AF91F000DA;
	Thu, 31 Dec 2026 14:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728999;
	bh=3n50Oa/uZRLiSwpUYIEqquyC1he9vXx9++bwIHCgyzs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PmUeBW7fW3QvIZbSighk5EG95VO5i57Q4cOQLASqWfrdupUChoiuq8u6UpM9t4TjB
	 VRBwTE74/3S28/UAYwiaEsiZWoL9zlrwdz9oOAKFH0z4M3Zd+cbg8+9frsfPWxShHi
	 7qqLwzwNUDftzUnO13NC21yoIhbl4uxJZ6yNAtiyNKOd/CZj3xh+k7TAh/baeHyt4n
	 dxkkRu7WYQ5ZD+w35lff+BRPrX8OzMLTgE8MWFLchGCvWnVq5t9CILbGafoS3XffY5
	 RYjOn3evxL2TO/UVncECOUZoRM/oDgpWII+CO/ZEryt2ntkB9BEEOk65KfwFHbjVps
	 2UAxpHS02cwAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38C3058EEC;
	Thu, 31 Dec 2026 14:56:38 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 15:56:33 +0100
Subject: [PATCH] pipe: skip preallocation for large nonblocking writes to a
 full pipe
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-perf-pipe-skip-full-prefill-v1-1-ff9e46c5d465@gmail.com>
X-B4-Tracking: v=1; b=H4sIACBtNmsC/yWMywrCMBBFf6XM2sEkxQf+irhI0okdLXHIWBFK/
 92kri7ncDkLKBUmhUu3QKEPK79yBbvrII4+3wl5qAzOuKN1vUWhklBYCPXJgmmeJpRCieseiIx
 xJp7taYBa2Px3q19vf9Y5PCi+W7I9glfCUHyOY1Mtbvt9s7CuP3EmlyudAAAA
X-Change-ID: 20261231-perf-pipe-skip-full-prefill-5ee0020c817d
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728996; l=1874;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=y8za2x7MwYLr4k5wHNgJBWK9iE3rEbRGp279zdoPjQ8=;
 b=4qCUPQk4CRlOo8WILKPRx2iuFUYuY3u7mn38pxPfLpRyD3L01kQAvxug+si0SuSWfmvjK4KYU
 NYjx/L8OykxApjPeXKhlQA+q/Zv4sPj0BBg6B+gNY8ZU1oCHVNeskMn
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

With two pages cached, retrying an eight-page nonblocking write
to a full pipe can allocate and discard six pages.

For nonblocking writes larger than the retained pool, recheck
fullness under the mutex. If the pipe is full, skip preallocation
but allow a merge into the last buffer. If a reader made room,
drop the mutex to refill the pool.

I retried 32 KiB writes to a full 64 KiB pipe with an idle reader.
Median paired time per EAGAIN fell by 75% across 14 pairs of
single-vCPU x86-64 KVM boots with 4 KiB pages. On two vCPUs with
a writer retrying continuously and a reader pausing every eight
reads, median successful read latency rose by 1.7% across 12 pairs.
Transfer time changed by less than 1%.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
OpenAI Codex assisted with coding and testing.
---
 fs/pipe.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 12b1e618169aa1..77e9caa7740a19 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -501,8 +501,17 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	if (unlikely(total_len == 0))
 		return 0;
 
+	/* Skip pages we'd trim on exit. A full ring still allows merging. */
+	if (total_len > PIPE_PREALLOC_KEEP * PAGE_SIZE &&
+	    ((READ_ONCE(filp->f_flags) & O_NONBLOCK) ||
+	     (iocb->ki_flags & IOCB_NOWAIT)) && !pipe_writable(pipe)) {
+		mutex_lock(&pipe->mutex);
+		if (pipe_is_full(pipe))
+			goto locked;
+		mutex_unlock(&pipe->mutex);
+	}
 	anon_pipe_prefill_and_lock(pipe, total_len);
-
+locked:
 	if (!pipe->readers) {
 		if ((iocb->ki_flags & IOCB_NOSIGNAL) == 0)
 			send_sig(SIGPIPE, current, 0);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-perf-pipe-skip-full-prefill-5ee0020c817d

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


