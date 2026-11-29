Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987661;
	b=jhvRxl/MFWP8l/PT52icjCDr6myY/8cyPt0CF8sgsVoZyJIy/XXsVA6TB4tX5rCvo4ob
	 D3nSqAhBM3WSW7bdBSc4pSJTlInU9ZeHv9gngtMIlfs2DudQURtoq8Ik9i5nbor1Y5HFQ
	 znfQws1k4F549x0aduTeF4Q4m5LD3DY3GaLbg5zaUZVJqpyyY035qSw3B3eCfm4o3d5eE
	 z9Q/zSzIbYULyKOFtXKdtKfJMihZFEc+oINI7YZY9I5vv+X6XceVniCVPCOgKqowIo/50
	 moMF7RLQWcld6BBlgE8J0rVLPFNLKWsy0gfAAVrzK8jPuoyUiftj4aLM5qPl7p0KIGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nthtQj3o/Qs07frerH95DKkqj82xjpLwKNu8DoPW3ZM=;
	b=y0RLhxtzAze/f7XgTFPq2NXES6cMsojnyBgZelkurGpc4G+eNaDKzelkoulvUPbEtiZ4
	 EK10aOxlcGTAvCpYX/qqFHCD2aS126emC5Kls/d+c5oCoCdHN9Uha9oUcBMr2nIIN0JJo
	 j91nJY0WZtCKhYvUC4CqVP9s2tS34AxuyjqMzJk53sazr9g5If2BRIsj9lBl06bKWDmAq
	 q29E8VcG5lJ+DqffKP91Ho6NM6cQAP6DX69AIR+FdKNNN7idttsCi6fYKDxmvndoDNH0L
	 7Ge2zagGhzCyWXDZuq4meTzy136Bnh85/j/pOl+thraEbYUN/SCKRz6IPfldmdmvLXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9tthYEZ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526A3606A31C
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 21:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526A3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9tthYEZ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so6878408f8f.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 13:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987659; x=1796592459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nthtQj3o/Qs07frerH95DKkqj82xjpLwKNu8DoPW3ZM=;
        b=M9tthYEZOMKpX15KadTAvIKD7mjn2vBUcNlgYbC3jaL6z8U8n8Boh+iP6O3vpCot2l
         TUAku5e9iSaYCkVS95uhSTf28/dn2FsYrodj+ih9lzAtStEFwrdmEIF13oXpfA8u43wJ
         K2BewyME6HvcP1BOzJwfUUwiuB74xoh/rgHqmKnwdgDbZwjQQppGmHjzxUzfxlwzX97W
         5qAG8qvlk/OQ3w4RVp6QlIVgcOM1Ky65bw22pozw4Ye92HIhS8z6jrkmhJh3Zi7N86Hy
         K3y2k2GynjJVQYY89Y/N7vtw1boqDkMeBSi32EMX+PDIYHbhAD5rb5hJE9pHy2YoPcPy
         FdBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987659; x=1796592459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nthtQj3o/Qs07frerH95DKkqj82xjpLwKNu8DoPW3ZM=;
        b=Y3rYwXN4LYW7bGO7aKkPoAv8PvhbpQoFaY6HMoBEgNL4NWjgL83QeSjstgNnb5eUex
         dzdognE7sETi13jnfCDCDPo7431lFFjjoGk//tTfYrjFoL3n7xHIofFJ089BM7r/9BSn
         oDsj82cKnO32B7A+le0tsBHvUn0tyNku1e88c7Wd1iNfdJyYNdTpyi1Kwe6uvyylLLTt
         KjrEE3qOKzZEWXS9dcMgPsCxfCAX5YYJr6ZGvPjbXuJmJq9+A98rgksIBETNHGrEF4t1
         Z5+nQMl923GndQd1yNqpy4z3FP4fMM4uB8jT4PoVTz/tTuIHf9o8ZCC5OlVW/wpTo44w
         1kxg==
X-Forwarded-Encrypted: i=1; AL+hErE3RmGMD7/SJpKSz37uCWnEK9V5Eu89+7g+g6hJ4WBj9jgyR82xWZRhUoYd0hn9ubaMHgW0LKYSG6ciWof/@vger.kernel.org
X-Gm-Message-State: APuU4Z9vHlp2P2wZR0qfBMtbiyAfSqHIvo9ITkPFji7GslY7rovWhWM2
	q2QojhTMVgMBgHaaXx6hH0v+bEZsFkV1jprOmornDA9m02oWUWzu+WDA
X-Gm-Gg: AZFdTZdcxzRRMwAvfcMq822S33oPAmYD/OHV1recDQvB8DiUY4by7JgNaPZwtMn7RQo
	kokMS8HeFYK9nZ/w52hmIQzUBkPOlFzYUFAPPKdfsVBAlJTZ+obGfwatgx8NI25UZsd90l1HJ/2
	f+gT6JFkVfs8UqF5LUGa1+diq2wIGyEcChFmpyKFVnIbBG77JR5uOgoF9SJB+jXGYy8kbppsqGe
	S7kExQEbBYZhoReE0ijIrCHCAUbl9SpeBH6ci37NJ9yXaFaUAmTuj4IPdJvxC0zPXTHUsoVuEPy
	7mAhKeewHXjtmEGl8RrHYIdolD+AKWdNzjZZghaWkch+lWkZ/z4nW8XvEoGh+EWcmuTtlZy8d03
	GTw7PjVIwGB1ByMxm7HyeQPtfZu37my50/fmQgVjKwxTgP02IzQJiDscRHGfITGtNxX6ocCSA/9
	td51emm1HZK7rB+E7nxdjdM4HhWpmYzMbpZdHFLIbfswORA1oJcNLaLJ47+888OaQAvPpzviiXL
	uZzVwLOdNMfR7K/Ea0fmxELrp3PYYROzPhil4pE4CUKc1dYICNxSxIGewsDhOThN6R7e0IGPgdN
	BiR1ubV15DUOTlC1/QV4VTkYIb+pHKPuiV3tq0CB8YHBEh7XthcQ9UCNh/7IVEiHosXmHllSpfN
	fTVi9QZhUOS0mltJVsZ7C6hBrNNQy9jJI1qY=
X-Received: by 2002:a05:6000:4027:b0:4be:385b:afde with SMTP id ffacd0b85a97d-4be385bb1c7mr20265886f8f.46.1795987658164;
        Sun, 29 Nov 2026 13:27:38 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm61090172f8f.48.2026.11.29.13.27.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:27:36 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>,
	Josh Triplett <josh@joshtriplett.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	David Carlier <devnexen@gmail.com>
Subject: [RFC PATCH 0/2] pidfd: add PIDFD_GETFD_NO_SELF
Date: Sun, 29 Nov 2026 21:27:30 +0000
Message-ID: <20261129212732.805592-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

pidfd_getfd() on a task that shares the caller's fd table duplicates one
of the caller's own descriptors. This is the only case that forces a
pidfd_getfd() wrapper in the Rust standard library to be unsafe [1].

Add PIDFD_GETFD_NO_SELF, which makes pidfd_getfd() fail with ELOOP when
the target shares the caller's fd table: the caller, its threads, or a
CLONE_FILES task that has not unshared. The check is on the fd table
rather than the thread group. A tgid comparison in userspace misses
CLONE_FILES, and kcmp(KCMP_FILES) depends on CONFIG_KCMP.

ELOOP is open to change. It only has to differ from EINVAL so that
userspace can tell an old kernel from a refused target.

Suggested by Josh Triplett. Tested on vfs.all (7.4-rc4) in a VM with
the added selftests. An LLM helped with the analysis and generated the
selftests.

[1] https://github.com/rust-lang/libs-team/issues/939

David Carlier (2):
  pidfd: add PIDFD_GETFD_NO_SELF to pidfd_getfd()
  selftests/pidfd: test PIDFD_GETFD_NO_SELF

 include/uapi/linux/pidfd.h                    |   3 +
 kernel/pid.c                                  |  29 ++-
 tools/testing/selftests/pidfd/pidfd.h         |   4 +
 .../selftests/pidfd/pidfd_getfd_test.c        | 177 +++++++++++++++++-
 4 files changed, 205 insertions(+), 8 deletions(-)


base-commit: 84fb6f8a1ba91eee3ffe6aa519686fce851a0e42
-- 
2.55.0

