Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892146;
	b=K/VKzB2e76MKaCsO7jfjjISdWxXkF59uRsJYvqwDxzvBHzAIRt3REVGJkIpObHKKV95I
	 fgRMEYY0RXJopN7BuU/McVkhAKfUDqjMivCJfKi+igD90Fco8nc/rf9NLNVix7gX3si30
	 skdiEqVJPwE14aeMYWnpAOk/9AWvfApYSuFHUS8wl0jCEwqLpoB6YWliLNjRuR9UQVFF3
	 P6FHfsjuG/ANlLY/hhb5kaXSbS067HX98phzEwXzVxl35CXZRiV/BF3xN+hoXcua1mCTt
	 gpT+RdaGtRh+bjQlo6xTiLfW9DFHJq+MEBsMNT0eSO8LBrE3cxXY7CtoYZnwl1+gUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892146;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Si4aaMgc+Z/v/kUppHELrI8cZcC4Bs4B1wvC07lkX10=;
	b=S7eeVexys/l5+Hh/qnofB2yxcpblRdxUVkWvJt2anh3NFTZ1muzgQwB74q6qJgBYbvig
	 0H+YhkwAII0mQxJmGmIrvgf60ifmXlXUWYGKxzuf2/0A5AejkA4eMD/+e180l2JBu+4Ow
	 m4B6e3LOpWsUFg+wmipHZJ7PK7BRyFrg97Vf2fT1Wly4yiOo+NtLtzinPpiMuw3AOmI0P
	 VczqHhVqOnLNFgyI5UveEdXqoQF7qKJsoPbIKYFBQcxij8dYcWyCjjG0gxHzmSlT9Tidm
	 i6MzY/+sGMe9AzeyK4P2bfvAooJg4vFWnS50nhoWRRWripXwldU1sjBELrsZetl2tQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Azif4tVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F89606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Azif4tVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1011F000D9;
	Mon, 21 Dec 2026 22:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892146;
	bh=Si4aaMgc+Z/v/kUppHELrI8cZcC4Bs4B1wvC07lkX10=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Azif4tVbLO+cFwFcCmqU+EnaePvKJv7QZWZMOpgXYSVeDksegSjDCotFc7GYYQvIs
	 hj+ZbaSl6eFtAMp9nsfwTzUssXaGpMunaWNukLvLHJhoVJO1lVFuVNaM6uyupYJWkA
	 IwZ71fGyJIVEbjvBHD4E5MbuDjMCFN0CCECtLeUVurF1mJyp2psW88TXN0p9hAnOpK
	 CceZfQozaqVSy/GdRz/QGp0l/swpcg8lrrpDleYNOe/Mgx1fNKzWE0Qr4hM3P0msdx
	 loxvMShv3nwKkNLa2/o7KDOtNbvKTGOE9qNUiiH+vfve/d74GA0ldyb8mA0JhMsFrV
	 MASAULhWRKMUg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:24 +0100
Subject: [PATCH RFC 05/30] nfs: don't set a verifier on root dentries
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
Message-Id: <20261221-work-dentry-atomic-v1-5-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1620; i=brauner@kernel.org;
 h=from:subject:message-id; bh=1I1VRv0jKjN64h9i3mAYNY9zlzWVRvjvw9OVUIB5PsU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKafwfOIwci/gAMZEen+I83c4733EavmgcYKjN
 9blatF67wiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn8AAKCRCOsFbVPuyx
 LQVfEADNdcMLGhWQb+0dweTvY/vhchcQ2rOHppm/Et0fU4JeNemVvSnJQURHrIGvo30JGeepguE
 wI2HzcueVKAh6eb+t73frn6sP8353kshXa60vBrY5CoC3RgGymcnL6t91FEgqCXbrGkLqpefQh2
 0KvlZl1dRHea1UNEoeqWP8np2mujPzgzxGrhEVy81VtEdWU5bmCGPu91BcT/ijd/CUj09ath86Z
 FJDyiW5t1z6Qx49kDrr3uBRxj1FKAGPSV6o3RYzUO1naAZpndUcCIKmE8sXI7ANKwaTVyeWL9F7
 JckkaW4OkAPdkm3v1bfqMxTL21iHRY6bu0O4wpj7ZjD1m69WKRUe6uB3kk+pcppBuqoUjxL9L6/
 92Oxa0IYgoylgVVmW73KLvU2IfS8vFDiQNZjf/BQBKKXzFTzy4j8g+TJ+n5gnbRnIsVuYhQ19qS
 PQcbE7XeTGW/z7PyyfaWMEWB7HSkSuk0fiJuhRRPOwfcCiaOSGEzTb8kZftaDc8GWwmKb00+JEL
 SAbB4FNxffUOTYRhrliHo6cs9yPRupkjCnfxLkLd0/s2LYErbU0O6+DoikLl6Xg5J8yAthx6Y0m
 w/FuXVuxr4QQDyhYD4vd9vixvf0tHjXc/PGKU/Y16TaYceFPCBBCV9dpYUr3E6RkiPlueA+dxC5
 nBU3ftHBrmKjKVQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The verifier of a dentry is the change cookie of its parent directory.
A root dentry doesn't have a parent directory. But nfs4_file_open() and
nfs4_opendata_alloc() get the directory with dget_parent() which returns
the dentry itself for a root. When a regular file that is the root of a
mount or that was opened by file handle gets opened
_nfs4_open_and_get_state() reads the cookie from the nfs_inode of that
regular file where cache_change_attribute is in a union with nrequests
and stores it as the verifier of the root dentry.

Nothing ever looks at the verifier of a root dentry. ->d_revalidate()
is only called for a dentry that was found in its parent and
nfs_check_verifier() returns early for a root. That's fine today but it
won't be once the verifier is kept in d_fsdata because that is where a
root dentry keeps its devname. So make nfs_set_verifier_locked() leave
root dentries alone.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/nfs/dir.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 8ea0cbec6aa9..bca463be6069 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1425,6 +1425,9 @@ static void nfs_set_verifier_locked(struct dentry *dentry, unsigned long verf)
 	struct inode *inode = d_inode(dentry);
 	struct inode *dir = d_inode_rcu(dentry->d_parent);
 
+	/* A root dentry has no parent directory and thus no verifier. */
+	if (IS_ROOT(dentry))
+		return;
 	if (!dir || !nfs_verify_change_attribute(dir, verf))
 		return;
 	if (NFS_PROTO(dir)->have_delegation(dir, FMODE_READ, 0) ||

-- 
2.53.0

