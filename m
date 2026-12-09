Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848990;
	b=EyUN8X4ZzhuLhEiyFqd7xbMYsGxiV2UTh/kBBZdu4zB7qPmtscGJe8tIE4YAOYMy/inZ
	 QtaYf4zEaeIxqBpPtVKlOjdW7eKc1/6ashpaJSaKDAMCxoXHDTgQU6/p81Pf7O+/Cddd3
	 aPJHUP0QtjKhL8yO75uPJFYU0qsbkN619A6x59VZezJO2jxs+w/v2+6FzJeFyJwu1BwTr
	 R3yxIb78LD7iBSBzkxK8kiypgb3DW/5QdbID5r0tlb1dKehM8Fkysrui/FAJimpGLMbqR
	 oQ2Gh1S0SBoTPLop3uK8yZwwCZiUM3MhfsPuPRBO0uMv42l3KtcSshNpx9ZpUZGFUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848990;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OLOH0kPnrREiAOoAM8rspet52NfXhkcgxyYo/TdMRW0=;
	b=nr+Z/ksAYWxHrP1eAEwSEagKlpGrpd+OV7oTg/Xo/UvQcoB9h+kH2rt8UsNeEQ1tRUL2
	 6IEzCvzz3/2rfBInENRdnGE2wlQc3I0vsBOXiC6VZvT+rYDQts9UPbNYIyQpog94spRGo
	 s5flqiMVxn1f6zQZMUQzidX8aR+0877q8vBzTb5Eu+7KHpwDTDrqyW1d+JySGfe9BGZ1F
	 Fad0vEamlxlSCinXTWJj6O9P/hfQx6fTBz0tDV6kNC9OzRKGwg0F/Tsg0WeriGPdGQ+sL
	 pAyZhId5K56iszeipZ0nKbjX8cWvKzjK2bbPe3cpT2lACqSACnlI/Cmaho+INh50hDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqH0mXqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5ED606A32E;
	Wed,  9 Dec 2026 20:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqH0mXqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8466A1F00A06;
	Wed,  9 Dec 2026 20:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848989;
	bh=OLOH0kPnrREiAOoAM8rspet52NfXhkcgxyYo/TdMRW0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NqH0mXqMmAl5Alzw1azPGIdN0h4Gmc7Gba8Ex7RkwSIPfh0pav9I8juYd4yWlDqjg
	 +NqK2MVqeWJgxxOwt20sqQKm+scdB4VT5rcyNqpLd825u+ETxKZ6nH+SkoQBCdSNsh
	 bldDFw2iTG5T6pctUWd40nTGuU1FO4v6ywcEWufwdBKJRsRMPxn+stty5yjBjQgqKj
	 2osUokYXj1Oys2HmxOsh++XSYs5bUqNE5LHZ7Wq8N9OF4cjIws8vGuWDLNzjpfbQRI
	 PZUlXkqobAofqtnSXQZX/QHvDNeiXB1iDx5Gaz473wj0Uxyl08JPX4MZn0KeH1F+JG
	 nf3ctP77q5uEg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 21:42:51 +0100
Subject: [PATCH 1/3] pipe: report a pending loss notification as readable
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
Message-Id: <20261209-work-pipe-watch-poll-v1-1-2055426633e0@kernel.org>
References: <20261209-work-pipe-watch-poll-v1-0-2055426633e0@kernel.org>
In-Reply-To: <20261209-work-pipe-watch-poll-v1-0-2055426633e0@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 David Howells <dhowells@redhat.com>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2700; i=brauner@kernel.org;
 h=from:subject:message-id; bh=jMSXAp+5jjdl+MvaAyOti3817jOKdi6si5DtkWNRLqc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGb1T4I/QseAugDSm1TnT+RlDYH73T7/M3V+AP
 iOovm82tDeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxm9UwAKCRCOsFbVPuyx
 LcCpEAC2dGa0ixvdo3AJfu05hIBC8O8+yULz38VkGEx7TBg+07uMDrBlQFLiCRmCxUiQS/KFL/H
 8aeRbygIfqSgM0XPAAon4vzmBgInbDcjLCaU18bqVV4L8d/kSbQJAQwUdXzQLcW2jMOuzC27gDP
 iQ3CwEI7jXa3eTaP4sY2gcKYaSWVmyk5B9afdeniwWxJTaVKVYx2EL58AZC5FigJZYHnclFadSn
 vwAwJnNi0hoApzGyYAhTbDE2mtzcsxchh0e4raqtdy969WuYS40XHhPIXVYSI8OC0FkUKJK7aJc
 lbXoOwRssz9LX/LJO/MTAhzZUpszUf6pP26vluo4MlWXE55MjVyg+M3XYTjH4ZfApvlrfmCh3+3
 VHQguqR/cPEedbMx3M83VAF3EuyOdWtAH0ykbyHkuT9Pn2ZZcCurincfVC7F7+R0BCbQS6KTd2F
 CNX4W53P/LqTVpna+85TDipdKJS2IjNeK/SgCDXwF0apqIpdsPx7CLizPW4jiDQU/LvG/UCEEHI
 bZli6w5Vp/SjD61V3asU4jxAxzTu+BzRBURMK+rAXU06vQ7wpu/1VE5B+QuqbBpgoY/Nguu+nmv
 4YPo+5sWgok+zNNFq2jUkOM8Ib9MzlNN+nzUIeVke/BLjF3YWm1PSU6NhjGIwWAerKJlZlu+mGe
 UmGsB0Py+ZiKE5g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

When a watch queue overflows the last queued notification is marked and
the read() that consumes it sets pipe->note_loss so that the next read()
returns a loss notification. In between the queue is empty and nobody
who waits for it is told. poll() only looks at the ring and so does the
wait condition of a sleeping reader, and the read() that left the loss
notification behind doesn't wake anyone. So a waiter only learns about
the loss once another notification is posted, which may be never.

Report the queue as readable while a loss notification is pending and
wake up the waiters when a read() leaves one behind in an empty queue.

Fixes: e7d553d69cf6 ("pipe: Add notification lossage handling")
Cc: stable@vger.kernel.org # v5.8+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 4c1122597a3c..5a90b4490391 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -258,13 +258,24 @@ static const struct pipe_buf_operations anon_pipe_buf_ops = {
 	.get		= generic_pipe_buf_get,
 };
 
+/* The next read() reports a loss. Also called without the pipe lock. */
+static inline bool pipe_loss_pending(const struct pipe_inode_info *pipe)
+{
+#ifdef CONFIG_WATCH_QUEUE
+	return READ_ONCE(pipe->note_loss);
+#else
+	return false;
+#endif
+}
+
 /* Done while waiting without holding the pipe lock - thus the READ_ONCE() */
 static inline bool pipe_readable(const struct pipe_inode_info *pipe)
 {
 	union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
 	unsigned int writers = READ_ONCE(pipe->writers);
 
-	return !pipe_empty(idx.head, idx.tail) || !writers;
+	return !pipe_empty(idx.head, idx.tail) || !writers ||
+	       pipe_loss_pending(pipe);
 }
 
 static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
@@ -423,8 +434,9 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		wake_next_reader = true;
 		mutex_lock(&pipe->mutex);
 	}
+	/* Nobody was woken for a pending loss notification. */
 	if (pipe_is_empty(pipe))
-		wake_next_reader = false;
+		wake_next_reader = pipe_loss_pending(pipe);
 	/* Consumed buffers may have refilled the pool; trim it and unlock. */
 	anon_pipe_trim_and_unlock(pipe);
 
@@ -726,7 +738,7 @@ pipe_poll(struct file *filp, poll_table *wait)
 
 	mask = 0;
 	if (filp->f_mode & FMODE_READ) {
-		if (!pipe_empty(idx.head, idx.tail))
+		if (!pipe_empty(idx.head, idx.tail) || pipe_loss_pending(pipe))
 			mask |= EPOLLIN | EPOLLRDNORM;
 		if (!pipe->writers && filp->f_pipe != pipe->w_counter)
 			mask |= EPOLLHUP;

-- 
2.53.0

