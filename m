Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892143;
	b=rMKbVRB/eCdDbwkE8vYf+EvtVR1TepBwjJynHd0TYhSIsOdfMJQd9e6JgoOHBenJW0HX
	 srdqNU9axWQmP9B/jRrn6GS2OaiOqosU2ZXYSLlN+jHPz/DxQdipaoazT0wgur6Gm47tE
	 Ggbga4DKfQiAR9rHFZFQfQiM2ZczMTWbgzj1peeNts7aI52QnxIJPZqvn9RS/18J05+Yn
	 nHqRBsjGYz0q11zN1fvn5jXZropkNLEOgUD/nAppSJbeVAEcemVtkFVBTQcvnCEGg6qxi
	 wWEvc1dXWeXd0gY88WC2EsHLO+4xVg5rMym6+Gyzaa4LnpWOrOrdntT8qAmzznaBYxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892143;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6lO1KU5zHM1xAKaM8scgGzOORyU9T3Liw7RVqzNvTyg=;
	b=nYqHXtxoe6xZGgF7NOCZNcN3A0rHICP6nowc2X4iLEQB8y0cenBRi2pjZuEcReQ8a/GE
	 LM4E9/S244+rKQtD+xzez6o5UO8hM3TVSZ/sphQkG2Dl6iWnLOIiz/QFuMPmv+ZnHfbTc
	 1cePuWpvF3p0dzth5rNHESGJuQD0+kkBno+q3Y5FhAO1G5+N0AbK2MSFPUrBC2iRbZo7D
	 o1Rde6brlwqVOBHVEdlzwF6BGOAFcyo6+JlYSU18tfH6OtTivgBSM4N0FyfWmLKe+2Vct
	 zk5yb+X0uheZPwBEQ22C7zy22zy4f9xOFm9wJz8uWpJUXldA3bpA0e1/H0gOcCz2/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0ziLPy5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863FE606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0ziLPy5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1567D1F000D9;
	Mon, 21 Dec 2026 22:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892143;
	bh=6lO1KU5zHM1xAKaM8scgGzOORyU9T3Liw7RVqzNvTyg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=B0ziLPy5ie0qUdFTanaE1Hry6i2o0VMiUtK8of1eGl/rJnzAqvAdohDeudLPAErCd
	 T49ZUcI4LLp93FuEb2NadWCNnS5ZiXUcQYPAXHipft/lnJfTu8PLHEvOlyPyfYu65Z
	 wRneYq8u1zlgG03VDa0jwxj+TrWRBo99AwS0m+XfWr7XStGXVwC+6/GKBZoDxkGtRI
	 BwNzRKMkwki7ceMOVyIdrmsfdH+KKZgHNOH//26Q1QlKQgqP8ijMKyxrP2rTywYor5
	 BgUH7yLwgmyzM0R/4zSkbKYVJl3eOqKkPov3aSIHlxTIWuoQcaEWB7HPMgwSCpcIsq
	 awurPzYd3u1WQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:23 +0100
Subject: [PATCH RFC 04/30] vboxsf: store the dentry timestamp in d_fsdata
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
Message-Id: <20261221-work-dentry-atomic-v1-4-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3058; i=brauner@kernel.org;
 h=from:subject:message-id; bh=t+dvP8n2RvrtmObOv1Kwp//fIBI5Q6ckv9x6i5gtFUs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKafuE0IRJMuQ5fM7MTQ8VHgCYKoGPU/SLek8v
 vJe93IK8DqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn7gAKCRCOsFbVPuyx
 LQzHEACWqeJNKDvIeQEv4Fk0Y+/UhWQV7EAv3qaYYheOzW5oLZ2Kud9q1Jh+8e8Nvv5YR+yZafZ
 xam+94tWoS13xXvl+TviO/o+nZSjxP1J+kGgg0iCDL9FTlojZXQHYa5eN5xVlAd4asIAnXO81QV
 DsCUPbNMTFcihjHUlsZA/vcpZSgfMRyY6v2kkjJMFWQNGV3RPDyrSo2EYL3zIGuORfZ8OoMMTwT
 7URffR+vWZEyRzIzGJRPBi0wlZ9t/dVX2HQkM4+XmyoJD4WbHCJqMOGWFuJlQBblVWBTNbawuzk
 xRaBABfBmgKjPFNLdPQmte4cRK1FpIDLHeX6cY/pEB1KxeLOMtwDAMh2bRlyBDpbScmh6I/7RoM
 qDf/iUUwhmN81OjhX6sbUgdorFAVQIHCASZMikPrhepoJPHl2t43WA4tWmJXD2+d1oG5iY+W+b8
 Zj+3aAb98jEunTJEegWFBV9id5qLN0eIqM/jnPfYwXTBBxdrq7+VAeHzr/edB7HNlsYGncIyuFV
 6SFw7zUrbR98PP86N7DnSIdG7iOx8qWr57EOl1AoALrIOEe3w16NBW7tKodx2Q9OogWuxNLNQT5
 X0CEwnXVyJB+27e4ZaTu1uyBw8dKPcwSPDoYtiGfq4BY91sN1ZZ8PD5eINwNFluYDD1+mvz6Qc3
 4H6YJE9ftCxIANA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

vboxsf remembers in d_time when it last retrieved the attributes of the
inode behind a dentry from the host and only retrieves them again once
the ttl has passed. vboxsf doesn't use d_fsdata so store the timestamp
in there instead and add two helpers to hide the casts. The vboxsf
driver that VirtualBox ships with its guest additions has been doing
the same for a long time. This gets us one step closer to removing
d_time from struct dentry.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/vboxsf/dir.c    |  2 +-
 fs/vboxsf/super.c  |  2 +-
 fs/vboxsf/utils.c  |  5 +++--
 fs/vboxsf/vfsmod.h | 16 ++++++++++++++++
 4 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/fs/vboxsf/dir.c b/fs/vboxsf/dir.c
index b9c46c769c4e..4375a998979b 100644
--- a/fs/vboxsf/dir.c
+++ b/fs/vboxsf/dir.c
@@ -219,7 +219,7 @@ static struct dentry *vboxsf_dir_lookup(struct inode *parent,
 	struct inode *inode;
 	int err;
 
-	dentry->d_time = jiffies;
+	vboxsf_dentry_set_time(dentry, jiffies);
 
 	err = vboxsf_stat_dentry(dentry, &fsinfo);
 	if (err) {
diff --git a/fs/vboxsf/super.c b/fs/vboxsf/super.c
index 2c417cacecaa..8230a9b7e3fa 100644
--- a/fs/vboxsf/super.c
+++ b/fs/vboxsf/super.c
@@ -212,7 +212,7 @@ static int vboxsf_fill_super(struct super_block *sb, struct fs_context *fc)
 		err = -ENOMEM;
 		goto fail_unmap;
 	}
-	droot->d_time = jiffies;
+	vboxsf_dentry_set_time(droot, jiffies);
 
 	sb->s_root = droot;
 	sb->s_fs_info = sbi;
diff --git a/fs/vboxsf/utils.c b/fs/vboxsf/utils.c
index 8775fbee1ce6..a254031ea9dd 100644
--- a/fs/vboxsf/utils.c
+++ b/fs/vboxsf/utils.c
@@ -207,7 +207,8 @@ int vboxsf_inode_revalidate(struct dentry *dentry)
 	sf_i = VBOXSF_I(inode);
 	sbi = VBOXSF_SBI(dentry->d_sb);
 	if (!sf_i->force_restat) {
-		if (time_before(jiffies, dentry->d_time + sbi->o.ttl))
+		if (time_before(jiffies,
+				vboxsf_dentry_time(dentry) + sbi->o.ttl))
 			return 0;
 	}
 
@@ -215,7 +216,7 @@ int vboxsf_inode_revalidate(struct dentry *dentry)
 	if (err)
 		return err;
 
-	dentry->d_time = jiffies;
+	vboxsf_dentry_set_time(dentry, jiffies);
 	sf_i->force_restat = 0;
 	err = vboxsf_init_inode(sbi, inode, &info, true);
 	if (err)
diff --git a/fs/vboxsf/vfsmod.h b/fs/vboxsf/vfsmod.h
index 59a4e44c4005..2243c4a67e13 100644
--- a/fs/vboxsf/vfsmod.h
+++ b/fs/vboxsf/vfsmod.h
@@ -74,6 +74,22 @@ struct vboxsf_dir_buf {
 	struct list_head head;
 };
 
+/*
+ * ->d_fsdata stores the time in jiffies at which the attributes of the
+ * dentry's inode were last retrieved from the host. See the ttl mount
+ * option.
+ */
+static inline unsigned long vboxsf_dentry_time(const struct dentry *dentry)
+{
+	return (unsigned long)dentry->d_fsdata;
+}
+
+static inline void vboxsf_dentry_set_time(struct dentry *dentry,
+					  unsigned long time)
+{
+	dentry->d_fsdata = (void *)time;
+}
+
 /* globals */
 extern const struct inode_operations vboxsf_dir_iops;
 extern const struct inode_operations vboxsf_lnk_iops;

-- 
2.53.0

