Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018147;
	b=i5EhJX6ED9aE/8rfkKRaevKw1U7NLXhWv7xlz9UX2Y8IupIKCK9AxPtBvtrQdmNTFZe9
	 Vx67IxgXHSCDrxZMcmWR4YWHYAse3PIUHBwe1UKpzwDmfgwCAgyGPdslVzjkIh+qzS273
	 t3XqB5dBneKUyjQCftoMN0Bh6S6m/+EVxvKqkhu3f5jwvxnR3ojjMesWYQiO+Ejp/QdIc
	 NiGV21wMQCE/UE5UNVfOBt4qhEouzQDHqUs8b4ZslewS4Qdxq5ZHgPG79t4E8vOyZ5EvB
	 R/j434LtQeZfXLxhSI+BywymHFscOsllfjfKrVGuRvmw50YTxYTIKubWWSaYPnNgdCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kd9Um4MALrvxDpIEP3qcgT8c7vHfDwOo8zQIFowxfSY=;
	b=iegaILvNFpYUB0L3PNQFS3Uh98Fyj+NqTvZs+wxyeZRgptzHpq1JxtvMYyuia2xLR9M/
	 Ux3mxJamlOzaJr9rBWN/2cAfe3VfGnwDbQhJyb4VkDzwOtPKQLYHiGTJjPvoPuy7D3OpJ
	 0q4FHpE7HrzKaWy0Z4hjDzQFoPeQkOPfoYA0iVUl+Xi0b991YPc+Ljj2B1HKE7VzwDIAa
	 Lb7/I4Noc7/V7mg3Uab1nS+60BcezR5MoQ5vY4Ky9jyUrruarfAI3j/LEbQAINrNLnAu0
	 msa39w/YqOExoij2sj7PqH77ZMKIejciH7VcROiOVAcJ+cYYAwyD9ARm3ysmK8a78eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ujYGH/rq";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E616B606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 19:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E616B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujYGH/rq
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4aa5833c263so933367f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018144; x=1797622944; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kd9Um4MALrvxDpIEP3qcgT8c7vHfDwOo8zQIFowxfSY=;
        b=ujYGH/rqEVknyFJnAmCyvARxyUktmYErpkdukZH7qbPOvxISfnggU3nfhGrylDG7BX
         K399Ojx+2P7h+nnz3y8zr7QTrj/4XFJOazjqvoQnptlwPcJga9spc2mug31hm8c2Nmmk
         +opTLpxRLwRZq4XSWLhj893cz5P1pt8NipW91ExM3LDdtodp/zQE4SMsslbpClnoeJRm
         d89qTqvrLtsHk74D9rJTOCbCVwwlmUmtUfhWkYI6m5fjPY2r9QHfHJ2uCCNTRxFiQH7O
         19Q1lueZNDx1cllLTWFlKFhdNzhG+hiWMum2kr7jEPaA2+/U+B0NOggJs5ck7UqGSGbs
         FdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018144; x=1797622944;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kd9Um4MALrvxDpIEP3qcgT8c7vHfDwOo8zQIFowxfSY=;
        b=rBYuL53VG1z4w/jjqi8tiI7IfFRXQVcVWJ5GYDbuS80UD2JGOmykUmzIn0IMoiLiXx
         WyYNhXocWm+j/I7ucvU/qyAfiACeijenTTQncQ9sBwLe7i+tiWt4yH1CEGkJUws5nCEn
         6i6Q3qcBmIIhu0YG385PBO4fuNGGCTuCpH/d6k83LNolcHMr9oQbx9Wo9pGPyldSzb5w
         W+DAs18p1ulJ6Pyh7WWbuqdMmsIODzzSyzK9ZvojF99AjsNef2JpGLUVYs1/brDT/b80
         QiobtHEiTI5w9LjgOhk8SBRWOoaol5ZxKfpqA46v2F13bRIjFgBZ06mdUcVWIleKQp/o
         Cc9Q==
X-Forwarded-Encrypted: i=1; AL+hErGUzberIZ81OVSCG2MluoSfsY/eAA/l5tYihie1k7VLe0VY/It3QfNOVeK0fvLYoQOcRqfwbaHNTchwjoPZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEJZaI3QnZLSO2L9GPsCuQKHLrGXI+io3UuJXKWUqrDTR3OEO4l
	0NTBnFRbdbJ2unmbNtzZC1dge4sWBpGMVFk/azi6VRrUMVgpPev7/4+6j23trIfrNTdaP1hO
X-Gm-Gg: AZFdTZfVnKxyCLsxQW3XibCVwYKSxS+xjmf22VvKH0h5INR2/pWx9u3zKgdovPQxAXh
	Kbtj6hj0/f0NotKO6pAid/kGLhJq3JeW7oU51X1YmL5F8B7Z8e54BKA8vJvwAERzphyoo2MOLDo
	alSBN2SjCxguZDXDkDAErkkklq2GL1soRCH2gechbohtiOwJ2kNtwBLCv+N+TEY+oMcYXex3rX3
	y4OvBr39T+R4182uEl/LqLlHDYDCCWl3p3rYUKf9cnW9yRid+FOokGLbVtijn5kpbwvSLQzv+FU
	iHCXTgJR4rC5yZG1uQ7wOYsYBKRRBiD27yKByJE4Rri0kEzaQ5aMUCoerd5IM44cOG8qYF4KtOu
	nwJNtSGZLqCgGmVnstpl0DfodMwskrImq0/c7EV13arU+WTGRgcP7Kg59p03Ip8m2oGGyMxpKQk
	zIsrs0WqJgWnkcxdpVgXUX5AU2n+3lZXaHo1Y6jUwTcTw2F09kdh84rcnZQK9dmQ82Z445e/DXq
	xRniKeMB9qiZn0Je8dciUf5UMUPRi1IceJgnmbRw/CelWHmo0SP1YFlaHh7jFNO1/lK04Ds+JyY
	Rw/KKPEU0G2JdruO/4xQ53ZKImSi8Qg5B2tjrzyfx623eQjuCVecIHtHXmpohBBffYJiwjAB0SC
	0G0eUjLPOfkWH3X0aRf0byAynFU2vTOLg3yyezL/MdASQPtitCT4c8rf9LAhK4VeuR7Q1va5wfK
	VWEGN2HGcjhddMdVplgzGe8t8wSomS+jvFWYT27MGY9b4L5pOoCJYoDqlmYHoVsf9HJw==
X-Received: by 2002:a5d:5d06:0:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4e33f501a38mr6957496f8f.42.1797018144200;
        Fri, 11 Dec 2026 11:42:24 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:23 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Date: Fri, 11 Dec 2026 20:40:07 +0100
Subject: [RFC PATCH 1/3] fuse: reclaim unused inodes above a connection
 watermark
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
Message-Id: <20261211-inode-budget-send-v1-1-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
In-Reply-To: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
X-Mailer: b4 0.16.0

A virtiofs backend can hold a host file open for each node ID until
the guest returns its lookup references with FUSE_FORGET. These files
hold vnode references on macOS. Applications outside affected VMs have
reported ENFILE while the guests still had ample memory.

The macOS backend in these reports ships with Apple's Virtualization
framework. The v7.4-rc6 virtiofs guest has no receive queue for
FUSE_NOTIFY_PRUNE. A guest-set watermark lets the operator release
unused cache entries on that transport.

With the full series on an arm64 KVM guest, a 20,000-lookup workload
gave a sampled peak rise in virtiofsd 1.15.0 descriptors of 20,032
with the policy off and 3,895 at a 4,096 watermark.

Count live FUSE inode objects. A transport can set a soft watermark and
schedule reclaim on a worker when allocation crosses it. Aim for an
eighth below the watermark and back off if the count stays high. A
nonzero policy write queues a fresh check. Zero disables budget reclaim
while leaving the inode count available.

Let VFS run its existing cache scan on a live superblock. Keep memcg
iteration in built-in VFS and restrict the helper export to fuse. Before
each node and memory cgroup, sample demand in guest inodes. Limit each
scan request to the ordinary superblock batch. Cached dentries also
contribute to scan progress. The mount list protects the superblock's
lifetime and the VFS trylock gives way to unmount.

Release the mount list between rounds. Continue in another work item
when the round limit is reached while reducing the excess. If the count
stays high, subsequent allocations can retry after further growth.

Signed-off-by: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
---
 fs/fuse/fuse_i.h   |  22 ++++++++++
 fs/fuse/inode.c    | 126 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/super.c         |  68 ++++++++++++++++++++++++++---
 include/linux/fs.h |   2 +
 4 files changed, 212 insertions(+), 6 deletions(-)

diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index e0992fcbcc55..74a028864e5d 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -798,6 +798,27 @@ struct fuse_conn {
 	 */
 	struct rw_semaphore killsb;
 
+	/** @num_inodes: Live guest inode objects on this connection */
+	atomic_long_t num_inodes;
+
+	/**
+	 * @inode_budget: Inodes this connection keeps before the least recently
+	 * used unused ones are evicted (0: no budget). For servers whose node
+	 * IDs cost a resource the guest cannot see, such as a host that holds
+	 * an open file for every node ID it has handed out.
+	 */
+	u32 inode_budget;
+
+	/**
+	 * @budget_floor: The count a pass left when it could not get under the
+	 * budget, or 0. The work is not queued again
+	 * until an eighth of the budget more have been allocated.
+	 */
+	atomic_long_t budget_floor;
+
+	/** @budget_work: Evicts down under the budget; queued by allocation */
+	struct work_struct budget_work;
+
 #ifdef CONFIG_FUSE_VDAX
 	/** @vdax_mode: Virtiofs DAX mode */
 	enum fuse_vdax_mode vdax_mode;
@@ -1123,6 +1144,7 @@ void fuse_conn_init(struct fuse_conn *fc, struct fuse_mount *fm,
 		    struct user_namespace *user_ns, struct fuse_chan *fch);
 
 int fuse_send_init(struct fuse_mount *fm);
+void fuse_set_inode_budget(struct fuse_conn *fc, u32 budget);
 
 /**
  * fuse_fill_super_common - Fill in superblock and initialize fuse connection
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 1868a9e22bc2..2a715ebc09ca 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -81,6 +81,25 @@ static struct fuse_submount_lookup *fuse_alloc_submount_lookup(void)
 	return NULL;
 }
 
+/*
+ * Count an inode in, and queue the budget's eviction when this one crosses it.
+ * After a pass that could not get under the budget, wait for an eighth of the
+ * budget more: a mount with more inodes in use than its budget does not run
+ * the shrinker for every lookup.
+ */
+static void fuse_budget_count(struct fuse_conn *fc)
+{
+	unsigned long n = atomic_long_inc_return(&fc->num_inodes);
+	u32 budget = READ_ONCE(fc->inode_budget);
+	unsigned long floor;
+
+	if (!budget || n <= budget)
+		return;
+	floor = atomic_long_read(&fc->budget_floor);
+	if (n > floor && n - floor > budget / 8)
+		queue_work(system_dfl_wq, &fc->budget_work);
+}
+
 static struct inode *fuse_alloc_inode(struct super_block *sb)
 {
 	struct fuse_inode *fi;
@@ -106,6 +125,7 @@ static struct inode *fuse_alloc_inode(struct super_block *sb)
 	if (IS_ENABLED(CONFIG_FUSE_PASSTHROUGH))
 		fuse_inode_backing_set(fi, NULL);
 
+	fuse_budget_count(get_fuse_conn_super(sb));
 	return &fi->inode;
 
 out_free_forget:
@@ -115,6 +135,26 @@ static struct inode *fuse_alloc_inode(struct super_block *sb)
 	return NULL;
 }
 
+static void fuse_lower_budget_floor(struct fuse_conn *fc, long n)
+{
+	long floor = atomic_long_read(&fc->budget_floor);
+
+	if (!floor)
+		return;
+	if ((unsigned long)n <= READ_ONCE(fc->inode_budget))
+		n = 0;
+	while (n < floor && !atomic_long_try_cmpxchg(&fc->budget_floor, &floor, n))
+		cpu_relax();
+}
+
+static void fuse_destroy_inode(struct inode *inode)
+{
+	struct fuse_conn *fc = get_fuse_conn(inode);
+	long n = atomic_long_dec_return(&fc->num_inodes);
+
+	fuse_lower_budget_floor(fc, n);
+}
+
 static void fuse_free_inode(struct inode *inode)
 {
 	struct fuse_inode *fi = get_fuse_inode(inode);
@@ -965,6 +1005,7 @@ static int fuse_show_options(struct seq_file *m, struct dentry *root)
 {
 	struct super_block *sb = root->d_sb;
 	struct fuse_conn *fc = get_fuse_conn_super(sb);
+	u32 budget = READ_ONCE(fc->inode_budget);
 
 	if (fc->legacy_opts_show) {
 		seq_printf(m, ",user_id=%u",
@@ -988,10 +1029,90 @@ static int fuse_show_options(struct seq_file *m, struct dentry *root)
 	else if (fc->vdax_mode == FUSE_VDAX_INODE_USER)
 		seq_puts(m, ",dax=inode");
 #endif
+	if (budget)
+		seq_printf(m, ",inode_budget=%u", budget);
 
 	return 0;
 }
 
+struct fuse_budget_scan {
+	struct fuse_conn *fc;
+	u32 budget;
+};
+
+static unsigned long fuse_budget_remaining(void *data)
+{
+	struct fuse_budget_scan *scan = data;
+	unsigned long n = atomic_long_read(&scan->fc->num_inodes);
+	unsigned long target = scan->budget - scan->budget / 8;
+
+	if (READ_ONCE(scan->fc->inode_budget) != scan->budget || n <= target)
+		return 0;
+	return n - target;
+}
+
+/* Recheck the live inode count even when VFS reported progress on dentries. */
+static void fuse_budget_work(struct work_struct *work)
+{
+	struct fuse_conn *fc = container_of(work, struct fuse_conn, budget_work);
+	u32 budget = READ_ONCE(fc->inode_budget);
+	struct fuse_budget_scan scan = { .fc = fc, .budget = budget };
+	unsigned long before = atomic_long_read(&fc->num_inodes), n;
+	struct fuse_mount *fm;
+	int round;
+
+	if (!budget || before <= budget)
+		return;
+	for (round = 0; round < 8; round++) {
+		bool progress = false;
+
+		if (!down_read_trylock(&fc->killsb))
+			return;
+		list_for_each_entry(fm, &fc->mounts, fc_entry) {
+			if (!fuse_budget_remaining(&scan))
+				break;
+			if (fm->sb && super_reclaim_cached_objects(fm->sb,
+								   fuse_budget_remaining, &scan))
+				progress = true;
+		}
+		up_read(&fc->killsb);
+		if (!progress || !fuse_budget_remaining(&scan))
+			break;
+	}
+	spin_lock(&fc->lock);
+	if (fc->inode_budget == budget) {
+		n = atomic_long_read(&fc->num_inodes);
+		if (n > budget && round == 8 && n < before) {
+			/* More to do. Give unmount a turn between work items. */
+			atomic_long_set(&fc->budget_floor, 0);
+			queue_work(system_dfl_wq, &fc->budget_work);
+		} else if (n > budget) {
+			/*
+			 * Publish the floor before resampling the count. A
+			 * concurrent destroy either sees this floor or is
+			 * accounted for by the read after the exchange.
+			 */
+			atomic_long_xchg(&fc->budget_floor, n);
+			fuse_lower_budget_floor(fc, atomic_long_read(&fc->num_inodes));
+		} else {
+			atomic_long_set(&fc->budget_floor, 0);
+		}
+	}
+	spin_unlock(&fc->lock);
+}
+
+void fuse_set_inode_budget(struct fuse_conn *fc, u32 budget)
+{
+	spin_lock(&fc->lock);
+	WRITE_ONCE(fc->inode_budget, budget);
+	atomic_long_set(&fc->budget_floor, 0);
+	spin_unlock(&fc->lock);
+	/* A concurrent allocation can already have sampled the old policy. */
+	if (budget)
+		queue_work(system_dfl_wq, &fc->budget_work);
+}
+EXPORT_SYMBOL_FOR_MODULES(fuse_set_inode_budget, "virtiofs");
+
 void fuse_conn_init(struct fuse_conn *fc, struct fuse_mount *fm,
 		    struct user_namespace *user_ns, struct fuse_chan *fch)
 {
@@ -1001,6 +1122,7 @@ void fuse_conn_init(struct fuse_conn *fc, struct fuse_mount *fm,
 	refcount_set(&fc->count, 1);
 	atomic_set(&fc->epoch, 1);
 	INIT_WORK(&fc->epoch_work, fuse_epoch_work);
+	INIT_WORK(&fc->budget_work, fuse_budget_work);
 	INIT_LIST_HEAD(&fc->entry);
 	fc->congestion_threshold = FUSE_DEFAULT_CONGESTION_THRESHOLD;
 	atomic64_set(&fc->khctr, 0);
@@ -1046,6 +1168,7 @@ void fuse_conn_put(struct fuse_conn *fc)
 	if (IS_ENABLED(CONFIG_FUSE_VDAX))
 		fuse_vdax_conn_free(fc);
 	cancel_work_sync(&fc->epoch_work);
+	cancel_work_sync(&fc->budget_work);
 	fuse_chan_release(fc->chan);
 	put_pid_ns(fc->pid_ns);
 	bucket = rcu_dereference_protected(fc->curr_bucket, 1);
@@ -1235,6 +1358,7 @@ static const struct export_operations fuse_export_operations = {
 
 static const struct super_operations fuse_super_operations = {
 	.alloc_inode    = fuse_alloc_inode,
+	.destroy_inode	= fuse_destroy_inode,
 	.free_inode     = fuse_free_inode,
 	.evict_inode	= fuse_evict_inode,
 	.write_inode	= fuse_write_inode,
@@ -2038,6 +2162,8 @@ void fuse_conn_destroy(struct fuse_mount *fm)
 {
 	struct fuse_conn *fc = fm->fc;
 
+	cancel_work_sync(&fc->budget_work);
+
 	if (fc->destroy)
 		fuse_send_destroy(fm);
 
diff --git a/fs/super.c b/fs/super.c
index c5a0658f7aaf..74caf6f36c77 100644
--- a/fs/super.c
+++ b/fs/super.c
@@ -48,6 +48,8 @@ static int thaw_super_locked(struct super_block *sb, enum freeze_holder who,
 static LIST_HEAD(super_blocks);
 static DEFINE_SPINLOCK(sb_lock);
 
+#define SB_SHRINK_BATCH 1024
+
 static char *sb_writers_name[SB_FREEZE_LEVELS] = {
 	"sb_writers",
 	"sb_pagefaults",
@@ -178,18 +180,15 @@ static void super_wake(struct super_block *sb, unsigned int flag)
  * shrinker path and that leads to deadlock on the shrinker_mutex. Hence we
  * take a passive reference to the superblock to avoid this from occurring.
  */
-static unsigned long super_cache_scan(struct shrinker *shrink,
-				      struct shrink_control *sc)
+static unsigned long super_cache_scan_sb(struct super_block *sb,
+					 struct shrink_control *sc)
 {
-	struct super_block *sb;
 	long	fs_objects = 0;
 	long	total_objects;
 	long	freed = 0;
 	long	dentries;
 	long	inodes;
 
-	sb = shrink->private_data;
-
 	/*
 	 * Deadlock avoidance.  We may hold various FS locks, and we don't want
 	 * to recurse into the FS that called us in clear_inode() and friends..
@@ -235,6 +234,63 @@ static unsigned long super_cache_scan(struct shrinker *shrink,
 	return freed;
 }
 
+static unsigned long super_cache_scan(struct shrinker *shrink,
+				      struct shrink_control *sc)
+{
+	return super_cache_scan_sb(shrink->private_data, sc);
+}
+
+/**
+ * super_reclaim_cached_objects - scan unused objects on one superblock
+ * @sb: superblock whose lifetime the caller protects
+ * @remaining: returns the current scan target, or zero to stop
+ * @data: private argument for @remaining
+ *
+ * Consult the caller between nodes and memory cgroups. Each domain gets
+ * at most the ordinary superblock scan batch per request. Each scan tries
+ * the shared superblock lock and gives way to unmount. The caller must
+ * be in sleepable filesystem context.
+ *
+ * Return: true if VFS reported scan progress. Progress can include
+ * entries taken off a cache LRU without freeing a guest inode.
+ */
+bool super_reclaim_cached_objects(struct super_block *sb,
+				  unsigned long (*remaining)(void *), void *data)
+{
+	struct mem_cgroup *memcg = NULL;
+	bool progress = false;
+	int nid;
+
+	if (memcg_kmem_online())
+		memcg = mem_cgroup_iter(NULL, NULL, NULL);
+	do {
+		for_each_node_state(nid, N_NORMAL_MEMORY) {
+			struct shrink_control sc = {
+				.gfp_mask = GFP_KERNEL,
+				.nid = nid,
+				.memcg = memcg,
+				.nr_to_scan = min_t(unsigned long,
+						    remaining(data), SB_SHRINK_BATCH),
+			};
+			unsigned long ret;
+
+			if (!sc.nr_to_scan)
+				goto out;
+			ret = super_cache_scan_sb(sb, &sc);
+			if (ret == SHRINK_STOP)
+				goto out;
+			if (ret)
+				progress = true;
+			cond_resched();
+		}
+	} while (memcg && (memcg = mem_cgroup_iter(NULL, memcg, NULL)));
+	return progress;
+out:
+	mem_cgroup_iter_break(NULL, memcg);
+	return progress;
+}
+EXPORT_SYMBOL_FOR_MODULES(super_reclaim_cached_objects, "fuse");
+
 static unsigned long super_cache_count(struct shrinker *shrink,
 				       struct shrink_control *sc)
 {
@@ -387,7 +443,7 @@ static struct super_block *alloc_super(struct file_system_type *type, int flags,
 
 	s->s_shrink->scan_objects = super_cache_scan;
 	s->s_shrink->count_objects = super_cache_count;
-	s->s_shrink->batch = 1024;
+	s->s_shrink->batch = SB_SHRINK_BATCH;
 	s->s_shrink->private_data = s;
 
 	if (list_lru_init_memcg(&s->s_dentry_lru, s->s_shrink))
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..52ae10f696ba 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -2344,6 +2344,8 @@ static inline bool is_mgtime(const struct inode *inode)
 
 extern struct dentry *mount_subtree(struct vfsmount *mnt, const char *path);
 void retire_super(struct super_block *sb);
+bool super_reclaim_cached_objects(struct super_block *sb,
+				  unsigned long (*remaining)(void *), void *data);
 void generic_shutdown_super(struct super_block *sb);
 void kill_block_super(struct super_block *sb);
 void kill_anon_super(struct super_block *sb);

-- 
2.48.1

