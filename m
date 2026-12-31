Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698697;
	b=QGSZRSehUjaVDsjciKkE9mDrO9AJL4+7hkK+I+g5fslcCtIgU+ornXIbFnTcXxSbdQZs
	 KCdPnVg2Agaz8LdOEaVlR3PnBG9yTGCGcQ3y+TOMtAQ3xGT8dwlaNPt+IPE7mDAPQYw7D
	 pYBnrf59WjbEDK54TR02/3TlGjdUuMbLBAMRCFf94r7ENQY1hiFH0GUn5zttB+1Hwhgyi
	 mc54V8GTq8Q0vjrSHkvS0Tgn08QZsFCBehSOdK5/WN2haepqyjeUacalnhQOvWwGLy1QJ
	 JQsPTvUelIpTi8TBhVT0oTZIt5X9ezo77q4SQlXe7r17FalgVYFH+lebh38fS7hkqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698697;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=5aqKu0IhRTzPQiMWkK0JQU1MnuGx55rNlftaeonUVTE=;
	b=grbHW61+7B0mW3+MYYWVY/YIi273nV7PcFYm7vt8Sf9XbKk/CYiT5dNBgs5k/wKfapHc
	 DUKU0BA6Y8pbSURDz+K/+f/8QeiT3nMva3swiGSWcZBljZm5h8ugsSlBkdhD7Hi2vrCoN
	 dNaQYh/+1+beD4b2y1oPVCQy75O/mb8Y4S44gBXJVUk6O2LkDkTncjpeqGFCN+75rRJ85
	 uDL2Zbs/GcFkjNFFDtrITuQ+mdvE4AItm/S6R2XCBklOpIcHMXIq9bVEBSmNwtAC/t71E
	 XnwwxuCfz0F/6sam9NyQUnnzGphOr0znhpHFWu1aWL+ezMbWgzxgx/9bVhf6Ub1qpTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A2A606A684
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 06:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A2A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so2821384b6e.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 22:31:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698695; x=1799303495;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5aqKu0IhRTzPQiMWkK0JQU1MnuGx55rNlftaeonUVTE=;
        b=0y4tM1jbsgz6OazehFk7NSZ2H0zMrJhPyn6yotvdkTZwdWfkMG9rnfwLaXNLY7atfY
         iTdnHbGpKle3PNt8chQYaL35uByLAKT5DrRNhwdl/TuoMmaGoy9zSI/69Etw2K/SNcfo
         bA4u7H4JrYcDnADpSh1h8O6MTdBidaUspMcY5ICeyx33tAiOMvqNsndR6tbhG0uVcpny
         qy+GMeDwAs2sZ0UG+fGeRIki4GwX7LmaCuXuGU55H+ZhmTMgcfuuOr2qvsrN/K6MJ3R4
         QmwhwlkxQmdJbZ6ZxbbjTLyKsndCj8BGK68MT58HWWSuC7e8khw9c/cGbsv0Ihw3x58y
         X/eA==
X-Forwarded-Encrypted: i=1; AL+hErFa1zJKHfTXQqm8aVyHd8w6SxLbaIgKhQf2a43nAjWYbOJV1ZaqpW18l+5ChGx3lOvf6SHOJJg/oYQJbDA9@vger.kernel.org
X-Gm-Message-State: AB4q+uHj/L1aeWzASgh7GDWHP/WrQnUghch6gnKWyYLJLNXucZPZu6rA
	nb3wXyKt/wJUr3OEXo/qrXE3xLFcxf3vQop3PoAnevzxT6KJK6RDDmJKWTkyWibaOZ+YinuZQpP
	PyDggc/l1B/T5Hha6ayVTQkhHwQQ5PcHcByMnUDPUafTpUYreIifE6+UnUv8=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3c48:b0:57e:581f:f2df with SMTP id
 5614622812f47-5899a08c5e1mr24763870b6e.3.1798698695630; Wed, 30 Dec 2026
 22:31:35 -0800 (PST)
Date: Wed, 30 Dec 2026 22:31:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b35f6c7.2bb10d91.2b21c9.0288.GAE@google.com>
Subject: [syzbot] [fs?] KMSAN: kernel-infoleak in read_kcore_iter
From: syzbot <syzbot+a00750b3a4f09c3b8092@syzkaller.appspotmail.com>
To: linux-debuggers@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, osandov@osandov.com, peterz@infradead.org, 
	syzkaller-bugs@googlegroups.com, tj@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1768c0ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=a00750b3a4f09c3b8092
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=166ade6b580000

The issue was bisected by AI to:

commit d329605287020c3d1c3b0dadc63d8208e7251382
Author: Tejun Heo <tj@kernel.org>
Date:   Wed Jun 26 01:29:58 2024 +0000

    sched/fair: set_load_weight() must also call reweight_task() for SCHED_IDLE tasks

reasoning:      https://syzkaller.appspot.com/ai_job?id=2daace7e-fa97-49c2-8281-40625d5b7620

AI-generated root cause summary:
In `set_load_weight()` (`kernel/sched/core.c`), the local stack variable `struct
load_weight lw` is initialized field-by-field (`lw.weight` and `lw.inv_weight`),
leaving its 4 bytes of trailing padding (offsets 12-15 of the 16-byte struct on
64-bit) uninitialized. When `update_load && p->sched_class->reweight_task` is
false (e.g., via `sched_setscheduler()`), the whole-struct assignment
`p->se.load = lw;` copies those 4 uninitialized kernel stack bytes into `struct
task_struct` at offsets 140-143. When `/proc/kcore` is subsequently read,
`read_kcore_iter()` (`fs/proc/kcore.c`) copies the raw `current` `struct
task_struct` into an `NT_TASKSTRUCT` ELF note via `append_kcore_note()` and
copies it to userspace via `copy_to_iter()`, exposing those 4 uninitialized
bytes at note-segment offsets 672-675.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=a00750b3a4f09c3b8092

AI patch candidate, your feedback is welcome:
sched/core: Avoid copying uninitialized padding in set_load_weight()
https://lore.kernel.org/all/4e4a3f6c-f530-439e-a3e1-5fb78392643d@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+a00750b3a4f09c3b8092@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d32960528702 ("sched/fair: set_load_weight() must also call reweight_task() for SCHED_IDLE tasks")

=====================================================
BUG: KMSAN: kernel-infoleak in instrument_copy_to_user include/linux/instrumented.h:131 [inline]
BUG: KMSAN: kernel-infoleak in copy_to_user_iter lib/iov_iter.c:25 [inline]
BUG: KMSAN: kernel-infoleak in iterate_ubuf include/linux/iov_iter.h:30 [inline]
BUG: KMSAN: kernel-infoleak in iterate_and_advance2 include/linux/iov_iter.h:314 [inline]
BUG: KMSAN: kernel-infoleak in iterate_and_advance include/linux/iov_iter.h:344 [inline]
BUG: KMSAN: kernel-infoleak in _copy_to_iter+0xed7/0x36f0 lib/iov_iter.c:198
 instrument_copy_to_user include/linux/instrumented.h:131 [inline]
 copy_to_user_iter lib/iov_iter.c:25 [inline]
 iterate_ubuf include/linux/iov_iter.h:30 [inline]
 iterate_and_advance2 include/linux/iov_iter.h:314 [inline]
 iterate_and_advance include/linux/iov_iter.h:344 [inline]
 _copy_to_iter+0xed7/0x36f0 lib/iov_iter.c:198
 copy_to_iter include/linux/uio.h:227 [inline]
 read_kcore_iter+0x1727/0x35a0 fs/proc/kcore.c:466
 new_sync_read fs/read_write.c:478 [inline]
 vfs_read+0x8ea/0xf90 fs/read_write.c:559
 ksys_read+0x1da/0x470 fs/read_write.c:701
 __do_sys_read fs/read_write.c:710 [inline]
 __se_sys_read fs/read_write.c:708 [inline]
 __x64_sys_read+0x97/0xf0 fs/read_write.c:708
 x64_sys_call+0x2bcf/0x3350 arch/x86/include/generated/asm/syscalls_64.h:1
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was stored to memory at:
 append_kcore_note+0x1de/0x350 fs/proc/kcore.c:321
 read_kcore_iter+0x1520/0x35a0 fs/proc/kcore.c:451
 new_sync_read fs/read_write.c:478 [inline]
 vfs_read+0x8ea/0xf90 fs/read_write.c:559
 ksys_read+0x1da/0x470 fs/read_write.c:701
 __do_sys_read fs/read_write.c:710 [inline]
 __se_sys_read fs/read_write.c:708 [inline]
 __x64_sys_read+0x97/0xf0 fs/read_write.c:708
 x64_sys_call+0x2bcf/0x3350 arch/x86/include/generated/asm/syscalls_64.h:1
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was stored to memory at:
 set_load_weight+0x238/0x2b0 kernel/sched/core.c:1585
 __setscheduler_params kernel/sched/syscalls.c:259 [inline]
 __sched_setscheduler+0x253e/0x2ef0 kernel/sched/syscalls.c:776
 _sched_setscheduler kernel/sched/syscalls.c:836 [inline]
 sched_setscheduler kernel/sched/syscalls.c:853 [inline]
 do_sched_setscheduler+0x313/0x510 kernel/sched/syscalls.c:958
 __do_sys_sched_setscheduler kernel/sched/syscalls.c:1031 [inline]
 __se_sys_sched_setscheduler kernel/sched/syscalls.c:1026 [inline]
 __x64_sys_sched_setscheduler+0x9c/0x120 kernel/sched/syscalls.c:1026
 x64_sys_call+0x3237/0x3350 arch/x86/include/generated/asm/syscalls_64.h:145
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Local variable lw created at:
 set_load_weight+0x48/0x2b0 kernel/sched/core.c:1568
 __setscheduler_params kernel/sched/syscalls.c:259 [inline]
 __sched_setscheduler+0x253e/0x2ef0 kernel/sched/syscalls.c:776

Bytes 672-675 of 12292 are uninitialized
Memory access of size 12292 starts at ffff88811e114000
Data copied to user address 000055558a249740

CPU: 1 UID: 0 PID: 6124 Comm: syz-executor376 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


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
