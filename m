Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544981;
	b=JPsQ5ysSh8WUdQlOoMaLmIcIGwB8VYK+nwxQhiN9IiC4nNtQFzO/D1lex/vu5nTyo0Pr
	 zaN1umI+26m/MQaI8u1REq0G434f+8UqRFxcRYsH5lv2iynH7BmfnQkQQHwSH7I1fX3Xk
	 E0yBhonGqGvXdCzAvAL9o3oxL2fR5kxY37vfsdl11VZv1b2bK3yZCmgombJha0c8WRJvE
	 Q4mJc1Qgi3Rau1PW+jxd/YyhanHsbvfTlJ6C53KbJ8tydub/skTW/3zyqmfG0zaRpjpNR
	 mG8O0xKD84bvF+Y/uk/huVtywC346H9l1A6Bu3PPE1C+xaPHNI85+7bwTQ7uUjqsIKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544981;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=lJKos1vf8O8ioqoWo63OfnSeY+Xrr0/7SecXGZsFIAo=;
	b=1y4sCAqcuDxoZriKEI4TpI+vyaZLmc+sPZzpMA/UDmuY8eyEhFve/pAsSBNDFzOevQQh
	 Qv0PJGo/nO9/iR7ekJJagZfOkxOtQ5MV3/E+gz7Hsr9kslw/Kcm3nAi94tj6HINKRyRBS
	 d4I3ztDQM/TEYbvi38L7n6lUvoQvzCMLna547/OaFNNfu83nNoHp4WcfNLvMSPhzc04pk
	 h9WlfTs6gj/6tfO6r0Vp3bL6dLqfxfKxhfe723onXqyP8pJtlpQjSsD0R0Y3mlIpoEOs7
	 +VmcbGCtAp36Y3hCzDKefNAj9M5YPVbFScOtcp2sBhRf+EF4c7RK9Lx2e+bq7ER1QLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DYh7pJv3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D67606A321
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 08:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D67606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DYh7pJv3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796544979;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lJKos1vf8O8ioqoWo63OfnSeY+Xrr0/7SecXGZsFIAo=;
	b=DYh7pJv3gFiQA54w2SDOHa4DCbC0jovXOoyoKAoh1EOmvDdL5u+jdEDivG14WGZ4BtYCPv
	9bqAxuSi6EthnKqtWYBMcEwGxvEeDAt8t4lchglpoagqHPncdbSck/0Pnd2psMN5db2k0I
	TA+IsawR1KobjziF1EUb4+mD179uwW8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-177-nC5NQ4aJM9S0aR14O9kSAg-1; Sun,
 6 Dec 2026 08:16:14 +0000
X-MC-Unique: nC5NQ4aJM9S0aR14O9kSAg-1
X-Mimecast-MFC-AGG-ID: nC5NQ4aJM9S0aR14O9kSAg_1796544973
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CED3D180034C;
	Sun,  6 Dec 2026 08:16:12 +0000 (UTC)
Received: from snishika-thinkpadp16vgen1.tokyo.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8DD06180A330;
	Sun,  6 Dec 2026 08:16:10 +0000 (UTC)
From: Seiji Nishikawa <snishika@redhat.com>
To: Jan Kara <jack@suse.cz>
Cc: Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Seiji Nishikawa <snishika@redhat.com>,
	syzbot+181b8b439f5207144b16@syzkaller.appspotmail.com
Subject: [PATCH v2 1/3] inotify: do not expose a zero mask while replacing a watch
Date: Sun,  6 Dec 2026 17:15:56 +0900
Message-ID: <20261206081558.1952451-1-snishika@redhat.com>
In-Reply-To: <20261206080650.1945355-1-snishika@redhat.com>
References: <20261206080650.1945355-1-snishika@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

When inotify_add_watch() is called on an existing watch without
IN_MASK_ADD, inotify_update_existing_watch() first sets mark->mask to 0
and clears the inotify mark flags, and then sets the new bits. This is
done under mark->lock, but event delivery reads mask and flags without
that lock, in send_to_group(), fsnotify_iter_select_report_types(),
fsnotify_ignore_mask(), fsnotify_handle_inode_event() and
inotify_handle_inode_event().

So if an event comes in the middle of the update, a lockless reader of
mark->mask can see 0 and drop the event, even when both the old mask
and the new mask include the bit for that event. KCSAN reports this as
a data race:

==================================================================
BUG: KCSAN: data-race in __se_sys_inotify_add_watch / fsnotify_handle_inode_event

write to 0xffff88811afe9be0 of 4 bytes by task 3651 on cpu 0:
 inotify_update_existing_watch fs/notify/inotify/inotify_user.c:558 [inline]
 inotify_update_watch fs/notify/inotify/inotify_user.c:632 [inline]
 __do_sys_inotify_add_watch fs/notify/inotify/inotify_user.c:769 [inline]
 __se_sys_inotify_add_watch+0x2ea/0x720 fs/notify/inotify/inotify_user.c:717
 __x64_sys_inotify_add_watch+0x43/0x50 fs/notify/inotify/inotify_user.c:717
 x64_sys_call+0xa19/0x2550 arch/x86/include/generated/asm/syscalls_64.h:255
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x112/0x360 arch/x86/entry/syscall_64.c:84
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff88811afe9be0 of 4 bytes by task 3653 on cpu 1:
 fsnotify_handle_inode_event+0x18a/0x230 fs/notify/fsnotify.c:272
 fsnotify_handle_event fs/notify/fsnotify.c:330 [inline]
 send_to_group fs/notify/fsnotify.c:378 [inline]
 fsnotify+0x16ae/0x1860 fs/notify/fsnotify.c:597
 __fsnotify_parent+0x2f8/0x3a0 fs/notify/fsnotify.c:241
 fsnotify_parent include/linux/fsnotify.h:96 [inline]
 fsnotify_path include/linux/fsnotify.h:113 [inline]
 fsnotify_file include/linux/fsnotify.h:127 [inline]
 fsnotify_close include/linux/fsnotify.h:461 [inline]
 __fput+0x1e2/0x630 fs/file_table.c:498
 fput_close_sync+0xad/0x190 fs/file_table.c:617
 __do_sys_close fs/open.c:1560 [inline]
 __se_sys_close fs/open.c:1545 [inline]
 __x64_sys_close+0x55/0xf0 fs/open.c:1545
 x64_sys_call+0x812/0x2550 arch/x86/include/generated/asm/syscalls_64.h:4
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x112/0x360 arch/x86/entry/syscall_64.c:84
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

value changed: 0x00002018 -> 0x00000000

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 3653 Comm: syz-executor126 Not tainted syzkaller #0 PREEMPT(lazy)
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 07/24/2026
==================================================================

The old value 0x00002018 in the report is FS_UNMOUNT |
FS_CLOSE_NOWRITE | FS_CLOSE_WRITE. The syzbot reproducer has one thread
that calls inotify_add_watch() on a regular file in a loop, always with
IN_CLOSE_WRITE | IN_CLOSE_NOWRITE and without IN_MASK_ADD, and another
thread that opens and closes the same file. Calling inotify_add_watch()
again on a watched file with the same mask is allowed, and it returns
the same watch descriptor. But each such call still sets the mask to 0
first, as described above, so the mask changes from 0x2018 to 0 and
then back to 0x2018. The report shows the first thread (task 3651, in
inotify_add_watch()) setting the mask to 0 while the second thread
(task 3653, in close()) was reading it.

The same problem can happen to the IN_EXCL_UNLINK and IN_ONESHOT bits
in mark->flags.

To check that events are really dropped, the dropped events were counted
with bpftrace while the syzbot reproducer was running. The kernel is
v7.4-rc5 built with the syzbot config plus CONFIG_KPROBES,
CONFIG_KPROBE_EVENTS and CONFIG_FANOTIFY. The script counts the calls of
fsnotify_handle_inode_event() that return without calling
inotify_handle_inode_event(), that is, the events dropped there:

kprobe:fsnotify_handle_inode_event
/comm == "repro" || comm == "repro_add"/
{
	@calls = count();
	@pending[tid] = 1;
}

kprobe:inotify_handle_inode_event
/@pending[tid] == 1/
{
	@passed = count();
	@pending[tid] = 0;
}

kretprobe:fsnotify_handle_inode_event
/@pending[tid] == 1/
{
	@dropped = count();
	@pending[tid] = 0;
}

Without this patch, 2963 of 364184 events were dropped in 5 seconds with
the reproducer built as "repro":

@calls: 364184
@dropped: 2963
@passed: 361221

Without this patch, no events were dropped when IN_MASK_ADD was added to
the inotify_add_watch() call in the reproducer, built as "repro_add":

@calls: 446037
@dropped: 0
@passed: 446037

With this patch, no events were dropped with "repro", even without
IN_MASK_ADD:

@calls: 387785
@dropped: 0
@passed: 387785

Commit 38035c04f586 ("inotify: move control flags from mask to mark
flags") changed the call without IN_MASK_ADD to first clear the mask and
the inotify flags, and then OR in the new bits with the same code as the
IN_MASK_ADD case. The mask is cleared and set again under mark->lock,
but the lockless readers do not take that lock, so they can see the
zero mask after it is cleared and before the new bits are set, and
drop events.

Write the new mask and flags to the mark with one WRITE_ONCE() each, so
a lockless reader sees either the old value or the new value, never a
zero mask in between. Also use READ_ONCE() in the lockless readers on
the event delivery path, to pair with the WRITE_ONCE() and mark these
reads as intentionally lockless.

Fixes: 38035c04f586 ("inotify: move control flags from mask to mark flags")
Reported-by: syzbot+181b8b439f5207144b16@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=181b8b439f5207144b16
Cc: stable@vger.kernel.org
Signed-off-by: Seiji Nishikawa <snishika@redhat.com>
---
v2: test results redone on v7.4-rc5

 fs/notify/fsnotify.c                 | 10 +++++-----
 fs/notify/inotify/inotify_fsnotify.c |  2 +-
 fs/notify/inotify/inotify_user.c     | 17 +++++++++++++----
 include/linux/fsnotify_backend.h     |  4 ++--
 4 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/fs/notify/fsnotify.c b/fs/notify/fsnotify.c
index 7e2f330fd..4687ba54d 100644
--- a/fs/notify/fsnotify.c
+++ b/fs/notify/fsnotify.c
@@ -264,12 +264,12 @@ static int fsnotify_handle_inode_event(struct fsnotify_group *group,
 	if (WARN_ON_ONCE(!inode && !dir))
 		return 0;
 
-	if ((inode_mark->flags & FSNOTIFY_MARK_FLAG_EXCL_UNLINK) &&
+	if ((READ_ONCE(inode_mark->flags) & FSNOTIFY_MARK_FLAG_EXCL_UNLINK) &&
 	    path && d_unlinked(path->dentry))
 		return 0;
 
 	/* Check interest of this mark in case event was sent with two marks */
-	if (!(mask & inode_mark->mask & ALL_FSNOTIFY_EVENTS))
+	if (!(mask & READ_ONCE(inode_mark->mask) & ALL_FSNOTIFY_EVENTS))
 		return 0;
 
 	return ops->handle_inode_event(inode_mark, mask, inode, dir, name, cookie);
@@ -349,7 +349,7 @@ static int send_to_group(__u32 mask, const void *data, int data_type,
 	/* clear ignored on inode modification */
 	if (mask & FS_MODIFY) {
 		fsnotify_foreach_iter_mark_type(iter_info, mark, type) {
-			if (!(mark->flags &
+			if (!(READ_ONCE(mark->flags) &
 			      FSNOTIFY_MARK_FLAG_IGNORED_SURV_MODIFY))
 				mark->ignore_mask = 0;
 		}
@@ -358,7 +358,7 @@ static int send_to_group(__u32 mask, const void *data, int data_type,
 	/* Are any of the group marks interested in this event? */
 	fsnotify_foreach_iter_mark_type(iter_info, mark, type) {
 		group = mark->group;
-		marks_mask |= mark->mask;
+		marks_mask |= READ_ONCE(mark->mask);
 		marks_ignore_mask |=
 			fsnotify_effective_ignore_mask(mark, is_dir, type);
 	}
@@ -439,7 +439,7 @@ static bool fsnotify_iter_select_report_types(
 			 * But is *this mark* watching children?
 			 */
 			if (type == FSNOTIFY_ITER_TYPE_PARENT &&
-			    !(mark->mask & FS_EVENT_ON_CHILD) &&
+			    !(READ_ONCE(mark->mask) & FS_EVENT_ON_CHILD) &&
 			    !(fsnotify_ignore_mask(mark) & FS_EVENT_ON_CHILD))
 				continue;
 
diff --git a/fs/notify/inotify/inotify_fsnotify.c b/fs/notify/inotify/inotify_fsnotify.c
index 7c326ec2e..da506ef03 100644
--- a/fs/notify/inotify/inotify_fsnotify.c
+++ b/fs/notify/inotify/inotify_fsnotify.c
@@ -129,7 +129,7 @@ int inotify_handle_inode_event(struct fsnotify_mark *inode_mark, u32 mask,
 		fsnotify_destroy_event(group, fsn_event);
 	}
 
-	if (inode_mark->flags & FSNOTIFY_MARK_FLAG_IN_ONESHOT)
+	if (READ_ONCE(inode_mark->flags) & FSNOTIFY_MARK_FLAG_IN_ONESHOT)
 		fsnotify_destroy_mark(inode_mark, group);
 
 	return 0;
diff --git a/fs/notify/inotify/inotify_user.c b/fs/notify/inotify/inotify_user.c
index 5f19c24ec..98a13699e 100644
--- a/fs/notify/inotify/inotify_user.c
+++ b/fs/notify/inotify/inotify_user.c
@@ -554,12 +554,21 @@ static int inotify_update_existing_watch(struct fsnotify_group *group,
 	i_mark = container_of(fsn_mark, struct inotify_inode_mark, fsn_mark);
 
 	spin_lock(&fsn_mark->lock);
+	/*
+	 * Event delivery reads mask and flags without mark->lock, so update
+	 * each of them with a single store and never expose a partial value.
+	 */
 	if (replace) {
-		fsn_mark->mask = 0;
-		fsn_mark->flags &= ~INOTIFY_MARK_FLAGS;
+		WRITE_ONCE(fsn_mark->mask, inotify_arg_to_mask(inode, arg));
+		WRITE_ONCE(fsn_mark->flags,
+			   (fsn_mark->flags & ~INOTIFY_MARK_FLAGS) |
+			   inotify_arg_to_flags(arg));
+	} else {
+		WRITE_ONCE(fsn_mark->mask,
+			   fsn_mark->mask | inotify_arg_to_mask(inode, arg));
+		WRITE_ONCE(fsn_mark->flags,
+			   fsn_mark->flags | inotify_arg_to_flags(arg));
 	}
-	fsn_mark->mask |= inotify_arg_to_mask(inode, arg);
-	fsn_mark->flags |= inotify_arg_to_flags(arg);
 	spin_unlock(&fsn_mark->lock);
 
 	fsnotify_recalc_mask(fsn_mark->connector);
diff --git a/include/linux/fsnotify_backend.h b/include/linux/fsnotify_backend.h
index a6d5c1a89..5f0b94bfd 100644
--- a/include/linux/fsnotify_backend.h
+++ b/include/linux/fsnotify_backend.h
@@ -802,7 +802,7 @@ static inline __u32 fsnotify_ignore_mask(struct fsnotify_mark *mark)
 	__u32 ignore_mask = mark->ignore_mask;
 
 	/* The event flags in ignore mask take effect */
-	if (mark->flags & FSNOTIFY_MARK_FLAG_HAS_IGNORE_FLAGS)
+	if (READ_ONCE(mark->flags) & FSNOTIFY_MARK_FLAG_HAS_IGNORE_FLAGS)
 		return ignore_mask;
 
 	/*
@@ -812,7 +812,7 @@ static inline __u32 fsnotify_ignore_mask(struct fsnotify_mark *mark)
 	 */
 	ignore_mask |= FS_ISDIR;
 	ignore_mask &= ~FS_EVENT_ON_CHILD;
-	ignore_mask |= mark->mask & FS_EVENT_ON_CHILD;
+	ignore_mask |= READ_ONCE(mark->mask) & FS_EVENT_ON_CHILD;
 
 	return ignore_mask;
 }
-- 
2.43.0

