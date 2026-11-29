Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795930722;
	b=f8o4xl3KeRKnLgrR6ZGsYb+fnC9I6j0LZUJdWm1efT/wrGUI5KXV2wueNLxYOHC9VokW
	 gI2zv3RZpVPaKNMAmcFn01r1FY3ICoY5T622tnGsQT1z90ovGCgBKzB2I17iWuZfIuJpU
	 pj5CxfeQtMs/WMfc5bHpNqOEkgzfDbUYs0PTyc5FSkPmy4CXBwaz2bEWdllCCX5WOeKn6
	 fQRJsmoyy/7rQungK7gqmLzG73x1vLdLT2iGKVXfrGR6sE/JEaAz/YBzL8Ul0C5p2tWc0
	 zpbZ1cgBgsYjDbKyks28Pidw85RaJ+ffmiHRXkbaFvj6LOWTQSE17jDFceEn40QXoDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930722;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/GSd5sYbZBMRWy5521eiSHCiqv3Csr6co0jP6ue7xdg=;
	b=rtZaLdQ6sDEW2MiNR4EHiUEkre2R8KScMfM1ey2tpzsJxi/z4Sc5Rh7Csev4hQ42oOe5
	 LzIsEyG0adfDGVOWGOpCrhIudb8t+JzbQ5O42MVknZ/VH6Trk3Iy7lROOMwNep/ofmL3v
	 3jf3ZvgMXnYSCmsQIyJL8/0EH5NW6Wf5pygSqp+TRjthrzTPa4tctLSkDSjBMK09ocOhp
	 uVOns3pHt10ggLvgnYX1aXbLI7KlEGxWJE+7A/zURxwhFPWLyFr654R+sXbt/oTK0Zn66
	 IEJRnpzzS/EyRxeU2BY/hp1628RrjKw+olo2QVex9eUq80rUYJQur7kNUtBkmWKLnWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bug9U7tN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E14E606A31C;
	Sun, 29 Nov 2026 05:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bug9U7tN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795930721;
	b=1mYubUrhNJRnadrRPmhYj8UygBps1GOFXDPHN/w5mH3cl03Euin4EOhTGoQDXVIXulKd
	 lx/CFMyjdWrc5UY1/aMvjjjZujPSORTwWoUlqFzZOiveEYp6Hd12g8nLna5yoyJsCOXdv
	 vESsD7sPs2255n6E7Zmq3nh+h68EtoP/lo957PRDSJ4wrG+ht6dwkWd0W1hU6tEPXmHBZ
	 +GeOcXmEZ22+JzrkjdlePKtk/S1QYkdJx3ixWoXbzCjDCwxTsZliN7qmVA7N/bQJ+LuhT
	 5UCTpdtAdBuXkCjKgjjzHAWBn/TYk6YjV/hue9QpBFv1a94dKfpbSGVszMGexfHV/ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795930721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/GSd5sYbZBMRWy5521eiSHCiqv3Csr6co0jP6ue7xdg=;
	b=PQSbTUHMroOpbFcHInxBFGYNoRVEfspyb6tFKZx+I+lrlJsLCufUPbJaSlU45wuS3/KU
	 ijz2Wws1peeHeD+kjHn9ZXqdiRIcXosfnWf3XkcyFFlF3f0AznkGQudKdo0D8E2HOFIBf
	 AHNPf3NwRqv05rNjxzONOSJsS+rWj8BAmMfuIM+xKCIsDBOo4H1/GpX4kEdmDyC09kTL2
	 Tntx6yKDBXrUSyTvCCUZuLTpLTPMPSxRJn8emrWA82jjChRbhRzo5/CAOMFQNlc1hRVx3
	 8sZjF3tAjtx9zW56Ttb9j7eaOkSjk8lP3KtMLRRs8Lc+dcdg5xXMghau7U/ge83cbPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F8B71F00899;
	Sun, 29 Nov 2026 05:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795930721;
	bh=/GSd5sYbZBMRWy5521eiSHCiqv3Csr6co0jP6ue7xdg=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=bug9U7tN/R1Afbv4PknJM0Aloc20wPzFXJBIe/5mugNvH7R888N0jdJlQ06kyBpo0
	 Kjs+zgUYXbohKnXzHfwUKBA22dKP/YkFHUBqm4gKXgCcWyiSjrsjb4ZMR0iNYOUtMh
	 weYs8W7QxRCjchrObRzo9KaiKeDucfYXSkrEqfcZ8ScJ1p0QJAChG8zF560N5yTJ94
	 TmLr+nK8MO0reHXLonUlW/nTd+G3lvJjelcTnUkwQAdzPvPgf1KFvkY4ZLbVFf9teK
	 9MZDm1NGidN4aNYghAmOpInyTSuW6w7PvsVFnBS4Q+sfQj6J0mbGQN2DH6gB0oGmn9
	 pjL+hz+o32Krg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5F8D4E349;
	Sun, 29 Nov 2026 05:38:24 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 29 Nov 2026 05:31:12 +0000
Subject: [PATCH 6.6.y] fs: don't silently unmount busy mounts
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
Message-Id: <20261129-mount-66-v1-1-1ae5787f1784@certik.com>
X-B4-Tracking: v=1; b=H4sIAJ+4C2sC/zWMQQ7CIBAAv9Ls2a0FIo1+xXgAulqMgmGp0TT9u
 2DT40wmMwNT8sRwamZI9PbsYyggdg240YQboR8Kg+ykFkIe8RmnkFFrJKU6Iw+96g1ByV+Jrv7
 zX51Bt7r9wmXVPNk7uVw3NbSGCW0ywY1VMYUhx/jA6vfbHpblB6uDxCecAAAA
X-Change-ID: 20261129-mount-66-e330a25737ae
In-Reply-To: <2026101215-sniff-providing-9de9@gregkh>
References: <2026101215-sniff-providing-9de9@gregkh>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795930271; l=10224;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=qwF5ppMxWNAE3e6Kc+gHQZ+nJXyuT4Md0eHstMnp6Yw=;
 b=bLXY6EJNSaPUKg1uNa9bz+WtRAUoZ24az6irufwKzoXKdA+fk1FlK2wfh9qBTCuGtHbI1lN/B
 rAedl/HnoYQAx+5u+y12lk1u/14xQ4Wj5CX+47mmGwyApJoKZY6I+9x
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Christian Brauner <brauner@kernel.org>

commit 6857e209015f95be7a8f19a9cd5dac345b9b9859 upstream.

The propagate_mount_busy() helper exists to decide whether a synchronous
can suceed. It does that by looking at the copies of the victims in the
mounts its parent propagates to. One of those functions from propagation
hell.

It skips a copy that has child mounts except for the case of a single
child mount covering the copy's root. That algorithm used to be exact.
It isn't anymore.

Originally only childless copies were unmounted during propagation.
And 1064f874abc0 ("mnt: Tuck mounts under others instead of creating
shadow/side mounts.") ended up adding covered mounts to both sides in
one go.

Along came 99b19d16471e ("mnt: In propgate_umount handle visiting mounts
in any order") and that started to unmount more than before:

[1]: A copy of a mount is unmounted when each of its children is either
     its overmount or a copy of the victim itself. In the former case
     the overmount gets reparented. In the latter case the copy of the
     victim will end up being unmounted.

So propagate_umount() ended up being rewritten without adjusting
propagate_mount_busy(). And currently propagate_mount_busy() doesn't
look at copies of the victim that have two or more children nor a single
child that is not the overmount.

So any such copy in [1] is not checked for
references. The result is that a synchronous unmount succeeds, pulling
out a mount that is still in use.

A container can run into this with its own mounts. The host shares a
tree with the container and the host has a mount in that tree:

  mount -t tmpfs none /mnt
  mount --make-shared /mnt
  mount -t tmpfs none /mnt/a

The container's /mnt is a slave copy of the host mount. The container
now takes a detached copy of the tree and mounts that copy beneath its
propagated copy of /mnt/a and keeps the file descriptor to the tree
open:

  unshare -m --propagation unchanged
  mount --make-rslave /
  fd = open_tree(AT_FDCWD, "/mnt", OPEN_TREE_CLONE | AT_RECURSIVE)
  move_mount(fd, "", AT_FDCWD, "/mnt/a", MOVE_MOUNT_BENEATH)

  grep /mnt /proc/self/mountinfo
  775 355 ... /mnt ...     master:646
  777 775 ... /mnt/a ...   master:646
  776 777 ... /mnt/a ...   master:647
  778 777 ... /mnt/a/a ... master:647

The now attached tree (777) is now mounted beneath the container's copy
of /mnt/a. That's also where the host mount sits (as seen from the host
mount namespace). So the propagated copy (776) of the host's mount is on
top of its root and the copy of that (778) is inside it. Now the host
runs:

  umount /mnt/a

and it succeeds. The moved tree tree and the copy inside of it are gone
from the container. Now only the propagated copy is left and it got
reparented to where it was before:

  grep /mnt /proc/self/mountinfo
  775 355 ... /mnt ... master:646
  776 775 ... /mnt/a ...

But the file descriptor still refers to the moved tree. So a synchronous
umount detached a mount that is still in use.

Teach propagate_mount_busy() the same checks that propagate_umount()
does. It now checks for a single victim mount without children
for which it can assume that MNT_LOCKED is cleared on every copy like
propagate_umount() does. The copies form chains. IOW, when a copy itself
receives propagation from the victim's parent then the mount at the same
mountpoint inside that copy is a copy as well. Whether a mount receives
propagation from the victim's can simply be checked by walking its
masters. Walk each chain once from its top so we are sure that nested
copies stay linear. Check every reference once of every copy that gets
unmounted.

Link: https://patch.msgid.link/20260923-work-mount-fixes-v1-5-f424cf8d3242@kernel.org
Fixes: 99b19d16471e ("mnt: In propgate_umount handle visiting mounts in any order")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ adapted to 6.6.y: identify overmounts by their root mountpoint ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.6 has no m->overmount, so this follows the 6.12.y backport
97c9ca40b67e: overmounts are found by comparing the child's mountpoint
with the parent's root, the refcount check counts the allowed children
that pin the parent, and the now unused find_topper() goes away. I
also dropped the comment lines that name trim_one(), trim_ancestors(),
handle_locked() and Documentation/filesystems/propagate_umount.txt,
since 6.6 has none of them.

Tested on v6.6.163: W=1 build of fs/pnode.o, base vs patched, no new
warnings. In a KVM guest, the existing mount propagation selftest fails
its busy-copy check on base and passes with the patch. A manual test
with a shared peer showed umount refused while a file on the peer was
open, and propagated once it was closed. Only the single-peer case was
exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 fs/pnode.c | 117 ++++++++++++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 85 insertions(+), 32 deletions(-)

diff --git a/fs/pnode.c b/fs/pnode.c
index e4d0340393d5..daf19052d60f 100644
--- a/fs/pnode.c
+++ b/fs/pnode.c
@@ -331,21 +331,6 @@ int propagate_mnt(struct mount *dest_mnt, struct mountpoint *dest_mp,
 	return ret;
 }
 
-static struct mount *find_topper(struct mount *mnt)
-{
-	/* If there is exactly one mount covering mnt completely return it. */
-	struct mount *child;
-
-	if (!list_is_singular(&mnt->mnt_mounts))
-		return NULL;
-
-	child = list_first_entry(&mnt->mnt_mounts, struct mount, mnt_child);
-	if (child->mnt_mountpoint != mnt->mnt.mnt_root)
-		return NULL;
-
-	return child;
-}
-
 /*
  * return true if the refcount is greater than count
  */
@@ -394,20 +379,95 @@ bool propagation_would_overmount(const struct mount *from,
 	return false;
 }
 
+/* Does @m receive propagation from @parent? */
+static bool receives_from(struct mount *m, struct mount *parent)
+{
+	if (m == parent)
+		return false;
+	for (; m; m = m->mnt_master)
+		if (m == parent || peers(m, parent))
+			return true;
+	return false;
+}
+
+/*
+ * Does @m receive propagation from the victim's parent as well? If so, then
+ * the mount at the victim's mountpoint inside of @m is a umount candidate as
+ * well. So it's the next candidate in the chain. Otherwise the chain ends at
+ * @m.
+ */
+static struct mount *next_candidate(struct mount *m, struct mount *victim)
+{
+	if (!receives_from(m, victim->mnt_parent))
+		return NULL;
+	return __lookup_mnt(&m->mnt, victim->mnt_mountpoint);
+}
+
+/*
+ * Would propagate_umount() pull out a mount of the chain of candidates that
+ * starts at @c, and does that mount have references beyond its own?
+ *
+ * A copy of the victim gets unmounted when each of its children is
+ * the next candidate in the chain or its overmount, unless the next
+ * unmount candidate is not its overmount and some unmount candidate further
+ * down has a child outside the chain.
+ */
+static bool chain_busy(struct mount *c, struct mount *victim)
+{
+	struct mount *m, *n, *next, *deepest = NULL;
+	bool above;
+
+	/* the deepest candidate with a child outside the chain */
+	for (m = c; m; m = next) {
+		next = next_candidate(m, victim);
+		list_for_each_entry(n, &m->mnt_mounts, mnt_child) {
+			if (n != next && n != victim) {
+				deepest = m;
+				break;
+			}
+		}
+	}
+
+	above = deepest != NULL;	/* @deepest is at or below @m */
+	for (m = c; m; m = next) {
+		bool goes = true;
+		int count = 1;
+
+		next = next_candidate(m, victim);
+		list_for_each_entry(n, &m->mnt_mounts, mnt_child) {
+			if (n != next && n->mnt_mountpoint != m->mnt.mnt_root &&
+			    n != victim) {
+				goes = false;
+				break;
+			}
+			count++;
+		}
+		if (goes && next && next->mnt_mountpoint != m->mnt.mnt_root &&
+		    above && m != deepest)
+			goes = false;
+		if (m == deepest)
+			above = false;
+		if (goes && do_refcount_check(m, count))
+			return true;
+	}
+	return false;
+}
+
 /*
  * check if the mount 'mnt' can be unmounted successfully.
  * @mnt: the mount to be checked for unmount
  * NOTE: unmounting 'mnt' would naturally propagate to all
  * other mounts its parent propagates to.
- * Check if any of these mounts that **do not have submounts**
- * have more references than 'refcnt'. If so return busy.
+ * Check if any of the mounts that propagate_umount() would pull out
+ * along with it have more references than their own. If so return busy.
  *
  * vfsmount lock must be held for write
  */
 int propagate_mount_busy(struct mount *mnt, int refcnt)
 {
-	struct mount *m, *child, *topper;
 	struct mount *parent = mnt->mnt_parent;
+	struct dentry *mp = mnt->mnt_mountpoint;
+	struct mount *m;
 
 	if (mnt == parent)
 		return do_refcount_check(mnt, refcnt);
@@ -420,23 +480,16 @@ int propagate_mount_busy(struct mount *mnt, int refcnt)
 	if (!list_empty(&mnt->mnt_mounts) || do_refcount_check(mnt, refcnt))
 		return 1;
 
+	/* the candidates are the mounts at @mp below the receivers */
 	for (m = propagation_next(parent, parent); m;
-	     		m = propagation_next(m, parent)) {
-		int count = 1;
-		child = __lookup_mnt(&m->mnt, mnt->mnt_mountpoint);
-		if (!child)
-			continue;
+	     m = propagation_next(m, parent)) {
+		struct mount *c = __lookup_mnt(&m->mnt, mp);
 
-		/* Is there exactly one mount on the child that covers
-		 * it completely whose reference should be ignored?
-		 */
-		topper = find_topper(child);
-		if (topper)
-			count += 1;
-		else if (!list_empty(&child->mnt_mounts))
+		/* each chain once, from its top: skip receivers that are candidates */
+		if (!c || (mnt_has_parent(m) && m->mnt_mountpoint == mp &&
+			   receives_from(m->mnt_parent, parent)))
 			continue;
-
-		if (do_refcount_check(child, count))
+		if (chain_busy(c, mnt))
 			return 1;
 	}
 	return 0;

---
base-commit: e2bb30811e063ce0db964484357973b855b06572
change-id: 20261129-mount-66-e330a25737ae

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


