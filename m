Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475487;
	b=tokwRqQc0AeQd5Cbim3MIA0SswHRh/70JsR5eBf2XzLfBAQJ0MQJTHhzgaJKSmM1pDNo
	 pvplktnEqVff/Pw2csbAbR7xk6MwCDiu6DgFVqlqFxTUkA61t3Sk77/7aSb4vdbJJZzio
	 toByaenQ6quEDVbfUzxL0BAWAavTlBic8QRzSpZWFqTF3aAPF0WpidFtNABSOGMSs5J8Y
	 pwFqI5Y4gseyTbr3zKyzfJNT2pVpCk/Aq+V9ukg0sjSldvGrU6A2IW8+ltuK9UqturqeI
	 U3PTEMM/gd43TswUT8GMk+ch9z1mW1pzZ1bvV5DzEcJ6Qwm3YLTj1ndfZ7JuCWBj5ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475487;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eTszM4Hio5p5Zrjpyv9zWR065iazLxNUUwuB8xQlxLc=;
	b=LicG10Iid9iaWTOsySMkW2D4EKO/0ocSqGyVpxvqQkUPQaBtWzTOUrY37danJNnlXR+L
	 +0ooUNDzQHGZBIZY95UfDV1HkO/TrwaAM9U2Mz5ScMngQB2KjpOwuLVmsNWaKcEB4NNdA
	 UCIgAGPxEgQjl3T5OupSei25o5ke2r5gAny9L0cuMcA9b0CPrxkIe+lCi5uzwCsJ7B4iL
	 kUPC5BcKXwREaYG2vIqjQRuhaOF/pVDIkYOIJ9WYL0P1UTsHiGuRFME5yEMO3iPsyOqf7
	 nElTurUSI0MXxsUNQOG/ysZWoc78I0/yHqjbM4oia9rWE6oGySb6VPU74kzD0+4rWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=PP30HQGB;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9785B606A685;
	Mon, 28 Dec 2026 16:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9785B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=PP30HQGB
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 9E8CEC9358; Tue, 29 Dec 2026 01:31:25 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475485;
	bh=f+uO08a61Kc1isEcoAeEUCqlYCF8wE2CCvchvqlEhNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PP30HQGBAiwXVBd14o73jpCFa+sY6PiLg0lCIUaEtzqUBFuKMWYFAhC/DsVAUwrFH
	 OXTKj0CeQ+yQz9lJzojxot4YLF7yYzVu7OB7RB045aETn98dO5Goj+b4mXh+RrfZJ0
	 43uFtxxXyc3jsV9693at6xlj8wnEJz9iKMy3+wbUgc546kZIIqXAoIn3eyCr0YwKK+
	 2fBPaXaMf3rPff/cdpdatkU3RbNWJ2rFjmFOFUNzkgIx+x+rP3hdfuNFCt8to3A4J5
	 n5dO7r6yB3LzWmJlOJ69cOqBXK/Q+i8X986ChqhYK54pUziQTxJs3LUhRVgmWn62JT
	 hlmhZSj4UuTBw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 08/13] fs/ntfs3: do not find a removed stream by its name
Date: Tue, 29 Dec 2026 01:30:56 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-8@snowrabbit.org>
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

A stream that is removed while it is open keeps its inode in the hash,
and ntfs_test_inode() still matches it by its name. Creating the stream
again then gives the removed one. What is written to it is lost with the
last close. Removing it a second time, through another link of the file,
takes the link count below zero.

Mark the inode when its attribute is gone, and skip it in
ntfs_test_inode(). The new stream has the same name in the same record,
so ni_find_attr() must not find its attribute for the old inode.

A lookup of "g:s" in another directory can have got the inode just before
"f:s" is removed, and hash the name after ntfs_unlink() has dropped all
of them. Look at the mark again after d_splice_alias().

attr_set_size_ex() and attr_force_nonresident() took the missing
attribute for a corrupted volume, also in the last close of the removed
stream. Do not make the inode bad in this case.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: new. v1 named this as a remaining case in the cover letter.

 fs/ntfs3/attrib.c  |  5 ++++-
 fs/ntfs3/frecord.c |  4 ++++
 fs/ntfs3/inode.c   |  3 ++-
 fs/ntfs3/namei.c   | 22 +++++++++++++++++++---
 fs/ntfs3/ntfs_fs.h |  3 +++
 5 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index fc13a1a5..e3548d38 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -422,6 +422,8 @@ again:
 			      &mi_b);
 	if (!attr_b) {
 		err = -ENOENT;
+		if (ni->ads_removed)
+			return err; /* The volume is not corrupted. */
 		goto bad_inode;
 	}
 
@@ -2846,7 +2848,8 @@ int attr_force_nonresident(struct ntfs_inode *ni)
 	attr = ni_find_attr(ni, NULL, &le, ATTR_DATA, ni->file.ads.name,
 			    ni->file.ads.len, NULL, &mi);
 	if (!attr) {
-		_ntfs_bad_inode(&ni->vfs_inode);
+		if (!ni->ads_removed)
+			_ntfs_bad_inode(&ni->vfs_inode);
 		return -ENOENT;
 	}
 
diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 4b6d8dd0..029a3dc5 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -210,6 +210,10 @@ struct ATTRIB *ni_find_attr(struct ntfs_inode *ni, struct ATTRIB *attr,
 	struct ATTR_LIST_ENTRY *le;
 	struct mft_inode *m;
 
+	/* A new stream may have the name of the removed one. */
+	if (type == ATTR_DATA && ni->ads_removed)
+		return NULL;
+
 	ni = ni->base;
 	if (!ni->attr_list.size ||
 	    (!name_len && (type == ATTR_LIST || type == ATTR_STD))) {
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 503b4e52..68874f47 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -665,7 +665,8 @@ static int ntfs_test_inode(struct inode *inode, void *data)
 			/* default file (not ads) match. */
 			return 1;
 		}
-	} else if (ni->file.ads.len == name->ads_len &&
+	} else if (!READ_ONCE(ni->ads_removed) &&
+		   ni->file.ads.len == name->ads_len &&
 		   !memcmp(ni->file.ads.name, &name->name[name->len + 1],
 			   name->ads_len * sizeof(u16))) {
 		/* ads name match. */
diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index 265e5c93..f733c384 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -195,6 +195,7 @@ static struct dentry *ntfs_lookup(struct inode *dir, struct dentry *dentry,
 	struct ntfs_inode *ni = ntfs_i(dir);
 	struct cpu_str *uni = kmalloc(PATH_MAX, GFP_KERNEL);
 	struct inode *inode;
+	struct dentry *alias;
 	bool ads;
 	int err;
 
@@ -236,7 +237,17 @@ static struct dentry *ntfs_lookup(struct inode *dir, struct dentry *dentry,
 	if (!inode && ads)
 		return NULL;
 
-	return d_splice_alias(inode, dentry);
+	alias = d_splice_alias(inode, dentry);
+
+	/*
+	 * The stream can have been removed through another link of the file
+	 * after dir_search_flags(). See ntfs_forget_names().
+	 */
+	if (!IS_ERR_OR_NULL(inode) && ads && !IS_ERR(alias) &&
+	    READ_ONCE(ntfs_i(inode)->ads_removed))
+		d_drop(alias ?: dentry);
+
+	return alias;
 }
 
 /*
@@ -334,8 +345,13 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 	} else {
 		ni_lock(ni);
 		/* Remove ADS. */
-		err = ni_remove_attr(ni, ATTR_DATA, ni->file.ads.name,
-				     ni->file.ads.len, false, NULL);
+		if (ni->ads_removed)
+			err = -ENOENT; /* By another name. */
+		else
+			err = ni_remove_attr(ni, ATTR_DATA, ni->file.ads.name,
+					     ni->file.ads.len, false, NULL);
+		if (!err)
+			WRITE_ONCE(ni->ads_removed, 1);
 		ni_unlock(ni);
 
 		if (!err) {
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 6cb5d372..0dce2a2c 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -404,6 +404,9 @@ struct ntfs_inode {
 	/* Keep track of FS_NODUMP_FL. */
 	u8 nodump;
 
+	/* ADS: the stream was removed, but the inode may still be open. */
+	u8 ads_removed;
+
 	/* true when delalloc should be disabled. */
 	u8 disable_delalloc;
 
-- 
2.54.0 (Apple Git-157)

