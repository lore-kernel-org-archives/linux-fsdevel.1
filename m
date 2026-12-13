Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194026;
	b=n3MzEm4pBgwdELdmDOtxt1XUglOB7dLxiNwPHkN4FDWWq3maWx4Pdq8GmZPAnwO/KzqQ
	 0wwlxM3zZcEYjSpXZybsf2oizqxaIebP5O4jd0RL8egCYylNt7rPD187DudQgdsd6RrZj
	 CSUou8NqpKmZONI2uniWkFff92xmh+0V5QRFQ86f6Yj9EdZuXFcVwTphKaWkI5GXyDA/z
	 fUGd6ZwlImtm8+yAj6FERZhC9ErBjqzZ4JXpglfBNsCHyvFyxCfSVcFJunUze8tWzutVD
	 EbveUr9wJogXbk30AiUKFnWvggAq/L0lrY7MdTJFTjYsmw9Enj5Dd5aw2NLQ/80PDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194026;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=uQ7WTQ9hx3F4eCyY9hNWrdC7baJSTMB8Ewz8oI2MPlc=;
	b=AWo2QZ+VOnp14o550pGqWw/fQUX5JfdS1pNnsY1FfyaADSx2+9oJ/+4QgVhC0gQVBbXp
	 gy3fvCRs0lLiiuZoxrqUur7JwB1fv7GKDVGgXJ1zS/DQbKiTZbltujPX1QSK0Gahtz+nG
	 +hL/d3L/32FnjeDHN7553UyUgCf4Dy61q9HEH8NtMSgVJU/kvfMaesIZva1MxxtMzVAl9
	 0IXXbtj4YF2N74uqUckndazyjcx0AqPdaLQ2RIet3RxaYA3sKvavlPFkkBOz0XHlHubyR
	 k1wuzBoiK/OfLxhNQmluPQkOe/15hfAGaxdtKmDAn8O78pZIPkns0l9uhEJ0B9D0kkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678C8606A32C
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 20:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8642a91b400so4405761a34.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 12:33:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194025; x=1797798825;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQ7WTQ9hx3F4eCyY9hNWrdC7baJSTMB8Ewz8oI2MPlc=;
        b=vB9dIYAgh9erQ94rl5WxOFvctsQ5cJ6aMdAT5EgjwcWStVxL/5QtgT7d5KhytDo6av
         v1eQYOHWbeC5I95VqA0RZb48qsHc6g47y1JEvB4WdBkDkRdQSmGUYCr7qppoNE6Kxy8j
         X2NSgiJLv+pdvP0oDUOTrFtklfKJ8tffcWn66h8zVgNWJRZSUI+6q33NZKXDBqmnW+k7
         gFMef0cLZ9Dj0eQhWd3v6VbUspLfJQXbf9MChObgL0J/Fhjm2VTfim+IHVWhcTIP7ljQ
         cgebfoIyQWfF8hB9eE/ZAO0mvl6vB4Bu7jZI7oqwVeS+NUMCXv3u0VlOAgOZtu82yvwc
         Pl0g==
X-Gm-Message-State: APuU4Z8kuqYGtlnI2Ysd6RqKBWPtpwnSrnid3Sh8qq6lQEDnjnfqku7o
	yEBE4RaQP3Q+YSTRGP9xd2+3bK/UQcRnrKekneFGdkJDoq44UTTRIRCdz7sGtRuaogmBfHtnId3
	cR+AarykUIUxiDE6YkwKHajX8cDdiHZ2T9Vt2KknTaF0vdFpkm+uziIkGHYg=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2204:b0:57e:b6f5:3ebb with SMTP id
 5614622812f47-57fe97cdbfdmr6755804b6e.6.1797194025446; Sun, 13 Dec 2026
 12:33:45 -0800 (PST)
Date: Sun, 13 Dec 2026 12:33:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f0129.77af066b.f53e0.01b0.GAE@google.com>
Subject: [syzbot] Monthly fs report (Dec 2026)
From: syzbot <syzbot+liste7e8001801d9d65bdbe8@syzkaller.appspotmail.com>
To: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello fs maintainers/developers,

This is a 31-day syzbot report for the fs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/fs

During the period, 0 new issues were detected and 0 were fixed.
In total, 30 issues are still open and 651 have already been fixed.
There are also 26 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  15735   Yes   VFS: Busy inodes after unmount (use-after-free) (4)
                   https://syzkaller.appspot.com/bug?extid=d569e274f46ca86f78fa
<2>  12574   Yes   KASAN: use-after-free Read in hpfs_get_ea
                   https://syzkaller.appspot.com/bug?extid=fa88eb476e42878f2844
<3>  8844    Yes   INFO: task hung in __iterate_supers
                   https://syzkaller.appspot.com/bug?extid=b10aefdd9ef275e9368d
<4>  2010    Yes   INFO: task hung in lookup_slow (3)
                   https://syzkaller.appspot.com/bug?extid=7cfc6a4f6b025f710423
<5>  181     Yes   INFO: task hung in vfs_coredump (2)
                   https://syzkaller.appspot.com/bug?extid=6ed94e81a1492fe1d512
<6>  80      Yes   UBSAN: shift-out-of-bounds in befs_check_sb
                   https://syzkaller.appspot.com/bug?extid=fc26c366038b54261e53
<7>  47      Yes   KASAN: slab-use-after-free Read in lockref_get (2)
                   https://syzkaller.appspot.com/bug?extid=227dbc9afd022922d624
<8>  31      Yes   INFO: task hung in writeback_iter (3)
                   https://syzkaller.appspot.com/bug?extid=1e3ff4b07c16ca0f6fe2
<9>  11      Yes   KASAN: use-after-free Read in hpfs_count_dnodes
                   https://syzkaller.appspot.com/bug?extid=7d1563afac6cb196a444
<10> 8       No    possible deadlock in uvcg_format_bma_controls_store
                   https://syzkaller.appspot.com/bug?extid=50560f9ba016e97e2023

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
