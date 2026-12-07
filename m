Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652784;
	b=GQJx9fPHuopKxu/v3xDsxZ+b7yJhs27KA3DETF7QFKkroO1+QqtuDcheGGdlz4E1WuwQ
	 UVV+bTOxgdOegYwf4XQ93QfPOWg+2sBfgYAsw4EWKCVzEfboOkdtrMRdGAXLG9B+wORnx
	 AUxdryD/iasQI+0JkL1AvBCy/saTc0pm5gB5nCUG+Nv0LiiEbvhHJFUzH0Guooo5igKiW
	 1G90rglOVN4UpS6fkNnAzeiLq8/kmMgbUbAq7VI5H03jO14Gf+uDt7cH2KAX6cf74cCPP
	 FvLs1TV3W6OZMs0JuLLIpI/QiFTZqw94hoBtZdP9W4WyxGBDziRd/vC8DufAZusqfvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5diyrHBU5PNC60UBtaJ0WANIJOr7Hkj5aLukoTfrmf8=;
	b=ivuXoUUDFHjL8uIhyB67GYoSVX4+tmyam6EYxvXfoLBJHb+kjCarBp0qt9UD/EXYHsFH
	 4OmLF5TXUMQrbAa4aS/BvPl9r1ebbWvyR9l8Q1TT6ftu/Noi7ZOb3my49dZ8FKsTTyCy5
	 hX2epUnmetGS+lClUHQ/SS8QEfZ8/0qmejn/rC+CV8mEDub1V6m6BzeqBOL5I4ToUmIyd
	 mwyNvoVZ9gMT2t3KV3XIUvGq/2LI8Ge35XLrAV+B5ekGfLLJK4mtZlQC363229k3f5uUb
	 2iA/1tE1PGUjnGAolm19aQiWdIM1GaPU6h0j2ePWdmuKWM9pbWCno+4H2qs4eGxCsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=styh9OEL;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BAA606A6A2
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 14:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BAA606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=styh9OEL
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso22535425ad.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 06:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652783; x=1797257583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5diyrHBU5PNC60UBtaJ0WANIJOr7Hkj5aLukoTfrmf8=;
        b=styh9OELOTs3zJe/Q/2+5SciXnRJ0yPhMP0dpEXyU1kZx9Ire1pvbB3ILrJcPBph1z
         bqZoqN+Cupcmy5Fgjtd5GljOmd2qTK+YQCQCHlfNhr/3WYFo4h9y0/IVKWCOwk85my86
         Lwft5Uz5lQwnON5OY7SfBV1jWbOh9P8WwD0jL+TQv6QdeLur7DZEDwNgQmG9RbolqTF0
         Eo6h3fkx26MdTmCl4CAZbJC3t1n9tfgWvo5QnQOhSi0iGTqYphvLdY5u1yJel53QDOD6
         LwDRo7Ko170zWkAfc47rtiBu7Y76C3G0GIAdiFRA/7xcV6ZhQfj2WVsB8yZ8M7M1ExNO
         yzag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652783; x=1797257583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5diyrHBU5PNC60UBtaJ0WANIJOr7Hkj5aLukoTfrmf8=;
        b=OfocGEnVSalmPP6ZTFnxLNN4hF0Ouz/vmdLC9x2zL/lLwRvgNA/jG+1/N//yrxeC6Q
         t2wjOBRrExY3pvwTBp2KdFcq/Sp3b3+75b03vquyUDYBgXZesh6LE/n4KFl6AK1GgJGE
         Hedua6ppKUppTJRYUhUX6u9PQNLt8S6GWK2d7LBCv0GX+SgIqE9pfFJ8EY99T5wI3XLg
         tHdW3UAeIRx0Ri2tVoSSggkQFlV1Cuz0HamoSUH3R/O390Ftm4ICi48XZrokeu7nrURg
         cy4Lgdha3P8v9tiOAe05wEbS2bhziA+Y+nBZERVLpcCBl60BEJGUs2Bfq/+MCuobUbJN
         Fd0A==
X-Gm-Message-State: AB4q+uGEaOmJbI5I+m9wWE7mAcGgaV+4dOKHoW9XKy1Wrbh1Az3jzcpU
	2QpyWoEYsv8bywKbgj6lVqO94XasVFi+205nKTnoOJm4j5kqUsbYO3i8
X-Gm-Gg: AZFdTZdYnmbuPYVbpaVTO6FFBhCkQg5UTD+wX3zSj4bpU8XhRD1UPIPmIiVLJbc2lmZ
	xo8uGjcZKwyZgEBfjFqyANHCIXY7dB3LtZ2y7Z1rWjwxy9ZCArtqSX6bRlZ8zG80bdsqzJh1JVH
	q5MI6QeAPqazdw50N7uyEz/vr/uMrbc1E+jhZonYOwFy5loaP2FPol+FkJrlp5xcGpLJF+YpO/h
	6TpxB3cb2U6aHIw77JwCWmLXokCCkb/kxiXTcp7cR7tjAOQnKSdy0Evliw3hqpYYiSsEEHO3AIE
	yQsMhDlKKU6mJ5rdVMazWKPJnmOW5eAcT9UDlU1AzURZqoNHUSRst5q6mBfYJh9A/kwMgTHy5aI
	TTlTOYIgYmWcB9R0y8040V58wg39mhCz3IVfJf9an8+OIuV97Yl/apypipl1OvCyKbYzZOO95Q0
	cxmTlQaaCFY+XUIZd1FK/mgvKXsWs+MmTrAQ9Zs4gg99GZKHx1XvZMRWd42eONwRRd28r6AHv6C
	ViFb13FDT6lvb1bERy++qqLhn2EGLr2M8/iyihXasHN2oQHCjH2KChZKOY/3gYoKQ/Th51lqasz
	2Ecc1I8vyGqdMvotsXsCsh5xkamsTMoTi9c=
X-Received: by 2002:a17:902:d4cf:b0:2ed:4d3:6ac5 with SMTP id d9443c01a7336-2f1ba058846mr81620245ad.4.1796652782851;
        Mon, 07 Dec 2026 06:13:02 -0800 (PST)
Received: from tmp.CM7v50ixI5 ([110.180.128.69])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm51672565ad.60.2026.12.07.06.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:02 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 0/2] ext4: avoid synchronous writeback wait in ext4_nonda_switch()
Date: Mon,  7 Dec 2026 22:12:48 +0800
Message-Id: <20261207141250.120253-1-diangangli@gmail.com>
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

This series exports wakeup_flusher_threads_bdi() and switches
ext4_nonda_switch() to use it for async writeback instead.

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

 fs/ext4/inode.c   | 2 +-
 fs/fs-writeback.c | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

-- 
2.39.5


