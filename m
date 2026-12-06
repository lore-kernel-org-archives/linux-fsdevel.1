Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590608;
	b=eTNOvyeUs7tHIOX8pyHds16QmECSvz22K+/3JfyHjSCwjlHtqFCR4u5vLlJlOnLNkhjq
	 oB7balALMWpNNPLDO5ZMq1OxN+3kf8Zx4zIVZPOclWFhK3O+IEFnKJ3cPiQvNmeXqudwu
	 /rvBqrwvSE6PG/eLUFH54XlT5lR3sPW4IOx6mdZkEX0noKEm0Zd32yyaxuXVNFyKzTFuw
	 Qf042/sNXfNuZRignMC03wOdT0e7427aZr6rEudZthvLF516KC35wm/UQuShRBeuz4+3a
	 zyT46W8egp6Czoihjz/h34AfR7JIIbS+L+mNLoZq7+R8oDXWqVKoF7fnCNbmIhT5c8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AGJlCEVmyB1m+LaoxzmaY2o9FjXJf4KOCIAMwg4UPtY=;
	b=DqdDmyBqgyU4eP7Fc/c84rI22Jbn5Nmsg2//ZJ3jXAPO0wb9rZZf6AQqLr4tBtVEHABz
	 9YRHJZSGLkbCE8XRNfSfF0Peu1+MMQcci94qLKtW2cUXWLOGK2u6mmH1jUbvIA6T4WWWV
	 tt6znUDC47PSCDxW6uw78E4+AWRlZo7XNZSC/O1AykYFn7XmxE7P0Ta0/AtqTOQJTsNMF
	 oe3CHBkDEborcz8+RPR6iT4ETockuAuulm+JqShmOBCXmEfhDLTsLrtg8Kd/EhhZJ0Jo+
	 TPJhZaPtsW2KX0pm3EyX8vCM2cZTW6SJf1wtflZ4rr5XCBZljYFJhLRS/X2vQyGiHbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2vzdaLW;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05405606A31F
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05405606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2vzdaLW
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b59dfe466bso3348867c88.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590607; x=1797195407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AGJlCEVmyB1m+LaoxzmaY2o9FjXJf4KOCIAMwg4UPtY=;
        b=i2vzdaLW03+8l2taj6QvvleVa1B+hoLDqnBc5KBRFNEiX3KIUvlntsBQ5Fl31k57ay
         50MDq9p6uQ5IQXxB/tzxWLlCaHm+w/yZY16G/xFPshRIVix1aPZ9Ckmp5uKnHLcnsPvQ
         35EQxWkcMp1pUWl3UdS8IJmKUhZDj6c1M8dYZhSFeXve3Kcp8/fTOmDa2gUoDK2ts2YT
         6i+mO6RyJOHX6xuCWN5Ste9pS0bFhNyW7K/kE1w/MzyBtjEy1y5VjxrC0DNXWLn7gE4F
         eMMwXctC+pdV7nCDzzTPKgurzRuwenNAWhLtO2gv9e5rGh4LahjzKY1SMxw4vbcqSa4J
         VnLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590607; x=1797195407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGJlCEVmyB1m+LaoxzmaY2o9FjXJf4KOCIAMwg4UPtY=;
        b=a85OXFeg5PP8RrZW74zCa88Hww264Fe09pqdYgO1R/FV88+BkELpAjxhpFO4nTEYlx
         uxb9w3EJFAAri0tn80WzjBvZwFd7QY3fmTMXFoTqlgC0QWe/QMI5tNb6EWaYqKydvxup
         u1H8XIYjkwYLU28RuX2L36JSmHcKczSkeAXdldXDu9OBTG654nedmhV1erpHxJHW9CXq
         JFPSqSo1L7sDChT5eSmyDRYED5t+KeAZfDUN9QrvQomyBRsnD5W+X3rUdY6GQd0+4hjR
         HYXdmR5WSbJyAOGvJJAmWLZ+lMD7iVqDM6IClHD2XBE0w0vQf7v4RYBC4TRigFp515ZM
         jXxQ==
X-Forwarded-Encrypted: i=1; AL+hErECh38HKYiLpmC2zwg8C0s59vD0QHvlu1npp1098ty6NRvK8lh/ixUujUnrGzTmqr3WOVCRzU3+siirdzoX@vger.kernel.org
X-Gm-Message-State: APuU4Z+b3IvcPKXtbKTrSdeCytqGNxnlC38Zl78Uu2/lta/oBnems8Mo
	t898hBELAbzsjAr9yA2ESRH7UDu5JvMOptISyFD7/inORr4I/vu4A1zn
X-Gm-Gg: AZFdTZc2W0T+SjZes8C4RH5Os1Xk+rE0Hw1O38Ijg0EbVD7/J5YOeketdmw0Q3Y4GPn
	Q7/BWahmXGNsBuLDX5PXDHoxfq8F0tVInbwxo31Nxh3iLsu31kxF/w0Hh4PwTqpjFEdeBrKztnG
	lceY1CqluVQbc+QuHUj7sBTLQoHQVmOCcPV3cwq5bM5SvpmzHxb25GyTmNAVLPGRIHItZvvN7+o
	DbNlXDZ9GWHkBH7Vqm6rmE7EG8Mcr2yojsEh/6ZxNW6MltNUjA5ZOF2eYE9dqyaAI+mbcXNyrTc
	9aLVzSv6igFI9jYyZLjSnlRyx78i2+FD1a/IKf58pIJ+2wmZSWLTrRgfut4EcVUlL1zXBUbQhNj
	zi2HDgNyMdO+lRxGMjy2PQ6J4g6kVegOc6nuLgnHw87UFKCuWJ/8GuzWjfJrE0ikZGxKNeAXphX
	hbVCEcHtN1+HjKOOSxoECWyxiCoaE/aKGmagJi7spuZxRHbhszfBRktBKbSZxkNvtK02agE0HVz
	wum7A0kdVw3Ryk4t6CSrtoYMFtAYH48+vCO+l02dXBkcrlTuKMbtqNaAA3K/KbzMXFizkblKCci
	pNaUbtSiDI5L8x3VAwdz3PyPnMqn+mIVkNq2IM24IcYzdLQUAtSo9I8=
X-Received: by 2002:a05:701a:c9d0:10b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b5d7114b22mr7697852c88.36.1796590606890;
        Sun, 06 Dec 2026 12:56:46 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm27368509c88.15.2026.12.06.12.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:46 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/5] orangefs: harden /dev/pvfs2-req downcall and ioctl validation
Date: Mon,  7 Dec 2026 04:56:37 +0800
Message-ID: <20261206205642.1575700-1-zong.carry@gmail.com>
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

This series hardens the OrangeFS kernel client against malformed or
inconsistent downcalls from userspace pvfs2-client-core over
/dev/pvfs2-req.

Threat model note: /dev/pvfs2-req is created root-owned with mode 0600,
so malformed downcalls require root / CAP_SYS_ADMIN.  These patches are
submitted as defense-in-depth hardening rather than privilege-boundary
fixes (hence no Cc: stable).

  1. Zero op->downcall.trailer_buf immediately upon copying a downcall
     from userspace (including on partial-copy failure) so error paths
     in do_readdir() cannot pass a raw userspace pointer to vfree().
  2. Verify downcall.type == upcall.type on status == 0 replies in
     orangefs_devreq_write_iter() (preserving synchronous pvfs2-client-core
     error replies), and harden orangefs_normalize_to_errno() against
     -INT_MIN UB and signed truncation returning 0 on non-zero errors.
  3. Reject READDIR downcalls with a NULL trailer_buf or a trailer_size
     smaller than sizeof(struct orangefs_readdir_response_s) before
     parse_readdir() subtracts the header size.
  4. Require strictly positive total_size, size, and count and check
     size * count overflow in orangefs_bufmap_initialize() to avoid
     ZERO_SIZE_PTR page_array allocations.
  5. Validate returned_count >= 0 and check multiplication overflow
     inside the size == 0 probe in orangefs_listxattr() while preserving
     legitimate probes for > 16 attributes.

Each patch was assisted by an AI coding assistant in root-cause
analysis and patch drafting, and has been reviewed and verified by the
submitter. Compile-tested against v7.4-rc5-gd14d00a5fea1.

Zong Cao (5):
  orangefs: clear downcall trailer_buf on copy-in
  orangefs: reject downcalls whose type does not match the upcall
  orangefs: reject undersized readdir downcall trailers
  orangefs: prevent zero or overflowing sizes in
    orangefs_bufmap_initialize()
  orangefs: validate returned_count before size == 0 probe in
    orangefs_listxattr()

 fs/orangefs/devorangefs-req.c |  9 +++++++++
 fs/orangefs/dir.c             |  5 ++++-
 fs/orangefs/orangefs-bufmap.c | 12 ++++++++----
 fs/orangefs/orangefs-utils.c  | 16 +++++++++-------
 fs/orangefs/xattr.c           | 17 ++++++++++++++---
 5 files changed, 44 insertions(+), 15 deletions(-)


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.49.0

