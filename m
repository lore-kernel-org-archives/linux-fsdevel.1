Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892170;
	b=TWtbnxZCMeIhVBecBc1Tkw0uCmRIbdUnAk1cO57MyUBoJag9fAynUt+Xjr9VHVOFKyRj
	 IUcTyGRfQVQxWJAFf3kiS1j3kjLHcqiS+tktCrDbWccYKyUK000lePOJUV+DQKqoNjnFl
	 PN2UKocYy+2km1wN4TTIB8Udy6FzJRf5pfefPpvNI28vfrAyaxt6/dOn13zOVg7sTXnTG
	 h19eucPUINsVjVFGCPrgXgP8yVlPEMpk67DqLsxXq6KnOpGCqCRsH/Oksu2J9mTlELiDm
	 7KL6gzZthn5VII1XXbQhpc469srHmhDQiH6eKtxxxmkiCgkZLKOI5mFPO5GN/HkusQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892170;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NJALGiL2LKtYW4lBqp0BKLlEwMzGLyOfPd7xoZYJxp0=;
	b=OfYkIFtYXof8Z52GpvoWARduzMO60YcdBjgyp95Wbk+UQq36fwWP1+dRWc3Niyi2rRGN
	 zxmjvLCHfn4G/SCW/AzEKVuIVTW3MXn8PRbtIKPcawUeEQys5JrWC2zbfN5/D/5x1fUCq
	 arurSDRfPoaUwqFaynqwWvEt/fmGVKBZgMLIj8Knud4/wwYlmgnFZZ04dljUTYcJpJWG8
	 eed8DZXeI+T99dmvExe6Z8euK1tPhB7sqAiFK0BWt3GpLvhi2XwxXdIQagwz7x/E4zWaZ
	 x4nNvUIMfxeUSTGCGCwoZKrxtPZyAEkuo/juCMbM4yHYSYv0DACGbKNA7vcDipckKgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqiGuAfv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0227D606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqiGuAfv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15031F000DA;
	Mon, 21 Dec 2026 22:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892169;
	bh=NJALGiL2LKtYW4lBqp0BKLlEwMzGLyOfPd7xoZYJxp0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AqiGuAfvXolw2YlSgm5f0hDwpXUwat92RAPXFhXsorqshffb823WowiXZ9xYX+VfA
	 9xtPTsbWHTjOcyCpI1bIiKsW7CqjR2PDjGc7Z31+0FOKhL746lWqLp9bSBGpeAux1s
	 sdZNYiRpyGieVkyuP2B7jg4GNLdYW+y/eL/NNQmpTKuzuSQbaBvgMUKMSPgnZA1Fe5
	 UER2ftX/JwNRF7CfLpvBQy43N83YK4y8ld3kcU6GH8YZxZG9zYJB2jf8BQGzpdqVu2
	 irMGJMhByo6oT4h0n1eX245Uk+BqaulpYxHpZjenlCgQeYLLFikkfzHyxpJ23DKDcO
	 a0c72kOYFzYLQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:31 +0100
Subject: [PATCH RFC 12/30] dcache: move the locked part of fast_dput() out
 of line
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
Message-Id: <20261221-work-dentry-atomic-v1-12-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=4290; i=brauner@kernel.org;
 h=from:subject:message-id; bh=YhH8gJeueAgGKaXdAHQVNTlHTCleUWW9e0xYN/b43hA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKaf9kMy2lYdYmzo6rh/GQqE4mTte0YTIdSLTR
 bnsjPe8g+WJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn/QAKCRCOsFbVPuyx
 LUNYD/wOgl6Oq04ceMXGTmb2W9y+7CltG5FkFgfGzNa1StIZpH1bwc3KRapYvqtbZjnA4W51Mkm
 B+ogVPRkT1DT/sitfnGJ/werd0vaPFpMpYi5SEx9xJRLINT2BCUF3Dfr4cMuGO7l0n2LQ1XuZj9
 n/SLfTfWxpNPskV6+ockqv7Gq24jqgch0VeJBt38VsomU3h+KrSoIQEKH9pZnUfUdrjF0sxKKFv
 n+S0Jl+CWLbxdUQpgZczSqrIaxDaUu/XxgiN0Ao4HXP71bNJ6GJYgaDwGXv1tubtmF9Yn/Txs6D
 87QTKwpR8zNrQr4Hp1rSEaiZoWO51/lRv3Lhq3bYhb0Nive2ABr3cpwjIgZYfJzfa81Qo4ulehb
 s32HaqmuN7nqXxuSli3KyMjvryEdL4qcp9F3aFND4OfbJI2ZwrDDoapHmYWzZayNZXIZdaWrOl3
 u86vVOQs38ezNffcJilCK0lxm91ZEDpCYfOHbq/sx+tjPkXfYnAwMSUmeH6sQWFVXE0GhQAVj/+
 5gj8hV9gILI0w5+DAVNw3RT9SDDlHWijrWQlVoeWZARPXz4lveWLar7wKQqWPSDn7R4yhDjBrnU
 eJy1k8nSbMZ11IFcyLiF5ktVANZ2iiOQS9waRiTiYriCrwaFInSjt4bhlsdudRVHFfPbdwD/AnG
 Wlblt1HOGj22qCA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

fast_dput() is the lockless part of dput(). When the reference that is
dropped isn't the last one it is a few instructions long. The rest of
the function takes ->d_lock. It is rare that we need it but it decides
whether the compiler is going to inline fast_dput() into dput(). gcc
does that today and won't anymore when the locked part gets a little
longer. clang doesn't, neither on x86-64 nor on arm64. So every dput()
calls a function there for what should be a few instructions.

Let's move the locked part into a function of its own that isn't
inlined.

With fast_dput() that small gcc inlines it early and then splits dput()
into the NULL check and the rest. That's a jump more on x86-64 and a
call more on arm64. So tell it that dput(NULL) is the unlikely case and
it leaves dput() in one piece.

The instructions of dput() itself before and after this, for a
reference that isn't the last one:

    x86-64 gcc    17 -> 14
    x86-64 clang  26 -> 12
    arm64 gcc     16 -> 16
    arm64 clang   28 -> 17

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/dcache.c | 63 ++++++++++++++++++++++++++++++++++++-------------------------
 1 file changed, 37 insertions(+), 26 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index c427f6ed4e66..240ccbcb9bdc 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -993,6 +993,39 @@ void d_mark_dontcache(struct inode *inode)
 }
 EXPORT_SYMBOL(d_mark_dontcache);
 
+/*
+ * The part of fast_dput() that needs ->d_lock. The caller holds
+ * rcu_read_lock() and we drop it. @ret is what lockref_put_return()
+ * returned. If it is negative the lockless decrement failed and the
+ * reference is dropped here. If it is zero the reference was the last one
+ * and we couldn't tell without the lock whether the dentry is worth
+ * keeping.
+ */
+static noinline bool fast_dput_slowpath(struct dentry *dentry, int ret)
+{
+	spin_lock(&dentry->d_lock);
+	rcu_read_unlock();
+	if (ret < 0) {
+		if (WARN_ON_ONCE(lockref_is_dead_or_zero(&dentry->d_lockref))) {
+			spin_unlock(&dentry->d_lock);
+			return true;
+		}
+		dentry->d_lockref.count--;
+	}
+
+	/*
+	 * Did somebody else grab a reference to it in the meantime, and
+	 * we're no longer the last user after all? Alternatively, somebody
+	 * else could have killed it and marked it dead. Either way, we
+	 * don't need to do anything else.
+	 */
+	if (dentry->d_lockref.count || retain_dentry(dentry, true)) {
+		spin_unlock(&dentry->d_lock);
+		return true;
+	}
+	return false;
+}
+
 /*
  * Try to do a lockless dput(), and return whether that was successful.
  *
@@ -1017,16 +1050,8 @@ static inline bool fast_dput(struct dentry *dentry)
 	 * by somebody else, the fast path has failed. We will need to
 	 * get the lock, and then check the count again.
 	 */
-	if (unlikely(ret < 0)) {
-		spin_lock(&dentry->d_lock);
-		rcu_read_unlock();
-		if (WARN_ON_ONCE(lockref_is_dead_or_zero(&dentry->d_lockref))) {
-			spin_unlock(&dentry->d_lock);
-			return true;
-		}
-		dentry->d_lockref.count--;
-		goto locked;
-	}
+	if (unlikely(ret < 0))
+		return fast_dput_slowpath(dentry, ret);
 
 	/*
 	 * If we weren't the last ref, we're done.
@@ -1052,21 +1077,7 @@ static inline bool fast_dput(struct dentry *dentry)
 	 * Get the lock, then.  We've already decremented the refcount to 0,
 	 * but we'll need to re-check the situation after getting the lock.
 	 */
-	spin_lock(&dentry->d_lock);
-	rcu_read_unlock();
-
-	/*
-	 * Did somebody else grab a reference to it in the meantime, and
-	 * we're no longer the last user after all? Alternatively, somebody
-	 * else could have killed it and marked it dead. Either way, we
-	 * don't need to do anything else.
-	 */
-locked:
-	if (dentry->d_lockref.count || retain_dentry(dentry, true)) {
-		spin_unlock(&dentry->d_lock);
-		return true;
-	}
-	return false;
+	return fast_dput_slowpath(dentry, ret);
 }
 
 static void finish_dput(struct dentry *dentry)
@@ -1108,7 +1119,7 @@ static void finish_dput(struct dentry *dentry)
  */
 void dput(struct dentry *dentry)
 {
-	if (!dentry)
+	if (unlikely(!dentry))
 		return;
 	might_sleep();
 	if (likely(fast_dput(dentry)))

-- 
2.53.0

