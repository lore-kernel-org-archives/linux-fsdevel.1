Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848991;
	b=A6KLLR/rwnMKDPd87DKldmfaaCyal2LWk3tb28/W8esdFij3CG16uiKooaPLJry7j7Ob
	 K7xcLUA2yN7hunHy6XQktTqUbeB+fhkkaLVu2RYLyaldYAoQ9oBQXmvOEnqXppdSpuWXB
	 rWgHB+xtpOJdQsk7Lo5QVKziyaiIjRzRnbFSuz3NRp0zIUtR/YjUjCBqm7DjCtMIrOgkR
	 1mpI6jqPLltxzLeD6fGMfEytpbn570luL69OuFSExqDTW3kTvkVExTnZiQ70evmgPB1hb
	 5zdWwYe+N1nDNJ4xEXLsSq5AiK0rs06FJJNOSmmK5KntqHc8QfZPoXvl5oCt2AAzWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848991;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yr8NpPF3maUMjDCG3rMHwqn40xRgWfznwhDFNC9Gq1Q=;
	b=gFfcGZCHOIzvqjjpx12FmWNXTArOKqi921vN8RISyuwTL0VWa7tXCeq11IkOGMBr37Lh
	 5NDy1k/7OA2upQXUEA8NGsWjcaYyOXwk1MjDqtRaoCdHPzcTaUBnD+R2++5T+skMeEcEN
	 upJDC2VTCtkoAZ+NOkQg4sOlRs+KxoakxkgKfroIMsXcop5w0RX8+oiVOb8JXEjtMa0mI
	 DzP2EgWxx3t/fYNDdO9eBblRxs2hpsMFYxOWndNf79ylbde9XgEWbDawxMwmsziCk+AFc
	 Y8AN6WFcUP5Sq+L9biXGerOonYNl1rbsBy7iXJCSNhY/SA39Yj6XJWk7wz7tZS8M2nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQACnLEV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDA6606A323;
	Wed,  9 Dec 2026 20:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQACnLEV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521611F00A13;
	Wed,  9 Dec 2026 20:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848991;
	bh=yr8NpPF3maUMjDCG3rMHwqn40xRgWfznwhDFNC9Gq1Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jQACnLEVerdGutl0bsRtvvAIqkj0F5pK+ugYHfO4N20QIrXH9oMEKbgTTR6VYNwbR
	 ECqUtL/HE3m4aGzwglUudnSfCyNxfGUIHre+v44e7WH3Cg4WOhBzXpTrz1cFeVmDbb
	 WPnFSfPMtFtyObyUc6RbKMq86SsUBdNswVc63bYkKAjTq2fF+raMnv2p++BpoBjgNh
	 Ux2Ioa3RMfOrw5Xu9OuJ/zBPthB0x/T4hAGRZ8rY5/2q8wHPt80rTOqFO4VDumg1kW
	 ZwkYlZdDfJmafL6Qyc7hB2IbwugGBTEss52MtK1q6PwMhUpWdb3z1d33PmZPXHCUa/
	 elA92ZEUFS3aA==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 21:42:52 +0100
Subject: [PATCH 2/3] pipe: handle the watch queue ioctls for compat tasks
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
Message-Id: <20261209-work-pipe-watch-poll-v1-2-2055426633e0@kernel.org>
References: <20261209-work-pipe-watch-poll-v1-0-2055426633e0@kernel.org>
In-Reply-To: <20261209-work-pipe-watch-poll-v1-0-2055426633e0@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 David Howells <dhowells@redhat.com>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2318; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rqcPrV1gzS9BXhOTxWazpR7fVTcUm1azN9HMsd6BZJc=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGsZvVWj1W6oJTXxOWXDOcebAE1UW5YU/q5668kgxpb0odAX5
 4kCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrGb1VAAoJEI6wVtU+7LEt6YwP/0m2
 hMcNE/GW+hIgRFl65SnKOgz3KlWaYhRGna1ioLI5XBgxGleNPW11r/YiwrUNsG0BYRytBctAb87
 wXfVJ/Q1P7ur0kr/A/1mjilO5/DWVIKy93RufPBF+E6fOZCT1Of2tkez4ONgvnhwJB80Bit0LpH
 7kU74sA4cuOMqd7Np7tZ6yNjaWqz1GzTaoblv5eZR9kUpHtjMtKW6tt5qFJi35wWfY+cVtKHBEL
 lzANdrW55JsVh0wsWx5K6iXZnaTejFz7/2p7NIrb7o7tw/3s2s/216zBhZzqHRCBw2Y28C2lYkR
 fD9eNVEQi0H4DvjlfbDCsIJh994A8rTYH1UthA34VSTOjqQT8X7BzzGNoGXnOWf1Rt7f1pwveRM
 4CZL4PpSXNDtAB6l+ePuX23gzEzQcsqp/wgorHE1gVtQRp2Rx2uypqiLYKfJLZ9B/rH1Np/F3sf
 kGO2rUrUmFlZOFNBEdzyCVh0rmaxnlJxyJ/ci558SXcvx2RGC++LKbczQhkY5THBh6kyN2Fv4of
 txJeNyjUZuWelAIkmHFTNPkx3e8yVfbUrO6xJtf8Xo5t7KfWwIqe7hIIDYLArZA+GncPv/Bj79p
 BFWUTWkqG5YSCTK04dHWabzrKPtCNeBozFhN36b618t/K4llc1VZnYGEsmhvLxo+feu9NU1y8SO
 bHsw9
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The pipe file operations have no ->compat_ioctl() method. So a 32-bit
task on a 64-bit kernel gets ENOTTY for IOC_WATCH_QUEUE_SET_SIZE and
IOC_WATCH_QUEUE_SET_FILTER. As a watch queue doesn't queue anything
before its size has been set such a task can't use one at all.

Add a compat handler. IOC_WATCH_QUEUE_SET_SIZE takes a number and not
a pointer so it is passed on as is. The filter that
IOC_WATCH_QUEUE_SET_FILTER points to only has __u32 members and looks
the same to 32-bit and 64-bit userspace. With this the watch queue
selftest passes as a 32-bit binary on a 64-bit kernel.

Fixes: c73be61cede5 ("pipe: Add general notification queue support")
Cc: stable@vger.kernel.org # v5.8+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/pipe.c b/fs/pipe.c
index 5a90b4490391..d6dbb7769430 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -27,6 +27,7 @@
 #include <linux/watch_queue.h>
 #include <linux/sysctl.h>
 #include <linux/sort.h>
+#include <linux/compat.h>
 
 #include <linux/uaccess.h>
 #include <asm/ioctls.h>
@@ -699,6 +700,20 @@ static long pipe_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 	}
 }
 
+#ifdef CONFIG_COMPAT
+static long pipe_compat_ioctl(struct file *filp, unsigned int cmd,
+			      unsigned long arg)
+{
+	/* IOC_WATCH_QUEUE_SET_SIZE takes a number, not a pointer. */
+	if (cmd != IOC_WATCH_QUEUE_SET_SIZE)
+		arg = (unsigned long)compat_ptr(arg);
+
+	return pipe_ioctl(filp, cmd, arg);
+}
+#else
+#define pipe_compat_ioctl NULL
+#endif
+
 static __poll_t
 pipe_poll(struct file *filp, poll_table *wait)
 {
@@ -1301,6 +1316,7 @@ const struct file_operations pipefifo_fops = {
 	.write_iter	= fifo_pipe_write,
 	.poll		= pipe_poll,
 	.unlocked_ioctl	= pipe_ioctl,
+	.compat_ioctl	= pipe_compat_ioctl,
 	.release	= pipe_release,
 	.fasync		= pipe_fasync,
 	.splice_write	= iter_file_splice_write,
@@ -1312,6 +1328,7 @@ static const struct file_operations pipeanon_fops = {
 	.write_iter	= anon_pipe_write,
 	.poll		= pipe_poll,
 	.unlocked_ioctl	= pipe_ioctl,
+	.compat_ioctl	= pipe_compat_ioctl,
 	.release	= pipe_release,
 	.fasync		= pipe_fasync,
 	.splice_write	= iter_file_splice_write,

-- 
2.53.0

