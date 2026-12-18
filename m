Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614448;
	b=D3pUcPbuyhyE5dKRQnhcHZpGlHttCQkXXCcP/6nJxStWTi6tI5HCWJKz4SBR0JCZ+xDs
	 TkPXIFfU9GVgBc2tC/7ttycn1BRk0SAciAXns7M9YbFiFsBhEnmR9yGUCmUyZsj9L1ObD
	 uDG3cUnYhVaheN66Ij0KwbWYHDoth8FbWbbRqvfkR8rYk3cOgzlFjGfkewGZpmsoih6IL
	 aIAPhEanT1+Y3pKbUZNymrIDem8uDn9UbYzeiDfE0PQxsKNKEkgyXDB+2fGKW4IPfJE88
	 YcCBsO7b+4Xoq7RKZi/O0AVDkVjOtGFaMavHBPbsMKgFFrv8L7VstGGHGK13ea4Fycg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=7XV+FPNa9UICjjdophu5SgLrrCWg5x7OuCnjo+V3gGU=;
	b=1oxc+g7aAY17EoYCCTM4u4qDL7pyMUAqwlzHyuNXPVAhJLDK82J5eEuaO470Js7iq3Za
	 ETSgv0BcBvOu202C0vjeyYBBfSjYSHDdm1+bE1/b/6GyzDDeY0bNxBZ9F0p283wRfzR+L
	 ARhZ5D5wqEONAZk85lihv4vOajQotE6zCnflWCC7SJvNVZ5EiqBGIx/gFmkUyA2ZilMXo
	 5I/5WZbkphtR7wgQITfJ7GONNaXgcVFG/Q60W6t0y5sZNafW3vmMuwZIvcGuFVsRdJ/N6
	 0VEnGuKAkkXQK/V+AjmhoDXeQxDx2L1lVJrZ28x8XQiN9NiYuWvRdKExQHvyWz3N5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvuU6kys;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D35C60A5BEB;
	Fri, 18 Dec 2026 17:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvuU6kys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A5A1F00AEB;
	Fri, 18 Dec 2026 17:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614447;
	bh=7XV+FPNa9UICjjdophu5SgLrrCWg5x7OuCnjo+V3gGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OvuU6kysJSnpZVNmsBnVxFZBkI/vMVLIGlQoGe4IEea0HbogsCN+J5PMnkDLn8hbT
	 /05Owe9F3WvLJu2XUmqABYBLZ7YgXm0ETt6Rf6HXvR4FMrweYWAqqFFU59w57imODq
	 VydLjW9vVWhirxuOZgeuncZivpUtZa8xB+k0tP1TIoatdMBF9skGim+h+9YI9GCH+A
	 61DaiCSXqqnvrJ/kocxCkBAsmK8xt9lFOeqVxGXfU4luvc0VLsoRQKFZDtIOlauFkc
	 ccn7ubPQWiytT7DRqch/9h7BjD0eYbibilhYX0Z5ysaGFjhonUL3BD9jU0HVpwnm3M
	 DGn+iQvrJkx5w==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 15/21 for v7.5] vfs omfs
Date: Fri, 18 Dec 2026 18:18:59 +0100
Message-ID: <20261218-vfs-7.5-rc1.omfs-1aa5cbe8ebac@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3754; i=brauner@kernel.org; h=from:subject:message-id; bh=dEGHydcwpBB0sO78Q/th+gcTwekTPkBfk4yb8isTmhI=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsjVRSdaqSwrHJSkRdR2J1UxkHdWDVDKxAAI 7F2hWck/ruJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrIwAKCRCOsFbVPuyx LS3iD/9/nTRDtuvNzPfWL/ze4H4tPHU5AetkEhaSt3E/r53Vc3EY03s3Qd9zdYTbk8QwIeF1UVm NtKndFwi1b19yIrYtOHxcO0j8FKqcCVLD9sPXNIkKRhQHMWCQL8tp6n6iJZt2XSUpq/7hsSdF1T NncaYpyxdLqN8H8AnIkBuHoNetd2ZpBmo28BdoyyIdhJaiSz3ogsQxIFzIz50YnOQHQ5ONvk0Lw 5qLKGmlbYhkJAGBlHs79XYtUJkVUqvjDdhnKv3yAK5qOwvHa5q9SLsX8Rn+lHKjPr2NYBfrAe/6 cREiXlBTHSw05m2fdF+bVunt4W+BC2CWBtQjCU6zz4rqOdtTkwUYmPSuDm9Qmy/9tDWqYP2Ju7W COl2enII0QufYmzx+SQLDYIFvIXw1Qh8ZkaZtrwxshxO7y8jIJwULVq+acXsr4WGgDU5UZNUhTP RYfDphiVO3q3VIcQEN1Aw8HhtVnIFmTMCxgBsuvknqtyq8GknLm+O4F3jiWw1EzhtyG56rIWnij cI7RkFEM3cFPTPog9gBORPj1xdWMnh/acV9qAf+1jrujMIZN02RgUX/2yPTNEiymd84N9SvFpd+ 2yoqmp1n5/wG4ioKtwq2NErecfJ6u+edWXQy4FWXxSA1j6a4hgqnqDE19itPtKJuF0UyaUqwkNH oIWm0gIaWv
 up9Yg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This removes the omfs filesystem. It only supports the on-disk format of
the Rio Karma music player and the ReplayTV DVR which are both long
gone. When Matthew reviewed a fix for omfs he suggested to remove the
filesystem instead of continuing to maintain it. Anyone who still needs
it can use an older kernel.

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

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.omfs

for you to fetch changes up to 6ddd4e187df39639fd8fc4101aae366c906164cd:

  Merge patch "omfs: remove the filesystem" (2026-11-06 10:26:25 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.omfs

Please consider pulling these changes from the signed vfs-7.5-rc1.omfs tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (1):
      Merge patch "omfs: remove the filesystem"

Hungyu Lin (1):
      omfs: remove the filesystem

 Documentation/filesystems/index.rst                |   1 -
 Documentation/filesystems/omfs.rst                 | 112 ----
 MAINTAINERS                                        |   7 -
 arch/m68k/configs/amiga_defconfig                  |   1 -
 arch/m68k/configs/apollo_defconfig                 |   1 -
 arch/m68k/configs/atari_defconfig                  |   1 -
 arch/m68k/configs/bvme6000_defconfig               |   1 -
 arch/m68k/configs/hp300_defconfig                  |   1 -
 arch/m68k/configs/mac_defconfig                    |   1 -
 arch/m68k/configs/multi_defconfig                  |   1 -
 arch/m68k/configs/mvme147_defconfig                |   1 -
 arch/m68k/configs/mvme16x_defconfig                |   1 -
 arch/m68k/configs/q40_defconfig                    |   1 -
 arch/m68k/configs/sun3_defconfig                   |   1 -
 arch/m68k/configs/sun3x_defconfig                  |   1 -
 arch/mips/configs/fuloong2e_defconfig              |   1 -
 arch/mips/configs/ip22_defconfig                   |   1 -
 arch/mips/configs/ip27_defconfig                   |   1 -
 arch/mips/configs/ip30_defconfig                   |   1 -
 arch/powerpc/configs/ppc6xx_defconfig              |   1 -
 fs/Kconfig                                         |   1 -
 fs/Makefile                                        |   1 -
 fs/omfs/Kconfig                                    |  15 -
 fs/omfs/Makefile                                   |   5 -
 fs/omfs/bitmap.c                                   | 194 ------
 fs/omfs/dir.c                                      | 461 --------------
 fs/omfs/file.c                                     | 380 ------------
 fs/omfs/inode.c                                    | 664 ---------------------
 fs/omfs/omfs.h                                     |  69 ---
 fs/omfs/omfs_fs.h                                  |  83 ---
 .../filesystems/statmount/statmount_test.c         |   2 +-
 31 files changed, 1 insertion(+), 2011 deletions(-)
 delete mode 100644 Documentation/filesystems/omfs.rst
 delete mode 100644 fs/omfs/Kconfig
 delete mode 100644 fs/omfs/Makefile
 delete mode 100644 fs/omfs/bitmap.c
 delete mode 100644 fs/omfs/dir.c
 delete mode 100644 fs/omfs/file.c
 delete mode 100644 fs/omfs/inode.c
 delete mode 100644 fs/omfs/omfs.h
 delete mode 100644 fs/omfs/omfs_fs.h
