Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867703;
	b=COG2l8lyucDASMvt7ZLw6PLAhWWtRcvMc17QAtUrNBPyIJbXPtwo/g4Jz48Z9HSXgjuv
	 LjpGcZwdB/53D2sf3a2zvL033sXKKHzRJV19m/lpwzHWaZAje6b7VaNNBrTCB8MutFfEf
	 XSP/30p9My9Q0xhzW+dA29fdkxsDPACW1P6Yx2gVyt8CeyVbGJmBAwBGa4PXDZB0UVoUh
	 0WrEVzHcN2d8DzoIwexcrH/8jlJIy/85HxAaKZ9SRYVIdNYDofXlyzOM0p5e84KlqZoS1
	 cgDfPWyVP65a407HFGkrcNqHD9mXjGaFJuuhFv4+mqPhfVxYXEglVDEbTndsYS7MubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c3nZUf2OxAFuqZlbkgeqM9S3ZaDmLdWkmNVGZJ8++uo=;
	b=bri2wLu7dMv4XKeHa0wdn0gf05dBI4HQC+f8fPn6KLuOqOOWMwLmaq6Y5Rj/8BWlgYsk
	 isqIqIjMhd5fOGEFgnTWBskPmd2m56QafMrKOGGHEH8HPJ2ali/qpTlf04GZFBg+X/QV7
	 WeSGKqlAA/wx0+IjOcXLaCArJvzPJvjx8QxytiWQbg4guAmdQPwp7wpxuhDs6pOiZV4XK
	 9lW6qN5Nw0PWTHCheIUPr2LWzeMW5vxDtlZacMls8q/qrcj/AmJEyrZAkG/+zWBQ7S1Op
	 H9CNP6k+4v7syQRsPH9fe7DtwA7GxA1IePi3GzN+BZ2/YFXpLklxL1ASfXc3Kr3r49w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVcStaab;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323EC606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 05:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVcStaab
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56077e737d8so104755441cf.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 21:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798867702; x=1799472502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3nZUf2OxAFuqZlbkgeqM9S3ZaDmLdWkmNVGZJ8++uo=;
        b=FVcStaabrEWwKC5v0mTH3ra9iawoEmWyIyGpO5cVKyQ//ZdPB1PWmJwVt/UWLB6M0O
         KGD2o7p4jicgAMHThzNx5bLHCXoo7xCNNjatDv2zzOi4aMr6mKneWMlHab3iIxVJYA7v
         mMxPDIYyVEv6BoJDQ+5gDb8EMUMdBpoyeGVjSMRJwQqf+r7g6Xyn2X2CCB4oHfptSUEb
         ogVDLbx8yLux3J1jc51ibUn3QcoP+Zs+mBlKUPSoYUh29eRo/RMSFVYEV0Yr3mSskPxr
         Ap2X2KBRMJ92SKl45MBfvARXyser8cnq6MGutoPGUIF5AwSTKx6lOZHiKQ6wwSXyY/iY
         z0rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867702; x=1799472502;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3nZUf2OxAFuqZlbkgeqM9S3ZaDmLdWkmNVGZJ8++uo=;
        b=1Sct8DGISdnyky2vhRibyodthqMuDw0jQ4cHf2AWCPxqTsnKub4EPGwUd7vs2N01+s
         PuxDpJ7D4xJB20XWKdLoo9zAeXSiJ8oWy9hidICnQt6Q5jFgH3bZ1RcAr31OwXndBRel
         p6uixnQO/cK/PYd+uzB58+qzihwFR3a30rubc+ddfSEHlaL+CEhXpeiGcwmsdPnvgds8
         ZnXBHflyFWvKD4VSJIiL66oz3qXY+qJGIFpg6JAhPbIvtdGEu4zF5PlS3A04FL6GcUUC
         IGV53q3Tr1ITj5QhGdfriaxi7oAUwnrLaeJT4Li4C13gW5oOHP7NNmR8t0D2uFPXQCHi
         5aXA==
X-Forwarded-Encrypted: i=1; AL+hErFeb7wqJQ/y6y6dSdiAkAD2nf7IpTUfxFVmFUkH+zSGwprUR4lUVRHtdanp38Oy9iwFV1kZ7b8SMuQ0+x2c@vger.kernel.org
X-Gm-Message-State: AB4q+uH+ERNnCwdMfJnQlsnilOHf+q2gBZOIoWG6ANarngo2DCMU9r7m
	623sCC8ABg2YiGnyYvpeJ1+dnRa7htlrxscoj3JoCFhtYab+br4EviNL
X-Gm-Gg: AZFdTZcxUDHuLJxyquF0xbjZOS9/s6mLWKr131K1DfzE0XfjDLO+Lkz3nm0xT5MDRDB
	pU5HHT4+f0BhrIQJ/5IYpi0xc7H35tZI0IBx94LukOwlsu8ui56MJIYEuufCisoBxt+sg58teYq
	zPeqpqtjZWp/0WAcxcFMNiqpXYVmL1IMclXygRHOEVaEa3E/aggS10ylJDkhMEN4AYhnAAkCv6/
	44gwp618Z7HhVVnaPMVmYWFp7hUUuQvLsQBoyP81wmoXqAAfXfsztfRGG+Uvq8mthM/c7gDudia
	utmP8TXc7Z9tYsnuwhcZtEA4SZySCAismTIKwCEf+UZuUFtvCe+uAYooLBsWTbz973j2OnffFgP
	IeYOHDs9tV2E+7euKcyU9GHg0yeNDluyMTEIooYSkyzGG2NXVfsLM2ZGiIWM96a5eeSPL9XXa+J
	QZ+J43N//G25N6kLV7WNGSUKs8lvAzcjPAitRQbWsstUEOAe9NB9SkrZ1KuLEnuQ6N3ILvFFhN6
	M7jZ4zFviabx1SpQrSe1G6IXkfaQnrIyMwf1QaNLgbnFslfYeSFNaMY0VyPafrcyqeRaAaKljvr
	ltxw4sJsrZygWtDmo2kW0xUgRd3PVdzSyI5FZlw1GBkqfLmU8vKUSSdUBREaD9B2JoKgOmsZnDZ
	sg9EpOUbSjgDuGODwt2qPOp8M5/vdyCm/THjyGBCwLp6RJ8L+TTSj3r7fKgmCxP5qwErblZIydu
	vnH8JcB5oWlQ==
X-Received: by 2002:a05:622a:a882:b0:560:7560:e0e7 with SMTP id d75a77b69052e-5608f48817amr599814381cf.63.1798867702128;
        Fri, 01 Jan 2027 21:28:22 -0800 (PST)
Received: from desktop.myastound.com (216-164-35-7.s7685.c3-0.snb-ubr1.chi-snb.il.cable.rcncustomer.com. [216.164.35.7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56092fcebf6sm251424851cf.11.2027.01.01.21.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:28:21 -0800 (PST)
From: Eddie Susalla <ejsusalla@gmail.com>
To: cem@kernel.org,
	brauner@kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 0/3] xfs: protect direct-I/O mappings during CoW
Date: Sat,  2 Jan 2027 00:27:36 -0500
Message-ID: <20270102052739.343755-1-ejsusalla@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Carlos and Christian,

XFS CoW completion can retire an extent while older direct I/O still
uses its physical mapping. If those blocks are freed and reused, the I/O
can read or overwrite data belonging to another file. IOLOCK_SHARED does
not prevent that remap. This series keeps the mapping valid from before
lookup until submission and all data bios have finished.

New iomap methods let XFS take and release a mapping reference around
that interval. Before remapping an extent or cancelling written CoW
extents, XFS excludes new mapping users and waits for existing users to
finish. The wait happens before transaction reservation or ILOCK
acquisition. The reference is released before filesystem completion
work, so a direct I/O does not wait for its own CoW completion.

Because CoW writeback waits for that reference, direct I/O must not hold
it while faulting in user pages, acquiring mmap_lock, or locking
destination folios. Iomap pins the user buffer and dirties read
destinations before taking the reference, then accesses those pages
through a bvec iterator. It also disables polling for protected
requests, so data completion does not depend on the submitter polling.

The pinned vectors are checked against the device alignment requirements
before each non-bounced bio. Bios stop at incompatible P2PDMA page
boundaries, allowing a request to continue in another bio. Hole reads
and bounced writes retain their existing buffer-alignment behavior.

Patch 1 adds a separate bioset for direct-I/O ioends. Patch 2 adds the
iomap methods and buffer handling. Patch 3 adds the XFS references and
drain, and releases write-integrity resources before metadata
completion.

This applies to direct I/O on reflink-enabled mounts, other than DAX.
Pages stay pinned for the whole request, polling is disabled, small
reads lose the simple path, and CoW completion waits for direct I/O
across the inode. These costs need consideration, particularly on fast
storage. If part of a user buffer is inaccessible, the request returns
EFAULT before transferring data. Other filesystems and XFS mounts
without reflink keep their existing paths.

This series covers direct I/O only. It does not change buffered reads.

The base is 4282ca8931bb8199f569bb2bb46752b22b6b31f4. The XFS patch uses
Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork
after copy-write"), which source history identifies as the origin of the
retirement path. The first two patches are prerequisites.

The final debug and non-debug builds completed with W=1 and no compiler
warnings. Fresh tests passed for delayed-device mapping lifetime,
ordinary and IOPOLL io_uring, normal and registered buffers, page-fault
and mmap races, invalid buffers, short I/O, and requests up to 300 MiB.
Pin-accounting checks refresh the per-CPU counters before comparing
them.

The non-debug RAM-disk tests check every vector, including malformed
later vectors. The debug DIF/DIX suite passed all nine cases, with a
clean filesystem check. generic/143, generic/362, generic/463,
generic/647, generic/708, and generic/729 passed with ordinary writes on
the non-debug build and stable writes on the debug build.

Testing used x86-64 QEMU guests. Additional review tested P2PDMA with
mixed RAM and controller-memory buffers, and device atomic writes, on
emulated NVMe. Those tests exercised REQ_NOMERGE and full-length
REQ_ATOMIC bios. Real P2PDMA or atomic-write hardware, low-memory
exhaustion, other architectures, and the full fstests suite were not
tested.

I checked current mainline, XFS for-next, linux-next, public archives,
and CVE records for an existing report or fix. I found no matching
public record as of 2027-01-02. The detailed report and reproducer will
be sent privately.

AI tools assisted with the discovery, code, and testing. Please let me
know if this is already tracked or if you need anything else to
investigate it.

Thanks,
Eddie Susalla

---
 fs/iomap/direct-io.c  | 224 ++++++++++++++++++++++++++++++++++++++++++++++++--
 fs/iomap/ioend.c      |  12 ++-
 fs/xfs/xfs_file.c     |  75 +++++++++++++++--
 fs/xfs/xfs_inode.h    |  62 ++++++++++++++
 fs/xfs/xfs_ioend.c    |   8 ++
 fs/xfs/xfs_reflink.c  |  28 ++++++-
 fs/xfs/xfs_super.c    |   2 +
 include/linux/iomap.h |  24 ++++++
 8 files changed, 423 insertions(+), 12 deletions(-)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
