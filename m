Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675636;
	b=qi2TvKlC99Bhejot6mDMbYE2rig7ixxATuH/D0mrPs2lpRhPN1d0Anke2nKeNpKmig4R
	 VrrK58IMoJ98UEi34ZCQ2hazU8w2fbE+KMTF8G/JUpOBeYBLLv6kNNRgFtF866K/9/O4Q
	 Cku6vq5qF704nG6ZYaK1m57blysWMtnkalKeP6Ha6adNtj+L57jlpBY3jHds10r4KQkok
	 8sTEX2FfL6IyfSmxJLuq5yzADdXcELslQ/pkItv3PIPgMNesij+D+SwAYXDhZbzNtNkx8
	 AJAsP348HIwsZj6SHl2IKrGvdBD7U1IYMZnk05LJEJ8Oj5WnUpWcK437f7h3uPtTR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=cotW4mTZWusgvOjnMmZnP7ZCLrs60cPo8zgILHt1Upo=;
	b=jKkFMkOhopuA6LYXdDueEV/a5xpOgtRtevhDNpqkq1QyYZ8PHQf0+2/K8OSIyGhF8IA6
	 jNOye8WreAtFmCTgYK5yDtsqEPwzb+0LOBh8e69gE9nJuhoyRaerDMtNtE4eBTyBWq9El
	 JbbDo1W/TU2qv+HNn7J0z/3lOQz2Es9pfizTpF+Ty1Tm+DSZ9SarhAhgckQbfkHZglKXn
	 YiI8qKad6DnM0+vP6kGsas3IcwuEsr3n6MmmlqTZYY0ZvJYmP0T2lVrVZY49DVT3G6U+8
	 kFcZ5+lDLBjf++N49HHlk4EXuXX8Rrsc848JRlXV1G3J747gZbkiXywggiV1tBczVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA6F606A31C
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 20:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA6F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cbf700ddccso2472262b6e.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 12:33:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675635; x=1797280435;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cotW4mTZWusgvOjnMmZnP7ZCLrs60cPo8zgILHt1Upo=;
        b=rkpig+bLS+2bx/DbbsgA5FQXpXLL7c3W2NXnVR9wR7iT7ui4b4YJzuk/QDYBaqESr0
         NP4LcCX6xV7V9xWbevJbWYcnVjlnvdh9JZHtUBvZVe8jJ/YfY6f/MWdv3itPlGP903dc
         SGkitayFkX0/GtQKyklMtI/j7V9rzoB59+WYNjQvNtdvC0fy5YYv8jXNKgdYXh5RxSLJ
         oqnEBDTbbjUT6a5Y15SxkexeTRfgKiyC9JDr01UryGFv4pvZWOgEvpfNfi8RvpFBmCZF
         gpKPdn6SaZPJyOXGkPxNqeTyztO7f3r62yqlPzx/CFEWIrbFcPFpEQtl5t/hv9wnnwJq
         w7yA==
X-Forwarded-Encrypted: i=1; AL+hErF39FylAqHjZUg9o93l+35NBbGTFF07wNupSZqP0yqekoMcVmBFot8kxl2lrMOAvzXYCA6o/oAn9IPLLvGB@vger.kernel.org
X-Gm-Message-State: APuU4Z+uWYm0jIICtgQW7YuGZ2hLm1+wg7vNx8lg/l5DO4vXxZA9ZGTy
	pNU09hbItkFkLGs+6SrvyVAdDJ9XcoohDYU7r7WRsGU70j9h8NH5apGLf6irRsZdZVDw3t2nvQj
	nFmqPiF21ul29tBopPKEUuAFooX2XSLLykVTJnuZuEviGy9TjgmqADd5Reic=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:152b:b0:572:5316:2301 with SMTP id
 5614622812f47-57f2082fff4mr9622168b6e.58.1796675634887; Mon, 07 Dec 2026
 12:33:54 -0800 (PST)
Date: Mon, 07 Dec 2026 12:33:54 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b171832.7375a9b9.1d867b.1503.GAE@google.com>
Subject: [syzbot] Monthly hfs report (Dec 2026)
From: syzbot <syzbot+list8328449357acc6d4b33b@syzkaller.appspotmail.com>
To: frank.li@vivo.com, glaubitz@physik.fu-berlin.de, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello hfs maintainers/developers,

This is a 31-day syzbot report for the hfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/hfs

During the period, 0 new issues were detected and 0 were fixed.
In total, 16 issues are still open and 42 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 15777   Yes   possible deadlock in hfsplus_get_block
                  https://syzkaller.appspot.com/bug?extid=b7ef7c0c8d8098686ae2
<2> 12609   Yes   WARNING in hfs_bnode_create
                  https://syzkaller.appspot.com/bug?extid=a19ca73b21fe8bc69101
<3> 8335    Yes   possible deadlock in hfs_find_init (2)
                  https://syzkaller.appspot.com/bug?extid=e390d66dda462b51fde1
<4> 1142    Yes   possible deadlock in hfsplus_find_init
                  https://syzkaller.appspot.com/bug?extid=f8ce6c197125ab9d72ce
<5> 6241    Yes   possible deadlock in hfs_extend_file (3)
                  https://syzkaller.appspot.com/bug?extid=2a62f58f1a4951a549bb
<6> 1899    Yes   KMSAN: uninit-value in hfsplus_rename_cat
                  https://syzkaller.appspot.com/bug?extid=93f4402297a457fc6895
<7> 1200    Yes   possible deadlock in hfsplus_file_extend (2)
                  https://syzkaller.appspot.com/bug?extid=4cba2fd444e9a16ae758
<8> 40      Yes   memory leak in __hfs_bnode_create
                  https://syzkaller.appspot.com/bug?extid=98547b0428b6a6a3467c

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
