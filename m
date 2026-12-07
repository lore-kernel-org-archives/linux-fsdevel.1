Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654252;
	b=M6VJthPcmm4lAyMjQofw30d0U3uP5v34E9+a8ysLID80lrxBEBT/I508RHv6UFUdMxOq
	 tx0yLvpWzC1IOxULXU8danbyTdshaO9vVM722bhtiyMjafIP+jYrWLo1J7UtJelWczguC
	 uYDxgcWLN381SaJOnw5HrerseX7XfH42gGwZs/6LZt0utweD9/YPkX1I4JkNJrs2e177D
	 CNmfKhRM2+7zWn1esZWQ6JHXm2Xxdj0l3yDykF8zJhwiFCPOBWzv5Cmu58UG0aAXglq+k
	 Y1h+zuGqNYdrtvyATpEej7i/6YGS4NKosgfyduMHPJrC4CHGDKfvXTfGVRi755rWJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654252;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tuPAybYCX1PnzsjUBaak1CnFm+2dIHhCa5M96Uu9pQM=;
	b=b619pri29p/P6eZVe90/5VK1w49cfDHAgJYl++vHLeTcIvFcfMgcF9noVZyEEjLtFuyO
	 FQQtKQ1m3clf+Attue8a5Zguxx0lZ/867VwvRip1YulzfWB6M2+q0FriuakWjJO3AwcjW
	 v0DFWZWNNOIld/0UVtuZruARZSpvz8mPwAQCq7ShgLpuLhm1gp5AOY9G9fzu/iU52HleM
	 wVWR5GgNQubE9b7i3Wcx14LMxLWM5eU7R30K1Ar36MBFPJwdpCQQFOfAzaQ0m49b92y7I
	 Mf8IiueKYhTvidhflrzzJxGLmK1VYhrD3h+PRJGJFwRc7i73PT4kb8xKcWxrSBebiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QqXa/NGY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCEE606A31F;
	Mon,  7 Dec 2026 14:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqXa/NGY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88C9F1F00A13;
	Mon,  7 Dec 2026 14:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654251;
	bh=tuPAybYCX1PnzsjUBaak1CnFm+2dIHhCa5M96Uu9pQM=;
	h=From:Subject:Date:To:Cc;
	b=QqXa/NGYbXqbE7gg+uApY73YowyXZcbXNpUckgO4jM/ej34JngZFnL31ppNjrfwBl
	 oIvXmNE0A6XruBGfEPKEdxE1ptsCffbyHNc24n05u9C5YWf/cgHYU/oELGYTM/6xCY
	 nd/7Dmgzto8aglo0mXVuiUzPq7lBsgeuh6KSMhYhSOtJ440kYMdoGmzccPX6c8yxHY
	 rWyHZYUR0QUOUokeabaroCaamfgdvi9TBi7Dfb974FHwiVX6Ss3EEB0Y4KWWEsXaXa
	 OHgLv9LIuTgltZ060oFpPmCr7F5sMi+tiBOv8J2gSo3FO4gUIloKRHwATVXYu/58VC
	 qqsm9PfAXSBYg==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC v5 0/9] pidfs: make the {g,u}id the owner of the inode
Date: Mon, 07 Dec 2026 15:36:53 +0100
Message-Id: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPwW7DIAwG4FepOM+VgZCEnSZN2gPsOu1AiGlQK
 6hgopuqvPtItEOmKr7Zwt9v7ixT8pTZ8+HOEhWffQy1UU8HZicTTgR+rD0TKFoUnMMtpjNc/eg
 y+BBHgngLlACtETiSJickq8vXRM5/r/AHe397ZZ91OJhMMCQT7LSYpTs2kCxf3k8+f8X0s95R+
 Lr1F9nuRRYOHFzvjGmHTupevpwpBbocYzqtcUVsnW7XEYuDzaBa2UuuzIMjN46Qu44EhEZjr5R
 VutaD02yd/X811dEaUQqyukP858zz/AvIP2P7tQEAAA==
X-Change-ID: 20260211-work-pidfs-inode-owner-0ca20de9ef23
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=8214; i=brauner@kernel.org;
 h=from:subject:message-id; bh=1lDI6GYGahDLkl+oQuh0KY8HllDxiLnjkke62G/Vym0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSW+wjIEQR20OAw0N+0UwPD/21DczaVtUqwo
 14muqvn0AmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbElgAKCRCOsFbVPuyx
 LdcNEACeN/op6he/XNEkUKqNraB2cZcDexvJJk7oxL7LXl/m4qAHriq11pp1AT/i279O8NQBGib
 DFoMLXC/WF+SDv/SVUrHLsH3oqw4cxh5sANfKIPw8SjXCbuyYFwDf8mSp/ognHCjkepXkyEtkqa
 ekJKncGsf3Ocb8q5cB3sNOV3HCZb/8uSdk/LmlMDExCs1A0USUYwxI5YeTJDNa3+qVQF8a7IVkj
 Ux++NQE8z8pm8JUE84fT6hGqfBK2/ruo2p117UKhgLVHas64+UoI96VhFGDYG/MjBmm9sRvcp3+
 tvo/rXlLuFMIXCSKOOMORH0LNFKAKWXO4J7JrWAvFm0JyIxIe+5NtcUTkjb4EBheGwJQ9F1xXQq
 fFs88l9mDqQntxOLUhhQrGvNBxhqjcf1kaGx1vHBOPu5TPBcewarY4NzVFIZJRhMkingxOKoaBI
 x+pUaQMF+YiBGLOquQ+cYfOUlNd2V+KF31Hp2Ow9tVe5cQxY1YQYzDpCJQVTkTePzawtxfy6x+f
 8I7h3pEkinEvfGBlZE1+SooutIaTgI/vRjFGDr+moYFOR1kE3RslHfsXSscCVJdp1r495vQiRvK
 mOPFNVRWoWXML2PKi9SL9wEPYKnyJj1LkVcMq1D0YLKgZaPYUSpmcmcQugnQd/KqTiiWlVlVXXt
 8pYPBDlinJLeuyA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

This adds inode ownership and permission checking to pidfs and uses it
to allow user.* xattrs on pidfds.

The first patch fixes a bug in the shared simple xattr hashtable that I
ran into while benchmarking. rhashtable_insert_fast() returns -EBUSY
when it races with a resize and we hand that to userspace. Any user can
make other users' setxattr() calls on sockets fail that way. That's a
stable fix and can go in on its own.

The second patch adds the permission model. Right now pidfs only
supports trusted.* xattrs which require CAP_SYS_ADMIN so there was never
a need for real permission checking. In order to support user.* xattrs
and custom pidfs.* xattrs in the future we need a permission model for
pidfs inodes.

The {u,g}id of the target task becomes the owner of the pidfs inode.
Ownership is reported dynamically via getattr since credentials may
change due to setresuid() and similar operations. Kernel threads don't
have an owner and permission checks fail with EPERM for them. For exited
tasks the {u,g}id saved at exit time via pidfs_exit() is used.

The permission callback updates the inode ownership via
pidfs_update_owner() and then performs standard POSIX permission
checking via generic_permission().

This is intentionally less strict than ptrace_may_access() because pidfs
currently does not allow operating on data that is completely private to
the process such as its mm or file descriptors. Additional checks can be
layered on once that changes.

This work also adds a per-user budget for user.* xattrs settable via
simple_xattr_set_limited(), i.e., on sockets, cgroups and now pidfds.

Right now only per-inode limits and memcg bound the allocations and a
user can pin as many inodes as their file descriptor limits allow. With
pidfds the values even outlive the writer. The budget is a ucount and
can be changed via /proc/sys/user/max_xattr_bytes. Exceeding it fails
with EDQUOT.

he ucount budget is per user and nests through user namespaces so
creating a user namespace doesn't allow to escape it. The values are
still charged to the writer's memcg as well. It doesn't come for free
though:

- Every charged xattr holds a reference to the writer's ucounts and thus
  pins its user namespace. So the user.* xattrs of a reaped process in a
  container keep the container's user namespace around for as long as
  anyone holds a reference to the process's struct pid.
- All tasks of a user share the counter. With 64 tasks of the same user
  hammering on user.* xattrs throughput drops by half or more.

If people think memcg is enough we can drop patches four to six. But
then nothing bounds these xattrs on systems without memory limits.

We then enable user.* xattrs on pidfds. They go through
xattr_permission() and thus pidfs_permission(). The number and size of
user.* xattrs is limited per pidfs inode the same way we do it for
sockfs and kernfs. Names aren't protected, just like on any other
filesystem, so anyone holding a pidfd can list them.

The owner of a process changes implicitly with its credentials and
values survive any owner change. A setuid binary is owned by the user
that executed it. So user.* xattrs on pidfds must never be used to make
security decisions. The eighth patch adds selftests and the ninth patch
adds pidfd documentation that explains a bit what userspace can and
cannot rely on.

Signed-off-by: Christian Brauner <brauner@kernel.org>
---
Changes in v5:
- Rebase onto v7.4-rc1.
- Add a fix for -EBUSY from the shared simple xattr hashtable when
  setxattr() races with a resize (new first patch, for stable).
- Don't fall back to current_cred() for a task that isn't attached to
  its struct pid yet. Return -ESRCH instead and refuse to open such pids
  via file handles.
- Only record the {u,g}id at exit instead of pinning struct cred and
  drop the unused exit_tgid_ino.
- Pair the exit information reads with smp_rmb().
- Check PF_KTHREAD on the live task in pidfs_update_owner() instead of
  looking it up without RCU in pidfs_register_pid_gfp(). It's only
  recorded at exit now. pidfs_update_owner() returns -EPERM or -ESRCH
  and pidfs_permission() passes that on.
- Place attr_mask behind the exit information so struct pidfs_attr has
  no hole and assert that it stays within 64 bytes. Rename the
  PIDFS_ATTR_BIT_* masks to PIDFS_ATTR_*.
- Share the selftest helpers through pidfd.h.
- Add a per-user budget for user.* xattrs set through
  simple_xattr_set_limited() (/proc/sys/user/max_xattr_bytes).
- Add user.* xattr support for pidfds, selftests and pidfd
  documentation.
- Link to v4: https://patch.msgid.link/20260226-work-pidfs-inode-owner-v4-0-990032ec9700@kernel.org

Changes in v4:
- Switch from euid/egid to uid/gid for inode ownership per Jann Horn's
  feedback. Use cred->uid/cred->gid instead of cred->euid/cred->egid.
- Simplify pidfs_permission() to just call pidfs_update_owner() followed
  by generic_permission() instead of open-coding credential checks.
- Drop the may_signal_creds() helper and the kill_ok_by_cred() changes
  that were part of v3's two-step permission model.
- Fix bitmask enum values: use BIT(N) instead of plain integers since
  attr_mask is now an atomic_t using atomic_or()/atomic_read() instead
  of set_bit()/test_bit().
- Make PIDFS_ATTR_BIT_KTHREAD conditional on PF_KTHREAD in pidfs_exit()
  instead of unconditionally setting it for all exiting tasks.
- Remove unused kuid_t/kgid_t variables from pidfs_update_owner().
- Link to v3: https://patch.msgid.link/20260223-work-pidfs-inode-owner-v3-0-490855c59999@kernel.org

Changes in v3:
- Simplify pidfs_fill_owner() into pidfs_update_owner() writing directly
  to the inode via WRITE_ONCE() instead of using output parameters.
- Drop the separate pidfs_update_inode() helper and the
  security_task_to_inode() call.
- Update pidfs_getattr() to write ownership to the inode via
  pidfs_update_owner() instead of writing directly to stat.
- Update pidfs_permission() to also write ownership to the inode before
  calling generic_permission(), handling kernel threads with -EPERM.
- Drop VFS_WARN_ON_ONCE() for idmap check from pidfs_permission().
- Link to v2: https://patch.msgid.link/20260217-work-pidfs-inode-owner-v2-1-f04b5638315a@kernel.org

Changes in v2:
- Fix an obvious null-deref during PIDFD_STALE (CLONE_PIDFD).
- Link to v1: https://patch.msgid.link/20260216-work-pidfs-inode-owner-v1-1-f8faa6b73983@kernel.org

---
Christian Brauner (9):
      xattr: retry inserting simple xattrs while the hashtable is resized
      pidfs: add inode ownership and permission checks
      selftests/pidfd: add inode ownership and permission tests
      ucount: add charge_ucounts() and uncharge_ucounts()
      xattr: charge limited xattrs to a per-user budget
      selftests/xattr: test the per-user xattr budget
      pidfs: support user.* xattrs
      selftests/pidfd: test user.* xattrs
      Documentation: add pidfd documentation

 Documentation/admin-guide/sysctl/user.rst          |  11 +
 Documentation/userspace-api/index.rst              |   1 +
 Documentation/userspace-api/pidfd.rst              | 110 ++++++++
 MAINTAINERS                                        |   1 +
 fs/pidfs.c                                         | 144 ++++++++--
 fs/xattr.c                                         | 148 +++++++++--
 include/linux/user_namespace.h                     |   3 +
 include/linux/xattr.h                              |   7 +-
 kernel/ucount.c                                    |  62 +++++
 .../filesystems/xattr/xattr_sockfs_test.c          |  64 +++++
 tools/testing/selftests/pidfd/.gitignore           |   1 +
 tools/testing/selftests/pidfd/Makefile             |   3 +-
 tools/testing/selftests/pidfd/pidfd.h              |  77 ++++++
 .../selftests/pidfd/pidfd_inode_owner_test.c       | 255 ++++++++++++++++++
 tools/testing/selftests/pidfd/pidfd_xattr_test.c   | 290 +++++++++++++++++++++
 15 files changed, 1144 insertions(+), 33 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260211-work-pidfs-inode-owner-0ca20de9ef23

