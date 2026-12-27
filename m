Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393006;
	b=X487pdIgR4tLIRPE4bklDC7ey2bHCjf9y3C32lZhDBI25XXd8HsEX3XJcXacR2OhB0DL
	 nmZ0Eg/oP0OFsskwP1F4eEWKe+RsD8eXX7UxztqYh+5Zm3+H5c394pB53w2z7REDfskRL
	 F3vgTPN41wWbM3zhw+NjeNf93rtlWw3UlYdMoEBoEyA6O8iXq58oi9RA29rgKy7+LtndA
	 zGPU7g1O/FyXdyDmUOrYhyBuh5akHj6RmxXSCbVzzynFJ2COs7VydHltyuJD0A6+QStPu
	 FPskshvApyPlczxtbnrguJVaSoTLhhWPfwxrsvY/EtSQ3UQSYQKRxtWhqZ47O5v9erQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393006;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=YTx3XhO8sPKoFUG16ccM2rlJ1IoGyP9+icKG02NVvZI=;
	b=uTxVx08mBCOlXoIyFkFtZ2bEeIoSYBSFpeJ05vEM09ysuBwy6kCb/rlQkDcmVDaNpQU7
	 YaHqiSuiEVUuPSgs2+l0IXIz8Nnpex9qkDiCCfDM5VOm+cNHZ1G0qcemkEu71FRARNKic
	 I5rA7oEwc5UdjMWvqIyQ5uDGBjn0R8PyRVZ/b0sLAPk/zT5kMEcmT9zzDk85FXa7dNks/
	 rZtRwg3HmsAU0A7QQsS1iVdNaXjdS27U6F3V1HI4y3lYm4Im5WMhxVJbvsjtif+mLblRl
	 jz1VzdzuVRLpvjlsj+T3lNX0PE4LzuLpMT+7UA+czpy1DbN73jNaHRvSWquR4WmfF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84915606A31F
	for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 17:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84915606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-4b94bb43008so531060b6e.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 09:36:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798393004; x=1798997804;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTx3XhO8sPKoFUG16ccM2rlJ1IoGyP9+icKG02NVvZI=;
        b=hpciFj3mb3uD6klR/GahqhZdelkAib8nA//eTZvLM2UTyNDXAFMvnwBKHlaatsmGrH
         lqqD/bcb0j433e25Z8bkB/yc13Kj27npPGyXPrLuHwnoeBkW7D9foA6IFxs0WpBeeo+F
         SGAx3LpO8uVVqpKFjmOvlXsKflB0+VeeHBV8oeMFvk1+NksRLQX+FzbE1ydxvr8mrYW0
         Okuw5WKxlB5sg3xLz7GiNoeMtVM+VnSjCzVLeHeJvz8tWCzR/esQj5zLeFvJdm2/1eg7
         jHbCB5e1nOpol0m7R7e4gVfHRBZ/YZ9IydA8eMOJqb1K2V0yT3gmlQt1V0n8fSSPji5h
         te+g==
X-Gm-Message-State: AB4q+uEppkvCJAk+lghnW5FLohdmTraKxC4jWFQQ6uuuQzMvnGx0pQYI
	oNdAugmeHXtRIxIcSvpsdd5C94Tu0QiDqKLyyE7XQ5oFS8bWbJpWDyj5vdoUOQFJY9VRihx17Lt
	/F2G437m/SNhipH/APgI1B/7HnyLCTejrtCqd7RLwn33+KpyPP618pzNWcSpGgQ==
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:538d:b0:4e9:eb70:b98 with SMTP id
 5614622812f47-5899debaf08mr14825899b6e.32.1798393004620; Sun, 27 Dec 2026
 09:36:44 -0800 (PST)
Date: Sun, 27 Dec 2026 09:36:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b314cac.00b9346b.be1cf.0756.GAE@google.com>
Subject: [syzbot] [fs?] KASAN: use-after-free Read in sys_mount
From: syzbot <syzbot+f5c1c9e9db16ceed76b5@syzkaller.appspotmail.com>
To: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mikulas@artax.karlin.mff.cuni.cz, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel..=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D13ff605b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D41ab6eb5fd48c4b=
8
dashboard link: https://syzkaller.appspot.com/bug?extid=3Df5c1c9e9db16ceed7=
6b5
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Deb=
ian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/70d2ca6ecb7d/disk-=
a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/390ce71fc899/vmlinux-=
a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/cf209b69c5a9/bzI=
mage-a79543c1.xz

AI-generated root cause summary:
When an HPFS filesystem is mounted with `check=3Dnone` (`sb_chk =3D=3D 0`),
`hpfs_map_fnode()` (`fs/hpfs/map.c`) skips all validation of the on-disk `s=
truct
fnode`, including bounds checks on `ea_offs`, `acl_size_s`, `ea_size_s`, an=
d its
extended attribute list. `hpfs_get_ea()` (`fs/hpfs/ea.c:138`)=E2=80=94as we=
ll as
`hpfs_read_ea()` and `hpfs_set_ea()`=E2=80=94iterates from `fnode_ea(fnode)=
` to
`fnode_end_ea(fnode)` without performing any bounds validation of its own, =
so
attacker-controlled 16-bit values can push `fnode_ea(fnode)` up to `0x1fffe=
`
bytes and `fnode_end_ea(fnode)` up to `0x2fffd` bytes past the 512-byte sec=
tor
buffer. This causes `strcmp(ea->name, key)` and `next_ea(ea)`/`ea_valuelen(=
ea)`
to walk out of bounds past the backing `buffer_head` page into adjacent
direct-map memory; in the reported crash, that lands on a freed buddy page
previously used by `shmem` (pfn `0x50883`), causing KASAN to report a
use-after-free. Even with `sb_chk !=3D 0` (the default `check=3Dnormal`),
`hpfs_map_fnode()` fails to verify that at least 4 bytes remain before call=
ing
`next_ea(ea)` and does not check that `ea->name` is NUL-terminated within
`ea_end`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3Df5c1c9e9d=
b16ceed76b5

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+f5c1c9e9db16ceed76b5@syzkaller.appspotmail.com

hpfs: filesystem error: invalid number of hotfixes: 2066844986, used: 20668=
44985; already mounted read-only
hpfs: filesystem error: improperly stopped
hpfs: filesystem error: warning: spare dnodes used, try chkdsk
hpfs: You really don't want any checks? You are crazy...
hpfs: hpfs_map_sector(): read error
hpfs: code page support is disabled
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KASAN: use-after-free in strcmp+0xa7/0xb0 lib/string.c:265
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 do_mount fs/namespace.c:4534 [inline]
 __do_sys_mount fs/namespace.c:4761 [inline]
 __se_sys_mount fs/namespace.c:4738 [inline]
 __x64_sys_mount+0x293/0x310 fs/namespace.c:4738
 hpfs_read_inode+0x706/0x11c0 fs/hpfs/inode.c:63
The buggy address belongs to the physical page:
Read of size 1 at addr ffff8880508838a4 by task syz.4.553/8343

CPU: 0 UID: 0 PID: 8343 Comm: syz.4.553 Tainted: G    B                syzk=
aller #0 PREEMPT(full)=20
Tainted: [B]=3DBAD_PAGE
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 ea_valuelen fs/hpfs/hpfs_fn.h:147 [inline]
 next_ea fs/hpfs/hpfs_fn.h:152 [inline]
 hpfs_get_ea+0xae2/0xc20 fs/hpfs/ea.c:138
 hpfs_fill_super+0x1222/0x1f50 fs/hpfs/super.c:659
 get_tree_bdev_flags+0x392/0x630 fs/super.c:2111
 vfs_get_tree+0x92/0x320 fs/super.c:2171
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount fs/namespace.c:4170 [inline]
 path_mount+0x794/0x2780 fs/namespace.c:4521
 do_mount fs/namespace.c:4534 [inline]
 __do_sys_mount fs/namespace.c:4761 [inline]
 __se_sys_mount fs/namespace.c:4738 [inline]
 __x64_sys_mount+0x293/0x310 fs/namespace.c:4738
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x42 pfn:0x50883
flags: 0xfff00000000000(node=3D0|zone=3D1|lastcpupid=3D0x7ff)
raw: 00fff00000000000 ffffea0001447d48 ffffea0001aac008 0000000000000000
raw: 0000000000000042 0000000000000000 00000000ffffffff 0000000000000000
page dumped because: kasan: bad access detected
page_owner tracks the page as freed
page last allocated via order 0, migratetype Movable, gfp_mask 0x140cca(GFP=
_HIGHUSER_MOVABLE|__GFP_COMP), pid 8278, tgid 8277 (syz.0.533), ts 25824212=
0330
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0xfd/0x120 mm/page_alloc.c:1893
 prep_new_page mm/page_alloc.c:1901 [inline]
 get_page_from_freelist+0xf24/0x31b0 mm/page_alloc.c:4030
 __alloc_frozen_pages_noprof+0x2b0/0x3070 mm/page_alloc.c:5577
 dput+0x1f/0x30 fs/dcache.c:1111
 __fput+0x515/0xb50 fs/file_table.c:520
 task_work_run+0x150/0x240 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x1d8/0x710 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [in=
line]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x661/0x7b0 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Memory state around the buggy address:
 ffff888050883780: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 ffff888050883800: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>ffff888050883880: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 hpfs_read_inode+0x706/0x11c0 fs/hpfs/inode.c:63
 vfs_get_tree+0x92/0x320 fs/super.c:2171
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
Code: 48 c7 c2 e8 ff ff ff f7 d8 64 89 02 b8 ff ff ff ff c3 66 2e 0f 1f 84 =
00 00 00 00 00 0f 1f 40 00 49 89 ca b8 a5 00 00 00 0f 05 <48> 3d 01 f0 ff f=
f 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
R10: 0000000003a00041 R11: 0000000000000246 R12: 0000200000000040
R13: 00007f1a75e5aea0 R14: 0000000000009e22 R15: 00002000000000c0
 </TASK>

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x42 pfn:0x50883
flags: 0xfff00000000000(node=3D0|zone=3D1|lastcpupid=3D0x7ff)
page_owner tracks the page as freed
page last allocated via order 0, migratetype Movable, gfp_mask 0x140cca(GFP=
_HIGHUSER_MOVABLE|__GFP_COMP), pid 8278, tgid 8277 (syz.0.533), ts 25824212=
0330
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0xfd/0x120 mm/page_alloc.c:1893
 prep_new_page mm/page_alloc.c:1901 [inline]
 get_page_from_freelist+0xf24/0x31b0 mm/page_alloc.c:4030
 __alloc_frozen_pages_noprof+0x2b0/0x3070 mm/page_alloc.c:5577
 alloc_pages_mpol+0x201/0x560 mm/mempolicy.c:2577
 folio_alloc_mpol_noprof+0x36/0x270 mm/mempolicy.c:2596
 shmem_alloc_folio+0x135/0x160 mm/shmem.c:2257
 shmem_alloc_and_add_folio+0x371/0xd40 mm/shmem.c:2299
 shmem_get_folio_gfp+0x69c/0x1af0 mm/shmem.c:2913
 shmem_get_folio mm/shmem.c:3015 [inline]
 shmem_write_begin+0x1a4/0x420 mm/shmem.c:3697
 generic_perform_write+0x2e5/0xaa0 mm/filemap.c:4426
 shmem_file_write_iter+0x10e/0x140 mm/shmem.c:3872
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:672
 ksys_write+0x12a/0x250 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
page last free pid 5653 tgid 5653 ts 264011006208 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1435 [inline]
 free_unref_folios+0xa62/0x17c0 mm/page_alloc.c:3051
 folios_put_refs+0x4ad/0x6d0 mm/folio.c:1068
 folio_batch_release include/linux/folio_batch.h:106 [inline]
 shmem_undo_range+0x4d5/0x1780 mm/shmem.c:1437
 shmem_truncate_range mm/shmem.c:1582 [inline]
 shmem_evict_inode+0x3b1/0xc30 mm/shmem.c:1726
 evict+0x403/0xb90 fs/inode.c:829
 iput_final fs/inode.c:2036 [inline]
 iput.part.0+0x989/0x1050 fs/inode.c:2085
 iput+0x30/0x40 fs/inode.c:2051
 dentry_unlink_inode+0x403/0x4d0 fs/dcache.c:510
 dentry_kill+0x25d/0xd30 fs/dcache.c:899
 finish_dput fs/dcache.c:1075 [inline]
 dput.part.0+0xd2/0x240 fs/dcache.c:1116
 dput+0x1f/0x30 fs/dcache.c:1111
 __fput+0x515/0xb50 fs/file_table.c:520
 task_work_run+0x150/0x240 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x1d8/0x710 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [in=
line]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x661/0x7b0 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Memory state around the buggy address:
 ffff888050883780: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 ffff888050883800: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>ffff888050883880: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
                                  ^
 ffff888050883900: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 ffff888050883980: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KASAN: use-after-free in next_ea fs/hpfs/hpfs_fn.h:152 [inline]
BUG: KASAN: use-after-free in hpfs_get_ea+0xb0d/0xc20 fs/hpfs/ea.c:138
Read of size 1 at addr ffff8880508838a8 by task syz.4.553/8343

CPU: 0 UID: 0 PID: 8343 Comm: syz.4.553 Tainted: G    B                syzk=
aller #0 PREEMPT(full)=20
Tainted: [B]=3DBAD_PAGE
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_address_description mm/kasan/report.c:378 [inline]
 print_report+0x13d/0x4b0 mm/kasan/report.c:482
 kasan_report+0xdf/0x1c0 mm/kasan/report.c:595
 hpfs_fill_super+0x1222/0x1f50 fs/hpfs/super.c:659
 vfs_get_tree+0x92/0x320 fs/super.c:2171
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount fs/namespace.c:4170 [inline]
 path_mount+0x794/0x2780 fs/namespace.c:4521
RSP: 002b:00007f1a75e5ae58 EFLAGS: 00000246 ORIG_RAX: 00000000000000a5
R10: 0000000003a00041 R11: 0000000000000246 R12: 0000200000000040
flags: 0xfff00000000000(node=3D0|zone=3D1|lastcpupid=3D0x7ff)
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0xfd/0x120 mm/page_alloc.c:1893
 prep_new_page mm/page_alloc.c:1901 [inline]
 get_page_from_freelist+0xf24/0x31b0 mm/page_alloc.c:4030
 alloc_pages_mpol+0x201/0x560 mm/mempolicy.c:2577
 folio_alloc_mpol_noprof+0x36/0x270 mm/mempolicy.c:2596
 shmem_alloc_folio+0x135/0x160 mm/shmem.c:2257
 shmem_alloc_and_add_folio+0x371/0xd40 mm/shmem.c:2299
 shmem_get_folio_gfp+0x69c/0x1af0 mm/shmem.c:2913
 shmem_get_folio mm/shmem.c:3015 [inline]
 shmem_write_begin+0x1a4/0x420 mm/shmem.c:3697
 generic_perform_write+0x2e5/0xaa0 mm/filemap.c:4426
 shmem_file_write_iter+0x10e/0x140 mm/shmem.c:3872
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:672
 ksys_write+0x12a/0x250 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
page last free pid 5653 tgid 5653 ts 264011006208 stack trace:
 task_work_run+0x150/0x240 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x1d8/0x710 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [in=
line]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x661/0x7b0 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Memory state around the buggy address:
 ffff888050883780: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 ffff888050883800: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>ffff888050883880: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
                                  ^
 ffff888050883900: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 ffff888050883980: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KASAN: use-after-free in ea_valuelen fs/hpfs/hpfs_fn.h:147 [inline]
BUG: KASAN: use-after-free in next_ea fs/hpfs/hpfs_fn.h:152 [inline]
BUG: KASAN: use-after-free in hpfs_get_ea+0xae2/0xc20 fs/hpfs/ea.c:138
Read of size 1 at addr ffff8880508838a9 by task syz.4.553/8343

CPU: 0 UID: 0 PID: 8343 Comm: syz.4.553 Tainted: G    B                syzk=
aller #0 PREEMPT(full)=20
raw: 0000000000000042 0000000000000000 00000000ffffffff 0000000000000000
page dumped because: kasan: bad access detected
 shmem_get_folio mm/shmem.c:3015 [inline]
 shmem_write_begin+0x1a4/0x420 mm/shmem.c:3697
 generic_perform_write+0x2e5/0xaa0 mm/filemap.c:4426
 shmem_file_write_iter+0x10e/0x140 mm/shmem.c:3872
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x1d8/0x710 kernel/entry/common.c:101
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KASAN: use-after-free in ea_valuelen fs/hpfs/hpfs_fn.h:147 [inline]
BUG: KASAN: use-after-free in next_ea fs/hpfs/hpfs_fn.h:152 [inline]
BUG: KASAN: use-after-free in hpfs_get_ea+0xafa/0xc20 fs/hpfs/ea.c:138
Tainted: [B]=3DBAD_PAGE
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
 hpfs_fill_super+0x1222/0x1f50 fs/hpfs/super.c:659
Code: 48 c7 c2 e8 ff ff ff f7 d8 64 89 02 b8 ff ff ff ff c3 66 2e 0f 1f 84 =
00 00 00 00 00 0f 1f 40 00 49 89 ca b8 a5 00 00 00 0f 05 <48> 3d 01 f0 ff f=
f 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
 dentry_unlink_inode+0x403/0x4d0 fs/dcache.c:510
 ffff888050883800: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 ffff888050883980: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
Call Trace:
 vfs_get_tree+0x92/0x320 fs/super.c:2171
RSP: 002b:00007f1a75e5ae58 EFLAGS: 00000246 ORIG_RAX: 00000000000000a5
 shmem_get_folio_gfp+0x69c/0x1af0 mm/shmem.c:2913
 print_address_description mm/kasan/report.c:378 [inline]
 print_report+0x13d/0x4b0 mm/kasan/report.c:482
 vfs_get_tree+0x92/0x320 fs/super.c:2171
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount fs/namespace.c:4170 [inline]
 path_mount+0x794/0x2780 fs/namespace.c:4521
 do_mount fs/namespace.c:4534 [inline]
 __do_sys_mount fs/namespace.c:4761 [inline]
 __se_sys_mount fs/namespace.c:4738 [inline]
 __x64_sys_mount+0x293/0x310 fs/namespace.c:4738
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f1a74faaf3a
Code: 48 c7 c2 e8 ff ff ff f7 d8 64 89 02 b8 ff ff ff ff c3 66 2e 0f 1f 84 =
00 00 00 00 00 0f 1f 40 00 49 89 ca b8 a5 00 00 00 0f 05 <48> 3d 01 f0 ff f=
f 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f1a75e5ae58 EFLAGS: 00000246 ORIG_RAX: 00000000000000a5
RAX: ffffffffffffffda RBX: 00007f1a75e5aee0 RCX: 00007f1a74faaf3a
RDX: 0000200000000000 RSI: 0000200000000040 RDI: 00007f1a75e5aea0
flags: 0xfff00000000000(node=3D0|zone=3D1|lastcpupid=3D0x7ff)
 shmem_get_folio mm/shmem.c:3015 [inline]
 shmem_write_begin+0x1a4/0x420 mm/shmem.c:3697
 generic_perform_write+0x2e5/0xaa0 mm/filemap.c:4426
 folios_put_refs+0x4ad/0x6d0 mm/folio.c:1068
Read of size 1 at addr ffff8880508838ae by task syz.4.553/8343
raw: 0000000000000042 0000000000000000 00000000f0000000 0000000000000000
page dumped because: kasan: bad access detected
page_owner tracks the page as freed
 shmem_alloc_and_add_folio+0x371/0xd40 mm/shmem.c:2299
 shmem_get_folio_gfp+0x69c/0x1af0 mm/shmem.c:2913
 shmem_get_folio mm/shmem.c:3015 [inline]
 shmem_write_begin+0x1a4/0x420 mm/shmem.c:3697
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:672
 ksys_write+0x12a/0x250 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
page last free pid 5653 tgid 5653 ts 264011006208 stack trace:
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [in=
line]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x661/0x7b0 arch/x86/entry/syscall_64.c:107
Call Trace:
 hpfs_read_inode+0x706/0x11c0 fs/hpfs/inode.c:63
 hpfs_fill_super+0x1222/0x1f50 fs/hpfs/super.c:659
RAX: ffffffffffffffda RBX: 00007f1a75e5aee0 RCX: 00007f1a74faaf3a
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0xfd/0x120 mm/page_alloc.c:1893
 iput+0x30/0x40 fs/inode.c:2051
 <TASK>
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount fs/namespace.c:4170 [inline]
 path_mount+0x794/0x2780 fs/namespace.c:4521
R10: 0000000003a00041 R11: 0000000000000246 R12: 0000200000000040
 alloc_pages_mpol+0x201/0x560 mm/mempolicy.c:2577
 folio_alloc_mpol_noprof+0x36/0x270 mm/mempolicy.c:2596
 dput+0x1f/0x30 fs/dcache.c:1111
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KASAN: use-after-free in next_ea fs/hpfs/hpfs_fn.h:152 [inline]
BUG: KASAN: use-after-free in hpfs_get_ea+0xb0d/0xc20 fs/hpfs/ea.c:138
Read of size 1 at addr ffff8880508838b2 by task syz.4.553/8343

CPU: 0 UID: 0 PID: 8343 Comm: syz.4.553 Tainted: G    B                syzk=
aller #0 PREEMPT(full)=20
Tainted: [B]=3DBAD_PAGE
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_address_description mm/kasan/report.c:378 [inline]
 print_report+0x13d/0x4b0 mm/kasan/report.c:482
 kasan_report+0xdf/0x1c0 mm/kasan/report.c:595
 next_ea fs/hpfs/hpfs_fn.h:152 [inline]
 hpfs_get_ea+0xb0d/0xc20 fs/hpfs/ea.c:138
RSP: 002b:00007f1a75e5ae58 EFLAGS: 00000246 ORIG_RAX: 00000000000000a5
RAX: ffffffffffffffda RBX: 00007f1a75e5aee0 RCX: 00007f1a74faaf3a
RDX: 0000200000000000 RSI: 0000200000000040 RDI: 00007f1a75e5aea0
RBP: 0000200000000000 R08: 00007f1a75e5aee0 R09: 0000000003a00041
R10: 0000000003a00041 R11: 0000000000000246 R12: 0000200000000040
 folio_alloc_mpol_noprof+0x36/0x270 mm/mempolicy.c:2596
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
Tainted: [B]=3DBAD_PAGE
page dumped because: kasan: bad access detected
 __fput+0x515/0xb50 fs/file_table.c:520
BUG: KASAN: use-after-free in strcmp+0xa7/0xb0 lib/string.c:265
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount fs/namespace.c:4170 [inline]
 path_mount+0x794/0x2780 fs/namespace.c:4521


page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x42 pfn:0x50883
Tainted: [B]=3DBAD_PAGE
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
 shmem_alloc_folio+0x135/0x160 mm/shmem.c:2257
 ksys_write+0x12a/0x250 fs/read_write.c:724
Tainted: [B]=3DBAD_PAGE
flags: 0xfff00000000000(node=3D0|zone=3D1|lastcpupid=3D0x7ff)
 shmem_file_write_iter+0x10e/0x140 mm/shmem.c:3872
page_owner tracks the page as freed
 shmem_file_write_iter+0x10e/0x140 mm/shmem.c:3872
page last free pid 5653 tgid 5653 ts 264011006208 stack trace:
RSP: 002b:00007f1a75e5ae58 EFLAGS: 00000246 ORIG_RAX: 00000000000000a5
RAX: ffffffffffffffda RBX: 00007f1a75e5aee0 RCX: 00007f1a74faaf3a
RDX: 0000200000000000 RSI: 0000200000000040 RDI: 00007f1a75e5aea0
RBP: 0000200000000000 R08: 00007f1a75e5aee0 R09: 0000000003a00041
R10: 0000000003a00041 R11: 0000000000000246 R12: 0000200000000040
R13: 00007f1a75e5aea0 R14: 0000000000009e22 R15: 00002000000000c0
 </TASK>

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x42 pfn:0x50883
flags: 0xfff00000000000(node=3D0|zone=3D1|lastcpupid=3D0x7ff)
 shmem_alloc_folio+0x135/0x160 mm/shmem.c:2257
 shmem_alloc_and_add_folio+0x371/0xd40 mm/shmem.c:2299
 ksys_write+0x12a/0x250 fs/read_write.c:724
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x1d8/0x710 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [in=
line]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x661/0x7b0 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 ffff888050883980: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
RAX: ffffffffffffffda RBX: 00007f1a75e5aee0 RCX: 00007f1a74faaf3a
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
 hpfs_fill_super+0x1222/0x1f50 fs/hpfs/super.c:659
 get_tree_bdev_flags+0x392/0x630 fs/super.c:2111
 vfs_get_tree+0x92/0x320 fs/super.c:2171
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount fs/namespace.c:4170 [inline]
 path_mount+0x794/0x2780 fs/namespace.c:4521
RIP: 0033:0x7f1a74faaf3a
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x42 pfn:0x50883
 dentry_kill+0x25d/0xd30 fs/dcache.c:899
 finish_dput fs/dcache.c:1075 [inline]
 dput.part.0+0xd2/0x240 fs/dcache.c:1116
 dput+0x1f/0x30 fs/dcache.c:1111
 __fput+0x515/0xb50 fs/file_table.c:520
 task_work_run+0x150/0x240 kernel/task_work.c:233

 hpfs_read_inode+0x706/0x11c0 fs/hpfs/inode.c:63
 hpfs_fill_super+0x1222/0x1f50 fs/hpfs/super.c:659
RAX: ffffffffffffffda RBX: 00007f1a75e5aee0 RCX: 00007f1a74faaf3a
RBP: 0000200000000000 R08: 00007f1a75e5aee0 R09: 0000000003a00041
flags: 0xfff00000000000(node=3D0|zone=3D1|lastcpupid=3D0x7ff)
 hpfs_fill_super+0x1222/0x1f50 fs/hpfs/super.c:659
R13: 00007f1a75e5aea0 R14: 0000000000009e22 R15: 00002000000000c0
 </TASK>

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x42 pfn:0x50883
flags: 0xfff00000000000(node=3D0|zone=3D1|lastcpupid=3D0x7ff)
page_type: f0(buddy)
raw: 00fff00000000000 ffffea0001a69fc8 ffffea0001aac008 0000000000000000
raw: 0000000000000042 0000000000000000 00000000f0000000 0000000000000000
page dumped because: kasan: bad access detected
page_owner tracks the page as freed
page last allocated via order 0, migratetype Movable, gfp_mask 0x140cca(GFP=
_HIGHUSER_MOVABLE|__GFP_COMP), pid 8278, tgid 8277 (syz.0.533), ts 25824212=
0330
 folio_batch_release include/linux/folio_batch.h:106 [inline]
 shmem_undo_range+0x4d5/0x1780 mm/shmem.c:1437
 shmem_truncate_range mm/shmem.c:1582 [inline]
 shmem_evict_inode+0x3b1/0xc30 mm/shmem.c:1726
 iput+0x30/0x40 fs/inode.c:2051
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
Call Trace:
 shmem_get_folio_gfp+0x69c/0x1af0 mm/shmem.c:2913
 iput_final fs/inode.c:2036 [inline]
 iput.part.0+0x989/0x1050 fs/inode.c:2085
 iput+0x30/0x40 fs/inode.c:2051
 dentry_unlink_inode+0x403/0x4d0 fs/dcache.c:510
 dentry_kill+0x25d/0xd30 fs/dcache.c:899
 finish_dput fs/dcache.c:1075 [inline]
 dput.part.0+0xd2/0x240 fs/dcache.c:1116
 dput+0x1f/0x30 fs/dcache.c:1111
 __fput+0x515/0xb50 fs/file_table.c:520
 task_work_run+0x150/0x240 kernel/task_work.c:233
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
hpfs: hpfs_map_sector(): read error
hpfs: hpfs_map_sector(): read error
----------------
Code disassembly (best guess):
   0:	48 c7 c2 e8 ff ff ff 	mov    $0xffffffffffffffe8,%rdx
   7:	f7 d8                	neg    %eax
   9:	64 89 02             	mov    %eax,%fs:(%rdx)
   c:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  11:	c3                   	ret
  12:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  19:	00 00 00
  1c:	0f 1f 40 00          	nopl   0x0(%rax)
  20:	49 89 ca             	mov    %rcx,%r10
  23:	b8 a5 00 00 00       	mov    $0xa5,%eax
  28:	0f 05                	syscall
* 2a:	48 3d 01 f0 ff ff    	cmp    $0xfffffffffffff001,%rax <-- trapping in=
struction
  30:	73 01                	jae    0x33
  32:	c3                   	ret
  33:	48 c7 c1 e8 ff ff ff 	mov    $0xffffffffffffffe8,%rcx
  3a:	f7 d8                	neg    %eax
  3c:	64 89 01             	mov    %eax,%fs:(%rcx)
  3f:	48                   	rex.W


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
