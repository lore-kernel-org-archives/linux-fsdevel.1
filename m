Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972795;
	b=3OUfdBWYatBw6Rg4StlWRIFmGwJJZ6rb1kvlyeDw5WnaRsbJEPhQT2oV+Ys4XCpEl/pZ
	 qlFHJ/+8LBvSV3uMuOancI2GmJnHdTQOdSSwJ2t8OcaFsof+qgS6AT0gLcgO4CXrF5JNQ
	 44p18TTbfQ2A7qb9+1N3bWoLZFpipepnr0gNCHgFBAI0QQF7M5MdGaeZ+xQRg1TGiYPSL
	 3OyWY+1oYIY1ditnPoM8D9ssFLoTJ4+yUuch3pnoHIy3OQIOV4t/kY/E/x8uYclwIe1Y0
	 kMNSYQGDnN/zIf+5ao9NqMWw6L2nurWGWmOp6PBwUpHEa79FNqKl/jlHFFfae/Phblw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6R4v8RkrJRT4GF4UBVCIFJOHbLQ5QeJjyk9WG10bd+c=;
	b=IlXXwfVtM2KDr/2CWoVB+ksEuZN6FgFpIkMGM6/OcCLCWblwZxNOimGqTKbg2CVnDm1S
	 tO4d/JX5wIu2rx1w7SOEyPv7opUmzcROmAJXW1OqFP88z1KooidvGPx3yqo8V+HJV468a
	 C3Vd/VqDCayCnfLXggt/fEPGZKDiS0hH0VxKHKDtdNLWd4duN/Igu8xKa5kinalDZhewu
	 f/rXvLdeAN2XV0OL5rrkEmkXVbsriAaqYK6aCUNwWDQFBmFqxisst8ZHCtmcqq/WuGKv8
	 RzsfolXXH3E/Ov/rqFFV1YOhZKDXkmQGNyo+XbqLuPP+PK6OjESvEjbHQxWy4bbOZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="As+/Xe8z";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03060606A334
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03060606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=As+/Xe8z
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1447432eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972793; x=1798577593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6R4v8RkrJRT4GF4UBVCIFJOHbLQ5QeJjyk9WG10bd+c=;
        b=As+/Xe8zOIed1rI9jzsfNltvSJ2dQrD21pKyJQ7eMZ4FU2dwuc1UB+w/2tjGQ9SjcD
         wvay0Nr2sMtcQXEvHawpNcFmBcvq7v81E5UyPm23z8YBoRpSn72mZ+CczXlzKqDzktLU
         CONHCd4l+j9da3KalfiZxZhcAX1fFPn8HjjXwSCLpGBTwmP7CSQcYbv7djMAJpEfyiIL
         9mvR8qP8hmO+yXnPwY8dWjiivrrOOGM76lMr8y4+Y81Jha1BuuyRlvJjaeL9p96p/xGG
         tS/C2so88g1oBsIqpW93zEPtZkHxRDArzKUG6qCSifxDmhdV7CVDoRVcpvBOqJEnFeXx
         4vvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972793; x=1798577593;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6R4v8RkrJRT4GF4UBVCIFJOHbLQ5QeJjyk9WG10bd+c=;
        b=B+dsw6iRvKxYAa4Px4ygODqg4nmcMnP2Ygqx7os2tcrwUm0Y/NowKhZTd2gD2bWIB6
         7teedk8zm2xrG3V1UyFIRRzkz4BMvCcIGPuuXlSTSnzBsF+je1iqRrp45FHJ7JxKFUOj
         hSPkHjiLmpqNrNYl2WNaIajIavd8u57KkbQ0KGiRNWsWrH50Vme+sZxhAZTyqxSjro8E
         nWD9XWiogX8DYB4M9c7rBJX6psmHPvfBwFPc3uTKGK6iswh6cVC+1Bg+vjd9IIaDQinf
         zzrpVEFD0PjRM0eNxxwqaZEJhtzRp7z0YpZEpe0tBUgxCoODWjxYleTdZgF453zwcmOY
         +AFA==
X-Forwarded-Encrypted: i=1; AL+hErGiAbiLUESoh33ArKpoJAdSGBFQIuTXF1V6jpclnP/Aez+QIxSJLUMN0+tuVgKmCZ5eqDFxTl5oDe7HyiNZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGiXjPeivfsmiIJOGUTNDxy7QTyQmnEUWQj90ZR13gQzkJndGPf
	KGe4g+0ndTsvGAhV3xu9rE3Gaxszd/8LlwQiilwqhEByJY2QBzFFGD32o14aZ9JO0tU=
X-Gm-Gg: AZFdTZeH0nmLEqAzBgdiQcqf/ac8qcqLKrvielmXz93czq2x52JJJX+cMcN8XadjyQ4
	o7AE2slgZ2ajGyNchCYyV6oTfvQycpFNX7Mw05DXmOO/F0C/gl7aDLCFaLkIAK0mxgrSSAd7XVs
	P/7xk9b03yU7EyaKSwCpjY+Gbvs4qQ7tsNuTgITSQYnQLY9a1GC2ZOBtoX+4NGVh1+ngDFgme1V
	4H/CqvyhBmc4sFMQvmiKb7i7CYyMeW9m2JiVRv4BCPfGaJdhFXVdD4i1ihG/90XSb2J3T+m0UIs
	sFmCCkx6oXJ3ExC2nBRldQQB9iM6UUTft6g258fIHXiIEcunLGVAHfBh99RK48VnkwKuCitGNDA
	kdGGjbamU70Mtx6I+3rLgE2+c4i1ynINpQ+o4sEtmUjNiWYV66CoKhAbugW0DoEO9PMjHQhD6lz
	Lwz6ESLl/yjMh1fgtC6sI3xG6I3eMzDnl9YeEph474eB5udR713XuPBVjiOQBpS2wMD7YJyP0Wo
	Mo/dy/EdcmgBDrwOGDYvztWvTEGUAg2BySmt2hCA64LUpVtc+hNsvUqG5O3aMsmlTmXebGK9yAe
	hauNPEDjGZmFlG5xx6NyF/lWQ6oej+ZSSmeDw8SN36a2OFqzZPXFp/t+QKWL1LVlI+yBlXNtj5p
	iRaGRzgeFmpPOPEcVpd2+PrFykQ2c5/2uBJGw9OL7pVKAnJJhqi5DUHI02RbcMbKp1soiEoUFyY
	ifWWcOTz0s10ByBbPsXvY=
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr4469700eec.20.1797972793007;
        Tue, 22 Dec 2026 12:53:13 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCHSET 0/13] wait without tasklist_lock
Date: Tue, 22 Dec 2026 13:44:41 -0700
Message-ID: <20261222205311.269442-1-axboe@kernel.dk>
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

Hi,

This came out of work on waitid for io_uring (and waitid_batch()), but
I think the prep patches stand alone. So here they are.

A wait takes tasklist_lock for reading when it looks at its children.
Each fork, exit and reap takes tasklist_lock for writing. On a system
with many CPUs, a workload that makes and reaps tasks spends most of
its time on that one lock.

This series adds one lock for each process, and has a wait use that
lock, and does not take tasklist_lock for reading.

Current locking situation
-------------------------
A wait looks at these items of a child or a tracee:

- the list of children and the list of tracees of each thread
- ->exit_state, ->exit_signal, ->ptrace, ->parent, ->real_parent
- the thread group of the child, to see if a zombie leader is alone
- ->sighand, to take the siglock of the child for a stop or continue

All code that changes these items holds tasklist_lock for writing.
A wait holds tasklist_lock for reading, and that keeps the items
stable. A wait also claims a zombie with tasklist_lock held for
reading. It changes ->exit_state from EXIT_ZOMBIE to EXIT_DEAD.

The new task lock
-----------------
Added in struct signal_struct, signal->wait_lock.

The rule for a writer is: before you change an item that a waiter
looks at, take ->wait_lock of each process that can wait for the
task. That is the process of ->real_parent and the process of
->parent. The writer holds tasklist_lock for writing, as before, and
takes ->wait_lock inside of it.

These are the writers:

- fork                  adds a child, and can add a tracee
- exit_notify()         makes the task a zombie, or marks it dead
- release_task()        removes the task, clears ->sighand, and can
                        notify for a zombie leader
- reparent              moves the children to a new parent
- wait_task_zombie()    a tracer gives a zombie back to its parent
- ptrace                attach, PTRACE_TRACEME, detach, tracer exit
- exec                  a thread becomes the leader, and ->sighand
                        can change

The rule for a waiter is: hold ->wait_lock of your own process. With
that lock held, the children and the tracees of the process do not
change. The waiter also holds the RCU read lock, to find a task from
a pid and to go through the threads of its process.

A writer can take more than one ->wait_lock, because the parent and
the tracer can be different processes. Only one writer runs at a
time, because each writer holds tasklist_lock for writing. A waiter
takes only the ->wait_lock of its own process. Thus the locks cannot
deadlock.

The lock order is:

    tasklist_lock -> ->wait_lock -> siglock

Fork took siglock before it changed the lists. It now takes
->wait_lock first.

tasklist_lock is taken for reading from interrupts. A writer holds
it and then waits for ->wait_lock. Thus a waiter must hold ->wait_lock
with interrupts off. That is a change: a wait now looks at its
children with interrupts off. Before, it held tasklist_lock for
reading with interrupts on.

Two cases do not take ->wait_lock:

- A thread that is not the leader and is not traced. No one waits
  for it. Its exit and its release take the lock only if the leader
  is a zombie that waits for the last thread.
- setpgid() and setsid(). A waiter reads one pointer there, and each
  result is correct.

What tasklist_lock still does
-----------------------------
All writers take tasklist_lock for writing, as before. This series
does not change how fork, exit and reap exclude each other. Reaping
a child takes tasklist_lock for writing in release_task().

All other users of tasklist_lock for reading are the same as before.

One less write acquisition
--------------------------
A task that no one waits for releases itself when it exits. This is
a thread, or a child of a parent that ignores SIGCHLD. exit_notify()
finds this with tasklist_lock held for writing. It then dropped the
lock, and release_task() took it again.

Patches 11 to 13 do the locked part of the release in exit_notify(),
before it drops the lock. Such a task now takes tasklist_lock for
writing one time when it exits, and not two times.

For this, pidfs_exit() runs with tasklist_lock held and interrupts
off. It does not sleep. Patch 11 removes its might_sleep() and makes
it save the interrupt state.

The patches
-----------
  1      Add signal->wait_lock, and helpers to take it for the
         parent and the tracer of a task.
  2      fork
  3      exit_notify()
  4      release_task()
  5      reparent
  6      wait_task_zombie(), tracer gives a zombie back
  7      ptrace attach and detach
  8      exec, a thread becomes the leader
  9      exec, ->sighand changes
  10     A wait holds ->wait_lock and not tasklist_lock.
  11     pidfs_exit() can run with interrupts off.
  12     Split release_task() into a locked and an unlocked part.
  13     Release a task that no one waits for with one hold of
         tasklist_lock.

Patches 2 to 9 only add the lock. Patch 10 changes the wait.

Performance
-----------
A is current mainline as of this morning, B is with this series on top.

The system is an AMD EPYC 9754 with 2 sockets and 128 cores in each
socket. The test runs in a KVM guest with 128 vCPUs and 32G of
memory.

Each data point is a 10 second run and it's run 8 times, with the score
being the mean of the 8 runs and the change from A to B.

First set is thousands of ops per second, second set is the systime
for that run (in msec).

The children share the mm of the parent. Thus the tests measure the
cost to make, end and reap a task, and not the cost of an mm.

                              k/sec                  sys
                          A      B              A       B
vfork + waitpid(pid)
   16 procs             215    250   +16%     74.6    60.8   -19%
   64 procs             184    225   +23%    310.5   228.3   -27%
  128 procs             215    267   +24%    307.6   241.8   -21%

16 children per proc, wait for any
   16 procs             240    284   +19%     94.2    83.1   -12%
   64 procs             207    249   +20%    299.8   243.7   -19%

thread create + join
   16 procs             384    382     0%     36.2    35.8    -1%
   64 procs             304    442   +45%    188.2   116.7   -38%
  128 procs             301    460   +53%    203.5   126.1   -38%

vfork, parent ignores SIGCHLD
   16 procs             331    337    +2%     52.3    48.8    -7%
   64 procs             302    316    +5%    174.6   163.3    -7%
  128 procs             317    349   +10%    203.2   179.1   -12%

32 procs, each keeps 64 children in work and reaps with waitpid(-1)
   no other children    211    250   +18%    229.5   205.3   -11%
   2000 idle children    22     99  +344%   1875.1   473.0   -75%

tldr:

- A parent that waits is 16% to 24% faster.
- Thread exit is 45% to 53% faster at 64 procs and more. This is from
  patches 11 to 13.
- Children of a parent that ignores SIGCHLD are 2% to 10% faster.
- System time for one operation is lower in each row that changes.
- 16 procs that only make threads do not change.
- In the last row, each proc has 2000 more children that do not
  exit. A wait for any child looks at all children. In A, all procs
  do that with tasklist_lock held. In B, each proc holds its own
  lock, and the result is 4 times faster.

With the read side gone, the limit for these tests is tasklist_lock
taken for writing in fork, exit and reap.

Testing
-------
- A stress test of wait4 and waitid against fork, exit, reparent,
  ptrace, stop and continue, process groups, exec from a thread,
  ignored SIGCHLD, and thread create and exit. It ran for 180
  seconds on a kernel with KASAN and lockdep. It passes, and dmesg
  is clean.
- The pidfd, clone3 and ptrace selftests give the same results as
  mainline.
- The liburing waitid test passes.
- Each commit builds.

Model check
-----------
A TLA+ model of the locking was checked with TLC. The model has a
child, a second thread of the child, a parent, a tracer and a reaper.
It has a second thread in the parent or in the tracer. It models
fork, clone, exit, release, reparent, ptrace attach, PTRACE_TRACEME,
detach, exec from a thread, the change of ->sighand, stop, and the
wait. A wait goes through the lists one entry at a time.

The model checks these properties:

- A task is released one time only.
- With ->wait_lock held, the child or tracee of a waiter stays its
  own, and its lists do not change.
- No task is left that no one can reap.
- No wakeup of a waiter is lost.

With the locking of this series, TLC finds no error.

The model was also verified by removing one of the locks at the time,
which threw an error within seconds.

The model did not test: the reaper of a pid namespace that drops
tasklist_lock, the ->prev pointers of the lists, WNOWAIT, and
__WNOTHREAD. A siglock section of a writer is one step.

 fs/exec.c                    |   8 ++
 fs/pidfs.c                   |   4 +-
 include/linux/sched/signal.h |  44 +++++++++
 init/init_task.c             |   1 +
 kernel/exit.c                | 168 +++++++++++++++++++++++++----------
 kernel/fork.c                |   9 ++
 kernel/ptrace.c              |  19 +++-
 7 files changed, 204 insertions(+), 49 deletions(-)

-- 
Jens Axboe

