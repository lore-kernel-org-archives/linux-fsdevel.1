Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798266345;
	b=pBB7/8y25pxsJBjpS7hmgnTx2eOWK/7XMnQlGTXosSUte39M1wOvavgACvYacS31iKk8
	 F5ZrCG4jR5aj9cXk7lFfW82JW+/lmqmXjyEJbY3h4PaRN59KFZlL18v+ibJ9C+m1PWLNb
	 7K2lfYVFBj9LmyLmDS9I9JHObgCumeDKXGjPVnT1vUxsQ6fKNl2VYzKeBQTUhXx5Dv3sO
	 oxZhRyeW9NVhONo9RYCJTDjqf6JEY4NS4iFriwD1YbOrWE0R+tTIEs0D4k5+pdn+0X4JR
	 /vs0n1qhfbu9sFiSkWKG8DA7+qTDyfj92qiO4Zme5+vzzMDh7vtkSank8tbneyeSCPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266345;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=N8nLbva2MEOsQRAJztlgUm6Rvc7aZQOMAkkrn9n3iQ8=;
	b=ol/i2MytAltDsuZD4z9x3+wqn4Bmo5LzXWiB6/jI+sxpQN9HVHVOg2Rw7O0JgBGeFbEl
	 qfR8bqpxmoYKR6hsKpQ+28Y3Yuhm57JtBKiqDwcc/W09aZcRSBtMCAMYOsglJSn1rZUTj
	 H4i1erqYqL9rWIBWPAWM6hNOzR3MAPDy3d/hPZMbqSZC/7OkRxgMKRPLdR43JyYlVxmDq
	 vCM6owYPmhiQwJX1csPp7PH2XfPgD7DHkNlM2MlWx2yoNl7gKw2DlajpCWUy0GEpD0puS
	 UtXqP0FzFd3l27lcozvwR8aF1WBNHYIRG4Wu+8c8yIWJq23mc1iBlgDqfjlIsGmGV6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7661D606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 06:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7661D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so1581096b6e.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 22:25:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798266344; x=1798871144;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N8nLbva2MEOsQRAJztlgUm6Rvc7aZQOMAkkrn9n3iQ8=;
        b=Ry/6dz3ZBHPhZUtj9NuKFGW3+xlCByWeXKGdohFTl0vE65nGAi69A52dCCeCB73mky
         CDanQGm5CYb5WEOUMt0+FMGo7AWSqql3raKJsePbLws6g2NRM+3Y/IQUaibY7l9VpVf7
         F1W9DKJ2H6sI5aU5xUHVUhGaYMyEPFmTq8XP0gLseRs0sHSc3c3zc8kih2dXv09q5NwT
         bbpY8bSggWWjlC6d5mnk6ewALAePhFss+AQthPbwLYa8ax4wWkVK/9m+4OfMGR0fTgcY
         qEwQFQwjTGMRRVBja2We28JJl0y4InGsuzyWeWz2FZi3mwgDDb1qZSHUAzCsIsDdJIXl
         Hwgw==
X-Gm-Message-State: AB4q+uGNO+8piLStqTmjQsYcihE6aAzNWfKIbDHA1oXWmfKsGR/ZMEME
	3zx6hGfEym5SOUNbHXFtDVs2e5nwP3Orl89ZlHx5dg7fZE1z6ScE71FGkhTgSz171dcjmDUAhe3
	d89YYyufJPkYDVvSkIc7d/BS3FKCvKcltRDEEPO3b2TKuXUvCC7cDWpgCMLPLKA==
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:164c:b0:4ab:230c:5faa with SMTP id
 5614622812f47-5899d7b3f6cmr12075780b6e.18.1798266344477; Fri, 25 Dec 2026
 22:25:44 -0800 (PST)
Date: Fri, 25 Dec 2026 22:25:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f5de8.0ec92fba.aa95.003b.GAE@google.com>
Subject: [syzbot] [fs?] KCSAN: data-race in capable_wrt_inode_uidgid / setattr_copy
From: syzbot <syzbot+84ec296457910c4b95c7@syzkaller.appspotmail.com>
To: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, serge@hallyn.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    8e6c3adc3a61 Merge tag 'asm-generic-7.5' of git://git.kern..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=145b4fb5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d17aba6382fc8aa1
dashboard link: https://syzkaller.appspot.com/bug?extid=84ec296457910c4b95c7
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/424c69c7d3e3/disk-8e6c3adc.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/abb939e9c599/vmlinux-8e6c3adc.xz
kernel image: https://storage.googleapis.com/syzbot-assets/a654af07e5d9/bzImage-8e6c3adc.xz

AI-generated root cause summary:
In `vfs_setxattr()` (`fs/xattr.c`), `cap_convert_nscap()` is called before
acquiring `inode_lock(inode)`, so its permission check in
`capable_wrt_inode_uidgid()` -> `privileged_wrt_inode_uidgid()` reads
`inode->i_gid` (and `inode->i_uid`) without holding `inode->i_rwsem`.
Concurrently, `chown_common()` -> `notify_change()` -> `ext4_setattr()` ->
`setattr_copy()` holds `inode_lock_killable(inode)` and updates `inode->i_gid`
via `i_gid_update()`. Because `i_gid_into_vfsgid()` and `i_gid_update()` (and
their `i_uid` counterparts) in `include/linux/fs.h` also perform plain unmarked
accesses without `READ_ONCE()`/`WRITE_ONCE()`, KCSAN reports a 4-byte data race
on `inode->i_gid`. Calling `cap_convert_nscap()` outside `inode_lock(inode)`
also leaves a TOCTOU window relative to `chown` because `cap_inode_setxattr()`
skips checking `XATTR_NAME_CAPS` once the lock is held.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=84ec296457910c4b95c7

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+84ec296457910c4b95c7@syzkaller.appspotmail.com

==================================================================
BUG: KCSAN: data-race in capable_wrt_inode_uidgid / setattr_copy

read to 0xffff888107054514 of 4 bytes by task 9381 on cpu 1:
 i_gid_into_vfsgid include/linux/fs.h:1501 [inline]
 privileged_wrt_inode_uidgid kernel/capability.c:477 [inline]
 capable_wrt_inode_uidgid+0x12d/0x190 kernel/capability.c:496
 cap_convert_nscap+0x121/0x340 security/commoncap.c:662
 vfs_setxattr+0xb0/0x2b0 fs/xattr.c:358
 do_setxattr fs/xattr.c:698 [inline]
 filename_setxattr+0x1c4/0x410 fs/xattr.c:726
 path_setxattrat+0x2c1/0x320 fs/xattr.c:770
 __do_sys_lsetxattr fs/xattr.c:811 [inline]
 __se_sys_lsetxattr fs/xattr.c:807 [inline]
 __x64_sys_lsetxattr+0x71/0x90 fs/xattr.c:807
 x64_sys_call+0x22c1/0x2550 arch/x86/include/generated/asm/syscalls_64.h:190
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff888107054514 of 4 bytes by task 9412 on cpu 0:
 i_gid_update include/linux/fs.h:1538 [inline]
 setattr_copy+0x108/0x4a0 fs/attr.c:348
 ext4_setattr+0x7ad/0xc80 fs/ext4/inode.c:7281
 notify_change+0x91f/0x990 fs/attr.c:560
 chown_common+0x2df/0x450 fs/open.c:829
 do_fchownat+0x100/0x210 fs/open.c:857
 __do_sys_lchown fs/open.c:882 [inline]
 __se_sys_lchown fs/open.c:880 [inline]
 __x64_sys_lchown+0x4a/0x60 fs/open.c:880
 x64_sys_call+0x1670/0x2550 arch/x86/include/generated/asm/syscalls_64.h:95
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 9412 Comm: syz.7.10458 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
==================================================================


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
