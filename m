Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614449;
	b=mcpLPr0DqNwrsf13pHK6KCDKmpMxwR4UWTjOLG24K8Cbu6zduUY/uR4h376s9kGrAnfg
	 iLmwH4SQrLLOARWmT1FE7fvrA0+DOu0O8/F/IpZRJTBRBs6PNTMCqo35+pr8QhPhRZXum
	 Of6Bkw4NlkaK5TxaMURTJI0n276MT8bw+wuHFN1xNgba05MA5PWv9DyTsrmA3vN/dKUDM
	 t3gbTfZBz81ZnruFPBrxxbMwjhPjaP/+hozqRTniepzhxAu1XBGTiz9fRxCFaXAxt9kpE
	 bqm9jVm8VopgLd4HbbcTyA5oEQITiqHbETycEUl5+ed6S6iIRcrcjmVKiTykNSGVYHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Type:Content-Transfer-Encoding;
	bh=QBQXCKwRtPbJyo6ZXPAyiUbatR2x8M94U/KruZh+y1M=;
	b=AQiKlXmBq6RWjLYgzsxa2di4SIAOJq1vD0XnLX9jGnwPzPS55NO7o7Ry9MI8LA24PNKS
	 Fqmq6a4UkuA62ssoVZmS/acAXQu2GuLkii9goZtjT+dZ3kvkoX19O9G/IEzUc5NODNZee
	 ahKGC+KXGDZw4izc0U8/bLdFqspd84ivSHDO3Tamc8Aq79qcg+4nG4guSrSjQaMzuOIVD
	 VO5S7++0gov1H07gIog4S793ni7AQWeZCBQLyidme8+ZvDN9dzLdpweVZG1BXhBAlo7mC
	 7KvowxIxSkONA+11tvGzAnQSI1g77SH9Jf7Wsk2QPr29gHC43ivui4jpCufBMJM8Bwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLi2Qb+o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8A760A6F52;
	Fri, 18 Dec 2026 17:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLi2Qb+o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395441F00AE9;
	Fri, 18 Dec 2026 17:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614449;
	bh=QBQXCKwRtPbJyo6ZXPAyiUbatR2x8M94U/KruZh+y1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLi2Qb+oFkZVbFOUijHJphZ8N2R/zGBFRUHwRRRIb75OdWGp/TOaQxQsccMVOlR/D
	 vDwyQJ03kaGVOeAsfeQzcCCzzz7ttUhBTj6x39tBlNLpls9bMMdvXOZuhcqGRyghWS
	 iqWTeeHXi934n0lIm6KS7Di2lsfl8LLqtHb9ugf5ySYe+TONznEFtRX1hGN77XOShv
	 lLXZbzJxhnv2ufeoKQO4n6voISat0XIN9CL2RvbDU+lDBEK9ViyC7IWSeittC2I1LF
	 YAjft3r5DKQWObwAynCON1wc+/Wro0FUpkMZzTQjI1JPedRSTKPntJ5NN/diB+2/yZ
	 iNRmpJvUb4SgQ==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 16/21 for v7.5] vfs pidfd
Date: Fri, 18 Dec 2026 18:19:00 +0100
Message-ID: <20261218-vfs-7.5-rc1.pidfd-65e2e1152631@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7072; i=brauner@kernel.org; h=from:subject:message-id; bh=/cNRrK/I1Pi045Mqv9n8UJoUi1gxeA17Jn3ed69aijs=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsl5jUR0ja17rbVBoo6pObKmwnfvnteORC2c 1lt3C+QZYqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrJQAKCRCOsFbVPuyx LUbCEACZYx0kjCuiOJ566S580EpXeApa+vSpXg2ayrEhCvPrgHK1wEsNZCZJYGUAA2qXbS+TJP2 KKz22guVANGJZeUTLCFvorHB4bkUl77SDvzVPly+nENrIO36sBFGbQ/Pmbfx1lucCi4E2ztTkdh wGT02pep9zhP5myRAf4wGU0GaO92pDE+DNnpojrAaFppPkZU4C83nxFbQdlfzjcO39ecZoiCCLi idAqshw6xTC8Jt+1bx8dieb1HK95z90g86MFkN6lE/GQ52bywDN4VjSfL5akzSvkCualq1SQSS8 +GBwYGL87FQkwKOTYJ/9BPXzZOL1+j3W9o/qF7NmOQX6emKfm+R2g+DTJnV1VH9Ibbo1/jGxtSA fjblXMXeWDBDs+KfHCcVpMjClXs+9QawbZx9pb2l0z6iP4quzVwdkt+c1LDYCiHF4CHDNJM71aZ 84pJlvPIgsl5BKMhQG6WRcrgtHYl7LQm3T7HpO1LRkIa25RyP3/0CCKCHpPKn48Nopywprg/dP+ RVXXY4/vuEzCZ0ZflcBifV/NhCw8H6OeInBCzy/bHbyZDvat8XMMAxttqKRqNvmnkX+BvadeOvn cvc65Bt7G+KYEI0wQiepnY9sZIfd10cN2M0S94safsLKjIkZMkTRY/iA/alAtJvi239mJ9mbYF5 ZGkB6kf4VA
 6StZQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the pidfd updates for this cycle:

Features:

- Add PIDFD_GET_EXE, PIDFD_GET_CWD and PIDFD_GET_ROOT ioctls.

  Currently, the executable, the working directory and the root of a
  task can only be retrieved through /proc/<pid>/{exe,cwd,root}. The new
  ioctls return an O_PATH file descriptor with FD_CLOEXEC set for them
  without requiring procfs to be mounted or visible.

- Add PIDFD_GETFD_NO_SHARED_FILES for pidfd_getfd().

  pidfd_getfd() on a task that shares the caller's file descriptor table
  just duplicates one of the caller's own file descriptors behind the
  back of whatever code owns it. With PIDFD_GETFD_NO_SHARED_FILES
  pidfd_getfd() fails with ELOOP for such a target: the caller itself,
  its threads and any CLONE_FILES task that hasn't unshared its file
  descriptor table. That's the only thing that keeps the Rust standard
  library from exposing pidfd_getfd() as a safe function.

Cleanups:

- Add static assertions for the historical versions of struct
  pidfd_info so new fields can only ever be added at the end. Commit
  701f7f4fbabb ("pidfds: add coredump_code field to pidfd_info") broke
  that before and with it the supported_mask field.

- Correct the uapi comments for PIDFD_INFO_COREDUMP_SIGNAL and
  PIDFD_INFO_COREDUMP_CODE. They're only returned if a coredump was
  actually recorded.

Fixes:

- Require the target to be visible in the caller's pid namespace for
  pidfd_getfd(), process_madvise() and process_mrelease().

  A task can receive a pidfd for a process that it can't see in its own
  pid namespace, e.g., via SCM_RIGHTS, SO_PEERPIDFD or because it
  inherited it. The rule is that anything that hands out resources of
  the target requires the target to be visible in the caller's pid
  namespace. PIDFD_GET_INFO and the namespace ioctls already fail with
  EREMOTE otherwise. The latter since commit ee8323fdc827 ("pidfd:
  restrict task access ioctls to the caller's pid namespace") in
  v7.4-rc3 which this branch is based on.

  Now pidfd_getfd() and pidfd_get_task() fail with EREMOTE too. The
  latter is used by process_madvise() and process_mrelease() which
  operate on the target's address space. Until now all three worked on
  processes the caller can't even name in its own pid namespace. All of
  the pidfd api also uses pid_in_current_pidns() for that check now
  instead of three open-coded variants.

  Note that this doesn't turn pid namespaces into a security boundary.
  It just makes the pidfd api consistent.

- Require that the caller of process_mrelease() may SIGKILL the target.

  Waiters on a robust futex can block forever if process_mrelease()
  releases the memory of the owner while the owner exits. The exiting
  owner can't walk its robust list anymore and the waiters are never
  woken. The waiters can belong to other processes but
  process_mrelease() only checked that the target is dying. It now
  requires that the caller may send SIGKILL to the target and to every
  other process that shares its mm, using the same checks as
  pidfd_send_signal().

- Various fixes for the pidfd selftests.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit ee8323fdc827c580425644db605a4be776cace57:

  pidfd: restrict task access ioctls to the caller's pid namespace (2026-11-05 18:22:03 +0100)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.pidfd

for you to fetch changes up to a510f96a21dde3cea7e6e0cc11e9686654338a48:

  Merge patch series "pidfs: Add assertions about historical versions of struct pidfd_info" (2026-12-15 23:11:52 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.pidfd

Please consider pulling these changes from the signed vfs-7.5-rc1.pidfd tag.

Thanks!
Christian

----------------------------------------------------------------
Chen Linxuan (3):
      fs: Introduce task path helpers
      pidfd: Use scoped cleanup for task access
      pidfd: Add task path ioctls

Chris Mason (1):
      mm/oom_kill: check permission in process_mrelease()

Christian Brauner (8):
      Merge patch series "pidfd: Add task path ioctls"
      pid: move pid_in_current_pidns() into kernel/pid.c
      pidfd: convert remaining visibility checks to pid_in_current_pidns()
      pidfd: restrict pidfd_get_task() to the caller's pid namespace
      Merge patch series "pidfd: use one helper for pid namespace visibility checks"
      Merge patch series "pidfd: add PIDFD_GETFD_NO_SHARED_FILES"
      Merge patch "uapi/pidfd: correct the coredump signal and code comments"
      Merge patch series "pidfs: Add assertions about historical versions of struct pidfd_info"

David Carlier (2):
      pidfd: add PIDFD_GETFD_NO_SHARED_FILES to pidfd_getfd()
      selftests/pidfd: test PIDFD_GETFD_NO_SHARED_FILES

Ezra George (1):
      selftests: pidfd: declare pidfd_poll_test TAP plan

Jiwoo Kim (1):
      pidfd: restrict pidfd_getfd() to the caller's pid namespace

Li Chen (1):
      selftests/pidfd: match pidfd_info padding to the UAPI

Nikolai Dokutovich (1):
      uapi/pidfd: correct the coredump signal and code comments

Thomas Weißschuh (2):
      pidfs: Move the struct pidfd_info assertion to the toplevel
      pidfs: Add assertions about historical versions of struct pidfd_info

fujo (1):
      selftests/pidfd: wait for POLLHUP before reading exit info

 fs/fs_struct.c                                     |  44 +++++
 fs/internal.h                                      |   1 +
 fs/open.c                                          |  30 ++++
 fs/pidfs.c                                         | 177 +++++++++++++-------
 fs/proc/base.c                                     |  34 +---
 include/linux/fs_struct.h                          |   3 +
 include/linux/mm.h                                 |   1 +
 include/linux/pid.h                                |   1 +
 include/linux/signal.h                             |   1 +
 include/uapi/linux/pidfd.h                         |  14 +-
 kernel/fork.c                                      |  22 +++
 kernel/pid.c                                       |  72 +++++++--
 kernel/signal.c                                    |  38 +++--
 mm/oom_kill.c                                      |  41 +++++
 security/apparmor/task.c                           |  12 +-
 tools/testing/selftests/pidfd/pidfd.h              |   5 +
 .../testing/selftests/pidfd/pidfd_autoreap_test.c  |  34 ++--
 tools/testing/selftests/pidfd/pidfd_getfd_test.c   | 180 ++++++++++++++++++++-
 tools/testing/selftests/pidfd/pidfd_poll_test.c    |   3 +
 19 files changed, 566 insertions(+), 147 deletions(-)
