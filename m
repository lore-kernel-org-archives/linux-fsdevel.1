Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492753;
	b=i4bB99sZ/2rI5oE9fp1UAckVwkDwrZnKBb1F+DOgmhmsSLPnKphukcxnT7PeTGe+DMhP
	 YQ+Lmqb+dVF2Izs6GrTwfC11p3R483etKvrNq4xkR8aeQlqzmRe8BEmjjnRQRnSuILulx
	 x7vY98uMByLZmKz4/BjNdaL6nHIf5hNm+l28RMb8UeeePbnnL3h8dS+Eq+7jG1MdtUX6D
	 izPyCSiNUqe+eZlGqJeXfBfCOKgfhbPlBShf7rfSaAay1N7bPLWf52MP78U04Omu+llY7
	 QlU2J/gvVm3O3pRIqC5mGfS70oHzbCLsBqxmr2oKf9IYok1jMuwkT3C22sDJVC30Byw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492753;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=EeWHOC3D2p9BjBHkMWj8/4XqaCxtZkZNcqmU0xHt1MY=;
	b=Gdzuw8Ko1CnhMuTS76xjxQ9voAri/3WZq4AEBxFfHSOz91iICpFahcJz4aDfgwlOcbbz
	 HWXXSQ06QZxInod+rZ8I2lWD46lQJGZmwozgmfxP9ECgsied9+dNN43X78adM2UgxoC7m
	 TBpPvz+FollkODhvOFM57JXWzBfBTbRtnMHjRDb8x23RhyhpS6CPyemX2U8sPWdg+bWAL
	 n/gBKWHMAqhDwVd56NxwM3IzIuqxi/OaJn4+zwAMf0OP0KICEKZ+pWJ1TYhhfvsCAVL8P
	 VVbWBN5Byok+WP2H+bU9I50zOe7w2uRYWaMTko7nmppgoEPbo3xPaMPa9mtc/Bk6B/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E9B606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 07:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-568042aaf90so52567b6e.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 23:32:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492752; x=1798097552;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeWHOC3D2p9BjBHkMWj8/4XqaCxtZkZNcqmU0xHt1MY=;
        b=15FIb4F3eVG3HmxQ2CVlwya/hPptPF/QNUXP9VFMA0OmvVk76War56GPnoqgctOpl3
         PN2xylm12Tp8oYISkdsBpyIwC7mTya367NVbwgMBuZfLs3lO//3kkwG2N9iuaFAT+L08
         VvGSZAHdVKXF7FngbKF1ngSlNuwCQXjp4Ko2cR0fRjkh67E3h8/f1IXXb3v9DLCImnHl
         hrNKE6EHbORwhWwqDWKtJ1/mJF0e96fzzpBzhq2koixA/goNyA7dyuBTAMdnXVAEDYtM
         38iX0W0Jvbojj9KcX7qU8t+MgN/QCaQuENqGXX8Mb2jrvMfEBuvbiSl+QnvAl7XGPV7d
         iRUg==
X-Forwarded-Encrypted: i=1; AL+hErGDGieOBrthP9PWmsmEVL4oFpW6UKCSC3LNdvY49DINWkirNhTK74wssjd4riZ3RpcNCIuGndiQ3iKjR/h5@vger.kernel.org
X-Gm-Message-State: AB4q+uGu95lBwScVn+oyOe5KUKkuIW85TABP0eg2Z+D6CBbAgrjmEVwa
	yzNpAiVQ98c33IsOVilK7jV8150KR85801w2TrgbFITVIP/Bt+oqcjFZXN48RpBikmc36a8bWnn
	qONfzvSdrBXFNAql+o5YOy32HdPSp3hOKOmUNLKgdbpgtFqHpTfHho7fXCbM=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fcb:b0:53c:5052:ea07 with SMTP id
 5614622812f47-5826f2a5739mr653293b6e.5.1797492752330; Wed, 16 Dec 2026
 23:32:32 -0800 (PST)
Date: Wed, 16 Dec 2026 23:32:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b239010.24c498d1.e8363.0003.GAE@google.com>
Subject: [syzbot] [fs?] upstream test error: kernel panic: VFS: Unable to
 mount root fs on unknown-block(NUM,NUM)
From: syzbot <syzbot+3d03951176fbb06f221b@syzkaller.appspotmail.com>
To: brauner@kernel.org, jack@suse.cz, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	viro@zeniv.linux.org.uk
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    09a36f3815fa Merge tag 'for-7.4-rc6-tag' of git://git.kern..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15c0f97d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=241ed059340ca5cc
dashboard link: https://syzkaller.appspot.com/bug?extid=3d03951176fbb06f221b
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/b481e7d8e7f7/disk-09a36f38.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/52d309c67465/vmlinux-09a36f38.xz
kernel image: https://storage.googleapis.com/syzbot-assets/74b910d16ceb/bzImage-09a36f38.xz

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3d03951176fbb06f221b@syzkaller.appspotmail.com

md: ... autorun DONE.
kworker/u4:0 (66) used greatest stack depth: 14552 bytes left
/dev/root: Can't open blockdev
VFS: Cannot open root device "PARTUUID=00000000-01" or unknown-block(0,0): error -6
Please append a correct "root=" boot option; here are the available partitions:
Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)
CPU: 0 PID: 1 Comm: swapper/0 Not tainted 6.1.24 #1
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/26/2026
Call Trace:
 <TASK>
 arch_irqs_disabled_flags arch/x86/include/asm/irqflags.h:146 [inline]
 dump_stack_lvl+0x3a/0x50 lib/dump_stack.c:118
 dump_stack+0x10/0x16 lib/dump_stack.c:129
 kmsg_dump include/linux/kmsg_dump.h:123 [inline]
 panic+0x10d/0x298 kernel/panic.c:1066
 mount_block_root+0x171/0x20c init/do_mounts.c:429
 mount_root+0x1f9/0x220 init/do_mounts.c:340
 prepare_namespace+0x13a/0x16f init/do_mounts.c:433
 kernel_init_freeable+0x208/0x21e init/main.c:1726
 kernel_init+0x15/0x120 init/main.c:1633
 ret_from_fork+0x22/0x30 arch/x86/kernel/process.c:153
 </TASK>
Kernel Offset: 0x23400000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
---[ end Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0) ]---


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
