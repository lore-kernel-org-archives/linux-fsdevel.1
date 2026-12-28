Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475474;
	b=fLQliyH8QK9KceYHD8yKcxAmdJAi/Fx/63WCRji7qNWFuqvPx27Y+x1278IClig4vcD5
	 dNe+kCcVKDswC3S/dbo+Vykl8kEjN/CzI9WsVKUsxKivx8w6srt7KVFPsX5at/VNYWj8V
	 0W78K/CPi7aZLM+TRebjn+WJOKnYSUcHw/i1GbOZvXNGTar4aj1mRf0CgLsnUax1WOtX6
	 Jje0yKHlDVtHKpaF4Msdq1UW2Zq/hX4AaJTGBguFmQv6rEEsieosdAlZd856R4s+H+Axp
	 HD3S8FHCu52hISFtlqvPTpwgN60sfC7ea2etJEV80v6fWquEhTXOVmL4HgzIDPaY1MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475474;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SlAtgjmaLXFMoOXceAXeGdJ7QEiwaw1lELbQQmbTzjM=;
	b=Bm7Ae8pqBOo6JqQD+sihapA+q8moTMPuDA+UY+xa6cTdfh7QTsal4432WoG4NS1J2Jlv
	 sF2j5xoz/dTnUI3PaXDVUT6GlgOeTg9gXq9UTwTGq9lkTnZxM9PH6WyJCMNSQSstE/ZJt
	 D6Kn0fEVe80qKDZ1mCpr8tz7jF+NX5hOkXhy5Hgv0hm5D6x2ECf0xpBYy6enX/L128/dR
	 Pl5ZUl5C3liQqG8o4HHFBp3SikwVPloZciYsvqX+vStMnb1gf9z9APs/+dO3AhsK4dSCc
	 PtDbG243cFCv3thtU7pkdhKTIn0m3bWiIG8/Y4prn6WZDte8Q5xnBWVC8LVxeCrZsEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=aWvabwyr;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9228606A692;
	Mon, 28 Dec 2026 16:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9228606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=aWvabwyr
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id F236FC935A; Tue, 29 Dec 2026 01:31:12 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475472;
	bh=RMSkK12qnBuykQdZG1CtcOtDbM5IpSnxfUXeZMp9oOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aWvabwyrZw6s55/N2ZHWfl4Um6no7c/iUaUUNMwgTTnDGxtDSxFWeBh8VXPUVYbIS
	 oy32KiZUTaTGXxntEfC0mi756ThGRxVY/xoP56cYFXUy8h2PBJYLXc5pHxIQitM5B7
	 vkqo5MDujGeUOVKxUV50dF5uvflVuQNiMeXUxPM4IGvUf5uQLah9GJ/Uz/qNOnG6jb
	 8mqHvTb690lTuoQUHJAEhOWA6/o5MqRvIA7cY7XWqOZCe89UZPQYXQRc282RcwDOzk
	 s1n1JOaBBwe+TRXDTsZygJh5QmhwUXuKm5tHuzBDYwd/n9Hdq7Vv6CV7FaAFGpmGcD
	 suZjCYGdT0htg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 02/13] fs/ntfs3: put the entry back if its replacement does not fit
Date: Tue, 29 Dec 2026 01:30:50 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-2@snowrabbit.org>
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

indx_delete_entry() replaces an entry of a node or of the root with the
next entry from a leaf, which can have a longer name. If there is no room
for it, the root or the node has to be split, and that needs memory and
clusters. When it failed, unlink() returned an error, but the file of the
replacement had lost its name. If the entry was in the root, the file to
delete had lost its name too, and the pointer to the subtree was lost with
all names in it.

Keep a copy of the entry. On error put it back, and the replacement into
its leaf, where the room is still free.

This helps if there is no free cluster, or if an allocation fails before
the root is emptied. It does not help if indx_new() fails in
indx_insert_into_root(). The entries of the root are gone by then, and
the old entry is not put back. Maciej Sadowniczyk has reported that case,
and also that the NTFS_DIRTY_ERROR set for it is lost at umount if the
volume was marked dirty before.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: mark the volume with an error if indx_new() fails.

 fs/ntfs3/index.c | 92 +++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 87 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
index 520e5a9c..add3a208 100644
--- a/fs/ntfs3/index.c
+++ b/fs/ntfs3/index.c
@@ -1781,6 +1781,8 @@ static int indx_insert_into_root(struct ntfs_index *indx, struct ntfs_inode *ni,
 	/* Now we can create/format the new buffer and copy the entries into. */
 	n = indx_new(indx, ni, new_vbn, sub_vbn);
 	if (IS_ERR(n)) {
+		/* The entries of the root are lost. */
+		ntfs_set_state(sbi, NTFS_DIRTY_ERROR);
 		err = PTR_ERR(n);
 		goto out_free_re;
 	}
@@ -2379,6 +2381,61 @@ out:
 	return err;
 }
 
+/*
+ * indx_undo_replace - Put back what indx_delete_entry() took out.
+ *
+ * @fnd:	path to the deleted entry.
+ * @level:	its level, 0 for the root.
+ * @vbn:	its node, if it was not in the root.
+ * @used:	bytes in use there without the deleted entry.
+ * @old_de:	the deleted entry, with its sub_vcn.
+ * @re:		the entry that was taken from below to replace it.
+ */
+static bool indx_undo_replace(struct ntfs_index *indx, struct ntfs_inode *ni,
+			      struct ntfs_fnd *fnd, int level, __le64 vbn,
+			      u32 used,
+			      const struct NTFS_DE *old_de, struct NTFS_DE *re,
+			      const void *ctx, NTFS_CMP_FUNC cmp)
+{
+	struct INDEX_ROOT *root;
+	struct INDEX_HDR *hdr;
+	struct mft_inode *mi;
+	struct indx_node *n = NULL;
+
+	if (level) {
+		/* The failed insert can have cleared or refilled fnd. */
+		if (fnd->level < level)
+			return false;
+		n = fnd->nodes[level - 1];
+		if (n->index->vbn != vbn)
+			return false;
+		hdr = &n->index->ihdr;
+	} else {
+		root = indx_get_root(indx, ni, NULL, &mi);
+		if (!root)
+			return false;
+		hdr = &root->ihdr;
+	}
+
+	/* The entries can be in another node now. */
+	if (le32_to_cpu(hdr->used) != used)
+		return false;
+
+	if (!hdr_insert_de(indx, hdr, old_de, NULL, ctx, cmp))
+		return false;
+
+	if (level)
+		indx_write(indx, ni, n, 0);
+	else
+		mi->dirty = true;
+
+	/* Back to the leaf, where no sub_vcn is needed. */
+	re->flags &= ~NTFS_IE_HAS_SUBNODES;
+	le16_sub_cpu(&re->size, sizeof(u64));
+
+	return !indx_insert_entry(indx, ni, re, ctx, NULL, 1);
+}
+
 /*
  * indx_delete_entry - Delete an entry from the index.
  */
@@ -2390,13 +2447,13 @@ int indx_delete_entry(struct ntfs_index *indx, struct ntfs_inode *ni,
 	struct INDEX_HDR *hdr;
 	struct ntfs_fnd *fnd, *fnd2;
 	struct INDEX_BUFFER *ib;
-	struct NTFS_DE *e, *re, *next, *prev, *me;
+	struct NTFS_DE *e, *re, *next, *prev, *me, *old_de;
 	struct indx_node *n, *n2d = NULL;
-	__le64 sub_vbn;
+	__le64 sub_vbn, vbn;
 	int level, level2;
 	struct ATTRIB *attr;
 	struct mft_inode *mi;
-	u32 e_size, root_size, new_root_size;
+	u32 e_size, root_size, new_root_size, used;
 	size_t trim_bit;
 	const struct INDEX_NAMES *in;
 	NTFS_CMP_FUNC cmp;
@@ -2483,13 +2540,31 @@ int indx_delete_entry(struct ntfs_index *indx, struct ntfs_inode *ni,
 		 */
 		next = de_get_next(e);
 
+		/* The replacement can be longer. Keep a copy for undo. */
+		old_de = kmemdup(e, e_size, GFP_NOFS);
+		if (!old_de) {
+			err = -ENOMEM;
+			goto out;
+		}
+
 		err = indx_get_entry_to_replace(indx, ni, next, &re, fnd2);
-		if (err)
+		if (err) {
+			kfree(old_de);
 			goto out;
+		}
 
 		if (re) {
 			de_set_vbn_le(re, de_get_vbn_le(e));
-			hdr_delete_de(hdr, e);
+			if (!hdr_delete_de(hdr, e)) {
+				/* The header is corrupt. */
+				ntfs_set_state(ni->mi.sbi, NTFS_DIRTY_ERROR);
+				kfree(re);
+				kfree(old_de);
+				err = -EINVAL;
+				goto out;
+			}
+			used = le32_to_cpu(hdr->used);
+			vbn = level ? ib->vbn : 0;
 
 			err = level ? indx_insert_into_buffer(indx, ni, root,
 							      re, ctx,
@@ -2497,11 +2572,18 @@ int indx_delete_entry(struct ntfs_index *indx, struct ntfs_inode *ni,
 							      fnd, cmp) :
 				      indx_insert_into_root(indx, ni, re, e,
 							    ctx, fnd, 0, cmp);
+			if (err && !indx_undo_replace(indx, ni, fnd, level,
+						      vbn, used, old_de, re,
+						      ctx, cmp))
+				ntfs_set_state(ni->mi.sbi, NTFS_DIRTY_ERROR);
 			kfree(re);
+			kfree(old_de);
 
 			if (err)
 				goto out;
 		} else {
+			kfree(old_de);
+
 			/*
 			 * There is no replacement for the current entry.
 			 * This means that the subtree rooted at its node
-- 
2.54.0 (Apple Git-157)

