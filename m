Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475495;
	b=TLhRHOGaO8/GUjdxBHSTtQnLqB7mGAoCBv0Cpf4eQGF4wHd+v/7YnUZhq7KwEms8BhqC
	 fuX3nR3h64zG79yWjamFQfvsdP6cyk1ck4rYvBh/8soEmDpD9TawJ+IVN0JSo9J401v59
	 l220+y7v9L3xnGWUCvBmjwdUOQRMUdvdUyilas9zebSgR6ZHnCLwpKJQ+7HpFxuIMgfsv
	 Ytu7DpCgfHAIxXI15qZ35UV3QTq+YH1z4/CBO/IU2+SBQl3qtxY2TWtmBDOL6oKnG0PCD
	 mu9ephUe2UFZ0Xiswd8TzIO8N72BO/AA6HY0Vu9G++4ocCRdi+JwNxDhLiqqwzwM1xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475495;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PzSUsMk6BKyME/fwuc/8bZ/lzbtc3W8sBJVE7f0Xj/s=;
	b=VP8zJxrqMlHALyNzpoRpUfMd9lkHlhTimb/n5N0t78PVv6xwJm6SQFjDZVL5IQlBp1NV
	 0ydJrn2o6T8KQx/vYlo7D3F2j9nu+mDgU4vOZ02nyLPHLDg0fFfz6qgQVvi7zKhcWpgu2
	 STP3YRz7J6u/vUHyTI1gVnPAZJVi+8sIe6x0kg+2Tr36sDVtXAR7jMWODKGk9eLOiprpc
	 L/AzCOqQO5LIPkwlvQUKonl6i/XIwDX37jlhsrDcHA9q7zq8mSDhGvHBWGWo2Qi1RJ4Zk
	 GfMgLsBeFWyFpJCH/hSX+kR9BgAvBWxo4j/VHylOgq/T+5CdtnwuSxTxGGqtiahfLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=TGa18DYx;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04248606A69C;
	Mon, 28 Dec 2026 16:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04248606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=TGa18DYx
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 0D18CC92FC; Tue, 29 Dec 2026 01:31:34 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475494;
	bh=E4j1Gmpo7s3uEWYvFtdiYtXnGKHyahvInaTAJ+zGLfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TGa18DYxzLnct6gaOV5mekQiJ9+gyEskp2i3kU4D+Du0bP0eCjiaKaUG+LEWZ8liU
	 +9CakMu6hrVe6UhHFyR4IJY85CdABhhwabT4Ab9yjijRnhAMbH3X4dKvCcpRT9OvgR
	 wRpqJUaMPC3squSLZM28yAORLVWHT6nwjss+FtVkfWBTzaRPwxFwIPOq6jxG4PnsLA
	 GMpMXA4E2Jf0CTqp7XXl33MO5dD/7N3D/nTRgP6XHBO2bRDgj+NYFFEXkrO/sQ5TPP
	 FcmUZulodPlUk7Bjg09koR7NIhZozWC6V0f2B3kyqcR3DS8YogLO2Z/I222UoFuctJ
	 NxgiP6ye0i+xg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 12/13] fs/ntfs3: let streams follow the ACL of their file
Date: Tue, 29 Dec 2026 01:31:00 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-12@snowrabbit.org>
In-Reply-To: <20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
	<20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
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

The ACL of a stream is the one of its file, but the inode of a stream does
not have NI_FLAG_EA, so ntfs_get_acl() finds none. Only the mode is
checked, and a user whom the ACL denies the file can read and write its
streams. Setting an ACL through a stream wrote it to the file, and left
the cached ACL of the file as it was.

Take the ACL of a stream from the base inode, and forget the cached ones
of the streams when the ACL of the file changes. Refuse to set one
through a stream.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: keep the ACL of a stream in the cache and forget it when the file
gets another one, instead of ACL_DONT_CACHE.

 fs/ntfs3/xattr.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index 4962715c..b31ea93e 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -566,6 +566,11 @@ struct posix_acl *ntfs_get_acl(struct inode *inode, int type, bool rcu)
 	if (unlikely(ntfs3_forced_shutdown(inode->i_sb)))
 		return ERR_PTR(-EIO);
 
+	if (!is_ni_base(ni)) {
+		/* The ACL belongs to the file. */
+		return get_inode_acl(&ni->base->vfs_inode, type);
+	}
+
 	buf = kmalloc(PATH_MAX, GFP_KERNEL);
 	if (!buf)
 		return ERR_PTR(-ENOMEM);
@@ -606,6 +611,21 @@ struct posix_acl *ntfs_get_acl(struct inode *inode, int type, bool rcu)
 	return acl;
 }
 
+/*
+ * ntfs_forget_ads_acl - Drop the cached ACLs of the ADS inodes of a file.
+ *
+ * They are read from the base inode again.
+ */
+static void ntfs_forget_ads_acl(struct inode *inode, int type)
+{
+	struct ntfs_inode *ads;
+
+	spin_lock(&inode->i_lock);
+	list_for_each_entry(ads, &ntfs_i(inode)->ads_list, ads_list)
+		forget_cached_acl(&ads->vfs_inode, type);
+	spin_unlock(&inode->i_lock);
+}
+
 static noinline int ntfs_set_acl_ex(const struct mnt_idmap *idmap,
 				    struct inode *inode, struct posix_acl *acl,
 				    int type, bool init_acl)
@@ -676,6 +696,7 @@ static noinline int ntfs_set_acl_ex(const struct mnt_idmap *idmap,
 		}
 	}
 	set_cached_acl(inode, type, acl);
+	ntfs_forget_ads_acl(inode, type);
 	inode_set_ctime_current(inode);
 	mark_inode_dirty(inode);
 
@@ -691,6 +712,11 @@ out:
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

