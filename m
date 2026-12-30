Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610226;
	b=n9nyQFlt8wN/4fYspcDf7icFkUea+T+5tzVzF9H+UE9Mx6jCxAxj3uMqEMnSB5qy0sBj
	 X71piZk9vcAS0K8CgyxMycwnAAS7V9Yv5vBjzrCkZ3KiDtNfX9XX2k6UXkrXZfIeueyNF
	 RuB7zRz937XoafJyzdULoDGhh2gLzyWW5fH6cX+r7XnfKhxSsEGSL4L4QR0muvrCB9f0p
	 2GP6I2fnC/Ud2zbFdeLpDxYg2GOMWD/WhP7nKVIhcc6mlqjsDulwejncrlBaVBZD2/fqP
	 2sRfG6VbqyzYodp0D4ccIpMzIfCD7oIXyJDOuErlYE+ogt6LSbw+vwTEPfsrVsSBsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject;
	bh=1NLdABJCM26H3vFRWohAxmlXyLFLCV5XipojdlhUWNM=;
	b=P27f6hUeKRdwyG7UEooW6ss/9TpA0/NF41J+rNul4Dr76lKBv3eGCYC6fJ0BKjn8T4MF
	 dDvW1+Ai5Rm7oROAcR4OunMCnm95ep1KuqDgHWOqaEpDMnvh2YuCed2Q8xjImMkiUYu13
	 lZB14pRWQ3kB7/CN+0Df+s6x9hDDO4XI7Nw5HAIAM7SfTcQ9OJDW3B183FtNTr37rPBdw
	 NY3BG7iXG8bJB4Kk1mMwlN3nOd5D2tJU0ISdBbfli/66SwRdmGwX+YVe+vELQfc1INA6p
	 CLUkAQYAs44Hz80b6o9xnkRLKOGDENEZRnruzBsQNNCI30ThVvHPLOPRm/lUZe+VQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=BGl1zUT3;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D50606A335
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 05:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D50606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=BGl1zUT3
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1ca3adc79c1so247390c88.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 21:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798610225; x=1799215025; darn=vger.kernel.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1NLdABJCM26H3vFRWohAxmlXyLFLCV5XipojdlhUWNM=;
        b=BGl1zUT36XCyeEXmVqTPL43k7VTsQGXwo5Sm1QyNNhzvN2Uo7WGknWJsNIXEFOUQlm
         fcV63TK+xXW0KT/molujbVl1a4YOhAW8y4LJsS9FuOg7RLOcrujLtMBiw38J/xZ0GvJ/
         B7d4BVrSQ3OzGm5fnyiN/1RooagzsU6mfCmDnQXNEXn5UR8sGNv0fp4CIG9DST6mgruJ
         TrH8eM/zuopqKh6zbAM0HdjlJXG9qWrd/2caQTHLvCkr+6sdcp/kAqvD6cQlnnQoc9vA
         04fo9DiwC9YGqfXPElvZp08JAWFmwrbOaJmWYhzaSt6wIxW2IHNGM8rTKW4KUEKnLLkZ
         7eQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798610225; x=1799215025;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1NLdABJCM26H3vFRWohAxmlXyLFLCV5XipojdlhUWNM=;
        b=ib/KzRildUXOkJwi/dFARsSVsB01ZyomoVpMtYdMpmEp/t4vkwwx20M/v52y81n1RW
         8m9NiR9Rt74JP9cOasbtLgLf52L7q2fseKtyk6I2yExnpzCEAcIi6DvMl8BChIlMG3zB
         BzVGa5mox0lRQDLhc8Ga3v03BXPc2mAlR/tONLGTgtB7/DWObCHxYqQ+1w6F03LwLjlL
         4rktwnbhVuYUYvoJL4ZiaVM5g07E8kS3Jt/KPaVvO/4sJBO6tszGLLHmcuOHipvC+11D
         BQsvcitmsqoEF5gN/kDdwM3ubCWxhYo6BtVFrAsksKMmWqARt1O4TyTMYagUVsP8yjNj
         p2Zw==
X-Gm-Message-State: AB4q+uHMb1Zxge0H6n/iAgpH4km3RBTefztHyo8D7zjNHF/q0kah9fzf
	rS7LCCkLHANYCpea+0APoEBhIk37n0vIrxmHMq45JbFpdCBUKGe6TGYtU+qR4pbmkQ==
X-Gm-Gg: AZFdTZdpMqNoKJ0fsE3zxK2cu0bDw5QpYAzCms7vKDuqrJgBzNcwRmFeg1CY0KOQ6mp
	ECLQPj+YDhagRFEe2ev1abVHOWdZemO01XKwIm0S5hjRtCAPNuW4qon69crOI0+2LohGpnYh5kJ
	sXxVIxTE1xzb8bgM+FeKVcLO4hbpKWbm29LHJHYK715fIv+w9fE9J7sd4J4wSNTpzMMdXmcN5k1
	H6b9aUe4NOv1Ze10+WSda3DDoGn/XeNcl2sDxXu/rKduR0EZh9r5ugcL179MhmsfvxENh/pZJ7B
	FnIA64bKehvcM13fOE4VbeyYzm1oHrOGSzeY9pAJezWyfk50RGrENY3vJGzNlqw/ECeGbpooq5a
	48kx96ZydHQS/scs6MXGzkRZYwe6BPV7leO87lFZGI9Xl0lPQPIZ8uLJ259AmSO796Mnf3XQbg4
	pGSFKPVRJzuffm62jlkY3FNAHd//+muGiwnHBkwhMmURaROToYvlsMB9L6LaAbQIzSK6lFtikBn
	JlmP+7o95EAU/RCEnPZV4Lb4yCa1gVVO1bZzhygDkUrmn/kEicNzT+OtibSvP4UBQkWZ3EOAJZM
	rXGzjtE93aZaLmOG3A7nhDTy2afPA6lo/qM=
X-Received: by 2002:a05:701a:6991:10b0:1c3:86f5:e134 with SMTP id a92af1059eb24-1c9b8c2a000mr32759447c88.1.1798610224629;
        Tue, 29 Dec 2026 21:57:04 -0800 (PST)
Received: from 18-timerfd-clock-set-expiry.eml ([2607:fb91:4185:7cd1:bff7:70cf:507c:7bf6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm85681337c88.2.2026.12.29.21.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:57:04 -0800 (PST)
Message-ID: <6b349d30.7df6cd52.326fe4.e145@mx.google.com>
Date: Tue, 29 Dec 2026 21:57:04 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>,
 "Anna-Maria Behnsen" <anna-maria@linutronix.de>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] timerfd: a clock change can expire a relative timer early
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

Hello,

We observed that a relative timerfd, first set with
TFD_TIMER_CANCEL_ON_SET and then rearmed without it, expires early
when the system clock is set concurrently.

timerfd_clock_was_set() reads ctx->might_cancel before taking
ctx->wqh.lock, but increments ctx->ticks only after taking it.
Concurrently rearming the timer without TFD_TIMER_CANCEL_ON_SET clears
might_cancel and resets ticks to zero under the lock. A handler
that reads might_cancel before the rearm and locks after it
therefore increments ticks on the new timer, which is relative and
without the cancel flag, so it expires early even though it should
not be cancelled.

Starting from a cancel-on-set timer (ctx->might_cancel = 1):

  T1: clock_settime()              T2: timerfd_settime()
    |                                |
    |-- timerfd_clock_was_set()      |
    |   seen_might_cancel = 1        |
    |   (unlocked read)              |
    |                                |
    |                                |-- timerfd_settime():
    |                                |   ctx->might_cancel = 0
    |                                |   lock wqh; ctx->ticks = 0
    |                                |   arm new timer (relative); unlock
    |                                |
    |-- lock wqh                     |
    |   ctx->ticks = 1               |
    |   (on the new timer)           |

The new timer therefore reports a spurious expiration.

We reproduced the issue on v7.4 (87b69755cfd3) using x86_64 KVM guests.
The test used a one-hour relative timer, with one thread setting
the system clock concurrently with the timer-setting thread. That
produced 308 spurious expirations in 30 seconds; with the clock
left alone, there were none.

[   16.088813][ T5044] BUG: KCSAN: data-race in do_timerfd_settime / timerfd_clock_was_set
[   16.088822][ T5044] 
[   16.088825][ T5044] read to 0xffff88801c147358 of 1 bytes by task 5047 on cpu 2:
[   16.088831][ T5044]  timerfd_clock_was_set+0x115/0x290
[   16.088838][ T5044]  clock_was_set+0x503/0x560
[   16.088844][ T5044]  do_settimeofday64+0x2c3/0x520
[   16.088872][ T5044]  do_sys_settimeofday64+0x18f/0x1c0
[   16.088880][ T5044]  posix_clock_realtime_set+0x21/0x40
[   16.088888][ T5044]  __x64_sys_clock_settime+0x179/0x1b0
[   16.088894][ T5044]  x64_sys_call+0x1c5f/0x2660
[   16.088902][ T5044]  do_syscall_64+0x171/0x590
[   16.088912][ T5044]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   16.088918][ T5044] 
[   16.088921][ T5044] write (reordered) to 0xffff88801c147358 of 1 bytes by task 5044 on cpu 3:
[   16.088926][ T5044]  do_timerfd_settime+0x2cc/0xb00
[   16.088933][ T5044]  __x64_sys_timerfd_settime+0xc3/0x160
[   16.088939][ T5044]  x64_sys_call+0x160c/0x2660
[   16.088946][ T5044]  do_syscall_64+0x171/0x590
[   16.088952][ T5044]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   16.088958][ T5044]   |
[   16.088958][ T5044]   +-> reordered to: do_timerfd_settime+0x2e0/0xb00
[   16.088964][ T5044] 
[   16.088965][ T5044] Reported by Kernel Concurrency Sanitizer on:
[   16.088971][ T5044] CPU: 3 UID: 0 PID: 5044 Comm: timerfd-cancel- Not tainted 7.4.0 #1 PREEMPT(full) 
[   16.088978][ T5044] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm this finding in timerfd?

Thank you,
Rahul Priolkar
