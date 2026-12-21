Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843159;
	b=4/RbBKXJGgmj3sphTy/NlXusLNLWs7hljyW9V/6x/Nrcv0Tg19fU0HEDqHQdZLp+H4Wb
	 MP0SEs/rRqvdIQTI9JTT7dh7UCtfEAzxCxlCvQcuEtzDsA3wD6tkBSceDe4ceWt88Gvz/
	 hd/hu2p5+h4UYAGw6O2FujQZ0nQ4XB/x/jFKajCEYFFTIf4cTQ3pn5ByvxK1wPFIurA7t
	 pNyxPjMdaTLTqYAQwz8AFwsFK0UIsqwztCRZk/NeFt2BVNbwzosWVbIX7vXPgJXJpQDL4
	 s1emGuEwmch4jQ2E2SWdtEd542cCrNY9H/Cuh6bsOKtQvK4HLRiT1ZA9b+V3sVpDLzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b5mhx+eNSDmypXkwy7koYv74wcQvLQWs6iwdJAyeBV0=;
	b=ftb6AuMClbesk5aqU8BNBn6bo+YNlPS8UVVH72OeWyBPBNU4onpgNh6mUagCa30zvsgW
	 N1DHdymIbAjW+bpZ/petl2OwCs8MB4zEmAWi/zrjrXkSzY0Tn3Co9TEBvEnNXfGuO/c+r
	 vMtt5kpujrUNlZKagfcLJ6EccEAklSS6KAyL9k+9d2GgFMcty8LZXKzxSaLGtmXG4zlZh
	 3JV/VF8AbvL5/MP0Qvn7Q8VMdqzHiY4YQ8SJo3HtcP4W3MJC2J9Fd44WiFKshRFAOlmUm
	 6Gk/ZgmCp7I73lmIrjOoWyrpHKDEyJI2Q+Fadtq1lzkwhqLJVBbB5Tg42USjNYri1qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Zaq+pstR;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11402606A334
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 08:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11402606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Zaq+pstR
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f52b18e6d0so18847705ad.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 00:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797843157; x=1798447957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b5mhx+eNSDmypXkwy7koYv74wcQvLQWs6iwdJAyeBV0=;
        b=Zaq+pstRA3zJEzXVeGzOJny/p14pDzpfYz0XwFne0qN07q8Q2ajxaKCox/ptYf1Xye
         Zk1FogueEu5EHGqZpelLgosI5s/nqWqvj7UXzrUWIM+rQ0JRA7ZsUZEZDMPNhDP3Kn0T
         PI1z5vTrmGLHY3sX2+5oKt/hkayBNfYMu27BWhQrYV0nxLW6VqoajCclzpKU/23iZEsA
         VKI6i6FAYJAls0qIcgeun8VaYWTWWyIqjtpUNZTYLwZuGu5eLKKj0Dg3ZhTqSEwfy8nB
         j+9GeNZngszuCqnCzScsVF5hFkIeTQRMD+7E19yPbPowJLHaAk8hI7OYX3+emQW6a0AE
         y1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843157; x=1798447957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b5mhx+eNSDmypXkwy7koYv74wcQvLQWs6iwdJAyeBV0=;
        b=igNfenkOhN05TwAk9GZPeiJmr6uvHZjuXmMfxMDwZ11JBxGAKf3lTjelxs4o8lN8dk
         XbvTwOPfQA0LiXjMZjeVPL0S8Dl9LFkUhV2n927fMx3OaXHj8i9QAK7zGrZEH0pHdUtD
         81jOchKVcokF3MINT6TVA6iMRgMtJmLXnLCfSWNFfZa2SvnJqjdoCcHpV3RNEIsC8sTS
         QMkNfcSVj+L+LzEYbFbFzxhC79zAd/P8kxy/vwWK1liS8B6QXO0/zTebPMAS3Zqe8M5K
         WKsVfs/wHAKg5nFBmrSFMzXiNmW+vcAVPH4P3pnWIIv23saDLdV7bNoKP5GFkf0TfbFq
         Qkww==
X-Forwarded-Encrypted: i=1; AL+hErH5zNpgWmddM1UoUpnLpAyUCz56JRPYUUGzOWKLoxU38qKYjQYybVhVpPniz8QrTwdGXbx+qeiTE8IX7kEu@vger.kernel.org
X-Gm-Message-State: AB4q+uFYoLY3fXBLo8pdgooGdbjbhxtLM6uvkyJeASj8nH7SNXF09er4
	f1Fw0Y7eeD1ktAUQTuOoNrlMX7SeAx/1TaQ22gzx180XQZEBb2CTTb0ceZ+AQoPCmfw=
X-Gm-Gg: AZFdTZfku3vhx+PxWdHRbRcUJKCBX/aT4I7kqZt3Vpo0gWxIbP8qf//NETc9B8mfOiN
	pZbaDkmoMwlyZjhfJXdffZ7vqDR0GimGOHk2T0WT4AxBA/offZCfTWKhnQBaXI1g9gRwU2jnzph
	bC7lvoiJX02CvR+0WjnMifmXrzfSjphrbHrhTPtTnb+7+i5ApK9gGUsnWBBVNvC0479BjB8ehix
	MJiIwtMNcDJTAeWoFWdlsoTKE/VLlNXXrIcibpnTZwfnktw1KmONF7anwpPF3XcD9wrS7pJIyFs
	4QD3nsW7DC/AzHWG4oQJupjw/z0T48y2FjmukXxWaDXYNRdhBvpE/zDi0iuhk7+hPYfF39F9aXf
	8w9TVhoykz8twpH2k49vylR1jNuY5M0H4dk7UWCfkweXrUzJohtraV/+EE0sXld4uFbNF/9EIIq
	e3bK931OnqNhobQWBv0pvfOePisgr7Y2RQL+5c6LEZioLOOBrxTBCVtkKpcfi+Nf3H1Bv4jmqWg
	7w6T58YkDYcN5uA69v4ijUYoRHP3fOBK30+5wYpgj3qjlBnbBCjiaAJ/GuQmcS5HMb2JmC1+BsI
	ON/a1rMg3vpDhLokiLL4aPGmkPMvLJ7p//OuRTEh9McA9b0jrLCoaol9s2JaHhnjyQ7ngR6a4LF
	Y
X-Received: by 2002:a17:903:37cd:b0:2f7:12e6:2dd5 with SMTP id d9443c01a7336-2f712e63074mr35379805ad.44.1797843157297;
        Mon, 21 Dec 2026 00:52:37 -0800 (PST)
Received: from localhost ([116.132.239.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm36930865ad.46.2026.12.21.00.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:52:36 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fs/namespace: call clone_mnt() outside namespace_sem in clone_private_mount()
Date: Mon, 21 Dec 2026 16:52:31 +0800
Message-Id: <20261221085231.1234482-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

clone_private_mount() currently holds the global namespace_sem shared
across clone_mnt(old_mnt, path->dentry, CL_PRIVATE), which calls
alloc_vfsmnt() and performs sleepable memcg-accounted and percpu
allocations.  Under memory pressure or memcg reclaim/OOM (e.g. during
overlayfs mounts, the sole in-tree caller), blocking in alloc_vfsmnt()
while holding namespace_sem stalls mount/umount writers and cascades
to subsequent namespace_sem readers across the host.

clone_mnt(..., CL_PRIVATE) does not need namespace_sem once copying
old->mnt_t_flags is skipped for CL_PRIVATE (mnt_clone_internal()
already calls it locklessly, and skipping mnt_t_flags also fixes a
data race there): old_mnt is pinned by the caller's struct path,
mnt_devname is immutable until free_vfsmnt(), mnt_flags and mnt_idmap
are read safely via READ_ONCE(), and setup_mnt() synchronizes via
mount_lock.  Because the resulting CL_PRIVATE mount is detached with no
children or propagation links, releasing namespace_sem right after the
validation checks is safe.

Scope namespace_shared to the validation checks only, call clone_mnt()
outside the lock, and return ERR_CAST(new_mnt) so -ENOMEM is not masked
as -EINVAL.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/namespace.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index e9e8887bf320..564230ab7a21 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -1338,7 +1338,8 @@ static struct mount *clone_mnt(struct mount *old, struct dentry *root,
 
 	mnt->mnt.mnt_flags = READ_ONCE(old->mnt.mnt_flags) &
 			     ~MNT_INTERNAL_FLAGS;
-	mnt->mnt_t_flags = old->mnt_t_flags & T_UNBINDABLE;
+	if (!(flag & CL_PRIVATE))
+		mnt->mnt_t_flags = old->mnt_t_flags & T_UNBINDABLE;
 
 	if (flag & (CL_SLAVE | CL_PRIVATE))
 		mnt->mnt_group_id = 0; /* not a peer of original */
@@ -2462,35 +2463,35 @@ struct vfsmount *clone_private_mount(const struct path *path)
 	struct mount *old_mnt = real_mount(path->mnt);
 	struct mount *new_mnt;
 
-	guard(namespace_shared)();
+	scoped_guard(namespace_shared) {
+		if (IS_MNT_UNBINDABLE(old_mnt))
+			return ERR_PTR(-EINVAL);
 
-	if (IS_MNT_UNBINDABLE(old_mnt))
-		return ERR_PTR(-EINVAL);
+		/*
+		 * Make sure the source mount is acceptable.
+		 * Anything mounted in our mount namespace is allowed.
+		 * Otherwise, it must be the root of an anonymous mount
+		 * namespace, and we need to make sure no namespace
+		 * loops get created.
+		 */
+		if (!check_mnt(old_mnt)) {
+			if (!anon_ns_root(old_mnt))
+				return ERR_PTR(-EINVAL);
 
-	/*
-	 * Make sure the source mount is acceptable.
-	 * Anything mounted in our mount namespace is allowed.
-	 * Otherwise, it must be the root of an anonymous mount
-	 * namespace, and we need to make sure no namespace
-	 * loops get created.
-	 */
-	if (!check_mnt(old_mnt)) {
-		if (!anon_ns_root(old_mnt))
-			return ERR_PTR(-EINVAL);
+			if (!check_for_nsfs_mounts(old_mnt))
+				return ERR_PTR(-EINVAL);
+		}
+
+		if (!ns_capable(old_mnt->mnt_ns->user_ns, CAP_SYS_ADMIN))
+			return ERR_PTR(-EPERM);
 
-		if (!check_for_nsfs_mounts(old_mnt))
+		if (has_locked_children(old_mnt, path->dentry))
 			return ERR_PTR(-EINVAL);
 	}
 
-	if (!ns_capable(old_mnt->mnt_ns->user_ns, CAP_SYS_ADMIN))
-		return ERR_PTR(-EPERM);
-
-	if (has_locked_children(old_mnt, path->dentry))
-		return ERR_PTR(-EINVAL);
-
 	new_mnt = clone_mnt(old_mnt, path->dentry, CL_PRIVATE);
 	if (IS_ERR(new_mnt))
-		return ERR_PTR(-EINVAL);
+		return ERR_CAST(new_mnt);
 
 	/* Longterm mount to be removed by kern_unmount*() */
 	new_mnt->mnt_ns = MNT_NS_INTERNAL;
-- 
2.39.5

