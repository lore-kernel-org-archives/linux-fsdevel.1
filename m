Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228945;
	b=JDCLRCRngrIMEU7ITDae8S+R+p8/Ps+RZlCkzAUWbn6Os4fc4BvUp2yZLNwbym5/DASX
	 d4gw8d7PPuVTrNX26MxsuKl8dgp5Yz8ETMLzWN3sZG9e4zGSpBIEh+1idi+Z12SeGtgOO
	 rQ0riEmyHihCJVy1mC84ZrRuX17hcdKk6n1QNs4XqTRNQoUDKGxiDaPTaw1NKVuVD7meD
	 sFYMkYB5/f6cK4SKCj6S5QNf2r/Znvp5lurg86g4yhl7Zlci8Za4gxTvMRH25Dnw9UYeR
	 8dY/Z8vKLAADP6r2S8Y1JEF/g4FnAz8oGDotIGjyzkHj7kzRHARmC/FdXIIVdmSTv0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228945;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=N2c3sCpBGtEcTZAQlwUY8R4yxwQCJYplvp3onSJbrzQ=;
	b=Ea5JMaZioYKY7vSrY0396uRYHqTDmAgL46IRkzC/Kkxz9ysCEnUwmelTj0J6cSdDYKoE
	 4kFAOn58P7wgDTs1NAWImrO0np05hjRtFGbFxywS5Al4Vnwm9f16w9ZWtRK+ZPzqeuBQB
	 dH2DnBp/mmWO4HYIMo1EvSqj6L6lEdc65kM0YLbbIZc+fOumxRqKBhQJkz4144ADuj3F3
	 HTha43Fngqs0oYElT8gXBoPMyMne7wR+qfxQoy8sH+/UjP+qtBwGmJj7PktMejBJksh5U
	 ifCPkrqpVOtc7Pbr8tlL+OMWps9scVJoaNAWwDDNApvNOuLf6PUqAjOtXE7tR2jGzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95629606A329
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 06:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95629606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-7033e26cb19so1031468eaf.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 22:15:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228943; x=1797833743;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2c3sCpBGtEcTZAQlwUY8R4yxwQCJYplvp3onSJbrzQ=;
        b=mKyeNIhcGKihppHFtp+VLe1QoyBnHCMSgpHzkfKiZPLV1At9kl4qsxlp2asjwUOS40
         Vp55w0jRe9CPWupudLsc+x6hL7Yqf7r0eKjN6EyuYd+yVg0w2uw2/HYDd0Fbf/Wg2Bx8
         YKZbU2diULVgbRLifCgf+ZnjBvKsaboKfABJ6268NLd8q2PLN5gJOuuLoxAT/uTilZNu
         6/8annr1xIPlf7izS/UJyQSui2Nwm7L+QB3entITK7cf9R3UM9HxsU6Tz3T0iIYJHRZu
         k9bRMhvtZGXMcZEtDBFXOfr0a737trBDHI14+TJe/0ENc84iXe0sS083WPMwqUDWSZPy
         NIEA==
X-Forwarded-Encrypted: i=1; AL+hErFnZJymJXXPL8dR9sBu1Wz+M/4xR6+suEghzzw6hL4W1EERs21jhIiTgq0WYkFWmk8w6KKZWHNP0jlhd9vF@vger.kernel.org
X-Gm-Message-State: APuU4Z8CVG15NUFPCVAjCbA8V6NrygkCKJ0X7lcC7ezq05bDFhUSKIjw
	h2cHPLN7/3ke70sAN2qr8bZOqGHTwxYikm+HIqXQwe3vN2cFqCDVFHHpKov75+xpbIgG0VIWVkO
	mBqlXxHlpjrdr5V9EndMVI4jV+TczJAgCwGTHBUC2BA3N9VmGeaBtws/b9AU=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:6ac3:b0:6ff:3c22:3053 with SMTP id
 006d021491bc7-71c5fc70438mr5761163eaf.51.1797228943618; Sun, 13 Dec 2026
 22:15:43 -0800 (PST)
Date: Sun, 13 Dec 2026 22:15:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f898f.77af066b.f53e0.01e7.GAE@google.com>
Subject: [syzbot] [fs?] [mm?] KCSAN: data-race in xas_create / xas_find_marked (8)
From: syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, jack@suse.cz, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	syzkaller-bugs@googlegroups.com, willy@infradead.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c7e6e95444f8 Merge tag 'ksmbd-for-7.4-rc7' of git://git.ke..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=12119d6d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
dashboard link: https://syzkaller.appspot.com/bug?extid=3a6ef48975242c6cabb2
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/9d876320e666/disk-c7e6e954.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/7205595b4e60/vmlinux-c7e6e954.xz
kernel image: https://storage.googleapis.com/syzbot-assets/a6b3a010537e/bzImage-c7e6e954.xz

AI-generated root cause summary:
In `lib/xarray.c`, `xas_expand()` writes `xa_to_node(head)->offset = 0` under
`xa_lock` concurrently with lockless RCU walkers such as `xas_find_marked()`
reading `xas->xa_node->offset` before `xa_parent()`. Because `xas_alloc()`
leaves `node->offset` uninitialized (retaining any prior slab value) when
allocating a root node with `parent == NULL`, and `xas_find_marked()` reads
`node->offset` without `READ_ONCE()` or ordering against `xa_parent()`, a
lockless RCU reader ascending from a root node as the tree expands triggers a
KCSAN data race and can observe a stale `offset` alongside the newly installed
`parent`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3a6ef48975242c6cabb2

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com

loop1: detected capacity change from 0 to 49152
EXT4-fs (loop1): Filesystem with casefold feature cannot be mounted without CONFIG_UNICODE
==================================================================
BUG: KCSAN: data-race in xas_create / xas_find_marked

write to 0xffff8881073f7241 of 1 bytes by task 18004 on cpu 0:
 xas_expand lib/xarray.c:621 [inline]
 xas_create+0x685/0xbf0 lib/xarray.c:662
 xas_store+0x6f/0xd20 lib/xarray.c:796
 __filemap_add_folio+0x704/0xa30 mm/filemap.c:914
 filemap_add_folio+0x1e0/0x3c0 mm/filemap.c:970
 page_cache_ra_unbounded+0x1a4/0x3f0 mm/readahead.c:293
 do_page_cache_ra mm/readahead.c:348 [inline]
 force_page_cache_ra+0x190/0x1d0 mm/readahead.c:378
 page_cache_sync_ra+0x133/0x580 mm/readahead.c:602
 filemap_get_pages+0x314/0x1020 mm/filemap.c:2743
 filemap_read+0x20d/0x8d0 mm/filemap.c:2853
 blkdev_read_iter+0x29c/0x390 block/fops.c:892
 new_sync_read fs/read_write.c:473 [inline]
 vfs_read+0x6ac/0x7d0 fs/read_write.c:554
 ksys_read+0xdc/0x1a0 fs/read_write.c:696
 __do_sys_read fs/read_write.c:705 [inline]
 __se_sys_read fs/read_write.c:703 [inline]
 __x64_sys_read+0x40/0x50 fs/read_write.c:703
 x64_sys_call+0x2135/0x2550 arch/x86/include/generated/asm/syscalls_64.h:1
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff8881073f7241 of 1 bytes by task 18368 on cpu 1:
 xas_find_marked+0x42f/0x650 lib/xarray.c:1500
 find_get_entry mm/filemap.c:2116 [inline]
 filemap_get_folios_tag+0xf8/0x420 mm/filemap.c:2382
 __filemap_fdatawait_range mm/filemap.c:522 [inline]
 filemap_write_and_wait_range+0x202/0x2f0 mm/filemap.c:691
 filemap_write_and_wait include/linux/pagemap.h:64 [inline]
 sync_blockdev+0x35/0x50 block/bdev.c:275
 kill_block_super+0x3c/0x70 fs/super.c:1854
 ext4_kill_sb+0x66/0x80 fs/ext4/super.c:7638
 deactivate_locked_super+0x89/0x150 fs/super.c:558
 get_tree_bdev_flags+0x2b3/0x300 fs/super.c:1823
 get_tree_bdev+0x1f/0x30 fs/super.c:1844
 ext4_get_tree+0x1c/0x30 fs/ext4/super.c:5989
 vfs_get_tree+0x57/0x1d0 fs/super.c:1881
 fc_mount fs/namespace.c:1282 [inline]
 do_new_mount_fc fs/namespace.c:3941 [inline]
 do_new_mount+0x288/0x730 fs/namespace.c:4017
 path_mount+0x4ad/0xba0 fs/namespace.c:4368
 do_mount fs/namespace.c:4381 [inline]
 __do_sys_mount fs/namespace.c:4608 [inline]
 __se_sys_mount+0x28c/0x2e0 fs/namespace.c:4585
 __x64_sys_mount+0x67/0x80 fs/namespace.c:4585
 x64_sys_call+0xc3b/0x2550 arch/x86/include/generated/asm/syscalls_64.h:166
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 18368 Comm: syz.1.5353 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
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
