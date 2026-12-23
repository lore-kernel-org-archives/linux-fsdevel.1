Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051906;
	b=TjrnEkPpIuiU7Xy+Jg+LsnU6IhGaY9ysIPi7xDsYIoMEYJLGsAlSlQxlIrFZMykYH5Dr
	 uKDEz/hbHjqRFkE2AGQrLF4+IxKdBIS3GzvT4M6+UkQzmlkbR+uRMPBDOCQyVOBtvAFkq
	 MxeZyVrWoyizXWJr9tNJtjYA6SYK+CxafM9s3toJlJmj9GRHEYoTxksRP1jBhI0I8gAWP
	 Ddfpn88sUtRp943JbRE5yK+VLnD622vftakitucGuaKfkMgarOpUuah2/Nj6p2Ym/d4vM
	 b8q99+lkEl56MZiZaVyzA37a6UWxXjgWVL7lvYTUCAOwbiq2rXNBQmVAnw9LGeXw1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051906;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=jraOOdmAiOsQpy1Fxwa473WemrT9KoDo2w2MkYfGDNk=;
	b=qk0yN7JvxQyht/ibG3QPLHIpcU/8DPZimG4AkiCZ3EXFWRozSMqcKiPD0mGdReE/2YlX
	 jBk5N+ymPjuLT45EEJoPqcDq/EHVY0/EPryIqA3M0WcWhan2GdJVNtrOK/3qOutWMdi61
	 K/dQLVdXLniUfkikqAZUTGPlxvkFPp+aDq/dsW0KUu7R04iDVDOFxUTrDYMTgBchNMaZs
	 cugKHME3uInCgvDzwuLLYG/g/6Fiek3Ici99dxyyQ6HZ4bESuAYQdRFxJCxM1m6zMJpHe
	 RqJYKDWfFzsidF70hmmX76WriLVaROh1jYla5nBQm3Vnq/mKUogO26jGAGQDIGfbi7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78395606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 18:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78395606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8668b62d485so698379a34.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 10:51:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051905; x=1798656705;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jraOOdmAiOsQpy1Fxwa473WemrT9KoDo2w2MkYfGDNk=;
        b=wTj+5nsL6t45lAB1tBD9Actf1k/7VyqxN3nCv0DaA3ZIhEGQ5pINKOlG0zfHfwBHgc
         zIq0jP6DKxATTvnZ+hiseLLVfoOmo1Yp25k6KBWg6XwX7jnrJD7c+yFBAMN3g+cfnJx/
         sdMQ4V574M6a6xFs1U9ITZdJ1CCbOuWQhohAB8ht7PHJWtc2un9l7JQqq15lvOtCPdNG
         LP+jqxqXuvS+8wbgv24SIBXS8ji0UZg1pgkEwNpstN100K9OhZonokQ5DXqajdEl3xMO
         5pMW1D2zmjallFEExFhzI5sK1JWi3xwBH3jDWPH+33yv98ymzZwFviDOlwvyeCPpciPy
         biFg==
X-Forwarded-Encrypted: i=1; AL+hErHNYJjh5checZQ0VQqd7qRY++1SdMZN6eZ2wyPBBlLTzbgfFqx6aJQOV7fgRpzPDx/xgsQTydz1vALjv/lg@vger.kernel.org
X-Gm-Message-State: AB4q+uGeaiHoMWAVzltr9hUeITDYOp2vJTrlG8iRS0CBgKwD1u/HS9E9
	55GzmPf1xXXr56qOYSKGmiYjMKLyET8I8TEVVc2veen0diVCPzWNFAb1mU37HBYRDjNxYUD5Brx
	17PQqsp8jt9Rk7K1KOelDD/teVoh8tR+DxWs+DFtsko84tl2yd/U/P8aPZFU=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1308:b0:55c:856:8216 with SMTP id
 5614622812f47-5899ddc4a3fmr5325713b6e.37.1798051905464; Wed, 23 Dec 2026
 10:51:45 -0800 (PST)
Date: Wed, 23 Dec 2026 10:51:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c1841.17e21be8.380889.0505.GAE@google.com>
Subject: [syzbot] [fs?] possible deadlock in configfs_rmdir (2)
From: syzbot <syzbot+ab423ab5d38db503f961@syzkaller.appspotmail.com>
To: a.hindborg@kernel.org, andrzej.p@samsung.com, bigeasy@linutronix.de, 
	leitao@debian.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, nab@linux-iscsi.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c912c0c963de Merge tag 'for-linus' of git://git.kernel.org..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=1613366b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=bea75b31ac37a3ca
dashboard link: https://syzkaller.appspot.com/bug?extid=ab423ab5d38db503f961
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/76136ab1ffaa/disk-c912c0c9.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/958ee29b263a/vmlinux-c912c0c9.xz
kernel image: https://storage.googleapis.com/syzbot-assets/28da50f27f0f/bzImage-c912c0c9.xz

The issue was bisected by AI to:

commit 4bb8548df632187d5db50878e71804af5f7c51ad
Author: Andrzej Pietrasiewicz <andrzej.p@samsung.com>
Date:   Fri Dec 11 15:06:26 2015 +0000

    usb: gadget: f_tcm: add configfs support

reasoning:      https://syzkaller.appspot.com/ai_job?id=266dbe13-2878-4236-85aa-34e21638a59a

AI-generated root cause summary:
This is a lockdep false positive caused by lock-class aliasing in configfs
between the root directory inode and non-default child group directory inodes.
Neither the configfs root inode (created in configfs_fill_super()) nor
non-default group inodes (sd->s_depth == -1 in configfs_set_inode_lock_class())
are given a distinct lockdep class, so both share the default superblock i_rwsem
class (&sb->s_type->i_mutex_key). During mkdir, configfs_mkdir() holds
subsys->su_mutex while usbg_make_tpg() holds tpg_instances_lock and calls
configfs_depend_item_unlocked(), which locks the configfs root inode (creating
su_mutex -> tpg_instances_lock -> i_mutex_key). During rmdir, vfs_rmdir() holds
a non-root child directory's inode lock while configfs_rmdir() acquires
subsys->su_mutex (creating i_mutex_key -> su_mutex). Because the configfs root
inode is never passed to rmdir and no root-inode-locking path acquires
subsys->su_mutex or tpg_instances_lock, no actual deadlock can occur at runtime.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=ab423ab5d38db503f961

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+ab423ab5d38db503f961@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 4bb8548df632 ("usb: gadget: f_tcm: add configfs support")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz.2.1296/18336 is trying to acquire lock:
ffffffff903b3840 (gadget_subsys.su_mutex){+.+.}-{4:4}, at: configfs_rmdir+0x5f0/0x950 fs/configfs/dir.c:1565

but task is already holding lock:
ffff88803f226830 (&sb->s_type->i_mutex_key#24){++++}-{4:4}, at: inode_lock include/linux/fs.h:1031 [inline]
ffff88803f226830 (&sb->s_type->i_mutex_key#24){++++}-{4:4}, at: vfs_rmdir+0xf8/0x700 fs/namei.c:5620

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #3 (&sb->s_type->i_mutex_key#24){++++}-{4:4}:
       down_write+0x35/0x50 kernel/locking/rwsem.c:1641
       inode_lock include/linux/fs.h:1031 [inline]
       configfs_depend_item_unlocked+0x153/0x420 fs/configfs/dir.c:1268
       usbg_make_tpg+0x1e0/0x550 drivers/usb/gadget/function/f_tcm.c:1701
       target_fabric_make_tpg+0xa8/0x6d0 drivers/target/target_core_fabric_configfs.c:947
       configfs_mkdir+0x4f6/0x9e0 fs/configfs/dir.c:1369
       vfs_mkdir_no_perm+0x1a9/0x3b0 fs/namei.c:4266
       vfs_mkdir+0x29e/0x2e0 fs/namei.c:5534
       filename_mkdirat+0x288/0x560 fs/namei.c:5563
       __do_sys_mkdirat fs/namei.c:5584 [inline]
       __se_sys_mkdirat+0x35/0x150 fs/namei.c:5581
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (tpg_instances_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/rtmutex_api.c:561 [inline]
       mutex_lock_nested+0x55/0x1d0 kernel/locking/rtmutex_api.c:580
       tcm_alloc_inst+0x65/0x1a0 drivers/usb/gadget/function/f_tcm.c:2696
       try_get_usb_function_instance drivers/usb/gadget/functions.c:28 [inline]
       usb_get_function_instance+0xe3/0x2f0 drivers/usb/gadget/functions.c:44
       function_make+0x127/0x360 drivers/usb/gadget/configfs.c:626
       configfs_mkdir+0x4f6/0x9e0 fs/configfs/dir.c:1369
       vfs_mkdir_no_perm+0x1a9/0x3b0 fs/namei.c:4266
       vfs_mkdir+0x29e/0x2e0 fs/namei.c:5534
       filename_mkdirat+0x288/0x560 fs/namei.c:5563
       __do_sys_mkdirat fs/namei.c:5584 [inline]
       __se_sys_mkdirat+0x35/0x150 fs/namei.c:5581
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (func_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/rtmutex_api.c:561 [inline]
       mutex_lock_nested+0x55/0x1d0 kernel/locking/rtmutex_api.c:580
       try_get_usb_function_instance drivers/usb/gadget/functions.c:18 [inline]
       usb_get_function_instance+0x2e/0x2f0 drivers/usb/gadget/functions.c:44
       function_make+0x127/0x360 drivers/usb/gadget/configfs.c:626
       configfs_mkdir+0x4f6/0x9e0 fs/configfs/dir.c:1369
       vfs_mkdir_no_perm+0x1a9/0x3b0 fs/namei.c:4266
       vfs_mkdir+0x29e/0x2e0 fs/namei.c:5534
       filename_mkdirat+0x288/0x560 fs/namei.c:5563
       __do_sys_mkdirat fs/namei.c:5584 [inline]
       __se_sys_mkdirat+0x35/0x150 fs/namei.c:5581
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (gadget_subsys.su_mutex){+.+.}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       __mutex_lock_common kernel/locking/rtmutex_api.c:561 [inline]
       mutex_lock_nested+0x55/0x1d0 kernel/locking/rtmutex_api.c:580
       configfs_rmdir+0x5f0/0x950 fs/configfs/dir.c:1565
       vfs_rmdir+0x3e9/0x700 fs/namei.c:5635
       filename_rmdir+0x276/0x510 fs/namei.c:5692
       __do_sys_rmdir fs/namei.c:5715 [inline]
       __se_sys_rmdir+0x2e/0x140 fs/namei.c:5712
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  gadget_subsys.su_mutex --> tpg_instances_lock --> &sb->s_type->i_mutex_key#24

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&sb->s_type->i_mutex_key#24);
                               lock(tpg_instances_lock);
                               lock(&sb->s_type->i_mutex_key#24);
  lock(gadget_subsys.su_mutex);

 *** DEADLOCK ***

locks held by syz.2.1296/18336: 3, on CPU#0:
 #0: ffff88801efee528 (sb_writers#17){.+.+}-{0:0}, at: mnt_want_write+0x41/0x90 fs/namespace.c:534
 #1: ffff88803f287868 (&default_group_class[depth - 1]#2/1){++++}-{4:4}, at: inode_lock_nested include/linux/fs.h:1076 [inline]
 #1: ffff88803f287868 (&default_group_class[depth - 1]#2/1){++++}-{4:4}, at: __start_dirop fs/namei.c:2982 [inline]
 #1: ffff88803f287868 (&default_group_class[depth - 1]#2/1){++++}-{4:4}, at: start_dirop fs/namei.c:3006 [inline]
 #1: ffff88803f287868 (&default_group_class[depth - 1]#2/1){++++}-{4:4}, at: filename_rmdir+0x1c4/0x510 fs/namei.c:5685
 #2: ffff88803f226830 (&sb->s_type->i_mutex_key#24){++++}-{4:4}, at: inode_lock include/linux/fs.h:1031 [inline]
 #2: ffff88803f226830 (&sb->s_type->i_mutex_key#24){++++}-{4:4}, at: vfs_rmdir+0xf8/0x700 fs/namei.c:5620

stack backtrace:
CPU: 0 UID: 0 PID: 18336 Comm: syz.2.1296 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
 __mutex_lock_common kernel/locking/rtmutex_api.c:561 [inline]
 mutex_lock_nested+0x55/0x1d0 kernel/locking/rtmutex_api.c:580
 configfs_rmdir+0x5f0/0x950 fs/configfs/dir.c:1565
 vfs_rmdir+0x3e9/0x700 fs/namei.c:5635
 filename_rmdir+0x276/0x510 fs/namei.c:5692
 __do_sys_rmdir fs/namei.c:5715 [inline]
 __se_sys_rmdir+0x2e/0x140 fs/namei.c:5712
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f7556fc9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f75551f5028 EFLAGS: 00000246 ORIG_RAX: 0000000000000054
RAX: ffffffffffffffda RBX: 00007f7557256098 RCX: 00007f7556fc9c99
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000200000000ec0
RBP: 00007f755705d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f7557256130 R14: 00007f7557256098 R15: 00007fffba0dc8a8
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
