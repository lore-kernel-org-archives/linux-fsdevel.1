Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535910;
	b=LrSZZ6i4dZH7RMeBG0mMLb3Sveq4QsO3ydlPCclUafSF/9ASj9cLKuFgzztV3clrBjOO
	 kX4WqEp6kLXW/Z3791Fav9nL4uAsQB8bXhQ8OcXASDp6gktkUrad5l6VWWB60lKGzCIfU
	 y5vBTAFxR8bLI4/O4KUWX+RgK2yeZxx4Jw0LVMeSqJZD+PZeePQ7zdDkNZGJPoqbPsRbd
	 KqggSW1+Js+UZiT+1IOgQmN9VQkSwQgYxesxNzVWj6nCpk26BhvNVpUYkEBee/mUsayD1
	 Xe+dqB9n5+WkETyeI+WG3RNpLjqCcc7IK2/RhNK9ysF5dmVOYhbVwPVTTqVl36tiLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535910;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=N9ttPa2kxk3exNPdOrVZROtbYq7FvvZjCk4S4EcnBKY=;
	b=z9oDyrmhbKr+pTIMpAX4CBwMKx6/q1s9zvbt++d8aYQQg2GiGy1uuBmPHIPJjJMoylDf
	 POXco0aauy6zDVHD/EeqozO414WvWtv8Rg+d7idhpYyIMOo8oQr1LFKqJ02yZWJFW2/0w
	 L+d2Vdbvj6rAeTxsmzKwDa8YH7YUUpuxyUOHPrflVmWyt0uPpn5CkTolRShaLswqigiEz
	 +yUgNFCYmm/2U4jQBiYSFAgbADFq4rp41qf9no5ipDObEWL9JDzrcshLXHxt5N6z5bGKR
	 L1ajLzonudWQ7ue6yR6RdwanRDjGI7oxOQWRtDQ/OOYs3L82ChG0CIHIgic90KGb8kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SGccswj8;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA92A606A696;
	Tue, 29 Dec 2026 09:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA92A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SGccswj8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=N9
	ttPa2kxk3exNPdOrVZROtbYq7FvvZjCk4S4EcnBKY=; b=SGccswj8Hqi/EUG/GD
	SDuMNzsYApN2IDnNfSMChO0xUgYIwoNXDT5PtKhws6l7jG4rLy/dUQ0vFKuz1eNI
	LiaSXhgCTfXp3HqyJ6ZkzFcuEu2ZSAPfVlBzLwf+higUTc0DKgU50o2yISTQKUbX
	kNVQU1vDpk+w4QqYWEukSmtSg=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3H3jFejNrIWceRg--.51969S2;
	Tue, 29 Dec 2026 17:17:58 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Forest Huang <foresthhys@163.com>,
	Jan Kara <jack@suse.cz>,
	Ingo Molnar <mingo@elte.hu>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] namei: check protected symlinks on every followed link
Date: Tue, 29 Dec 2026 17:17:56 +0800
Message-ID: <20261229091757.3257183-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H3jFejNrIWceRg--.51969S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJw13ZFW7ZFyxAr1xWFyrXrb_yoWrGw4UpF
	Z0gF98Kws7WFy7WF4xtr4UuryYqasxKrW5JFn5tas7AF9FvFy8KF109ryfZF1akrZxCa4j
	qF4UWw4v9w17WaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UIoGQUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8QZ3fmszesbH5AAA35

pick_link() only calls may_follow_link() when WALK_TRAILING is set,
which identifies the final component of the original pathname.
Intermediate components and the final component of a nested symlink
target skip the check, allowing fs.protected_symlinks to be bypassed
for symlinks in sticky world-writable directories.  Parent-only lookups
are affected as well.

may_follow_link() needs the containing directory's mode and owner, but
link_path_walk() only saves them after the outermost walk finishes.
Refresh both fields from the current parent for each component and
check every symlink that is actually followed.  Keep the final
assignments for may_create_in_sticky() when handling O_CREAT.

Check LOOKUP_NO_SYMLINKS and MNT_NOSYMFOLLOW before may_follow_link(),
so they consistently return -ELOOP for every followed link.  This
preserves the intermediate-component result, but changes the
simultaneous-policy result for a trailing symlink from -EACCES (after
an -ECHILD retry under RCU-walk) to -ELOOP.  The parent inode and mount
idmap are already valid, including during RCU-walk, and
may_follow_link()'s -ECHILD retry behavior is unchanged.  Audit the
active symlink rather than the outermost link when denying a nested
link.

Fixes: 800179c9b8a1 ("fs: add link restrictions")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing:
- Unmodified kernel: A direct symlink stat was denied, but stat of a
  child through the same link succeeded as uid 65534.
- Patched kernel: Child traversal failed with EACCES.
- Patch checks: git apply --check passed. checkpatch --strict
  reported 0 code errors and only local shallow-tree Fixes lookup
  warnings.

Reproducer and logs:
https://gist.github.com/ForestHYS/216cc528a76aea2d0d47f2fb37a95dc6

 fs/namei.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index a08c93369f4f..696bad4294c3 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -1302,7 +1302,7 @@ static inline int may_follow_link(struct nameidata *nd, const struct inode *inode)
 	if (nd->flags & LOOKUP_RCU)
 		return -ECHILD;
 
-	audit_inode(nd->name, nd->stack[0].link.dentry, 0);
+	audit_inode(nd->name, nd->stack[nd->depth - 1].link.dentry, 0);
 	audit_log_path_denied(AUDIT_ANOM_LINK, "follow_link");
 	return -EACCES;
 }
@@ -2013,3 +2013,3 @@
 static noinline const char *pick_link(struct nameidata *nd, struct path *link,
-		     struct inode *inode, int flags)
+		     struct inode *inode)
 {
@@ -2040,13 +2040,11 @@ static noinline const char *pick_link(struct nameidata *nd, struct path *link,
 	last->seq = nd->next_seq;
 
-	if (flags & WALK_TRAILING) {
-		error = may_follow_link(nd, inode);
-		if (unlikely(error))
-			return ERR_PTR(error);
-	}
 
 	if (unlikely(nd->flags & LOOKUP_NO_SYMLINKS) ||
 			unlikely(link->mnt->mnt_flags & MNT_NOSYMFOLLOW))
 		return ERR_PTR(-ELOOP);
+	error = may_follow_link(nd, inode);
+	if (unlikely(error))
+		return ERR_PTR(error);
 
 	if (unlikely(atime_needs_update(&last->link, inode))) {
@@ -2130,5 +2128,5 @@ static noinline const char *step_into_slowpath(struct nameidata *nd, int flags,
 		nd->seq = nd->next_seq;
 		return NULL;
 	}
-	return pick_link(nd, &path, inode, flags);
+	return pick_link(nd, &path, inode);
 }
@@ -2611,5 +2609,7 @@ static int link_path_walk(const char *name, struct nameidata *nd)
 		if (unlikely(err))
 			return err;
 
+		nd->dir_vfsuid = i_uid_into_vfsuid(idmap, nd->inode);
+		nd->dir_mode = nd->inode->i_mode;
 		nd->last.name = name;
 		name = hash_name(nd, name, &lastword);
-- 
2.43.0

