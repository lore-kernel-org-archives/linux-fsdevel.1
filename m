Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614456;
	b=aEt/q6E9BjosAq/dsEinK+hcJFfvx4eV/nVBr4SldSxDPmK2SnrFYoMzjO7KC385/9Uo
	 71jzuRW5y2bL9XS2m2u/hwT4qEJ1yh29GU9HE/rNe+kHeCQVL6BstevGa2cXQMlCo2Agl
	 8BDL9D5a9l7yXhRfNzeE7h968Giq2oXDUGcrL71qzj2eTTXTcKaBPda/SFc+WTDWtXY6X
	 hreKmhAveltSuice3iJmykZ1TvuMN990043jepbWE5qHOuPRFcGHjNgtTTD1s+CEYndyz
	 TUjdulNyeiIAZDc1LPGfxBnRS5n9C9OGhuhUy2a8NIJ7+hNYYGu1kRw0Hesgn5hN0wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=+Cv7LrgB4o48kw0ARnS6fbe8hCCXY8rX54X1I8mUV/g=;
	b=KAOvKOLpowszf7nqqxJ0W+ImSuk29igmCo5klHVmpgOX+60yOGndwNh+A7BdxiqnlRF3
	 j0rX9SwffdBp3sOMDx6/KjaHG/eYb4H+UjfKJRVxzAspsyULk7cA3D7huUVaNsHs18FL3
	 BCAbVghZq0uhXE4iGBlzh438VhgxOJ7VdVrn2sMxrKRYILo2VyUaqIwbLoMucLKiovTIl
	 3DirN3UTjG1CzS8dCCdQjQXnLRxVtBfNyFPJVUStp96iiPIpDZSibqdNrBcRsFRqP7aS0
	 KZCa36MvH7v+PjZoMwsJ/RStwO+iDLlUd7XwyyvyyrcdxYr8jm3q4fHOsADrzjjuIgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDqYR+Mt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275AC6073A14;
	Fri, 18 Dec 2026 17:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDqYR+Mt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976D51F000DD;
	Fri, 18 Dec 2026 17:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614455;
	bh=+Cv7LrgB4o48kw0ARnS6fbe8hCCXY8rX54X1I8mUV/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mDqYR+MtMjSyWZnG6Fd6y9ewAr8+Qe6e4esRGXw4YCL/CftJMSRVQwkytGcatr6jh
	 ljGzAkWAVPeJDu3yNzYba4pRUEpRZHDUcS44kGScYHGaIvT8fDWULAo6rg4+vFvRkj
	 d5pHMVGcQcVD2An8M8/BnzWUrE8GOtbVqDdZ3eEyUEnda0QrjFZqx1jkJNfF8lFJxG
	 bH7mcIJQo4ePsc6Ba+q5VpSEdxDLOxcU9x745Y0mr9uDYSAGPudVkKSaMby9hx652k
	 +fybBkVMKxzXPykN2EZrCJuzMFVdnnRhS7ys0g3YpTZKgzj5hNeTIVcLS7h5unYvRQ
	 MWiHfBXtMLqIQ==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 20/21 for v7.5] vfs usercopy
Date: Fri, 18 Dec 2026 18:19:04 +0100
Message-ID: <20261218-vfs-7.5-rc1.usercopy-a0282fd64bf8@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2780; i=brauner@kernel.org; h=from:subject:message-id; bh=6vC4v/EKeRGwdKHY4R9QVm/YyulmahGFQJu8H1tDpnU=; b=kA0DAAoBjrBW1T7ssS0ByyZiAGslayygCOe/VUGkxu3xK5JCud7lWZSIpPJEOtRQM0RYc6Ti2 YkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJWssAAoJEI6wVtU+7LEtVEwQAOSY VGhzcmiiHkLSvIuwOMYBL3KfvnCK9qu3ERcy1xBRO7OFel1DGzWsyecc3vc6wczbN7xdBtXbUzD P/xw1vfOfmBRKiTRy5yocbCCb8/eTkz2j4UEDP/ykZ2M78X8MiOlp6yFvmnH923aYwnn6ji5Ou3 mLHSd01IVlvWXYQPqWmOCR7hHBnE4EoWyNGoAL5Q6+l4YPRCOhuItzNmjvcDBa12k/TJZ853qNQ BO/E6jBHVjtFfMJHMMSnyL1+6K0wEj0uusmLkToa5/eidKbZHoR0RlB+ngJMw+qXRUvg+Tg/vgp CRV070OsJwJFfvKEVgdlZXryuAfi9yrKoy0pMVRHri+Htqut56wY6DqqZ2Vm0uE/C2+jqAPUP+e nOuu7/8RueZYYehHS++uojpYNpRdZv85fYKPv4MmNX+Pi0OlVg3T7mZZWPuWwM/8ekxl3qQJGCq Cf7RUfnPYdUiVYoww1aG1JtqExe4yevmyUgWMRF28VjCs+mADKrUlOmxvITRPqAluHw1iNIP5IB oiINhfRyo2GQpLtUnlvHFgNG4/npsB2nS8iwvSzZGir/7xarHW3kq4OQyIp3e/X8Rzvw2Xtiqqz VT+AIYH0weQCdwsvTdn8GwI2fuUdn6B3qAnrREz684LfIhl8zzSgQ6vKGp7x2kwTjbPVw+oiP5K bAuhE
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains fixes for copying the memory of the crashed kernel in a
kdump capture kernel.

That memory may well have uncorrectable errors since that's often what
the first kernel died of. But a machine check in the copy that
/proc/vmcore does out of an old page panics the capture kernel on x86.
On book3s64 the same happens for splice(), sendfile() and
copy_file_range(). So there's no vmcore either. Breno has seen this
happen in production.

Add copy_oldmem_to_iter() which copies with _copy_mc_to_iter() and use
it on all architectures but s390. On x86_64 and book3s64 a machine check
in the copy now turns into a short copy and the read fails with -EFAULT.
The capture kernel keeps running. Everywhere else it's just
copy_to_iter() as before.

This also makes powerpc and sh check whether mapping the old page
worked before they copy from it.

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

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.usercopy

for you to fetch changes up to 77410b840ffee99ed7c0d36e722a655e155a0b99:

  Merge patch series "crash_dump: recover from machine checks in copy_oldmem_page()" (2026-11-16 09:30:24 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.usercopy

Please consider pulling these changes from the signed vfs-7.5-rc1.usercopy tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (5):
      powerpc/crash_dump: check ioremap_cache() in copy_oldmem_page()
      sh/crash_dump: check ioremap() in copy_oldmem_page()
      crash_dump: recover from a machine check in copy_oldmem_page()
      crash_dump: use copy_oldmem_to_iter() everywhere
      Merge patch series "crash_dump: recover from machine checks in copy_oldmem_page()"

 arch/arm/kernel/crash_dump.c       |  2 +-
 arch/arm64/kernel/crash_dump.c     |  2 +-
 arch/loongarch/kernel/crash_dump.c |  2 +-
 arch/mips/kernel/crash_dump.c      |  2 +-
 arch/powerpc/kernel/crash_dump.c   |  6 ++++--
 arch/riscv/kernel/crash_dump.c     |  2 +-
 arch/sh/kernel/crash_dump.c        |  5 ++++-
 arch/x86/kernel/crash_dump_32.c    |  2 +-
 arch/x86/kernel/crash_dump_64.c    |  2 +-
 include/linux/crash_dump.h         | 22 ++++++++++++++++++++++
 10 files changed, 37 insertions(+), 10 deletions(-)
