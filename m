Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018143;
	b=eUIL3GJ0AqMeZN1L94P1H1tSgsz4r8Oxv3keDV77wr0E69OrGKV1GCAZBpDv69NhK8aS
	 6CpEb9/8ojbFja8hek5QqQdZaDChh4tQ7fsmxN806d2/drvgPt9W4RUPtIxS4o2tcDf7S
	 HiFJDCKihkWv+3HBbzXWEHwwHcqrSgiWwudjVijXVQAtek255v07HCDvuxfzCuK91EZfc
	 A5CPTrYCU3BmAgUkhGdSFhIypO40UWBs28N1uo0qKueaE6WoAUo0Tr1vW3DQEiAwO/hRF
	 PV4SRj6zCO7xA+KiH1IMVdrYbl9g9YKNFKDhFHPwY3wCR+mJA+Uls7mdfYh2Orh+iiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LcgIdMCOeqPeusZcKY6FCQcGifJtC6RQvoktsCEDIQg=;
	b=PNWgnryi0nFMg2HLj7/AGYpIufTzbJ+V07cVB4Hyeg9Mhr8Aa3pFV+IBPea+AaIQe+Bb
	 fKganD43AXOtdZPp8yHzs8qseDwistGnIYfD8bdM8f0IJP/GhgKVUtAgNjtcm+2A0j4n2
	 Ae0MVQQDzGkju0qhsvE+TpZ7Xmt3FS4RKL2bM4+EYXYGzHwRKzy1X8wxmoHZxUvOQXKWq
	 AAixYpMKXmZDAb8KD4FTae7F9VXFF8CxWB7vyQk+K7OygvlWZkVdF08GFZOVCgmX1nQ+q
	 nW1TC4VzhinT2d8OceFc5pgYp69drqFJ/mBDEZT4sGSXvr1AToJ8oEzjimLoo6ZiaKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W6l68SI/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ED2606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 19:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7ED2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6l68SI/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dee593f18so949642f8f.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018141; x=1797622941; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LcgIdMCOeqPeusZcKY6FCQcGifJtC6RQvoktsCEDIQg=;
        b=W6l68SI/otdYpwcV43isxXV7bLKrYtldSB45xZ6MJpSWVNBGcwqCVWPt3LftghMWLT
         J+bWcFBg4s3fqkOzbjjAa9xW4/Y05t0/JmTr/pO2l1lNJZHyBTFYYaR8QPCFwRTqo0ob
         FVKxGZBMN+xF1VWShbWR2xvDIiVzoKhzJJx311EHflLlLt+ekOX9kIY06E+2BvGknLYw
         h6XNNXB7kwapMZEgHFqBvYCDyAwKIi0axglFvGdSWn9JEQa+Z8QKLoTX8CZiXaxts/Nd
         yj4RZQ6OU09Djmv0IlKWna1H9OImmOnBJyXve7zRQ8l3bPC61etd/GsTueCDPxZkmnEf
         XDpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018141; x=1797622941;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LcgIdMCOeqPeusZcKY6FCQcGifJtC6RQvoktsCEDIQg=;
        b=i7Z8jDG4gTLBggE5txhc0xIbhsrajqFmwmVTZtfAoiCB8JVVIVcLI0ttg/aAOFxOm1
         vcIaMUy1P5dO2wxgYlwrKs6wY6ttugT9MxWHlLcV5m840JxCWukbCrVLrfM/0wGYObYy
         1QWTkbjoSyay2ENvtO5D+KnxWo31w23m/5AEHivJpMBIj6yrikhnkjQzr59ZEtvLWu1J
         yIHEWsuyB8eidSWN7GgqZuMrDjF7dfkwywNvWpPeXN3lGm5H4Voox/7A2gq1lTTLRzBS
         fZxF8NA3+CDdKGdNwhOyb+Zb3X49mKzzlyb4j9OSNGAJYtsVV9FdjVCJIia+ilTovmD8
         PReQ==
X-Forwarded-Encrypted: i=1; AL+hErE732NyUxMbQliRug0ryBDybxCg1buWthYPapH0nFQxYJ0I7o1EPJBAhi0CRj8Rck+Jzqeji/g5SheCUyNN@vger.kernel.org
X-Gm-Message-State: AB4q+uGoAHlufAZlP6PIqzE7QVipS0jYHZziYwEY99WO29j+qj0Ur3Gp
	QcFlkufjsfIrnwUzUU6dTGHo1COcAzK1lFwlogMVmjI51mv4l2hNufFY+BosEWXaZ4z0KxBg
X-Gm-Gg: AZFdTZc8nTK4cM8DuWslDkHn5QUJAjRIoFLwKTKKQFwGHOUUgb/sw3n5LaGfK3czZzH
	FMn25WBf+RqlQFPrVhY0lPPPVCCEtbf5Ipf+jQ5o7K+2Z19NrKj6QxkjLYdUgEM5dZ618IHRaf3
	Zo+Nn1J7pWE/OInNqU3Yt2QM4V8rFY4RxjlKlWtUw+s8ms9TWYmLB8dzalffieQMOh5wiMv0Z0K
	omC/BnxDD2XfIRRRVZItnbIEfd9GiOSDIFOq4OOBF0/Zx1unZ/d1eFbKXENP0LFYZFF3o5nZYAG
	6/eXRhMHC0hxLfSaTM42djMOQJZqXbK/ES9iWUj189gJz/bitm9dNdztamPRqjRx4xLJMFRvqbH
	Z2zh8MDvNYKC71n7klIqKlIiBRYMdh8vdKt4qhX2a9To8KGCS38s/Y52xd9M5fYawuiVG09zTZI
	Cfh865A+YdNtFihJtC/FZ/6LB3WlWEUOqOWgVcUHjh+3Nel6aNRNzjnfrd3zVhhFbPBfaxZ5/zZ
	lt9zhGO7WTpaxHWtXWB70HuKsqTm7ic4HrlY/A6RnpW1+iwztlXcjLZVPf+TwR7TKNJ748BoPLe
	WeXzAzrTXtTAODP924rP1tVcUbFydFrl3GCUR5rxNkSa6MmHdUU8uCT+Pzi7CSHfrK51EIQPibx
	T2cXXs8ERGpG1owtO8oTsK5kofpZBhO30zItN7gM7pn2b9+aEVMMAdz7hvNEBHN4TZHRWKlnkhK
	iruJUJiazcW+6/mYUAKlgzlHkd1N/wFdcEkEd8HCNjNtYu8vKjA7N3QDEz6aTc+HUk8A==
X-Received: by 2002:a05:6000:2c0c:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e33ed50aa8mr6575862f8f.30.1797018141021;
        Fri, 11 Dec 2026 11:42:21 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:20 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Subject: [RFC PATCH 0/3] fuse, virtiofs: reclaim unused inodes at a
 connection watermark
Date: Fri, 11 Dec 2026 20:40:06 +0100
Message-Id: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3cy8/JRU3aTSlPTUEt3i1LwUXQsjMxPztFTTJFPLZCWgvoKi1LT
 MCrCZ0UpBbs4gsQDHEGcPpViIbHFpUlZqcgnIWKXaWgBDknuwgwAAAA==
X-Change-ID: 20261211-inode-budget-send-82647fe5b59c
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>, 
 virtio-fs@lists.linux.dev
X-Mailer: b4 0.16.0

Hi,

A virtiofs backend can hold a host file open for each node ID until the
guest drops its lookup references with FUSE_FORGET. These files hold
vnode references on macOS. In the Virtualization framework setups that
motivated this work, the VM retained descriptors after guest activity
ended and applications outside the VM reported ENFILE. The guest can
still have plenty of memory.

A host-side fix could release those resources earlier. Apple supplies
the affected backend as part of its Virtualization framework. FUSE
supports FUSE_NOTIFY_PRUNE. The v7.4-rc6 virtiofs guest driver provides
request queues and a high-priority queue, with no receive queue for
that notification. A guest-set watermark can initiate ordinary eviction
on this transport.

FUSE counts live guest inode objects. Above a nonzero watermark it asks
VFS to scan unused cache entries, aiming for an eighth below the
watermark. It backs off when the count stays high. Objects in use can
keep the count above the target. Zero disables budget-driven reclaim.
A later lookup of a reclaimed inode can cost another server request.

VFS keeps the memory-cgroup walk and checks the remaining demand between
nodes and cgroups. Each request is limited to the usual superblock scan
batch. The helper is exported to fuse only. Virtiofs exposes two device
attributes, inodes and inode_budget. A device-local mutex protects the
mounted connection while a sysfs callback uses it.

In software-emulated guests with memory cgroups and lock dependency
checking enabled, arm64 booted with built-in FUSE and virtiofs. Both
arm64 and 32-bit Arm also loaded fuse.ko and virtiofs.ko.
With virtiofsd 1.10.0, reading a 16-file fixture left 17 live guest
inodes. One policy write setting the watermark to 8 brought the count
to 6 in all three guests.
Files remained readable. A held submount retained the same connection
setting after the original mount detached. Final unmount withdrew it.

All measurements are from one MacBook Pro (MacBookPro18,2, Apple M1
Max, 64 GB). The KVM and macOS guests ran v7.4-rc6 with this series.
The emulated guests ran the same three patches on v7.4-rc1.

  KVM       Fedora Asahi Remix 45 host, kernel 7.3.4, 16K pages.
            arm64 guest, 4 vCPUs on the performance cores, 2 GB.
  macOS     macOS 27.2.1 (26B131) host. arm64 guest on the
            Virtualization framework (Lima, vmType vz), 6 vCPUs, 8 GB.
  Emulated  QEMU 8.2.2 TCG in an Ubuntu 24.04 arm64 VM on the same
            machine, virtiofsd 1.10.0. arm64 guests with -cpu max and
            a 32-bit Arm guest with -cpu cortex-a15.

On this tree, a 20,000-lookup workload gave the following increases in
open descriptors above each run's baseline.

  Host measurement                              Off  Watermark 4,096
  Asahi KVM, virtiofsd 1.15.0, sampled peak  20,032            3,895
  macOS, VM process, after the walk          20,101            3,925

With 5,000 files held open on KVM and a watermark of 1,000, the guest
counted 5,005 inodes after the walk and 1,002 at the first sample after
release. In one run per setting, the first walk took 21 and 16 guest
system ticks with the watermark and 4 and 14 with the policy off.

Open questions

- Is the scoped VFS reclaim helper an appropriate interface for FUSE?
- Under software emulation an idle guest stayed above its watermark for
  30 seconds. A further pass reclaimed entries in a traced run. Should
  the worker recheck when inodes become unused after backoff?
- Should inode accounting be limited to transports that expose a budget?
- Are a connection-wide setting and a live guest inode count the right ABI?

The host observations are discussed in Apple Feedback FB25936171 and
the linked reports.

https://developer.apple.com/forums/thread/741572
https://github.com/docker/desktop-feedback/issues/218

Claude opus 5.5 & fable 5.2 assisted with the original implementation
and measurement tools.
Codex astra 6.2 assisted with the revision, code review, builds and
guest checks.
I've reviewed to the best of my ability.

---
Lachlan MacKenzie (3):
      fuse: reclaim unused inodes above a connection watermark
      virtiofs: expose an inode budget for the mounted connection
      Documentation: virtiofs: describe the connection inode watermark

 Documentation/ABI/testing/sysfs-fs-virtiofs |  22 +++++
 Documentation/filesystems/virtiofs.rst      |  27 ++++++
 fs/fuse/fuse_i.h                            |  24 ++++++
 fs/fuse/inode.c                             | 126 ++++++++++++++++++++++++++++
 fs/fuse/virtio_fs.c                         | 100 +++++++++++++++++++++-
 fs/super.c                                  |  68 +++++++++++++--
 include/linux/fs.h                          |   2 +
 7 files changed, 362 insertions(+), 7 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-inode-budget-send-82647fe5b59c

Best regards,
--  
Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>

