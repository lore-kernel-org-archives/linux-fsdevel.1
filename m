Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614432;
	b=egQfCvfMtd96HBn38MPImXB0FDN/YuRVyuwUGVosulTyGiRDOSoeA+JAK1JsfjiYAbDc
	 tO7pmTQ3Dd4axjbcqVsT14zUEvKeeapaow5g791M3m+lvGf6Z9/qplhFOvuP0X+YreXKE
	 30v/2lYC3RjEqYmtfKuiy75woMOtY6kgvcFDyKUykRZf8c2ekmqoe0v3L45DWEPCF9JNA
	 S1kj2YehDl2fHioADMrP4V8tjKvBHBaVKx+nRo9EDElq+b34yJgG8B0p+PEo0KqrjQkB9
	 Q5wqb44TvN76xGbXE0FTan5zD/66HSx33KU2DfssaccsYm/HILhNvoUW//GAY3Qoq8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=LnYJEA4xyiJhdKHpxa1VFb1sK08OtQZfCmaIc/5QxIg=;
	b=ZxCHpQ3++CDLziVzY5oskiHkoNR11xHdcB7AfPxWhcxheRoJx8vcorh34/K7QlaHluGk
	 DzM8ux4/1xAmABK4H44TyEQQR3Mia05KJUOrapM1OMFkG1Bd2NtmG9jnNwrgnNxE2B4Jz
	 P0bCI+ggT+lMWU+zC5pfJRJxXtrg+irPRkOF045AiJyI6vgkwj5cOydtFe4mJXi8iHkqm
	 6eOKBWOhbJxDyoOjUYMwesBHhABH+YY8EtVs6hjZ8ib04LNzB8TZBIEI0BANR35EXcJ3U
	 KUMWGP9xzhKonHq5HSSiPzfnrctjudnByXrS6i5NOiN7xEknx18bvwjJcTl76wvx/Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcHDYFmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A9C606A684;
	Fri, 18 Dec 2026 17:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcHDYFmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA081F00AEE;
	Fri, 18 Dec 2026 17:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614431;
	bh=LnYJEA4xyiJhdKHpxa1VFb1sK08OtQZfCmaIc/5QxIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kcHDYFmjdV5Be/OW/UgvDlTTKilh693/oO6KK+hR2VHr+bz0gXwDat3anLwDAcRcG
	 EgJS8BO62BUmJqYoIA1uBYn2JWNrtFcwRF3flLJnw8c4ZAsQmVt3F6q/g+IWvputS5
	 +//mLkeCaXJLvhm136OgzGpUVJ65gpRP9g4uMcpAQw+IBtNeTcd1/4Ng1b/aPnn25M
	 lchr2kA447uC+/rcXvMqYi+LNKv48TupAUimSJqu4rsId+FJB4toN31B1j0Zv4n7ne
	 IAnzq1OSQ1p1Ean/lXCubZ+LuVJ1e1s8mS8W8pMZ62elY24o1x3JDjW3/M1GVAw8UX
	 5jtnL1FaxX2Hg==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 05/21 for v7.5] vfs directory
Date: Fri, 18 Dec 2026 18:18:49 +0100
Message-ID: <20261218-vfs-7.5-rc1.directory-61b716f14e19@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6203; i=brauner@kernel.org; h=from:subject:message-id; bh=1pz36txvvieIWXN/d/i7rgXGgbl6vNWWziOajBmh0Ic=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsRM3z+mxvS5xu5svzjTnLn/w8JARguRnDXk 7WQ1JYGp0yJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrEQAKCRCOsFbVPuyx LUmSEACjqP14v4sqHaphR7UO6ppqaQoQWEKKAVRj0d2YgWcOc5V/pELEHzF+FTe0RIsVeKdSZlH LsldpZj/MqSfG0KLWYDRq4lsMR0cn+2hzZqNQeqQEea2MM2coNL6bHNOr9tljpSYA0li9rjrVXV tx5RLJJGNicvphrWgDK3k9B3SBLuHPS3v6cOqzhSAk8VKsqgYzOx+7uB0UqLTjcTlieMgptOLYz rkHelpQTIxAwbPIOL8Y8unsLJS1jtOOCxDLejqltIYvya9iE04bOjJVULUqR09BVDL6nEiEOmQ7 h8+NtDXRsJJ1YqhTdS61NMBXzBqMEkkExAtlCyJt9NagZ5eaQ2IZ+EmWp/MLrJUg5ooKlJ7t/87 594s3ZsMtizo5dN3DYWpQFuNJ1KzBpbFsi2IMEeDsg1YRwqoJ6Z3goCstE9wc2DXFd5EqbfqYsb Mq0a3K2YryZ4Ac4lVP46/xhYzHBI2OJRe/uJlL85oZnmPfJX+4VAc6KL2MN2TruSmoRDRv8w3L7 sXQaaCHTy7ZPRzqtYYPiF6ntTrTXbk1eOFR75jqoWk1vD6VrQvRhJ0MkDmwwUu1+Pn0aGvipOGt dwZhwgT+WEhzAy6B1wut6y7/n+RUFBEI8hWz3YxJfcqpufaAW28i7J7vdu/kM8lfQQjqV1PIITt Z3qMrGIUtl
 ruyww==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This adds suppor for creating a directory and opening it in one go.

Currently, there's no way to create and open a directory without
racing. For regular files we have O_CREAT which creates the file and
returns a file descriptor for it. But a directory has to be created
with mkdir() first and then opened to adjust its permissions,
ownership, timestamps, extended attributes and so on. In between it
might be replaced by something else and we have seen such attacks.

The caller can fstat() what it opened to verify that it has the
expected type, owner and mode. But that's easy to get wrong and it
can't tell who created the directory. A directory that another process
with the same credentials created looks exactly like one the caller
created itself.

O_CREAT | O_DIRECTORY must be combined with O_EXCL, otherwise open*(2)
fails with EINVAL. Just like with O_CREAT | O_EXCL a trailing symlink
isn't followed and any existing entry results in EEXIST.

Filesystems that can't support it raise SB_I_NO_ATOMIC_MKDIR and the
open fails with EOPNOTSUPP before doing any lookup. These are the
->atomic_open() filesystems as they can't create directories without
protocol extensions and tracefs whose ->mkdir() drops the parent's
i_rwsem. ecryptfs and apparmorfs are blocked for now as well. All other
filesystems must now return from ->mkdir() with a positive dentry as
documented in porting.rst.

Note that this is based on two commits that are in the kernfs pull
request as well: the kernfs_iop_mkdir() change and a fix for kernfs
losing IN_DELETE_SELF for the files of a cgroup that was removed while
someone looked up its files.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

[1]: https://lore.kernel.org/linux-next/awBbd8nN6VxxArGV@sirena.org.uk
     https://lore.kernel.org/linux-next/aw2P55vpAJtWiLEB@sirena.org.uk

This conflicts with mainline. Both take the same s_iflags bit. SB_I_MULTIROOT
keeps 0x00010000 and SB_I_NO_ATOMIC_MKDIR moves to 0x00020000:

diff --cc include/linux/fs/super_types.h
--- a/include/linux/fs/super_types.h
+++ b/include/linux/fs/super_types.h
@@@ -359,6 -359,6 +359,7 @@@ struct super_block
  #define SB_I_NOIDMAP	0x00002000	/* No idmapped mounts on this superblock */
  #define SB_I_ALLOW_HSM	0x00004000	/* Allow HSM events on this superblock */
  #define SB_I_NO_DATA_INTEGRITY	0x00008000 /* fs cannot guarantee data persistence on sync */
 -#define SB_I_NO_ATOMIC_MKDIR	0x00010000 /* no O_CREAT|O_DIRECTORY on this fs */
 +#define SB_I_MULTIROOT	0x00010000	/* Multiple roots to the dentry tree */
++#define SB_I_NO_ATOMIC_MKDIR	0x00020000 /* no O_CREAT|O_DIRECTORY on this fs */

  #endif /* _LINUX_FS_SUPER_TYPES_H */

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.directory

for you to fetch changes up to 25a9936f719a3f46ed4de9fce26446c77402958a:

  selftests/filesystems: test O_DIRECTORY opens with write access (2026-12-11 19:20:07 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.directory

Please consider pulling these changes from the signed vfs-7.5-rc1.directory tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (4):
      kernfs: clear i_nlink before deactivating removed nodes
      Merge patch series "vfs: add O_CREAT|O_DIRECTORY to open*(2)"
      vfs: return EINVAL for O_DIRECTORY opens with write access
      selftests/filesystems: test O_DIRECTORY opens with write access

Jori Koolstra (11):
      kernfs: instantiate the dentry in kernfs_iop_mkdir()
      fs/namei.c: use trailing_slashes()
      vfs: prepare vfs_creat|mkdir_no_perm for reuse in lookup_open()
      vfs: lookup_open(): move setting FMODE_CREATED down
      vfs: lookup_open(): use vfs_create_no_perm()
      vfs: lookup_open(): lock the parent as I_MUTEX_PARENT
      vfs: short-circuit MAY_WRITE access for O_DIRECTORY opens
      vfs: add O_CREAT|O_DIRECTORY to open*(2)
      vfs: use finish_lookup() helper in __lookup_slow() and lookup_open()
      vfs: change ->create/->mkdir operations unavailable errno
      selftest: add tests for open*(O_CREAT|O_DIRECTORY)

Sasha Levin (1):
      selftests/filesystems: include <fcntl.h> in wrappers.h

 Documentation/filesystems/porting.rst              |  13 +
 fs/9p/vfs_super.c                                  |   1 +
 fs/ceph/super.c                                    |   1 +
 fs/ecryptfs/main.c                                 |   1 +
 fs/fuse/inode.c                                    |   1 +
 fs/gfs2/ops_fstype.c                               |   1 +
 fs/kernfs/dir.c                                    |  63 +++-
 fs/kernfs/inode.c                                  |  41 +++
 fs/kernfs/kernfs-internal.h                        |   3 +
 fs/namei.c                                         | 260 +++++++++-----
 fs/nfs/super.c                                     |   1 +
 fs/open.c                                          |  42 ++-
 fs/smb/client/cifsfs.c                             |   1 +
 fs/tracefs/inode.c                                 |   1 +
 fs/vboxsf/super.c                                  |   1 +
 include/linux/fcntl.h                              |   6 +
 include/linux/fs/super_types.h                     |   1 +
 security/apparmor/apparmorfs.c                     |   1 +
 tools/testing/selftests/filesystems/.gitignore     |   1 +
 tools/testing/selftests/filesystems/Makefile       |   2 +-
 .../selftests/filesystems/open_o_creat_o_dir.c     | 399 +++++++++++++++++++++
 tools/testing/selftests/filesystems/wrappers.h     |  12 +
 22 files changed, 736 insertions(+), 117 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/open_o_creat_o_dir.c
