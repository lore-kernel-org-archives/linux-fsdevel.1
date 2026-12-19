Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698418;
	b=i7ywbu7EQEjCvNtHf8WQeysZRd5iN/bQZ6+i3liYs/l8b87HEaduG6/w0BmN5lfci4fJ
	 KENCxX9FEYTv8z1aYi2vsAwexlKlPP7RKpTYd6iMlcRehnLf75RAyFK9gK50qe2VBJDpi
	 z4cluTkaCbxflltCaV4tdj8yvkSNLEdtTzcjHpreOKMN/hk4gtOYnbrj1yu98ztUpUVKX
	 2sklgfrbQ/VGSXLE2F03JGlvi7bZPGEMhEu16YdZB4nPuQDy/ZamkDX9+zLW2RzqLabQi
	 03jCE7nkYxEW+s++0xvZbc1jm2CsVU1ireTYKuRxIasL8F6MWeUTHD3hEtgzMKx0QdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yx+bzNqru5FcsjCup60mTT/hIMJ37AJzF9kHDqiqegw=;
	b=wyfzZPSqWEonlBMgmNmRpliuR0PWohoiY00nnuywbNcSXsOylkXx7PPtd9taDHum1nk2
	 vrLQLWQfA/KdYTQQwZDULaLwI6JGUFkRFK8Hhnt2LsUKkL+9psZrsAlP0o6sMNYoq11d4
	 88vdsmTfkhmcoKlxkDDxuVtp0IKE2U+IOYveNG97mPH22/SUyYzYhMgB+0NV+J4+Wn7GU
	 YNwLjvIMIc90Si//Z0LAn8Zd+eEaiUcGUVOB2mefc7uLRWWw0Eiz628XhwAQHq11uncrp
	 MzRJwQdIUkHeRhtp076100xBZbrx2dwKHer4OnqQVdtp6pK4BNtlt0S4c3LuPpwSO8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z11yvTdZ;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5816E606A332
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 16:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5816E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z11yvTdZ
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2194429b3a.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 08:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698418; x=1798303218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yx+bzNqru5FcsjCup60mTT/hIMJ37AJzF9kHDqiqegw=;
        b=Z11yvTdZWSZH7y/ZeW8ZFyXrybSeVwcaYatfJ2WwA2AwKTlnbZaJSBdMRjRK7ZF6Xi
         pPQXLHKNL2owNuE/E7HohsYsLCOfxyFnn2c/dlqq8Ms9ePatK4gjs0dGuaN136u38LQe
         /GVEDHL756QUpEP6qvtdDwOoznS2Hj5wqdut0BfO+8WOVJHT8fvKp/+Rko47yz+XVblz
         el9fQh4NQfk2zwGeQ9IhwlIpX5HU0/j73DEZUifuZP9xRiS7gULvzn9Xqmk2rMIaOeu+
         gs3XX0EHZdFk8RP0HNoPZ8x6/4fPjIMEtCUzCwJswO0NonAFVc6W9wOu7z7kiu44FggY
         qymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698418; x=1798303218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yx+bzNqru5FcsjCup60mTT/hIMJ37AJzF9kHDqiqegw=;
        b=LRzG8L3OYSXCeEsrHh1gpPm9MNA1R/5C3sX8YiRUC4hNQg1a1pwLQYlQ9Db4mrZTsS
         8QEL5gJ8SJee4jMiZoTMOfa8AtxI3A+EmnUEUm19B+rTsrEUmeNRX5Ysrpa8pExUvaS1
         kAsnp4zTcynA9OdV1C+wfk6nEe4cnC4NylILyOYObHnbl7vpVF5GiqxQtv5bcLD2dJGC
         Ny7uhkXPDvpLqGpksewxAKbi0UFvKC7PbVsoESS/YIdBBO33vnBB7ulM1dovU4gvQRUB
         rCIDSHks447Phjsq6M/qbj83i3zBpVTH9jmSwL5adEe/nA1cRC+hrr9RLvmx3eff5NOq
         jynA==
X-Forwarded-Encrypted: i=1; AL+hErFTxvY5AMjLA6lcXwSQlLALP692xG2rMjz6AtVuVePar0C8SGHhgToLWM9fcK9RBVwr3xRBrZsL29IOnY8Z@vger.kernel.org
X-Gm-Message-State: AB4q+uFpFLd1589S3cwA3oM1KfAoOZu5HoImqlCs4wz2B7LsMnhMTDJO
	gXxJeiehpFbfmVubRDZVSvo9y8WZfbGLRVTX2PHfIn2ovkAb6rUHuC1K
X-Gm-Gg: AZFdTZdISeRdv+IUXTKd3Xb2xzMISbbkooB9oqChw4kUcZRAUmwNRb8vgg/P5bCnfGt
	jxdtbjHjRXZ0pci2yV7JGD/ySbMCI/nN4QL7ar36wvohp7SjoFQ2PpMBVt9iQEXJqSIzoPy6qsc
	RiGlyohxXgE8LXIGAbjIQid9QhFw9/xRHxY40ctQ6ml/7mfYw2UwRVVFZgZQV3oxNOeG9VA5qmN
	37ulGxBkBfH+/IHYwJjCql+La1iwrsoz55+rg89gnJs8X08Ts8rbhLOif2KSlYGEo7g/NIXqwAN
	L5FfkXcv3GWsbf4+1M1IqeBYyYvgbPtbHwldW/7VeCDmdx+hf7xUUzm9sk5GOWrH7y216U9qkJ6
	rOsdfyUfv+R9rDIpBbQRwBewlUxT8W3O2wtzUo+D/LRitwDU+9Q4xy0zsTLOiJ4se8Y8jKDJMTs
	j2TDQPniMnCXEwPpouTqUqE9nGze9u+caFUtogkxgTV89/ArFtz+CkStA0IxjLUC/i59Jv755rU
	FW7oH+mxd4I5PeQ1ij9R6KcSt3Ft8CvNqgbkqG9+sxKhnI23Nj3bvlHYiE7cxvGP998WfQ9X2Rz
	UiJQ/ZwB0qSP2TpVupfrVVrWy5TgjVakF4JPCulDWdWRq48yu6xKCDKYTAJu1ga8h0WMifvM6Iw
	=
X-Received: by 2002:a17:90b:55cf:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b9b4247180mr1655473a91.40.1797698417642;
        Sat, 19 Dec 2026 08:40:17 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm1918204a12.0.2026.12.19.08.40.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:17 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-afs@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/2] afs: fix rotation counter wrap and unchecked retry sleep
Date: Sun, 20 Dec 2026 00:40:10 +0800
Message-ID: <cover.1797697006.git.zong.carry@gmail.com>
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

This series fixes two bugs in fs/afs/rotate.c, based on afs-fixes
(d748d741920f):

  1. Avoid a 16-bit wrap of op->nr_iterations back to 0 after 65,536
     retries (which skips restart_from_beginning: and hits BUG() at
     start:) by testing !op->server_list for the initial call and
     widening nr_iterations to unsigned int.
  2. Check the return value of afs_sleep_and_retry() at the two
     remaining call sites in afs_select_fileserver() so an interrupted
     retry sleep exits via failed: instead of starting another
     iteration.

Both issues were reproduced on v7.4-rc5+ (d14d00a5fea1, with
CONFIG_AF_RXRPC_IPV6=y); patch 2 was runtime-tested against the
reproducer and both patches were compile-tested on afs-fixes
(d748d741920f) with KASAN and -Werror.

Zong Cao (2):
  afs: avoid 16-bit wrap of op->nr_iterations in afs_select_fileserver()
  afs: check afs_sleep_and_retry() return value in
    afs_select_fileserver()

 fs/afs/internal.h          | 2 +-
 fs/afs/rotate.c            | 8 +++++---
 include/trace/events/afs.h | 2 +-
 3 files changed, 7 insertions(+), 5 deletions(-)


base-commit: d748d741920fe3c6946aab70277cdab78736cf70
-- 
2.49.0

