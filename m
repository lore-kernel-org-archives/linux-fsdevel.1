Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241431;
	b=Pg308jFFitTUU6XyjgR1X1m6G08TAJU2UGjz+XE6O6PU0ZmWxiGZfRRTvk9ODrXX5cYu
	 7XHz+4ALYSNOdeUON57JoDC0VTtzAzIE/GRwI1U2jvQ9ESkskdz9ASXwYHQMRMgMbNvgg
	 +c3VndD8LX8MmCFFpX1pdxHufxVrpoJ2vg0kUNJsEYLXOrRVq8iuo9CfhKs+TX1eIu23W
	 qCn6ryJXfJKewhJDJjpIeDkurqWElXTL2hE5Z7Cn4xxevwHVZlLZNmUD6a52Z+s8G6ahl
	 qDL+/uw1ojGglEbiawcg9FtqOTk4If/4QROGJ1TdHUD8lSjqSCtyPIw8Fqpg0T6kg1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241431;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qeaA/uuGWPj5xD45LUkkOzlq2oKFCNEUAnbO6oPmw4I=;
	b=dNWHv1+An+hWJN5ASmled5Cd79d7hjS5FaOEGmwbYWvr9BzE3imHywOZ3ujwX3TV6Kbj
	 fVYQ4/gxfZdDdtOweIZZ7fP06MX1Ox3rf6lZnuplP5zWh3mw60prBwsebJuJp33jewkVs
	 7QU+NrVpoCrQpHCVrXc2Q+i4TZv9+N1BFO8cvens6Mo8XkTBzoTmYlMAvqQO8Xqp4ZtYE
	 vhWubSvFNsjyD4RlBQ4dQ9sI7Dt+BJX2KnNJiRNccoPcPWaP3ry45PqDu6nGcdH09fkLJ
	 lTB4Q1giSF/3s0znGBXTRHUKB3Np99YZ8gArKPcqpckiMgRKf5NyGj7Ggzx0zHuOLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl6qrLf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B641606A31D;
	Mon, 14 Dec 2026 09:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl6qrLf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643991F01564;
	Mon, 14 Dec 2026 09:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241431;
	bh=qeaA/uuGWPj5xD45LUkkOzlq2oKFCNEUAnbO6oPmw4I=;
	h=From:Date:Subject:To:Cc;
	b=kl6qrLf7kDOa6G/JLCoM3plhnN4bG6/+neHCXU86Nk8yG8wVMRHEwc9RbaUBBz9Sw
	 3ssCdMwxpbPTB8Wg/6MUgZYfOnTJvbKsIQOtng4PUrR9g07nShRLQzJtsReHt7n6we
	 Y4wuu9x7i8lb+87Nha7DCHMgWSz66nA/G/D9aggStzUielXlcZg5l1nRWVVBOPtD6V
	 NvjxtZa1gdLk/lKhTBjc3cwgAnp8mmH2xXPvn+Yh84Z40JyfxBECbmEvDgY20jsyum
	 iiiOoi/e3VC4TdrvcRSJj7Oqqe6LkMmcCbSEtc8K4RWalABpTZYKbaK036J0S56HyP
	 MNbnSVhdrSo4g==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 10:43:32 +0100
Subject: [PATCH] watch_queue: claim the note before publishing the buffer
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
Message-Id: <20261214-work-watch_queue-note_leak-v1-1-d8102fac90d7@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/03MWwrCMBCF4a2UeTbBxFKqWxEpyTg1sZJoLlYo3
 buJgvj4Hw7fApGCpQiHZoFATxutdyXEpgE0yl2I2XNpkFvZCSlaNvswsVklNMMjUybmfKLhRmp
 i+1Zjt8O+1yNCAe6BRvv64MfTt2PWV8JUxfrQKhLTQTk0dao2/7P5z+b1Cev6Bj0bpqGwAAAA
X-Change-ID: 20261214-work-watch_queue-note_leak-94bc63c88bfc
To: David Howells <dhowells@redhat.com>, linux-fsdevel@vger.kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4097; i=brauner@kernel.org;
 h=from:subject:message-id; bh=MurtAnNT07OT5E/DoWvzUgCZORfBkONEb22pxRrRy7g=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrH7pR5p0edS+dDFMtNYf2MkZTGh3qeS9KcSYY5
 oKIcFU6onyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCax+6UQAKCRCOsFbVPuyx
 LS5VD/9CtMi7kryZGB7675jf1pMV/dT89UeCRPjAClVrGHuNyvgbJARq96PZLcRaH3IZr7lzmCs
 Yhjt48Lz5E8vQfRMGHLHtJoPbpfImDJTr9PIoo1Nkw1uWfGnurmyeZK7xEwFFiJKGMaVZuecA/k
 6p6WtoRn0lOf0i8oc6ooKwmzhcv4tnTsP+niYXYvtnrt35Wi2aEcNS8N4+Mm4qfuTdCltEW+3QX
 i0WYLSHU03pwb5qi229V92eEZaT4wpIb1JMl/+VsoOeN7iB9BQdadTvDrMg+t648lsIsLjPyYch
 3k36KXEmel9Hx3+GQkjqnZ8KFzKbghx43J4b6zNujIGj9nJgVHShNBlqkoL/FYBEeHxubJzTPiy
 c0PM/1qkTpcJ3bAGptlUh1HaRrcrp3myWJj5pSgEWlSb7DwHZzwIpdvIwj/qU63MQcYWbnZogsF
 WHxUhNABAbrJVrYpsYbSOyEgswr4VU4YpkKx1EpuTv1Idrf3eMuXKLsidJYhmJQZFie4eBRLSVN
 SCmb/nhhA4hKJi3kciiVqR4NB1BljjnaJ88lUWInRnebMnrUlgp7mZ+6HWiyPXu8Zyqq/t+Z3ox
 RC9tl0DQbW+Q26jhSJgf8yYBYQhWMTRUihbeMqyoLTr/EwLQKRURzn826MIp63MWASj8/DTIFEO
 pZWBOVBqWW3J8eQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

post_one_notification() finds a free note in the notes bitmap, copies
the notification into it and publishes the buffer by bumping pipe->head
with smp_store_release(). Afterwards it clears the note's bit in the
bitmap to mark it as in use.

But the reader doesn't take pipe->rd_wait.lock to consume a buffer.
anon_pipe_read() reads pipe->head with smp_load_acquire() under
pipe->mutex, copies the notification to userspace and calls
pipe_update_tail(). That releases the buffer before it takes
pipe->rd_wait.lock to move the tail and watch_queue_pipe_buf_release()
gives the note back by setting its bit again.

So a reader on another CPU can consume the notification and give the
note back before post_one_notification() has marked it as in use:

    CPU0                                CPU1
    post_one_notification()
      spin_lock_irq(&pipe->rd_wait.lock)
      find_first_bit()
      smp_store_release(&pipe->head)
                                        anon_pipe_read()
                                          smp_load_acquire(&pipe->head)
                                          copy_page_to_iter()
                                          pipe_update_tail()
                                            pipe_buf_release()
                                              set_bit(note)
      test_and_clear_bit(note)

The bit is still set when the reader sets it so that doesn't change
anything. Then test_and_clear_bit() clears it and the note is marked as
in use even though no buffer refers to it anymore. Nothing gives it
back until the pipe is closed.

So each time this happens the queue loses a note and once they're all
gone every notification is dropped. And the loss isn't reported either
because the pipe is empty. Key change notifications are the only user
so a key watcher can silently stop getting notified.

Note that this can't trigger the BUG(). Bits are only cleared by
post_one_notification() under the watch queue lock and
pipe->rd_wait.lock and the bit was found set under both of them.

Fix this by clearing the bit before the buffer is published. A reader
that sees the new head then also sees the cleared bit and only ever
gives back a note that has been marked as in use.

This has been there since notification pipes were added. The head
update became a release in commit 2ed147f015af ("watch_queue: Fix lack
of barrier/sync/lock between post and read") but the ordering didn't
change.

Fixes: c73be61cede5 ("pipe: Add general notification queue support")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261124033740.833270-1-nilayvaish%40google.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
This is easy to hit in a 4 vCPU VM with one thread posting key
notifications and another one reading them with RWF_NOWAIT in a loop.
With this patch that doesn't happen anymore, not even with a 200us delay
right after the head update.
---
 kernel/watch_queue.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
index e2bdd5fb0db1..dd5ca61f5f27 100644
--- a/kernel/watch_queue.c
+++ b/kernel/watch_queue.c
@@ -128,12 +128,18 @@ static bool post_one_notification(struct watch_queue *wqueue,
 	buf->offset = offset;
 	buf->len = len;
 	buf->flags = PIPE_BUF_FLAG_WHOLE;
-	smp_store_release(&pipe->head, head + 1); /* vs pipe_read() */
 
 	if (!test_and_clear_bit(note, wqueue->notes_bitmap)) {
 		spin_unlock_irq(&pipe->rd_wait.lock);
 		BUG();
 	}
+
+	/*
+	 * Claim the note before publishing the buffer. A reader that sees the
+	 * new head can consume the buffer and give the note back without ever
+	 * taking ->rd_wait.lock.
+	 */
+	smp_store_release(&pipe->head, head + 1); /* vs pipe_read() */
 	wake_up_interruptible_sync_poll_locked(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 	done = true;
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261214-work-watch_queue-note_leak-94bc63c88bfc

