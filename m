Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643422;
	b=zcBI2s4IX1a6FKzo7MF2TJ7mzi7tALnp8CCTuZ9QdG/SHsiJ7h6HhdncmrKedPnBMn1w
	 MNVCdNg8LyTT06tCtCQIl1BAapGEyKSMbm26JOfjJVszikOVWH3NMJUaTt4R01TluMwSl
	 W5JNi8QglTzjMeOuWO+qxYSpQ1fxI40tQApUyUftsM3DqKQgo3uYWE034UbTJxJNJsZi5
	 UsntwelljT4isQTISB9CoeOJEJNzYhVm8HD6at/YwWiAALJGh6ZuAn8kWOR0EzJqmcOLl
	 FFu1SxrFSZ/x8dMVlE58SXjHKbuDi/m0eeXQdx2ix66jgQjIAwtScxf2Epe8D3c0v3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject;
	bh=HbVXQSZ+R1usdFIaPK1+KrElm30/al9OoQ9pRJptxUE=;
	b=Qvl1xUiF6Vfj9e8k6XyM+BKA0S5Xa9HellYzaX/OxxNZCD4sEhmmHM/TR1Skf7cluIF+
	 LBZeUkH9OEPfvUbDFhDt0xesqHj68x3PX5YtxAitXLws8ACrEiDpj4br573fWxOzTXQ67
	 ql/BBR05LEp9MZCLr4hVTIoev8AzUGNqvrvy40gqBQaaeEjFcJZt5NDZ44wPcUbawABrT
	 N/2BZO0BQO4uPIBMTyxoQNcOyEqp4RHDag0MLaOJSO9LFZP0pQEjj54C5qZURHAUJmrkG
	 pB+kWtSW2YkDCdxSmadl0c9X9EmaE9H7LnBQCl+cq99Bu1HioQlfSrdxFSMZF8+/L0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Kun+O8Ne;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4AA606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 15:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Kun+O8Ne
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d2cbe4d2bso526647eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 07:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798643421; x=1799248221; darn=vger.kernel.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HbVXQSZ+R1usdFIaPK1+KrElm30/al9OoQ9pRJptxUE=;
        b=Kun+O8NesE5ymv8AVlKdAM3w1fGwjyOaQMtpAT4TPahfjX/YkVZjAu2yBt+gRrtyj1
         4FTtefdcXqZ+vwWcDAj8tprAKxssebwvPRlfsiVSCQLOQbXqtkBjJpo73Jp/S3hvPiVx
         Fxj60MyBmjiuYGCqIKUHWgfgR59A6dXO5p4RKdSB7jxz38i1159ciZVg56HByuQsv1Ye
         X+uq3hwtsfFKEDOEVIkfyT3hCi3OhQhC3nlC3Mcq5B1cKm9KvJsq7Nak/xLbGsjkhnam
         6b1MgiVZ9EgxGv5QaytE0cl0pKkbbyvt1ILlpKh05Q2UZrvEGELa/8DA8ON2y37LD/FV
         cuUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643421; x=1799248221;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HbVXQSZ+R1usdFIaPK1+KrElm30/al9OoQ9pRJptxUE=;
        b=jMxxLmm/9ju2rAohyWAyXDR6GSEbHLtLRC66VYlvZ1NJzqULc2eL3Dni0PidcwYpaU
         EdXQm1/xmxsAgBA9FneTf0mZuKI4SVUCAr1b1TL3gMpDQ44sXz1lVpRcUri+uTeXs9by
         7Uplw5viQKkO8QtU0AkjlrMThYjK/QZ/jeaBVCC9OnWykJUEGImNalG1tmxcYdv1Hs3K
         PRa4fy3UDaMShddJdI3XbNblvRyrBPy0ZmW9F+bukhfiTcIZ7uCqQRidLLKsROBCQ48c
         8o+DYRBthcWOg3zQaRqHKwu/TiWEAtk5VFb7+iGa0xFKJYa0ccE8SjKwOJ3+j/AmFhMN
         niNA==
X-Gm-Message-State: AB4q+uHuUz/KyJOgHnnclTK1yDvE8uVlS72XSiEkMPYJVc+HQSYc3Eoc
	S7NAgtb5FeimynyUMS6PnZHIO0l/FARiNB0zAo5DLhwhWeIvUuwqG1Zlw1AVcXQ16/WYgntAti6
	KqXJjf3XDVRU=
X-Gm-Gg: AZFdTZclpKaUzAnvTAStsj7s1KiATlKzhB1JmO1E23I5n9W5y8DoSqZzxUimotc9uZQ
	PQAKpFpPi7o3KIwqT6ttU5Tvn0BtrrvdQrEXWPPPpzWx/473taxs2xSbq8ccpbymPH0Epx+RHF0
	pUjWU0b7tlSvmhttw481f6u+O74yWIcUI1kUMbv6m+DnueJH7B/Y3nUyzX37Uok2hzGRY0BJ3ZK
	V2LzPLH9ni3WxKZ5unJBzB/n24YY9f8ezeBzjiHFOVlRasHrivaZlNRdtHWUxcAWMqGEoqJqT4R
	8Vv+znIetHUj+FRLORCnm82cKiQ1qy0PObekOW+H/tkLLs3QT+hgDsHgriGI+caIEGzxB+mfL5s
	VOoU8VgEx0SSeZPPzxVhVTH0QHZUyd5hVwVUwt/q8CDY3XuycygEYqVmI2sbuq4ldrYwrhpsW8Y
	oPeZQ5+BOD2zZXDQGpXmAem0L2Sjzs8AWhoj9ckAu2mArM1lYz5txwb6iInj1HZ2PCN28QdjGY2
	7Uc8OWRy/WDNDnRcZhX1D1YISeMfhecjmAKLdV9MqFq2XwloxDHkIkDQ9UO9rS7ncHzdGHiatYm
	Tq7AiIYPtlj6u4W+TuYC67Uz1d9+Iw==
X-Received: by 2002:a05:7301:1804:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38b182a2445mr35082620eec.2.1798643420822;
        Wed, 30 Dec 2026 07:10:20 -0800 (PST)
Received: from 21-vm-dirty-bytes-ratio.eml ([2607:fb91:4185:7cd1:5f20:2b64:a0bc:3a59])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm49236268eec.21.2026.12.30.07.10.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:10:20 -0800 (PST)
Message-ID: <6b351edc.32522e37.a9a05.64ff@mx.google.com>
Date: Wed, 30 Dec 2026 07:10:20 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>,
 "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: [BUG] mm/page-writeback: dirty byte and ratio limits can both become zero
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

Hello,

We have identified a race in the vm.dirty_bytes and vm.dirty_ratio sysctls.
Concurrent writes by privileged writers to the two limits can leave both
at zero.

dirty_ratio_handler() stores the new vm_dirty_ratio and then sets
vm_dirty_bytes to zero, while dirty_bytes_handler() stores the new
vm_dirty_bytes and then sets vm_dirty_ratio to zero, with no lock
in either handler. If the two writes overlap, each handler can
zero the value the other handler has just stored, leaving both
fields at zero although both writes requested nonzero limits.
Readers such as domain_dirty_limits() then see both values as
zero. The dirty_background_bytes/dirty_background_ratio handlers
follow the same pattern.

  T1: write dirty_ratio            T2: write dirty_bytes
    |                                 |
    |-- dirty_ratio_handler()         |
    |   vm_dirty_ratio = R            |
    |                                 |
    |                                 |-- dirty_bytes_handler()
    |                                 |   vm_dirty_bytes = B
    |                                 |
    |-- vm_dirty_bytes = 0            |
    |                                 |
    |                                 |-- vm_dirty_ratio = 0

Both fields are left at zero.

We reproduced the issue on v7.4 (87b69755cfd3) using x86_64 KVM guests.
On v7.4, both fields were zero in 2,254 of 20,000 trials, and the derived
dirty threshold was zero in 3,310 trials. The background limits showed the
same behaviour: dirty_background_bytes and dirty_background_ratio were both
zero in 465 of 20,000 trials. None of this occurred with the writes
serialized.

[   73.902553][ T2149] BUG: KCSAN: data-race in dirty_bytes_handler / dirty_ratio_handler
[   73.902565][ T2149] 
[   73.902568][ T2149] read to 0xffffffff95a880b0 of 8 bytes by task 2148 on cpu 0:
[   73.902573][ T2149]  dirty_bytes_handler+0xa3/0x2a0
[   73.902582][ T2149]  proc_sys_call_handler+0x34f/0x580
[   73.902589][ T2149]  proc_sys_write+0x2c/0x40
[   73.902594][ T2149]  vfs_write+0x775/0x800
[   73.902601][ T2149]  ksys_write+0xe9/0x1b0
[   73.902607][ T2149]  __x64_sys_write+0x4a/0x60
[   73.902614][ T2149]  x64_sys_call+0x1565/0x2660
[   73.902621][ T2149]  do_syscall_64+0x171/0x590
[   73.902628][ T2149]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   73.902634][ T2149] 
[   73.902636][ T2149] write to 0xffffffff95a880b0 of 8 bytes by task 2149 on cpu 2:
[   73.902640][ T2149]  dirty_ratio_handler+0xd3/0x250
[   73.902648][ T2149]  proc_sys_call_handler+0x34f/0x580
[   73.902654][ T2149]  proc_sys_write+0x2c/0x40
[   73.902660][ T2149]  vfs_write+0x775/0x800
[   73.902666][ T2149]  ksys_write+0xe9/0x1b0
[   73.902673][ T2149]  __x64_sys_write+0x4a/0x60
[   73.902679][ T2149]  x64_sys_call+0x1565/0x2660
[   73.902686][ T2149]  do_syscall_64+0x171/0x590
[   73.902693][ T2149]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   73.902699][ T2149] 
[   73.902700][ T2149] Reported by Kernel Concurrency Sanitizer on:
[   73.902704][ T2149] CPU: 2 UID: 0 PID: 2149 Comm: sysctl-pair Not tainted 7.4.0 #1 PREEMPT(full) 
[   73.902711][ T2149] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

The background pair shows the same race:

[   15.921828][ T5045] BUG: KCSAN: data-race in dirty_background_bytes_handler / dirty_background_ratio_handler
[   15.921840][ T5045] 
[   15.921842][ T5045] write to 0xffffffff95a880b8 of 8 bytes by task 5042 on cpu 0:
[   15.921847][ T5045]  dirty_background_ratio_handler+0x78/0xa0
[   15.921856][ T5045]  proc_sys_call_handler+0x34f/0x580
[   15.921863][ T5045]  proc_sys_write+0x2c/0x40
[   15.921868][ T5045]  vfs_write+0x775/0x800
[   15.921875][ T5045]  __x64_sys_pwrite64+0x137/0x190
[   15.921882][ T5045]  x64_sys_call+0x2490/0x2660
[   15.921889][ T5045]  do_syscall_64+0x171/0x590
[   15.921897][ T5045]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   15.921902][ T5045] 
[   15.921904][ T5045] read to 0xffffffff95a880b8 of 8 bytes by task 5045 on cpu 1:
[   15.921908][ T5045]  dirty_background_bytes_handler+0x38/0x120
[   15.921916][ T5045]  proc_sys_call_handler+0x34f/0x580
[   15.921921][ T5045]  proc_sys_write+0x2c/0x40
[   15.921926][ T5045]  vfs_write+0x775/0x800
[   15.921932][ T5045]  __x64_sys_pwrite64+0x137/0x190
[   15.921939][ T5045]  x64_sys_call+0x2490/0x2660
[   15.921945][ T5045]  do_syscall_64+0x171/0x590
[   15.921951][ T5045]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   15.921956][ T5045] 
[   15.921957][ T5045] value changed: 0x0000000004000000 -> 0x0000000000000000
[   15.921961][ T5045] 
[   15.921962][ T5045] Reported by Kernel Concurrency Sanitizer on:
[   15.921968][ T5045] CPU: 1 UID: 0 PID: 5045 Comm: dirty-backgroun Not tainted 7.4.0 #1 PREEMPT(full) 
[   15.921975][ T5045] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm these findings in the writeback limits?

Thank you,
Rahul Priolkar
