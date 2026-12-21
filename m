Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892137;
	b=exkt4hIcZJYfPBjw65qyLP+WN9rWIlgQLcDnHa1W88RRPfKf/Q9M+q0eUy/z02KvP6z8
	 wshkXsTnLDYalpdyQ9JZDAl0cGA8tOu67bayGJsbmwH+XKK1sy2lw1zU0xtTSewJfWINk
	 RsDVIg4wNlDsIrYvpnitIIZSlHHJyzKISvtv4PY9rHC0o3ZygqdCMQzjLpTPRKM4MCn+D
	 Sby0JmzB8z6wddlRGeoC1nEbAzRE3lCzXnM56YmV3wj67pWQDHrNKy57XYWF4hNvm2/6T
	 T07riXaAoofCPEuBFeqa2L66mXCJCTdy7OtshiXY6DWn/DHbz4FKRYfLIxjN0lLE+Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892137;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5ZNmq5ij+QekCynZuhCvLViqteE0pfGF6+WOxX4rxvI=;
	b=U0NK3Vulz98SxdXweer7748tRYuMlAoQCfb8V3pkKDJHHj744udTBDYqPXoQaIi9HHiN
	 Ypmj5JFNkKsBwoO6yy/DEQeB1ssK+9WFlexZqNRMTiUEn0RgXAXft4Slc2In5xmkfYckI
	 yuYhSkA7chxFlCEEt/X3thtPTl+Gvf5zZlg5G/3IBjVM3zWiAtVdRqNmwfWUFdYHLrZch
	 mNLvf9kOjejCpx/L2e+ePIY2sKMUSILj+Fvf5g//8f1Ha653oUQvk4OFhq+iQ7cg3hyQH
	 gJWmO5pUII7rSgm/2/xtjQzTv8ItANayGRQrQkGurNWDKoy2ds4HcRYNkyCN3pf0aGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJsgjRKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1F7606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJsgjRKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F94D1F000DB;
	Mon, 21 Dec 2026 22:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892137;
	bh=5ZNmq5ij+QekCynZuhCvLViqteE0pfGF6+WOxX4rxvI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mJsgjRKk1SiEO0ZHqHPLNIOu0EO1sGXprvusoJGlq6y72q1rogyEpZInqCFbeC0St
	 9pAzWks7E4j9bM5Ss6TeBA2DMSq8GEsO+m47+/Dl0As+DuTtCCDeRksCAEYqsHFu5t
	 X4IqSx8GNsx9I1C+ZaoTGEP7gMnEro8nbc/HPFZv7NSq41/G2G9oBWoFsJTD995TVD
	 0bVVsYGAjSonAFxw0sk2Jb6P3eHvwekmjuVfzzqkJgUTilNqwzVdvv1/xMx7pNA1SO
	 Bgz1a0YVDd7S6ECYzS3itZaCM3uIzzS72tI6R6Q8RGWUVhYsYLKlVjGvjLhREejDrl
	 VNHKk2BKvyLEQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:21 +0100
Subject: [PATCH RFC 02/30] kernfs: store the directory revision in d_fsdata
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
Message-Id: <20261221-work-dentry-atomic-v1-2-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2197; i=brauner@kernel.org;
 h=from:subject:message-id; bh=dv9Z7vjM837zxLd53Fiu/NDerSoCHUmKNAK3iqtomtc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKafrT0H0wbBbsN/SNVwLlGUYv9DuZvTpL3Np5
 yFHJAdLCvOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn6wAKCRCOsFbVPuyx
 LbtLEADDjkgGJJFxOZUuHwzmw0RRPSvwT7P0WeaFYIQt2jVK73+z7/zAMBjdqqm25P2CPxdW047
 GmCg42U2bHsVSnLSMe+sDuUFt9XAkCroEEC9SJuR0PX49jqQ/Ren69GWUhymB31PW8VksGLknjH
 7A2Y0SNnZQwuRfV1lsSsNuw6JDrprkrOfdbON+BAkgXuxOEZ4TdT1EyHmAZK1yT7nrWUltE1pqJ
 /Yb90cow9KAo92O/hX6mNpxA3eo8Bm9O3VbTZnOVLWpVFZChoSUGYlQmd8fkj6pDCHyuy8gc6oN
 rgKRT4OWk1Pc8ntwArxbElK9T0KW/85Xle/cLDx+LwLGgr2XwC2HSWQZ1lSnW8ojM4U01Cq2Zdx
 YB22gRsK5snR64NtFiSinjQawacMSCyzEi7ToqKlNvhGJOPU2C3Z1Dt+G/8atrrWaTTiMfpIm4H
 IwZyCWu3UoaPsZj8XO49nPqABjNlwdP64XRObMdkxPEDLQtWQeHELxrlSOaN6K86WkxSbFDKpXH
 AKwyBgr2xI6MWOSuDXHIRtEEthjbM0bE5NZw5UH+5Zvsy9VhHwhUGZz9FU0ZHtzv5KwYx5OMcuk
 BJBetitq35E5DyGMXKXjhnQk+SLqbl/71yL/LcbaxzwI0t8xJQ5kt1HloSHPpbLSUk9E81lP43E
 HKoyXDdWhZvc1eA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A negative kernfs dentry is checked against the revision its parent
directory had when the dentry was looked up. That revision is currently
stored in d_time. kernfs doesn't use d_fsdata so store it in there
instead. The same was done for cifs, vfat, and orangefs back in 2016 and
it gets us one step closer to removing d_time from struct dentry.

Note that d_fsdata is initialized when a dentry is allocated and d_time
isn't. A directory dentry that came from a file handle and was then
spliced into the tree by kernfs_iop_lookup() never has its revision set.
If rmdir turns such a dentry negative we used to compare whatever
happened to be in the slab object. Now we compare zero which can't match
because adding and removing the directory bumped the revision of the
parent twice.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/kernfs/kernfs-internal.h | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/kernfs/kernfs-internal.h b/fs/kernfs/kernfs-internal.h
index 9bba1fc8acfd..eece31dc0dc0 100644
--- a/fs/kernfs/kernfs-internal.h
+++ b/fs/kernfs/kernfs-internal.h
@@ -152,10 +152,15 @@ static inline struct kernfs_node *kernfs_dentry_node(struct dentry *dentry)
 	return d_inode(dentry)->i_private;
 }
 
+/*
+ * ->d_fsdata of a kernfs dentry stores the revision that its parent
+ * directory had when the dentry was looked up. Negative dentries are
+ * validated against it.
+ */
 static inline void kernfs_set_rev(struct kernfs_node *parent,
 				  struct dentry *dentry)
 {
-	WRITE_ONCE(dentry->d_time, READ_ONCE(parent->dir.rev));
+	WRITE_ONCE(dentry->d_fsdata, (void *)READ_ONCE(parent->dir.rev));
 }
 
 static inline void kernfs_inc_rev(struct kernfs_node *parent)
@@ -167,7 +172,8 @@ static inline void kernfs_inc_rev(struct kernfs_node *parent)
 static inline bool kernfs_dir_changed(struct kernfs_node *parent,
 				      struct dentry *dentry)
 {
-	return READ_ONCE(parent->dir.rev) != READ_ONCE(dentry->d_time);
+	return READ_ONCE(parent->dir.rev) !=
+	       (unsigned long)READ_ONCE(dentry->d_fsdata);
 }
 
 extern const struct super_operations kernfs_sops;

-- 
2.53.0

