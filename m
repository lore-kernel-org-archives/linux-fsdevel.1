Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359317;
	b=HougOxLZ5X2epUOm9+AWL1xNrp2yhCFpT0MZ2qX+eAgsEjNJ8KG0mKkNOkMzchxWH+kU
	 BGuutpH6JHYQ6eZP3vWcCgToDBRsUKTGQHVg0tYOQtudS5StvvwBQp7yPx5QFGx1HK/WM
	 7g4NUAI0AIdg7kn35y4vhSBmGq9vVhZVX/dNF2hT61wO23CV96QdHL58t6yoIZ+wd78k9
	 3fYk4sE0kdEat2JoSuWvNzdYb6AqEjD20WofzPLMQd1T6ONGWNhd0uFNS8DHOAXIfyjDM
	 b+xpkd8o2IiFn7X1epzpcvqXSIRylukF6jXGIVie15eNMJNW4s369YcozTc7reije/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359317;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Mblz501Q0HXm/WHoyC5jcXzutZ21FA5//mxXloqgHYw=;
	b=K3izi0cyv+3YhOcEJKvMPNlMiNXEGIzj/gRMVYZY5jGP0dvavM3XbLywkusACBD9dHSm
	 mHdK19AbDyxO+E7qyykFEI9HwNpwIdWz8bZ0XYh87PtEpFF+2eBLJfMT30NjAUhVUOb21
	 SvHvR6bdfSeGnQN3X6l+w1UHTjPsXlDQfUJ+iA+ZMAHLlELfuTfhK+hiNfbB+zRI7e9v1
	 0fJQBLoyWMVolFisGUnUBTUqYP+VQ95r+9qImLD8+p/YlLuSSrT2VIwcM740SWjbjzABm
	 hezZ3R9wPnf3vhkq1So/oYxhyQJZSLnino7D/QywfORhSUV3zsec/l1vIBt+7c3hzhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DbqR2KC0;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF53606A327;
	Sun, 27 Dec 2026 08:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF53606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DbqR2KC0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Mb
	lz501Q0HXm/WHoyC5jcXzutZ21FA5//mxXloqgHYw=; b=DbqR2KC0jTq0Wc+0ki
	C/nX0irMNYa39Eh2Ff8FgxB9YP745SoWS9T2KOrb6esL6WDM8YyNxwMFeLlgqmg8
	0StIN/iJwlpnYQxBvCuFnOnObKFwZLN7DlDRtp1bYXn0ZauiyjHKDZVmY9D2RTsp
	MzQvWgQV8G6dlebzde1/ekUCg=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDn31f5yDBrCtWgRw--.57633S2;
	Sun, 27 Dec 2026 16:14:50 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: bcrl@kvack.org
Cc: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-aio@kvack.org,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] aio: isolate fsync work from shared workqueues
Date: Sun, 27 Dec 2026 08:14:49 +0000
Message-Id: <20261227081449.3016587-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDn31f5yDBrCtWgRw--.57633S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCryxtF45KFWxtF1UAr4fXwb_yoW5KrW8pa
	13GasFyF48tF4ag3Z5tr4jywna9ryvya47GryDt3sayrs8Krn8WF1xtrWjvFyfZ34kAa4Y
	yr4vqayfuw40qrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3SdgUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RpXZWswyPphgwAA3S

IOCB_CMD_FSYNC and IOCB_CMD_FDSYNC run vfs_fsync() in a work item.
A stalled filesystem can block that worker indefinitely. On
system_percpu_wq, enough blocked fsyncs can occupy its active slots and
delay unrelated per-CPU work.

When the FUSE server is the exiting process, exit_aio() also waits for its
AIO requests before exit_files() closes /dev/fuse. The fsync request then
cannot be serviced and process exit cannot make progress.

Run fsync requests on a dedicated unbound workqueue. Outstanding requests
hold references to their context and kernel ring, so exit_aio() can detach
contexts without waiting for blocking I/O. io_destroy() retains its
explicit completion wait.

Fixes: a3c0d439e4d9 ("aio: implement IOCB_CMD_FSYNC and IOCB_CMD_FDSYNC")
Cc: stable@vger.kernel.org

Tested: build of fs/aio.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/aio.c |   36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/fs/aio.c b/fs/aio.c
index 90de03393c0d9..2d50a355cbc05 100644
--- a/fs/aio.c
+++ b/fs/aio.c
@@ -92,6 +92,8 @@ struct ctx_rq_wait {
 	atomic_t count;
 };
 
+static struct workqueue_struct *aio_fsync_wq;
+
 struct kioctx {
 	struct percpu_ref	users;
 	atomic_t		dead;
@@ -311,6 +313,14 @@ static const struct super_operations aio_super_operations = {
 	.statfs		= simple_statfs,
 };
 
+static int __init aio_init(void)
+{
+	aio_fsync_wq = alloc_workqueue("aio_fsync", WQ_UNBOUND | WQ_MEM_RECLAIM,
+				       0);
+	return aio_fsync_wq ? 0 : -ENOMEM;
+}
+subsys_initcall(aio_init);
+
 static int aio_init_fs_context(struct fs_context *fc)
 {
 	struct pseudo_fs_context *pfc;
@@ -954,30 +964,23 @@ static int kill_ioctx(struct mm_struct *mm, struct kioctx *ctx,
  * no way for any new requests to be submitted or any of the io_* syscalls to be
  * called on the context.
  *
- * There may be outstanding kiocbs, but free_ioctx() will explicitly wait on
- * them.
+ * Outstanding requests hold references to their context and ring until they
+ * complete, so process exit does not need to wait for potentially blocking I/O.
  */
 void exit_aio(struct mm_struct *mm)
 {
 	struct kioctx_table *table = rcu_dereference_raw(mm->ioctx_table);
-	struct ctx_rq_wait wait;
-	int i, skipped;
+	int i;
 
 	if (!table)
 		return;
 
-	atomic_set(&wait.count, table->nr + 1);
-	init_completion(&wait.comp);
-
-	skipped = 0;
 	for (i = 0; i < table->nr; ++i) {
 		struct kioctx *ctx =
 			rcu_dereference_protected(table->table[i], true);
 
-		if (!ctx) {
-			skipped++;
+		if (!ctx)
 			continue;
-		}
 
 		/*
 		 * We don't need to bother with munmap() here - exit_mmap(mm)
@@ -987,12 +990,7 @@ void exit_aio(struct mm_struct *mm)
 		 * that it needs to unmap the area, just set it to 0.
 		 */
 		ctx->mmap_size = 0;
-		kill_ioctx(mm, ctx, &wait);
-	}
-
-	if (!atomic_sub_and_test(skipped + 1, &wait.count)) {
-		/* Wait until all IO for the context are done. */
-		wait_for_completion(&wait.comp);
+		kill_ioctx(mm, ctx, NULL);
 	}
 
 	RCU_INIT_POINTER(mm->ioctx_table, NULL);
@@ -1725,6 +1723,8 @@ static int aio_fsync(struct fsync_iocb *req, const struct iocb *iocb,
 
 	if (unlikely(!req->file->f_op->fsync))
 		return -EINVAL;
+	if (unlikely(!aio_fsync_wq))
+		return -ENOMEM;
 
 	req->creds = prepare_creds();
 	if (!req->creds)
@@ -1732,7 +1732,7 @@ static int aio_fsync(struct fsync_iocb *req, const struct iocb *iocb,
 
 	req->datasync = datasync;
 	INIT_WORK(&req->work, aio_fsync_work);
-	schedule_work(&req->work);
+	queue_work(aio_fsync_wq, &req->work);
 	return 0;
 }
 

