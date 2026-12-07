Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654274;
	b=IVXXoJ0Jmz3iBVXQCRXxyvQ3uJ4gAvhTIX+VlIesgE0ngVZ2WDqwpDKLqUMzDmdwjDAN
	 asHoQ672ipxhp2p/im8qb1/2V6IPKooc8kJrZiGsxNocmoWkufAu+eia6YALCGyursjY6
	 pHQzLexEnq+CyYXd7I9fqFTK+id0aWyb8zq+JY4Wp78iZc1BNcE8mtilzulwgXMSVDQ/S
	 jyyf1jfJl4xAn9xJk4WvsNMwCwB2+3FNM7n18zs6/EQJhO2yVCrrORtOgCHXVVgsn/R99
	 sSgEq4zf9sriHZ9AQ0nLyp8erZbie0bRMlD8hrWp9sVUyASXPy82OzJmPG/gJHjf6KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654274;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ChlLyvXHCXr6ca8/W8bm2iAISPeBSk97HElPsZrf4Fw=;
	b=Lz4vq/YzBtuMeJzhtGPbIanRzD5sBkJefPMovJDNYUcupQ5jJur37RDI5OopsmU5C4Ie
	 f/AITe0WnEahhNqDFEklOAR/EbhHYeaUBWuYpAKHTndUQR8RmdH92RFxW8YU6s/FpA19m
	 PjbIliXpAqyKyYdkNQfghylV0hmi62PR/Z2vpmLk/zSdsidMTivvrsYwDA1B4N87e12ko
	 fuCaymqEZEeCoOIwgN2+uzzktmy48eDr7VwjiM1gUbu7VjxRWZhXYeR8diimAnLMfQDGh
	 kTaSu5ij0i9j+7j1c3f1SwaAtak4o3tTSeK11vei8aRk+Xbs1QWZS8qgezS9isXHa9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0CIOjeV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1757160A262C;
	Mon,  7 Dec 2026 14:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0CIOjeV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F281A1F00A1B;
	Mon,  7 Dec 2026 14:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654273;
	bh=ChlLyvXHCXr6ca8/W8bm2iAISPeBSk97HElPsZrf4Fw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N0CIOjeV4p31e2p4w7Jl0fO/ppz28tnFGGDPzgfXX8fB9ZbnKCbLdvzkv9dmL1E01
	 JbPZJDK4YOfCny9StoLLxtVUAGtfO/AYjG46beN6bxLaTciXPLziQ3gZvG0r5yJx1a
	 S4WHDWBVH7D8ft2MMqhC7T4A+iGv0rp1UlIIwZ2KymC810cW2haSzk64NaMJnd1rAL
	 wygeHiM/imXxK0TpIKs3iEmNP5Yx/OJNKug0yvqFUfcyDziqiTQrGgPpt0+t3113ZN
	 EwxrcBUEJlnmbr1c8JP1oPn+/awNZHtpagHtIvbLnMNnpAedgv/JmVnTd1bubIQM1Z
	 2z0OSL8hUcjjA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:37:02 +0100
Subject: [PATCH RFC v5 9/9] Documentation: add pidfd documentation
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
Message-Id: <20261207-work-pidfs-inode-owner-v5-9-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=7463; i=brauner@kernel.org;
 h=from:subject:message-id; bh=aAVdghN0FFqPv81+4ouxefLgdP6mLmFd/ykd7WtEN8Y=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSlctnbIglxp5lnOfcJ0CSef5gjlDIOPcoWo
 Xgp3qTQQTeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbEpQAKCRCOsFbVPuyx
 LXuXD/9v+jGXBLRWtIJUoEGaH2Ih6j/juYM52RNMLp9XGEhty28xB+hC2Tkmw4/YgcXnhaRuZbU
 TtC4zH7/lEQp/llBt+eD3Yszh7iOFRDe20Iw6ODbxrKEmYChAOkCYbPpnpx6ytemI8YppyuVf74
 +3FaKrFU8gFDapgJMJQYTyA3WQCEMwn/V2SjjJoplz46dVha4jyWOJtWxgDM1odEE91du7eGyjI
 D8CAhNC0aSK2RNLKk8cYJl+5uHA2QLFH6194a/b/Umxw61D9ASRc/O/Bc3T0RJPHvr7u8Qr5Zdd
 v/1qebbNoP8LNQNYkcBweXOdPRqg1AQgRKdXZmxBf9L+P5wS7JA+Aus2tmTrcN+/U62LxqqZc9P
 7JE5xcFCGQB4TVGk1mtUN+e0m6gZJC3z2ehQ1QRTGtgxJXZJUBykzs9P7NIryd2t6knxgd/ug0W
 8O5dUTCPThX1om+hF2Ha3pZ5NqumepaF1z2ycW6Pv011o/XTPKqYXWLwV2JhH/OTjKC+mEdOYZL
 kk7gWO74uLqM5X1Q08E3uR/AUV0tLWxE1axfoHezZDlovusTJhVvzc8fbhTDOupaXpK6JWFVxeb
 vBEZ9gK4d46Ctwuv+CRcmQBZdnYUtGAhHg2YKPdBXnRvHLlMh0uN8cRk9FPMPmFBOV0SjFT1Ajk
 iS8GWn8PA7PLcDA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Add documentation for pidfds. For now it covers the ownership and
permission model of pidfs inodes and extended attributes on pidfds. It
also spells out what userspace can and cannot rely on when consuming
user.* extended attributes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/userspace-api/index.rst |   1 +
 Documentation/userspace-api/pidfd.rst | 110 ++++++++++++++++++++++++++++++++++
 MAINTAINERS                           |   1 +
 3 files changed, 112 insertions(+)

diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea57a8..9d7ac12cc811 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -22,6 +22,7 @@ System calls
    ioctl/index
    mseal
    rseq
+   pidfd
 
 Security-related interfaces
 ===========================
diff --git a/Documentation/userspace-api/pidfd.rst b/Documentation/userspace-api/pidfd.rst
new file mode 100644
index 000000000000..130fc0869783
--- /dev/null
+++ b/Documentation/userspace-api/pidfd.rst
@@ -0,0 +1,110 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=================================
+Process file descriptors (pidfds)
+=================================
+
+A pidfd is a file descriptor that refers to a process or, with
+``PIDFD_THREAD``, to a thread. pidfds are handed out by ``pidfd_open()``,
+``clone3()`` with ``CLONE_PIDFD``, ``SO_PEERPIDFD``, ``SCM_PIDFD`` and
+``open_by_handle_at()`` among others. All pidfds for the same process or
+thread refer to the same inode on the internal pidfs filesystem.
+
+Anyone who can see a process in their pid namespace hierarchy can get a
+pidfd for it. So the permission checks described below are performed
+against the caller whenever an operation is performed and not when a
+pidfd is obtained.
+
+Ownership and permissions
+=========================
+
+A pidfd inode has mode 0700 and is owned by the real uid and gid of the
+task it refers to. The owner is recomputed on every ``stat()`` and every
+permission check so it follows the credential changes of a running task.
+
+- For a process the owner is the real uid and gid of the thread-group
+  leader.
+- For a thread other than the thread-group leader the owner is the real
+  uid and gid of that thread.
+- Once the task has been reaped the owner is the real uid and gid it had
+  when it exited.
+- Kernel threads have no owner. ``stat()`` reports them as owned by root
+  but permission checks fail with ``EPERM`` for everyone, including root.
+
+The caller's fsuid is checked against the owner with the usual permission
+rules for files. Group and others get no access. ``CAP_DAC_OVERRIDE``
+and, for reading, ``CAP_DAC_READ_SEARCH`` grant access if the owner's
+uid and gid are mapped in the caller's user namespace.
+
+Extended attributes
+===================
+
+pidfds support ``trusted.*`` and ``user.*`` extended attributes. They
+are stored with the kernel's struct pid, not with an individual pidfd.
+All pidfds for the same process see the same extended attributes and a
+pidfd for a thread other than the thread-group leader has its own. They
+exist from the first write until the process has been reaped and the
+last reference to its struct pid, such as a pidfd, is gone. They are
+never passed on to another process that reuses the same pid number.
+
+``trusted.*`` extended attributes require ``CAP_SYS_ADMIN`` in the
+initial user namespace. The permission checks above don't apply to them
+so they work for kernel threads as well.
+
+``user.*`` extended attributes can be read, written and removed by
+everyone who passes the permission checks above. Their names are not
+protected. Just like on any other filesystem ``listxattr()`` doesn't
+require any permissions and returns them to everyone who has a pidfd for
+the process. Each process or thread can carry at most 128 ``user.*``
+extended attributes with a total value size of 128 KiB. They also count
+against the writer's per-user budget for extended attributes, see
+``max_xattr_bytes`` in Documentation/admin-guide/sysctl/user.rst. Once
+the budget is used up setting an extended attribute fails with
+``EDQUOT``. The memory is charged to the memory cgroup of the writer.
+
+Security considerations for user.* extended attributes
+------------------------------------------------------
+
+``user.*`` extended attributes on pidfds allow unprivileged users to
+attach metadata to their own processes. They must never be used to make
+security decisions. The kernel guarantees nothing beyond the access rules
+above. In particular:
+
+- Names are public. Everyone who can see a process can list the names of
+  its ``user.*`` extended attributes. A name must never carry anything
+  that needs protecting.
+- Values don't follow the owner. They survive setuid and setgid
+  execution, ``setresuid()`` and other credential changes as well as
+  exit and reaping. A value only says that someone who owned the process
+  at the time, or a privileged caller, wrote it. The current owner might
+  not have written it.
+- A setuid or setgid program keeps the real uid of the user who started
+  it. That user can read and write the program's ``user.*`` extended
+  attributes until the program changes its real uid.
+- All processes running as the same user can read and change each
+  other's values. That includes processes in other containers or user
+  namespaces if they map to the same uid.
+- Linux Security Modules don't mediate access to them. pidfs inodes are
+  private to the kernel and no inode security hooks are called for them.
+- The owner of a process is determined by its thread-group leader only.
+  Credential changes of other threads don't change the owner.
+- There is no atomic check-and-use. The owner can change right after a
+  value has been read.
+- Values of a reaped process stay around until the last reference to its
+  struct pid is gone. Any user can keep them around by holding a pidfd
+  for the process and sockets keep a reference to the struct pid of
+  their peer. Until then they keep counting against the budget of the
+  user who wrote them.
+
+Consumers should treat these values like ``user.*`` extended attributes
+on a file that is controlled by its owner. Unlike for a file the owner of
+a process changes implicitly with the credentials of the process. So a
+process that is owned by a given user now might carry values that were
+written by a different user before. Use the credentials reported by the
+kernel, e.g., via ``PIDFD_GET_INFO`` or ``SO_PEERCRED``, for
+authorization and ``trusted.*`` extended attributes for privileged
+annotations.
+
+Any future pidfs-specific extended attribute that carries security
+meaning needs its own write rules and Linux Security Module mediation.
+The ownership checks described above are not sufficient for that.
diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..9e1f2b45ec95 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21970,6 +21970,7 @@ M:	Christian Brauner <christian@brauner.io>
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/brauner/linux.git
+F:	Documentation/userspace-api/pidfd.rst
 F:	samples/pidfd/
 F:	tools/testing/selftests/clone3/
 F:	tools/testing/selftests/pidfd/

-- 
2.53.0

