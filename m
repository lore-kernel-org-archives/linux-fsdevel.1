Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614427;
	b=SGtujbmylHoVU82AIBS0KLitm9fPAJqnz9XetGrQVb7GIy9uihW8zvm1DLSZM2Yf5AVn
	 42T5+6zIECeJCCbWD99YnnD5brZlpWxk87rD4Zjn207tC3n6e+2FuQ3q90Czh7cbmIcyE
	 oEN8qNWd97jh9KHWakxluId1c56fgYDV53UhwSMiSRZe/sM1DLIvxo/VfhR+l0QyBjZPo
	 432ZGMKHSEBmbcFJb4BLElFmdFzMonHfHkWBVuJNKA18wWB+zYNJogpE2NdE2oht+I4K7
	 +ZlkKg3fEXddnPd0/iEBhmPennua/O6PV2cYCE+/TIaKusJU2z9UQdhJPBLm7AwYTiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=9RPaYrWI4VnHyfYNgFIsb8yVHizOXk9TRkO8fZls1RU=;
	b=f2syAB7hzzJ8u8DWBz39q5S5QdqXyOG5z1GZevJ6WqdJUdL5u2cDo9i0M1RLT6m8PCMV
	 +XDU6sVNAjbmEkAp/fPxuPuFGADQzwUnfb1+uB9i/tMdeBO3cSnB0S6Pz6mekKj+LdFp4
	 YP1Qnm1sPH4ZinTudbCSoIxi8JI0Xq/0Fp1V2M8zVlOMoOsxWYBQ1CrP64mSfNfAJNGOO
	 QTBUo5/OsAHCKHKn+7D5vGEPY2+GCdpdoZb4IF2WwVTmHk4oPArRKpVCUlwWvlpBgu5a9
	 +0dx/YGNDL1nxLmkIW02JFw9P+fmGDVM/M05aKTuRPeZRG6iN3whj6DMuTNxf0XwjoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKzIdfvO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D95B606A691;
	Fri, 18 Dec 2026 17:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKzIdfvO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C46BD1F000DE;
	Fri, 18 Dec 2026 17:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614426;
	bh=9RPaYrWI4VnHyfYNgFIsb8yVHizOXk9TRkO8fZls1RU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BKzIdfvOujtW9e1Nx9/fTz/dUdkczuUfTZ8a2BHyjadCcwOgjbvPBoLfXhGYluJkK
	 PRHlTRsDz9e7eovzWXGXLtrJNsNBkJ3zGR2/Ogqoicw70frHM9Vy8AIabuyW8NDUGo
	 9h7XuNhOfL8PJT5e5x3Z02MgQoOebw2eGYl/yvD52QC7d0OAOf5K+53QBN6tGJbQkU
	 ZNDrw0WZ+BE8yL0XnX+36UFgyp3QFBWw/WJ9cwELPsTLpHlHTQzSl6PVQb4ZWtydc3
	 DVqrZzMzjzchlBbduHPlvar5nHYzZMlc7jkUnxI6C2lYP92evaeMwoOBX0LI6DOyJA
	 6VUaZDmnvm4qA==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 02/21 for v7.5] kernel signal
Date: Fri, 18 Dec 2026 18:18:46 +0100
Message-ID: <20261218-kernel-7.5-rc1.signal-14f1ba743464@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2389; i=brauner@kernel.org; h=from:subject:message-id; bh=32dG63trqvNrCYexfrNahG5D3JxJdkaSmR6t7xY6doI=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsMCKYI8L/YPnQ22khkExhNSXdZoLOpxSmyO E0ZT7IKzCKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrDAAKCRCOsFbVPuyx LdciEAC0O3alTVxKQevSpF3Rfbqphz/xHRcaT7fYKmc1Vau4pVhmmEpTUAZrPl8xoS43uw2xj37 4UkajgrsySqEsolCEHAaTbuBpv/5vMSedq0CFxsX/BSWBqP1ZYk3d8g281YbtzIVij06ClyxuUt ASS69uj5MFAc/uSivXaWYK1/RZ8+Cf0Hx9Lay6pb1noRCcp3FLLiUydUmfnqYFJL5AeEwgYKi4q KWv2hKv8+heujBiG25iniRRijW31UThFLmAOnMzcBOR0xHKKdlzYZhHl73aDj+9WV1nJ0HVawHa HhLnHvSbKx3Ba4xHUXg05zRsN758f7x20bOBZRrrRrlfbWbTvaXZTLrrCbfqeC46+zlve2nSd5a bYo9uSSLjZzsej5uI62Pd0HVA5Vnh3vnb2NI6nj//1lN3IMmPv1upY77d5TmxisOIWAhbKU/DqO +hK8exYql+ULU8ZLCwtVvJZXiRVScb92vgOJN6xvMlfUzrlvc+RGt02zf4zU+RpJDRWUmNUw+RX m/s7zY++nst3gGOwoTMkyQGZjNs0rWpFrmtf9Mb5nBaRVLNG2KwoUjwnJoUQ4/pBI1sbi5VWOn/ sG0NrZBde3w0CcT4Ig7f08QyAjY+GIQvrsurAleUK16UCihLtz+DnhVdB4QOlHBmD1MxK/aly+a SNqM8i+e3P
 l3m7Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains a few changes from Oleg to make next_thread() safe
during a multi-threaded exec.

next_thread() assumes that the thread-group leader is always the first
entry on signal->thread_head. During a multi-threaded exec that isn't
necessarily true and so while_each_thread() and for_other_threads() can
loop forever even with sighand->siglock held. Make next_thread() use the
new list_next_entry_circular_rcu() helper instead. The cgroup code is
switched to for_each_thread() as ->thread_head can be empty there if the
leader has already been reaped.

With this the workaround in complete_signal() from commit bcf94025ade6
("signal: fix lockup in complete_signal() racing with mt exec") isn't
needed anymore and is reverted. That workaround only went in with
v7.4-rc6 which is why this is based on it.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/kernel-7.5-rc1.signal

for you to fetch changes up to 7dfd6579f17ff0cc37abc0b773bd85835c6116a8:

  Merge patch series "signal: fix next_thread() during mt-exec" (2026-12-16 00:12:33 +0100)

----------------------------------------------------------------
kernel-7.5-rc1.signal

Please consider pulling these changes from the signed kernel-7.5-rc1.signal tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (1):
      Merge patch series "signal: fix next_thread() during mt-exec"

Oleg Nesterov (3):
      rculist: introduce list_next_entry_circular_rcu()
      change next_thread() to use list_next_entry_circular_rcu()
      Revert "signal: fix lockup in complete_signal() racing with mt exec"

 include/linux/rculist.h      | 22 ++++++++++++++++++++++
 include/linux/sched/signal.h | 10 +++++-----
 kernel/cgroup/cgroup.c       | 24 ++++++++++++------------
 kernel/signal.c              |  3 +--
 4 files changed, 40 insertions(+), 19 deletions(-)
