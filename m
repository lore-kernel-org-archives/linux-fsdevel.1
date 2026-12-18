Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606923;
	b=oIXOzQc5vfg8c1KkjgzsDQbmI5kdqIPBPePULlow6JTUd34ihKrDG7wQKHOBuriF9YEA
	 qLgC/lBY4MRC2Hm+UujxjY0PuayOx96wq93Nm+Pn0xCjsLAbGb5//FszUCpNdcRHNHmDz
	 Wq7NNuBQeqcZk9Bpucln4HB7kftvpxUoxMgbNMLMYv3OhUQlWkMIt6X7Lx1QZUWdn5/KO
	 hX/beWub/nKi0bCCwvBkFlDXADMNrzGouVWNLYw2ET7aa1w0mmzTc2+YAUM3DThgLdO4e
	 oPljtai5v3UFOiVP025Zoa3AAD9ck1wwpuE3QEuLpsAOF5CkJhJnRwH7DetdmpW5pCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m7VuakrrRdzjdAIUK1KJ/HwhokVnNRLmt/2SQuVRZds=;
	b=fCuo2Z522m44uwiGlgHmhd3yMIoLf+bZ379fxjydbnW8gpqqO/0wAKZkofnWjtiQ19P5
	 aZQZb1kcXvjh4DANI08Bx3DDsUnaw5J2HHVrfl44//oWjiH6j5gpf8d6AbgPdToruG9HW
	 hgIkbwbZV3hwHtNDXCYUFcoXxl0b517Ioi+9Kb7l7XncXVe/mk3Pr9aDR9xYFKBq3P541
	 plNhpHSIZL/oxJQDV4vMEcvMg+RDBUEJUsKDqG4Mn312CbE8x9fYXQBmpuChqMPnr/IUB
	 NbUaEzeeqL/HZlyBSJKRozPoOuN563OjsbW/jlLMpjg/p+rEa/J2D7joeT+CCF0LgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYnYuP0G;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A049606A6A1
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 15:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A049606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYnYuP0G
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so16225985ad.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 07:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606912; x=1798211712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7VuakrrRdzjdAIUK1KJ/HwhokVnNRLmt/2SQuVRZds=;
        b=EYnYuP0GQZQ2zAbQLmDQgX+nDxaEFs644MBpEBcUnsgKE4kBHXjP3JvyVq8qdnU4gb
         Ni79nh34Q2AN3HMvbDmajeolUxi2Froyp2DaWaUGak5M/n/Js3fLa4idFTUgaAAvIiNf
         z+M/0mA13DkA+Tz3IeUoSuhRms0oFeHqLK/5YUFuKne7/lAGs1huiX3/gxlW3XBDRvOG
         /d+YYoBfVRPSBG5olrSVAYeyxoOynaehyKBw2AcCu41SMcolMqSxss/m3c46GhFZnbn8
         puVc0oa+3w6kU7aUeoNg+Jm8zOLnf7yYkpEI20/+ue9tt0440W3UM9XeHUHk3UpXqzob
         T4bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606912; x=1798211712;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7VuakrrRdzjdAIUK1KJ/HwhokVnNRLmt/2SQuVRZds=;
        b=LL0lo33dvKkvsfYzPMJg4WE8ZeOgOkGpM/dUGEPtgzU92WWyBYCavuFJ35ikq4pq9Z
         7CJVtMXFCHLSmidWhL3xadsrDDyKdV9RIA2wso5YYdbhnWkEv9jrtBiGv8EiZMAM2aHe
         9j2he+FANkkFjB/nQ27fYU3LXHkvmH0rTFUFuX3HS/h73+i2FK7ehgW1gWj3nv7NWbOF
         QT4qF8iHPG0TiKUhneASMLOfQHdkHISnMFFWnXemUZKz/Xc8w4zEQRA7ur4N2nzR1IBj
         vlkneURYtMw8sXgkB3HkPMrRqQjATa60mojj4elhxGQSgeLpErqpqRZ9KiCGvL5YjO8a
         JPqA==
X-Forwarded-Encrypted: i=1; AL+hErFoffCzQXHgK+uCkh9RQDINlM/64I1jid1rLXHl9q2dDBrdJCtMw+hB2trnMICMqgDGUuAlmZeoD43YrNoV@vger.kernel.org
X-Gm-Message-State: AB4q+uE/xy/whOC7/Nl/bW4w1J/rpcRjN+/4+iHRb6hQOiE4/VYD8E2u
	ezaYsI0K8gShrQtn6X0byXtW0iVK9c0yuE98DCeyqquTAI/yK0LM5Vg0
X-Gm-Gg: AZFdTZeJtGI1S4vOPm9qXKczbMchMwe/PHxMLY394CDRecFH3wKtxELyGzKzh41vADz
	TAJv7bWgC2LO+gbb0UPkzZ8ZW57bLuHA4Nww7eulMmaCbzR+ivh7xFLklB+uS/Dbjsqnav4HGf8
	+CkiVMgWDtLFMgq+uE6bDLGYUZJrjFoKepi6Izqq8rt2iJFlMlFK4YHo3vzwNS2BbsHvAWcq05i
	nWU1ZIkjc/Nah2B4GXhSd1618KQLHPJSYtS1eMMM7DDjgaZtAYdh8DYQAueJ6ISgjI0V2ROMo/n
	JflXr8Gt6E4EBESAUTHhp55VZNJmpn3wA4ohYWa++9L6v+4DZoUXVLHNvy4PWCIB8P+vGaF43k4
	ZakMZkOcwgsrzCDWanbWiBgc4eKL7X90A3zds1OFnRlnF0VgraDHoP27981ZCBkeAptZeQ19f2h
	hHlSH8xc98NgyhfPvZgGVNgJTEeEeKJG1VVH7Jthgb4l6nlQ6AJSWRIcpgkosXzxg+hWKn3Rp2E
	NVyCzD5kj3HWXM9Zc665jAvO3RGZORjeK4sBln0w5nk2ig6bmmr8dAHe/chS2iI487/rZDcxww3
	OmY+kHrR6u7tMfR13fpDteaecLYt6SDyoPhDGgIxnVAa1juQKCRBFiRietenig==
X-Received: by 2002:a17:902:ffd0:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f5488e072dmr56789375ad.7.1797606912295;
        Fri, 18 Dec 2026 07:15:12 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a5d5f4sm99167105ad.38.2026.12.18.07.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:15:11 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] writeback: avoid overflow in dirtytime_expire_seconds conversion
Date: Fri, 18 Dec 2026 23:14:51 +0800
Message-ID: <20261218151451.838531-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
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

vm.dirtytime_expire_seconds is stored in an unsigned int and the sysctl
accepts 0 to INT_MAX. queue_io(), __writeback_single_inode(),
wakeup_dirtytime_writeback() and start_dirtytime_writeback() convert it
with dirtytime_expire_interval * HZ, which is computed in unsigned int
and wraps before it is widened, also on 64-bit. With HZ=1000 that
happens above 4294967 seconds (about 49.7 days).

The result is used both as the age at which dirty timestamps expire and
as the period of the dirtytime work. 4294968 seconds becomes 704
jiffies. 536870912 seconds becomes 0, which gets past the check added by
commit 543467d6fe97 ("writeback: fix 100% CPU usage when
dirtytime_expire_interval is 0") because the stored value is not zero.

On x86-64 with HZ=1000, in a 2-CPU QEMU guest, an inode on an ext4
lazytime,strictatime mount whose atime was updated had its timestamps
written back 0.8 s later with 4294968 seconds, and the dirtytime work
ran about once a second. With 30 and 2147484 seconds the inode stayed
I_DIRTY_TIME for the whole 6 s observation window. With 536870912
seconds the work ran 735513 times in 5 s and used about 10% of the
guest's CPU time.

Add dirtytime_expire_jiffies(), which reads the sysctl once, does the
multiplication in unsigned long and caps the result at MAX_JIFFY_OFFSET,
and use it at all four sites. The two places that schedule the work now
test the converted delay, which is zero only when the sysctl is zero,
instead of reading the sysctl a second time. On 64-bit every value the
sysctl accepts now converts exactly. On 32-bit, values above
MAX_JIFFY_OFFSET / HZ seconds (1073741 with HZ=1000, about 12.4 days)
are capped there.

Fixes: 1efff914afac ("fs: add dirtytime_expire_seconds sysctl")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on x86-64 (HZ=1000, KASAN) in QEMU on top of 93204efc930b. The
lazytime check mounts a fresh ext4 image, reads a clean file and watches
writeback_queue_io and writeback_lazytime for that inode; it waits for
the run queued by the sysctl handler before creating the loop device, so
that run is not counted. The rate check counts workqueue_execute_start
for wakeup_dirtytime_writeback during 5 s after each write. With the
patch 4294968 also left the inode I_DIRTY_TIME, and 30, 4294968 and
536870912 each ran the work once (the handler's immediate run). As
before the patch, 0 stopped the work and 1 ran it once a second. Also
built fs/fs-writeback.o for i386 (HZ=1000) and x86-64 with W=1.

Jan's deferred inode reclaim series [1] changes the
__writeback_single_inode() line touched here and adds two more
dirtytime_expire_interval * HZ users. Whichever lands second will need
a small rebase; I can send a version on top of that series if that is
easier.

[1] https://lore.kernel.org/all/20261201105733.18997-1-jack@suse.cz/

 fs/fs-writeback.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 122a02cc446d..bc2fa2573fbf 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -63,6 +63,17 @@ struct wb_writeback_work {
  */
 static unsigned int dirtytime_expire_interval = 12 * 60 * 60;
 
+/*
+ * The sysctl allows up to INT_MAX seconds. Multiply in unsigned long and
+ * cap the result at MAX_JIFFY_OFFSET so that it stays a valid interval.
+ */
+static unsigned long dirtytime_expire_jiffies(void)
+{
+	unsigned int secs = READ_ONCE(dirtytime_expire_interval);
+
+	return min_t(unsigned long, secs, MAX_JIFFY_OFFSET / HZ) * HZ;
+}
+
 static inline struct inode *wb_inode(struct list_head *head)
 {
 	return list_entry(head, struct inode, i_io_list);
@@ -1617,7 +1628,7 @@ static void queue_io(struct bdi_writeback *wb, struct wb_writeback_work *work,
 	list_splice_init(&wb->b_more_io, &wb->b_io);
 	moved = move_expired_inodes(&wb->b_dirty, &wb->b_io, dirtied_before);
 	if (!work->for_sync)
-		time_expire_jif = jiffies - dirtytime_expire_interval * HZ;
+		time_expire_jif = jiffies - dirtytime_expire_jiffies();
 	moved += move_expired_inodes(&wb->b_dirty_time, &wb->b_io,
 				     time_expire_jif);
 	if (moved)
@@ -1834,7 +1845,7 @@ __writeback_single_inode(struct inode *inode, struct writeback_control *wbc)
 	if ((inode_state_read_once(inode) & I_DIRTY_TIME) &&
 	    (wbc->sync_mode == WB_SYNC_ALL ||
 	     time_after(jiffies, inode->dirtied_time_when +
-			dirtytime_expire_interval * HZ)))
+			dirtytime_expire_jiffies())))
 		sync_lazytime(inode);
 
 	/*
@@ -2640,6 +2651,7 @@ static DECLARE_DELAYED_WORK(dirtytime_work, wakeup_dirtytime_writeback);
 static void wakeup_dirtytime_writeback(struct work_struct *w)
 {
 	struct backing_dev_info *bdi;
+	unsigned long delay;
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(bdi, &bdi_list, bdi_list) {
@@ -2650,9 +2662,10 @@ static void wakeup_dirtytime_writeback(struct work_struct *w)
 				wb_wakeup(wb);
 	}
 	rcu_read_unlock();
-	if (dirtytime_expire_interval)
+	delay = dirtytime_expire_jiffies();
+	if (delay)
 		schedule_delayed_work(&dirtytime_work,
-				      round_jiffies_relative(dirtytime_expire_interval * HZ));
+				      round_jiffies_relative(delay));
 }
 
 static int dirtytime_interval_handler(const struct ctl_table *table, int write,
@@ -2683,9 +2696,11 @@ static const struct ctl_table vm_fs_writeback_table[] = {
 
 static int __init start_dirtytime_writeback(void)
 {
-	if (dirtytime_expire_interval)
+	unsigned long delay = dirtytime_expire_jiffies();
+
+	if (delay)
 		schedule_delayed_work(&dirtytime_work,
-				      round_jiffies_relative(dirtytime_expire_interval * HZ));
+				      round_jiffies_relative(delay));
 	register_sysctl_init("vm", vm_fs_writeback_table);
 	return 0;
 }

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.43.0

