Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798627724;
	b=OKoxnm+M4aal1gjItmnfMAjjyfhUT4QY+c0jEajZTEUuzVQpmbaJORkspx46UgOvDbUD
	 lhBwF2OlCKtUcSsikB6iTkqHxoqut8PUE0Qb9ycHF/i+BmjgJFaKdRuXXpOkyx9HvJHLz
	 jLKTtiWREogKZ+dGxYy5zjN9PI2bjRC0ekBnRzrlgeb6HKhj0xob+Scc6ftgg/fIYwwke
	 vp0NmLx1NYF3gzYs+MEQ6FerDcp5iVhLyFUk1RTRzy6+Vq4SnPDDp/5wCUTWB5XPOVoPc
	 ScUsu0QCYmrIgVNBDv2OqDglSBx6j1DBV2IsuN1MjMVhDuLnDFVSQoI3uvt/X0Y/0xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dHuH/U/rLPshBqMOQRIdkvebUmnJYH82mhi2kCpQcb8=;
	b=KauySvYhKLQNWraqgaXiTDe7OHpBnw8h292nvOzYPn1WBmV8+d4U2U6HhAlsmdfnY2Ok
	 YvlBBzSuhs7pp3SP5WeK7X7PRjIL6e7ZxT+k5c0djzjlZaLFsOx9UQbGUu8if0fD4Kqyb
	 E6n41mpCw/fLDPZ2+OguYk9gyqR65DKt8ApLo2OV51wosVObWKPPTTF3eq7YO78oHk537
	 DAQWzrf1E83V9XDI9T86IfbSXNw3wO1sQQ+8thDBuuB9r+9JonwTMIDWYNcFx4WNyLWgd
	 kcxrTLZC8eHqLBpG6XKM8THIHP0VKbTjSXcp7AxCDbPsbiNbOoe8w6r+fehCPmVlyiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qe4/r709";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A25606A335
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 10:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A25606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe4/r709
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a7d28898so44993195ad.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 02:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798627723; cv=none;
        d=google.com; s=arc-20260327;
        b=rcK8eJodbIk7oB/+PExo/XP9KAdfPNEOypVOo1em7t9KCMbYFCWjl25+3Dc9jcjz5z
         4hTQjieHwaTMRILeedfEboZuBfhpk7Xw/l8WzYKCcEPwJeME5WY4c6ogFVeyikpQX5Fz
         BDGK/rfDPJr/otp3oLo0m/SnWpPEomi9ydA+G4+CBzs7kA90PkD4BeViFh9f9jusJdoa
         DeXvQ7HAmQzb+adyrtiI0rj9OVZBAEQO+F+Xonv8ZHXgBGRB2B5NyCS3QKJPWJ1H73Dw
         FFekV58Nz1JvcGphPQ7DwCXwM4A/UZucnrt/hDDQaCgA4Z57w5RjLQGsdPvTwD0oK7o7
         Ls1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dHuH/U/rLPshBqMOQRIdkvebUmnJYH82mhi2kCpQcb8=;
        fh=eJ/5bC3TQ+9wnHDl0JWCCziRa97X7J/Jee7FjNjK9Cg=;
        b=Pva4610sKlkYe3rwQyMRt9EaD1qYnA+ehHH0g8N4r1wzKYO9XwuG7Y4PDoTVTSgcmJ
         UhuUzESZt0qKOMwKt+BjRc1NI7iaR3i5/feD6OzNGvEHkV0soqqzZE0pBSnW6MQ7dWML
         AVa1ghR3ddpiYNzjMpSWMpAiLz1XvLoYtLvhLGY7cRwPq+7V8PuJtsFjYYf/MRFZyujW
         E3cZZmvL7GtKts1ec7zpXGLCsfQJJOFfi7xpny4z+hvnPgRZoKQIyVpE+SyYw7tRipa6
         7pfawvcucSCJTAFt8DPlMYWO79TM9ZXrNze4qgLbfhbfv+niO2vr+Ldq5PVwIRQLb4Ek
         0+mA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627723; x=1799232523; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dHuH/U/rLPshBqMOQRIdkvebUmnJYH82mhi2kCpQcb8=;
        b=qe4/r709BVmHtQnOUYnQFzRFH9Wj3rMrJbCL27QzCarBef5UDuITjitnYoPZukpmr7
         FTjMp+k5omUwImRaWXUPKdUxYmO1wwqH07rKwehKqSD4876oBCj1ETciez4ojhtfculI
         90X4X/EUT+4rxvhiALO/6GSo4vJ/CDDHX3jiMXUKeMiWs1euffWFbPc7Mc+Asn5jJGb8
         JoH5+e3WMI80shuAW8smg5WbeHsOFUWFg9a/K1/LNsN+gNInZJ+wV1QO1Z8vofeJQY6W
         cJEmFEwhYlpAL9ZV9m5x7xSaudFhnW+xz3b41LcColTMpP7QDTKtGYEaeG1XaIaHZOVL
         LJvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627723; x=1799232523;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dHuH/U/rLPshBqMOQRIdkvebUmnJYH82mhi2kCpQcb8=;
        b=FDzTMvnaRhmWYB4sVIo9sN8ixFb/n9euthDzCgUP5ZQQ38dsb1Zdmb3qZXxXydfkI0
         A+fLg3qSawEJzIFU/AgbPolhgKhYjp4lSleuZNhTfbjd3IZxPrxGIQ1cH6Q1hC8E5M/a
         /eyguQ9SRzBD+uQ158ompMzO/RUYLYkatlhat8sZsKfjRZGy2gFXZ5hamEQniGp+xGqM
         l/cunf/BhgoewYfjAGeWYnyWLToMp55rHhR5RVoUNY9BspVDztPqvrLGMjZ36fLy4rbS
         vDoP6M4nws/JTF6AOGrm2MmT58EvMtwkO+DhQkoNxg+il4ZJxdPGlKn+Y85XV33CeXIj
         l3pQ==
X-Forwarded-Encrypted: i=1; AL+hErFEbk3CgVNqK33m7Yf3Qb5wgttnBaqsKwt6PJ2ufZmjFiC2Kta1vqbonULSRaWCMIFkw3hiX08gcjm632lp@vger.kernel.org
X-Gm-Message-State: AB4q+uGUQbwwPt0x1NadQVmbeywU8TZVuz6bJg2o0lNXTIfwwG/F6JnY
	cnftrdYtYPZOkTHdaRGMytrgkIMyGE2mEsaSoZxtKsSaAaYyqE6viC8y5muyNyT5V06nNKnWs9p
	8gH6QxUT7h/O/c1dh3gmN/nCWCqZHiHvdEZ5/JdMG6Q==
X-Gm-Gg: AZFdTZfDqG4qbdQhnQ9G9HMB5uYnsbomw5uvLLLPcZ5Po+87ILl5Ny0LH0QcnBR006U
	/OvdWibLv/QvWiuIKy+X+62NnpxiOHzJQ2nu3KuSOet+IIPElpVZZp1lWMkKL/sEetnG7ZK/Nmz
	zuSB7xCvQwSW5KA9GJQgTMoTS8SEPJVONTvuAegvBCUx+sy0odQeRgSQV4np6BxJG2D6N8FFnbG
	2tEsandDc7WCGydhJN/jNdYXFxAQRC+1XP2PWFxXSYOze1odEmbYU8uL9Lv0689l4qYMULsRdhe
	AFfMmEKu28cAFeA9QU+CETnp6bu/Rfs8ADx3KCirPLK1df6hYl22EKm0bM5oImtSi5Cq7esXw64
	H0j5xIt5jktdQaIcQfj1XsjGLnSkmdSShcKaJHX162ARd09NSfDFLkf24WT4=
X-Received: by 2002:a17:903:40d1:b0:2e9:8505:5471 with SMTP id
 d9443c01a7336-2f771d4aa44mr212854015ad.7.1798627722946; Wed, 30 Dec 2026
 02:48:42 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yi Wen <shicenci@gmail.com>
Date: Wed, 30 Dec 2026 18:48:32 +0800
X-Gm-Features: Aa3M54r4WYMAiN0TivQn7Y9V9vx1E4XB4DtAQ-mGlqzyKDZQ8QY_src23_DIG_A
Message-ID: <CAPHJ_V+eodEFqWm-REnYawN_0cji+COvycUbMAxB-OoAMPLxYg@mail.gmail.com>
Subject: [BUG] ns: KCSAN: data-race in free_mnt_ns / rb_erase
To: brauner@kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	linux-fsdevel@vger.kernel.org
Cc: jack@suse.cz, ptikhomirov@virtuozzo.com, alexander@mihalicyn.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I am reporting a KCSAN data race between free_mnt_ns() and
rb_erase() during concurrent mount namespace teardown on Linux
mainline v7.4-22496-gf69035c81d743.

The issue was initially observed during testing on
Linux 7.2.6 and was subsequently reproduced on mainline using
a standalone C reproducer.

The reproducer creates multiple child processes, each of which
creates a new mount namespace and then exits concurrently.

KCSAN reports an 8-byte read in free_mnt_ns() racing with an
8-byte read-modify-write in rb_erase() through __ns_tree_remove().
Both accesses occur during mount namespace teardown on task exit.

The race appears to involve the namespace tree node's
__rb_parent_color field. The ns_tree_active() check in
mnt_ns_tree_remove() uses RB_EMPTY_NODE() before acquiring
ns_tree_lock, while concurrent namespace removal may update
the red-black tree node metadata.

Reproducer:

C reproducer: https://pastebin.com/raw/84ppBeQu
Console output: https://pastebin.com/raw/95dEn8mx
Kernel config: https://pastebin.com/raw/5U9cYPiN

Kernel:

HEAD commit: f69035c81d74357401522b7e4275fa6d7f482a85
Git tree: torvalds/linux
Kernel version: 7.4.0-22496-gf69035c81d74 #1 PREEMPT(full)
Architecture: x86_64
Environment: QEMU Ubuntu 24.10

KCSAN repro report:

==================================================================
BUG: KCSAN: data-race in free_mnt_ns / rb_erase

read-write to 0xffff88800b6d36a0 of 8 bytes by task 37666 on cpu 1:
 rb_erase+0x383/0x640
 __ns_tree_remove+0x88/0x280
 free_mnt_ns+0x7b/0xa0
 namespace_unlock+0x36f/0x390
 put_mnt_ns+0x135/0x170
 nsproxy_free+0x24/0x3a0
 switch_task_namespaces+0xa6/0xf0
 exit_nsproxy_namespaces+0x17/0x20
 do_exit+0x541/0x1570
 do_group_exit+0x15a/0x160
 __x64_sys_exit_group+0x1f/0x20
 x64_sys_call+0x254f/0x2550
 do_syscall_64+0x164/0x4a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff88800b6d36a0 of 8 bytes by task 37664 on cpu 0:
 free_mnt_ns+0x49/0xa0
 namespace_unlock+0x36f/0x390
 put_mnt_ns+0x135/0x170
 nsproxy_free+0x24/0x3a0
 switch_task_namespaces+0xa6/0xf0
 exit_nsproxy_namespaces+0x17/0x20
 do_exit+0x541/0x1570
 do_group_exit+0x15a/0x160
 __x64_sys_exit_group+0x1f/0x20
 x64_sys_call+0x254f/0x2550
 do_syscall_64+0x164/0x4a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

value changed: 0x0000000000000001 -> 0xffff88800b74cea1

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 37664 Comm: repro_017 Not tainted
7.4.0-22496-gf69035c81d74 #1 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.10 PC (i440FX + PIIX, 1996),
BIOS 1.16.3-debian-1.16.3-2 04/01/2014
==================================================================

Please let me know if any additional information or testing
would be helpful.

Best regards
