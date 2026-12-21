Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892176;
	b=g4Z+VXp1z+xJFKD2YvTRErK5IW/oWtWxSIJa4AWtspXQE6ENdTv6RxvF+GJeau8NH7G2
	 WpPFzYWW0TicqiKT6NBIpsVwYJq/rDQ9nGeZKnOa/h6yg6yribUd1UyLBqtBjh3B61Prl
	 4rfNiklaeg0sUCZ0kcw0QPN2lvHsd1xLSZ0IWcEje9dktIdTzVuhfmfG36L00WVsAphwi
	 BjI533qd92fGCY/lF6DOCun4pJLrbzm2ASjY0pg+Sp9i9kzrL7OeWzYt8DRuMQETjX/je
	 /usWGYkNdva6V3X1aXa3WY1oMnkMMSVI+HDJjJlW+N2k4F3dbhaADYlPakGy4RIAVag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892176;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Nuo5uy/pySyvi33kv7QGMd5EhCmjZsfFYuNjOuKUoTc=;
	b=4A4vajRylrL6neCnJ2eT2a7G0CQL6vyVMyRIQsAuO/BKSh95Syr4k7CPYV+etK7c+bY8
	 O3MK3Zbg0swjlbNUaxRpnFhDdXMDp1E8nUHdJ5DKJ4A1AxLXhAcaSb5MqUbbVzN6Yl7al
	 t+qJ23kApyOzY6OzUk3qWgG5JjH/erszp0ZdUXawCA31eeP61+jOZAToxDRyL0Cg1zWWN
	 fwbSWMcpbXkAPdYPEoGN9deCoyavee/4I8gcMoyNzx5vcX3plWptZYhP3VZFClUDJiRtx
	 Abq5TDgMBZfUCMjDsM+ECcMe80mE3+46Son5tKR/ZuiFF4KL8XMGmRl1rSQKMVG5lDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dip7wArC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E8D606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dip7wArC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C71AC1F000D9;
	Mon, 21 Dec 2026 22:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892176;
	bh=Nuo5uy/pySyvi33kv7QGMd5EhCmjZsfFYuNjOuKUoTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dip7wArCkCwbDlX4P+k6bAqMfRdzakospY04LO3HMq7GTOMzLc2rjVGKEvH/C0eIs
	 ep6/15QAuP8IzajozcFYfYL7MSuUrZIez29rkNoxZyvlsD7r4U0J0zGndqWPoTeYsv
	 uYVec/tJHC2aMAFtYIQYJPiHPyclNuyGUWq9338X11ZNAtD7UQYRGFgaEqwRg5xv1P
	 Jbxmmxu/NlAHqB11ZuezyfxjwQVNfG2w5YTAsPGJb+0tq4/25fzlIUrcJ0aRnq/wgI
	 prcbprm9gPmO0O8/JOR/4laleT9Xvc95+a/2lyDCG61bUWQyYJwX37DzZvsKJxef62
	 L9DVwf0noPd0Q==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:33 +0100
Subject: [PATCH RFC 14/30] dcache: use dget_not_dead() in
 dget_alias_ilocked()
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
Message-Id: <20261221-work-dentry-atomic-v1-14-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2553; i=brauner@kernel.org;
 h=from:subject:message-id; bh=puu8Z+DhtcNgeIl1dw6nUl1Gj4MJlMWG3IwE4P9T6Rk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagA6/u0p37kzk4Ft8Y/aBt10+LnJ6fFZop4f
 n1672hhJkmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoAAAKCRCOsFbVPuyx
 LQmZD/99aSlVzjLGGMTwwdu1Pvjoyl7U/gVHRERw5lJ8Xgsk9IOWNrdIiPzsr+CocvX/pVZguDJ
 /OP5hIvg2Pbz2nQ2bMdPSWon4Jw0ML5MMzYgn7XXQNmqxMJl7OXOVVK7eF/bJ2q6owa1yauTnKo
 KnJzDGtqrT6ThuGkNpS51y0Av3SvWAwwik3L4oBSJLfBcUm6BixTvNMnMs48t6vYxA4Es++Ox2N
 5fAjWd+QZH0NiGAdFC/8HkGm1lnqj1tyFk9KEeroretKd+VlMj51hqquWe5dQIiPaNEOJu41dBq
 2nJJQpUgSn0K8xmC9BLERIp7lwz5oO/el+nyZ88yuRoNH/RGSREEjQmdfiwO9fg9+ExsLkenxKQ
 hT9zHGQtl7OBdSjtWLPRAVlVy4Aoa7hxq//b3Wv8YRaKICVlvGBhuEW16ylx/LeDh5uGd7Vpeh/
 otZLffcKXPyHnZOIN8zpGxwWtSgLWvQaRp+e3/cAWQuO7BPQ1vhQc1lIyo3Ii2r+fCEc0mdhFG1
 ekWosSBH0AIghAc1GTYiL/RVE/W8UtBYvTcl1b/G0CdNAtvmNtQ/ZjprltApi6wUempz1A82WSX
 zd7SAYbAbLVI5BtqVkXABNMOMKHRoXwYos/q3RwPV70lhz1MGT4s/Zs73DnbBHniRW6bU4c+70D
 SZItlWFITjMVUDg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

__d_find_dir_alias() and dget_alias_ilocked() call lockref_get() for an
alias they found on ->i_dentry and d_find_primary() in ceph calls dget()
for one. The alias may not have any references at that point so this
isn't dget(). It can't be dead either because we hold ->i_lock.

So use dget_not_dead() in dget_alias_ilocked() and let the other two
call dget_alias_ilocked(). Note that dget_alias_ilocked() refuses a
dentry without references that is freed without an RCU delay. No
directory has such a dentry so nothing changes for them.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ceph/mds_client.c   | 4 ++--
 fs/dcache.c            | 3 ++-
 include/linux/dcache.h | 8 ++++----
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3791fc627714..061ada405bba 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4914,8 +4914,8 @@ static struct dentry* d_find_primary(struct inode *inode)
 
 	if (S_ISDIR(inode->i_mode)) {
 		alias = hlist_entry(inode->i_dentry.first, struct dentry, d_alias);
-		if (!IS_ROOT(alias))
-			dn = dget(alias);
+		if (!IS_ROOT(alias) && dget_alias_ilocked(alias))
+			dn = alias;
 		goto out_unlock;
 	}
 
diff --git a/fs/dcache.c b/fs/dcache.c
index c9f4e202a076..353313855641 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1240,7 +1240,8 @@ static struct dentry * __d_find_dir_alias(struct inode *inode)
 	if (hlist_empty(&inode->i_dentry))
 		return NULL;
 	alias = hlist_entry(inode->i_dentry.first, struct dentry, d_alias);
-	lockref_get(&alias->d_lockref);
+	if (!dget_alias_ilocked(alias))
+		return NULL;
 	return alias;
 }
 
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index f66e6ffd3d4e..8ceb2b7cc250 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -391,10 +391,10 @@ static inline bool dget_not_dead(struct dentry *dentry)
 /* dentry->d_inode->i_lock must be held by caller */
 static inline bool dget_alias_ilocked(struct dentry *dentry)
 {
-	if (likely(!(READ_ONCE(dentry->d_flags) & DCACHE_NORCU))) {
-		lockref_get(&dentry->d_lockref);
-		return true;
-	}
+	// ->i_lock keeps an alias from being killed but it may not have any
+	// references.
+	if (likely(!(READ_ONCE(dentry->d_flags) & DCACHE_NORCU)))
+		return dget_not_dead(dentry);
 	// NORCU dentries with zero refcount MUST NOT be grabbed
 	spin_lock(&dentry->d_lock);
 	if (dentry->d_lockref.count > 0) {

-- 
2.53.0

