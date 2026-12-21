Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892203;
	b=dvT9MAr2Jojd4Yx3YyFr6h1ufT0nZMwVXoJHMVyRtFtB76xXW1E5fC1hAPPPUzl9yG/D
	 F0jc4dM6KuRV46pub+1jFLbgoN6dhgnoU2ZcTJRX1CHFExsGB98U1f/jMFHwPzHEyfOR1
	 KExDPtpchf5jRZZqTGpArQVR1IGKbebarPfeHbHec4IbptmpYov0s0TuCUwMkzu+8B9mi
	 B42DRvEbCYMYQQjxbKfO07rFwpBp+QQaKBL9m9RnOfP5EikeyQocAA5OnMROWVrDDAXMf
	 fo7yCBbJuza9oK3NhZy2xdsrQY7vWm5BgTxYksBHBNJDHHpfwDA6tT+pjkeuxR3RenA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892203;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3f6QeEVRexB0wykHpdmVuBRaiVFU0/7CgYhtZ0X4i9U=;
	b=qQEFVMpcBn1ktU9vAF3sMJLdAnQaHxwpAC93tF41zpfpUcIS0x3VfQux2muEIBy8zenY
	 TkEwS5U5E0Xf8kKwEQCGRmyfpQHyHN2tOZ8GZ1JvlRNU4bjKS1r+lvXaf2c1LS+USy2gn
	 XR4cmXVVT+B43EpghtevdvlUC5cwxFYbvCmyXHE9cKkg0nK4Wf7n0rMoKe8PVtEz9qasl
	 2FQhGesZRV45tXR2zQ3SH9ZQAdg05qvRxvu9kIrr3L0YQ1RETYOcrrQAcAwqfreMVlb3M
	 gEcNOISZKLUS9ZCICqydsz98zIkVhnV+U30qakSC/tf9LcWXeaGfSmrjF1fdNfTajbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAOk7Ucr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8786C606A333
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAOk7Ucr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06421F000D9;
	Mon, 21 Dec 2026 22:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892203;
	bh=3f6QeEVRexB0wykHpdmVuBRaiVFU0/7CgYhtZ0X4i9U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lAOk7Ucrwgpvb7usSw+B0E+8V7XbZzZ5zvGsA/AyD0guoDKJvjKPTLzhilYJWv86d
	 nvrFrEIVk8D/7Hkt8tPOkORXW5LCcI8bJNkrCLs/iubtKqwcNLZC0uwNXGGaBz+jJL
	 MnrrNG0f+R/k0/Ce2TQir7nScAYzg9KrtwZxmV57sAzV5f8b5sojU2I3tqGqqyiMu6
	 8p0LMgp08V1/tZ0GS0TrwOZHSAchz5RduXyudihtCrImriUeFVfqMiDgY02muY9WAa
	 S1SAeSOv8zc1JO07bJ/LxYZs4qrizwmS2o6oW4vy7LWM4yDpahkOcKx7ycj0R/e3Pt
	 iIfNMJ+50+HVQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:41 +0100
Subject: [PATCH RFC 22/30] afs: freeze the reference count in afs_unlink()
 and afs_rename()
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
Message-Id: <20261221-work-dentry-atomic-v1-22-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2638; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0zLUdOOV6m2JHyVIy4/LVCZhvAxE5FXpsse99gkAf9Y=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagNrS2AuRXbTQTvZ9WJ9nPWHglP65ZDcwiAW
 Odx2qXDR7uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoDQAKCRCOsFbVPuyx
 LYpfEAC8Sa5caqVANnm9/gIl7Xs8QKqeCWrtfHt0lkfZQvC35wyY5EdxTPxk1Mx7aDpV974qJIE
 HmBw5EcLr4Aujiy6RIwumJ4zHBylb+0GzilBDkFKfGlAaGgHk0Rzq39N/VDfLFCVR8WfhavkZyH
 u4SvgJzXzi8H90ba28MEyTK7gXQ7TvYN59k68qWoGMfUa9qoWE3VWQtfvGnHeaQUoOgzucUVbg/
 2XtMkJLMFq7f68F5zeONieYSfj4QIq6jR6qZShPZyWijCbadJFkEadhbJwxUvxCAeiAjTjIWAeT
 FnKzzIegQjK6I1Q7C/hlUw22J/rnykQLpyBLCcKxuGhXLSD0jD6jteDtsUmwOqCqWHdXP5N5oOp
 xVjk5Cyw2aRoN7IbvEG+XIXzjvVdPsbms7THJSWrWQfVJ5YrYLJaDzkLh7v+GJS6I5U6AU0w+pn
 CoH6teDcYrRhkITi/TehVyXTmLiqs/mM1KB/2TRmbjZhpCwkaJBz70HD4pap+5mZABt0FaU889v
 gkHFZAbTMD8bwYIgGV/J+ombvhUBZP3tKTseN1h7Aucd25hvPcdi9hOneNSuHeBUE9IJFWlGvCk
 GQIPclgVB8bg5QhHR7wnYypvOxHbIGhLtWf1DJeJEE740XtgEWbgFPD9pyOzCZBCAMAJLDXHZJt
 Yc06Nmxm4vuhW7A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

afs_unlink() only removes a file on the server if nobody else has a
reference to the dentry. Otherwise it does a silly rename. It unhashes
the dentry under the same ->d_lock to prevent a race with RCU lookup.
That only works because a lookup can't take a reference in between the
check and the unhashing while ->d_lock is held.

afs_rename() does the same for its target the other way around. It
unhashes the target and then looks at the count without ->d_lock. That
only works because a lookup can't take a reference while ->d_lock is
held. So it either takes it before the dentry is unhashed and is
counted or it notices afterwards that the dentry was unhashed.

Use d_lock_frozen() and d_unlock_frozen() in both to say so and let
afs_rename() look at the count with ->d_lock held. Freezing the count
doesn't do anything yet.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/afs/dir.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index 2010e176a83d..7989a7f4a89a 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -1587,9 +1587,8 @@ static int afs_unlink(struct inode *dir, struct dentry *dentry)
 		goto error;
 	}
 
-	spin_lock(&dentry->d_lock);
-	if (d_count(dentry) > 1) {
-		spin_unlock(&dentry->d_lock);
+	if (d_lock_frozen(dentry) > 1) {
+		d_unlock_frozen(dentry);
 		/* Start asynchronous writeout of the inode */
 		write_inode_now(d_inode(dentry), 0);
 		afs_op_set_error(op, afs_sillyrename(dvnode, vnode, dentry, op->key));
@@ -1600,7 +1599,7 @@ static int afs_unlink(struct inode *dir, struct dentry *dentry)
 		__d_drop(dentry);
 		op->unlink.need_rehash = true;
 	}
-	spin_unlock(&dentry->d_lock);
+	d_unlock_frozen(dentry);
 
 	op->file[1].vnode = vnode;
 	op->file[1].update_ctime = true;
@@ -2155,15 +2154,19 @@ static int afs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		 * and becomes the new target.
 		 */
 		if (d_is_positive(new_dentry) && !d_is_dir(new_dentry)) {
+			unsigned long count;
+
 			/* To prevent any new references to the target during
 			 * the rename, we unhash the dentry in advance.
 			 */
+			count = d_lock_frozen(new_dentry);
 			if (!d_unhashed(new_dentry)) {
-				d_drop(new_dentry);
+				__d_drop(new_dentry);
 				op->rename.rehash = new_dentry;
 			}
+			d_unlock_frozen(new_dentry);
 
-			if (d_count(new_dentry) > 2) {
+			if (count > 2) {
 				/* copy the target dentry's name */
 				op->rename.tmp = d_alloc(new_dentry->d_parent,
 							 &new_dentry->d_name);

-- 
2.53.0

