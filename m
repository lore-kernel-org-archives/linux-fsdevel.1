Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896653;
	b=lfnXw+CixefpA+3XiUB3QuL+mO5h1GyCHm1VqKyG75xKlP0ywupbTM3jT4rUMn3gCrjU
	 M5cQF9GxJFf4Uon+58jQFrayOL/3A1jUIdI6pgONfR1Oiwfg09wsZtDUrQu6MFkbvWHvn
	 zMJYd6gKszByK0p2f0KJK9lg5DkPHK8CUrQRjN/HF4vIKhXXYfPqSyU4zxOJRRszSrSLi
	 sUV9qk0n5uwVNHMkUVCeYV2w3qyTHkW42/iy1b1GeYMOT9e66da4c6JqZLOKD3jOPDAuL
	 00lr3+MFggMQFhgB6FT9o30KGhXF0FMmmFHWgNl5dwPxY3DL2jNMJEV4R+nXNtRYLtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896653;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=R15+HVP3JnToer0MEuIdmwwiCty68t1c3Ne0I0VdvzI=;
	b=13MHYx8SawhuIlgJYDUBt3wrsw14fGNfOO8lDch0YfJJr9+1ZeJBdaE75fXalTRvhi/R
	 rB06mv7TyzJXdNQU/JSaUfBMXDkTrLnHSsRk6G4T69xXehC5PG3RQ1hOAlGfETLlg/Je3
	 TtUUq7AAY7IPzvc7uMF1WbfZFQYEO4Vm+bMPzjN5Q7NO6javgcm4/dLbo1XPPoORPQrnL
	 AEVjKIC2DDBQTzFoEGK0257hCxy9RMc5dXNIm2ZZX7vTNu1PNEjfp4W4CbxDjL8NXKWb+
	 bR7FwQSYzUHj80MUAhSboycmdSvLwgqI0RXfsQ4UfmLiJeZQNdKBbNjZa7JWwIdVfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89FB606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 09:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-51cddc2451aso762048b6e.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 01:57:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896652; x=1797501452;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R15+HVP3JnToer0MEuIdmwwiCty68t1c3Ne0I0VdvzI=;
        b=wO8aHOWoKFyWt/V6K7xdw0mjBJiAuCLOKELhyc70QkMypMu3mSalbiRZP5gIdAZm0x
         IT96tbcd1EgKdAkazz92oChorz5z8xvUn34gvWYEcven4yXcvPHfORBqfAgPl191AVaD
         /qAnnJeKJc+RzbJTfqT0eAqGebYUz2Bv7cbXkaqViUygWqs5b9+9OF8WsAhTEDpULX35
         1zjNpL0uTT4X8dtUducTNKcedpH8/xef1mmj6HZJlTSVCs6BdIaDggSDOd2s/aTPSwt/
         XdR0QImXM1MJ4nHpFw24HJJp0r1EK8Oo7tTA56YWo6pn9eLNPsAF2VozHbsOL1dq6mAl
         eeag==
X-Forwarded-Encrypted: i=1; AL+hErGe+HUr4HfEwoQcFj9E1m4hNTM2UuMQfulatogBJy0NBH7NPCsl6qSVLxyliQ+pGYA2Rgr24kLPb7yFex4m@vger.kernel.org
X-Gm-Message-State: APuU4Z96OgUmjmupG+Q6lW97qXWERgu2fxVQiZjWd7gAXOaUuu7C+8k7
	1L7IV6iQf9OpYxBrtFWzPqOx2FypAAvHuKdGAP86uj6kpOHUI8j8YCGvIB0DHkf4JjZbK7Hy8Cv
	9XtOPQ4Dymi7UgRv5lKq6+NZqT5ZJy6d6xRLpC4QfcVrCIJaY5mqBmgsAXs0=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3c47:b0:574:6f37:6727 with SMTP id
 5614622812f47-57f93b4bcd0mr5407287b6e.3.1796896651976; Thu, 10 Dec 2026
 01:57:31 -0800 (PST)
Date: Thu, 10 Dec 2026 01:57:31 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1a778b.ee6e6ada.34095d.0012.GAE@google.com>
Subject: [syzbot] [usb?] [fs?] possible deadlock in uvcg_color_matching_b_matrix_coefficients_store
From: syzbot <syzbot+bf0634f9baaa60c04f8e@syzkaller.appspotmail.com>
To: a.hindborg@kernel.org, andrzej.p@samsung.com, bigeasy@linutronix.de, 
	leitao@debian.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org, nab@linux-iscsi.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    b83b037f934e Merge branch 'ternary-nospec'
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/li=
nux.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=3D147d9bd5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3Dabbfde96b0c1bdc=
5
dashboard link: https://syzkaller.appspot.com/bug?extid=3Dbf0634f9baaa60c04=
f8e
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Deb=
ian) 2.44
userspace arch: i386

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98f=
ce4d0b21b/non_bootable_disk-b83b037f.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/9f8735eb1bd7/vmlinux-=
b83b037f.xz
kernel image: https://storage.googleapis.com/syzbot-assets/c1d71243de08/bzI=
mage-b83b037f.xz

The issue was bisected by AI to:

commit 4bb8548df632187d5db50878e71804af5f7c51ad
Author: Andrzej Pietrasiewicz <andrzej.p@samsung.com>
Date:   Fri Dec 11 15:06:26 2015 +0000

    usb: gadget: f_tcm: add configfs support

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D18379009-8afc-4aa=
3-b274-cf0d6ae04d7b

AI-generated root cause summary:
Lockdep detects a 5-lock circular dependency (&p->frag_sem ->
gadget_subsys.su_mutex -> func_lock -> tpg_instances_lock ->
&sb->s_type->i_mutex_key -> &p->frag_sem) spanning configfs attribute write=
s,
USB gadget function creation, and USB target TPG creation. In usbg_make_tpg=
()
(drivers/usb/gadget/function/f_tcm.c), configfs_depend_item_unlocked() is c=
alled
cross-subsystem while holding tpg_instances_lock, acquiring inode_lock() on=
 the
configfs root directory in fs/configfs/dir.c, while configfs_mkdir() ->
function_make() -> try_get_usb_function_instance() -> tcm_alloc_inst() acqu=
ires
tpg_instances_lock under gadget_subsys.su_mutex and uvc_configfs attribute
stores acquire su_mutex under frag_sem. Because configfs_set_inode_lock_cla=
ss()
(fs/configfs/inode.c) only assigns separate lockdep classes for default gro=
ups
(s_depth > 0), the configfs root inode shares the generic
&sb->s_type->i_mutex_key class with user-created directories (s_depth =3D=
=3D -1)
locked during vfs_rmdir() -> configfs_rmdir(). This creates a lockdep
class-aliasing cycle even though the configfs root inode cannot be rmdir'd =
and
never nests su_mutex or frag_sem.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3Dbf0634f9b=
aaa60c04f8e

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+bf0634f9baaa60c04f8e@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 4bb8548df632 ("usb: gadget: f_tcm: add configfs support")

Invalid ELF header magic: !=3D =7FELF
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L    =20
------------------------------------------------------
syz.4.1814/13542 is trying to acquire lock:
ffffffff9163e7c8 (gadget_subsys.su_mutex){+.+.}-{4:4}, at: uvcg_color_match=
ing_b_matrix_coefficients_store+0x104/0x260 drivers/usb/gadget/function/uvc=
_configfs.c:3053

but task is already holding lock:
ffff888026501070 (&p->frag_sem){++++}-{4:4}, at: flush_write_buffer fs/conf=
igfs/file.c:205 [inline]
ffff888026501070 (&p->frag_sem){++++}-{4:4}, at: configfs_write_iter+0x218/=
0x4e0 fs/configfs/file.c:229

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
       __do_sys_unlinkat fs/namei.c:5765 [inline]
       __se_sys_unlinkat fs/namei.c:5758 [inline]
       __ia32_sys_unlinkat+0xf5/0x130 fs/namei.c:5758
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
       target_fabric_make_tpg+0xab/0x8c0 drivers/target/target_core_fabric_=
configfs.c:947
       configfs_mkdir+0x525/0xd40 fs/configfs/dir.c:1369
       vfs_mkdir+0x36d/0x8a0 fs/namei.c:5428
       filename_mkdirat+0x4c4/0x630 fs/namei.c:5461
       __do_sys_mkdirat fs/namei.c:5482 [inline]
       __se_sys_mkdirat fs/namei.c:5479 [inline]
       __ia32_sys_mkdirat+0x88/0xc0 fs/namei.c:5479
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
       try_get_usb_function_instance+0x136/0x1f0 drivers/usb/gadget/functio=
ns.c:28
       usb_get_function_instance+0x16/0x70 drivers/usb/gadget/functions.c:4=
4
       function_make+0x18c/0x3f0 drivers/usb/gadget/configfs.c:626
       configfs_mkdir+0x525/0xd40 fs/configfs/dir.c:1369
       vfs_mkdir+0x36d/0x8a0 fs/namei.c:5428
       filename_mkdirat+0x4c4/0x630 fs/namei.c:5461
       __do_sys_mkdirat fs/namei.c:5482 [inline]
       __se_sys_mkdirat fs/namei.c:5479 [inline]
       __ia32_sys_mkdirat+0x88/0xc0 fs/namei.c:5479
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #1 (func_lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       try_get_usb_function_instance+0x26/0x1f0 drivers/usb/gadget/function=
s.c:18
       usb_get_function_instance+0x16/0x70 drivers/usb/gadget/functions.c:4=
4
       function_make+0x18c/0x3f0 drivers/usb/gadget/configfs.c:626
       configfs_mkdir+0x525/0xd40 fs/configfs/dir.c:1369
       vfs_mkdir+0x36d/0x8a0 fs/namei.c:5428
       filename_mkdirat+0x4c4/0x630 fs/namei.c:5461
       __do_sys_mkdirat fs/namei.c:5482 [inline]
       __se_sys_mkdirat fs/namei.c:5479 [inline]
       __ia32_sys_mkdirat+0x88/0xc0 fs/namei.c:5479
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
       uvcg_color_matching_b_matrix_coefficients_store+0x104/0x260 drivers/=
usb/gadget/function/uvc_configfs.c:3053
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

locks held by syz.4.1814/13542: 4, on CPU#2:
 #0: ffff888027114470 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x2aa/0x3=
80 fs/file.c:1413
 #1: ffff888023bd0478 (sb_writers#12){.+.+}-{0:0}, at: ksys_write+0x12a/0x2=
50 fs/read_write.c:719
 #2: ffff88805e939a80 (&buffer->mutex){+.+.}-{4:4}, at: configfs_write_iter=
+0x76/0x4e0 fs/configfs/file.c:226
 #3: ffff888026501070 (&p->frag_sem){++++}-{4:4}, at: flush_write_buffer fs=
/configfs/file.c:205 [inline]
 #3: ffff888026501070 (&p->frag_sem){++++}-{4:4}, at: configfs_write_iter+0=
x218/0x4e0 fs/configfs/file.c:229

stack backtrace:
CPU: 2 UID: 0 PID: 13542 Comm: syz.4.1814 Tainted: G             L      syz=
kaller #0 PREEMPT(full)=20
Tainted: [L]=3DSOFTLOCKUP
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16=
.3-2 04/01/2014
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
 uvcg_color_matching_b_matrix_coefficients_store+0x104/0x260 drivers/usb/ga=
dget/function/uvc_configfs.c:3053
 flush_write_buffer fs/configfs/file.c:207 [inline]
 configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:667
 ksys_write+0x12a/0x250 fs/read_write.c:719
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e
RIP: 0023:0xf70befbc
Code: d2 74 05 c1 e8 0c 89 02 8b 5d fc 31 c0 c9 c3 90 90 90 90 90 90 90 90 =
90 90 90 90 90 90 90 0f 1f 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 2=
e 8d b4 26 00 00 00 00 8d b4 26 00 00 00 00 58 b8
RSP: 002b:00000000f546b50c EFLAGS: 00000292 ORIG_RAX: 0000000000000004
RAX: ffffffffffffffda RBX: 0000000000000006 RCX: 0000000080001d40
RDX: 0000000000000012 RSI: 0000000000000000 RDI: 0000000000000000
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
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisec=
tion

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
