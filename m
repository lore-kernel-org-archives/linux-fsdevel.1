Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985304;
	b=RAINL24++fohKYuXZ8VyzpTwusFp82Fh7Q+yp5S+hwhUw0nOS5zwaS4dpUoOStBTMkD1
	 U4sIYjB47EFawPpuzjwgpTRxmgCPC9UXaMmswqqqxOEm0YcK+P/iz08rpGvggzKeZa+7N
	 yac6BV9yImBXjUq30YXWqPrBRK0JbwLoTF/Xj9Mt8zQJhbMUfLALv8tO5v0Y+OX10sNdb
	 eQzGYkt8+Su0RUVoBucbqElDj9KP7+Q4r9O/wYs6CXMRBrFAoz8/19JUDKN3eNDIyY8Yp
	 /cL1cNZ8WJuHp13gfIXcqOg3dmDhRHm7+xsLvG41j0W1xxsg4yHk0baTsoGQ4wdQ6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985304;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=kTTE+jPIuO45BOHCpFV2mhmVggfD4ggskkfMIUnKXNg=;
	b=ZRPbm9x+vyxfBM2EICkSdOFoDGytp46yq+er0gIQFeLbW4vvE1qfXuilNcGtNwbbfSxG
	 qRsYwUJnW8JtnpMhqYUJyX1Pf+fZcG/JS1ryRpvGEmkJRy+j6xQSkDNtm9yhnSUB5Pld7
	 HcKoBv/Rf9aVjhIjxgR1FqZdy/UIAWpYOSapU/tyXgCdSYq4e8Q6mkyVZDaNJDp0MgxhT
	 q3fXfVRnwZkBP8tF3IWPkwd9FwthhTn1WrE+1SFKGrjTfg2C29OM8ILCjfa18hl7BgHQI
	 Mj9sQ7JD+7lEdY/GQE/PTtyzisAOEvWhEo1GWKQVLD3rM6GELiI34Q1clF2lyaDKXqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEF7606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 00:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so404992b6e.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 16:21:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985303; x=1798590103;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kTTE+jPIuO45BOHCpFV2mhmVggfD4ggskkfMIUnKXNg=;
        b=UvkeXs+s70qlTjhkZXdCtTPC0iGAxBH60kUvwVl8BqTWjjrJ2CXfNCBXjsbIs7py8U
         v5apy6Nj0oSmIv/lf1tNCs8tutz50GaJHW1jrX4s/lhMNhjm8B2/cl3mAacdPnAqjKvP
         jLnTAmPfq0kbM4tMTVQBk8gkjwHXrc6QjHLGlCFgm8NJS4gZDAFRyZvS6BIKxU/5bToL
         fvyNuJiXr5nnyaB0gep3RHgxHkYMaslHyJVbja/7A4p+nyW4aTGI4lVetCE7sy4XqpZO
         NiBkU+3RUPDRj2tm7pI6CtWTE/Ll4jdx4D2h+Rx3GL3XNP/12e7I8UD8XNIS5nXz52if
         dgvg==
X-Forwarded-Encrypted: i=1; AL+hErGaYRGeLkQy+rODhhQP+5HJxCsuIDNg2Vvr6k4IFnm1DRoLXqAk0GsJ7lm6M42lqLDhXS09G+3LoVIJHr1P@vger.kernel.org
X-Gm-Message-State: AB4q+uEp022YmAW6Ccbi3A3WwR51J/l35QFTFE1t1AcMS0iHI+ZRQnFL
	hIOAuB0fD9YPwV3x73oUP8cA9bvxJcIrtdY2jt8KELtiykdSGuZoqaVRby2mH+fjQjCwljD1cgc
	94qErroaMsb4NIU7ZdNBIG9aG8/nTZf3fJMUgasjhl01LBEQ6baavaYOvgec=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b0c:b0:4f4:813c:6a21 with SMTP id
 5614622812f47-5899c4c01efmr3442371b6e.20.1797985302776; Tue, 22 Dec 2026
 16:21:42 -0800 (PST)
Date: Tue, 22 Dec 2026 16:21:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2b1416.649a30c8.2d8e6e.03ea.GAE@google.com>
Subject: [syzbot] [fs?] [usb?] possible deadlock in uvcg_color_matching_b_transfer_characteristics_store
From: syzbot <syzbot+3be564657884d102ff9d@syzkaller.appspotmail.com>
To: a.hindborg@kernel.org, andrzej.p@samsung.com, bigeasy@linutronix.de, 
	leitao@debian.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org, nab@linux-iscsi.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    1e61db4fe7c3 Merge tag 'i2c-fixes-7.4-rc8' of git://git.ke..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=10ea40ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b6d5187afb370826
dashboard link: https://syzkaller.appspot.com/bug?extid=3be564657884d102ff9d
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: i386

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-1e61db4f.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/dbf3a2bd30d3/vmlinux-1e61db4f.xz
kernel image: https://storage.googleapis.com/syzbot-assets/7b38fff3cd89/bzImage-1e61db4f.xz

The issue was bisected by AI to:

commit 4bb8548df632187d5db50878e71804af5f7c51ad
Author: Andrzej Pietrasiewicz <andrzej.p@samsung.com>
Date:   Fri Dec 11 15:06:26 2015 +0000

    usb: gadget: f_tcm: add configfs support

reasoning:      https://syzkaller.appspot.com/ai_job?id=5004f766-58f0-499a-9d6a-49665fe2febd

AI-generated root cause summary:
Lockdep reports a circular locking dependency caused by lock-class aliasing
between the configfs root inode's `i_rwsem` and removable configfs subdirectory
inodes (`&sb->s_type->i_mutex_key#25`), combined with `usbg_make_tpg()` calling
`configfs_depend_item_unlocked()` across subsystems while holding
`tpg_instances_lock`. In `tcm_alloc_inst()`, `tpg_instances_lock` is acquired
under `gadget_subsys.su_mutex` -> `func_lock` during `configfs_mkdir()`, while
in `usbg_make_tpg()` it is held across `configfs_depend_item_unlocked()`, which
locks the configfs root inode. Lockdep merges that root inode lock with
subdirectory `i_rwsem` locked in `vfs_rmdir()` -> `configfs_rmdir()` before
`frag_sem`, creating a cycle with `uvc_configfs` attribute stores acquiring
`gadget_subsys.su_mutex` under `frag_sem`. Because `d_inode(root)->i_rwsem` is
never held across `frag_sem` or `su_mutex` and cannot be targeted by
`vfs_rmdir()`, no real deadlock can occur without lockdep.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3be564657884d102ff9d

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3be564657884d102ff9d@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 4bb8548df632 ("usb: gadget: f_tcm: add configfs support")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L     
------------------------------------------------------
syz.6.3453/18050 is trying to acquire lock:
ffffffff9163f0c8 (gadget_subsys.su_mutex){+.+.}-{4:4}, at: uvcg_color_matching_b_transfer_characteristics_store+0x104/0x260 drivers/usb/gadget/function/uvc_configfs.c:3052

but task is already holding lock:
ffff888053544670 (&p->frag_sem){++++}-{4:4}, at: flush_write_buffer fs/configfs/file.c:205 [inline]
ffff888053544670 (&p->frag_sem){++++}-{4:4}, at: configfs_write_iter+0x218/0x4e0 fs/configfs/file.c:229

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #4 (&p->frag_sem){++++}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       down_write_killable+0x8e/0x240 kernel/locking/rwsem.c:1643
       configfs_rmdir+0x3fa/0x950 fs/configfs/dir.c:1543
       vfs_rmdir fs/namei.c:5544 [inline]
       vfs_rmdir+0x328/0x8e0 fs/namei.c:5517
       filename_rmdir+0x31a/0x610 fs/namei.c:5601
       __do_sys_unlinkat fs/namei.c:5776 [inline]
       __se_sys_unlinkat fs/namei.c:5769 [inline]
       __ia32_sys_unlinkat+0xf5/0x130 fs/namei.c:5769
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #3 (&sb->s_type->i_mutex_key#25){++++}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       down_write+0x86/0x1f0 kernel/locking/rwsem.c:1631
       inode_lock include/linux/fs.h:1029 [inline]
       configfs_depend_item_unlocked+0xf3/0x6a0 fs/configfs/dir.c:1268
       usbg_make_tpg+0x251/0x610 drivers/usb/gadget/function/f_tcm.c:1701
       target_fabric_make_tpg+0xab/0x8c0 drivers/target/target_core_fabric_configfs.c:947
       configfs_mkdir+0x525/0xd40 fs/configfs/dir.c:1369
       vfs_mkdir+0x36d/0x8a0 fs/namei.c:5439
       filename_mkdirat+0x4c4/0x630 fs/namei.c:5472
       __do_sys_mkdirat fs/namei.c:5493 [inline]
       __se_sys_mkdirat fs/namei.c:5490 [inline]
       __ia32_sys_mkdirat+0x88/0xc0 fs/namei.c:5490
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
       vfs_mkdir+0x36d/0x8a0 fs/namei.c:5439
       filename_mkdirat+0x4c4/0x630 fs/namei.c:5472
       __do_sys_mkdirat fs/namei.c:5493 [inline]
       __se_sys_mkdirat fs/namei.c:5490 [inline]
       __ia32_sys_mkdirat+0x88/0xc0 fs/namei.c:5490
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
       vfs_mkdir+0x36d/0x8a0 fs/namei.c:5439
       filename_mkdirat+0x4c4/0x630 fs/namei.c:5472
       __do_sys_mkdirat fs/namei.c:5493 [inline]
       __se_sys_mkdirat fs/namei.c:5490 [inline]
       __ia32_sys_mkdirat+0x88/0xc0 fs/namei.c:5490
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
       uvcg_color_matching_b_transfer_characteristics_store+0x104/0x260 drivers/usb/gadget/function/uvc_configfs.c:3052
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
  gadget_subsys.su_mutex --> &sb->s_type->i_mutex_key#25 --> &p->frag_sem

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(&p->frag_sem);
                               lock(&sb->s_type->i_mutex_key#25);
                               lock(&p->frag_sem);
  lock(gadget_subsys.su_mutex);

 *** DEADLOCK ***

locks held by syz.6.3453/18050: 4, on CPU#3:
 #0: ffff88802838b5f0 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x2aa/0x380 fs/file.c:1413
 #1: ffff888023f38478 (sb_writers#13){.+.+}-{0:0}, at: ksys_write+0x12a/0x250 fs/read_write.c:719
 #2: ffff8880150e7680 (&buffer->mutex){+.+.}-{4:4}, at: configfs_write_iter+0x76/0x4e0 fs/configfs/file.c:226
 #3: ffff888053544670 (&p->frag_sem){++++}-{4:4}, at: flush_write_buffer fs/configfs/file.c:205 [inline]
 #3: ffff888053544670 (&p->frag_sem){++++}-{4:4}, at: configfs_write_iter+0x218/0x4e0 fs/configfs/file.c:229

stack backtrace:
CPU: 3 UID: 0 PID: 18050 Comm: syz.6.3453 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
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
 uvcg_color_matching_b_transfer_characteristics_store+0x104/0x260 drivers/usb/gadget/function/uvc_configfs.c:3052
 flush_write_buffer fs/configfs/file.c:207 [inline]
 configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:667
 ksys_write+0x12a/0x250 fs/read_write.c:719
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e
RIP: 0023:0xf708efbc
Code: d2 74 05 c1 e8 0c 89 02 8b 5d fc 31 c0 c9 c3 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 0f 1f 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 2e 8d b4 26 00 00 00 00 8d b4 26 00 00 00 00 58 b8
RSP: 002b:00000000f547d50c EFLAGS: 00000292 ORIG_RAX: 0000000000000004
RAX: ffffffffffffffda RBX: 0000000000000007 RCX: 0000000080000240
RDX: 0000000000000030 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000292 R12: 0000000000000000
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
