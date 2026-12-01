Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122010;
	b=G+zn5zhSa8bqipvzIUHO7vSkvUj2TcYhvXFsNZtUNbkCWPvr0Q/AMEgMJNj3barYiMgD
	 SIxxHjEa/j1HHqZpBtBYHmTATw5RlCl4qLC7xeuoUC0jxrt0gZVf8QejkF2n5c0xSzGeU
	 Q92V+o8yksDC4isSsr/OshIfc2Y2oImwRMp2N7LHGGGb80q4ejsRNOr9ikG8pwh6PswCU
	 dR9m6csPK024nmXcTQj4FK24rheA4eWoBYe8gmde0Bak6uhiXztJg2/Y2cx5k73xcXtO3
	 xiFcYzsAhgzYSh7CKBcB/cErabdPxR/ne/yHKTixfgcyoMnHfOmeAz9c93I6bkdK31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122010;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3OzQJ3r5Pwq7jLrW480m49ALGanYcmeYRFBjTFI9hY8=;
	b=L86nrjT+O7AwihaQ2kPPC8QZYB/InuESrtadhkUEKSRWFev3VrV9KuSye7RMoTS/i7Qs
	 gDEbmfI9816NLZRzOPKOwH3UCvdg/fzOt4IGqv9/FNq5AX/ubZMz+Ke/l26FaqBUN+bqJ
	 5r5RHLQEoxSN+X3JqldJHcm3i0C6Mrlf5pXUaVH9+gOtLP3CVBaxcwPAV0I183KJEsm4l
	 ue1hdj8GX3ouf606aOykK7JmCJ714XiyQgS+tQ241mxqOO8iA+8bOhOoZBHXtQpE86KbA
	 0LRE4Q/hskPmxGHxKRlkxRexQCXLeVqnfMSx2yOYmxf4x1cevw7t6ORoSpD4Akuv5Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQbHmGPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF61606A31A;
	Tue,  1 Dec 2026 10:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQbHmGPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08D771F00897;
	Tue,  1 Dec 2026 10:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122010;
	bh=3OzQJ3r5Pwq7jLrW480m49ALGanYcmeYRFBjTFI9hY8=;
	h=From:Date:Subject:To:Cc;
	b=cQbHmGPEi19oIMPQogaGrs8qzYOxbJjveDRrwh8Ag12dLFK5XpCD3FSXm/DCSJFco
	 cE3iwvT3lSj3LdM1IocgLN5924yQUMRbQB+BlFyG04P9peKJ/jRR2bgk6AUOKWu6u6
	 xtiFU0j89nPIC/w46n9RhtL4u6xVYHYlejb/iQ/ESuITILnCYBjMHv7E8WlDE+7XSY
	 ZEB0Nhnh8T1CJyzSiwgbTcs9r2i89D72khHr4kxoTWlbf4ySSzwBjQdntKJnPniihK
	 Ly8/IK5TSV6FPMI+/bm7L8mPI25nhgYIy/IFOlAbDR//SPESWcS4yrtD+FvU/Yf/Xj
	 /DaEpY6qSIWKQ==
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 01 Dec 2026 11:46:07 +0100
Subject: [PATCH] proc: fix data-race in proc_invalidate_siblings_dcache()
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
Message-Id: <20261201-work-procfs-kcsan_siblings-v1-1-5b6de990d05d@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1XMywrCMBCF4VcpszalyaKoryIiyWTSjpWkZOoFS
 t/dxK5c/ofDt4JQZhI4NytkerFwiiX0oQEcbRxIsS8NpjO9Np1W75QnNeeEQdSEYuNN2D04DqL
 cyXuPxz6gRSjAnCnw54dfrnvL090JlyrWh7NCymUbcaxTtdvdbv/ttj5h2744zgTGsAAAAA==
X-Change-ID: 20261201-work-procfs-kcsan_siblings-b9dddc86fcac
To: linux-fsdevel@vger.kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, 
 syzbot+c477bc599c896b5de237@syzkaller.appspotmail.com, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=3002; i=brauner@kernel.org;
 h=from:subject:message-id; bh=gC9UxiEwBv/LH/jBK9TJzxwPRkeVY5GbbeUXehrEUX0=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzLZ3a62HbWFd3MOz8Weuk254Z1+X21Oc32e3Y6Wbw/
 fCi8mNrOkpZGMS4GGTFFFkc2k3C5ZbzVGw2ytSAmcPKBDKEgYtTACaSdI7hnyLHDTZO7fV9Lp4u
 OxjvVIe9KRBhP7xUObxjRSLr76tzvRj+B656fCSZk11X/kr0J5OJ96N19GaVpJi/sL2+ovxxdvw
 7PgA=
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

proc_invalidate_siblings_dcache() reads the head of the sibling inode
list without holding the list's lock while an inode on that list can be
evicted and removed from it at the same time:

  BUG: KCSAN: data-race in proc_invalidate_siblings_dcache / proc_pid_evict_inode

  write (marked) to 0xffff8881048a01d0 of 8 bytes by task 6951 on cpu 0:
   __hlist_del include/linux/list.h:1045 [inline]
   hlist_del_init_rcu include/linux/rculist.h:238 [inline]
   proc_pid_evict_inode+0x7c/0xd0 fs/proc/base.c:1918
   proc_evict_inode+0x45/0xa0 fs/proc/inode.c:41
   evict+0x301/0x570 fs/inode.c:829
   iput_final fs/inode.c:2036 [inline]
   iput+0x44f/0x5d0 fs/inode.c:2085
   dentry_unlink_inode+0x29a/0x2b0 fs/dcache.c:510
   dentry_kill+0x135/0x4f0 fs/dcache.c:857
   finish_dput+0x9f/0x1d0 fs/dcache.c:1032
   dput+0x43/0x50 fs/dcache.c:1073
   proc_invalidate_siblings_dcache+0x1e6/0x2c0 fs/proc/inode.c:143
   proc_flush_pid+0x1d/0x30 fs/proc/base.c:3457
   release_task+0xa0c/0xba0 kernel/exit.c:292
   exit_notify kernel/exit.c:781 [inline]
   do_exit+0xd64/0x1530 kernel/exit.c:992

  read to 0xffff8881048a01d0 of 8 bytes by task 5112 on cpu 1:
   proc_invalidate_siblings_dcache+0x2a/0x2c0 fs/proc/inode.c:114
   proc_flush_pid+0x1d/0x30 fs/proc/base.c:3457
   release_task+0xa0c/0xba0 kernel/exit.c:292
   wait_task_zombie kernel/exit.c:1285 [inline]
   wait_consider_task+0x1131/0x1630 kernel/exit.c:1512

  value changed: 0xffff8881071611b0 -> 0xffff88810718e530

That's benign. Proc inodes are freed after an RCU grace period, the
list entry is removed under the lock so a second hlist_del_init_rcu()
is a nop, and igrab() fails for an inode that is being evicted. But the
head is an RCU protected pointer that we read under rcu_read_lock(). So
read it with rcu_dereference() like hlist_for_each_entry_rcu() does.
That also gets rid of the sparse warning about assigning an __rcu
pointer to a plain one.

Reported-by: syzbot+c477bc599c896b5de237@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c477bc599c896b5de237
Fixes: 26dbc60f385f ("proc: Generalize proc_sys_prune_dcache into proc_prune_siblings_dcache")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/proc/inode.c b/fs/proc/inode.c
index 02aa3e5f8c930..7c402acad6692 100644
--- a/fs/proc/inode.c
+++ b/fs/proc/inode.c
@@ -115,7 +115,7 @@ void proc_invalidate_siblings_dcache(struct hlist_head *inodes, spinlock_t *lock
 	struct super_block *old_sb = NULL;
 
 	rcu_read_lock();
-	while ((node = hlist_first_rcu(inodes))) {
+	while ((node = rcu_dereference(hlist_first_rcu(inodes)))) {
 		struct proc_inode *ei = hlist_entry(node, struct proc_inode, sibling_inodes);
 		struct super_block *sb;
 		struct inode *inode;

---
base-commit: 9cf8c00eb41ff7cbedf3a3ee9ba77fd49d7dfb06
change-id: 20261201-work-procfs-kcsan_siblings-b9dddc86fcac

