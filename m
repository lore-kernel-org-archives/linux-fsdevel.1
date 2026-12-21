Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892173;
	b=H4z/o4K6cgjJ60+1+11dzro77rED8DopI/9hqXVy9GlJdlk55VJBgD5nxjVAqsLTzI5j
	 MXaf7RkEW9WMnRXcF+U0XKOvFeE715eSln4N7WVieY+7DlSwwy0eFABTfBcxO692ZM6MP
	 ZTB4FJbjKQAf0U/QtI0zDDnX1UeOzbxlNMFPWVWtcx8QRwUlq3EA4+NgltcdQgeZ8Ts5W
	 9rPWZ/AjyNM9RV2VfhQgGoYoiyZooCdapnWgJiFCDb79fllsoYwlFkhCE0okfM63LaCtl
	 LL+9RHMzDlJYn8fhyxWyuJsOQntBHYlAiWrqkW1A6zMv9W/BkQZPFW18bsltWBPNSig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892173;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ahySxAOfNkk+6gOXgKRHWCsZEXmcjp8PSLuSzFCFYXA=;
	b=nkaB7o/9adVeHW5YohawdahnMdvnTXdOIVJiHrV+QI+tABoew0iVhayQOqA5xmW6LU07
	 E68PQTThmHLe5p64qQFwXxEf9Rd4PHmkmlylFMQm3YlbpZ+f1ga5S/z9kC/C2rTYcDjD+
	 QJzo+vzkUGhCoznbtGuY+NvNDZ1YylEFh3b8uk9BSlL1eLtltXx958nqRYFMx+P+dANOP
	 GQTR8Rbv59BtzU5EOn0O4tomuLKmW8e8LwGpYmsOH0JjeGQmLGkeSWMWs7CRuO7ZMzquC
	 ae0cvQ7B+YchCvanDyg8McfwL71FuenkLscUJf2QafeBq47/DV0D9LhJ29+2UHrckNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThIofO6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A2F606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThIofO6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CB651F000D9;
	Mon, 21 Dec 2026 22:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892173;
	bh=ahySxAOfNkk+6gOXgKRHWCsZEXmcjp8PSLuSzFCFYXA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ThIofO6OCJSZAQm+9HP/VLUv5aE1ecUC3G31+1kafyoXpMvq+G5YCqnMPE+wBuvjp
	 gnOh2AKO4Dq1pn5Ks8Xq5dDkCWJ/svzNSZ5T4IwHOkya+4PtJU8hGcQN4tTLLzNJOp
	 S7amFiUQhmTSDNUxxXJp95JjRLYp5jckZKevGpSZgzCm196groATfq4Gg81gGXrPRF
	 BebPdRGsx5HqUfaC0PXcZKPesylVgHICQ6QiJPmdoEmlzmAfszIyFnpjgSM54Bkr0m
	 KCbBMZ0KMQkU4b+AVqp32ouDdQDjNh8N8yNAygAeHIHfi8tLTqgPM1OwENZ9NfzhV1
	 Z032bXGuBkC/A==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:32 +0100
Subject: [PATCH RFC 13/30] dcache: add dget_not_dead()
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
Message-Id: <20261221-work-dentry-atomic-v1-13-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=4585; i=brauner@kernel.org;
 h=from:subject:message-id; bh=7Gm2R5ULFtWA70n+6Hx2LrsG+oEbbYMRe7+xmBPBDYw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKaf/mMb1w0sdxKbHQA748TmBuzrRfJ7F2J8s1
 hEGKxjnYSWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn/wAKCRCOsFbVPuyx
 LfoxEAC6uIXYFF4kaYoy9lfyo1p2snkhXAyau5Qj+toZpXySUeWcE2JC6YqdDXFMwoe/Ds7srfv
 fgxO7pUn4HWd+Igq/Qgr1VuywatsLOcc7hFlCE1k5b+2fLLzLDr3O2mneGTEx6eRb+Tx9XGvbGn
 0JHHmur2Ui/+9o9Cq6uVWWF5kWgQ4uunwpJ7bqUUoCOGHCfTqWQqnI81vWqpSlTaRLtnOEK8kFH
 vMf5QTOQgNMsdGcUOO7UgzhwQPPkvT2yPCjpTsna17oBVRNOyZBnDeljIwQ+Md2CBiPvc/YFe5F
 bOlunj8tu0yr6Q2FReQvioXUq3Qlw1tkdz0dWAwAD+lpTO83Ie7l5VIfSJY+IrsOQPgk/lVqBiB
 2XuCpo509TyijDk01ZCEn4NdjUInA1awI1LubGlmiYiECm40rRkjn6a5lghmWvtDgUVtkwH+pbJ
 FYXtvGFl1sICLhMe/nDLSsIhzgKaTOcVakl2ZhVXPBI/ZrdSkiWvRJe7QaiN7j8BvhfKnJmWWix
 hXhohzcmA5zFCZWBbJ282NQEU7uXaOerVSUgkSlb7yTcOzEy7VqMl/xYgmLJkjFzcFjNZIHo/Qx
 2sTOYkPiXSlGYYC1gcZVK1FseC5Pa+KvGgh//FhXyonjKL2a45TO1yRpV5Xb7NZPI/uWQDGnAwT
 mmk4zb7XqfyBvUA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

There are a couple of places that take a reference to a dentry that the
caller doesn't hold a reference to yet. Path lookup does it when it
leaves RCU mode, d_alloc_parallel() does it when it finds a match in the
hash and pidfs and nsfs do it when they reuse a stashed dentry. All of
them call lockref_get_not_dead() on ->d_lockref directly and so does
ceph.

Add dget_not_dead() and use it everywhere. That way the reference count
of a dentry can be changed without having to touch all of its users.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ceph/dir.c          |  2 +-
 fs/dcache.c            |  2 +-
 fs/libfs.c             |  4 ++--
 fs/namei.c             |  6 +++---
 include/linux/dcache.h | 16 ++++++++++++++++
 5 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 6eb5b1cb039b..f35347d87e55 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -166,7 +166,7 @@ __dcache_find_get_entry(struct dentry *parent, u64 idx,
 	else
 		dentry = NULL;
 	spin_unlock(&parent->d_lock);
-	if (dentry && !lockref_get_not_dead(&dentry->d_lockref))
+	if (dentry && !dget_not_dead(dentry))
 		dentry = NULL;
 	rcu_read_unlock();
 	return dentry ? : ERR_PTR(-EAGAIN);
diff --git a/fs/dcache.c b/fs/dcache.c
index 240ccbcb9bdc..c9f4e202a076 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -3051,7 +3051,7 @@ struct dentry *__d_alloc_parallel(struct dentry *parent,
 	rcu_read_lock();
 	dentry = __d_lookup_rcu(parent, name, &d_seq);
 	if (unlikely(dentry)) {
-		if (!lockref_get_not_dead(&dentry->d_lockref)) {
+		if (!dget_not_dead(dentry)) {
 			rcu_read_unlock();
 			goto retry;
 		}
diff --git a/fs/libfs.c b/fs/libfs.c
index fd3e31f4aaec..4bf78affec19 100644
--- a/fs/libfs.c
+++ b/fs/libfs.c
@@ -2119,7 +2119,7 @@ struct dentry *stashed_dentry_get(struct dentry **stashed)
 		return NULL;
 	if (IS_ERR(dentry))
 		return dentry;
-	if (!lockref_get_not_dead(&dentry->d_lockref))
+	if (!dget_not_dead(dentry))
 		return NULL;
 	return dentry;
 }
@@ -2178,7 +2178,7 @@ struct dentry *stash_dentry(struct dentry **stashed, struct dentry *dentry)
 			return dentry;
 
 		/* Check if somebody else installed a reusable dentry. */
-		if (lockref_get_not_dead(&old->d_lockref))
+		if (dget_not_dead(old))
 			return old;
 
 		/* There's an old dead dentry there, try to take it over. */
diff --git a/fs/namei.c b/fs/namei.c
index de0b71dd3734..9736df2b9b41 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -883,7 +883,7 @@ static bool __legitimize_path(struct path *path, unsigned seq, unsigned mseq)
 		path->dentry = NULL;
 		return false;
 	}
-	if (unlikely(!lockref_get_not_dead(&path->dentry->d_lockref))) {
+	if (unlikely(!dget_not_dead(path->dentry))) {
 		path->dentry = NULL;
 		return false;
 	}
@@ -1004,7 +1004,7 @@ static bool try_to_unlazy_next(struct nameidata *nd, struct dentry *dentry)
 			goto out2;
 		goto out1;
 	}
-	if (unlikely(!lockref_get_not_dead(&nd->path.dentry->d_lockref)))
+	if (unlikely(!dget_not_dead(nd->path.dentry)))
 		goto out1;
 
 	/*
@@ -1014,7 +1014,7 @@ static bool try_to_unlazy_next(struct nameidata *nd, struct dentry *dentry)
 	 * number of the parent after we got the child sequence number. So we
 	 * know the parent must still be valid if the child sequence number is
 	 */
-	if (unlikely(!lockref_get_not_dead(&dentry->d_lockref)))
+	if (unlikely(!dget_not_dead(dentry)))
 		goto out;
 	if (read_seqcount_retry(&dentry->d_seq, nd->next_seq))
 		goto out_dput;
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index 8e132a1383c7..f66e6ffd3d4e 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -372,6 +372,22 @@ static inline struct dentry *dget(struct dentry *dentry)
 	return dentry;
 }
 
+/**
+ * dget_not_dead - get a reference to a dentry unless it is dead
+ * @dentry: dentry to get a reference to
+ *
+ * Take a reference to a dentry that the caller doesn't hold a reference to,
+ * e.g., a dentry that was found in the hash or through a stashed pointer
+ * under rcu_read_lock(). Such a dentry may not have any references and it
+ * may be killed concurrently.
+ *
+ * Return: true if a reference was taken, false if @dentry is dead.
+ */
+static inline bool dget_not_dead(struct dentry *dentry)
+{
+	return lockref_get_not_dead(&dentry->d_lockref);
+}
+
 /* dentry->d_inode->i_lock must be held by caller */
 static inline bool dget_alias_ilocked(struct dentry *dentry)
 {

-- 
2.53.0

