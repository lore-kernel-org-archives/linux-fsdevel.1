Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028802;
	b=dJ2nqxSKa91Sc2MEvKpFkd266YjASGdsJYGkIRjuhus2Ia7yLVz+uvNcp4xJry0Z9QHZ
	 e2ydorsV2n9kScb4DTy6zsX1UR+z1eTRKh5Wg1qY7/RMzTRz6L9mWZH4EeSrm0FLVcb7C
	 N3KyJvOLPVx4Eg7vcO1aJqq84OIqcOSkc6Js6X8qPsu8ku4sORYjj9VRyUIflzy8PMc0q
	 VO+o6JavOpranJ+5SuJ+84auZjivYwxP2A5JD2fjgFl0QWBCbBc9lZw2ikXCaACnTzWZ0
	 RXN0X5N/hzRQkKlu81oRLtxfieEYgzboytITaHUNf1Ve6HXMZ6751wos1JLqOYyGlgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028802;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=hQyRJo0aJy/xV+7AwHpRwaZ4CvFesMcO0ENZa4EvKjk=;
	b=C8R62BLaNa95KgXFl0RKODqKy6G0hA5k1knnHKrJoyvItVLoWssOJ2lHPolcKbADyw52
	 jPluVowT0g3CYPkSMMWtPjmcwk0j+dA4MJsxoHjG82/bTkxYG5gVE1B+raLUiHKMO+H3Z
	 WS+M8BosIjd97I+mQshDlyqW3cXEi6LPMO3B0e+HKoQ/4LDeNIhZXTSCWEjCrgYGkCm5i
	 zmuMzBCW+2lXuBgxn3yid3zPaDfzEMOjwb/oN3TIvnNjROcq9FXo45enPYEI+7L2OtCpS
	 S2FeuPM3A8unOx9BejspAQa2obuTHnW8KQxLv1f6HthLOhwbspwWSYisTXv4DUUO4lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201FC606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 12:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-58b2e1bbb7aso193604b6e.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 04:26:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028801; x=1798633601;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQyRJo0aJy/xV+7AwHpRwaZ4CvFesMcO0ENZa4EvKjk=;
        b=dI/yCq3UT/b2rLErTrpamEHSeZvr8hRRQlL3LX06imWoi0o2iqCKnxYRcI3AgkRQ82
         61zICLNAYGBmKlHNHr2ji8lJOZGLcAFgEgPfpGhQeuwVHzrbqGDOgRuuCvq3uO6o7Hwh
         u/elTDZzspRPr5Cnu0L1JVOnbAYITG2AlxpzSY0G8x9aghj6A6fnex/RcdxZcXfgF3L9
         VpWgvcW2yAeLAZczbqVjIehB1AMzeX+Cc5gollkHS+yX4zjuMMZZK7W5izvis/Azr9Zf
         7WuEp3DE+K2dHOfKSOzMCN1dcpdE9vDy92oIb2tuQOuMNtvqt7u9NzviMvp3/kll0EoO
         ohYA==
X-Forwarded-Encrypted: i=1; AL+hErEIGpnOahVBqkwg7VKsfoYKyNScpVQuzG6qtszsdhabdR6dSRd/GeJsy3j10KjmtpH9KmL+9VgEV6N5b7T1@vger.kernel.org
X-Gm-Message-State: AB4q+uFifK69niK9vwps1du8PNlQYosMY9rwWnEG3yAw4rJgS/3pF1SS
	QJkggMMah6P5VU42L0iWU3UxBsiyquDw/bZIBeOE9UZ0fhIjAM7ZUmLpF5NJ5He2hWtrcNzzPpo
	K5kCnpKZH9Mb2ToQkue+hBcRdDqGPWzBnYtrceoLkbJ04aQ0Ttn2NJNco76E=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1308:b0:53f:4cb6:cda8 with SMTP id
 5614622812f47-589a2728c8dmr4106928b6e.23.1798028801136; Wed, 23 Dec 2026
 04:26:41 -0800 (PST)
Date: Wed, 23 Dec 2026 04:26:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2bbe01.17e21be8.380889.04b4.GAE@google.com>
Subject: [syzbot] [hfs?] INFO: task hung in hfsplus_block_allocate
From: syzbot <syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com>
To: frank.li@vivo.com, glaubitz@physik.fu-berlin.de, hch@lst.de, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=17a5e365580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=47126b6a01ed255b
dashboard link: https://syzkaller.appspot.com/bug?extid=0bd31fddddb14dd36714
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=13d86a87580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1300a7b5580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e29fe4de324b/disk-204d9a62.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/1f7973c7e236/vmlinux-204d9a62.xz
kernel image: https://storage.googleapis.com/syzbot-assets/7ae3360be922/bzImage-204d9a62.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/c7eb82bae993/mount_0.gz

The issue was bisected by AI to:

commit 34ee5f8c2198db9585da6c181c50869d2eb43c3a
Author: Viacheslav Dubeyko <slava@dubeyko.com>
Date:   Mon Sep 14 23:39:37 2026 +0000

    hfsplus: take the bitmap page lock for allocate/free

reasoning:      https://syzkaller.appspot.com/ai_job?id=86514ba5-b409-4e43-b855-7beed274368b

AI-generated root cause summary:
A crafted HFS+ catalog file record with cnid == HFSPLUS_ALLOC_CNID (6) is
exposed to userspace because hfsplus_lookup() passes entry.file.id directly to
hfsplus_iget() without checking cnid >= HFSPLUS_FIRSTUSER_CNID. Because
hfsplus_system_read_inode() sets inode->i_mode = S_IFREG while leaving
inode->i_op as &empty_iops (setattr == NULL), path-based truncate() succeeds via
simple_setattr() -> truncate_setsize() and enlarges
sbi->alloc_file.inode->i_size without updating hip->fs_blocks or
hip->alloc_blocks. When writeback subsequently runs on a dirty folio 0 of
alloc_file.inode that has unmapped trailing buffers (when the original i_size <
PAGE_SIZE), __block_write_full_folio() calls hfsplus_get_block(alloc_file.inode,
hip->fs_blocks, bh, 1). Because hfsplus_get_block() checks iblock >=
hip->fs_blocks and invokes hfsplus_file_extend() before switching on
inode->i_ino to reject HFSPLUS_ALLOC_CNID, it calls hfsplus_block_allocate(),
where read_mapping_page() returns the already-uptodate locked folio 0 without
waiting and lock_page() permanently self-deadlocks waiting on the PG_locked bit
held by the same kworker thread.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=0bd31fddddb14dd36714

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 34ee5f8c2198 ("hfsplus: take the bitmap page lock for allocate/free")

INFO: task kworker/u8:3:55 blocked in I/O wait for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:kworker/u8:3    state:D stack:22976 pid:55    tgid:55    ppid:2      task_flags:0x4208060 flags:0x00080000
Workqueue: events_dfl_long delayed_sync_fs
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_timeout+0xc0/0x2c0 kernel/time/sleep_timeout.c:75
 io_schedule_timeout+0x88/0xe0 kernel/sched/core.c:8256
 folio_wait_bit_common_timeout+0x82c/0xcf0 mm/filemap.c:1332
 lock_page include/linux/pagemap.h:1188 [inline]
 hfsplus_block_allocate+0x1e4/0xfa0 fs/hfsplus/bitmap.c:42
 hfsplus_file_extend+0xb07/0x1d40 fs/hfsplus/extents.c:581
 hfsplus_get_block+0x58c/0x18a0 fs/hfsplus/extents.c:348
 __block_write_full_folio+0x32e/0xdb0 fs/buffer.c:1783
 mpage_write_folio fs/mpage.c:640 [inline]
 __mpage_writepages+0xc3f/0x2000 fs/mpage.c:686
 do_writepages+0x39a/0x640 mm/page-writeback.c:2569
 filemap_writeback mm/filemap.c:391 [inline]
 filemap_fdatawrite_range mm/filemap.c:416 [inline]
 filemap_write_and_wait_range+0x338/0x3f0 mm/filemap.c:688
 filemap_write_and_wait include/linux/pagemap.h:58 [inline]
 hfsplus_sync_fs+0x21b/0x430 fs/hfsplus/super.c:322
 delayed_sync_fs+0x98/0xf0 fs/hfsplus/super.c:349
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
INFO: task kworker/u8:12:1517 blocked in I/O wait for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:kworker/u8:12   state:D stack:24392 pid:1517  tgid:1517  ppid:2      task_flags:0x4208060 flags:0x00080000
Workqueue: writeback wb_workfn (flush-7:0)
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_timeout+0xc0/0x2c0 kernel/time/sleep_timeout.c:75
 io_schedule_timeout+0x88/0xe0 kernel/sched/core.c:8256
 folio_wait_bit_common_timeout+0x82c/0xcf0 mm/filemap.c:1332
 folio_lock include/linux/pagemap.h:1167 [inline]
 writeback_get_folio mm/page-writeback.c:2433 [inline]
 writeback_iter+0x94d/0x1320 mm/page-writeback.c:2527
 __mpage_writepages+0x11e/0x2000 fs/mpage.c:675
 do_writepages+0x39a/0x640 mm/page-writeback.c:2569
 __writeback_single_inode+0x13f/0x1460 fs/fs-writeback.c:1896
 writeback_sb_inodes+0x9db/0x1aa0 fs/fs-writeback.c:2228
 __writeback_inodes_wb+0x114/0x250 fs/fs-writeback.c:2304
 wb_writeback+0x42f/0xad0 fs/fs-writeback.c:2415
 wb_check_old_data_flush fs/fs-writeback.c:2519 [inline]
 wb_do_writeback fs/fs-writeback.c:2598 [inline]
 wb_workfn+0xc98/0x10f0 fs/fs-writeback.c:2626
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Showing all locks held in the system:
locks held by khungtaskd/41: 1, on CPU#1:
 #0: ffffffff8f7c0c80 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffffffff8f7c0c80 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffffffff8f7c0c80 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks+0x2e/0x180 kernel/locking/lockdep.c:6871
locks held by kworker/u8:3/55: 4, last CPU#0:
 #0: ffff88801bcab940 ((wq_completion)events_dfl_long){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcab940 ((wq_completion)events_dfl_long){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcab940 ((wq_completion)events_dfl_long){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcab940 ((wq_completion)events_dfl_long){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000121fc40 ((work_completion)(&(&sbi->sync_work)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000121fc40 ((work_completion)(&(&sbi->sync_work)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000121fc40 ((work_completion)(&(&sbi->sync_work)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000121fc40 ((work_completion)(&(&sbi->sync_work)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff888038d0b8f8 (alloc_file_extents_lock){+.+.}-{4:4}, at: hfsplus_file_extend+0x20e/0x1d40 fs/hfsplus/extents.c:570
 #3: ffff8880234088f8 (&sbi->alloc_mutex){+.+.}-{4:4}, at: hfsplus_block_allocate+0xaa/0xfa0 fs/hfsplus/bitmap.c:35
locks held by kworker/u8:12/1517: 3, last CPU#0:
 #0: ffff88801d39b140 ((wq_completion)writeback){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801d39b140 ((wq_completion)writeback){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801d39b140 ((wq_completion)writeback){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801d39b140 ((wq_completion)writeback){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc900074efc40 ((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc900074efc40 ((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc900074efc40 ((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc900074efc40 ((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff8880226b40f8 (&type->s_umount_key#46){.+.+}-{4:4}, at: super_trylock_shared+0x23/0xf0 fs/super.c:745
locks held by getty/5372: 2, last CPU#0:
 #0: ffff888031e860a0 (&tty->ldisc_sem){++++}-{0:0}, at: tty_ldisc_ref_wait+0x25/0x70 drivers/tty/tty_ldisc.c:243
 #1: ffffc900044ab2e0 (&ldata->atomic_read_lock){+.+.}-{4:4}, at: n_tty_read+0x460/0x1360 drivers/tty/n_tty.c:2211

=============================================

NMI backtrace for cpu 1
CPU: 1 UID: 0 PID: 41 Comm: khungtaskd Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 nmi_cpu_backtrace+0x274/0x2d0 lib/nmi_backtrace.c:123
 nmi_trigger_cpumask_backtrace+0x17d/0x390 lib/nmi_backtrace.c:66
 trigger_all_cpu_backtrace include/linux/nmi.h:164 [inline]
 __sys_info lib/sys_info.c:157 [inline]
 sys_info+0x13a/0x180 lib/sys_info.c:165
 check_hung_uninterruptible_tasks kernel/hung_task.c:374 [inline]
 watchdog+0x1073/0x10f0 kernel/hung_task.c:595
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
Sending NMI from CPU 1 to CPUs: 0
NMI backtrace for cpu 0
CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:pv_native_safe_halt+0xf/0x20 arch/x86/kernel/paravirt.c:64
Code: fb 7d 02 c3 cc cc cc cc cc cc cc 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 f3 0f 1e fa 66 90 0f 00 2d 83 bd 29 00 fb f4 <e9> 3c da 03 00 cc cc cc cc cc cc cc cc cc cc cc cc 90 90 90 90 90
RSP: 0018:ffffffff8f407ca0 EFLAGS: 00000242
RAX: 00000000001a5285 RBX: ffffffff819bc350 RCX: 8000000000000001
RDX: 0000000000000001 RSI: ffffffff8df157ea RDI: ffffffff8c2eccc0
RBP: ffffffff8f407d78 R08: ffff8880b84343db R09: 1ffff1101708687b
R10: dffffc0000000000 R11: ffffed101708687c R12: 0000000000000000
R13: 1ffffffff1e9edf0 R14: 1ffffffff1e80f9c R15: dffffc0000000000
FS:  0000000000000000(0000) GS:ffff888124246000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fb021529b70 CR3: 00000000321a6000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 arch_safe_halt arch/x86/kernel/process.c:767 [inline]
 default_idle+0x9/0x20 arch/x86/kernel/process.c:768
 default_idle_call+0x72/0xb0 kernel/sched/idle.c:122
 cpuidle_idle_call kernel/sched/idle.c:199 [inline]
 do_idle+0x2e0/0x540 kernel/sched/idle.c:355
 cpu_startup_entry+0x43/0x60 kernel/sched/idle.c:458
 rest_init+0x378/0x3a0 init/main.c:802
 start_kernel+0x392/0x3e0 init/main.c:1260
 x86_64_start_reservations+0x24/0x30 arch/x86/kernel/head64.c:307
 x86_64_start_kernel+0x137/0x1b0 arch/x86/kernel/head64.c:288
 common_startup_64+0x13e/0x157
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
