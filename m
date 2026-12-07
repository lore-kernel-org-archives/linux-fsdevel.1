Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652595;
	b=LzSfHQlpxL+5skwj9mDAvBPuRpaFZEtx6SMj/ELUOd5TLO/5GEWnYSiQvzbshvpK4Av1
	 E7gEHCaHOa99y9pJZmWy+wUwafcFDw9eW0iTXxoSKE35f/Uten5gXgjHRNaoiQ26ccKJb
	 L8XWhXEYofEqgv78PonNssFFxLC1uGvJDG1Z8EQGMrAoQvpOyAWe++WVO4AMY09RzFXDp
	 AzCRvJ6A+QTZBknfnv9mQoLPjyQdEVcaDrE0DTyRlLo8wPuw+tND5/Q2ZO4BKCpI6W7f/
	 9XHGeDR/mWCu5fHC2FDzom6wHnOZHCrAp60Ji7sEg+4CVIrEMfEpsuGFbMmkwdTGaMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652595;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lU209V0SatxIlVgP1CJUbdd+88BpDAW/Bb4ibK/DJ+E=;
	b=Ib/d9l1rt3poiDlo1SYthoxv7AkBYUNx2+8ZF0AcWINpFykmmfUAPpzQWwvfR6kyK/LO
	 WAxWQGDpWEZ6bxbHmzYto3P+j5QXCQaRLCeJiNV5WcDxd6ftnxx7bpRckJktyEWPfIp+E
	 zEqQMTkfAXHSPX5i201tJxpGA+Tk0+p0i/gzyV+cbqbNG/2ca9Z1pjEu5s2tvvlx1Ws4/
	 HTHuS2viUIf1EA7KLgwUopcOsTIFeGEyY0xMx5YvztsslcQ2+pNxvyGOg13yPGlnsvBdu
	 qOz8EoCSupyImzetrYyAszwnm+BqaKJRfygI+XWqv++5ksd1nOVdJVicDz0NUCj/MSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFx2P0b3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA8A606A31D;
	Mon,  7 Dec 2026 14:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFx2P0b3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59501F0093B;
	Mon,  7 Dec 2026 14:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652595;
	bh=lU209V0SatxIlVgP1CJUbdd+88BpDAW/Bb4ibK/DJ+E=;
	h=From:Subject:Date:To:Cc;
	b=TFx2P0b3PkigFlSSowwQ7dpLAaPYpiZszltgoECbDq5Xb931v5/vbLpXfRPaged5f
	 BPYsc5T4jdA9v6RzPebiKb+RNK+uW+qnwAxlPIld6kUp5WNwhiyp5SZqeqieBr2ujX
	 Ebr1SGcC3ym4ZO+N8MbmYz/webLvewW5XUnaAU2yElCiamNIr7+vtjIXyxn2q4wdr1
	 KFdTd/I+PFXTEVSRxCwlOxxfxbSXsMI//9dRNkdxVkMDvOfBKOZTBs4r9fKSrX1GEt
	 MS5a4/YclhAvKLF4LB/a60mwBgU+D832In7LlMzhFAWinR9vvyfx2vLCkYb5dkFmGj
	 MkOKCq4PCrW3A==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH v2 0/4] landlock: serialize TSYNC without exec_update_lock
Date: Mon, 07 Dec 2026 15:09:33 +0100
Message-Id: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zXMSw7CMAxF0a1UHuOoBAgSW0EM8nFpaOWguPxUd
 e8kRQyv9XxmEMqRBE7NDJmeUWLiEnrTgO8tXwljKA261WarW4OvlAccLYcx+QEn+bDHoLv9Ibg
 dHY2F8nnP1MX3qp4vv5aHu5GfKlUXzgqhy5Z9X08VVX9UraiqE1iWL4eDPG2iAAAA
X-Change-ID: 20261206-work-landlock-tsync-d2f45db3e76a
To: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5598; i=brauner@kernel.org;
 h=from:subject:message-id; bh=d6nPfUltKRpKWlPVi8BQOkg+DFFFQakOBbhiCqrJq18=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFr4mtpeSXx8mLr5NROS2H+zVjoWeuHuutemJ7
 gLuXb0xNiuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxa+JgAKCRCOsFbVPuyx
 LYR/EACnIDNZZ7qK0BPgzyfIxtSrF6jGIy0N8SXr9FvrFad/ntZGLgIpRwiY5xQNxrDKmuqwnD0
 fGo0mw5gN1PbnAPsm4km98RbruPG4KxAwe9irZ4xnC1Y4jofr2jVdkq99UDsnaISkWB8byoF4wS
 asIMZ69hFK6eRClXwg2thGGDb+2Od85d5oOjvakaIH05aUzhceVrugc1nrNe+mG5XZ60Bd4HZ42
 bbjlPtYJBPoSQvom6ihM+v3Sw3O7Ovs/FlHTueVHRUarABHhjJkuQIoxSbbmyMel4CmIQplQBeH
 rrwgtglqkjnwOF9u04NJEXIcq16F4ncbPeqVSOFNQX2xu/IAcWhIPxBVvIslQHKXjASk1BHQMSL
 Qg24Zi0RRofY1v5+mITPdM8x6LpSVU3AQF9CGnBub82AdZFPAE1NX9uolWjs385imXMBc0D19WD
 pW5fqkCfUEXbWNppiUuBL2sEno6aYA8Stb9pbQSB6ZXPfNj+d/9rL11UvY1kSswwJpCUxz72sqC
 jS0XNu4hqR9IDIHCQ7h9fhtGJhWc0b5kmMMsWn5TITM6JbnyYIZMbdb/YGiQIfJyAAMTqm/8j7b
 wctxPmqQ7wONgxJ/428LWr/LjNyLrsY7k8cYzi7WbmvpxRF1HYEbeAN3R/83/B21jyGOSSQjEtk
 MaHFuUekX5RACUw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Landlock's TSYNC holds exec_update_lock for writing until every sibling
thread ran its task work. That can take forever and in the meantime
every reader of exec_update_lock blocks. The current implementation
is suboptimal and so is the other proposal as Linus pointed out.

So here's another option. The loser doesn't have to spin. TWA_SIGNAL
wakes TASK_INTERRUPTIBLE sleepers and signal_pending() reports
TIF_NOTIFY_SIGNAL. So the loser can sleep interruptibly and get kicked
out once to run the winner's task work and then go back to sleep until
the winner is done. That's no different from an execve() that gets
interrupted in prepare_bprm_creds().

The whole serialization mechanism doesn't need to be visible outside of
Landlock. The TSYNC operations in flight are tracked in a small
hashtable keyed by the signal_struct. The entry lives on the caller's
stack so there's nothing to allocate.

I started with the hashed waitqueue Linus suggested. It works but
thread groups that share a bucket walk each other's losers on every
wakeup. So the losers queue up on the operation itself and when it ends
the first one is handed the rest of the queue.

I looked at cred_guard_mutex as well. It works but ptrace_attach() takes
it. So strace -p and friends would wait for a TSYNC that may never
finish and a debugger that stopped one sibling before attaching to the
caller deadlocks. And seccomp takes it killably for its own TSYNC so a
sibling doing that would never run Landlock's task work. So no.

While looking at this I noticed that the siblings wait for the commit in
TASK_UNINTERRUPTIBLE. That trips the hung task detector as soon as a
sibling sits in vfork() for long enough. An interrupted caller that has
to wait for siblings that already dequeued their task work does the
same. I'm fixing both while at it. There's also a selftest with a
sibling in vfork().

So I've tested this with lockdep and KASAN kernels against
(1) mainline
(2) the other proposal
(3) a cred_guard_mutex variant

                                |    base     |    v3    | cred_guard_mutex |  This Series    |
--------------------------------|-------------|----------|------------------|-----------------|
 root's /proc/<pid>/stat,       |             |          |                  |                 |
 pidfd_getfd, process_vm_readv  | block 4.5 s | <=0.3 ms | <=0.3 ms         | <=0.3 ms        |
 during a 5 s TSYNC             |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 TSYNC while kcmp+userfaultfd   | spins, 2.7  | 0.1 ms   | 0.1 ms           | 0.1 ms          |
 holds the lock 3 s             | s CPU       |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 realtime loser, default fair   | ~950 ms     |          |                  |                 |
 server                         | spin per    | same     | sleeps           | sleeps          |
                                | round       |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 realtime loser, fair server    | livelock    | livelock | completes        | completes       |
 off                            |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 hung-task reports              | yes         | yes      | yes              | none            |
--------------------------------|-------------|----------|------------------|-----------------|
 debugger stopped a sibling,    | ok          | ok       | deadlock         | ok              |
 then attaches to the caller    |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 sibling already in seccomp     | ok          | ok       | deadlock 5/5     | ok              |
 TSYNC                          |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 5000 threads, 64 concurrent    | 42-45 s     | 46 s     | -                | 2.4 s           |
 callers                        |             |          |                  |                 |

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Changes in v2:
- Abort the whole operation when a sibling gets killed unless the
  calling thread already decided to commit.
- Queue losers on the operation itself instead of a hashed waitqueue.
- Close unused pipe ends in the selftest and handle vfork() failure.
- Link to v1: https://patch.msgid.link/20261206-hasst-kalium-vergolden-0c5b7efcf7bd@brauner

---
Christian Brauner (4):
      landlock: don't sleep uninterruptibly in the TSYNC task work
      landlock: wait for the TSYNC siblings in TASK_IDLE
      landlock: serialize TSYNC without exec_update_lock
      selftests/landlock: add a TSYNC test with a sibling in vfork()

 security/landlock/tsync.c                     | 186 +++++++++++++++++++++++---
 tools/testing/selftests/landlock/tsync_test.c | 110 +++++++++++++++
 2 files changed, 274 insertions(+), 22 deletions(-)
---
base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
change-id: 20261206-work-landlock-tsync-d2f45db3e76a

