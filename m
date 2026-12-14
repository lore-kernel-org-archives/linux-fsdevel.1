Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245705;
	b=j6ioDCtNtKkABcMxUf6IJ03zk3I3/74kdBAvxRZ10sXhZhaMVFX/3RJUg2u6VFmxd73w
	 76XDvn2jXg6aWCoGRFV5u1sVtUYkDvJiNDzsYBlgCvmUOtUqk9pfM5WmKSHNEnG0oXc7P
	 lejYSIe3S4++zEQ5CgDBwkwI4INzUhJ/xBaZOYVUF7FYsSXNyJ8MXKael0oq6vDl339yN
	 j08m62RURWNVrs7vBbpN8EuPkppBY9PIYCexPukVqfDXXmhlM2n+KR+YQnlv2/jwlljbm
	 EhkywZYXMGeygYEM2Wr+6p4UCwvbEGrHNyakgILI+ZTPInlA1c1zb3wFoI8H0b6upjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245705;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=CKDzd3SpOv3T11Q+2FYGFvpR8hqRtI3WFsDF8Oro05M=;
	b=J6Vkza/70cKRIZ1pFIU6vZGhxNLIHx09SCedW1t/dXBsBWmUZ69kHQdMqGoGp7Cw/0HP
	 9Kdlvp0OOg59VNr0BC5RNsuZju9SHRTVCTL1Y8+0Dy5qYrjvZBSqEVBRhzJQR8AqdP8U6
	 NfVpBb18zSUKPg+PqVtmV2PjNeosOz1RK6ThP9D3FGmi8QeYy5E9SBddBSN4HuUuZWMB2
	 qyOncYT6sjIqo7SEc5qxd+BcQflx2IdCimGuQOJ35W218+BBPyMYRaEcJXdVdWjCOXPxV
	 WCoeNI52NhID/PjuA/9DYXHhKrKduSwzq/RFCi4u+4Wjgg+v5ivmlQc2AK7hT7eIJMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=apB2Da1B;
	arc=none smtp.remote-ip=95.215.58.18
Received: from mta1.migadu.com (out-18.mta1.migadu.com [95.215.58.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0610606A329
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0610606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=apB2Da1B
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=C/O1lp26yb6r+nh3CuWv9z6ZAOEdvDsKeMsbf7SbOW0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797245702; v=1; x=1797850502;
 b=apB2Da1BcsnzjphBTc5kpCiRJtEfYiIYEefIz0EUoLYvZoUVURy/lUQ/PHamCbWDCwr682Oh
 ONuFzkWLAHCRzeMKZSib7RCW7AioCfzwkAhGCu+L/9yhgcnhmPQ6zXw5b7NGxtBVEEy/+lQZTSR
 Be6oo/Ta65GWbSvCTN/8FQUQ=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 472748cb5a39c839;
	Mon, 14 Dec 2026 10:55:02 +0000
X-Mizu-Trace-ID: 472748cb5a39c839
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 05:54:54 -0500
Subject: [PATCH] aio: overlap the grace periods of the kioctx refcounts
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-feat-aio-kill-reqs-early-v1-1-927b7ae7d7d5@linux.dev>
X-B4-Tracking: v=1; b=H4sIAP3KH2sC/x3MywqDMBBG4VeRWXfABG/0VUoXE/unHQzaTqRYx
 HdvcPktztkpwxSZrtVOhq9mXeYCd6lofMn8BOujmHztO+ddwxGysujCk6bEhk9miKUfIwzB962
 MoY1U8rch6naub/fj+APzjAKLagAAAA==
To: Benjamin LaHaise <bcrl@kvack.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-aio@kvack.org, linux-fsdevel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

io_destroy() and exit_aio() tear a kioctx down through two percpu
refcounts. kill_ioctx() kills ctx->users; once that drops to zero,
free_ioctx_users() cancels the remaining requests and kills ctx->reqs,
whose release wakes the waiter. LVM tools set up and destroy a libaio
context in every command.

Killing a percpu_ref waits for an RCU grace period before the release
callback can run, and ctx->reqs is only killed from the release of
ctx->users. io_destroy() and the exit of a process with a live context
thus wait for two grace periods back to back.

Kill ctx->reqs in kill_ioctx() right before ctx->users so that both
switches to atomic mode share one grace period. ctx->reqs is only
taken with percpu_ref_get(), which works on a killed ref, and
free_ioctx_users() still drops its initial reference, so ctx->reqs
cannot be released before ctx->users drops to zero and the remaining
requests are cancelled.

On a 32-vCPU VM, booting each kernel three times alternately, median
of the per-boot medians (30 calls per boot, 21 for the LVM commands),
range of the per-boot medians in parentheses:

  operation             before (ms)          after (ms)           change
  io_destroy()          11.58 (11.43-11.67)  5.78 (5.77-5.82)     -50%
  fork() + exit_aio()   12.60 (12.38-12.79)  6.90 (6.82-9.78)     -45%
  lvcreate              77.95 (74.58-78.23)  65.98 (63.83-68.85)  -15%
  lvremove              55.59 (55.56-57.18)  47.42 (44.34-48.62)  -15%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 fs/aio.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/aio.c b/fs/aio.c
index 8cf02878a3cce..90de03393c0d9 100644
--- a/fs/aio.c
+++ b/fs/aio.c
@@ -724,7 +724,6 @@ static void free_ioctx_users(struct percpu_ref *ref)
 
 	spin_unlock_irq(&ctx->ctx_lock);
 
-	percpu_ref_kill(&ctx->reqs);
 	percpu_ref_put(&ctx->reqs);
 }
 
@@ -940,6 +939,12 @@ static int kill_ioctx(struct mm_struct *mm, struct kioctx *ctx,
 		vm_munmap(ctx->mmap_base, ctx->mmap_size);
 
 	ctx->rq_wait = wait;
+	/*
+	 * Kill both refs now so that their grace periods overlap.
+	 * free_ioctx_users() drops the initial ctx->reqs reference, so
+	 * ctx->reqs cannot be released before ctx->users.
+	 */
+	percpu_ref_kill(&ctx->reqs);
 	percpu_ref_kill(&ctx->users);
 	return 0;
 }

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-aio-kill-reqs-early-eb8b275acb5f

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

