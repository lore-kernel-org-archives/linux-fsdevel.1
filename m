Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614430;
	b=hN/PxGIR87Sgwmim9VogDkCnk5EhsAHcyUaanKgbF5jRFaWYrLf7lAg3Pn+3qgOuaIcI
	 3OBLx1mCsvoBD21ABLeqBReonpuV0gR+LsGKaD39qzFZHSR22EGnGdrp2w5++Fn0Fgg2d
	 NjE/8N23TEKX4AallvtmyeAM3k7SYW9rnEfhrKsoywW73EgThCK/3iJWsuCqLD7aElrGh
	 Y844nMyIdkmvj/LsMIDAujG5Bsrk0VgWPpdmayXUnErKwuQSswuibAOahCMMV/ISCQfFY
	 bHyB4GZu9WlvEpJnCn9sEcCtOoemk51M5uTOJsVucJB1tKsS9O2aQE8CWo9pBhbRpnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=7XhDb7erUK9Uq4SNvCWrQwGiPJS77EdcrLZ7GxYdECU=;
	b=yA1Xyzda+E8jmkjCaJ5VeXK13s163wllw9bhCulsLsHIvgjYmhgTb+2qHc3ne0PzDaWL
	 Dz49JdrYKyfcTzvOjO/OOo7chZkJHkMkzGBB7SZzzXfqddi+kRHFIQ4NnDPGFKIypGVR6
	 GSI32GEop/Rxc2kO36N6uOCtqTKZJ+YjjXGJ02x7GfjLSQvoGc80UivC5RrWqEjknQ31v
	 LAloelg8i+P9fWNbjiT3OIqAxyn0c23CSl7KOapYbbi/9SICnSU5aZt0VMLWKYCOGMFWL
	 qiVazN+ulB6TRYyfpWlOIyyaIcG8lKFPoZA4P3sJdcvT1KOy13OkPKugJ9rl0EfzqCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqYRs5lN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E1C606A686;
	Fri, 18 Dec 2026 17:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqYRs5lN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF6C91F000DE;
	Fri, 18 Dec 2026 17:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614430;
	bh=7XhDb7erUK9Uq4SNvCWrQwGiPJS77EdcrLZ7GxYdECU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lqYRs5lN4jPLiByJujLY1kJ1B/R0y3sG3UeLnWEkS0JUr8bhb0Mu1N+ueTcA2FSex
	 /I1YluRzZgl32oXr74sQyMuOxfPQr2vL7p9t50I8OkX/yfIvEfZwKHjv26l90LHI9s
	 jsW6pbaQJbkVCHTsBjTHdgWk/Nzk78SQnvSxW66vcUNSk5s49tzNP0kzb5HGbDsZuM
	 uatcNx4ol9TDcDKZqgMV53bUI+f0AKvZT5yfZl5I0Yek4sfe7XBgdAugIMcNFSDeJL
	 KVxEiV3tLEqWeC3awXJdDdgL7zdGrdeYvPmJ82vfU4xH94hu9AydijFVLSnGz/eyjH
	 mWq7CUxp1yTAA==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 04/21 for v7.5] vfs cred
Date: Fri, 18 Dec 2026 18:18:48 +0100
Message-ID: <20261218-vfs-7.5-rc1.cred-0a0918b6f164@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5735; i=brauner@kernel.org; h=from:subject:message-id; bh=woggfjOZ1f2kRgPKkENfyF5DQ+KxXC6niLtK7EduQt0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsQnvVj34PUfb6Vt3OtsHR6+UwBE04oLt461 GGvbHN+vQ+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrEAAKCRCOsFbVPuyx LSuMD/9Z5PLBsh34z4tY1tCExm4o5S3GmOpUiVlxOLKchQ0pJh8A9ThbpcKAMZFjzfdJMlZ9eJK 3dhrjJmcSED/shizl6S7J8jWkcrtBPbtG563DywhI3haCE6kUYvM30D2LWNf2FDuIumCJTkUZFy ta0ndSJhoXOdUVLGVW5ePKPccuZ1VB37+yDZ4WdWAqAP7HAnKvi6kjXQ9G2jA6k/VdParZaPGNb ii9Qwaa5fLKXxNMM7YIOe1ESvgCM0m0UBdxkSG/itiYagOhn4+viMYJr5PBW996ztphiEGA3I76 qJTqzBpY6eVfjhqlXGfvBzF9dpelI0E1PbSkaWlLlsIhibfS0838qezJ17py287xtnrI7PVDB+U T0G3nsd0mL+XjKVGcFUmymFpBrtjtnjkDOBs4TXI3cLD4CHz5L/2wuUtsMHaC9j5Ulu6tcJvAxD E1cr88zp7GakDW23KiyKIiYpY68TtH2SCiUqKpbJCnGSzOwyIV5Q/8cxAFZPdHlyy3Jb+ZHtBZ2 97+wKzNS5U282AnmVvEmHgeOHrIO/shNHJ+YyBLwUhkUygAjwnd1aAX6ssReFBoH9JE1hpTUTta dL2zzlOMhTNWLQYQ18yQBCLzWmgJN9p1FqOHiqiyu2+cnkHHbI8VTY2pH+XemafX9mTfSorbQcy i2aAO4XxBm
 7Y/VQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains work from Josef to move all the "same user" checks between
two tasks into one place.

There's a bunch of places where a task doesn't need a capability to
operate on another task because both belong to the same user: kill(),
SIGIO, the scheduler system calls, setpriority(), ioprio_set(),
prlimit(), ptrace, moving a task around in cgroup v1 and resctrl, and
KEYCTL_SESSION_TO_PARENT. All of them open-code a few uid_eq() calls on
the credentials of the two tasks.

They come in six variants that differ in which of the real, effective
and saved ids they look at and in whether euid 0 may operate on anyone.
There's nothing that says whether two of them differ on purpose or by
accident. And changing one of them means finding all of them first.

This moves the rules into kernel/cred.c as cred_ids_allow_<rule>()
helpers and converts all callers:

  rule     subject           object       euid 0  used for
  signal   euid or uid       suid or uid  no      kill()
  sigio    euid or uid       suid or uid  yes     SIGIO, SIGURG
  sched    euid              euid or uid  no      scheduler, nice
  ioprio   euid or uid       uid          no      ioprio_set()
  move     euid              uid or suid  yes     cgroup v1, resctrl
  control  one uid, one gid  all six ids  no      ptrace, prlimit, keys

None of the rules change as what each of these means by "the same user"
is ABI at this point. The capability checks and the LSM hooks stay with
the callers. There's a KUnit test that compares each helper with the
code it replaces for every combination of a few ids.

The only conversion that isn't a straight replacement is fcntl.
F_SETOWN used to copy the uid and euid of the caller into struct
fown_struct. Now it takes a reference to the credentials of the caller
instead, the same way struct file does for the opener. So the
credentials stay around until the owner is set again or the file is
released.

On top of this are two fixes for signals that are sent to the owner of
a file:

- If the signal requested with F_SETSIG can't be queued we fall back to
  SIGIO without checking whether the owner may receive SIGIO. An LSM may
  allow one of the two signals but not the other. Check the permission
  for SIGIO as well before we fall back to it.

- SIGIO and SIGURG for the owner of a file go through the
  file_send_sigiotask hook and not through task_kill. AppArmor never
  implemented that hook and so its signal rules weren't enforced for
  them. Implement it using the credentials of the task that set the
  owner which struct fown_struct now holds.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.cred

for you to fetch changes up to 89231bc14ee8bb07c3ee38e3267ee46183868654:

  Merge patch series "fcntl: recheck signal permissions before falling back to SIGIO" (2026-12-10 15:00:19 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.cred

Please consider pulling these changes from the signed vfs-7.5-rc1.cred tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (2):
      Merge patch series "cred: gather the "same uid" checks between tasks in one place"
      Merge patch series "fcntl: recheck signal permissions before falling back to SIGIO"

Josef Bacik (13):
      cred: gather the rules for acting on a task by uid
      cred: add KUnit tests for the id rules
      signal: use cred_ids_allow_signal()
      fcntl: use cred_ids_allow_sigio()
      sched: use cred_ids_allow_sched()
      MIPS: use cred_ids_allow_sched()
      sys: use cred_ids_allow_sched() for setpriority()
      sys: use cred_ids_allow_control() for prlimit()
      block: use cred_ids_allow_ioprio()
      cgroup/v1: use cred_ids_allow_move()
      fs/resctrl: use cred_ids_allow_move()
      ptrace: use cred_ids_allow_control()
      keys: use cred_ids_allow_control()

Shi Lecun (2):
      fcntl: recheck signal permissions before falling back to SIGIO
      apparmor: mediate file-generated signals

 Documentation/security/credentials.rst |  19 +++
 MAINTAINERS                            |   1 +
 arch/mips/kernel/mips-mt-fpaff.c       |   3 +-
 block/blk-ioc.c                        |   3 +-
 fs/fcntl.c                             |  22 ++--
 fs/resctrl/rdtgroup.c                  |   4 +-
 include/linux/cred.h                   |  20 +++
 include/linux/fs.h                     |   4 +-
 kernel/Makefile                        |   1 +
 kernel/cgroup/cgroup-v1.c              |   4 +-
 kernel/cred.c                          | 162 ++++++++++++++++++++++++
 kernel/cred_kunit.c                    | 218 +++++++++++++++++++++++++++++++++
 kernel/ptrace.c                        |  16 +--
 kernel/sched/syscalls.c                |   3 +-
 kernel/signal.c                        |  10 +-
 kernel/sys.c                           |  10 +-
 lib/Kconfig.debug                      |  13 ++
 security/apparmor/lsm.c                |  11 +-
 security/keys/keyctl.c                 |   7 +-
 security/landlock/fs.h                 |   3 +-
 20 files changed, 472 insertions(+), 62 deletions(-)
 create mode 100644 kernel/cred_kunit.c
