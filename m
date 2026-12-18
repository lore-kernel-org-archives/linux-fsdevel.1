Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614435;
	b=nDP0Z+2gbu63spCQqE4USF7ham2mz2LhJ89QB00S7sTq8sdmGuWfh3c+qrplPNtQhqF1
	 GUe1lEGLDHzteluZJuKrSrADCgTcqLGiNbHYW5XHc4/8hVhbm5BhrIy1JC08Pvf4YXke2
	 JekWfAwaBY7ykr6QFzxCUTXWJ+2/OngRmHTK609XZTo7GSqnVRXXV970bYmowL5rSFftd
	 +6yOMtT7h3zyn8GwXwEhVZD5vIilo044qhpx478e0ZkhKEpI9WiyvZgJSkgXfCc6hxtG6
	 i9vRNapeoQ40dtuCzGdTowwPomPWabFHEjnNstoVcsY32axQayNDF1l4C2Qy3ktP2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=rTDs8OQ9eZ+wo8AoyO7e7JItUA0Z2Psiu7CQUdPLz6g=;
	b=EpAztP6OoAXx0qSYnphPdcJAPfWUhuITFQ9pzAmNEPTx0wWuB8TBhOdMefpNoFi36Ym6
	 LNqkqTI4B9GPzdu9sNR42Rk8pqCvBl9bhsSDMF73HAP3uZc1Zv2I+ZBt265bI6LGxGBUY
	 qq1e/9k8x713aQ7uHNsZ3m1mYcfFNr9oeO+U2viru/5Hrny9+KQuiJkx9hErUjNVfpOe1
	 YjL7/vshURkg/ddR1nhOyKAn3KXr5u2Pbj3Th6baWQPZC7oZ0deaJ+p98i727fkKOASd+
	 8p8fR2Vnz3ljvyoQNT2kM96FX8U6QSVEFetQiyYMD3nLo2PNWdBhqiboGzhOXwdN9kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdKhC3mI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C81606A69A;
	Fri, 18 Dec 2026 17:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdKhC3mI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9D0D1F008B0;
	Fri, 18 Dec 2026 17:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614434;
	bh=rTDs8OQ9eZ+wo8AoyO7e7JItUA0Z2Psiu7CQUdPLz6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BdKhC3mIxEWfCDZP4mMWq6YAOQse5xtEC440KZXzEHX7bw5bNaiIvmQ1gR3QEBJdj
	 xZduSJggNO3teLwUQ/cbsrR2fBipY7WIbDsl/MaJLGzGx0fc48oCLQPyiIXKjxh/vt
	 O9MhPnUwE80dSspWADVALej6+VIcT1tmDjLsuJ5HmttJIQA/ZWJp3bxbvNoqxRz6V0
	 WV6QXmjTEhcUF/GwrSw/c7J7cBUN5u3OGyG32OE68Si3GqKdMQIGfbZqEkhYdpKe7O
	 9JwMC6iBITt0p1/He0pTiTHuhfroLW/j2KsOKbRcTPSsf2ZjdzoZpT5A0vuWUWgsw3
	 Kmoh0ElmCacvg==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 07/21 for v7.5] vfs fat
Date: Fri, 18 Dec 2026 18:18:51 +0100
Message-ID: <20261218-vfs-7.5-rc1.fat-47e42ec67013@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3785; i=brauner@kernel.org; h=from:subject:message-id; bh=SVI0Lptq8LKDA3WGiuvxui0y1He9n2xn+NFsPE8f1Ho=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsV2Y1kmva4o1DFOc6OTodEPzRtJKB51vn46 Ov0h76F+a6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrFQAKCRCOsFbVPuyx LX81EADk4WYK8stpz3OXyeY2V0iXgzzhNYzlEVAa8FGNtl4h/d2cgKSQ5/dDFIVwButYeylIzsl n+9fT0xNQfSoibuT7aahWCZtFoWh8/CGol89CsA5O265UzxK167F/IwodoEiVm5F+zISXSsMfdB LtKTiDsvEWfknBGcrdYnRbqmf9Vkzd4wMYSHvq7rX+CXg3DYLS6SMear4q2O15Io08la5kX/1Ct 29/2hJJqlnW5WLwAkksHSQGXQDWAPrkTQjvRy/KM+Z/9x0ujGKG1GHFODdjXWyWQjdBaPctMOaI c6TTsmeyDjoRLgkvXfLHZQeMKW7/7CpwEUeoPyP4ptLz+tL8L2vKGpjUSSKi+FeMW6ttuhg1O/6 NcgP8NGjBjzIEzb2nwOY3diThu58RVkn8iFiNUnnzPD7O9ef9P6NlsD7zx7QtvGbdKkd/pftu7b i8bF4ks9MKjp6/PoeOTbBbY+VzZZCdt1LDXxIOMkGC9poJKJcgB+0c2CFX6Bp+bMrJCQ/LIlf06 AUh/jh8SNpXyUqGhyKJ/n84KbV+Br0Qr+6WMqv8MAKMGof3vpN3V9z2gvDTc6vQIseAMIiI9bRI 83fBlbAk4qUFkHqPv2A7UQwGFWVk4z1zHWJgIJNOOkTdjtvg8FwYBZFJ1yCtTDuZe/tJgbOt2Oh D1ySKkG3on
 51cag==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This adds support for O_TMPFILE to vfat and msdos.

Currently, an O_TMPFILE open on FAT fails with EOPNOTSUPP and userspace
falls back to creating a named temporary file and renaming it into
place. For example, systemd's bootctl does that when it writes
loader.conf, entries.srel and the boot loader binaries to the ESP.

FAT can already deal with a file that is open but has no directory
entry. When an open file is unlinked i_pos is reset to 0. Writing the
inode then does nothing, the data still goes to the file's cluster chain
and the clusters are freed when the inode is evicted. An O_TMPFILE is
simply a file that is in that state right from the start.

The tricky part is linkat(). FAT has no hard links so vfat and msdos
don't implement ->link() and link(2) fails with EPERM. But we can't just
add ->tmpfile() as that would be a regression. systemd only falls back
to a named temporary file if the O_TMPFILE open fails. If the open
succeeds it calls linkat() and doesn't fall back if that fails. So vfat
and msdos gain a ->link() method that only gives an O_TMPFILE its first
name and fails with EPERM for everything else.

If the system crashes while an O_TMPFILE is open its clusters stay
allocated but no directory entry refers to them. That's the same as for
an open file that was unlinked and fsck.fat finds them as lost clusters.
ext2, minix and udf implement O_TMPFILE without orphan handling as well.

There are selftests for vfat and for msdos with the dots mount option.

This also contains a fix from OGAWA Hirofumi to set ATTR_HIDDEN before
attaching the inode when msdos links or renames a file. Otherwise an
inode that is already dirty could be written without it.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.fat

for you to fetch changes up to 1a7432002c2c1cc5bcc1e03af1b2f3d28c5992de:

  fat: Fix write the inode without applying ATTR_HIDDEN (2026-12-11 14:48:18 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.fat

Please consider pulling these changes from the signed vfs-7.5-rc1.fat tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (7):
      fat: add fat_new_inode()
      fat: add msdos_format_new_name()
      fat: add fat_tmpfile()
      fat: support O_TMPFILE on vfat
      fat: support O_TMPFILE on msdos
      selftests/filesystems: add FAT O_TMPFILE tests
      Merge patch series "fat: support O_TMPFILE"

OGAWA Hirofumi (1):
      fat: Fix write the inode without applying ATTR_HIDDEN

 fs/fat/fat.h                                       |   2 +
 fs/fat/inode.c                                     |  58 +++-
 fs/fat/namei_msdos.c                               | 105 +++++--
 fs/fat/namei_vfat.c                                |  47 +++
 tools/testing/selftests/filesystems/fat/.gitignore |   1 +
 tools/testing/selftests/filesystems/fat/Makefile   |   2 +-
 tools/testing/selftests/filesystems/fat/config     |   1 +
 .../selftests/filesystems/fat/run_fat_tests.sh     |  41 +++
 tools/testing/selftests/filesystems/fat/tmpfile.c  | 324 +++++++++++++++++++++
 9 files changed, 548 insertions(+), 33 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/fat/tmpfile.c
