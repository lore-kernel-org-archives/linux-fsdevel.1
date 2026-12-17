Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550862;
	b=O4WjD7474O+LCZeICptzHOszmlqRo3PgcaD9ITR+Hr230kXpG0HOjlwFp9maWGj3bG0u
	 XcFcWseNYzYWCVgSIGSKe3Ph/S5OxYz1EW6BpVOZNzkGFJAPOMF1OW5PdGq9xZwv8fagt
	 JoPNG1cFxA7Y1oXkLGwzJfDs4uG00z2W2qh9YI9pdKyJZvngZ31KriVCNlyyXPwIvesA+
	 uF3O+99SKcfv7cta6QGv6asxdReqyupRIAkuWCLgiKFeMRuTdmZEfMvL+AlmFLp5li1GL
	 +9ShHnyrnwBkkRX9Wqn2i6a1nuUodTt4ZpjdaZg9lH84kgRbIBCGNQbj0ZzZZ0LSPXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Bukt1SInp9vx61KAebML6uc5KuuPuTD0XkjYFuIF3g=;
	b=41KnwrfINaAUq3wkk20PyYGKw9o0RT6Oh2bEkDLhnh8xmgxPMEx1ThOcQ2YWmPA7MUrR
	 AgwMrgAZnDaF0sJo5TRrLz+LV9EwkGdeBdeuSyV5PQyU9blqRM1ABI3dBRiBuvth6l1sL
	 VgTCBaTCailPt2zvPT6QyoMO6r3n1RwT4xoxThjotJrgpyFDQ4sWh2WaeOjggYEzqSzEj
	 PyagceN2uWbXSRjnrqojgzWFBZ2pkeekiUbpCa5yHNrowOat9CuS0YNH8hH7stLeuFAmf
	 0YktVu1wqtd8/1q2YlxnGgCrlENkkI8raH+Sl67anl1apLl1Id03yJ54Mnd1H7ZRl4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r07MUDfQ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC247606A323
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 23:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC247606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r07MUDfQ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so2230290eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 15:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550861; x=1798155661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Bukt1SInp9vx61KAebML6uc5KuuPuTD0XkjYFuIF3g=;
        b=r07MUDfQWfFmoCoVnZ4I496Lf0OEj58/TpFIi1CSj3YwqHxx3Bt3SuyUGw2muONpMD
         bQb2zWJdJjgMzsc+003qlzft0cCpPlVqRH1NlC/9DjEk8AH69aOLWJO9TtflPAa8/hMP
         dP8jhL7s1xngpNLUDF3XpPG/47IsKnlkYUK/35LXhK2vkP23Kr382TjYCgxZBJbzgCc9
         glGB4Dc3OFzYH2ZLYOebr24dSW/kXbFGVn/k2pRe0eGyh1T7TJn1foNrKTtVrQfhmwQf
         KQsxu8aO9vnxucs+YVuO+bYsOzzzjt7qDVm5qb+uFCBTpfcEXhN9oleuHtMoeg1gAJ4K
         VhdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550861; x=1798155661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Bukt1SInp9vx61KAebML6uc5KuuPuTD0XkjYFuIF3g=;
        b=YAloqdm9mZSAgu8gIG7oVQcnwfEnLOx5haTaaFNFLr/2z53O7sPELaZMRYj9P3SDQr
         eC1/2zU6YW2UGgSzZhh95LI5z3d9hnKy8G7iyF1Xa0oAGraAnYu17T9qKsXDFvntO+n3
         FB5k8nyn/ZgrGg+wmO90e+WXmWoLqzrqShPnrKtf06IGUrL0CsZiwuwnm0rZIMowQMg0
         FpmRoqbbhq9t6UFYy5NLRhy1Q5NdM/sFsJY3rfi6tiEuxnSQhEjB20xJ0QRoUKgTaLXf
         D5FpanL+QyU7Ps6HizFHClj0yjki4uYWHas+gk4pMKMod5AhtuCv2VD18vT3Q9tgdBAE
         WZ0A==
X-Forwarded-Encrypted: i=1; AL+hErHYMC9l3fH1+CR4bKC+4kRULMumTSjuytzU4FRXx3hR/EEOGdR7UStIyVuHsziYxpovkpNjbcSJn0uTBg9X@vger.kernel.org
X-Gm-Message-State: AB4q+uFwcNuIZ/tbhA3145ockvdtkIcq0LabvQAX+P92RyYYj7CzzTgB
	ndZGnxRjtYAb4UvuTnYFtuO7vL+U2QhIL8EqzW9rZSME1IDcgXqS2NywzxLujnSAMh+BjQ==
X-Gm-Gg: AZFdTZec5lK8vyH7lHNcDdjrseTOF2ZMEHeMMc26Ikgb3K2KQIg3HrkVLZHR3Negrd8
	ukiW8kKe0flK67+Pj6h21OUWgi67pL6S3XVJmOkcOhhJiqmsfXw5c3X/jsC9FDGArw+gYZ5RKTK
	UxvrfaQP0kqo26NAxfpjPlDy3XC8zn7Or7TTDJIFqYeunfytgNxAXApjjHGwr+95BHT2O11KqQD
	ZYKgGsgRmwya8GMYvE95PevE7pFtpcXViGICBMIVGk7cUWhJpTmqyaKgeL1DXw0AzFHXxyc1Gvl
	yNWsiJQqr4QTPrbCv/R5l63sv5sTbow21AtBj+ZqEfNAdxzle5PenFMe2eLOonHtZsYtp8UguUD
	bLLD/80P0QlBBncFTtHpQSM3NMsBtcblwLjyF6S1mjnivmD45Stwm3jZQ/YU3yOPFTPumBkYcMn
	5juohOX5HxyLlYbfofMAfWmsFZ2Xj98LxBBgMknIjTOu/q5vNhe61DNfy7kL8coqUoLsR4G7iJ8
	xz7fjG7l2Gdl1zilSu52slrSS5RTfPpmdbCTf6cQ4nd0htKxj5P9Ypm/0+lEgmQIen3ER9jqAAl
	uT0O7mDu6m3jMh3ISFrpC5pgBbvKH73SeQ9TKYBzclwQUwWNEgHKOYUIPcqdnyUVer5d7fYjDQr
	JwahNlvYvBtZs9uNSaIOmQ816zLI=
X-Received: by 2002:a05:7300:7309:b0:386:c666:ec45 with SMTP id 5a478bee46e88-38a72629f15mr3685797eec.12.1797550860567;
        Thu, 17 Dec 2026 15:41:00 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm5002586eec.29.2026.12.17.15.40.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:40:59 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Bernd Schubert <bernd@bsbernd.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Henriques <luis@igalia.com>,
	Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 0/2] fuse-uring: fix reply validation and REGISTER error handling
Date: Fri, 18 Dec 2026 07:40:47 +0800
Message-Id: <20261217234049.29580-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

This 2-patch series fixes two independent bugs in FUSE-over-io-uring
(fs/fuse/dev_uring.c):

1. fuse_uring_commit_fetch() looks up the request by commit_id before
   fuse_uring_out_header_has_err() validates the userspace-supplied
   reply header. For a reply with oh->error == 0, masking
   FUSE_INT_REQ_BIT out of oh->unique lets an otherwise matching ID
   with bit 0 set reach WARN_ON_ONCE() and pass validation. For a
   nonzero reply ID, a valid negative oh->error bypasses the ID
   comparison and completes the request with oh->error. Reject
   FUSE_INT_REQ_BIT explicitly before checking oh->error, log once with
   pr_warn_once(), and complete the selected FUSE request with -EINVAL
   while COMMIT_AND_FETCH continues fetching the next request as usual.

2. On an error returned by fuse_uring_register(), fuse_uring_cmd()
   unconditionally clears fch->io_uring without locking or checking
   ring->ready. Once the ring is active, subsequent COMMIT_AND_FETCH
   commands fail with -EOPNOTSUPP (since commit 1f59015e9581 in v7.3)
   and VFS requests can stall until abort. Checking ring->ready without
   synchronization also races with a concurrent fuse_uring_do_register()
   activating the ring. Serialize startup fallback and ring activation
   under fch->lock so whichever transition wins prevents the other,
   preserving /dev/fuse fallback on pre-ready REGISTER failures.
   Accepted registrations remain cancelable and are drained on channel
   abort.

Tested on public mainline commit db76e4b3b62c (v7.4-rc7+) with
CONFIG_FUSE_IO_URING=y, CONFIG_KASAN=y, and CONFIG_UBSAN=y in 2-vCPU
QEMU/KVM (fuse.enable_uring=1, panic_on_warn=1 on the patched kernel):
- Patch 1: both malformed interrupt-bit replies (error=0 and
  error=-EAGAIN) completed the FUSE request with -EINVAL without a
  kernel WARN. A subsequent lookup on qid=0 completed normally.
- Patch 2 (live ring): a failed REGISTER on an active ring no longer
  prevented subsequent COMMIT_AND_FETCH commands and lookups from
  completing.
- Patch 2 (pre-ready fallback & teardown): in a fallback test closing
  the io_uring fd before classic /dev/fuse lookup, the lookup and clean
  unmount succeeded. In a separate partial-registration teardown test
  where an ordinary lookup remained outstanding before fallback and the
  daemon kept its io_uring fd open through clean unmount, classic
  /dev/fuse served the lookup, unmount completed without stalling, and
  the open io_uring fd drained one -ENOTCONN CQE for the idle qid=0
  registration.
- Patch 2 (concurrent startup): across 12 concurrent startup trials
  after the changes, 5 used io_uring and 7 fell back to /dev/fuse with
  0 stalls or inconsistent outcomes (compared with 8 failures before).
- Control: a normal lookup/open/read/release file I/O workload and
  clean unmount passed with no KASAN, UBSAN, or kernel warnings.

The patches and tests were drafted with LLM assistance; I reviewed and
verified all changes.

Jingbo Fan (2):
  fuse-uring: reject interrupt-bit replies to COMMIT_AND_FETCH
  fuse-uring: keep active rings enabled after REGISTER errors

 fs/fuse/dev.c        |  3 +-
 fs/fuse/dev_uring.c  | 73 +++++++++++++++++++++++++++-----------------
 fs/fuse/fuse_dev_i.h |  2 ++
 3 files changed, 46 insertions(+), 32 deletions(-)

-- 
2.53.0
