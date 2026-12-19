Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687656;
	b=bmYsDdIrDmycYbOn/f2f7kOV4FHErEpjlxif76hX0S+l5kded3FGV7zyYAGAIVmcuw3d
	 GcpujU6cYAyzqwNXkVl+fZU/Sf5rqWjGSFiJ9yORyQbqTH6R8IM1qdaENyRTneL3LUWKu
	 4HTDepRDdAYkM9E5hlxRwZwQqn8ygYPhjSKVTipyttff4Nq6Tl8q1lzlE6UeibV/wX7Xi
	 dI1om46rz4iU3u4lcfjkvZIAHUURLO/6AOSAcfGZIi9pFl2UD4yJxCKtuoabq9qdjk2g+
	 fRTZwePe22Jt3BJgi3AOUBF3VJDavfiODUhiSmocnm6sKZokWvYSKaByykOX/tnve5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tsVntS1TahzxMvWkv1P8xyb0vNiN43kPlRS1n6SJj7o=;
	b=IJgfki6fABsepfualltgOWz2aEj339RZLKCPbZuyl7IZXCs9XffdqtwzsJ1kndg4zSUB
	 yKFgNkPDR/32zKFW9y0QHkfgkXLn28EnWM59BqmSXKH15Tc/JRS4uD+tFsUmy1wf0J6XA
	 PGz6zAyompEBHbvY+sm/hKVl6zGJPZL/ew6TIi5GvylxOSAmOyaostnG+ai4X4j4JGi1O
	 RXropwv6kFMveJ4GhKvlQWEL5mQcWBoeOmlGY4E5DGA4l8oi60ASkyCKhEddQTCDFoe7C
	 fUw0FMaIh7dT5VYi7eN+EqXtONH2B7B1xKan8G6altgKwsVoEbiIcxFqOizeF44MQoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mNxDa1/c";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FB1606A332
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 13:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FB1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNxDa1/c
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f59f770a06so976075ad.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 05:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687655; x=1798292455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tsVntS1TahzxMvWkv1P8xyb0vNiN43kPlRS1n6SJj7o=;
        b=mNxDa1/c7Cur7jSL/GCyJjpO+xhJY6U+zOfzU8/daF24bjZ7FvYug8rTcg0Ws3MYpM
         jZ81l6fQc1V2Rq3NahVZcaKJXhc9VIRNuyQaaBHmZMSeFd4I9Hz514dzF8NZfbM3Vbc3
         I39Zk/mULInUusQp8AUB4YFaGwDeeB+3aeEd0DPFcLjVTkzvxmvWVO8M/MyNflT8ugkm
         6j7U2h9GBS7WTDEBzXq3gnsakP5bQ4fjymX7KAM/qwROEN6WQ/VleeWEzHFQw2LJmOaA
         xjyfqQaufmADUO12Hc820tiXany4au8kmiYANVFOwWp4SwayQmG2fE168MItdQFfQzRb
         0a2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687655; x=1798292455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tsVntS1TahzxMvWkv1P8xyb0vNiN43kPlRS1n6SJj7o=;
        b=GS4NsqCPloyHYu99T7/V36cOTg4M5DCwbIQloTGRu7fDq1GMjY4bS2K6L52wdaIrBQ
         jFClwliFektoBPoVF39yQy1tzmyJYk40jy4XPdRe6mzX6SH5J0RlmD6ISExzY/WFrtXc
         yMeTPfUIlYXXK6N7ymwmq+Fvew3CqhC4kudZQpooqWjsulq6dYZLZoHDyKyDBwkkgRO+
         ek4PcwOLBW0y3rdGSOSUJ+VFqTRvCkeRGIZioIzwl2aBLyM022IKw062UUsEOTy9I025
         sTTw4IR2r62grbtbBziiydnzWwYhDV7mPzMBtxx6fiRrR2ORuoeq0x1obEFuGB78D0OT
         0crA==
X-Forwarded-Encrypted: i=1; AL+hErFlHkMfz/vNLKRwON3ecIwKWBQMAgYNAX6b6IQEPa0Wj+VNvT32s2eCZ9fCucq0tUh38JH+B+Zpv/QCHBng@vger.kernel.org
X-Gm-Message-State: AB4q+uGXqfCN0ihOvsTsXH5zJQwk3O2csANMqbfH1ftVnXMoR+C6wd1e
	yBQUzDyUp0bBQRoUo9yiG6wHP3YQhnag3djTwkBtK5OcfEV6qYW+QJzvMqhHG+wE
X-Gm-Gg: AZFdTZfeadE6uOTDDSnkIaQ6CRGeBRlsG2pQc8VZ/8d/gbNzr+QVOiosWmhZsXY2fDu
	V15Ns77OHF7iKSMSagC4dP6R5dBNEKhxKF3MlkqzrqwFzZ1sH2XKhHJORgpTgRJHPpuKakSIKSM
	nyNpfI0uJH18z/glp8XPKhB/eYUE4sEfUbvCZbUSpp2GD9jdYA6gZ6H+rMh7aC7vD3m1OGs7XWA
	155EMwj6jXnC5XXEx2hN1yBNu2+OxRSCrw+DVv6w71/HHN/gQhSdTnF34fNug6SL6EimjBScNAr
	83ZH4rae6f2sQ37sdY9nfQEhLh7Pyo41irPsPC+o2pJ9jf6s60WdHvleA9yqc/1/sfxvOtfkDKE
	6Vc9kPpIjuzP77w/Ifmbj17D5oJF04Ywul3hE+XCDJ/3JD/BZm02xmZVXxhE+Bm+uNAB5AK3YNL
	2FOggVXU61H872j25dn1D3PjlXKat6qRVMuLivVzVzsoSahNgmuBB6tpYItuZoGInoycjC8/9iz
	61KJFFaww4MBUXh6jPmhA2daq6GW6wq4AP4C8ubpe57rsjU4sSAkrNESOLACYoOLB9DKV+Ek/Uz
	hUcIwn40oA0mWc8Bo/7FgEXsh6mzBaxUGTbknrn9JxLEumcPzUy8N3qEgeimluohSu3pwbyrdMQ
	=
X-Received: by 2002:a17:902:f64f:b0:2ef:fb1d:f6ba with SMTP id d9443c01a7336-2f58ccb5370mr14886735ad.14.1797687655347;
        Sat, 19 Dec 2026 05:40:55 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19de81sm11969845ad.5.2026.12.19.05.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:40:55 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/5] orangefs: fix I/O validation, writeback, and inode lifetime bugs
Date: Sat, 19 Dec 2026 21:40:46 +0800
Message-ID: <20261219134051.3863686-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

This series fixes five bugs in the OrangeFS kernel client covering
direct I/O validation, buffered writeback folio handling, and inode
lifetime, based on hubcapsc/linux github-for-next (6d9352b59154):

  1. Validate downcall.resp.io.amt_complete to be non-negative and
     within total_size in wait_for_direct_io() so an out-of-range or
     negative 64-bit byte count cannot underflow iov_iter_revert(),
     narrow to a positive int in orangefs_writepage_locked(), or copy
     past the read request.
  2. Unlock and put the folio on all three error paths in
     orangefs_write_begin() so a failed launder or -ENOMEM does not
     leave the folio locked, which hangs later accesses in
     folio_wait_bit_common().  This relies on patch 1 guaranteeing that
     orangefs_launder_folio() cannot return a positive value.
  3. Handle dirty folios without folio->private in
     orangefs_writepages_callback() by falling back to
     orangefs_writepage_locked() instead of hitting BUG(), and remove
     the reachable WARN_ON(1) on !folio->private.
  4. Initialize orangefs_inode->xattr_cache in orangefs_alloc_inode()
     rather than orangefs_set_inode() so an early posix_acl_create()
     failure in orangefs_new_inode() does not crash in
     orangefs_free_inode() during RCU teardown.
  5. Only call make_bad_inode() on I_NEW inodes in
     orangefs_make_bad_inode(), unhashing live inodes instead so a
     failed SETATTR on a watched directory does not change i_mode to
     S_IFREG and trigger BUG_ON(dn_mark->dn) in dnotify_free_mark().

Patches 1, 4, and 5 also apply unchanged to torvalds/linux master;
patches 2 and 3 are rebased onto the page-cache rework in
github-for-next.

Each patch was assisted by an AI coding assistant in root-cause
analysis and patch drafting, and has been reviewed and verified by the
submitter.  Each fix was reproduced and tested on v7.4-rc5+
(d14d00a5fea1, KASAN) and compile-tested on github-for-next
(6d9352b59154) with KASAN and -Werror.

Zong Cao (5):
  orangefs: validate downcall amt_complete in wait_for_direct_io()
  orangefs: unlock and put folio on orangefs_write_begin() errors
  orangefs: handle dirty folios without private data in writeback
  orangefs: initialize xattr_cache in orangefs_alloc_inode()
  orangefs: do not call make_bad_inode() on live inodes

 fs/orangefs/file.c           | 10 ++++++++
 fs/orangefs/inode.c          | 48 +++++++++++++++++++-----------------
 fs/orangefs/orangefs-utils.c |  7 +++++-
 fs/orangefs/super.c          |  1 +
 4 files changed, 43 insertions(+), 23 deletions(-)


base-commit: 6d9352b5915438da4e9405c4c29fd570250e03e7
-- 
2.49.0

