Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620555;
	b=TetTZHT7ggl223YyTrCWRZNMK+NdBYp2buAfjVlppDJm7Y0cjPvWsyITMIsHlx6+8qZQ
	 5YDNptNTA2KPSqzDSNpV9admfa1J46Cp1Rck7FnCJ16N68BgJmbkgpvZNkVkAsWhWc1Mz
	 PFfffUxKEhw/t8a4R0sJWnHV9NrGcyXaxGfC4tPV8+Z8i4U3CawimIsDJDj8l8x3GTzuA
	 0jVSplWItkeJtXE2fMCyMWrgMYnUcmVw4S1ykFtApqeCyq5DkkriRKHfLqcYwVWhdPoj2
	 M7PEFl2vtbKd2QVShaRUxMD8OBEyIu9RPKYMTVsmQpoP0z0iGSMiao30nXTjx9sD7OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620555;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=wLNK/RYAvirAcqczGJOgy/4ya1siCYpdwjSVFQZuSo0=;
	b=ywAWgv0aL9acVIbO+Uyp+08jAsLO8LG+8ln+4+B+XIKW3X/YbfmVtLOnqsPaT7WIh+Dd
	 mE10K1KgFsnPhB51PQaZ6qJHzQMiGAXUING7vVbpf5QuKfeNP1IYOY9/VqbliRXTMy2gt
	 2JiAxggnqftHRa2bUpEZGD9l1yjuibiVfn+2swg1yfRjuPH3kOS2L1VBXGY/HCobTqYQf
	 wu19jv+ubLnrUaH0l6sZnXlKq+Cms3Q/VwE29xNdpVDE5pjK0iErVhbHQjZNNbRcdI3+8
	 qSU2yUHJRaouG5vUmsqlFRzfFY5nSsCnAN2iWL+Z9weHvZzRsOdXGy3D+g4dCNq6VyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E05F606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 19:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E05F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-574d803e863so979915b6e.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 11:02:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620554; x=1798225354;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLNK/RYAvirAcqczGJOgy/4ya1siCYpdwjSVFQZuSo0=;
        b=KhqpX74xBUIdNQdqs9yR6KoIfds18276dvY1tlIigc+m9pBS7Cii09fs4OhLqovYKD
         maD1riSv5weCyzmGTEkhG9braMgmDOcdc7zbfqxUk32tpdrJ7rv2Oc5rkhbh99hoA/bn
         8HaBICLi0bohm67jkRNdK6QiDjHRa56VfsiSBNFgGbzSoqSYxPw2m4EWPgP3VEz1gOuV
         TAgwYrmoddUdrhWuQORN/Uo4Ya6gsOIXusz2ZpigDIOGLgzBWhdlR6wRPqy+q0pFCRbc
         QpoiIlGrZQRl88jrZ3vB5b2LTg/QG51tk0Wf0nTM6zm/lrS6MiUw0Iv6aAl72Y7F79d7
         +XVA==
X-Forwarded-Encrypted: i=1; AL+hErEQdzsGDXpAcp/hqVWTmibpE2PzrZG5LtNKu84XDIQPn36vY+16IKke5iU4BPhE+2YBHZriaPGtqr200MCm@vger.kernel.org
X-Gm-Message-State: AB4q+uFBHus4QH7LEAKBlVAfBg8nKyy/7BIRlWN/D1B9h3MPTlIF0vcZ
	b8ZSLjDf8I07XC+7mH8Cu7v+TPKF3IkgTHJc/YOA2iVtmjsH2zbIJmcs+ixUeIuwNQxypJAfHCw
	q7fEoOQ3xqF0YOWwi/SeJibBBgocgAEefdLq6vqbsnaCVQN97mfoepKfrGvA=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a1:b0:55c:888:30ff with SMTP id
 5614622812f47-583c02cc820mr2521197b6e.45.1797620554150; Fri, 18 Dec 2026
 11:02:34 -0800 (PST)
Date: Fri, 18 Dec 2026 11:02:34 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b25834a.af7fe4bc.22b2d3.0002.GAE@google.com>
Subject: [syzbot] [fs?] KCSAN: data-race in link_path_walk / posix_acl_update_mode
From: syzbot <syzbot+84895c968917cfd252e0@syzkaller.appspotmail.com>
To: brauner@kernel.org, jack@suse.cz, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	viro@zeniv.linux.org.uk
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    d74658b96e25 Merge tag 'drm-fixes-2026-12-16' of https://g..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=149317d9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
dashboard link: https://syzkaller.appspot.com/bug?extid=84895c968917cfd252e0
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/997031f67b02/disk-d74658b9.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/c62156605e32/vmlinux-d74658b9.xz
kernel image: https://storage.googleapis.com/syzbot-assets/69e3e5b1280f/bzImage-d74658b9.xz

AI-generated root cause summary:
`posix_acl_update_mode()` writes to `inode->i_mode` (via `mode_p` passed by
`simple_set_acl()`) using an unmarked 2-byte store under `inode_lock()`, while
`link_path_walk()` -> `may_lookup()` -> `lookup_inode_permission_may_exec()`
concurrently reads `inode->i_mode` locklessly (without holding `inode->i_rwsem`
during RCU-walk or ref-walk) using an unmarked load. Because neither the writer
(`fs/posix_acl.c:727`) nor the lockless reader (`fs/namei.c:701`) uses
`WRITE_ONCE()` / `READ_ONCE()`, KCSAN reports a data race on the 2-byte
`umode_t` field.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=84895c968917cfd252e0

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+84895c968917cfd252e0@syzkaller.appspotmail.com

==================================================================
BUG: KCSAN: data-race in link_path_walk / posix_acl_update_mode

write to 0xffff888125baf6e0 of 2 bytes by task 9461 on cpu 0:
 posix_acl_update_mode+0x23d/0x2b0 fs/posix_acl.c:727
 simple_set_acl+0x65/0x120 fs/posix_acl.c:1029
 set_posix_acl fs/posix_acl.c:961 [inline]
 vfs_set_acl+0x68a/0x880 fs/posix_acl.c:1140
 do_set_acl+0xa9/0x140 fs/posix_acl.c:1285
 do_setxattr fs/xattr.c:659 [inline]
 file_setxattr+0x171/0x1b0 fs/xattr.c:672
 path_setxattrat+0x286/0x320 fs/xattr.c:732
 __do_sys_fsetxattr fs/xattr.c:782 [inline]
 __se_sys_fsetxattr fs/xattr.c:779 [inline]
 __x64_sys_fsetxattr+0x6b/0x80 fs/xattr.c:779
 x64_sys_call+0x1a88/0x2550 arch/x86/include/generated/asm/syscalls_64.h:191
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff888125baf6e0 of 2 bytes by task 9500 on cpu 1:
 lookup_inode_permission_may_exec fs/namei.c:701 [inline]
 may_lookup fs/namei.c:1967 [inline]
 link_path_walk+0x1ab/0xde0 fs/namei.c:2610
 path_lookupat+0x53/0x4c0 fs/namei.c:2818
 filename_lookup+0x18f/0x390 fs/namei.c:2848
 do_fchownat+0xa0/0x210 fs/open.c:849
 __do_sys_fchownat fs/open.c:868 [inline]
 __se_sys_fchownat fs/open.c:865 [inline]
 __x64_sys_fchownat+0x64/0x80 fs/open.c:865
 x64_sys_call+0x192d/0x2550 arch/x86/include/generated/asm/syscalls_64.h:261
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

value changed: 0x41c0 -> 0x41a7

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 9500 Comm: syz.0.1104 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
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
