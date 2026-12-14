Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273354;
	b=dbnwpJ6w9Eur0tyRTq1W44tvSrVTBwJEkipPEIIyKI7agZowdlwD0aVX1hNMmQI5h9Te
	 vRJvjN/g/hqv/BNxGsXgnheP3/GzwyAcyVzC3qtEg30BCALLMNn05Mdaiva1qWyUfjtw7
	 ELCPdixs3iRbiv05EGYunM29ERZQrR+zw15W4vYVtFNHD3861IW5CfkQxgBAigPifqoEU
	 +hUIONgc6EDxy7plcDmSOn5C1GIpeXGOAh0DlmjqQna+qqYFMd9Ef6WtfLvM0FSF2UgOt
	 eDzk2pri8wuINn9ugdwhzwQJMu1xYEq/xQY2kndxCfKcDghw4yb9bzOVhCok+OdrDvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273354;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=zh2iHkJsa6dnvMsuBLdXfwpNQa4FSLZQ0eZozFcxkjE=;
	b=TUm4WAhlybU1KCaLnLYlY5sBZXam8s/1hxlO72VGu3rQssTC4zKEPPCrBEx4lq1hA/25
	 4aZ+DW6q0TNTmQtm5iZcFqEgwu/nY6oy9Vh20xETBT8fejV7i3OWqCMuXPJ+/LAMr/3Zw
	 im1XEMAGT9OLzD7ZzFbXrGSQbFH3zawmTx7WEMpCkWrbXEa5iSJPg8goNG/KRFLVPxeD7
	 u/Pj4+J5VBcJcTrjgD/hoxzYmp4qN71Qk7UNb/ROzq5qS4nrIcLKgq6CHuKweB9I0XN7t
	 fJTHDrMQILwdw0kqmct2GiS3wCoXaLkZWBGS+xRO0TXD1mwi1N/+boTGFz3XzQQGvJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611BE606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 18:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-84c4dce8182so4326289a34.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:35:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273353; x=1797878153;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zh2iHkJsa6dnvMsuBLdXfwpNQa4FSLZQ0eZozFcxkjE=;
        b=KGdOmrQKx5YLhzbiCDuWNUVZFmTge4ZbgE4Rtm18oyraxcPKsQgwEmhv5fMd4n3zk+
         DTQuA9O2797yzaj2X5w9z/QxGj2qXFevQ41Q1EWCi6vJsCRicZ9+s6dqTdYZdlGH4bTI
         mqqdfbIiezhKPn8wtf62HSDC6Xh02865z4Su+c2Du4Mw/ho/Y5GPgnjW+4FnzuYzoTkj
         KVf3z3ppiujiAXwrC+0khZ3Dv2yhxfI1FMHbGR4ggF48X9nz3o2TCCQ4OztmLRKKuMA+
         CLOpk3diRAZ7p03jkV2C8UOTiMPQVad5qni/Tm9ccEWuW8NeUmmx58rZcm0MFxghqEFS
         +z3w==
X-Forwarded-Encrypted: i=1; AL+hErGwo6fFy/c5VXD+cExYvgHom2V8WxXR/O2i5OjPFgoibuTVSlR3osDJFtIhDRq5dWnTdD43PpDdQh03g5Na@vger.kernel.org
X-Gm-Message-State: APuU4Z9xzEMlobAgdD1zESi6HjboYOg46q2CAnugwIq+NyrOc+eUaU4i
	Lct8VMM1fjFFZjvqQGW/DplkDXhfozFCGEtuDT6ZbWEaIRKDZf8gprOAvVuOdRTHJHtC/UysXqw
	ifbltOGEfp4MLlTQF1cnZl/iq+y+AVU49YnYt4vTDBKFVDAZZdpyjObwWTs4=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a4a:ee0f:0:b0:71a:e7ba:8ae8 with SMTP id
 006d021491bc7-71c5fa11a1dmr6685800eaf.1.1797273353506; Mon, 14 Dec 2026
 10:35:53 -0800 (PST)
Date: Mon, 14 Dec 2026 10:35:53 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b203709.a1cee5ca.f58e.01f8.GAE@google.com>
Subject: [syzbot] [fs?] possible deadlock in uvcg_color_matching_b_transfer_characteristics_show
From: syzbot <syzbot+d1b161ed093f317301cd@syzkaller.appspotmail.com>
To: a.hindborg@kernel.org, k.opasiak@samsung.com, leitao@debian.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nab@linux-iscsi.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=15123d6d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=d1b161ed093f317301cd
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16bea9bb580000

The issue was bisected by AI to:

commit d79d75b5c5182fd94225996db71e06f9cbc7faed
Author: Krzysztof Opasiak <k.opasiak@samsung.com>
Date:   Fri Dec 11 15:06:12 2015 +0000

    fs: configfs: Add unlocked version of configfs_depend_item()

reasoning:      https://syzkaller.appspot.com/ai_job?id=53526fbf-acc6-43b2-8859-1947674ebacd

AI-generated root cause summary:
Lockdep reports a false-positive circular locking dependency because configfs
does not assign a distinct lockdep class to the configfs root inode
(configfs_root), causing it to share the default superblock
&sb->s_type->i_mutex_key class with removable non-default configfs directories.
As a result, lockdep conflates configfs_depend_item_unlocked() locking
configfs_root->i_rwsem (under tpg_instances_lock -> func_lock ->
gadget_subsys.su_mutex) with vfs_rmdir()/configfs_rmdir() locking a removable
directory's i_rwsem before acquiring frag->frag_sem, forming a spurious cycle
with uvc_configfs attribute show() taking gadget_subsys.su_mutex under
frag->frag_sem.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=d1b161ed093f317301cd

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+d1b161ed093f317301cd@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d79d75b5c518 ("fs: configfs: Add unlocked version of configfs_depend_item()")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor904/5074 is trying to acquire lock:
ffff80008a53ac28 (gadget_subsys.su_mutex){+.+.}-{4:4}, at: uvcg_color_matching_b_transfer_characteristics_show+0x54/0x120 drivers/usb/gadget/function/uvc_configfs.c:3052

but task is already holding lock:
ffff0000c38f7770 (&p->frag_sem){++++}-{4:4}, at: fill_read_buffer fs/configfs/file.c:66 [inline]
ffff0000c38f7770 (&p->frag_sem){++++}-{4:4}, at: configfs_read_iter+0x18c/0x508 fs/configfs/file.c:88

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #4 (&p->frag_sem){++++}-{4:4}:
       down_write_killable+0xb0/0x2d0 kernel/locking/rwsem.c:1643
       configfs_rmdir+0x350/0x6b8 fs/configfs/dir.c:1543
       vfs_rmdir+0x354/0x5e4 fs/namei.c:5533
       filename_rmdir+0x208/0x3fc fs/namei.c:5590
       __do_sys_unlinkat fs/namei.c:5765 [inline]
       __se_sys_unlinkat fs/namei.c:5758 [inline]
       __arm64_sys_unlinkat+0xcc/0x108 fs/namei.c:5758
       __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
       invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
       el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
       do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
       el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
       el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
       el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606

-> #3 (&sb->s_type->i_mutex_key#22){+.+.}-{4:4}:
       down_write+0xac/0x2a8 kernel/locking/rwsem.c:1631
       inode_lock include/linux/fs.h:1027 [inline]
       configfs_depend_item_unlocked+0x154/0x344 fs/configfs/dir.c:1268
       usbg_make_tpg+0x218/0x4a0 drivers/usb/gadget/function/f_tcm.c:1701
       target_fabric_make_tpg+0x98/0x518 drivers/target/target_core_fabric_configfs.c:947
       configfs_mkdir+0x374/0x7d4 fs/configfs/dir.c:1369
       vfs_mkdir+0x2ec/0x4cc fs/namei.c:5428
       filename_mkdirat+0x228/0x420 fs/namei.c:5461
       __do_sys_mkdirat fs/namei.c:5482 [inline]
       __se_sys_mkdirat fs/namei.c:5479 [inline]
       __arm64_sys_mkdirat+0x9c/0xc0 fs/namei.c:5479
       __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
       invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
       el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
       do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
       el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
       el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
       el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606

-> #2 (tpg_instances_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x164/0x10b8 kernel/locking/mutex.c:821
       mutex_lock_nested+0x24/0x30 kernel/locking/mutex.c:874
       tcm_alloc_inst+0x6c/0x190 drivers/usb/gadget/function/f_tcm.c:2696
       try_get_usb_function_instance+0xe4/0x164 drivers/usb/gadget/functions.c:28
       usb_get_function_instance+0x24/0xb0 drivers/usb/gadget/functions.c:44
       function_make+0x110/0x300 drivers/usb/gadget/configfs.c:626
       configfs_mkdir+0x374/0x7d4 fs/configfs/dir.c:1369
       vfs_mkdir+0x2ec/0x4cc fs/namei.c:5428
       filename_mkdirat+0x228/0x420 fs/namei.c:5461
       __do_sys_mkdirat fs/namei.c:5482 [inline]
       __se_sys_mkdirat fs/namei.c:5479 [inline]
       __arm64_sys_mkdirat+0x9c/0xc0 fs/namei.c:5479
       __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
       invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
       el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
       do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
       el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
       el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
       el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606

-> #1 (func_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x164/0x10b8 kernel/locking/mutex.c:821
       mutex_lock_nested+0x24/0x30 kernel/locking/mutex.c:874
       try_get_usb_function_instance+0x38/0x164 drivers/usb/gadget/functions.c:18
       usb_get_function_instance+0x24/0xb0 drivers/usb/gadget/functions.c:44
       function_make+0x110/0x300 drivers/usb/gadget/configfs.c:626
       configfs_mkdir+0x374/0x7d4 fs/configfs/dir.c:1369
       vfs_mkdir+0x2ec/0x4cc fs/namei.c:5428
       filename_mkdirat+0x228/0x420 fs/namei.c:5461
       __do_sys_mkdirat fs/namei.c:5482 [inline]
       __se_sys_mkdirat fs/namei.c:5479 [inline]
       __arm64_sys_mkdirat+0x9c/0xc0 fs/namei.c:5479
       __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
       invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
       el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
       do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
       el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
       el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
       el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606

-> #0 (gadget_subsys.su_mutex){+.+.}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x1660/0x2b08 kernel/locking/lockdep.c:5288
       lock_acquire+0x13c/0x320 kernel/locking/lockdep.c:5942
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x164/0x10b8 kernel/locking/mutex.c:821
       mutex_lock_nested+0x24/0x30 kernel/locking/mutex.c:874
       uvcg_color_matching_b_transfer_characteristics_show+0x54/0x120 drivers/usb/gadget/function/uvc_configfs.c:3052
       fill_read_buffer fs/configfs/file.c:68 [inline]
       configfs_read_iter+0x234/0x508 fs/configfs/file.c:88
       new_sync_read fs/read_write.c:473 [inline]
       vfs_read+0x498/0x8c8 fs/read_write.c:554
       ksys_read+0x12c/0x228 fs/read_write.c:696
       __do_sys_read fs/read_write.c:705 [inline]
       __se_sys_read fs/read_write.c:703 [inline]
       __arm64_sys_read+0x84/0x98 fs/read_write.c:703
       __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
       invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
       el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
       do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
       el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
       el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
       el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606

other info that might help us debug this:

Chain exists of:
  gadget_subsys.su_mutex --> &sb->s_type->i_mutex_key#22 --> &p->frag_sem

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(&p->frag_sem);
                               lock(&sb->s_type->i_mutex_key#22);
                               lock(&p->frag_sem);
  lock(gadget_subsys.su_mutex);

 *** DEADLOCK ***

locks held by syz-executor904/5074: 2, on CPU#0:
 #0: ffff0000d22c3280 (&buffer->mutex){+.+.}-{4:4}, at: configfs_read_iter+0x78/0x508 fs/configfs/file.c:86
 #1: ffff0000c38f7770 (&p->frag_sem){++++}-{4:4}, at: fill_read_buffer fs/configfs/file.c:66 [inline]
 #1: ffff0000c38f7770 (&p->frag_sem){++++}-{4:4}, at: configfs_read_iter+0x18c/0x508 fs/configfs/file.c:88

stack backtrace:
CPU: 0 UID: 0 PID: 5074 Comm: syz-executor904 Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
Call trace:
 show_stack+0x2c/0x3c arch/arm64/kernel/stacktrace.c:499 (C)
 __dump_stack+0x30/0x40 lib/dump_stack.c:94
 dump_stack_lvl+0xd8/0x12c lib/dump_stack.c:120
 dump_stack+0x1c/0x28 lib/dump_stack.c:129
 print_circular_bug+0x328/0x330 kernel/locking/lockdep.c:2087
 check_noncircular+0x158/0x174 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x1660/0x2b08 kernel/locking/lockdep.c:5288
 lock_acquire+0x13c/0x320 kernel/locking/lockdep.c:5942
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x164/0x10b8 kernel/locking/mutex.c:821
 mutex_lock_nested+0x24/0x30 kernel/locking/mutex.c:874
 uvcg_color_matching_b_transfer_characteristics_show+0x54/0x120 drivers/usb/gadget/function/uvc_configfs.c:3052
 fill_read_buffer fs/configfs/file.c:68 [inline]
 configfs_read_iter+0x234/0x508 fs/configfs/file.c:88
 new_sync_read fs/read_write.c:473 [inline]
 vfs_read+0x498/0x8c8 fs/read_write.c:554
 ksys_read+0x12c/0x228 fs/read_write.c:696
 __do_sys_read fs/read_write.c:705 [inline]
 __se_sys_read fs/read_write.c:703 [inline]
 __arm64_sys_read+0x84/0x98 fs/read_write.c:703
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606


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
