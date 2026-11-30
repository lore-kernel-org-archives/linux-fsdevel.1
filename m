Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048185;
	b=dAOD1GIjKAuz8Fb1O0V2N8VzBweKW2s/b6+YiEuF8Vdv3E9Zw2Tt5VcPlnv+sJMejP6o
	 QguraASrAOaPHNm3XTdijEttO9wJ9SGhhqA7qiXyJ6cEtjuIRAIAn+Wy2OBW/fNtw0JIk
	 gl4QPH3zFeOT0iblxdCydKpHIVgDHuLeGuT7amXblH3XkBWa5EkakKx3PzALc/rzStJDY
	 G8KmjuVgC0xxS5d9V6v1FmNwSpO1xpavT2owWprazwk/qppKh6KgOWbPgy7WC6HyNpayd
	 /3hdVuyTgNLPjsY6uIosGizBSPyvxPMdVyHP7lSgDvElDBEaD4zku82EzHsMHsHdZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048185;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=VihrkhNlqC4AdHtPmWcKs+Nb8ujHu/eqXaVGoUktiE8=;
	b=T2cuh8nbDkPI780dScjuE9l9zm0p5bYIz4V/A3kDYbTRJXyzjcUTM4c18OodxL23YRoL
	 hUDtC5zrNSdwO8IdHdpfbkY+04MGkw4ll3J5y9JhL1CC9MQlzYbxmoeHuXqwnSq9Ev1BL
	 BdBltjYluR6IYRpx0nm/sks3Y2I7FlpgF4Pl+5bmcnVkKha0mkGnmDaGovP5hxXFB11xa
	 anNXHDqPzt2JNOMNksUOu6m3Tk2NxAubzpqigvlG2hccfXFDQaEiDafYJVdNK9caIfZjk
	 EI9dtdwE8SxBxRYXKmQcy/b8le8FfxXUU7sIIiqsOvXsYNBwL9SEWobztqLKIU+MG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8569A606A327
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 14:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8569A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b793871dcso5468716eaf.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 06:16:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048183; x=1796652983;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VihrkhNlqC4AdHtPmWcKs+Nb8ujHu/eqXaVGoUktiE8=;
        b=F0ZctgLEkLlWVHg9MQTne/LSqAQMo69AtzJZD4tfiC0tO+6mwNqhXQIQ8H99H61Gft
         Ym9qgbKVbhbHO1/kmH2xU7oix4wvOrxOVuxRgexoKMKqJH4L1hVBSM9lNAo0wr5mHfkV
         9d8XLLzA4DyjF76kDLMc+6xaJPe04S4xnlOzRMZR78LugosGWRWAP/DkhTRwI1hTuJhc
         kyM1D/Ov2ERdNdDDCdfp0vlRGzQ+H6Ot6TNanau/aCGH22KzxXzDTCft/AQ01AbhVwty
         b729Wfyaxfi9kQPTI0Z7J6LXte5y7DKIjYExJmj94+cMhwxMGrw5Ovt6IYkgxv4YiBth
         W26Q==
X-Forwarded-Encrypted: i=1; AL+hErG4SYxLcHSYC6e9seBITa8VG8GHfe+RGWQvDfOYWJcMNU1hki16e0YTTFLGpSbA6WA78b4MNRKj2pID4aw5@vger.kernel.org
X-Gm-Message-State: APuU4Z99rxiaK2d7lMHdN2Ha7H/ksrejzs0plzm4+jDB+c1SSr84Wsfd
	TfZX9622NZC6syBgW7gMJhtdmwIAeqxfx40l6Jff/fVFrDkRKNG6niJWtZeWBcMOQNBYogn3v6N
	aMGLA/tplVktSjSF6K73upEBSGT3FwdG4GOujmo9mqGSj2gzIMFmq1NkxzN4=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:f026:b0:716:c0d5:2cfb with SMTP id
 006d021491bc7-71b39298da1mr26818950eaf.6.1796048183241; Mon, 30 Nov 2026
 06:16:23 -0800 (PST)
Date: Mon, 30 Nov 2026 06:16:23 -0800
In-Reply-To: <20261125034543.4084039-1-neilb@ownmail.net>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0d8537.3ba11d86.1c9c77.000f.GAE@google.com>
Subject: [syzbot ci] Re: multiple-filesystems: prepare for changes to VFS locking
From: syzbot ci <syzbot+ci3daedbf6bd424b1a@syzkaller.appspotmail.com>
To: amir73il@gmail.com, anton.ivanov@cambridgegreys.com, brauner@kernel.org, 
	coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, dhowells@redhat.com, jack@suse.cz, 
	jaharkes@cs.cmu.edu, jlayton@kernel.org, johannes@sipsolutions.net, 
	linux-afs@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-um@lists.infradead.org, 
	marc.dionne@auristor.com, neilb@ownmail.net, richard@nod.at, 
	viro@zeniv.linux.org.uk
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v3] multiple-filesystems: prepare for changes to VFS locking
https://lore.kernel.org/all/20261125034543.4084039-1-neilb@ownmail.net
* [PATCH v3 01/11] coda: don't d_drop() early.
* [PATCH v3 02/11] hostfs: don't d_drop() before d_splice_alias() in hostfs_mkdir()
* [PATCH v3 03/11] afs: don't unhash/rehash dentries during unlink/rename
* [PATCH v3 04/11] afs: use d_splice_alias() in afs_vnode_new_inode()
* [PATCH v3 05/11] afs: use d_alloc_trylock in afs_sillyrename()
* [PATCH v3 06/11] afs: use d_duplicate()
* [PATCH v3 07/11] Revert "VFS: Add LOOKUP_SHARED flag."
* [PATCH v3 08/11] VFS: use d_alloc_parallel() in lookup_one_qstr_excl().
* [PATCH v3 09/11] VFS: drop parent lock across d_alloc_parallel() in d_add_ci()
* [PATCH v3 10/11] procfs: drop parent lock for d_alloc_parallel() in iterate_shared()
* [PATCH v3 11/11] afs: lookup_atsys to drop and reclaim lock.

and found the following issue:
WARNING in __d_instantiate

Full report is available here:
https://ci.syzbot.org/series/40059ff9-f889-41eb-a302-2ab5cd7cd35d

***

WARNING in __d_instantiate

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      4843f6873f7c4835e62f2c73ba0fd538e57a2f22
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/1d6773c5-8ff3-4a0a-b3eb-badd244c6084/config
syz repro: https://ci.syzbot.org/findings/f0199f29-199e-4349-9992-9ba3c3f1f339/syz_repro

EXT4-fs (loop0): mounted filesystem 00000000-0000-0000-0000-000000000000 r/w with ordered data mode. Quota mode: journalled.
fscrypt: AES-256-CBC-CTS using implementation "cts-cbc-aes-lib"
------------[ cut here ]------------
d_in_lookup(dentry)
WARNING: fs/dcache.c:2261 at __d_instantiate+0x3f4/0x700 fs/dcache.c:2261, CPU#0: syz.0.17/5910
Modules linked in:
CPU: 0 UID: 0 PID: 5910 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:__d_instantiate+0x3f4/0x700 fs/dcache.c:2261
Code: 03 41 80 f6 01 41 0f b6 ce c1 e1 0d 09 c1 89 0b 48 83 c4 10 5b 41 5c 41 5d 41 5e 41 5f 5d e9 13 0b b2 09 cc e8 ed f8 6c ff 90 <0f> 0b 90 e9 7f fd ff ff e8 df f8 6c ff 41 81 cc 00 00 01 00 e9 34
RSP: 0018:ffffc90003ae7bc0 EFLAGS: 00010293
RAX: ffffffff825c4293 RBX: ffff888118881a00 RCX: ffff88816df90000
RDX: 0000000000000000 RSI: 0000000001000000 RDI: 0000000000000000
RBP: 0000000001000000 R08: 0000000000000003 R09: 0000000000000004
R10: dffffc0000000000 R11: fffff5200075cf70 R12: 0000000000100000
R13: dffffc0000000000 R14: ffff88811e3341b0 R15: ffff88811e3341b4
FS:  00007ffa59ce46c0(0000) GS:ffff88818bdec000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000000000000000 CR3: 0000000118096000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 d_instantiate_new+0x8c/0x270 fs/dcache.c:2319
 ext4_mkdir+0x92a/0xce0 fs/ext4/namei.c:3048
 vfs_mkdir+0x452/0x6d0 fs/namei.c:5443
 filename_mkdirat+0x284/0x5b0 fs/namei.c:5476
 __do_sys_mkdirat fs/namei.c:5497 [inline]
 __se_sys_mkdirat+0x35/0x150 fs/namei.c:5494
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7ffa58da89c7
Code: 00 66 90 48 89 f2 b9 00 01 00 00 48 89 fe bf 9c ff ff ff e9 db f7 ff ff 66 2e 0f 1f 84 00 00 00 00 00 90 b8 02 01 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffa59ce3e58 EFLAGS: 00000246 ORIG_RAX: 0000000000000102
RAX: ffffffffffffffda RBX: 00007ffa59ce3ee0 RCX: 00007ffa58da89c7
RDX: 00000000000001ff RSI: 0000200000003740 RDI: 00000000ffffff9c
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000200000003740
R13: 00007ffa59ce3ea0 R14: 0000000000000000 R15: 0000000000000000
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
