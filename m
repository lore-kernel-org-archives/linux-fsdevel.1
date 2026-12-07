Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654257;
	b=EckOGrPtsqRs/wBBHQRwb6nFTZQBUTJ/mr7V3LyDGCNGeDGUP4n31ebYKwlNMMrtmp5O
	 M2ZCvPWFg3u9vU42O3G/3H72UzFb6Alxo+hTwyE+8TyNCaGxzAVKLIYGsvSTznneEhDHs
	 05sCk0MAJH9I/EQtfeFzNfGIePcAyiDGfy3SgdNTAjakQ98V0p35Q5Wzkyz4nmrjG7kQg
	 UGmC/rGHJJiYH72xwyBY2ffF/+ImRF/c8bA3aDveynLhK4oWbnICCMq5Uivwte1tETL6p
	 WYWPv2W/sUe3naaGzU23MyjS8UfagqoAt41L6utEQthW8aF14hTK3wj1u1/TUaDJJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654257;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fB3WGlLHJJQb8lkhOqCYqVvPdGce8NfV8n0wcqBd15M=;
	b=Izx7CeVCUKcPtdRz9chRXWt8Bl1pMyTEnDWqT03N7C06pTVOM/F1cNz1HBF5bHWc/VvB
	 sp3rjSxahPwBDTZRZROSOQS4iBsNJer7//ePXr24qkEkXb3xDEa+hGUQ+c3c/nh02iBXf
	 8XJkZByVnBwR8zD+yShxBgRpntsVDXBpmOrOUWZdp6MchbHUWVv1mEIwV7qV0YURU/LQ/
	 mHwV2l4dZvgo9y5qTOt2MVPES0KDUspzlaCAmF1stuf12p+tnDioD/Iw4LGC/ArmXgXJR
	 aQcrUNlBLhCPJiLJ7sVhkt0C06WV4+KruTH2uL860g43yL4pc/hjs+Ef+DXTZl2UFOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giEcZsM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A5E606A338;
	Mon,  7 Dec 2026 14:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giEcZsM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F386B1F00A2C;
	Mon,  7 Dec 2026 14:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654257;
	bh=fB3WGlLHJJQb8lkhOqCYqVvPdGce8NfV8n0wcqBd15M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=giEcZsM60wR9I9R2000NFNZ0tOLlC3NNJn/YN5yH1JtO0eGIoAiT8QVDzJYYuLK9A
	 B42eOaRkQwz32/7QFcEQFMb44qcc0KUxsi/ME8ORxgMivMvz7y0N36+SXy/FJJVdvj
	 tywLW9ugk0KfAWG8EtPp4QAgNjL8vnTeEKpslNHQ+qv58OPIFmHgt7+uO0OJcRoxrv
	 ITmgt/QQzJmXtLSm874qF/rlg9fz2SHDA4bIUGTO6vOKCka83eBs9dNeY4I8DhJFiz
	 6ftCKIBQQ7xJITGnTgdwC9FE64W50KuwNgWLhE98hvodKSbCEHfG8H1jobU2SY/NLs
	 WdvxyXfZ7qnPw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:36:55 +0100
Subject: [PATCH RFC v5 2/9] pidfs: add inode ownership and permission
 checks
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
Message-Id: <20261207-work-pidfs-inode-owner-v5-2-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=9136; i=brauner@kernel.org;
 h=from:subject:message-id; bh=9kdxHXTqjQS+akxAwe5YQFqtEhdsaiI7mJEtXmHjvCk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSaUwUdfMxbX/thTSJtYRJ/h0RZ/+wlzc3Bb
 fXbfjtxZrWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbEmgAKCRCOsFbVPuyx
 LRTCD/0YBQ3z0eUm5qUL6/Y5u7NFZeZyagfY/amM7a6+OyarXvyfrsSiEcGzHAziXbchHv6HlPi
 zuHJgfeaxPN8dw8mgXCCJgAegwQcbt5VNSLxNW0/Zc9ctJ+0dFD+SLiOPJGf7tFv3aBetJE5+IT
 V+Qvdn4hSBEoh1M2G1ew4ZrCbbdOKueDve9IXttEv0a7yDJvcO/0rQDURqDvJoi+8qW2rIXd63w
 UZMpig4LI6XpOf8y7ZCBvfQwtxwuWV/cKXztBhr0JRt6VIXSue+32/QkGdCcZ//XmiZxl5Grogf
 luF+Na8jxOZV/eJhW+Sat1d/XjmF7N0cfcm303xJDOV2ro5rmDQSUE8lvBNZiMI4NCoj5KJPu0y
 j3RhyTPN0XGXFazP37P05nbe4a6Ge5pwl++kCq7z0nQhxReZfJCGlxt3OjtnLS1SWxy/ka7ogBJ
 orL4tgTF5jlD7+tds0trzT34sgoFmh2e3JBC1g27SGkC6W+QD+05haA5pkyW66Z6eLziaTqAnV/
 /o9jv5/RBfgZKfMcu/BVC4sn1sUPf1IkkbhQ0B6T0U4tSA4ucXIy4e9MyK/LvG4M3bHynT90iOZ
 8vGxBXsTT7qUNrMPFQxHsJtf9bLsfh610Sx1MS82fQf1jrgiZryvR0NgcPUj9y80wVQ4iaImc15
 e6rDAR2fuJKcFCg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Right now we only support trusted.* xattrs which require CAP_SYS_ADMIN
which doesn't really require any meaningful permission checking. But in
order to support user.* xattrs and custom pidfs.* xattrs in the future
we need permission checking for pidfs inodes. Add baseline permission
checking that can later be extended with additional write-time checks
for specific pidfs.* xattrs.

Make the {u,g}id of the task the owner of the pidfs inode. The ownership
is set when the dentry is first stashed and reported dynamically via
getattr since credentials may change due to setuid() and similar
operations. For kernel threads use root, for exited tasks use the
credentials saved at exit time.

The inode's ownership is dynamically updated via pidfs_update_owner()
which is called from the getattr() and permission() callbacks. It writes
the uid/gid directly to the inode via WRITE_ONCE(). This doesn't
serialize against inode->i_op->setattr() but since pidfs rejects
setattr() this isn't currently an issue. A seqcount-based approach can
be used if setattr() support is added in the future [1].

Save the task's credentials and thread group pid inode number at exit
time so that ownership and permission checks remain functional after the
task has been reaped.

The permission callback updates the inode's ownership via
pidfs_update_owner() and then performs standard POSIX permission checking
via generic_permission() against the inode's ownership and mode bits
(S_IRWXU / 0700).

This is intentionally less strict than ptrace_may_access() because pidfs
currently does not allow operating on data that is completely private to
the process such as its mm or file descriptors. Additional checks will
be needed once that changes.

Link: https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git/log/?h=work.inode.seqcount [1]
Signed-off-by: Christian Brauner <brauner@kernel.org>
---
 fs/pidfs.c | 116 ++++++++++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 100 insertions(+), 16 deletions(-)

diff --git a/fs/pidfs.c b/fs/pidfs.c
index 114d2713a79e..2566b69facdd 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -47,21 +47,30 @@ void pidfs_get_root(struct path *path)
 }
 
 enum pidfs_attr_mask_bits {
-	PIDFS_ATTR_BIT_EXIT	= 0,
-	PIDFS_ATTR_BIT_COREDUMP	= 1,
+	PIDFS_ATTR_EXIT		= (1U << 0),
+	PIDFS_ATTR_COREDUMP	= (1U << 1),
+	PIDFS_ATTR_KTHREAD	= (1U << 2),
 };
 
-struct pidfs_anon_attr {
-	unsigned long attr_mask;
-	struct /* exit info */ {
-		__u64 cgroupid;
-		__s32 exit_code;
-	};
+struct pidfs_exit_attr {
+	__u64 cgroupid;
+	__s32 exit_code;
+	kuid_t exit_uid;
+	kgid_t exit_gid;
+};
+
+struct pidfs_coredump_attr {
 	__u32 coredump_mask;
 	__u32 coredump_signal;
 	__u32 coredump_code;
 };
 
+struct pidfs_anon_attr {
+	struct pidfs_exit_attr;
+	atomic_t attr_mask;
+	struct pidfs_coredump_attr;
+};
+
 static struct rhashtable pidfs_ino_ht;
 
 static const struct rhashtable_params pidfs_ino_ht_params = {
@@ -106,6 +115,9 @@ struct pidfs_attr {
 	};
 };
 
+/* pidfs_attr_cachep is SLAB_HWCACHE_ALIGN so stay within 64 bytes. */
+static_assert(sizeof(struct pidfs_attr) <= 64);
+
 #if BITS_PER_LONG == 32
 
 static DEFINE_SPINLOCK(pidfs_ino_lock);
@@ -409,7 +421,7 @@ static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
 		smp_rmb(); /* pairs with smp_mb__after_atomic() in pidfs_exit() */
 
 	if (mask & PIDFD_INFO_EXIT) {
-		if (test_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask)) {
+		if (atomic_read(&attr->attr_mask) & PIDFS_ATTR_EXIT) {
 			smp_rmb();
 			kinfo.mask |= PIDFD_INFO_EXIT;
 #ifdef CONFIG_CGROUPS
@@ -421,7 +433,7 @@ static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
 	}
 
 	if (mask & PIDFD_INFO_COREDUMP) {
-		if (test_bit(PIDFS_ATTR_BIT_COREDUMP, &attr->attr_mask)) {
+		if (atomic_read(&attr->attr_mask) & PIDFS_ATTR_COREDUMP) {
 			smp_rmb();
 			kinfo.mask |= PIDFD_INFO_COREDUMP | PIDFD_INFO_COREDUMP_SIGNAL | PIDFD_INFO_COREDUMP_CODE;
 			kinfo.coredump_mask = attr->coredump_mask;
@@ -784,6 +796,8 @@ void pidfs_exit(struct task_struct *tsk)
 {
 	struct pid *pid = task_pid(tsk);
 	struct pidfs_attr *attr;
+	const struct cred *cred;
+	unsigned int mask;
 #ifdef CONFIG_CGROUPS
 	struct cgroup *cgrp;
 #endif
@@ -813,17 +827,23 @@ void pidfs_exit(struct task_struct *tsk)
 	 * is put
 	 */
 
-#ifdef CONFIG_CGROUPS
 	rcu_read_lock();
+#ifdef CONFIG_CGROUPS
 	cgrp = task_dfl_cgroup(tsk);
 	attr->cgroupid = cgroup_id(cgrp);
-	rcu_read_unlock();
 #endif
+	cred = __task_cred(tsk);
+	attr->exit_uid = cred->uid;
+	attr->exit_gid = cred->gid;
+	rcu_read_unlock();
 	attr->exit_code = tsk->exit_code;
 
 	/* Ensure that PIDFD_GET_INFO sees either all or nothing. */
 	smp_wmb();
-	set_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask);
+	mask = PIDFS_ATTR_EXIT;
+	if (unlikely(tsk->flags & PF_KTHREAD))
+		mask |= PIDFS_ATTR_KTHREAD;
+	atomic_or(mask, &attr->attr_mask);
 	/*
 	 * Whoever sees that the task is unhashed must see the bit, see
 	 * pidfd_info(). Taking tasklist_lock does not order the two stores.
@@ -851,7 +871,7 @@ static void pidfs_coredump_pid(struct pid *pid,
 	attr->coredump_signal = cprm->siginfo->si_signo;
 	attr->coredump_code = cprm->siginfo->si_code;
 	smp_wmb();
-	set_bit(PIDFS_ATTR_BIT_COREDUMP, &attr->attr_mask);
+	atomic_or(PIDFS_ATTR_COREDUMP, &attr->attr_mask);
 }
 
 void pidfs_coredump(const struct coredump_params *cprm)
@@ -864,6 +884,50 @@ void pidfs_coredump(const struct coredump_params *cprm)
 
 static struct vfsmount *pidfs_mnt __ro_after_init;
 
+static int pidfs_update_owner(struct inode *inode)
+{
+	struct pid *pid = inode->i_private;
+	struct task_struct *task;
+	struct pidfs_attr *attr;
+	const struct cred *cred;
+	unsigned int mask;
+
+	VFS_WARN_ON_ONCE(!pid);
+
+	attr = READ_ONCE(pid->attr);
+	VFS_WARN_ON_ONCE(!attr);
+
+	guard(rcu)();
+	task = pid_task(pid, PIDTYPE_PID);
+	if (task) {
+		/* Kernel threads don't have an owner. */
+		if (unlikely(task->flags & PF_KTHREAD))
+			return -EPERM;
+		cred = __task_cred(task);
+		WRITE_ONCE(inode->i_uid, cred->uid);
+		WRITE_ONCE(inode->i_gid, cred->gid);
+		return 0;
+	}
+
+	/*
+	 * During copy_process() with CLONE_PIDFD the task hasn't been
+	 * attached to the pid yet so pid_task() returns NULL and there's
+	 * no exit information as the task obviously hasn't exited. If
+	 * copy_process() fails it never will be. Nobody owns the inode
+	 * then.
+	 */
+	smp_rmb(); /* pairs with smp_mb__after_atomic() in pidfs_exit() */
+	mask = atomic_read(&attr->attr_mask);
+	if (!(mask & PIDFS_ATTR_EXIT))
+		return -ESRCH;
+	if (unlikely(mask & PIDFS_ATTR_KTHREAD))
+		return -EPERM;
+	smp_rmb(); /* pairs with smp_wmb() in pidfs_exit() */
+	WRITE_ONCE(inode->i_uid, attr->exit_uid);
+	WRITE_ONCE(inode->i_gid, attr->exit_gid);
+	return 0;
+}
+
 /*
  * The vfs falls back to simple_setattr() if i_op->setattr() isn't
  * implemented. Let's reject it completely until we have a clean
@@ -879,6 +943,9 @@ static int pidfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 			 struct kstat *stat, u32 request_mask,
 			 unsigned int query_flags)
 {
+	struct inode *inode = d_inode(path->dentry);
+
+	pidfs_update_owner(inode);
 	return anon_inode_getattr(idmap, path, stat, request_mask, query_flags);
 }
 
@@ -890,10 +957,22 @@ static ssize_t pidfs_listxattr(struct dentry *dentry, char *buf, size_t size)
 	return simple_xattr_list(inode, &pid->attr->xattrs, buf, size);
 }
 
+static int pidfs_permission(const struct mnt_idmap *idmap, struct inode *inode,
+			    int mask)
+{
+	int ret;
+
+	ret = pidfs_update_owner(inode);
+	if (ret)
+		return ret;
+	return generic_permission(&nop_mnt_idmap, inode, mask);
+}
+
 static const struct inode_operations pidfs_inode_operations = {
 	.getattr	= pidfs_getattr,
 	.setattr	= pidfs_setattr,
 	.listxattr	= pidfs_listxattr,
+	.permission	= pidfs_permission,
 };
 
 static void pidfs_evict_inode(struct inode *inode)
@@ -952,7 +1031,10 @@ static struct pid *pidfs_ino_get_pid(u64 ino)
 	attr = READ_ONCE(pid->attr);
 	if (IS_ERR_OR_NULL(attr))
 		return NULL;
-	if (test_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask))
+	if (atomic_read(&attr->attr_mask) & PIDFS_ATTR_EXIT)
+		return NULL;
+	/* Not attached yet, e.g., during copy_process() with CLONE_PIDFD. */
+	if (!pid_has_task(pid, PIDTYPE_PID))
 		return NULL;
 	/* Within our pid namespace hierarchy? */
 	if (pid_vnr(pid) == 0)
@@ -1136,7 +1218,8 @@ static struct dentry *pidfs_stash_dentry(struct dentry **stashed,
 					 struct dentry *dentry)
 {
 	int ret;
-	struct pid *pid = d_inode(dentry)->i_private;
+	struct inode *inode = d_inode(dentry);
+	struct pid *pid = inode->i_private;
 
 	VFS_WARN_ON_ONCE(stashed != &pid->stashed);
 
@@ -1144,6 +1227,7 @@ static struct dentry *pidfs_stash_dentry(struct dentry **stashed,
 	if (ret)
 		return ERR_PTR(ret);
 
+	pidfs_update_owner(inode);
 	return stash_dentry(stashed, dentry);
 }
 

-- 
2.53.0

