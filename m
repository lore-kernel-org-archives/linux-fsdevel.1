Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104858;
	b=rm+o5eP75e0G+1TSihxr09TTmmeVyWOfALWrDATWnNzoGUZVr6cQoryGMio9SnqC/ksc
	 KxEqVbsNAdsmOuDsu4fGhe8a+HSd+64B98G8vdztY7rpp6Uwyyd9plEzrRBfidu/lSenT
	 1jRBJ6e1A21ch1t4+ZkCIxspw6by2Pec3WRp2oQ2AhljzGKyQ9wsSEQ2Tp2WlPh5ulDiO
	 STZ+ZSNjdKRJYARpXWLhbAFmQWZ/5adK+AKdT1TpUUCIubeEp1uNDZeAM4XBqZEfwp74/
	 72FHCZ7ZRWqyOwl2+vRqk8txk4Fps/YyAvinouJZAJXtad0BstcWqDkDPwx5M/xfcpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104858;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=bdybfc/4zk6IppNDXkCFC13jHvrqWm2xsoEC6sCO52k=;
	b=VUsD+Z3559Mbr4etomo6dp57IfJqZqHzuLjysFlPLV4DUfVB4pALZIdWqih4ihHn2iBu
	 4J88WWntyDB0YU9wUAXImEBcBtlL1NQrMUS3rooSei63r3MWB20MrQkkaLGPSZNIWth6H
	 b883CXill6hsqD+VGzYsPYp1sJSYuiQABqgS6taUgSR46bOOgYF2DTuZeE3+X2lAZKJta
	 piTYFkfz0cSH5a+6iaG3ZkuFfgnIFMP1JiF+BwmUW2s9tChfbnQCwoe6/btw13XmBxbDu
	 kcYZ0Chu+p1p1slU3m4aR2mVc7e07I8i1rnLgRnXeuX1V7lNnUrFNFVOExvU+DS3XFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.205
Received: from mail-oi1-f205.google.com (mail-oi1-f205.google.com [209.85.167.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936A4606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 19:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f205.google.com with SMTP id 5614622812f47-55bf11583d9so2329861b6e.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 11:47:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104856; x=1797709656;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bdybfc/4zk6IppNDXkCFC13jHvrqWm2xsoEC6sCO52k=;
        b=1Zao+da67mppZqybjjZeBNLQWU+broB2ehFX+6uTzYFqfgOTNPcXdMujS0j7XqEP0l
         x8XvRSfTuiYx6zh19F+2pCKgf+79d1aBtL09+YdbwtVekkx079XzSvyP5adwz1QAYkmL
         W2Opwj36t3IIkv8x+m7tdIwg0I6t1If1y6NZ/uXQAlwI82cJWr8jjlTz1/hfXFL/jq1h
         TrSQShG79u5siamxDvDUpH4SKQYi/MyHFZxl2xq3crZT9ntF7wtxGJ1iA03S2KGUgO6+
         60LymlIgYbPWWwsNajavjKEfl6XVRU9zXUafuoUUg3XL0VN2QfJdvQ+h5pOZrvnmmmwz
         SCAQ==
X-Forwarded-Encrypted: i=1; AL+hErHKs7qGOxG2kj/hxnGqtcmIT4HtPmrqryFfV1vvVVC5bGUK5BYnZbQbwK4cloCGQXznIx3WZs8SSIiSLJaS@vger.kernel.org
X-Gm-Message-State: APuU4Z+0bjPiCrzjHRPstGB9wHr7Dtl18pfb2/zFDr4p8/0xTl+OiZ2R
	Mq+GxCISGv21yPNDTeWUWuKRb+SQ4ApF6ypnSEUEe3S0EYznt++XKisqpgQpeyQ0jjvWCEs9v4u
	umW34gxcxbUfItz1I2d/3mMaS2E4dY1zuvHKuuKj25L+bZq42F/9yqv+2d58=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a28:b0:495:ca1b:7865 with SMTP id
 5614622812f47-57fe1c27b84mr3786348b6e.11.1797104856625; Sat, 12 Dec 2026
 11:47:36 -0800 (PST)
Date: Sat, 12 Dec 2026 11:47:36 -0800
In-Reply-To: <6ad6a3de.f84f00d0.6bdd.000e.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1da4d8.52e61036.2cb50a.0015.GAE@google.com>
Subject: Re: [syzbot] [jfs] WARNING in file_remove_privs_flags
From: syzbot <syzbot+11df51d643e254ef16bb@syzkaller.appspotmail.com>
To: brauner@kernel.org, jack@suse.cz, jfs-discussion@lists.sourceforge.net, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	shaggy@kernel.org, syzkaller-bugs@googlegroups.com, viro@zeniv.linux.org.uk
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    368c8aaaef5e Merge tag 'sched-urgent-2026-12-12' of git://..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=13880bd9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=60a43c1395495820
dashboard link: https://syzkaller.appspot.com/bug?extid=11df51d643e254ef16bb
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=11f85d6d580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=139bc9bb580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/64db87476c57/disk-368c8aaa.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/62f3ecb9cafd/vmlinux-368c8aaa.xz
kernel image: https://storage.googleapis.com/syzbot-assets/e94a917be35e/bzImage-368c8aaa.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/9ca8c01adbea/mount_0.gz
  fsck result: failed (log: https://syzkaller.appspot.com/x/fsck.log?x=1316be7d580000)

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+11df51d643e254ef16bb@syzkaller.appspotmail.com

------------[ cut here ]------------
d_inode(dentry) != file_inode(file)
WARNING: ./include/linux/fs.h:1368 at file_dentry include/linux/fs.h:1368 [inline], CPU#0: kworker/u8:8/1122
WARNING: ./include/linux/fs.h:1368 at file_remove_privs_flags+0x556/0x610 fs/inode.c:2395, CPU#0: kworker/u8:8/1122
Modules linked in:
CPU: 0 UID: 0 PID: 1122 Comm: kworker/u8:8 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Workqueue: loop0 loop_workfn
RIP: 0010:file_dentry include/linux/fs.h:1368 [inline]
RIP: 0010:file_remove_privs_flags+0x556/0x610 fs/inode.c:2395
Code: 00 75 4d 44 89 e8 48 8d 65 d8 5b 41 5c 41 5d 41 5e 41 5f 5d e9 5b 63 2c 09 cc e8 35 85 74 ff e9 a5 fe ff ff e8 2b 85 74 ff 90 <0f> 0b 90 e9 b0 fb ff ff 44 89 e9 80 e1 07 80 c1 03 38 c1 0f 8c d9
RSP: 0018:ffffc90006817480 EFLAGS: 00010293
RAX: ffffffff82539a55 RBX: ffff88801300d6a0 RCX: ffff888029e53e80
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc900068175d8 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffffbfff21ec0d8 R12: 0000000000000000
R13: 1ffff11002601ad4 R14: 1ffff110082a1ea1 R15: 1ffff92000d02e9c
FS:  0000000000000000(0000) GS:ffff8881244ef000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000002aa24ebf000 CR3: 0000000026bc4000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 shmem_file_write_iter+0xaa/0x120 mm/shmem.c:3720
 lo_rw_aio+0xe1b/0x1100 include/linux/percpu-rwsem.h:-1
 do_req_filebacked drivers/block/loop.c:430 [inline]
 loop_handle_cmd drivers/block/loop.c:1847 [inline]
 loop_process_work+0x638/0x11d0 drivers/block/loop.c:1882
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
 kthread+0x38b/0x470 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
