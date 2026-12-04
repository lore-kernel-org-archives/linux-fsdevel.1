Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369943;
	b=47lyGXz/xcKvP2YCfIuf8xUe+Yl/WUDyYfHTaHGCzIIO82xJyo0gH2TzABmWqmWW9yS8
	 twb4MLGu5T/6Uy82Rs3vZeXlUXAnbsS0ZgS2F01D520kueBFLqPaTfZnZJiOKzXwyJ5F8
	 q0PHHAD7eMP8cdwymb10Qon2DmQl22vu+MdtgZf6xVJ3/otFvFYGbR1UV+zhnGSpb8cPC
	 JVvGEzucnxGkuTc31eBwu4n+RCadJRQpPixa1pY44JCeAnml6B7nUYJrNGTT6CNEAAVDG
	 t8uZGFhQKv5+HAsR4aa51TAcZGhWiV1JuKZB3sAq6wSCMEr1i+PPZwrrRE+9sMw33Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369943;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qFYUWAIW3Zi4W6tCWeGWdtmMr2YpkQx3KWfJmVHE8CU=;
	b=sguzCwdoipc2Hd1G+70Ve35WfXhdlc/jeO3VPAA+YZmjhO2tVQaENGTCT7JkXD985eD7
	 kuTYqCySd6sXWHwZAn6rwSI8vzcr/yToN3y0muUOQpEEibMDmtEeYuKvMqV5lZj7l42R+
	 FxZ7YlaF8P73MTLCBKN7GhMTJP2lMCO2mhZg8Mooio4a3BOqJvh4kJi0ndWezMVXRlMhn
	 eB6cADSKnakGicmUdNSXcqMjwzDEzxiKLipd5fV+oEaajcvrwdNafj2H0K5u84QlqUuZ9
	 +OV2KuGwNTmHjrJKKFWe8wTYMDWooTIY8i2EpxfQWTwHYgYg1jXB7Iv5irskX22tl/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zqp3Xocu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC813606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 07:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zqp3Xocu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C74E1F00931;
	Fri,  4 Dec 2026 07:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369943;
	bh=qFYUWAIW3Zi4W6tCWeGWdtmMr2YpkQx3KWfJmVHE8CU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Zqp3XocuWeBkKQSqRqX6K9Jp+CYQHeXr4Ll2hd/DqU0ThD3Eo4sP1ykVlDgqtf9hH
	 5F9+ic3U+QnmHgAY4OFZmOjq86ajR17rwQd6QdNCcJ8o5XTATovVI0yO9ESbM8fzbS
	 wD1W6w7KjNv3+RmEce6cX+GN0olMz3iVXIEWzdpMJewt1RahB9KLJipbwGhR/MVokJ
	 3IX3B2qDzFetJo4BvArplZrqrM9hLwQ0t0z2FAmcaC3ufImRzYP1P+B7S6LVErUKF/
	 O9RA9wWi0qpZqHO0BamvizXh/ublty2+boCdfZT0pRFnhrdP1tSJvgaSl1CwJ3I8Nu
	 IWqE8QX6m+4jg==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 2/7] mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there
Date: Fri,  4 Dec 2026 02:38:51 -0500
Message-ID: <2a621c714b77f50436cbbd0edddbce0ec591b5bc.1796367526.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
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

A cached lookup that finds a dropbehind folio clears the flag and
subtracts the folio from WB_DONTCACHE_DIRTY if PG_dirty is set.  That
test races with the dirtying of the folio.  filemap_dirty_folio() sets
PG_dirty before folio_account_dirtied() counts the folio, so a lookup in
between subtracts a folio that was never added.  The lookup also does
not hold the folio lock.  Every other path that subtracts a dirty folio
from the counter holds it, so the lookup can subtract the folio a second
time.  Either way the counter drifts, and once it is negative the
DONTCACHE writeback kick writes nothing.

Fix this by having filemap_clear_dropbehind() clear the dropbehind flag
of a folio that a cached lookup found, and take the folio off
WB_DONTCACHE_DIRTY if it is counted there.  With the folio locked and
the i_pages lock held, the folio is counted if both PG_dirty and the
dirty tag are set.  A folio that another task has locked keeps the
flag.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 mm/filemap.c | 42 ++++++++++++++++++++++++++++--------------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 0e7b02d5abb60..9ecd5060ea4c9 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1956,22 +1956,36 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	return folio;
 }
 
-/* Clear the dropbehind flag of a folio that a cached lookup found. */
+/*
+ * Clear the dropbehind flag of a folio that a cached lookup found, and take
+ * the folio off WB_DONTCACHE_DIRTY if it is counted there.  With the folio
+ * locked and the i_pages lock held, the folio is counted if both PG_dirty and
+ * the dirty tag are set.  A folio that another task has locked keeps the flag.
+ */
 static void filemap_clear_dropbehind(struct address_space *mapping,
-				     struct folio *folio)
+				     struct folio *folio, bool locked)
 {
-	if (!folio_test_clear_dropbehind(folio))
-		return;
-	if (folio_test_dirty(folio) && mapping_can_writeback(mapping)) {
-		struct inode *inode = mapping->host;
-		struct bdi_writeback *wb;
-		struct wb_lock_cookie cookie = {};
-		long nr = folio_nr_pages(folio);
+	unsigned long flags;
 
-		wb = unlocked_inode_to_wb_begin(inode, &cookie);
-		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
-		unlocked_inode_to_wb_end(inode, &cookie);
+	if (!locked) {
+		if (!folio_trylock(folio))
+			return;
+		if (unlikely(folio->mapping != mapping))
+			goto out;
 	}
+	if (!mapping_can_writeback(mapping)) {
+		folio_clear_dropbehind(folio);
+		goto out;
+	}
+	xa_lock_irqsave(&mapping->i_pages, flags);
+	if (folio_test_clear_dropbehind(folio) && folio_test_dirty(folio) &&
+	    xa_get_mark(&mapping->i_pages, folio->index, PAGECACHE_TAG_DIRTY))
+		wb_stat_mod(inode_to_wb(mapping->host), WB_DONTCACHE_DIRTY,
+			    -(long)folio_nr_pages(folio));
+	xa_unlock_irqrestore(&mapping->i_pages, flags);
+out:
+	if (!locked)
+		folio_unlock(folio);
 }
 
 /**
@@ -2105,8 +2119,8 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 	if (!folio)
 		return ERR_PTR(-ENOENT);
 	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE))
-		filemap_clear_dropbehind(mapping, folio);
+	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_dropbehind(folio))
+		filemap_clear_dropbehind(mapping, folio, fgp_flags & FGP_LOCK);
 	return folio;
 }
 EXPORT_SYMBOL(__filemap_get_folio_mpol);
-- 
2.52.0

