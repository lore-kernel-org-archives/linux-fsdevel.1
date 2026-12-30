Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673203;
	b=ZjLjYlMiqs3dLfh3z2rj5aE5846yWy+xxkO3CzBoqWj6ggNJbY1vcyVU28yj0Q9+NqFa
	 cuFLaCubEg84evMVrYONyd0gbm1Ukx2m45PYsAM0mzsRvysAt/UrUUTb9PzWmSwQzQqgg
	 7KuvMugILYJykB02rqsQWYLbyTr5PSoMajz0boBOm092eFJoCqS0D4gHflj6s4Qk63JAq
	 f2QFYLFRCjkYjo1Eb3U+44AReuMb/i4dYP2jqgr/Pv6AcOWqf4X96KtCNm6SCA1zPB9/4
	 G2V4+hwZ1uQJxUTp56jOCIiSRUQdjhvkMYiiQkQbkQ5+mu4/bOPOxWfNIWx+iRMOv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673203;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=RUSOscZ5wnyhEjdA9CCWVGq1KzHVyWbzANHG0b8MsLI=;
	b=oOREn3rpoSe/pKuKNpUEnVX1NTXxN/U7mqhtmtS16Wiiecbpx9Cpl2fph3w33fZi9dqq
	 jzqsVVxjKsELyygQ276zsn89lQfo/dSdhklOeOEg/F+RCsLzKyQrkg4FZXapPXQ8mh9KP
	 4LdNi7cgHGjWWFT2CjFmqAcSzp403RP++JY3zdbJMzUpRu3iz8zvJOq73Tz96BmqKNO5J
	 xbtjmBKUzY5fYs1AfozCkYUiT8tjRjU8gpQsl3MdWnk8bRpcu3du863sSVbWN4HLHmjO4
	 ElIlAN/p1PgN4nDyjWl3pu0UECifOfO7pBWxyHQmK3MWgQdu8LPtx5THLZ7U0TVxehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509A9606A687
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 23:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 509A9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-4511f6a63edso1310626fac.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 15:26:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673202; x=1799278002;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RUSOscZ5wnyhEjdA9CCWVGq1KzHVyWbzANHG0b8MsLI=;
        b=orU2OUFqq/2XRfZewifJBVxlvlyhzEjXGunIHvQhf0DBZ/pBVH0gSupB1En3b+NssY
         wmxqkw7wJUD/qvOQBgZ+LjtqH43NAFrZe03jmEUtOE7ZZOFsU7VQZgrzmhImI6cBSY0D
         vTodj6JNBLGzcnDA3nK0h2VPnkFJFOIqr5dFau9gX3tNdeAQ8Jz1oYwkfoCZTJiNzjPR
         TjYeBQ7ooJh0PwjSovBGvu2OJBcxVfJNdqoOqvtlGc2ne6o3hWaaODchU0Fco/9Vwm+e
         SKB6aHLNrnXmB9m8KhLpEux0eoRj1lOTDh+UdKkSXSlvqFevt74lkt9qWXUPBi+hsD8l
         Gzww==
X-Forwarded-Encrypted: i=1; AL+hErGLCQrw0BsDR2KwuPGIg+1c1V+YSX+KjklpoAtlDGMH31tY0X/PmHEO+FWUj7+7ZR4sMasUEsi9o0d7Azfa@vger.kernel.org
X-Gm-Message-State: AB4q+uHkVloAQ1BaHGdZWVYiX2EyVqM969YJ2dzx0FecAwCf2fNhtMXA
	joGZEHNXXeNP2uLgS54++/e5p0bovC1T6wSNBGIZj0slQV+NHnBi2m0Syz89xM+dDfZMIytd/Tv
	DHG8Wv/foylT/ocs2fsrB+eG1QX0rFdlG3PUgzw5tLUWn0fH2IZ+WterNoJc=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2386:b0:4f4:b5ba:a241 with SMTP id
 5614622812f47-5899e1b4003mr23113176b6e.39.1798673202282; Wed, 30 Dec 2026
 15:26:42 -0800 (PST)
Date: Wed, 30 Dec 2026 15:26:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b359332.2d87765f.1a89df.001e.GAE@google.com>
Subject: [syzbot] [hfs?] kernel BUG in hfs_write_inode (2)
From: syzbot <syzbot+08d26ac9d116e65df0f8@syzkaller.appspotmail.com>
To: frank.li@vivo.com, glaubitz@physik.fu-berlin.de, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=16b5916b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b3f1e1c92b3ef8ea
dashboard link: https://syzkaller.appspot.com/bug?extid=08d26ac9d116e65df0f8
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=11b5916b580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=143a9383580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d69a14993349/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/1e5ad6b8b12d/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/58bcbfa0dea3/bzImage-a79543c1.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/f1ae0133fa60/mount_0.gz

AI-generated root cause summary:
`hfs_mdb_get()` / `is_hfs_cnid_counts_valid()` in `fs/hfs/mdb.c` fail to
validate that `mdb->drNxtCNID` (loaded into `HFS_SB(sb)->next_id`) is at least
`HFS_FIRSTUSER_CNID` (16), only checking `> U32_MAX` (which is always false for
a `u32`). `hfs_new_inode()` in `fs/hfs/inode.c` likewise only checks the upper
bound `next_id > U32_MAX` when allocating `inode->i_ino = (u32)next_id - 1`. On
a crafted HFS image with `drNxtCNID < 16` (specifically 0, 1, or 5..15, or after
incrementing past 2..4), newly created files or directories receive an
invalid/reserved CNID, are marked dirty, and get inserted into the catalog. When
the writeback worker later calls `hfs_write_inode()`, any `inode->i_ino <
HFS_FIRSTUSER_CNID` other than `HFS_ROOT_CNID` (2), `HFS_EXT_CNID` (3), or
`HFS_CAT_CNID` (4) hits `default: BUG()` at `fs/hfs/inode.c:638`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=08d26ac9d116e65df0f8

AI patch candidate, your feedback is welcome:
hfs: validate next CNID bounds to avoid BUG() in hfs_write_inode()
https://lore.kernel.org/all/c9ae0d07-363c-4be5-a5f1-e0b8a7a38504@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+08d26ac9d116e65df0f8@syzkaller.appspotmail.com

------------[ cut here ]------------
kernel BUG at fs/hfs/inode.c:638!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 1160 Comm: kworker/u8:7 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: writeback wb_workfn (flush-7:0)
RIP: 0010:hfs_write_inode+0x92b/0x960 fs/hfs/inode.c:638
Code: 31 ff e8 48 37 f6 fe 41 81 e7 00 00 00 40 75 1c e8 ca 31 f6 fe 49 bf f8 f8 f8 f8 f8 f8 f8 f8 e9 e4 f7 ff ff e8 b6 31 f6 fe 90 <0f> 0b e8 ae 31 f6 fe e8 e9 4c 5f fe eb dd 44 89 e1 80 e1 07 80 c1
RSP: 0018:ffffc90004fff0e0 EFLAGS: 00010293
RAX: ffff888025248000 RBX: 1ffff920009ffe20 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc90004fff278 R08: ffff888025248000 R09: 0000000000000003
R10: 0000000000000100 R11: 0000000000000004 R12: 0000000000000000
R13: dffffc0000000000 R14: ffff8880217234f8 R15: ffff888021723538
FS:  0000000000000000(0000) GS:ffff888124338000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000555591f0b340 CR3: 000000000f5b0000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 write_inode fs/fs-writeback.c:1715 [inline]
 __writeback_single_inode+0x923/0x1460 fs/fs-writeback.c:1971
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
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:hfs_write_inode+0x92b/0x960 fs/hfs/inode.c:638
Code: 31 ff e8 48 37 f6 fe 41 81 e7 00 00 00 40 75 1c e8 ca 31 f6 fe 49 bf f8 f8 f8 f8 f8 f8 f8 f8 e9 e4 f7 ff ff e8 b6 31 f6 fe 90 <0f> 0b e8 ae 31 f6 fe e8 e9 4c 5f fe eb dd 44 89 e1 80 e1 07 80 c1
RSP: 0018:ffffc90004fff0e0 EFLAGS: 00010293
RAX: ffff888025248000 RBX: 1ffff920009ffe20 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc90004fff278 R08: ffff888025248000 R09: 0000000000000003
R10: 0000000000000100 R11: 0000000000000004 R12: 0000000000000000
R13: dffffc0000000000 R14: ffff8880217234f8 R15: ffff888021723538
FS:  0000000000000000(0000) GS:ffff888124238000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f226979f6e0 CR3: 0000000020bbe000 CR4: 00000000003526f0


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
