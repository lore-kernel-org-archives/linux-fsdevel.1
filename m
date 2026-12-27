Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348849;
	b=YSg5XFEskdmSQxE6ukP5VooIBhlIbBU0ZNxs+z3AKim2i7g4nAhaTiIWIglaPvXEkg8/
	 5C3VKefq4evQYthEavx9eTCSU9eiNH3+AAfPwC5gclWIlgVc0eQeGeRtRyZU9JWZ4b2Dg
	 N1RQyjLco8qTcNuozSJbBqPUh2EJd3wzh2sZ/q3h5SA6L75EyytRWgDFZR27EFSWvWbbt
	 ekY4iBDTIUXjkEna99Iagu999H/4noAF309CEPD1BAdP5qQ0JrpwFOrn8D9r9dP+BSPqN
	 gxWD20XSi4NJvsqADBT/X5mm54GwRo2o3lgVhfgAdi6VrEE6dzVxp5bxmGncULBRv5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348849;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lvcVAeG4XH5TWI7Ms3vopnuU1aWoZJhpI38tFWUOurA=;
	b=hC33XLA25VRejolGqUDrz2tl8l+pVgFoaxL9QDTY8uM9mEMOEEeUDd48cnjy0zd3tyYp
	 Y9jH7KJDM98sCx+HsQedCezzVbKOzvY7MVfQ7hYRve35QUxlPOYjpVXEPeZDrYYCHgdKD
	 Gv0X739bT19N5LuAlYqKgb1ZpqrvNSoaG/XutIqdQ8Csa5QGNudm5o4t6GJjfVHY/J1SP
	 a6dl2MRkVwkPjT+9/C3oLW7mdanMd9G3Zi1/7m98BZii+rF8pCbzM/2Ao6gW/tcZ2v6SC
	 oYsipvHZ+MaNnYujGnev5aw54gyjrYGsEZLBEo7VVhTvj1UTGlfneSDqsIh72Um8eSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=GHuKPuKz;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 567BF606A687;
	Sun, 27 Dec 2026 05:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 567BF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=GHuKPuKz
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 66F3BC935A; Sun, 27 Dec 2026 14:20:47 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348847;
	bh=uZoJ/mGe1F4yU98t965+48aeRr0GZKrEQfsTQ0l2264=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GHuKPuKzjRr6D7ol7jShvpRr6OIDw9rAAqPQG9dCdVO1LFi+yJopsWwf1YbiFj3Ws
	 4DcwGzrzQ/ORjgGoH2j9gVgtbMppzJ04IzEY68AjxYCowo07l6FmFZLdoOAYatn9A+
	 8UWEd+/aBYeZZVQLkZXzFYPn9Oc50KbZdPBUN3tHh5UcV16F8kI4zYNZZ2YIz4xodw
	 XRHHof+le/L7Mukcak3RWzHF+xEZYrjrZRK17R5wd3TOEWkCrT3m3zobdQRFazuo43
	 DL98EoIqe6/PdkD8INWfTRZV8bbL8CnYKlncsHgOgOPsgb4qtS1wO+6MdHXUVB8JzK
	 P/5K6FcTuu6cw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 09/11] fs/ntfs3: let streams follow the ACL of their file
Message-ID: <20261227-ntfs3-stream-names-9@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:35 +0900
In-Reply-To: <20261227-ntfs3-stream-names-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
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
Content-Transfer-Encoding: 7bit

The ACL of a stream is the one of its file, but each stream inode has a
cached ACL of its own, which is not updated when the ACL of the file
changes. Setting an ACL through a stream wrote it to the file and left
the cached ACL of the file as it was.

Read the ACL from the base inode every time and do not cache it in the
inode of the stream. Refuse to set one through a stream.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/inode.c |  6 ++++++
 fs/ntfs3/xattr.c | 10 ++++++++++
 2 files changed, 16 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 9482b1234aa..ac5e1114053 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -628,6 +628,12 @@ ok:
 
 	set_nlink(inode, 1);
 
+#ifdef CONFIG_NTFS3_FS_POSIX_ACL
+	/* ntfs_get_acl() takes the ACL from the base inode every time. */
+	inode->i_acl = ACL_DONT_CACHE;
+	inode->i_default_acl = ACL_DONT_CACHE;
+#endif
+
 	init_rwsem(&ni->file.run_lock);
 	/* Most fields are the same as the base's? */
 	inode->i_op = nb->vfs_inode.i_op;
diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index 5b42b5b2f44..4d6c1cd5397 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -563,6 +563,11 @@ struct posix_acl *ntfs_get_acl(struct inode *inode, int type, bool rcu)
 	if (unlikely(is_bad_ni(ni)))
 		return ERR_PTR(-EINVAL);
 
+	if (!is_ni_base(ni)) {
+		/* The ACL belongs to the file. It is cached there. */
+		return get_inode_acl(&ni->base->vfs_inode, type);
+	}
+
 	buf = kmalloc(PATH_MAX, GFP_KERNEL);
 	if (!buf)
 		return ERR_PTR(-ENOMEM);
@@ -681,6 +686,11 @@ out:
 int ntfs_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct posix_acl *acl, int type)
 {
+	if (!is_ni_base(ntfs_i(d_inode(dentry)))) {
+		/* The ACL belongs to the file. Change it there. */
+		return -EOPNOTSUPP;
+	}
+
 	return ntfs_set_acl_ex(idmap, d_inode(dentry), acl, type, false);
 }
 
-- 
2.54.0 (Apple Git-157)

