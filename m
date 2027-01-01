Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788214;
	b=lUZ94OHNatx2I8gNSyVsGCXMEs5OzfE7FBiIPpv+41ibNk+s0MsV0LRkBIgCapva+dy9
	 OjukMrcx5bzlva8A5HuqgWpzGs3sHQRFWiFWEmVczjdHCoA4lvE+uRUY/IiSJRYCZcYxH
	 dlsSrxkaTycaA2KjBtvjY0TS0k0VUfntCNDwvAzftnDJoKjjnv56+1Yjsb3uAkARy8F1A
	 kJl8E3mx6q4omKQ2ZStsMXWbf4/QefOF9e/gnZ4rFI6V990IMbkEdJw+LbQ64bnx4NUH1
	 4Tytt1JeTTKvvH6UgnrClQhtQiyW+fvcYMccOBIQuOz489okYir7vccz/WMnIJ8Retg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vdaAkoYqMha5bPCqNpBAq56cge7QAnplSLHL70/20ak=;
	b=0A2qmM+x69KMm2DJMcDeJANfgSRymNz6gFC0reNR5C9UPpbjfbvJfmtmhiBBulNc5CxB
	 4o1fylPT5Sr5E4zPaXOL96/ySWIamQ0lTadUBKRbOHLasa1o9AMmFiFE/8byQccpa0M3h
	 ELuPafYYNiA8GtcqI+02UpHWMq81/R+AQEKqWxvHHIfInXYStAZ8ZknLUiZ+T6gvOWEcb
	 Pjd0NiadGLA+GfkxcpPRTyDBuQzd5tn1Y94dzeenZtwsBgk7SoDSJa8sGNIpunHYvmtYy
	 lGyeFkiWzmI780zwPLsgfdztRqNqLnLB3o733xUCnYzA8KckCo8fn/Idro9XlH1O98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds2yQAXI;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DF0606A683
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 07:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DF0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds2yQAXI
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso1630576a91.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 23:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788214; x=1799393014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdaAkoYqMha5bPCqNpBAq56cge7QAnplSLHL70/20ak=;
        b=ds2yQAXIXksSAjd633rB8+AjBqSZZKzIkQLw3Eh+Kge2ldxUY/JWzwhx9TVb23gS+2
         l+zJ3FOr6BAAfgkeSp+MxwrGPjCZm8JH3zmh/VUHu5CwRDv5C4Qbk5HXllugeezf6i8q
         Pqg84rRnefAXSTY+f4SZL5PQzQXHk2aA0tdTk2FeOhNHkpBy7g3yCtP+kHjIDWp4XXEy
         FuhpIj/8D9WpYYKdpB66TVq7nHX1z03G2e/mdJt6B3c0XMZvM7c+GKMvJsAJykLl0zAM
         i1ESGjNzCBqx2DdUgPRKvaI9ua0Drqg/RE3deLB82WM60zQ1RQGwFwaBdX5/lpYf+5+G
         N+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788214; x=1799393014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdaAkoYqMha5bPCqNpBAq56cge7QAnplSLHL70/20ak=;
        b=hXyco4QdK7YZrLb7DCXcZXW71yFqS0F/EkxmFlC6QhcOI4qI5+5P5Q8p2ZD5O+Vi/Z
         TpH/lGnYiliA6LlPbzE4QhTmM2cpUam6e2axK+avGzxNzJknk+Xa/D0Ov9O3RtKgC7Dp
         l/kZxLOmQo+wwFLF4adn0bosYCn9RJdsPrmBRbF3PYx0nI3n5eTSYINYzHqbYvqQRdIr
         Wiw1STOhq3C/2sE7+HSsG29pw150p8/7jjcP0tDCs18RVEnUU/ofWK/waVpwRBbmc7ud
         zma57UHi41+rqs64vf7478ks3yUAvXyWhh/5OsQX499hDbiQ7YQspM2L55fOY8uXF3XH
         aubw==
X-Forwarded-Encrypted: i=1; AL+hErFiY1B/9p2yI0GNj+K6YYUCrlrW+0dxXqtTc3Stw7UmJ+x4wq7m/cQo6A6e7drlCLvo6BUVwqxzGtcYfrYa@vger.kernel.org
X-Gm-Message-State: AB4q+uGmsR02Ea4/B4YGy70DH168fFePkH6KN2B2AbhJdQ5b0Ka5OBwN
	CFG8J8QPQXAm/4PY9VLqJWtM1c/2IcC7O1McFFq+7nkeCSMQ/hxOCwQ7
X-Gm-Gg: AZFdTZf2V1D+KpqNAwHMiRbzazaAoLTC5cGpSn14jG/yLuWZBPVyFG5sSmOWmelsJ+m
	ZyGb7NjFYorhPHPzq+yG9EYoeUkibvwbPvfWDXSMCZWNo2fT4JBrUgdSHiTGp0h247Kr/4NtSln
	RM1MFyXKXZyGPyQLpJCM95FlCIwfwgGPNWqN2H/ucuJRZYuNbsA74/+4xuMeynuJ/I1JvPybo2d
	L2yRQb/loZOTm869Am0aAYrMzFR9l8t6NWsnKqXgiQ7waFxUy7xCLqgY+MMvKnTFHWO0dxPdkpT
	LvZJBYvC6t55WphW5Ni4IQDBvLLyzGEWGMkfoeHdM/VcUYb2oFYRliZO37GuFAkRR8wHZmujCCx
	8/iyrWpZOkzwgqG9+vLRKSFCV2Q9pqmrOQrbV3kvyclsbA4Edg9d1rTb/nP8ql0uRhwZ29SezAQ
	uGZW1Aaz2ROT0/+74cWdi5RV3faYY/gR+nAQuumhTxCfyeOcZobxWb7CtyCLHyF3ls2tniq/Rpg
	tg3eV2/XLzB6EESpgRLYjPoswuog5136CM5ipiWdxxC9YuJEHAlfBbT7Xz4EREDA00XOgT39gPL
	kuOaI4JuOYQsSgsENFRAJR72UEjChoqo+GZ3aTrO2PB+ddAFCZy4xzsi/Qod4w==
X-Received: by 2002:a17:90b:2645:b0:3bb:9fc6:2ea with SMTP id 98e67ed59e1d1-3bbbb49a685mr22788525a91.46.1798788213670;
        Thu, 31 Dec 2026 23:23:33 -0800 (PST)
Received: from ntust.ntust.edu.tw ([150.107.57.68])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm52187373a91.13.2026.12.31.23.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:23:33 -0800 (PST)
From: Kun-Yao Lin <alan.lin8901@gmail.com>
To: brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	shuah@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: jack@suse.cz,
	leitao@debian.org,
	Kun-Yao Lin <alan.lin8901@gmail.com>
Subject: [PATCH 0/2] selftests/pipe: test anonymous pipe semantics and packet delivery
Date: Fri,  1 Jan 2027 15:23:26 +0800
Message-ID: <20270101072328.1230348-1-alan.lin8901@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Add 14 tests for anonymous pipes alongside pipe_bench and the watch
queue tests. The series is based on vfs.all at 66b5b31c09ea. It leaves
concurrent byte-stream integrity testing to pipe_integrity.c in
Christian Brauner's pipe locking RFC.

Patch 1 covers endpoint flags, EOF and EPIPE wakeups, RWF_NOWAIT,
ring resizing and packet boundaries. Unlike epoll66, the EPOLLET test
puts a thread to sleep in epoll_wait() before the second write to a
pipe that still has unread data.

Patch 2 checks that four concurrent readers receive each O_DIRECT
packet intact and exactly once. Each reader asks for one byte more
than a page so that a read crossing a packet boundary is detectable.

All 14 pipe_test cases passed as root and uid 65534 on UML and
four-vCPU x86-64 QEMU. The same binary also passed on UML running
the RFC kernel at 1bda3c86d0. On the host, GCC and Clang builds each
passed 50 runs plus 10 pinned to one CPU. QEMU fault injection caught
missed wakeups, incorrect buffer offsets and lost packet boundaries.

An AI coding assistant helped draft and review these tests; all cases
were reviewed and verified by me.

Kun-Yao Lin (2):
  selftests/pipe: add anonymous pipe correctness tests
  selftests/pipe: test concurrent multi-page O_DIRECT packet delivery

 tools/testing/selftests/pipe/.gitignore  |    1 +
 tools/testing/selftests/pipe/Makefile    |    2 +-
 tools/testing/selftests/pipe/config      |    3 +
 tools/testing/selftests/pipe/pipe_test.c | 1081 ++++++++++++++++++++++
 4 files changed, 1086 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/pipe/pipe_test.c


base-commit: 66b5b31c09ea1810da2b587e542bbc679879d03b
-- 
2.43.0

