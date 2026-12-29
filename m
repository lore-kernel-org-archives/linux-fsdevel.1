Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585064;
	b=q52zCgAtDCDvbKoSK4uZf+INWhdg2MNdtQ6vWa2+4vZC/dtHuFC7G1G/QSi8zCBMYsHz
	 E6z9a7bWEQJF1sAUM1Ts5FJvS0Uw9ghbkf3RuUpNkM09xcGKhMgY85KdttBvoC1u9dZjg
	 l6XW6YpToNEntAPioMED2KkLAMidxLwwOu1g0Rff1YkiO1xNQq6l92j0JyqtQ5KsFirdc
	 zv1GRozcXK7ov6yV+jHbyKuFSq5Flv55jyXZtszmAaKVKi7M5lx5vUQ4YA4Dq0yN7Nxre
	 Vf/1fQEZpQYM9djPo1ybTrnmWt0NFJdcJbOycqP+c/BvjXuqX9bBs414ZnnM+/MyyHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585064;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=1XoMVcZH+gmM6Qj/Nt36CH7eZ5UY3ck0OTCjYVmJwDc=;
	b=lPvnmjBG8ZsEzfu9CNR75QV7iGkhgXTyRTedFu/majiZA6lfGWKy5/BFpis/UEDQ8IMU
	 eR9miu2BowVJg52QSp5Av4NFDYQqAhXDygmEQ4CajpEjBVuyfvx5XpKp7B3FrLRBd6tT3
	 k/gff6HMaNfgNg1JmSOV2BpbLqXI9hxbU0Igr/Lz3MIx00dONyQ8DSUG5r8Cz63cC0EHp
	 sWFa0IVDG/DQeH3lFwyiFbeqhs2kklsjQ2f2AnrAu+SY2xDjJFiuOhEtj9nY1QEiBMDEn
	 TdFd1lLWGLENJZjQBKwgpq7P1Z0GtAhFdwGWQcOMyvzVTzE8Yzg/9Vj3e46Ucn6Oejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29743606A682
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 22:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29743606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-866c959c722so707062a34.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 14:57:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585063; x=1799189863;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XoMVcZH+gmM6Qj/Nt36CH7eZ5UY3ck0OTCjYVmJwDc=;
        b=eyMkYRF7lF4sDO/q3oV9uHZKbrmdaXhDYSPfMVhApPHtVYsAQ0j6JdariAyae8KR1U
         /oeAH1Uzs4LebplcUGeO1+hcQo6AT+e2JMPqEmrwd1YpglCtEdPW8uSQxi+FXuGO6o3n
         Tx7mI4nSVztBAQMqB8VvstwefnqLA0IcbvCnq8QIFVqa0ZgHP8gVnXQ7JxM1n0SSeYEV
         WpMogM5ifHNNtINaiVIL97K6kgAubzKgoxQvbHFufYv02PyN8WheBEAOcmST8qiDvHyB
         q/241N8pM9K0sGLbqmwdGtf9sN3SFZo61icb2oHbts0ETrJWXW4BuFyS2irue4Ux0Qjg
         yGPA==
X-Forwarded-Encrypted: i=1; AL+hErFJfdpPl5yZlh+pGkzWIpUKRIer/FaqFniO1Jqx7kWIQBM3i7BMxHOZPOWsbBSLzmjqlEpe/EZjLWVerKKG@vger.kernel.org
X-Gm-Message-State: AB4q+uHGEoM9ZzAfmloZD3qmpdQzsz9k/mqgwII6p4RIoaGFN2UAV6x/
	FthzgsngPxQwoYOm5sJkHpTs9vhh0FH07lZoWqTDdDajN6nlOtBBH0QvK2mUUgaYm2dSs8ggRJ0
	R7pwplk872SEUfupGOlzqY4GN3WfnepiTsB4XVInajvgfvE5O06XZFg+kf+I=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b09:b0:573:5cd9:3111 with SMTP id
 5614622812f47-5899b58e0f6mr21886500b6e.9.1798585063099; Tue, 29 Dec 2026
 14:57:43 -0800 (PST)
Date: Tue, 29 Dec 2026 14:57:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b343ae7.c835f8c0.2fdb71.003b.GAE@google.com>
Subject: [syzbot] [fs?] [lsm?] general protection fault in rcu_do_enqueue
From: syzbot <syzbot+0b5da9db40b0a5879b8d@syzkaller.appspotmail.com>
To: brauner@kernel.org, jack@suse.cz, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, viro@zeniv.linux.org.uk
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=12bbde6b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b3f1e1c92b3ef8ea
dashboard link: https://syzkaller.appspot.com/bug?extid=0b5da9db40b0a5879b8d
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=133ace87580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=119d68ed580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d69a14993349/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/1e5ad6b8b12d/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/58bcbfa0dea3/bzImage-a79543c1.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/d05c1db9cfec/mount_0.gz
  fsck result: failed (log: https://syzkaller.appspot.com/x/fsck.log?x=178ca511580000)

AI-generated root cause summary:
During `umount2` teardown of a block filesystem (`cleanup_mnt ->
deactivate_locked_super -> kill_block_super -> generic_shutdown_super ->
evict_inodes -> evict -> destroy_inode -> __destroy_inode` at `fs/inode.c:362`),
`security_inode_free()` (`security/security.c:1262`) passes `inode->i_security`
(`struct inode + 0x38`) to `call_rcu(..., inode_free_by_rcu)`. Although the
`struct inode` object itself is KASAN-valid and has intact `i_sb` (`+0x28`),
`i_lock`, `i_state`, `i_lru`, and `i_sb_list`, its `i_security` field contains
the corrupted non-kernel value `0x0000000c3d0da580`. When `rcu_do_enqueue()`
(`kernel/rcu/tree.c:3177`) instruments and writes `head->func = func` at
`0x0000000c3d0da588`, KASAN dereferences the non-canonical shadow address
`0xdffffc0187a1b4b1` and faults. Because the crash report contains no pre-crash
logs, reproducer, or filesystem-specific frame in the stack trace, the exact
upstream writer that corrupted `inode->i_security` remains inconclusive.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=0b5da9db40b0a5879b8d

AI patch candidate, your feedback is welcome:
jfs: fix dtroot out-of-bounds corruption and lbmRead() race
https://lore.kernel.org/all/056f09a6-878d-4ad8-9520-6dc4b41abac9@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+0b5da9db40b0a5879b8d@syzkaller.appspotmail.com

Oops: general protection fault, probably for non-canonical address 0xdffffc01864d1817: 0000 [#1] SMP KASAN PTI
KASAN: probably user-memory-access in range [0x0000000c3268c0b8-0x0000000c3268c0bf]
CPU: 1 UID: 0 PID: 5637 Comm: syz-executor256 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:rcu_do_enqueue+0x92/0x880 kernel/rcu/tree.c:3182
Code: 48 c1 e8 03 42 80 3c 28 00 74 08 48 89 df e8 15 21 a2 00 48 c7 03 50 ce ad 81 e9 ad 05 00 00 48 8d 7b 08 48 89 f8 48 c1 e8 03 <42> 80 3c 28 00 74 05 e8 f2 20 a2 00 4c 89 73 08 48 89 d8 48 c1 e8
RSP: 0018:ffffc90004067898 EFLAGS: 00010206
RAX: 00000001864d1817 RBX: 0000000c3268c0b0 RCX: ffffffff9b27da01
RDX: 0000000000000001 RSI: ffffffff8df1475b RDI: 0000000c3268c0b8
RBP: 0000000000000000 R08: ffffffff9117dabf R09: 1ffffffff222fb57
R10: dffffc0000000000 R11: fffffbfff222fb58 R12: dffffc0000000000
R13: dffffc0000000000 R14: ffffffff84b21390 R15: dffffc0000000000
FS:  000055557b81a400(0000) GS:ffff888124338000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fffe7cc7ff8 CR3: 0000000038704000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 __call_rcu_common kernel/rcu/tree.c:3305 [inline]
 call_rcu+0x20e/0x300 kernel/rcu/tree.c:3400
 __destroy_inode+0x293/0x5c0 fs/inode.c:362
 destroy_inode fs/inode.c:385 [inline]
 evict+0x974/0xc20 fs/inode.c:853
 dispose_list fs/inode.c:871 [inline]
 evict_inodes+0x844/0x8c0 fs/inode.c:924
 generic_shutdown_super+0xad/0x2d0 fs/super.c:812
 kill_block_super+0x44/0xa0 fs/super.c:2142
 deactivate_locked_super+0xbe/0x110 fs/super.c:658
 cleanup_mnt+0x204/0x2a0 fs/namespace.c:1420
 task_work_run+0x1d9/0x260 kernel/task_work.c:233
 ptrace_notify+0x258/0x290 kernel/signal.c:2578
 ptrace_report_syscall include/linux/ptrace.h:416 [inline]
 ptrace_report_syscall_exit+0x2d/0x50 include/linux/ptrace.h:477
 arch_ptrace_report_syscall_exit include/linux/entry-common.h:240 [inline]
 syscall_exit_work include/linux/entry-common.h:273 [inline]
 syscall_exit_to_user_mode_work include/linux/entry-common.h:304 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:341 [inline]
 do_syscall_64+0x4c4/0x540 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f4927547217
Code: bf 41 4d 56 53 b8 9d 00 00 00 0f 05 83 f8 ea 75 a2 c7 05 74 78 09 00 00 00 00 00 eb 96 e8 81 05 00 00 90 b8 a6 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 d8 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007fffe7cc86e8 EFLAGS: 00000206 ORIG_RAX: 00000000000000a6
RAX: 0000000000000000 RBX: 0000000000014f3a RCX: 00007f4927547217
RDX: 0000000000000000 RSI: 0000000000000009 RDI: 00007fffe7cc87a0
RBP: 00007fffe7cc87a0 R08: 00007fffe7cc97a0 R09: 00000000ffffffff
R10: 0000000000000000 R11: 0000000000000206 R12: 00007fffe7cc9810
R13: 000055557b81b760 R14: 431bde82d7b634db R15: 00007fffe7cc9830
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:rcu_do_enqueue+0x92/0x880 kernel/rcu/tree.c:3182
Code: 48 c1 e8 03 42 80 3c 28 00 74 08 48 89 df e8 15 21 a2 00 48 c7 03 50 ce ad 81 e9 ad 05 00 00 48 8d 7b 08 48 89 f8 48 c1 e8 03 <42> 80 3c 28 00 74 05 e8 f2 20 a2 00 4c 89 73 08 48 89 d8 48 c1 e8
RSP: 0018:ffffc90004067898 EFLAGS: 00010206
RAX: 00000001864d1817 RBX: 0000000c3268c0b0 RCX: ffffffff9b27da01
RDX: 0000000000000001 RSI: ffffffff8df1475b RDI: 0000000c3268c0b8
RBP: 0000000000000000 R08: ffffffff9117dabf R09: 1ffffffff222fb57
R10: dffffc0000000000 R11: fffffbfff222fb58 R12: dffffc0000000000
R13: dffffc0000000000 R14: ffffffff84b21390 R15: dffffc0000000000
FS:  000055557b81a400(0000) GS:ffff888124238000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fffe7cc86fc CR3: 0000000038704000 CR4: 00000000003526f0
----------------
Code disassembly (best guess):
   0:	48 c1 e8 03          	shr    $0x3,%rax
   4:	42 80 3c 28 00       	cmpb   $0x0,(%rax,%r13,1)
   9:	74 08                	je     0x13
   b:	48 89 df             	mov    %rbx,%rdi
   e:	e8 15 21 a2 00       	call   0xa22128
  13:	48 c7 03 50 ce ad 81 	movq   $0xffffffff81adce50,(%rbx)
  1a:	e9 ad 05 00 00       	jmp    0x5cc
  1f:	48 8d 7b 08          	lea    0x8(%rbx),%rdi
  23:	48 89 f8             	mov    %rdi,%rax
  26:	48 c1 e8 03          	shr    $0x3,%rax
* 2a:	42 80 3c 28 00       	cmpb   $0x0,(%rax,%r13,1) <-- trapping instruction
  2f:	74 05                	je     0x36
  31:	e8 f2 20 a2 00       	call   0xa22128
  36:	4c 89 73 08          	mov    %r14,0x8(%rbx)
  3a:	48 89 d8             	mov    %rbx,%rax
  3d:	48                   	rex.W
  3e:	c1                   	.byte 0xc1
  3f:	e8                   	.byte 0xe8


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
