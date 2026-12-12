Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066039;
	b=eQI0s9KqH80z3y8GrsdhQRkgA3SmDxavZng0Tvj/Dg5prUpCm6LEM+QsJ7FgfJ07SF5k
	 9LashMvR9cEYElKt6zdfm4p0XcdhWcp0Oua23gVbOXxnepSs7ZyRz4gHPAQ4xrwHfZX3n
	 tDwObBETbKbX476UhSmc1LN/a2xvj2AuIVssaWR+Ebhb7W59fSTXEkaaIICLTgScPE4gn
	 uXKovR7ZYLRUA+VKKVl6dN2mG/41b3fxSN1f1eGAwZ7UHvXZ4zQ9WgZqKY881nV4+Fy2E
	 IK1XfqGQRZxb0alZ1moO11q74TaRxmva632fdFNSmc7jsq80g7+UcRdyNxfo9TP5cCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
	b=bMejPUnQytPFRB7mSyrF3jfLqx6XxxshLzKONSDBiMWVD6GgLQvOkBFxH9XyrCsNOug0
	 hI1Gn0GOT9LqAXZsj6rx31Ec1t0p2X8gKgn33yPe4Ri+d8E6u9O5jPMOtMf2iVtOm6m4Q
	 pt3HGhCUksx5VkaOJaXA1re5jLJAf0yHm+BrpuOhm/68Ve1jmJMOpwr4vVUJAmyaIfa2G
	 8LpBaPlJNi6N0XtKPQxJoZ3Z+1bn80ILGrpLD3PYBpzWzhf6SQpjDOtFa0QLPqUAiHjDi
	 BYrDbUR/E9IsolcRT2H9rpYF/TowkP3lNF2zHlLGG0yaTT3kT1GRmadZ+7S9mChcQnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX0SQAVR;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09660606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 09:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09660606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX0SQAVR
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1161794b3a.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 01:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066038; x=1797670838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=JX0SQAVRecVGrGAu1E9TqxH2X6cKLaZ3ZRuuPxA6pj25tw5IYGaGRWx4RK6d/+TAxr
         BsW92cCIMxlbg+LJlJvVWu1/6ORPNLmLuzMk+jEf11U9rj0NFKUibnGRWl1vYO1a6RaN
         7C6ejyyRp03wd3bUdsUiY2aacHcVgTNjXqWSRz1jCnC/RgiSySf6XFq4FHHxOFZBSBPg
         AGRmPAQ+wHRuk2Z+4CN3hqQd0vd29BA/e65kySRwFIJC5TPgmkfP0H9jDpYMTgvygit4
         xGW6D71x73OwY0c2UAS+YV5nMTK2tTPTrDvXyegWbf6l+4zjlE/kzmGOvCSZmMDsJREL
         3kmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066038; x=1797670838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=0c8Uz+xBHLDYhe8iNzKpp8EGzNRgWNRx2xKuaoc1pU6Kfpm063Pbm5IRv9FB8c2LtZ
         RUwr6yNq5WsL0vp3pKBhyLb5yphAXyEv/jvuC6OTYvXjGsi9Os6t8ZHv4e5Jmmbb3qvv
         J8eSUCrRJVfruO+M25I5RM/MN6elIhlAXk+Jaxg3LlhEibFw1o6dUl07NpE/dbdsWwbp
         l4GVJXv7SQwrX7gUKsTe0Qw6K+ML+BdCgS2i2uGJCZzGlo/o5cJ/WIZGRCzW6pHT+Zqv
         yLm8rMBseyOD/RyyMDSChx6MILQy1MqeaB180BHBeBvaqTE3l9zeeh/soNvrX76NmAcl
         QrPQ==
X-Forwarded-Encrypted: i=1; AL+hErFoUfwdeDFVYkLPaPRej0gQ0xOI3/cEKut8BuRgC/Go6HQ9THU6DDJLNBnVpXQAQuDjO+ph24XenVX3ABbh@vger.kernel.org
X-Gm-Message-State: AB4q+uGnLoaezawvfKH5kwOGUYBsZsxbGjR0Uvb4ETDVRPX0lK/Kekrf
	CIxL8cOXYx7b/+oKdidJvHDDXJEGxZVsjzCr4NwFgbXIenQzGB77+ZEf
X-Gm-Gg: AZFdTZcTZ8vDDbp5ftmYDa1wuaCyOJFGT0vySTI4BlKTjla4CY3cz3fQA+QZTvP/KYN
	NQ2bHHh05U6+J8gTAbK4uquBI4mR+/U1yVWiI8JYKBRCpJ67BaXn7jrWbUDIS5DXW+yxZq7csh6
	/CUJiy+XX+7S7httYZTX1cNyVve5PjGKQx4LHbDN+SQpmu6YEpa1GSZfsHh1cOfJIDRUlIQnsJd
	GEULnebn2aKQOKHSaR2X5scMJnxGA/9Sg+WO/z53o1e21urSIHT+yhe+SQadjndYD26OEcxjl7C
	HjzMsi+1zuXVgTOFPwmDewKDdJpgTHXoYcRhlDSHg1/7THX4vc+ur8t1U5cYtrm0RIRGdOczUSP
	UgJgtZrU+3o1Diqz7Y6e2h2rABFw5I/178r47sgFCFwaKb464/J0nxSzPGxFETksw8e0rvZIVNa
	rpy+DKBA3WdVApEMSf+MO/tFzcE/JbJfFgdF3yjnA9B5TdICtxOKmuC7fcLQVQ4pLaJwfTo5LUa
	Q2zh6He/gsVs+q9TrFRPT/XDIApHC0fwpkD2BLybV677wkoE6OYOZ6b0NHBlRSl39p2j9yCQkdD
	lS9rUkzR+WdhAU4KwvvX6+FV4+E5V1ev0KB6NYp02y/S4DAQEGHOOzm52Wq6hk1AvhY=
X-Received: by 2002:a17:90b:5247:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b8ea001e14mr206847a91.24.1797066038335;
        Sat, 12 Dec 2026 01:00:38 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm4495919a91.0.2026.12.12.01.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:00:37 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: tj@kernel.org
Cc: hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	oleg@redhat.com,
	zhanxusheng@xiaomi.com
Subject: Re: [PATCHSET cgroup/for-7.5] cgroup: Give processes their own cgroup membership
Date: Sat, 12 Dec 2026 17:00:33 +0800
Message-ID: <20261212090033.2034608-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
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

Hi Tejun,

I ran my tests from [1] and a few new ones on f7169534fa0c and on its
base 18bafb4ca447, in a 2-CPU guest with KASAN and lockdep.  The
process has an exited leader and two live threads, and one thread ID
is written to dst/cgroup.procs:

                                      base           series
  dst/cgroup.procs                    empty          lists it
  /proc/PID/cgroup                    src            dst
  OOM in dst                          no victim      killed
  OOM in dst, oom.group, another      only the       both
  process in dst                      other killed   killed
  OOM in src                          picks it       leaves it
  test_cgkill_exited_leader_migrated  fails 5/5      passes 5/5

Also with the series:

- When a non-leader thread execs after the move, the process is in
  dst before and after the exec.  Base has it there only after.
- In a threaded subtree, /proc/PID/cgroup shows the thread root and
  /proc/PID/task/TID/cgroup each thread's cgroup, as documented.
- With del/ delegated to uid 1000, uid 1000 can move such a process
  from del/x to del/y.  Base fails with EACCES.

test_core, test_freezer, test_pids and test_memcontrol match base.  A
150 second stress run of migrations, controller toggles, exec from
non-leader threads, cgroup.kill and reads of cgroup.procs and
/proc/*/cgroup gave no reports.

Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

[1] https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/

Thanks,
Zhan Xusheng
