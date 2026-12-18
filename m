Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614425;
	b=pPH7BpSRQ6iqcKAYj8k/r5e7ntvx/7Kh1kX3/fIbuzao7FmZv48bxjkHjqo1jznVEtqr
	 6MBLrLnCz4XcEjfCoVMN2okELhhVTQdYQ+nN9vcaZEqFIpyjzBi/7wNFcNlTx9q3db8EV
	 q+znndDfAAT7bDkXYFs0PXhnESVlD6z6EVj67Nbu8ESeiC7HekiO2smlmVi1D2rYuVGdg
	 mXNe6uTW2nae2cC5I2vpE4FIfy3OA9zmy8jjp8PjV5v0xPsdffNpmjtVvn1xY3fPsZSxi
	 j16KchILVhGiroh7NW3bo0meX9rYGPNh1S9NT+1luA82l6Jq828ZGsseXF2X+XLy96g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=vFqW5qdZgBPSM2mqTvL74+aNI+OP7K6hW9dy7Gy+czE=;
	b=xsQF3ssjFZb1JromJlUnohTRU2W2p7F5Hn1/YQ4JD6F6701qfGWgPD7Umjjb7Lgd3lki
	 RwV6K5PIOHwdCmZQFc33yP1TgW6rlxesHEw3Vaz2DagStGfhZrsOkDKubaHcUKx2OywwU
	 it1geNrxXCDbkM1o/O+cOlmC7iubxfy4A69efN5sq2mvdUQ/Jqap6Yt5UhZFzACvBz6zG
	 libd3aN7a0d5HVdpIstqBU27lmBOrgGIcsC5/uq5/JlYzCV8FGIzedfm6D1LjJifgyo5u
	 e7Tbp54/v28v+AxyCkgikCWJO9pZr7LhWelNvZEGFMc+fICLGPTY4vz/SLTWnyg9AWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pjs2qwCF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD37A606A32F;
	Fri, 18 Dec 2026 17:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pjs2qwCF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35A681F000DD;
	Fri, 18 Dec 2026 17:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614425;
	bh=vFqW5qdZgBPSM2mqTvL74+aNI+OP7K6hW9dy7Gy+czE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pjs2qwCF8Ev53hPAO3BfyqCiNgO++zreDEoKfaR9wy9RrFm+vGwOVQIU6h7hG1Y8h
	 Gs+zE2fp1nRN0CW39JODNF+QGJiLHSXrl4l7Shv33HMMAy5BWi1BMUEvqypxLW93kr
	 5GPfekREItmGiLsSr6NrAcafhlb4M6CfAdgLtrS7PnBS7EjrG/erFKMY+BiBcUZHQp
	 zwKmo6xqatzD3Cj+9RePkxygv/1PwddUYg036tYetvm6HlH8PEtuJL1W/bCr52CZYD
	 oWF0wKXRH6nDGDksXiQRaKkII45IB1zwQwlwdTkhQyBDp0o3c6Iz5MXU/EU1FX76Bf
	 YWKzG4KlMKNcw==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 01/21 for v7.5] kernel misc
Date: Fri, 18 Dec 2026 18:18:45 +0100
Message-ID: <20261218-kernel-7.5-rc1.misc-a0f830e44b66@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218-vfs-v75-0b0253d279f9@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9874; i=brauner@kernel.org; h=from:subject:message-id; bh=z9uwxcWJyx/WPnhm7Lq6g2yM3vOqpvf+owPXR3f8WYo=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsK0voM+Ng3TKHn1oYnqjdt5XT2vfjyaThuv yMQGqGP8DmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrCgAKCRCOsFbVPuyx LSCLEADIc+CdxO9y94rGM08o9c035yTlJVtBLlQ2ErzNmg9zapGqLgWMqJXzsrAJPVKIzH3J7RH Z55+OT0T/NZE3zDM1ZHSyYNA2l5v+6fU1ORI9ZtcdZTqdXe5SHkmLabOH7tiGn5jtjERz2s9gqj zsqD5iOnwuc0cJjII4j55/VRFdv4cc4JBF5k9OmEZfBQZGhZ0uMUdYy7BmPK7Wck76X9HImTsjH D21hPGfCsKn32cwDJGX7/mBCQPHxfkgZDiJ6BsBYswDXXVxhvS+TOTPL9NuuOg3MiUNuwR4Ld6V x0Ge6rYnAnkQvBcgo/YXllMA6RFYfL5FP2PORu3oGw7+A+8TO397fs6j/G3o14cPTX6STpSraH5 lUdLV4XR6WRB89iST8g4NwkZKb68cx7bb3dbnY+dqdRgMOOvDuC5tFAIVUst6pnoCqknUAsuDy4 MtImDmg/AtH1R7BJ8Q+8umDLbdlUStpGp72t2TgoAhC/kZnGp0WzO1Jq2EA2VRDpNHbVXlj5yXa /1GZysIfjRCqasHeaaHMlULiXXNr1h/DsxVepOArr57QftzVw6w+lMUYD3RbULJn5fKEottm30g cuz/ER/EjKrTD5m/lKAUolrrGeWxYNGnEYnnsDfcrZA9XMUJewEqz3P3uLs/5Esi0fzHWwsJjiI 6fwKvYQLXh
 YGzGg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the misc kernel updates for this cycle:

- Don't let the oom killer kill a process through its vfork() child

  A vfork() child runs on the mm of the process that created it until it
  execs or exits. It has no memory of its own but it has an
  oom_score_adj of its own. And when a task is killed everyone who
  shares its mm is killed with it. So if such a child is treated like
  any other task the parent is killed through the child, even a parent
  with oom_score_adj -1000 or one in another memory cgroup.

  The oom killer skips vfork() children since v4.8 but gets it wrong in
  three places:

  (1) It tells a vfork() child by whether its parent has been woken and
      by who its parent is. But the parent is woken in exec and exit
      before the child has left the mm. And with CLONE_PARENT the parent
      isn't who the mm is from. We now record in signal_struct whether
      a process is a vfork() child that still runs on the mm it was
      created on and count the processes an mm belongs to in mm_struct.
      A vfork() child is skipped for as long as that count isn't zero.
      The count is placed in a hole behind mm_users so mm_struct doesn't
      grow with x86_64_defconfig.

  (2) With memory.oom.group every task in the cgroup is killed without
      having been selected. The process whose mm a vfork() child runs on
      dies with it, even if that process isn't in the cgroup at all.
      That's the case for posix_spawn() into a cgroup. Such a child is
      now killed alone.

  (3) With vm.oom_kill_allocating_task the task that ran into the oom is
      killed without having been selected. If that's a vfork() child the
      oom killer now looks for a victim instead.

  This was discussed with David, Michal and Oleg. There are selftests
  for the cases that don't need a race.

- Stop using exec_update_lock for Landlock's TSYNC

  landlock_restrict_self() with LANDLOCK_RESTRICT_SELF_TSYNC took
  exec_update_lock for writing so only one caller per thread group could
  run and held it until all other threads ran its task work. That can
  take forever. TWA_SIGNAL doesn't get a task out of a TASK_KILLABLE
  sleep so a thread sleeping in vfork() only runs the task work once its
  child execs or exits. In the meantime every reader of exec_update_lock
  blocks, e.g., /proc/<pid>/stat, pidfd_getfd() and kcmp(). So an
  unprivileged task could hang root's ps. And a caller that didn't get
  the lock kept spinning for as long as it was held.

  Now a thread that has to wait for another TSYNC in its thread group
  goes to sleep instead. TWA_SIGNAL gets a task out of a
  TASK_INTERRUPTIBLE sleep so it still runs the task work of the other
  caller and then goes back to sleep until that caller is done.

  A small hash table keyed by the signal_struct of the thread group
  tracks the running TSYNC operations and each operation lives on the
  stack of its caller. I started out with the hashed waitqueue Linus
  suggested but then thread groups that hash to the same waitqueue walk
  each other's waiters whenever one of them is woken. Instead, the
  waiting callers queue up on the operation itself and when it ends the
  first of them takes over the rest of the queue.

  While at it the other threads and a caller that got a signal now wait
  in TASK_IDLE instead of TASK_UNINTERRUPTIBLE. Before that an
  unprivileged task could trigger hung task warnings at will and panic
  the machine with kernel.hung_task_panic set.

  With 5000 threads and 64 concurrent callers TSYNC now finishes in 2.4s
  instead of 42-45s.

- Zero the struct k_sigaction in sys_signal(). sa_restorer kept whatever
  the previous system call left on the stack and a 32-bit process could
  read it back through compat rt_sigaction(). That reveals the KASLR
  offset.

- Return the real error from load_elf_phdrs(). It returned NULL on any
  failure and load_elf_binary() turned that into -ENOEXEC, or -ELIBBAD
  for the interpreter. A failed allocation or read of the program
  headers then looked like a bad file and glibc's execvp() went on to
  run the binary with /bin/sh. Now a failed allocation returns -ENOMEM
  and a failed read the error from kernel_read(). Bad program headers
  and short reads still return -ENOEXEC and -ELIBBAD. execve() can
  already return all of these errors for other reads of the same files.

- Simplify the .si_signo checks in dequeue_synchronous_signal() and use
  siginmask() which avoids UB in the shift for RT signals on 32-bit and
  MIPS. Also add a comment that explains the still_pending check.

- Simplify next_signal(). The generic loop already handles signal sets
  of one and two words so the special cases for them can go.

- Use pid_has_task() in proc_inode_is_dead().

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

[1]: https://lore.kernel.org/linux-next/axGxY7Wv_pyYykjS@sirena.org.uk

This conflicts with the cgroup tree:

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1978,7 +1978,7 @@ static int test_memcg_oom_group_spawn(const char *root)
 		goto cleanup;

 	/* The kill of the child is counted where the child was. */
-	if (cg_read_key_long(outside, "memory.events", "oom_kill ") != 0)
+	if (cg_read_key_s64(outside, "memory.events", "oom_kill ") != 0)
 		goto cleanup;

[2]: https://lore.kernel.org/linux-next/ayAFeRxgM0RAyQjm@sirena.org.uk

This conflicts with the mm tree:

diff --cc kernel/fork.c
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@@ -1076,7 -1076,8 +1076,8 @@@ static struct mm_struct *mm_init(struc
  	mt_init_flags(&mm->mm_mt, MM_MT_FLAGS);
  	mt_set_external_lock(&mm->mm_mt, &mm->mmap_lock);
  	atomic_set(&mm->mm_users, 1);
 -	atomic_set(&mm->mm_count, 1);
 +	atomic_long_set(&mm->mm_count, 1);
+ 	atomic_set(&mm->mm_procs, 1);
  	seqcount_init(&mm->write_protect_seq);
  	mmap_init_lock(mm);
  	INIT_LIST_HEAD(&mm->mmlist);

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/kernel-7.5-rc1.misc

for you to fetch changes up to 945c7f1a1a090885804a6b06d71f938daed7f488:

  signal: simplify next_signal() (2026-12-11 13:31:01 +0100)

----------------------------------------------------------------
kernel-7.5-rc1.misc

Please consider pulling these changes from the signed kernel-7.5-rc1.misc tag.

Thanks!
Christian

----------------------------------------------------------------
Bradley Morgan (1):
      signal: simplify next_signal()

Christian Brauner (12):
      mm/oom_kill: skip a vfork() child until it has left the mm it borrowed
      mm/oom_kill: kill a vfork() child alone when its oom group is killed
      mm/oom_kill: don't kill a vfork() child as the allocating task
      selftests/cgroup: test the oom killer with a vfork() child
      Merge patch series "mm/oom_kill: don't kill a process through its vfork() child"
      Merge patch series "signal: fix/simplify .si_signo checks in dequeue_synchronous_signal()"
      Merge patch series "binfmt_elf: return the real error when program headers cannot be loaded"
      landlock: use TASK_IDLE in the TSYNC task work
      landlock: wait for the TSYNC siblings in TASK_IDLE
      landlock: serialize TSYNC without exec_update_lock
      selftests/landlock: add a TSYNC test with a sibling in vfork()
      Merge patch series "landlock: serialize TSYNC without exec_update_lock"

Henry Martin (1):
      signal: initialize k_sigaction in sys_signal()

Konstantin Khorenko (2):
      binfmt_elf: return the real error when program headers cannot be loaded
      selftests/exec: check the errors of an unloadable program header table

Oleg Nesterov (3):
      proc: use pid_has_task() in proc_inode_is_dead()
      signal: fix/simplify .si_signo checks in dequeue_synchronous_signal()
      signal: explain the still_pending check in dequeue_synchronous_signal()

 Documentation/admin-guide/sysctl/vm.rst          |   3 +
 fs/binfmt_elf.c                                  |  38 ++-
 fs/exec.c                                        |   5 +
 fs/proc/base.c                                   |   9 +-
 include/linux/memcontrol.h                       |  16 +
 include/linux/mm_types.h                         |  10 +
 include/linux/sched/mm.h                         |  27 --
 include/linux/sched/signal.h                     |   6 +
 kernel/exit.c                                    |  10 +-
 kernel/fork.c                                    |   8 +
 kernel/signal.c                                  |  52 ++-
 mm/oom_kill.c                                    |  54 ++-
 security/landlock/setup.c                        |   2 +
 security/landlock/tsync.c                        | 152 ++++++++-
 security/landlock/tsync.h                        |   3 +
 tools/testing/selftests/cgroup/test_memcontrol.c | 389 ++++++++++++++++++++++
 tools/testing/selftests/exec/.gitignore          |   2 +
 tools/testing/selftests/exec/Makefile            |   4 +
 tools/testing/selftests/exec/load_elf_phdrs.c    | 399 +++++++++++++++++++++++
 tools/testing/selftests/landlock/tsync_test.c    | 110 +++++++
 20 files changed, 1205 insertions(+), 94 deletions(-)
 create mode 100644 tools/testing/selftests/exec/load_elf_phdrs.c
