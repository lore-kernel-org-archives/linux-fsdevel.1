Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614428;
	b=QKDe3xmEgAJT6C/VnLCKCuJM7FNufTmTbWECTX/pt5bp2FiFhbutwfj6eNKGA7cndx05
	 Mq31t1kWnf0DZXVRD101GJMchGGW/twXIdmOfnqd45H5HZJKPgi60CrxkIW+M9sOVt+oF
	 ao6yVZHQ3Gam3gqmMh+csSFCAbIpR0dldO9dCT6E/ujt1ydRu6vXiRw1hFsUHzA4LqkLy
	 ME3m7UWAMezUXjysg2gEusQdFGc7LDsD2NsA5SbRQjb+LUIOQH2zdz0W3AnCABnWOKACM
	 XqSw6j2iytxOej3w55sBNLWltdmWJ7RvHhi8Q2dO2xBQ/d4cRXJKb4wsegEY4GVBC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Type:Content-Transfer-Encoding;
	bh=BLYl4fEFHn+0hzlrG1gFFV/4mS9apR5XAuD/5cMM8Ks=;
	b=o+MW3qmRE0d+2+z5Q7dWSqrEN/W+IENikyGWyfGPIdMFDiw0IK7HnucpZsSovesGTu4/
	 scSJCXEaOgXCW64UNi/KfTePeVPrQkQdZkpltR4n3NMMFDYwQOEqwoB6urioHlNIAJKUe
	 +YqtBFGeYxwnyXDPCukd4FI6eNz8lKa+vjogab1CSo0rPZ3VJNFieVRFrGw7fifY2Kejn
	 G4uZFVQbHXW+cQE9agugU59xUZVitzgYITPyHT7SUe6U7ZlW7aaVvtVyjev3efMIZkW9n
	 B9k6aTGpeHz1p7RGa7sEr0b5hmBGmNyP/I6N1ocL/QqFb/B2Pqv2bu6XYCyrQX8wgTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPLlg20I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD115606A331;
	Fri, 18 Dec 2026 17:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPLlg20I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9661F000E4;
	Fri, 18 Dec 2026 17:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614428;
	bh=BLYl4fEFHn+0hzlrG1gFFV/4mS9apR5XAuD/5cMM8Ks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GPLlg20IS4QoxeRml96ZCVC+Znm6EGcaNjVKhL54OUFsq4IAdgebDMCHW/75ivFqp
	 0T+ToFXMkqSwmzw1HE+HKeyeZgkqs3raM8TeWHT9poqlyGmH4t5/J3kB1wIdTFBC1a
	 OfabKUz5sP6Md5yBWzMdfeV0fG0sFyajdb2qAroEK5micEuFdVP/cLnrlDToZeqRkL
	 rN9asSN4R5uNqZ82plwkbZ+70OdefvNTDwueUBO5sVBpWv1xkwF58kQhCyWBStfXLG
	 tjN5JtebHHq71yJjB8GE8B425CTUpwl/wpDe4XmA8IYIj+CP31miqv2r9aERT56X7M
	 tRK3DO0l4ByoA==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 03/21 for v7.5] namespace misc
Date: Fri, 18 Dec 2026 18:18:47 +0100
Message-ID: <20261218-namespace-7.5-rc1.misc-c6205c208e39@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5784; i=brauner@kernel.org; h=from:subject:message-id; bh=lSGYIFTMXmyPOYrzHDDSZvQoVhW+mVsmwu1ZwCJZT34=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsOlYAv0JN6qq7yIP7ykerkh3R/xME8NdY+A JWAxtBDSoOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrDgAKCRCOsFbVPuyx LQIkEAC4Wg6KFISDnTrjul4D3JsDGYHlEF9CiJTFWH+bYNd/9xDYKqr5jLel++o4rVrd7damCjz EotG9ZXO8b3y2Y5d3rz0QDi35gG1WXI2uLWm6zwx4jb06JGH0SIaRqERC9h6pVeekkEp0NeVEUK 0jwGARuN2QdppkfjgxLfW6PXI9jQN0iBbyXfDRXaOhvnlWZRlxZKbBE2rDcWuaW63TCFGBV8KJm gajzgfqRG48yQNJ/bOI59stdcA9EBcjZvbjV8HI6oyXCM8P4BTKF2jDYgCp+mt4+q3Lr+h/2fHV Ky3M18egiHA75R9alGRS+ySy3N4U+Zb+AZFQo9Xfidm20DSmHXynWxcIQRvf9fDwVrzWBfDvbGz 2FL2o+m9P7CDTqo4xnwfO2edg6F/YyZyFc/5S/LiB/YXoxkDOsUpKBl4ezMU0JzzXp9j8VdtE1d tDOag6S3zEJkxR6z4oTdpiYBKbTnFKoKkavyCILiZS9hLDGb/KzXvTn59QN+PPjuyBQqKwc1Wxi xsK6oOoAq3h4mmhVECQTZPGF17+kEHeCBKfANXJikDA7BkxkqzU1Bq9kXfEiP+51xRHrcfA3iLG LPkQ3nY33ATmXPIGvYQRh4q8SjL5CfXu3Fi1whfhJgcdm4X08PdmTLalFEYa9LLWn9LA3BVIaO8 ZzRGXXx4An
 zdfmA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains namespace updates for this cycle:

- Close the ways around the CAP_SETFCAP rule for mapping uid 0

  Commit db2e718a4798 ("capabilities: require CAP_SETFCAP to map uid 0")
  prevents a root task that gave up CAP_SETFCAP from creating a user
  namespace that maps uid 0 and then writing file capabilities in it
  that are honored in the initial user namespace. But the check only
  looks at the task that creates the user namespace.

  If a task with CAP_SETFCAP created the user namespace a root task
  without CAP_SETFCAP can still setns() into it and write its uid_map.
  If the user namespace already maps host uid 0 it can even set
  security.capability right away. Or it can ptrace one of the tasks in
  there and make it do that. Either way a uid 1000 user can then run a
  file with CAP_SYS_ADMIN.

  So we now refuse setns() into a user namespace for a task without
  CAP_SETFCAP if tasks in that namespace can write file capabilities
  for the root user of the task's own user namespace. The same goes for
  PTRACE_MODE_ATTACH and PTRACE_TRACEME across user namespaces which
  covers ptrace(), /proc/<pid>/mem, process_vm_writev() and
  pidfd_getfd(). Unprivileged users, tasks with CAP_SETFCAP and
  containers that don't map the root user of the caller aren't
  affected.

- Let LSMs deny the CAP_SETFCAP snapshot that is taken when a user
  namespace is created. It used cap_raised() so an LSM couldn't stop a
  task from mapping uid 0 in a user namespace it creates. It now uses
  security_capable() and passes the new CAP_OPT_USERNS_CREATE flag so
  LSMs can tell this check apart from others.

- Use READ_ONCE() and WRITE_ONCE() for pid_namespace->pid_allocated.
  copy_process() and zap_pid_ns_processes() read it without
  pidmap_lock. KCSAN reports it but it's not a functional problem.

- Fix the kernel-doc of struct ns_id_req. It was copied from struct
  mnt_id_req and still talked about mount ids and a statns() system
  call that doesn't exist.

- Remove an obsolete comment about the initial reference count of
  init_user_ns.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

[1]: https://lore.kernel.org/linux-next/axAExa0DxZkU2nW4@sirena.org.uk

This conflicts with mainline. Both add a new test at the end of the two lists.
The conflict resolves by keeping both:

diff --cc tools/testing/selftests/namespaces/.gitignore
--- a/tools/testing/selftests/namespaces/.gitignore
+++ b/tools/testing/selftests/namespaces/.gitignore
@@@ -11,4 -11,4 +11,5 @@@ stress_tes
  listns_pagination_bug
  regression_pidfd_setns_test
  uid_map_range_test
 +userns_chroot_test
+ setfcap_test
diff --cc tools/testing/selftests/namespaces/Makefile
--- a/tools/testing/selftests/namespaces/Makefile
+++ b/tools/testing/selftests/namespaces/Makefile
@@@ -15,7 -15,7 +15,8 @@@ TEST_GEN_PROGS := nsid_test
  		  listns_pagination_bug \
  		  regression_pidfd_setns_test \
  		  uid_map_range_test \
- 		  userns_chroot_test
++		  userns_chroot_test \
+ 		  setfcap_test

  include ../lib.mk

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/namespace-7.5-rc1.misc

for you to fetch changes up to 71acf119bbd75be2c0a92c329c893d435c3668eb:

  userns: Remove obsolete init_user_ns refcount comment (2026-12-15 23:11:55 +0100)

----------------------------------------------------------------
namespace-7.5-rc1.misc

Please consider pulling these changes from the signed namespace-7.5-rc1.misc tag.

Thanks!
Christian

----------------------------------------------------------------
Bradley Morgan (1):
      userns: security: Inform LSMs of capability check during userns creation

Christian Brauner (1):
      Merge patch series "capabilities: close the ways around the CAP_SETFCAP rule for uid 0"

Jiayi Zhang (1):
      pid: use READ_ONCE() and WRITE_ONCE() for pid_namespace::pid_allocated

Josef Bacik (3):
      userns: don't let setns() lend CAP_SETFCAP
      capabilities: don't let ptrace borrow CAP_SETFCAP
      selftests/namespaces: test the CAP_SETFCAP rule for user namespaces

Mickaël Salaün (1):
      userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0

Nikolai Dokutovich (1):
      nsfs: fix the ns_id_req kernel-doc prose

Pablo Fraile Alonso (1):
      userns: Remove obsolete init_user_ns refcount comment

 include/linux/capability.h                        |    3 +
 include/linux/security.h                          |    2 +
 include/linux/user_namespace.h                    |    5 +-
 include/uapi/linux/nsfs.h                         |   13 +-
 kernel/fork.c                                     |    2 +-
 kernel/pid.c                                      |   10 +-
 kernel/pid_namespace.c                            |    2 +-
 kernel/user.c                                     |    4 -
 kernel/user_namespace.c                           |   13 +-
 security/commoncap.c                              |   83 +-
 tools/testing/selftests/namespaces/.gitignore     |    1 +
 tools/testing/selftests/namespaces/Makefile       |    3 +-
 tools/testing/selftests/namespaces/config         |    2 +
 tools/testing/selftests/namespaces/setfcap_test.c | 1509 +++++++++++++++++++++
 14 files changed, 1627 insertions(+), 25 deletions(-)
 create mode 100644 tools/testing/selftests/namespaces/setfcap_test.c
