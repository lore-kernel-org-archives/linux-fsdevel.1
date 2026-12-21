Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892227;
	b=Xqf4nohj1HIPHK0GecPHl8xQvr4l6w23+/4rcdSC6Sw71K5gk/LR/mKadlWacPppaW2/
	 b0Gww01MDcPfjHLk7G2DmUl+tsxTS1eiOZTRPTqUjeHkoV/Gw+Xklq+txGxC4VPjp6BaD
	 QnvIef3t9W/rwshjR2WrgK+iSxt3ggIhSwMUU5yjtigvB2DM+8t7lok5I6ngdvPuB42O+
	 IVUmzEBzHq6MHA1SbtO1klqr04zHUtMFypoBA6NLwSmYprDXws4fm85TD18T0aC9QDvYA
	 NveIo9cw6Qc0NOOpV3oDbD546jTxxO4EfRCritLIMmGMIyHnEUaDnVbIDGsfVA890nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892227;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=70GAurb8rnuggPD0Z8fNCptjIKHbkj7OWFxbiuyWaQw=;
	b=QVxIO/IIdc44Ed+oypbd3LqJHBTMN4ZsgxBfJW57HZHQHcUoHG5c9tQ3CTXPt0JaA5Uc
	 BmQX1jRm5vEHcPiudL+55NRZltSkimgIX3KqmBEcKP/uChFZsJK26QKsp0vMQJp3QVZGq
	 zSYUXFW2sLw9+rfEMpIVah2iK/FNUQWcpJhGhHsB0P6LU8efaY3Q8wv+ZhfkR16VRbyFA
	 KK8bHO6EMIzXsGszVW5fxFlNAqzzZ6m+nEH9hbRsrDMtYkYfGkQ3ja0O2CrwIXU+Y3NV/
	 02o8ZtxsCK+ie1bTLcbp/p8hJcwcf9v4YDVbj8WZ2TNnnWQ7opzE8yHNqBc4gMEQuuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/GhG0W1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3C5606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/GhG0W1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECFF71F000D9;
	Mon, 21 Dec 2026 22:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892227;
	bh=70GAurb8rnuggPD0Z8fNCptjIKHbkj7OWFxbiuyWaQw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=G/GhG0W1l8Nuy4qtrvi6O2kZIjmLuQrS/GntjO2TExs6Frcu/TxXq8AzzsMLk3oVV
	 H1hpDVHnak4WhZo8Mz/gM9eKD0kYFGQDooM+jEel/G4b9KQzJb7WlrFYKHiiy1htu+
	 OEmakEW/3/9UXC8HuEfOB87bcfqDgqzGflgIDuejp1l29drygeBzmYru5M8XepwpRN
	 4Ly4sOLB4cU8DERNbTGkbtivRJJRUUmL8BF+C5t9ivvKCIme6biU01IyNgg/nmmp/j
	 9dE7LX2/WeAec4m5WOUDkrMC78dlmBWeltgzc1Jafbo/SLDepYxtjYX+vCP80gitp8
	 KEvH2vbMxW5Mw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:49 +0100
Subject: [PATCH RFC 30/30] dcache: don't take rcu_read_lock() in
 fast_dput()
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
Message-Id: <20261221-work-dentry-atomic-v1-30-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3931; i=brauner@kernel.org;
 h=from:subject:message-id; bh=7q3gbHoJvvR16xzO+dJd9gmTgqYkpq+/kgvuf5o5JA8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagckkTOrnWe02PLZVDoyvSHrA9NObR1CoIHS
 6fWiduqcmeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoHAAKCRCOsFbVPuyx
 LTcmD/97IwWbtf70m3VPjf9iYJGod4YGwvyTfmTxv9E490LnW8o6pFbhnllrqwJjWY+EjheucfE
 6X4aZH2KdWx2jFnDLzN71V9ZMfTO62KhCj76kG7+5mxBgrjmnbYF/10A3uAGYqclveYIR28K0Cq
 kOPHhaupDD8s446fNnXrLW3L3OeD3illZHliMRyqz/DJp26DAe0sxSIbqH7iisof2KwAkNg84gE
 FRsCLYHR5FVHYS0WvNOgst5TEasmy5lRxTKI8pjTlb24M7bjIvfjm9MReRDbrB7s0+0ooX/HQuT
 Nx7ZrTSWCwFD1HF5aeQI1cdLnxPx/VStdi08xqtsMyHe0i/d6GmYuOnNLII+/ay23QX3DI7hYYE
 zR4KxpRhLoZI+XvMTbuPupJ5kK/Nc6mZx3yp9ZxB3Tv0npHFLEqypaumbmQ236REtpgNAIcYRV1
 EGtGR1DnZo87kpyWUrApYMBIg6UgLCg4D3gDTu85vV7N7WcNFhP8i2s4EoPkdF/JKr+5xW5wgri
 iW3n7G5Xd0BbANgZ5aoIa/7vCeESbEZHXJdfpPmb/QxCc9E4l+pmSAsZVvcexeUTn8hSriRuEp1
 SUAnEKULBgJLuoD41fi4TxBONqNVYaKGPMBoFjUdvT74LVtuQZkmkIi1h/3fKUi6e5NIpmRu+CF
 FNM/3Z/8aGrfl7A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

fast_dput() takes rcu_read_lock() so that the dentry stays around after
the reference has been dropped. In a preemptible kernel that is a call
to __rcu_read_lock() and a call to __rcu_read_unlock() for every dput().

A dentry is freed by RCU and a grace period doesn't end while preemption
is disabled. So disable preemption instead. rcuref_put() and
file_ref_put() do the same for the same reason. On x86 that is an
increment and a decrement of a per-cpu variable and on arm64 of a field
of the task. All that happens in between is the decrement of the count
and a look at ->d_flags and at whether the dentry is hashed.

The part that takes ->d_lock can't do that with preemption disabled on
PREEMPT_RT. It takes rcu_read_lock() first and enables preemption after
that.

preempt_enable() is bigger than the call to rcu_read_unlock() on arm64
and gcc stops inlining fast_dput() into dput() there because of it. Make
fast_dput() __always_inline.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/dcache.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 0a0fb08e0f95..e48352ecdead 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1119,8 +1119,8 @@ void d_mark_dontcache(struct inode *inode)
 EXPORT_SYMBOL(d_mark_dontcache);
 
 /*
- * The part of fast_dput() that needs ->d_lock. The caller holds
- * rcu_read_lock() and we drop it. @count is what the decrement left. If it
+ * The part of fast_dput() that needs ->d_lock. The caller has preemption
+ * disabled and we enable it again. @count is what the decrement left. If it
  * is zero the reference was the last one and we couldn't tell without the
  * lock whether the dentry is worth keeping. If it is negative the holder of
  * ->d_lock has frozen the count and we have to wait for it because it may
@@ -1134,10 +1134,17 @@ static noinline bool fast_dput_slowpath(struct dentry *dentry, long count)
 	 */
 	if (WARN_ON_ONCE(count < 0 && count >= D_COUNT_DEAD_MIN)) {
 		atomic_long_inc(&dentry->__d_count);
-		rcu_read_unlock();
+		preempt_enable();
 		return true;
 	}
 
+	/*
+	 * ->d_lock is a sleeping lock on PREEMPT_RT so we have to enable
+	 * preemption before we take it. Take rcu_read_lock() to keep the
+	 * dentry from being freed until we hold ->d_lock.
+	 */
+	rcu_read_lock();
+	preempt_enable();
 	spin_lock(&dentry->d_lock);
 	rcu_read_unlock();
 
@@ -1162,16 +1169,18 @@ static noinline bool fast_dput_slowpath(struct dentry *dentry, long count)
  * we have already decided that it's not worth keeping around. Note that
  * it can still get a reference until lock_for_kill() has frozen the count.
  */
-static inline bool fast_dput(struct dentry *dentry)
+static __always_inline bool fast_dput(struct dentry *dentry)
 {
 	long count;
 
 	/*
 	 * Drop the reference.
-	 * RCU read lock held so that dentry is guaranteed to stay around
-	 * even if the refcount goes down to zero.
+	 * The dentry is guaranteed to stay around even if the refcount goes
+	 * down to zero because it is freed via RCU and no grace period can
+	 * end while preemption is disabled. A dentry that isn't freed via
+	 * RCU is only freed by the task that dropped the last reference.
 	 */
-	rcu_read_lock();
+	preempt_disable();
 	/*
 	 * Release ordering ensures that the last dput() sees everything we
 	 * did to the dentry before. See the comment for ->__d_count.
@@ -1190,7 +1199,7 @@ static inline bool fast_dput(struct dentry *dentry)
 	 * If we weren't the last ref, we're done.
 	 */
 	if (count) {
-		rcu_read_unlock();
+		preempt_enable();
 		return true;
 	}
 
@@ -1201,7 +1210,7 @@ static inline bool fast_dput(struct dentry *dentry)
 	 * to do.
 	 */
 	if (retain_dentry(dentry, false)) {
-		rcu_read_unlock();
+		preempt_enable();
 		return true;
 	}
 

-- 
2.53.0

