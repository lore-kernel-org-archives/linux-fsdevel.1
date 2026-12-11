Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006369;
	b=jzL+hKL2p+/jqKRgmiIMV3dWwIJuGY459KuRhXsBOLU461KZ2acrNVNpauaJFCilCr/M
	 hmkeQb14xpW4bPNwmOWPS6epRTt9wvkdjAfowvOF0IJc5RfncW2yDzfhQDaQz95JosO0L
	 wwEhkmDmU8FgR1u2RgYMG/trPRE1hSx8nyX8S0NokNwgIR0E3UyjzeVef4FllPT8ec2B9
	 4YCDh3wF8lf1B87krz4TJodtYq/3HVU6Z/TZP0WgEGtZjScYrp7on4CxnrHkSg3N2XUZn
	 imnHfEkXJTUeUqo13DwK13PAswyTtZXOGi/XLDlsD5wJMq680YhOdtutXNOyf+VqOCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006369;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=YkNg2/qJZnv/ocEoM79M8xgEbdsnTQgTgnc/yYpo8lg=;
	b=rqtPXlE539tZCuBt4Ppx5fym0+isJ+T/VBmV7f4kULOMVl96YSdyiaLss+vkq0u9QKSK
	 ADBRzErZciV/7rgzmtLb50f1Ze+7B2Ky4J2OKf/hOkipMbrHQCmBBaZFG1Z7ZC5MaAEm2
	 KLtYsmj29Oflx5TPB30TxSCrUNRngEfVtBBF0vSMim+/x2LQ9UFODgr4hnMBEjBjzfE/r
	 iLKatoAlrkSwn061kw/awb/0UqXuJKRLZ6+jCISm+8RwBBQl27QmhhHDG3BBIBwrOIWBQ
	 d4WgWjtRxQjTS8s5SZA9paJQoRRooRz7RzWnzYFg7LohS6WF9EZd6CvwuB28XBstKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FB3606A325
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 16:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52FB3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57289376805so1274274b6e.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 08:26:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006368; x=1797611168;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YkNg2/qJZnv/ocEoM79M8xgEbdsnTQgTgnc/yYpo8lg=;
        b=qkayApC2Dk4FKvILVsQTNlkpzZ+0W1OBZUccRiIbHAnvb3hz4DDk/bKfr+LZc9cv8W
         ugVbCGe9rcGotNkiW9XObW9ii1DNf3rzHUw6TEmMDgzNqIuXerOwcV10EtGAGueDuSr8
         drEhTY/xaNUXAMSYD/X2DtWPP6+e2J2CMRDKEAY21RFlkob7cdEcJtYw/4UuoFs/LgtJ
         R3vV5NIpcaqnppM6/k7foMSNKkYcdpy/UP7ENHV1dVG/7J0QuYth1SWdUvl64Kcm6JUg
         +TpKbiLUjKtgsusobh3H/gkhTYG2Mt0GQ5IshsH7HfkuuX/ss2S37CWdigFVIci7kf+A
         kFbg==
X-Forwarded-Encrypted: i=1; AL+hErFRbhsegGJRHtrWsNOLRX3Vyc4fMJwzUl/02S/tnIcu4ojMSU1E7Gc4dUw/9ihBSkbKO/Nv4U/zIWwdT1St@vger.kernel.org
X-Gm-Message-State: APuU4Z/gGAe+n2Urrf49Q/rzMDpezwBhujEaGF/Yd4VRjTUBwoaqa7+D
	IawL1gwOXM8Jh2LJzBruu5KNkzGXdsXhEdHzroHihokM2W6xvDHOyJYBkM/PPTM/o31K3JFpCmZ
	YFRPyo32Cc95DPK9wKN0RuoB2uW9kRuoM0izNbX1Nt0m48dJ3lADB4WmHPtU=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b90:b0:572:86f8:9e73 with SMTP id
 5614622812f47-57fc5e757d7mr3472752b6e.3.1797006368401; Fri, 11 Dec 2026
 08:26:08 -0800 (PST)
Date: Fri, 11 Dec 2026 08:26:08 -0800
In-Reply-To: <6b1a778b.ee6e6ada.34095d.0012.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1c2420.a1cee5ca.f58e.0029.GAE@google.com>
Subject: Re: [syzbot] [usb?] [fs?] possible deadlock in uvcg_color_matching_b_matrix_coefficients_store
From: syzbot <syzbot+bf0634f9baaa60c04f8e@syzkaller.appspotmail.com>
To: a.hindborg@kernel.org, andrzej.p@samsung.com, bigeasy@linutronix.de, 
	leitao@debian.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org, nab@linux-iscsi.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    b3b75d4f18c4 Merge tag 'kbuild-fixes-7.4-3' of git://git.k..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1111556d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=abbfde96b0c1bdc5
dashboard link: https://syzkaller.appspot.com/bug?extid=bf0634f9baaa60c04f8e
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: i386
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=155c9d6d580000

The issue was bisected by AI to:

commit 4bb8548df632187d5db50878e71804af5f7c51ad
Author: Andrzej Pietrasiewicz <andrzej.p@samsung.com>
Date:   Fri Dec 11 15:06:26 2015 +0000

    usb: gadget: f_tcm: add configfs support

reasoning:      https://syzkaller.appspot.com/ai_job?id=18379009-8afc-4aa3-b274-cf0d6ae04d7b

AI-generated root cause summary:
Lockdep detects a 5-lock circular dependency (&p->frag_sem ->
gadget_subsys.su_mutex -> func_lock -> tpg_instances_lock ->
&sb->s_type->i_mutex_key -> &p->frag_sem) spanning configfs attribute writes,
USB gadget function creation, and USB target TPG creation. In usbg_make_tpg()
(drivers/usb/gadget/function/f_tcm.c), configfs_depend_item_unlocked() is called
cross-subsystem while holding tpg_instances_lock, acquiring inode_lock() on the
configfs root directory in fs/configfs/dir.c, while configfs_mkdir() ->
function_make() -> try_get_usb_function_instance() -> tcm_alloc_inst() acquires
tpg_instances_lock under gadget_subsys.su_mutex and uvc_configfs attribute
stores acquire su_mutex under frag_sem. Because configfs_set_inode_lock_class()
(fs/configfs/inode.c) only assigns separate lockdep classes for default groups
(s_depth > 0), the configfs root inode shares the generic
&sb->s_type->i_mutex_key class with user-created directories (s_depth == -1)
locked during vfs_rmdir() -> configfs_rmdir(). This creates a lockdep
class-aliasing cycle even though the configfs root inode cannot be rmdir'd and
never nests su_mutex or frag_sem.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=bf0634f9baaa60c04f8e

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+bf0634f9baaa60c04f8e@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 4bb8548df632 ("usb: gadget: f_tcm: add configfs support")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor314/6130 is trying to acquire lock:
ffffffff9163e748 (gadget_subsys.su_mutex){+.+.}-{4:4}, at: uvcg_color_matching_b_matrix_coefficients_store+0x104/0x260 drivers/usb/gadget/function/uvc_configfs.c:3053

but task is already holding lock:
ffff888027d50570 (&p->frag_sem){++++}-{4:4}, at: flush_write_buffer fs/configfs/file.c:205 [inline]
ffff888027d50570 (&p->frag_sem){++++}-{4:4}, at: configfs_write_iter+0x218/0x4e0 fs/configfs/file.c:229

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #4 (&p->frag_sem){++++}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       down_write_killable+0x8e/0x240 kernel/locking/rwsem.c:1643
       configfs_rmdir+0x3fa/0x950 fs/configfs/dir.c:1543
       vfs_rmdir fs/namei.c:5533 [inline]
       vfs_rmdir+0x328/0x8e0 fs/namei.c:5506
       filename_rmdir+0x31a/0x610 fs/namei.c:5590
       __do_sys_rmdir fs/namei.c:5613 [inline]
       __se_sys_rmdir fs/namei.c:5610 [inline]
       __ia32_sys_rmdir+0x45/0x60 fs/namei.c:5610
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #3 (&sb->s_type->i_mutex_key#24){++++}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       down_write+0x86/0x1f0 kernel/locking/rwsem.c:1631
       inode_lock include/linux/fs.h:1029 [inline]
       configfs_depend_item_unlocked+0xf3/0x6a0 fs/configfs/dir.c:1268
       usbg_make_tpg+0x251/0x610 drivers/usb/gadget/function/f_tcm.c:1701
       target_fabric_make_tpg+0xab/0x8c0 drivers/target/target_core_fabric_configfs.c:947
       configfs_mkdir+0x525/0xd40 fs/configfs/dir.c:1369
       vfs_mkdir+0x36d/0x8a0 fs/namei.c:5428
       filename_mkdirat+0x4c4/0x630 fs/namei.c:5461
       __do_sys_mkdir fs/namei.c:5488 [inline]
       __se_sys_mkdir fs/namei.c:5485 [inline]
       __ia32_sys_mkdir+0x6a/0x90 fs/namei.c:5485
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #2 (tpg_instances_lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       tcm_alloc_inst+0x5f/0x1e0 drivers/usb/gadget/function/f_tcm.c:2696
       try_get_usb_function_instance+0x136/0x1f0 drivers/usb/gadget/functions.c:28
       usb_get_function_instance+0x16/0x70 drivers/usb/gadget/functions.c:44
       function_make+0x18c/0x3f0 drivers/usb/gadget/configfs.c:626
       configfs_mkdir+0x525/0xd40 fs/configfs/dir.c:1369
       vfs_mkdir+0x36d/0x8a0 fs/namei.c:5428
       filename_mkdirat+0x4c4/0x630 fs/namei.c:5461
       __do_sys_mkdir fs/namei.c:5488 [inline]
       __se_sys_mkdir fs/namei.c:5485 [inline]
       __ia32_sys_mkdir+0x6a/0x90 fs/namei.c:5485
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #1 (func_lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       try_get_usb_function_instance+0x26/0x1f0 drivers/usb/gadget/functions.c:18
       usb_get_function_instance+0x16/0x70 drivers/usb/gadget/functions.c:44
       function_make+0x18c/0x3f0 drivers/usb/gadget/configfs.c:626
       configfs_mkdir+0x525/0xd40 fs/configfs/dir.c:1369
       vfs_mkdir+0x36d/0x8a0 fs/namei.c:5428
       filename_mkdirat+0x4c4/0x630 fs/namei.c:5461
       __do_sys_mkdir fs/namei.c:5488 [inline]
       __se_sys_mkdir fs/namei.c:5485 [inline]
       __ia32_sys_mkdir+0x6a/0x90 fs/namei.c:5485
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #0 (gadget_subsys.su_mutex){+.+.}-{4:4}:
       check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       uvcg_color_matching_b_matrix_coefficients_store+0x104/0x260 drivers/usb/gadget/function/uvc_configfs.c:3053
       flush_write_buffer fs/configfs/file.c:207 [inline]
       configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
       new_sync_write fs/read_write.c:575 [inline]
       vfs_write+0x6af/0x1040 fs/read_write.c:667
       ksys_write+0x12a/0x250 fs/read_write.c:719
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

other info that might help us debug this:

Chain exists of:
  gadget_subsys.su_mutex --> &sb->s_type->i_mutex_key#24 --> &p->frag_sem

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(&p->frag_sem);
                               lock(&sb->s_type->i_mutex_key#24);
                               lock(&p->frag_sem);
  lock(gadget_subsys.su_mutex);

 *** DEADLOCK ***

locks held by syz-executor314/6130: 3, on CPU#1:
 #0: ffff888023c30478 (sb_writers#12){.+.+}-{0:0}, at: ksys_write+0x12a/0x250 fs/read_write.c:719
 #1: ffff888014d5aa80 (&buffer->mutex){+.+.}-{4:4}, at: configfs_write_iter+0x76/0x4e0 fs/configfs/file.c:226
 #2: ffff888027d50570 (&p->frag_sem){++++}-{4:4}, at: flush_write_buffer fs/configfs/file.c:205 [inline]
 #2: ffff888027d50570 (&p->frag_sem){++++}-{4:4}, at: configfs_write_iter+0x218/0x4e0 fs/configfs/file.c:229

stack backtrace:
CPU: 1 UID: 0 PID: 6130 Comm: syz-executor314 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_circular_bug.cold+0x178/0x1be kernel/locking/lockdep.c:2087
 check_noncircular+0x146/0x160 kernel/locking/lockdep.c:2219
 check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
 lock_acquire kernel/locking/lockdep.c:5942 [inline]
 lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
 uvcg_color_matching_b_matrix_coefficients_store+0x104/0x260 drivers/usb/gadget/function/uvc_configfs.c:3053
 flush_write_buffer fs/configfs/file.c:207 [inline]
 configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:667
 ksys_write+0x12a/0x250 fs/read_write.c:719
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e
RIP: 0023:0xf7edffbc
Code: d2 74 05 c1 e8 0c 89 02 8b 5d fc 31 c0 c9 c3 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 0f 1f 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 2e 8d b4 26 00 00 00 00 8d b4 26 00 00 00 00 58 b8
RSP: 002b:00000000ff917c30 EFLAGS: 00000246 ORIG_RAX: 0000000000000004
RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 00000000f7f5479c
RDX: 0000000000000002 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
 </TASK>
----------------
Code disassembly (best guess):
   0:	d2 74 05 c1          	shlb   %cl,-0x3f(%rbp,%rax,1)
   4:	e8 0c 89 02 8b       	call   0x8b028915
   9:	5d                   	pop    %rbp
   a:	fc                   	cld
   b:	31 c0                	xor    %eax,%eax
   d:	c9                   	leave
   e:	c3                   	ret
   f:	90                   	nop
  10:	90                   	nop
  11:	90                   	nop
  12:	90                   	nop
  13:	90                   	nop
  14:	90                   	nop
  15:	90                   	nop
  16:	90                   	nop
  17:	90                   	nop
  18:	90                   	nop
  19:	90                   	nop
  1a:	90                   	nop
  1b:	90                   	nop
  1c:	90                   	nop
  1d:	90                   	nop
  1e:	0f 1f 00             	nopl   (%rax)
  21:	51                   	push   %rcx
  22:	52                   	push   %rdx
  23:	55                   	push   %rbp
  24:	89 e5                	mov    %esp,%ebp
  26:	0f 34                	sysenter
  28:	cd 80                	int    $0x80
* 2a:	5d                   	pop    %rbp <-- trapping instruction
  2b:	5a                   	pop    %rdx
  2c:	59                   	pop    %rcx
  2d:	c3                   	ret
  2e:	90                   	nop
  2f:	2e 8d b4 26 00 00 00 	cs lea 0x0(%rsi,%riz,1),%esi
  36:	00
  37:	8d b4 26 00 00 00 00 	lea    0x0(%rsi,%riz,1),%esi
  3e:	58                   	pop    %rax
  3f:	b8                   	.byte 0xb8
