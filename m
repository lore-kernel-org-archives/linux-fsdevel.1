Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234321;
	b=DKSVlmum5ND82xIxSbzHUM5seVN/zDvlQKw2yKXz/VR0DKpf3o3gS9RgZpDZOYjF8BXM
	 5aWdWoxBDS4oiqC3nv+fj9R1m4/U6m96ou4UACIAwzuBZPrDuKynQ3PFggBjNdPbrhpOr
	 Yugu9TTnnugAt/o1IrMyNQp9gxTwvUmjpSSvJ/9tYknsCPaQHbLCtsipOKfwBtBl8qnrp
	 2fSxsq8kgK/MUbqTr/3p0cHmR8/QY3AnrOuyhFSkhGcf2R25dXyfhkUFjiMsajVmDseli
	 N5RiEckE4A+eDjv9wZJpUz4poUAuioFd+Rx19H0sdmRFBbpqmcx/TBG2WWstW25thdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+wLjR62LLNHqpGAbed+Cv6yBIvqW66IDWscFj/SKqp8=;
	b=E9Ii3Hlsd/elrUcdconJUuO069mYcRQ9CxsgGRdLUKhP6wRw9klssCmqS810p+Bqnk3J
	 a+gAadJOMroVAIzSZyEygSy9d9Hk5azO2+JJ/1q0XUMLUmfZ39jVQtkwWZlENLEKEA13H
	 SW+T32CH1i38F1VmI1rTjk8kqiz/f2K+0Ij3QTGK/yip3mKeEtj+dYO9yXLwaSGmqu7eu
	 dOCXTZ5GMmPghpGmaH0iJse8ol0Hb76LKKJddizg2hyDK/FiwCC9TCL+8XZMahxqBjNnT
	 pcK23fmNt7YQx8+inmBcaxYXU0TLObXIgoqU3kpO21tmbNiJPyG0I8bEE9STkJ6Ypig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VAnuJrCm;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92063606A33A
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 17:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92063606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VAnuJrCm
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-377157fde7bso4031643eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 09:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234320; x=1796839120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+wLjR62LLNHqpGAbed+Cv6yBIvqW66IDWscFj/SKqp8=;
        b=VAnuJrCmz/Tx6IGz2MDkejEKJA4iR/yCL++qSZ6DoVwKljXkJ1foFfm2yEC3MIbgx/
         YWz850FmIFOyrXCk4IeBsRmjvKZTuzx0W9WrSNhigiUiOvt/8XYIy5Dhb68etVFuSAhB
         j7bxUKGC1r6bNPCDdFIBcXDsb85Aw87Ghc7BkJbhX60vhgWHhVZWsAo2SL5ZjJSvo2ko
         gF6LtedDKjMFhjrSbmX2HDMbhf7KEYQL5yawu1B7+kQLmnL008pcKEuLhCggVv+JH34W
         Ul+8q4Q+EdhOYzqoC1x7BWAm6viMQwHbW5WfbF5EDxZxNXGoHgiG7fG69tsJmBnInIfx
         HCDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234320; x=1796839120;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wLjR62LLNHqpGAbed+Cv6yBIvqW66IDWscFj/SKqp8=;
        b=vJRkGC3Xr8frPg7hCGogQ+y+66WSzLL3VGuTo0Dz9pc5DVLf1si6yXVj23lAREbtvY
         804EBmMCZkURtziv7kcbZKdZA0vvPsv5nizuWBZMgWn5xlzvHTS5DSIJfQvLjXiCDMIK
         Y7u+2hP3nTIlk/b9r3V1Tm8oFnEx7yUmiCfKeeBAcnCGw4atDwZG8jzfffqgW7b07n2y
         WkgqZZGnNsQqeaJn1oSDNiAqyVntBYu4Du09hNiAAWiLNuWLUdm3QKeSUZjAyZmt43mS
         xzIkU4FjB3Pc2C45aktoPPr6/qMTdNQODYNxaDX2cXSoM54Hrm87vqHARJJy3FLWUanV
         IdHA==
X-Gm-Message-State: APuU4Z/yRoJ92ijvHFE66sU1GnJdDlRnzn1ap+2swbGDu2XbYZOqD/oP
	EOC+hVhBa0HPE00BE7v+i5IsQJTHX2M7ohUbvm67kssXPmtaGv5xKXzn
X-Gm-Gg: AZFdTZcBz3rncycLSGqjVUE+2zE1sm35pUwbwTI8TJf7WUrgHhzja5ypIdSGtbtgo/r
	ogxq8Zt4FrJfo+Ajp2sZxGE8YI+OiQC3hBepVTMdTSQL17HNiGCNTuJU8ptUR9ge+CcoiXweFtX
	wkxfYKylrONbTwSWHpTVKm8Q7zjOKy13sU8sgOWoXRwavqW3j0a+ZVebmcD7qaKGkS2LujsuGQQ
	Gq9gXXxnrUnBc9afYLvi9LhgClOZ4mact53flFOb+SyZzEp5xNJAZsHqJTMz5XnxqftNj6kstTt
	tI7i4XVZ3pZrDKTgZWR9XOJ2gyMsNr4qME0aNLwzeinaGxoophHZ+fB2yxxkFE6nzEy7r82T3Gf
	c7E865DNDDhGP3gmexXMcGCTEFfarjqJLnpT+MI6+BjecwkGjhEBm4ow7frz6hCcKFkvrsrOOz+
	9jLTyhsPqR1sNySSzm6N+GIVQTDQbxQ91xJ17B6kigzlBrBviCOFZHpKioLSWRtPetSvSsfaT13
	CaZCJLAe1GtunxL/9ZXeo3JPqm4b25MEnvZuN+nOOnBOKSF5Wwu4KUaqUEiGSxXEaEByb7ndojS
	s8lWZKFVLSNRWjJf3a1oPekL66SybTeMYf0vB/FKY9FGAmcaAClekzZ2CA==
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr36998388eec.32.1796234319300;
        Wed, 02 Dec 2026 09:58:39 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm112364420eec.7.2026.12.02.09.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:58:39 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+76819c64ceed92d01ea7@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] pipe: annotate lockless accesses to pipe->readers and pipe->writers
Date: Wed,  2 Dec 2026 17:58:30 +0000
Message-ID: <20261202175830.4135657-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

pipe_readable() and pipe_writable() read pipe->writers and
pipe->readers with READ_ONCE() while they wait without pipe->mutex,
and pipe_poll() and the wait in wait_for_dump_helpers() read them
without the mutex too. The counters are changed under the mutex with
plain stores, so KCSAN reports a race when the last writer closes the
pipe while a reader waits:

  BUG: KCSAN: data-race in anon_pipe_read / pipe_release

  read (marked) to 0xffff888101d06560 of 4 bytes by task 14831 on cpu 1:
   pipe_readable fs/pipe.c:265 [inline]
   anon_pipe_read+0x54f/0x9b0 fs/pipe.c:420
   new_sync_read fs/read_write.c:473 [inline]
   vfs_read+0x6ac/0x7d0 fs/read_write.c:554
   ksys_read+0xdc/0x1a0 fs/read_write.c:696

  write to 0xffff888101d06560 of 4 bytes by task 14845 on cpu 0:
   pipe_release+0xb6/0x1d0 fs/pipe.c:773
   __fput+0x292/0x660 fs/file_table.c:512
   fput_close_sync+0xd5/0x1d0 fs/file_table.c:618

The race has no functional effect: all changes are made under
pipe->mutex, pipe_release() wakes the waiters afterwards, and the wait
re-tests the condition. KCSAN reports the plain store only with
CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC=n, as on syzbot.

Change the counters with WRITE_ONCE() in pipe_release(), fifo_open()
and wait_for_dump_helpers(), and read them with READ_ONCE() where they
are read without the mutex: in pipe_poll() and in the wait condition
of wait_for_dump_helpers().

Fixes: 85190d15f4ea ("pipe: don't use 'pipe_wait() for basic pipe IO")
Reported-by: syzbot+76819c64ceed92d01ea7@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=76819c64ceed92d01ea7
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report is in syzbot's moderation queue and was not sent to
the lists; the Closes: link shows it.

Tested in QEMU with a test program in which, on one pipe, two threads
read one byte at a time, one thread writes one byte at a time, and the
main thread opens a further write end through /proc/self/fd and closes
it again in a loop (KCSAN report filter set to anon_pipe_read,
pipe_readable and pipe_release). Without the patch all 5 instances
reported this race within 6 minutes. With the patch none of the 5
instances reported it; each of them ran 1.5 to 11 minutes until KCSAN
reported a different race between the two readers: pipe_update_tail()
stores pipe->tail under the mutex with a plain store while
pipe_readable() in the other reader reads pipe->head_tail with
READ_ONCE().

pipe->head and pipe->tail follow the same pattern: more than 15 plain
stores in fs/pipe.c, fs/splice.c and fs/fuse/dev.c against
READ_ONCE(pipe->head_tail). This patch does not change them; I can
annotate them in a separate patch if that is wanted. pipe->w_counter,
read in the same pipe_poll() condition, is also left as it is.

AI tools assisted with the analysis, the code and the changelog.

 fs/coredump.c |   10 +++++-----
 fs/pipe.c     |   24 ++++++++++++++----------
 2 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/fs/coredump.c b/fs/coredump.c
index 82ef9d1..e052d17 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -597,8 +597,8 @@ static void wait_for_dump_helpers(struct file *file)
 	struct pipe_inode_info *pipe = file->private_data;
 
 	pipe_lock(pipe);
-	pipe->readers++;
-	pipe->writers--;
+	WRITE_ONCE(pipe->readers, pipe->readers + 1);
+	WRITE_ONCE(pipe->writers, pipe->writers - 1);
 	wake_up_interruptible_sync(&pipe->rd_wait);
 	kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 	pipe_unlock(pipe);
@@ -607,11 +607,11 @@ static void wait_for_dump_helpers(struct file *file)
 	 * We actually want wait_event_freezable() but then we need
 	 * to clear TIF_SIGPENDING and improve dump_interrupted().
 	 */
-	wait_event_interruptible(pipe->rd_wait, pipe->readers == 1);
+	wait_event_interruptible(pipe->rd_wait, READ_ONCE(pipe->readers) == 1);
 
 	pipe_lock(pipe);
-	pipe->readers--;
-	pipe->writers++;
+	WRITE_ONCE(pipe->readers, pipe->readers - 1);
+	WRITE_ONCE(pipe->writers, pipe->writers + 1);
 	pipe_unlock(pipe);
 }
 
diff --git a/fs/pipe.c b/fs/pipe.c
index 4c11225..324ea39 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -728,7 +728,7 @@ pipe_poll(struct file *filp, poll_table *wait)
 	if (filp->f_mode & FMODE_READ) {
 		if (!pipe_empty(idx.head, idx.tail))
 			mask |= EPOLLIN | EPOLLRDNORM;
-		if (!pipe->writers && filp->f_pipe != pipe->w_counter)
+		if (!READ_ONCE(pipe->writers) && filp->f_pipe != pipe->w_counter)
 			mask |= EPOLLHUP;
 	}
 
@@ -739,7 +739,7 @@ pipe_poll(struct file *filp, poll_table *wait)
 		 * Most Unices do not set EPOLLERR for FIFOs but on Linux they
 		 * behave exactly like pipes for poll().
 		 */
-		if (!pipe->readers)
+		if (!READ_ONCE(pipe->readers))
 			mask |= EPOLLERR;
 	}
 
@@ -768,9 +768,9 @@ pipe_release(struct inode *inode, struct file *file)
 
 	mutex_lock(&pipe->mutex);
 	if (file->f_mode & FMODE_READ)
-		pipe->readers--;
+		WRITE_ONCE(pipe->readers, pipe->readers - 1);
 	if (file->f_mode & FMODE_WRITE)
-		pipe->writers--;
+		WRITE_ONCE(pipe->writers, pipe->writers - 1);
 
 	/* Was that the last reader or writer, but not the other side? */
 	if (!pipe->readers != !pipe->writers) {
@@ -1204,7 +1204,8 @@ static int fifo_open(struct inode *inode, struct file *filp)
 	 *  opened, even when there is no process writing the FIFO.
 	 */
 		pipe->r_counter++;
-		if (pipe->readers++ == 0)
+		WRITE_ONCE(pipe->readers, pipe->readers + 1);
+		if (pipe->readers == 1)
 			wake_up_partner(pipe);
 
 		if (!is_pipe && !pipe->writers) {
@@ -1230,7 +1231,8 @@ static int fifo_open(struct inode *inode, struct file *filp)
 			goto err;
 
 		pipe->w_counter++;
-		if (!pipe->writers++)
+		WRITE_ONCE(pipe->writers, pipe->writers + 1);
+		if (pipe->writers == 1)
 			wake_up_partner(pipe);
 
 		if (!is_pipe && !pipe->readers) {
@@ -1247,8 +1249,8 @@ static int fifo_open(struct inode *inode, struct file *filp)
 	 *  the process can at least talk to itself.
 	 */
 
-		pipe->readers++;
-		pipe->writers++;
+		WRITE_ONCE(pipe->readers, pipe->readers + 1);
+		WRITE_ONCE(pipe->writers, pipe->writers + 1);
 		pipe->r_counter++;
 		pipe->w_counter++;
 		if (pipe->readers == 1 || pipe->writers == 1)
@@ -1265,13 +1267,15 @@ static int fifo_open(struct inode *inode, struct file *filp)
 	return 0;
 
 err_rd:
-	if (!--pipe->readers)
+	WRITE_ONCE(pipe->readers, pipe->readers - 1);
+	if (!pipe->readers)
 		wake_up_interruptible(&pipe->wr_wait);
 	ret = -ERESTARTSYS;
 	goto err;
 
 err_wr:
-	if (!--pipe->writers)
+	WRITE_ONCE(pipe->writers, pipe->writers - 1);
+	if (!pipe->writers)
 		wake_up_interruptible_all(&pipe->rd_wait);
 	ret = -ERESTARTSYS;
 	goto err;
-- 
2.53.0

