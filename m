Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892210;
	b=sLhfvYGO98SSwljtufBKqvy/GKfaX67NNmWqwgM5/rwMRNGvftCFtnHS3reoT3+GrXHT
	 YIMFlr2HQV90+F6jw5GXAHeaOHNTvg/eYaPzfvUrUn4tCwI+K1JPLA/I8TUOaSfQZR7NW
	 qofceBrUDgCDoTffK5KBB1YtBCDKe0ZXR4CkxxXWcUUJLkg+uDEWkEhS6khwujFOM3eY/
	 5vkGZ20jrLAVa1SOSdn6pnxf3KZfC8fa0bFPtz55zDiZDUuMemvO/7ojwzUL/wGDpv5Tm
	 ET/ef6ehPOJtBQakp3Z3mmkceBk7eHV3o0RHqRtajFTyv4VaL3nWbBh+lpKLegFuPOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892210;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kS/bwgDStmDXUSKVNakJtaRRTS4fsJuh1W5OCZNg+Hk=;
	b=ukhrcRtM9++nIeW2YsPwl23L1eFig2HL0wijbkRWhtUv9bo200yL90ceYPiHFw+YElzI
	 FD8Oa2dQsmvsix9I7aXB+cavA0gjAX6zIe3/s5byi/1GuOt4EXvVS1Tp7TKj9dVGvnCYp
	 rm3l6UvC46hccJT4oqo/WOhlheRAv6oOTGlrvZWXH784v+SfBWL4orHRwYA63OkLzHbwc
	 i75d9T/VX/Cb6l8dQcHOHlZzkpqyioBMZmfxU5C/+wlvt5YiAvcYZcW6VyOdENUyu+iFU
	 y48K09cSL3fuzKR7X2amiyuLqaAQcglkA0hrp3m/QV0z2EjFMWY5ckanV/ERZc2Yfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Le2FSE8E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7070D606A330
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Le2FSE8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908D01F000DE;
	Mon, 21 Dec 2026 22:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892210;
	bh=kS/bwgDStmDXUSKVNakJtaRRTS4fsJuh1W5OCZNg+Hk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Le2FSE8E5wQRLiUmZMFc9+/eb5bnyVd65m4A7fbGHd0zinHnW6rQ3ChHQvMP7Ytii
	 zrnU97hYG7wx69Zm6tBziPX4cAdVXMh9B8J5pnKUWaEuYKJp17xr6nySdCNpbhyo2B
	 HGqHdKyMAHT785EkYFMEZ2b3+pf5V0vRzRN3cwz7f9RwmT8qgAqOZSGCNVO8Vzqy+B
	 4ZAeLousKhYOEzXjZf4XNgbQ7ojTRGwc0RWHjhpokZD2r2RUk694Pg4nyQCCykHD0c
	 oe5yRyUXYDEgTGS6PP2k3Fux8tE/miVV8jVl4NP+3/GV5yyCdLwNchoNcGCfyMeQzU
	 4nMzDcKVvKmkQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:43 +0100
Subject: [PATCH RFC 24/30] fuse: freeze the reference count in
 fuse_dentry_tree_work()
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
Message-Id: <20261221-work-dentry-atomic-v1-24-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1641; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Y7oOlKfMUE8QK/erhktGEq/2KmVy/VBH5qnFLjNCPH8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagRD962FUeBxl+7c1cEtHK0ObpFWS6xV4322
 ZrsZDuAMJeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoEQAKCRCOsFbVPuyx
 LakzD/0baYweFyE5OjQWnSWh3K6KxS3wNUkRvrTiQLz2jpQD2M2t3XG7aq1bKj9JM+ix3BpZWDJ
 qt7G2ZDd0XkgVKr8KDvaCjZQJyAeLue/mKZw8niJWIWfhmi8Yr4kGLsBXBEwByS7lVmsFhdhqmy
 69fkN3jGo/QRFpWn3xQNRoa/IWxQIkLs27oag8110KAh5ibqePLHzcfQiHjWAp7XNdE0iynT0g1
 S9oMAM5NJNk3nVns4KUJy1dCu1FnUHQwcHKdfxH58nOrwT+Nut3LXjZUpakY+MuDVu0NuanbbMt
 XQrEHmkEENw1DtdFeuuJHZ9SgdDyPxjKKENeaDXoHSELnB5yp55x/TvCCWdJ6DVGEgS6zlRkCHL
 hQdawujfJ+X9amC7IDUQC1nNSeRJOpY7UVlz6zNeSWu61EjRrfyg8mqiu8usEnoEX9FkRkoHk7N
 PVJBkcQ9D7f/eSRDGQ+VJfZ6mDPcBM44dKNU+bS3AyOTq3KpWUAcceRQebXm+ON++uLPPyXeRGV
 WNcFXq9kE6C80EnYrVbrFifZxQCyvLQ5eK9DJS2KsA2wWudXpZvxRjJrG7LDQvA7yfVmRT4dvod
 BJMs5wB//PEi8k9RSGwHInhddAWG623jMC2IvnZ3R8lpaO0xyNyOjWBN+L1OUhBbomQLAtXR5ka
 nWODg/y14qNInAA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

fuse_dentry_tree_work() sets DCACHE_OP_DELETE on a stale dentry and
moves it to a shrink list if nobody holds a reference to it. If the
dentry is still in use the dput() that drops the last reference is
supposed to see the flag and get rid of the dentry. That only works
because the last reference can't be dropped while ->d_lock is held. So
the dput() either happens before and the dentry is moved or it happens
later and sees the flag.

Use d_lock_frozen() and d_unlock_frozen() to say so. Freezing the count
doesn't do anything yet.

A dentry stays in the tree until ->d_release() is called so the work can
find one that is already dead. That's fine. d_lock_frozen() returns zero
for a dead dentry and d_unlock_frozen() doesn't change its count.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dir.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index 9d043d6086c4..c055fa102025 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -174,11 +174,11 @@ static void fuse_dentry_tree_work(struct work_struct *work)
 
 			rb_erase(&fd->node, &dentry_hash[i].tree);
 			RB_CLEAR_NODE(&fd->node);
-			spin_lock(&fd->dentry->d_lock);
+			d_lock_frozen(fd->dentry);
 			/* If dentry is still referenced, let next dput release it */
 			fd->dentry->d_flags |= DCACHE_OP_DELETE;
 			__move_to_shrink_list(fd->dentry, &dispose);
-			spin_unlock(&fd->dentry->d_lock);
+			d_unlock_frozen(fd->dentry);
 			if (need_resched()) {
 				spin_unlock(&dentry_hash[i].lock);
 				cond_resched();

-- 
2.53.0

