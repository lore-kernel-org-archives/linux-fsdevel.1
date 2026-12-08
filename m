Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731493;
	b=i325kvP214MUSz7Bx3HK48ePZwOs3t/4Vbmp89EyzO0pt90KhC34weXc2fZHXQrQmS4F
	 rfolG6AC+klRpD3Pg29zhHppc8s9v74FjY0o/yNRcg84h0Hqi3+kZt3enkfiFn42VOhHa
	 Em1nzCpjE2lHGbiMtifY9q9X0MbvhiUuvkMkS2VLIpqY62xyoo1VTmgeLi14PsLJ6ZMp8
	 KZe74Ls8IqIWSgWlBB6PdQ2+J5Ge8ksviOPapvEsr3sT82RiL3lvrbEkcXCbqeTkoQSNL
	 DwWJoV4IhBiEHmLqxj0XL8VDkbw854PpJwQ1vaFlwMjedNv+BoMNrwhxC4sEqHihmkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731493;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yiP7/p2c+Dau8noSD8O11GNpl3L+fp7Qp+qJr3oMiPg=;
	b=4UmAOivxr7/VDtQcMWGzL+DjlJIhOGHto2J3ku69hhQ+zsZc3c696C1Ih3/jYqroY9jK
	 JEJktk1BlVStibQr+6H12uJpWN+AQzQ0T9opqQ69J2UwXRmavYHVEmmpioP0YflRbm+Dm
	 Nr1YV54x0Tf2MJrdOPWnAj060uEpzkUxpFfR8i1n2F49+0RZtvfggqE7pd3mgcbXY2Y52
	 ++O29bRRxc0sg3smif7jFPA52OwN2yGR1rRkCV5G1yy8/RTKDIZPCcNtAWRL6417RfQgM
	 ANpDlKWa78Jo+FCY264HO4TRFZeoAlR0me2dC73UdOMTDAYNiqWuvkzudj0+RZb+GgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IeWhl4/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DD4606A31D;
	Tue,  8 Dec 2026 12:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeWhl4/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7391F0092B;
	Tue,  8 Dec 2026 12:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731492;
	bh=yiP7/p2c+Dau8noSD8O11GNpl3L+fp7Qp+qJr3oMiPg=;
	h=From:Subject:Date:To:Cc;
	b=IeWhl4/YE74PWN72hTIJfKJH+rx4JjahYQ/SPhxUU2hE7ERWg2CsmGLPj8qSuVFcm
	 zdxKwZWT1JkibqpTlqH/tcFflYKeHDSfx9q+c0iFDLHiB1CRk6b7ooAkIjLfSNHoTX
	 kMZMveE9yQs5ZTT5sL8ScSbYnWUHKJWE1JhoadiTwePJGCzt/76dlHb/X3NEtGZeIB
	 X5yoq/Hn98wzMgU7dTDzSAR+2eNEEvligShiZXx4zxBsoUApR2O/w7gcj/+n6TEG00
	 sXWDW+YwCTuS8r/j+6WjPhdGGA5qE9V3/2Lq9ktPH2HsBRUD9hnOATu/Qq+0vMbjrx
	 H0qOnOFzbvIpA==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH v3 0/4] landlock: serialize TSYNC without exec_update_lock
Date: Tue, 08 Dec 2026 13:04:26 +0100
Message-Id: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22OzQ6CMBAGX4X07BIsWtCT72E49GeBCmnNFlFCe
 HcphpvH2Xw7mZkFJIuBXZOZEY42WO9WyA8J0610DYI1KzOecXHkmYC3pw566UzvdQdDmJwGw+v
 T2agcCyHZ+vkkrO1ns96rH4eXeqAeoioulAwIiqTTbTxFabpL002axkmctjYMnqatcORRuccUf
 2NGDhno8iiVEheRl+WtQ3LYp54aVi3L8gVHDyHK9AAAAA==
X-Change-ID: 20261206-work-landlock-tsync-d2f45db3e76a
To: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, 
 Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6056; i=brauner@kernel.org;
 h=from:subject:message-id; bh=PzrLSz4+K/JTykBOWWZy1BKHNNsq0zKhNK7USyHCYS4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrF/JY88xSubB7GGZeC2I7aVEAFIqt/RE/Jn8of
 OEqC0jRLpqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxfyWAAKCRCOsFbVPuyx
 LV6dD/4wIadq3knLfhr8WNTK9p4x9gECXSkGLX6exCokt/h1Ng1d2DxtqGmvJwpP313QJymKY/U
 wiGnJ9L3K2XwtpG7Udt+Womx1Q/HdjCi97Z1Kx3vkZeFSXeIFwPVOL6zowv4rk+oP3zGeWqT1AS
 oToXUUJ5ucfePrn6qgZ8dJuaB5MN+gMGRu2q8Zn9vAqk5xI17ozz73o9BvMxHYbnGA+JJnAwYZ9
 0xMmiQL9c/jvnLyRoK1TFisLbNNlrAyGaZ9HeV5mOMb7EPQVu48+aAH4As3rkkx8aqITILBNot8
 QlPrqAfOP64Z1bh1l1PYRvlU1j9rh0wnzZwH65PTtu7fk0d7Tb9lFxbVAn+TIxVtOUzHrfUy7AB
 v0BUMZEY8nUUir3R0SGXAn5Ivr7Uo6TzVzRPuAXAgqkIKSWZR4E09XlInA1xP8ccEriv65RxMVE
 g7QzKy+NaYwqFnfSxAFtINIlSlxC5Jmf5aqvcwWTlpy5uTUOMvB0zrCWY8INEWZ42cnNc3sEBcm
 x3D7Yfn4vHQplzcf3VfJpUYz1hiOONJ+tVEV5whUF//B4DLqRUJVbYJwBfB+xKMBaW6x/LoBPAQ
 PtAl5NBL/o8fvTEMjEu7hCLBoR0KN/9v4zR/fjieNU19BtqVlWzya2BkHZX1xh6OmTz1C9GAJ1N
 ZN/GHctEOFIwyuA==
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
Changes in v3:
- Let the siblings wait in TASK_IDLE instead of killably and drop the
  commit decision word (Mickaël).
- Initialize the bucket locks at boot so they share one lockdep class.
- Pick up Lee's Tested-by for patches 2-4 (patch 1 changed).
- Link to v2: https://patch.msgid.link/20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org

Changes in v2:
- Abort the whole operation when a sibling gets killed unless the
  calling thread already decided to commit.
- Queue losers on the operation itself instead of a hashed waitqueue.
- Close unused pipe ends in the selftest and handle vfork() failure.
- Link to v1: https://patch.msgid.link/20261206-hasst-kalium-vergolden-0c5b7efcf7bd@brauner

---
Christian Brauner (4):
      landlock: use TASK_IDLE in the TSYNC task work
      landlock: wait for the TSYNC siblings in TASK_IDLE
      landlock: serialize TSYNC without exec_update_lock
      selftests/landlock: add a TSYNC test with a sibling in vfork()

 security/landlock/setup.c                     |   2 +
 security/landlock/tsync.c                     | 152 ++++++++++++++++++++++++--
 security/landlock/tsync.h                     |   3 +
 tools/testing/selftests/landlock/tsync_test.c | 110 +++++++++++++++++++
 4 files changed, 259 insertions(+), 8 deletions(-)
---
base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
change-id: 20261206-work-landlock-tsync-d2f45db3e76a

