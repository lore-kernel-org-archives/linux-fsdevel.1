Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281204;
	b=eS9WBV4SjyzhLRxoHMzLq3m3gBe0661JSKDWVUOi4COKQ/9irI5cpKEp3IVU7C8gH2t7
	 pdUqzh+SG74B1QmA2mdTmLn8JzjM1ZGPd7OsHHttvPm6PHvZn0yWbivH+4GTwlUU0Esgj
	 7ZG3PwfbCQfVfzmI4VAcwQ4hbO8nij+sYrkJ8IP5D43mE+zl2gin4YSjm2Y6ZZlC3voAS
	 9pxUKzVW/wgGgjziAUWZSefUKMIETRouqJbqUS+emvz/O0lvDE0KmapUCwVtQJQoZOfRV
	 Kit7MSQPx4y0/db9AOjK6M9L/Jf6xmJWR+nNYNrTqXY7UQ9Tkj8KSS3dTeBI3YlLeuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281204;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=iRGSCJe75zpcWYp2frS9fFk+TkfUIio2efclXmbSnNg=;
	b=dnu7zetIssQKiz1pTOtRaG4LhyZsv/zbY8JoIogj7tIwGL7Hu6tHV+hWFQ16DkLHI5ri
	 iuHovFHS5LYFIOm4hu9XbHJmyqe0WW+As1GRIQZTHWu27najvGy0azu1Fksikw7GBK8X6
	 Iw42Nhtf0xRYMQnnX3xcekdGfxjmMX2ooVP7ZsSuJMFUAp7Z1cNE0Mc6lY2SVzSfYe8so
	 wTzTVxF/Ce481uNkgf9AhRmv1anRf3yrZn6/v54D9ywiOujgYauIaa+tAderfKZcwJ+Jw
	 DrQacb0ozzMEUn+l80u7gkmRAQbIWaHfQJmff4fGXwN+pk975/oJ9aWtjcEfW+ImwhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABCE606A32D
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 07:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABCE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-702889d6f22so5961531eaf.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 23:00:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281203; x=1796886003;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iRGSCJe75zpcWYp2frS9fFk+TkfUIio2efclXmbSnNg=;
        b=OuPkpgfziPzuodI7IT6wMgq7CzZZ/yGb1sf6xRoKAg98/d0lOaPvurq+5K7thpjCDn
         Zb1ZMjHH+szMu8MdedfBkqfhwYMTv3rha0W/VGwsne9+MPVCc+nO5awqrdW0VOobPlyi
         mTY6QxJiuk42IHk1kAMBThC5lp13iNnO67a2z2UNIZy+DeA+VU8h0NF9OGt/icawavMd
         Fyk1cZzj/ifmST/gCVZilLgnODAa5b6x1wdNrGdw82f0aRBseXfsp1ZjUaMhH3MUEnwK
         CosHjtuknQUigyk8s25XtpTHboHCkgu95eQQ8bxiE+aqpYxVEKCyE7AMPQ3bJbcGXHFw
         DI0Q==
X-Forwarded-Encrypted: i=1; AL+hErF7BQ/CD44AeXGrJRFVTICdEfzNpO/8uecT3+lGHM02sV3Y7jRuluoc/YlakD7SAjdwX2601nrrGdg1rifD@vger.kernel.org
X-Gm-Message-State: APuU4Z8Dk2NH9bfYfepL8qBYo6cU/c89UTX1mucgdin4MBpwx+bEhqDS
	i1iOBO+wnGR+LsOJp2Nfex4nXGLikKrTW6eJApADsLhBN56ksMvSSOfd8yvd05pR2jzvUADyNFd
	CQkBJs8Aj7kwyiV6k3JH6fPmGG16TFnxvVweS2rjD2g0EvO7m39qLron688E=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1387:b0:71b:1d8c:af83 with SMTP id
 006d021491bc7-71b39038c51mr34885042eaf.0.1796281203019; Wed, 02 Dec 2026
 23:00:03 -0800 (PST)
Date: Wed, 02 Dec 2026 23:00:03 -0800
In-Reply-To: <20261126190847.3064508-1-heyheyco@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b111373.3ba11d86.1c9c77.0048.GAE@google.com>
Subject: [syzbot ci] Re: xarray: fix index jumping backwards in xas_find_marked()
From: syzbot ci <syzbot+cif1b1747c51179b79@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, heyheyco@gmail.com, 
	krystianmkaniewski@gmail.com, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, willy@infradead.org
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] xarray: fix index jumping backwards in xas_find_marked()
https://lore.kernel.org/all/20261126190847.3064508-1-heyheyco@gmail.com
* [PATCH v2] xarray: fix index jumping backwards in xas_find_marked()

and found the following issue:
UBSAN: shift-out-of-bounds in xa_find

Full report is available here:
https://ci.syzbot.org/series/c1effee3-f992-4c4c-a1f3-63e64e1fa823

***

UBSAN: shift-out-of-bounds in xa_find

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm.git
base:      7903e5d4dcaa83ff649ac1573619e7dc35c84116
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/5a93f427-8e6a-4190-863a-de5526fa8d7c/config

------------[ cut here ]------------
UBSAN: shift-out-of-bounds in lib/xarray.c:1530:20
shift exponent 60 is too large for 32-bit type 'unsigned int'
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 ubsan_epilogue+0xa/0x30
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
---[ end trace ]---
Kernel panic - not syncing: UBSAN: panic_on_warn set ...
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 vpanic+0x26f/0x710
 panic+0xc5/0xd0
 check_panic_on_warn+0x89/0xb0
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
Kernel Offset: disabled
Rebooting in 86400 seconds..


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
