Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638653;
	b=tqtVlYeLr5z1GLmbpaNVWvj+RN8D/0tlsarf10hqfYeCBJBlyZXu35eOdcg8ZGerCA+h
	 wh33vaP85S7dF54IoaxywVaJNxMCa+CT5XbhKQj5he4iuCTLV0b3nPm3FQC5jmukgsLkW
	 iF3DXWwFfLo9kOhtJa75ygHFZt0661J9jMYQKK6QR2jMvm8MHCgCuhHdcjfrsv8jAG0S/
	 e4AaE10G9zpVsyJl0jmOq+gyY9PKhHpK0hTD3cOYRWh8AvRDuhuz05ju3WaJbyHR6pAXp
	 QSNjRCOB3rXtYS2ucUZtLpF9z44w5udf/BGv4kVTPvIsEVUEn2DsnacXNGu3Ezu+Tow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638653;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=odekkep4XcYFTsT5D1GjUeW2zb1yPxejLE8jfDHH9RM=;
	b=5FPSSxCkPD0HYlrq/I+zNNNvtPc8FKyrIC/ZESghFwEERoVR6rVF+DLrvjHKKk6BAntC
	 sIOHhZnNL7eB/r1zRP2VotxpibxNa4WvXLT4tcK6OxWP0Cw4u2S8YYOV7uR+difmZ1fVY
	 OXjcGqvtcXyzP5gkES2pM3FfMClqQDqRqKdJHanW/WamoMjlvhT6Q2TbHaOI6ESCCiPQD
	 Fcxt1OC8Z+IABwB/UnRK+vEKQgABfAW6cfLt56FmOzaklsli/GVe8ZQjf6wz2A+n5nFub
	 thFnQbA3J5YE9CJHFwQcwI25JBlfnBCpe0rzSqug/+KjFFBfkAv4GA9bfk/7yvoje1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXIFA0AD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD69A606A31D;
	Mon,  7 Dec 2026 10:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXIFA0AD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5430A1F00A07;
	Mon,  7 Dec 2026 10:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638653;
	bh=odekkep4XcYFTsT5D1GjUeW2zb1yPxejLE8jfDHH9RM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iXIFA0ADsnyHhIzNPyII9XVyJXvPO3CyCt4CEXnHgb6YP6yoUnIVVjvz5jh38NzRL
	 82V+XBbncBX7B/CbM4QIhGd92E1X7sAWedEwhpSrCxebvvbA7gGcrx0ORsKsZmCyME
	 ID4PhqjQzuUlv1fktrM8Sdmosb1MHnw4KawUFc5QN/wV4b116zGVTzZRILmtqMsTZB
	 kbGAVYPIEqdn2nW/uS+VK8hGe7knn34DOV4hWor/MFlNWCnJm6U9hAJgQjB/8yFGVw
	 9eF62W1JK5DvPPQxR3YnG8rhP+PHAbqbsHcWMlF5FrqMyH6ZF9U+ZZN3gotRdMk2v5
	 IdIAVxHOiCFHQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 11:17:02 +0100
Subject: [PATCH 1/3] fuse: allow to refuse mounts from user namespaces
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
Message-Id: <20261207-work-fuse-userns_sysctl-v1-1-80c8613af5f9@kernel.org>
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
In-Reply-To: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: adrianvovk@gmail.com, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, Jeff Layton <jlayton@kernel.org>, 
 Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
 linux-doc@vger.kernel.org, fuse-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=10532; i=brauner@kernel.org;
 h=from:subject:message-id; bh=5wHbpkW43wVBDWHKsHNoKJqsOcuBxC5mxn/oB9xFk+A=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFoexSvxYGTj6ZhdlttD8XJvyps7POcRW+GV7o
 8ryupcj9eyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxaHsQAKCRCOsFbVPuyx
 LdTGD/9kS3DmIrVaWbnxCri9MzwxpMO3AcF30I5p2Psh1uIuvEKtc7/CTX8BYfzkhgtDJTsv17D
 mo4vjgNToiSemjN/y/PJE7EecP+Bzp2QizugjXlpTUYLTMJ06QU+m6bEBDD3kdizle7rost6uS3
 d2PBhqXVZWGoiJG9ebAJueZTa7DY6H32cvhA7aSot5VauVwJDmidT7oJ9AAvHCTqXE6C4KAINBm
 y4f5sD0N1sON2aiwjFIUu27Ax5oNFEkqqQZVgg0eW4hpIUhMH3nOA54TeeeX/sc1XFylpwY65Wz
 B9+tsq09HdeDZZwDCuhb7kTg3gt21KSk/w27y9Xeehqga/JUe3SWijPZUa36edl0bFQPttWL9fq
 0qQSjEgd/RUCgDeIOWzzSZGUtO9Oc++vSx1d9iEhLBrhhdl1hldvLiRFc1spPZWPvLEc6NRiHa9
 aBHJH8ZpghpyK1tPlD1I3BqRbMio9frfDeHur26WtUGOB+P1LGZNj5Wv7DKsE7MfZjbBgXES+uC
 N8KSzvy8Mi7n1eY+DogJGNzybC1eUfpWL5r1qCFDTUct5Fw99QOHudETlU2Ok9GJro6vzFnT0Dt
 DhNU/CZ5DHnW9kjfhnSngA8enQ4U7IEaQdLaUXL3+lfmzDSRHWXAcxd7HjYNO36NuQmHqPWem8j
 NjKEzOJ9qcAjSxQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Since commit 4ad769f3c346 ("fuse: Allow fully unprivileged mounts") fuse
can be mounted by anyone who is able to create a user and mount
namespace. So any user can run a fuse server and any user can make a
task that touches one of the server's files wait for as long as the
server likes. The server simply never answers.

That's not news. It's the reason fs.fuse.max_request_timeout exists.
But that timeout applies to every fuse server on the system, including
the ones that are slow for good reasons, and it defaults to 0.

It is also the same primitive userfaultfd hands out: stop the kernel at
a point of the caller's choosing for as long as the caller wants. For
userfaultfd we grew vm.unprivileged_userfaultfd and later a user-mode
only setting exactly because of that (cf. commit cefdca0a86be
("userfaultfd/sysctl: add vm.unprivileged_userfaultfd") and commit
37cd0575b851 ("userfaultfd: add UFFD_USER_MODE_ONLY")). The latter
already calls fuse "similar to userfaultfd in this respect". With
userfaultfd locked down, fuse in a user namespace is what's left (cf.
[1]). And we keep fixing locks that are held across user copies one at
a time because of it. Both commit a3fdd924d88c ("net/smc: fix
sleep-inside-lock in __smc_setsockopt() causing local DoS") and commit
43c973a0887d ("can: raw, isotp: copy socket options outside of
lock_sock()") name fuse-backed memory. There's no knob for fuse.

It also doesn't stay contained to the user that mounted it. Files on
such a mount can be sent to other processes, system services included,
over SCM_RIGHTS. Closing such a file calls into the fuse server and the
receiver waits until the server replies. So a service gets stuck the
moment it tries to get rid of a file it never asked for. systemd's
security tracker is currently getting
flooded with reports involving fuse file descriptors and systemd is
asking for ways to stop them from being sent in the first place
(cf. [2]).

So add fs.fuse.userns_mounts_disabled. It has three states:

0: Mounting fuse from a non-initial user namespace is allowed. That's
   the current behavior and it stays the default.

1: Mounting fuse from a non-initial user namespace is refused. The
   admin can switch back to 0.

2: Same as 1 but the setting is locked. Every write that would change
   it fails with EPERM until reboot. That's the same idea as
   kernel.modules_disabled or kernel.yama.ptrace_scope=3 and it's meant
   for admins who want to make sure it can't be turned back on later.

Root in the initial user namespace is unaffected and so is
fusermount3. It mounts from the initial user namespace. Existing mounts
and connections are left alone. Only new mounts are refused and they
fail with EPERM. virtiofs and fuseblk can't be mounted from a user
namespace to begin with. FUSE_DEV_IOC_CLONE and fuse submounts only
ever act on an existing connection.

cuse is covered by the same switch. Opening /dev/cuse starts a server
for a character device just like a fuse mount starts one for a
filesystem. So with 1 or 2 opening /dev/cuse from a non-initial user
namespace fails with EPERM as well. /dev/cuse is usually only
accessible by root so this only matters when a container manager hands
it to a container.

Writing the sysctl requires CAP_SYS_ADMIN in the initial user
namespace. Writes are serialized so a concurrent write can't undo the
lock.

[1]: https://googleprojectzero.blogspot.com/2021/10/how-simple-linux-kernel-memory.html
[2]: https://lore.kernel.org/r/CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/admin-guide/sysctl/fs.rst | 19 +++++++++++++++
 fs/fuse/cuse.c                          |  6 ++++-
 fs/fuse/fuse_i.h                        | 12 ++++++++++
 fs/fuse/inode.c                         | 17 +++++++++++++-
 fs/fuse/sysctl.c                        | 41 +++++++++++++++++++++++++++++++++
 5 files changed, 93 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/fs.rst b/Documentation/admin-guide/sysctl/fs.rst
index 9b7f65c3efd8..014191aa5ad6 100644
--- a/Documentation/admin-guide/sysctl/fs.rst
+++ b/Documentation/admin-guide/sysctl/fs.rst
@@ -372,3 +372,22 @@ the set timeout elapses, then the connection to the fuse server will be aborted.
 Please note that the timeouts are not 100% precise (eg you may set 60 seconds but
 the timeout may kick in after 70 seconds). The upper margin of error for the
 timeout is roughly FUSE_TIMEOUT_TIMER_FREQ seconds.
+
+``/proc/sys/fs/fuse/userns_mounts_disabled`` controls whether fuse can be
+mounted from a non-initial user namespace. That is how users without
+``CAP_SYS_ADMIN`` in the initial user namespace mount fuse without
+``fusermount3``: they create a user and mount namespace first. The same
+setting decides whether a cuse server can be started by opening
+``/dev/cuse`` from a non-initial user namespace. Mounts made from the
+initial user namespace are not affected, including the ones made by
+``fusermount3``. Existing mounts and connections are not affected either.
+Only new mounts and new cuse servers are refused, and they fail with
+``EPERM``. Writing to it requires ``CAP_SYS_ADMIN`` in the initial user
+namespace.
+
+= ===================================================================
+0 fuse mounts from non-initial user namespaces are allowed (default)
+1 fuse mounts from non-initial user namespaces are refused
+2 fuse mounts from non-initial user namespaces are refused and every
+  write that changes the value fails until reboot
+= ===================================================================
diff --git a/fs/fuse/cuse.c b/fs/fuse/cuse.c
index 2538db153991..feb946d05f60 100644
--- a/fs/fuse/cuse.c
+++ b/fs/fuse/cuse.c
@@ -506,9 +506,13 @@ static int cuse_channel_open(struct inode *inode, struct file *file)
 {
 	struct fuse_dev *fud;
 	struct cuse_conn *cc;
-	struct fuse_chan *fch __free(fuse_chan_free) = fuse_dev_chan_new();
+	struct fuse_chan *fch __free(fuse_chan_free) = NULL;
 	int rc;
 
+	if (fuse_userns_refused(file->f_cred->user_ns))
+		return -EPERM;
+
+	fch = fuse_dev_chan_new();
 	if (!fch)
 		return -ENOMEM;
 
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index e0992fcbcc55..baa13211e378 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -60,6 +60,18 @@ extern unsigned inval_wq __read_mostly;
 /** Maximum of max_pages received in init_out */
 extern unsigned int fuse_max_pages_limit;
 
+/** States of fs.fuse.userns_mounts_disabled */
+enum fuse_userns_mounts {
+	FUSE_USERNS_MOUNTS_ALLOWED	= 0,
+	FUSE_USERNS_MOUNTS_REFUSED	= 1,
+	FUSE_USERNS_MOUNTS_LOCKED	= 2,
+};
+
+/** Refuse mounts from non-initial user namespaces, enum fuse_userns_mounts */
+extern unsigned int fuse_userns_mounts_disabled;
+
+bool fuse_userns_refused(struct user_namespace *user_ns);
+
 /** List of active connections */
 extern struct list_head fuse_conn_list;
 
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index af6d9e0af190..74ca0c249512 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -35,6 +35,7 @@ DEFINE_MUTEX(fuse_mutex);
 
 static int set_global_limit(const char *val, const struct kernel_param *kp);
 
+unsigned int fuse_userns_mounts_disabled = FUSE_USERNS_MOUNTS_ALLOWED;
 unsigned int fuse_max_pages_limit = 256;
 /* default is no timeout */
 
@@ -1907,6 +1908,14 @@ static int fuse_fill_super(struct super_block *sb, struct fs_context *fsc)
 	return fuse_send_init(fm);
 }
 
+/* See fs.fuse.userns_mounts_disabled. */
+bool fuse_userns_refused(struct user_namespace *user_ns)
+{
+	return user_ns != &init_user_ns &&
+	       READ_ONCE(fuse_userns_mounts_disabled) != FUSE_USERNS_MOUNTS_ALLOWED;
+}
+EXPORT_SYMBOL_GPL(fuse_userns_refused);
+
 /*
  * This is the path where user supplied an already initialized fuse dev.  In
  * this case never create a new super if the old one is gone.
@@ -1927,9 +1936,15 @@ static int fuse_get_tree(struct fs_context *fsc)
 	struct fuse_conn *fc;
 	struct fuse_mount *fm;
 	struct super_block *sb;
-	struct fuse_chan *fch __free(fuse_chan_free) = fuse_dev_chan_new();
+	struct fuse_chan *fch __free(fuse_chan_free) = NULL;
 	int err;
 
+	if (fuse_userns_refused(fsc->user_ns)) {
+		errorfc(fsc, "Mounting from non-initial user namespace is disabled");
+		return -EPERM;
+	}
+
+	fch = fuse_dev_chan_new();
 	if (!fch)
 		return -ENOMEM;
 
diff --git a/fs/fuse/sysctl.c b/fs/fuse/sysctl.c
index 74eca5ce9a2c..b3340567f517 100644
--- a/fs/fuse/sysctl.c
+++ b/fs/fuse/sysctl.c
@@ -4,6 +4,8 @@
  *
  * Sysctl interface to fuse parameters
  */
+#include <linux/capability.h>
+#include <linux/mutex.h>
 #include <linux/sysctl.h>
 
 #include "sysctl.h"
@@ -20,6 +22,36 @@ static unsigned int sysctl_fuse_max_pages_limit = 65535;
  */
 static unsigned int sysctl_fuse_req_timeout_limit = 65535;
 
+static unsigned int sysctl_fuse_userns_mounts_allowed = FUSE_USERNS_MOUNTS_ALLOWED;
+static unsigned int sysctl_fuse_userns_mounts_locked = FUSE_USERNS_MOUNTS_LOCKED;
+static DEFINE_MUTEX(fuse_userns_mounts_mutex);
+
+static int fuse_userns_mounts_handler(const struct ctl_table *table, int write,
+				      void *buffer, size_t *lenp, loff_t *ppos)
+{
+	struct ctl_table tmp = *table;
+	unsigned int val;
+	int ret;
+
+	if (write && !capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	guard(mutex)(&fuse_userns_mounts_mutex);
+
+	val = fuse_userns_mounts_disabled;
+	tmp.data = &val;
+	ret = proc_douintvec_minmax(&tmp, write, buffer, lenp, ppos);
+	if (ret || !write)
+		return ret;
+
+	if (fuse_userns_mounts_disabled == FUSE_USERNS_MOUNTS_LOCKED &&
+	    val != FUSE_USERNS_MOUNTS_LOCKED)
+		return -EPERM;
+
+	WRITE_ONCE(fuse_userns_mounts_disabled, val);
+	return 0;
+}
+
 static const struct ctl_table fuse_sysctl_table[] = {
 	{
 		.procname	= "max_pages_limit",
@@ -48,6 +80,15 @@ static const struct ctl_table fuse_sysctl_table[] = {
 		.extra1		= SYSCTL_ZERO,
 		.extra2		= &sysctl_fuse_req_timeout_limit,
 	},
+	{
+		.procname	= "userns_mounts_disabled",
+		.data		= &fuse_userns_mounts_disabled,
+		.maxlen		= sizeof(fuse_userns_mounts_disabled),
+		.mode		= 0644,
+		.proc_handler	= fuse_userns_mounts_handler,
+		.extra1		= &sysctl_fuse_userns_mounts_allowed,
+		.extra2		= &sysctl_fuse_userns_mounts_locked,
+	},
 };
 
 int fuse_sysctl_register(void)

-- 
2.53.0

