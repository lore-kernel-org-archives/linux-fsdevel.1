Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798214929;
	b=gbcA0W1D5rJXpHMc1qEzp+Sjp2HftZsM8AXWtmn7w/2Nfx/gtzxR7lBhiypUlj+o5R7n
	 Ct4d31jHxMoOrPDOpbXO/Xfr63f8ephDlFCmJ9chCx2braWMCYcWU0EI/G2MWhXE+ZM4j
	 Fiiazc0r2cKBUqPGUgfXtMaeOAfg+aQsDFLvmIQVC7g2rlsGuAREW1FBrmmlfevnQdBv0
	 hs8c5WqKYhJHAHhx1rXRMoY8nyXfPWdFIxhbmuqX104kLP726sxuzuG0/jok9ICUK+gHU
	 pON9wi9+fQzOS0h2koR4UQEkyE0vg1tmxiHf447/+2eOXaMeVjBHViUF5Nahr76ZeEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=XsiuXm3bcqV7jfrsB8rIAPSkUahoyPUapdvQuhQXYEQ=;
	b=ZblxOsnTPXgU8eEqBRQea/V8R21TKWsN0lVGHf7K8SND3ZUUe6Ewk2C7u7ZEYzhud575
	 iMFDHh9ZTQEtAz0encCXPKf2Gl8sgjDDBKUAPDWup9ZzCWyh5KVRKh0NQPVpsbN8u3UI2
	 V7zu3R+kpiw5KMqXxy8bGZ1YaZ6jZZ4kBVgnVI1lxZ8+NBT6kccjP/tzQCqyVU6R3YxAy
	 Dxp/WYpINlQTClbE6C45od/JwlEg8601q2p3eWlrS+6hNN50xdcqDz40rX77oeWsel7px
	 WnSjfBy0q9NK9NBLaLJBqbpfTTDXKjDE90zgHyyR64MuhdeoMx4rFcfedcOc3sZuXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=tcUJ0t6P;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B62606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 16:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B62606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=tcUJ0t6P
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so896958f8f.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 08:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798214927; x=1798819727; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XsiuXm3bcqV7jfrsB8rIAPSkUahoyPUapdvQuhQXYEQ=;
        b=tcUJ0t6PmNe8Nvqi4skVSeGlWOv41rWCIlEtFv8NVZJyKXlj/Nvy5EHejuCYuXWB1a
         giudzs3gmko1AxjAtJS5pczmnme7xc8yKo6W8UpzAJ/+Av/DB6seps60F3TfgNQYpM/4
         WNimgTqmN5wUr6IJBdiIFby7c2Fz1iDoJwbdL1Qi3z7+bnlrkoMAh/3d8QfuulhI4VmP
         I25GOhsuaZp0OymkGB1p1vHjLHKBRYhXYr8LVHzL7h7te2zPdccHqDOVWnkf4wjAQZp1
         ntsSECl5H5MUvLcnqsO+TxycNspbRbwgQr/zUptgpcKw4v+u8eWApK0L1D1lmpkMXK3D
         yLLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798214927; x=1798819727;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XsiuXm3bcqV7jfrsB8rIAPSkUahoyPUapdvQuhQXYEQ=;
        b=EJpR2qo1xAKwLpyXRZ1ZbybmT+xnBdr6kVgd9afbIh2PLuZEFuv6JjErGaJEiMBhZz
         tnMZnFTv+x9iY2JKe36Br+0MzwwRWztcCHiosKsgPm0+InehDIIkrZltpGF+QKDcA8IU
         KBLye4qq39Ajf/jJ1IeC2WWSDEqNtA097jTJoT1I++iANTab6wqzD/x35XlR63O6gE3U
         qmqGJUMhVOKR8Htmd1XOj/DJRzIHyHzz7dq952hB2Y9Q0v0Kbqx+0IPTQqIVymUKLk6N
         krexGZN1n4+o2QUbowl1jyzM0Y3xKU4cdidDt2FzbKxcxI9dcXK+JByeWDtM/IMbumP2
         pl1Q==
X-Forwarded-Encrypted: i=1; AL+hErHrABoG/qZMqbzq+TeR79pUaJR+0my1SPPYmY/hMzCEndFRhnBpVxHRC3sj6JFP+ZcGuECOkXnwuSp10DV9@vger.kernel.org
X-Gm-Message-State: AB4q+uErMNTlbwInCspEqW9/SwB34VWQ/8IK1tVTlgBmXSr6pvqed+P4
	IWkmuP2oXUTlWxgjagMhh8ikojhCOadeN2wOzAaFbRSuioXosTBJ/hivvCPQyL1MxMw=
X-Gm-Gg: AZFdTZfC8e6xm/ede5nixioGIQ5SDCGVtis6AxTw20L1g8p/CFnxKjD2tnvQIcJ08B6
	6DfXbporlbK7R7zhnqegFC6o/xGh+LunufxPF312lIl+NYPga/vOl6kQGi9xHPI6qm4uFXYcryQ
	BNd/5VQz2krHAB2CJ9iFU5qgqlI8FivSKapvKMB9RDfHoRACPZc5v9vbFLCHIDwISff19MHI9J1
	R0GZSumJBxNfyLK1nRm5a7JAJPQ82cpAfIx2Ut17J7OhYRXEsICTMLJIUdy41URYi/hSqQc0isN
	i4txWjG6cLfx1f/nxzAo8I9E6ZcQoQsqLzM1u20V1qALr/LiK1w2MnZZcNkbkeFGwkfJzekEl0r
	SLvbCifTrUV84rm/RBX+5C/OUoqd6l7gsvL1b+opatDvX2nTxS0IkoBiewQL1XTPYEUzGbnKGoT
	TnIKrZB7P2kDZJZsJE/K1e9MJUT60zGa+YXcn0EeUx4xEzosWZh3bJBMatWk9eVNKDPp57tTG9j
	f9sRmh8UM2cByu4yJEcIfSrfm3QveGjeM66z02OYqb9QmqVcXdnZIxQk8A6XlGYrWRK9iKjxyKE
	WhCfdmF5ld9cU9ikKCNY/Ko2pVBgGYRlCbCpOeBjwVGh1cHbiph9sHLyUMnnoz4Sz3ACiPyOGAu
	fFTLQQzFBDYk0PvW8SXCJcA==
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr151749225e9.13.1798214926677;
        Fri, 25 Dec 2026 08:08:46 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm645664925e9.8.2026.12.25.08.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:08:46 -0800 (PST)
Date: Fri, 25 Dec 2026 17:08:44 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Lars Ellenberg <lars.ellenberg@linbit.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>, NeilBrown <neil@brown.name>,
	Mateusz Guzik <mjguzik@gmail.com>, Josef Bacik <josef@bacik.io>,
	Yafang Shao <laoar.shao@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH] dcache: don't count unlink as a use of the negative dentry
Message-ID: <ay6VDPIThTl7D4-e@grappa.linbit>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Since commit 563f40019d16 ("fs: don't set *REFERENCED on single use
objects") the shrinker evicts a dentry on its first pass, unless it was
used again. The final dput() of an unlink counts as such a use if the
dentry is on the LRU already. So names that were just deleted, or that
were missing already, outlive negative dentries that came from lookups.

Tell the final dput() with a flag, set in d_delete() and dput_unused().
The name stays cached, at its old position in the LRU. A failed unlink
keeps the mark of an earlier use. The same applies to all callers of
lookup_one_qstr_excl() that need an existing name, such as rmdir and
rename. A failed unlink of a cached name gets about 50 ns slower.

Evicted by one shrinker pass over the full LRU, ext4, 20000 names each:
                            before    after
    looked up once           20000    20000
    left behind by unlink        0    20000
    failed unlink twice          0    20000

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---


unlink() followed by creat() of the same name still finds the negative
dentry in the cache, and the new file's dentry is marked as used on close.
This differs only if a shrinker pass over the full LRU comes in between.

  rm something             # leaves negative dentries, while
  rm something < something # drops the dentry.

This difference has bothered me for years.
Recent dentry work has reminded me again.

Prior art: filebench regressed with the change reverted by 4a4be1ad3a6e
("Revert "vfs: Delete the associated dentry when deleting a file"").
In my setup, its webproxy workload varied too much between boots for a
result, so this is open. My change is much cheaper for the normal unlink
case than the change that was reverted back then.

Tool use: Claude Code (claude-opus-5-6) helped me to adapt my
(much older) idea and unfinished work, and to place and validate,
write the commit message, and with "finding prior art".

The idea to "bias" the dput via flag, and the implementation are mine.

Tested in a VM, on the base commit below:
- eviction tests on ext4 and XFS
- 45 s stress test (create, unlink, lookup, rename, rmdir, shrinker,
  umount) on ext4 and XFS with lockdep and list debugging

Tested on 204d9a62039b (two days ago), with and without the change:
- XFS with ascii-ci: no difference, it does not cache missing names
- xfstests -g quick on ext4 (691 tests) and XFS (1028 tests) with lockdep:
  same result per test. These failed with and without the change:
  generic/223 and generic/572 on ext4; generic/453, generic/454,
  generic/794 and xfs/841 on XFS
- create+unlink with 1, 4 and 8 processes, without the failed unlink part,
  eight boots per kernel: no slowdown found, boots differ by up to 17%
- unlink of a missing, cached name: 1 to 3% slower (1.9 us per call)

 fs/dcache.c            | 25 ++++++++++++++++++++++---
 fs/internal.h          |  1 +
 fs/namei.c             |  3 ++-
 include/linux/dcache.h |  3 ++-
 4 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index c427f6ed4e66..4f3d826dede7 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -425,7 +425,7 @@ static inline void __d_set_inode_and_type(struct dentry *dentry,
 
 	dentry->d_inode = inode;
 	flags = READ_ONCE(dentry->d_flags);
-	flags &= ~DCACHE_ENTRY_TYPE;
+	flags &= ~(DCACHE_ENTRY_TYPE | DCACHE_PUT_UNUSED);
 	flags |= type_flags;
 	smp_store_release(&dentry->d_flags, flags);
 }
@@ -969,11 +969,16 @@ static inline bool retain_dentry(struct dentry *dentry, bool locked)
 	if (unlikely(!(d_flags & DCACHE_LRU_LIST))) {
 		if (!locked)
 			return false;
+		dentry->d_flags &= ~DCACHE_PUT_UNUSED;
 		d_lru_add(dentry);
 	} else if (unlikely(!(d_flags & DCACHE_REFERENCED))) {
 		if (!locked)
 			return false;
-		dentry->d_flags |= DCACHE_REFERENCED;
+		// The put that ends an unlink does not use the negative dentry.
+		if (d_flags & DCACHE_PUT_UNUSED)
+			dentry->d_flags &= ~DCACHE_PUT_UNUSED;
+		else
+			dentry->d_flags |= DCACHE_REFERENCED;
 	}
 	return true;
 }
@@ -1117,6 +1122,18 @@ void dput(struct dentry *dentry)
 }
 EXPORT_SYMBOL(dput);
 
+// Like dput(), but do not count this reference as a use of the dentry.
+void dput_unused(struct dentry *dentry)
+{
+	spin_lock(&dentry->d_lock);
+	// Keep the mark of an earlier use, and leave other users alone.
+	if (dentry->d_lockref.count == 1 &&
+	    !(dentry->d_flags & DCACHE_REFERENCED))
+		dentry->d_flags |= DCACHE_PUT_UNUSED;
+	spin_unlock(&dentry->d_lock);
+	dput(dentry);
+}
+
 void d_make_discardable(struct dentry *dentry)
 {
 	spin_lock(&dentry->d_lock);
@@ -2930,7 +2947,9 @@ void d_delete(struct dentry * dentry)
 	if (dentry->d_lockref.count == 1) {
 		if (d_delete_drop(dentry))
 			__d_drop(dentry);
-		dentry->d_flags &= ~(DCACHE_CANT_MOUNT | DCACHE_UNCOVERED);
+		dentry->d_flags &= ~(DCACHE_CANT_MOUNT | DCACHE_UNCOVERED |
+				     DCACHE_REFERENCED);
+		dentry->d_flags |= DCACHE_PUT_UNUSED;
 		dentry_unlink_inode(dentry);
 	} else {
 		__d_drop(dentry);
diff --git a/fs/internal.h b/fs/internal.h
index 9b9f9f3a4e0b..1fccc03c88a3 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -231,6 +231,7 @@ extern long prune_dcache_sb(struct super_block *sb, struct shrink_control *sc);
 extern struct dentry *d_alloc_cursor(struct dentry *);
 extern struct dentry * d_alloc_pseudo(struct super_block *, const struct qstr *);
 extern char *simple_dname(struct dentry *, char *, int);
+void dput_unused(struct dentry *dentry);
 extern void dput_to_list(struct dentry *, struct list_head *);
 extern void shrink_dentry_list(struct list_head *);
 extern void shrink_dcache_for_umount(struct super_block *);
diff --git a/fs/namei.c b/fs/namei.c
index de0b71dd3734..45c3aa976dc2 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -1852,7 +1852,8 @@ static struct dentry *lookup_one_qstr_excl(const struct qstr *name,
 	if (IS_ERR(dentry))
 		return dentry;
 	if (d_is_negative(dentry) && !(flags & LOOKUP_CREATE)) {
-		dput(dentry);
+		/* nothing to remove or rename, no reason to keep the name */
+		dput_unused(dentry);
 		return ERR_PTR(-ENOENT);
 	}
 	if (d_is_positive(dentry) && (flags & LOOKUP_EXCL)) {
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index bcd46719c73e..b626dd34f702 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -241,7 +241,8 @@ enum dentry_flags {
 	DCACHE_NORCU			= BIT(26),	/* No RCU delay for freeing */
 	DCACHE_PERSISTENT		= BIT(27),
 	DCACHE_UNCOVERED		= BIT(28),	/* Name that lost its mounts */
-/* 29, 30 free */
+	DCACHE_PUT_UNUSED		= BIT(29),	/* Next final dput() is not a use */
+/* 30 free */
 	DCACHE_PRIVATE			= BIT(31)	/* fs-specific flag */
 };
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.53.0

