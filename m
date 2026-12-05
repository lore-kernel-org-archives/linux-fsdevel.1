Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796431381;
	b=EL6cmOnfqDZd3ai33Jam8Bz5IjYvGej78fxG1juca4PADS6ymTTd+g9/E4/H5au1+VqS
	 4+am8m+izgIbeiolgmYjCWSqmW8wnQzjnoHAaPUcJpnS6PdVdOaT3Kf1csmogbvvQf1Lo
	 598vtk3dE7Y1jPPpkR2TxA3wW40UuhqptQXGFYqV0h6zBricMP5pZc9RLPMyKQtGeXmhj
	 OzEL7pt07IVnsZAIPDAWTdAPbztvOi8s8r8Gnlkb1eSPUqn1lSR65Cgr7j+Sbve/lTLO9
	 +WA4JvfIUG4hMzAzyaqX4RQEureEMDQXMnvdDtZRSfAKxg2ujxhp9biyBnGSm1YQeUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431381;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vDfxooCf0zcvlfJXMimGCHrxCnd0lYpCjyvpI2zTHPw=;
	b=27DjAB3Ksw3K4fq1I+itT1A39yWYg2rTnuhVfKjHg+6yI9ROWKZX2IhQPlf42e3PC8mN
	 jHCesLJt95FsNwkBADHzzAjYxC73Wko1IHZOOFwxnvfVBnl0rcjyPgPSOKkE0aUYZ7zrc
	 tgu4SSirFqDhOZRvN5p3uRevJAh+oN6e51nVwh1WhrasC6ZZE/wutF0/8d9OTX/UrgK/n
	 chgxh4HqvWJ+1SsT4McDE5T0VvNVV9oUdtbKyX6zBpykx//W6fZD0kJhoE2yelzp6mWgb
	 o2Od1GeyuZ8IoafLnYISn74ZV6yG+cwI0tu6XFPHIx6kXt+huXza8L8dZPl2fv/uXiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1my3GYe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04B5606A32D
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 00:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1my3GYe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796431380;
	b=OKhLtvQxrDoQMIGIX3CPfwN3ZUkoLfpAdVaD93AG+GVFhJSt4O6rVzyNJUY4HvaXimqt
	 p0u9V8cjp5L6k3HKnbFGKvGbC5SKL2+XQ8HPTxuaIQcEjKoUIzPgTfD3ZoIqKqak9xgra
	 lIudDs5tAj195D0vgEKypOIoXL1p+QVqW91WT6TUv6yQTZ7QD2WGziuCBEuw6vdBej2bI
	 BoMkm33N56TywlAPnmis0TDNFSLwrtsl53qbrviZ+XQAj+sgFety+B9LWpUjermonNYYw
	 1tWpp+b/fDL8Rf2o8riJY6IP6qFZRDyfaPy2bKBNRqBcoUdOT5/ra0X49L5MfKHuPjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796431380;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vDfxooCf0zcvlfJXMimGCHrxCnd0lYpCjyvpI2zTHPw=;
	b=tdDtdTGjDQeevjmkRLwP8eyb3rvCNLRXUMULNPtNWA3uWa5qvp72ikjdqFzjfoC9Gcnt
	 8v3kThy3KNCQPfiNyfxh2uAcZfvN2gNb9/yGnLZtNcHpnzyJ1kCuXzpbGuBqsGgvAhQD+
	 hHuvPwWcgSTR1wRl4xlX72SszE8SaWgsRKcJ9T40BxMhY1ZdUrHTrtTtCQBE7IrUxLDBb
	 Fdd82D+x9VGyEkM7HZRbn+4phuUR20hpj1yMC8ddKJVggaYSD/HBYc5sCor3NwGbcBXDW
	 CxzcIDTrq00gLPROM7jqLQUMVcB5QG3gAvILOKdIRTWmt68qAYat9bsyrwoDVQXPiLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A0561F00A10;
	Sat,  5 Dec 2026 00:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796431380;
	bh=vDfxooCf0zcvlfJXMimGCHrxCnd0lYpCjyvpI2zTHPw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=d1my3GYeVw6T82Vx63My81N9w82xGm5/bPBGAbTt8LIJiCdOKFcC4F2LHha6bbzFy
	 5iHOh/WssR1Y7Mo6THwfNKTnUMY7GYMVuGXyuxJwX9cCYxKQqwHzJsAML16a2GY3CA
	 pYJf/Y2bGxd4Y4cGNu4zbWjBVVfvef64Wp4Y+9ENBMd+XI/jf06VmdEg3aBgKI8q/y
	 R3THn5rYaTWu7iEWYoVfLGUBlLoU/fItAj76N/nTfIxV265AR8SDubeOZPKKxIL8wn
	 PlXZy+i2+6o3fjPVSdiM3ZkQ0Lp9/dqsT1C2j7n9D82REkRBV5lJ45u/L2oK1EVB85
	 1/wRbvOMkt4RQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80A5B500F0;
	Sat,  5 Dec 2026 00:42:59 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 08:42:57 +0800
Subject: [PATCH] namespace: clear DCACHE_MOUNTED on live cant_mount
 dentries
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
Message-Id: <20261205-patch-vfs-maybe-free-mountpoint-v1-1-3513519288ae@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNwQ6CMBBEf4Xs2VWoARN/xXDYlq2sgbZpC9EQ/
 t2ihzm8yeTNBomjcIJ7tUHkVZJ4V6A5VWBGck9GGQqDqlXXqLrFQNmMuNqEM300o43MOPvF5eD
 FZVRNba/djWw3tFAsIbKV9+/h0f85LfrFJh/aY6EpMepIzoxHVdSXkjNNE+z7F5vYvhqhAAAA
X-Change-ID: 20261205-patch-vfs-maybe-free-mountpoint-210f367af6d5
To: Christian Brauner <brauner@kernel.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>, Alexander Mikhalitsyn <alex@amutable.com>, 
 Aleksa Sarai <cyphar@cyphar.com>, linux-fsdevel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431378; l=4952;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=RdROSWI1AGJGbdxaPI5mjjUqSnxSkHxSXgpSEr6Ivtw=;
 b=JCeCT2wlZJs3AZ3D7xZTW9sZqvX1jBPlB4hHhE4/w6/v2U01mgffejc4JKDWW4BgHbecI0Azc
 LWoPe0oat50A3xf15G/H5toA/etbYP0f5FiECYsSMsBkqzjcORrPP5a
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

Commit 5e7c8942012b ("namespace: don't reveal overmounted dentries that
lost their mounts") changed maybe_free_mountpoint() to skip clearing
DCACHE_MOUNTED whenever cant_mount(dentry) is set, so that removed names
continue to enter __traverse_mounts() and fail.

However, DCACHE_CANT_MOUNT is also set on live dentries that are not
unlinked, including ephemeral procfs files under /proc/<pid>/fd, fdinfo,
map_files, and net, /proc/self, /proc/thread-self, and HFS resource
forks. Since commit aad0a8ec0312 ("namespace: allow bind mounts of
ephemeral procfs files again") dropped the cant_mount() check from
d_set_mounted(), attach_recursive_mnt() can pin such a dentry with
get_mountpoint(). When unpin_mountpoint() calls maybe_free_mountpoint(),
the mountpoint is unhashed and freed while DCACHE_MOUNTED remains set.

A subsequent get_mountpoint() on the same still-linked dentry sees
d_mountpoint(dentry) with !d_unlinked(dentry), finds no entry in
lookup_mountpoint(), receives -EBUSY from d_set_mounted(), and loops
indefinitely while holding namespace_sem for writing. This hangs
tools/testing/selftests/filesystems/mount_cycle/procfs_source_test in
no_tuck_beneath_fdinfo_copy and blocks unrelated readers of
/proc/self/mounts on namespace_sem.

Clear DCACHE_MOUNTED in maybe_free_mountpoint() whenever
!cant_mount(dentry) || !d_unlinked(dentry), keeping the flag only for
removed names that are both cant_mount() and d_unlinked(). Removed names
are unhashed by __detach_mounts() before mounts are detached and are
never root dentries, so they keep DCACHE_MOUNTED as intended. Checking
d_unlinked() matches d_set_mounted() and get_mountpoint() (including for
IS_ROOT() dentries), while keeping !cant_mount(dentry) ensures dentries
dropped by d_invalidate() still clear DCACHE_MOUNTED so find_submount()
terminates.

Fixes: 5e7c8942012b ("namespace: don't reveal overmounted dentries that lost their mounts")
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
Found and prepared with the assistance of an AI coding assistant.

Based on vfs.git vfs.all (d8d9179592a5), which integrates both
5e7c8942012b (vfs-7.5.mount) and aad0a8ec0312 (vfs.fixes); also verified
to apply cleanly to vfs-7.5.mount (63fab288c315). No Cc: stable tag is
included because commit 5e7c8942012b is not yet in a released kernel.

Verification:
- Built out-of-tree for arm64 with gcc 12.2.0 (CONFIG_PROVE_LOCKING=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_DETECT_HUNG_TASK=y,
  CONFIG_SOFTLOCKUP_DETECTOR=y, CONFIG_FUSE_FS=y): 0 warnings on normal
  build and make W=1 fs/namespace.o.
- Booted in QEMU (qemu-system-aarch64 -M virt -smp 4, Linux 7.4.0-rc4+
  aarch64) and ran:
  - tools/testing/selftests/filesystems/mount_cycle/procfs_source_test:
    10/10 passed (previously livelocked in no_tuck_beneath_fdinfo_copy
    holding namespace_sem).
  - tools/testing/selftests/filesystems/mount_cycle/detach_mounts_test:
    11/11 passed.
  - tools/testing/selftests/filesystems/fuse/unlink_reval_test:
    4/4 passed.
  - Remaining mount_cycle tests: mount_cover_test (11/11),
    unheld_umount_test (5/5), unmounted_tree_test (5/5),
    overmount_reparent_test (1/1), overmount_ns_file_test (1/1),
    nsfs_rbind_loop_test (1/1), locked_handle_test (3/3), and
    loop_cycle_test (5 passed, 6 skipped due to optional holder/fs
    configs not enabled in the minimal VM config).
  - 0 warnings, lockdep splats, hung tasks, or softlockups in dmesg.

Scope limitations:
- Built and runtime-tested on arm64 QEMU only (not x86_64 or other
  architectures); CONFIG_KASAN was not enabled; 6 optional-config
  subtests in loop_cycle_test were skipped.
---
 fs/namespace.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 1b163c7f5189..e9282af4db96 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -976,14 +976,15 @@ static int get_mountpoint(struct dentry *dentry, struct pinned_mountpoint *m)
  *
  * A removed name keeps DCACHE_MOUNTED so that a walk which found the
  * name earlier continues walking mounts and fails. The bit dies with the
- * dentry or in d_delete().
+ * dentry or in d_delete(). Live dentries that also carry DCACHE_CANT_MOUNT
+ * (such as ephemeral procfs files) are not unlinked and must clear it.
  */
 static void maybe_free_mountpoint(struct mountpoint *mp, struct list_head *list)
 {
 	if (hlist_empty(&mp->m_list) && hlist_empty(&mp->m_covers)) {
 		struct dentry *dentry = mp->m_dentry;
 		spin_lock(&dentry->d_lock);
-		if (!cant_mount(dentry))
+		if (!cant_mount(dentry) || !d_unlinked(dentry))
 			dentry->d_flags &= ~DCACHE_MOUNTED;
 		spin_unlock(&dentry->d_lock);
 		dput_to_list(dentry, list);

---
base-commit: d8d9179592a52044a52591b31b914cfc0edbf36d
change-id: 20261205-patch-vfs-maybe-free-mountpoint-210f367af6d5

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


