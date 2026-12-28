Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441518;
	b=JHVDryOQnqO0cCzBPVp3ja5kJ8iFIieli2TuHzI0Jihq+VN/ByRwTUMn8qI44zKpfNLn
	 ubxwKxyTraJbMkhhVNjbyNoSj7S1w2mwzv1zYo+n4DhDoHVdUTApVQPFAWNPuYxrJktkr
	 GMwJ0MQuaJDXjTwXIUe7r3SEuIpqgFN7YMcispSSSP3Rs13jdqnra/Te+B01X/sl4YTId
	 VddTOPlbTNBOM/z8sSfcc1gec7RQa8G4IdYz3Z68G/8AH1k6At2CgcofIVVwY/h7wHlYU
	 gxkSZxvwTKBmNIIkwh4Juec1pjCJdXGeqFCDK7QQeFIAaBHO/Wu532eLGe/vVvN6J8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K2ARQVyM45TMjzQ2w1W6uCAFQQ95zv0mTU565o9jZNw=;
	b=yQsz+oezNrUvweJkdlDILLfcwb0jb8OrW0y+uIU03L2mb1h3GIinssJLSXykgajW7kFN
	 ByiSwP+n9zpvoi+XBa8HHHFqVX13yzkDRTYMJy8UrnPtCvzbNJsS0/mtZAoVJmmiUJnQF
	 FVvTFNXyfpVbZaos86S7hhFC+cclTCdVhy48iS8drbEuuL5hrkrz87+uOmKwWq3flD9rR
	 c7gorb91uzJ8OCKQkf8a2+vUIp8+mOqCZC2hYA0X7BSIZxFeP/IonefGTrz7aacNw6ZCp
	 p9BnX4s53Jn23jt7MhWtNX0ENiWiugm9ZGmJCJ5UjOR+gsos4EFYPmUn/F2NZRbgyQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ7V+kW7;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D81606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 07:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ7V+kW7
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so2745060a91.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 23:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441517; x=1799046317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2ARQVyM45TMjzQ2w1W6uCAFQQ95zv0mTU565o9jZNw=;
        b=zQ7V+kW7dr9V4rB3hqI1IfmqdqHYmJkA6fxgyICp7C+/IcEi0t4R2Q32GCGkJVNBft
         zgPZ7Ml3K+kfswd//R6PCSTC7qBconl6JdfasHDID9GyW5KFd8n/j5xittekp1AbYQhA
         kLx1OFj/cTUqlspSEQQkLWQdAxl/ZTNgSmqTmjwqW0u8S62RlLRMpFQhce1TeNTH/3zf
         ZbL8HQMRiEQH6Xv0pA+6j96Fv7jJGnu2iM/eyfOnIFCrx/0T70IflgFIM+lY7uFOJ0ez
         wU+MRA1Y8pkbbot1E6sGToqwWswB1syWUwQ5Lq2aG/HQeDWBlvDlnlXNFfrOwqpOby4C
         xZ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441517; x=1799046317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2ARQVyM45TMjzQ2w1W6uCAFQQ95zv0mTU565o9jZNw=;
        b=C9P86IvgCDNzQrvTLWzZQ4FCRZYJ75QRv+x8Z1duKAYitLwsDoECHVtX1tQhuCQfW7
         kaQHbygwSkr9g3vKHBDdi1/xwAlbcEsNl3GLM+YhyzToY8gtOT2dEif514Sa7Vy/jDgW
         iiNcrxYZ5vtr+8oAulCty4X1yL/9vWX8C1qQieb27kCTxZ8rBdrSiM4WkBMU8syda1qt
         QnNMHtC7UMUqcuRhKJ5PiucmDoUXfyUXt784mXQ7M5NzUdgAQkUPElMFbF3BA8MB58ED
         c++EMlPZ5XgUjWoFb/hTw19Oarv64YqVs7vSbtqAaVMzSVaYTfIpdctMRAZ6KBGyRwfZ
         kWog==
X-Forwarded-Encrypted: i=1; AL+hErHFfWej+kaH3hoPYEDPjh19oKNnTjqXJ5ryDH3oFQ+0u21b8zm1/6q8JaGG48BCUXR6b+6lMyVhPdHAI63T@vger.kernel.org
X-Gm-Message-State: AB4q+uGIyz3CDZV7Fk4rmQUH2i96l0MuN3ZyAE1PeCyw83tpikRDZE/Q
	dBCQsGbmJ3t3fSLqhLoqmz8SH/MbzN78VDM2hEiLiWo02GB9nNMo8W9nXmKXEdlz
X-Gm-Gg: AZFdTZc56uFQlGPebiWw5OJstq+FVnEa9q8QcwmSdq1hFLJmNAC8ElFiUr2R8jagJYw
	SPj29eKw5n8dtLL2fjIB/HVvn22NyQ5GO79sMVuUmsGLJ1q3sYdSuqavR2lL2rYRG8JlAx1l53L
	ScbdQyXHq/8ETKCt1GyHE0HgTBpxWkHPHnL++qbAxgVbIyQxXWcloXSidTJRQ6HAzD9GkDgLdEf
	MCjslRcrFnuyr1DbASuNIGwboP3NLxIjEOo0+JFuVj6Lpd0v/LVz6FSKdp8ay/e7XANgLCiZ9lh
	R8N92qN8T61HJpHUjGyeR+eXEeXUV4LzejmJ3ErwcRdVxTvpm7iJbrb/HsoQhiNyf24zKkwKbTS
	m34hcRcq6JqqJfj1G+JYBztWf+PlPFM52VVOZmH/0KKv9ARvvQh7O8Nu6ubIj6eYZMnqoOMu6LX
	247cF5JZYCP8otSNGMz8/7TD/GoRqHsoDIRYXDpm5uh8Ol8Cvjj8bVMBSsW0/VoY+wKspVgX1/q
	HmRdAQ4TuHhwTWERkyDsoRvFMIiS6ZkD4fKiICVLwZXKNgFqmeAxoMIkZglkmEVoxmnw3TXgCwW
	1lzbY3o3csLd5DhrgjtWINynuvkpsyu7/4SGDz3irg24vcogM0XqXM9I
X-Received: by 2002:a17:90a:10c2:b0:3bb:f56f:e19 with SMTP id 98e67ed59e1d1-3bbf56f143amr6410054a91.22.1798441517442;
        Sun, 27 Dec 2026 23:05:17 -0800 (PST)
Received: from tmp.IQBy9Fe96P ([121.30.148.183])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm40663424a91.14.2026.12.27.23.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:16 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: tytso@mit.edu,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	adilger.kernel@dilger.ca
Cc: dlemoal@kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH v2 0/2] ext4: avoid synchronous writeback wait in ext4_nonda_switch()
Date: Mon, 28 Dec 2026 15:05:07 +0800
Message-Id: <20261228070509.2988045-1-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Diangang Li <lidiangang@bytedance.com>

On nearly full ext4 filesystems, ext4_nonda_switch() calls
try_to_writeback_inodes_sb(), which waits synchronously on a
tagged_writepages=1 (LONG_MAX chunk) writeback work item while callers
hold inode->i_rwsem or mmap_lock.  With a large dirty file on a nearly
full disk, writers can stall for minutes and block unlink() trying to
free space.

This series restores and exports wakeup_flusher_threads_bdi() and
switches ext4_nonda_switch() to use it for async writeback instead.

Changes since v1:
- Rebased onto mainline (a79543c10b20), after commit 611f5f2bdc22
  ("fs: change wakeup_flusher_threads_bdi() to a static function")
  entered v7.5.
- Patch 1/2: make wakeup_flusher_threads_bdi() non-static again,
  restore its declaration in include/linux/writeback.h, and export it
  with EXPORT_SYMBOL_GPL().  Dropped Jan's Reviewed-by on patch 1/2
  due to this update.
- Patch 2/2: unchanged; added Jan's Reviewed-by.

v1: https://lore.kernel.org/linux-ext4/20261207141250.120253-1-diangangli@gmail.com/

Tested with CONFIG_EXT4_FS=m build, ext4 KUnit (562/562 passed,
including ext4_nonda_switch_test), xfstests ENOSPC/delalloc cases
(generic/015, 083, 102, 127, 224, 231, 273, 274, 275, 324 and ext4/033
on 4k ext4; ENOSPC/delalloc subset on bigalloc), and a 20 GiB 40 MB/s
QEMU reproducer:

  unpatched: writer hung >92s at 50% full (6737 MiB dirty) in
             ext4_nonda_switch() -> wb_wait_for_completion();
             small write in another cgroup and unlink() both timed out
             (>45s).
  patched:   writer filled to 99.92% (18666 MiB dirty) and hit ENOSPC
             in 12.1s; small write in another cgroup returned ENOSPC in
             0.1 ms; unlink() finished in 25.4s; no hung tasks.

Diangang Li (2):
  writeback: export wakeup_flusher_threads_bdi()
  ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()

 fs/ext4/inode.c           | 2 +-
 fs/fs-writeback.c         | 5 +++--
 include/linux/writeback.h | 2 ++
 3 files changed, 6 insertions(+), 3 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.39.5


