Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369942;
	b=ANdAX4QL5ghzbpJttZAz4qhGLftubbsYlsI1rMvN1PXvDAoYO9kaFBXy0Ca/Qyv2MVoE
	 Y4XOcylAgyQI2nk5CIwDdODRoSPO4hUp7ZlgVQG86eo5XY1U0XgL8tyhLdO8QxP8IBE98
	 cdtR0765sSePjlvjqJvxhqYdBZQoP/0f3DZ78AyFXGRPH8myxwbmlXwHbw/2um4VkR+Og
	 lo05EEQBH+zWuTiDxuEkDPNqY7oOGykGe515nifs6eZUffWhtLqISzzDnpg3gNIG8R1Ba
	 ciNOSYdGUgDoHmDDwQJj5jHDYzrpppq0Vw7d5t3fKfNaOaH//62+YcFAy42NFOGaOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369942;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gAQ2NnCr1R6Mjqs2HmwmBXm9vp1lxqh6Gcq/ci5mKZ4=;
	b=NFnwzhyOEqT+Fm6iclLrlpFshX1CO/cYsFq0d+wzqLyhMz0q/f1e5JckJ7drOO9uQUEr
	 SEwYjW3T0K1p7+mJDamoMoLZtXkg5Q4UuaxUmyD2YzYH+zxk9w2RZAbSXOFnBX9zgrmmB
	 oHEF/E3gkLLbYaHW7QGuHaRg7rW71DzPLYWCMG03G8+ILimgVm0PqV0rNVJPBHTSd8c5R
	 QXPu6YUxfEsYU29ZXb9nd+WmeKadI/q8VlvOAiBPuIjBK5srY0Ja3GMrUxefAGJEc/NYQ
	 RO04EUnTZ2Vj+EXQ9Q8crm5LXGeBfzOyRXxbGdlkiYMiJx0RG/lpLl9jZQOGKZN1OKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFy+1he4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B15D606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 07:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFy+1he4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F371F000CE;
	Fri,  4 Dec 2026 07:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369942;
	bh=gAQ2NnCr1R6Mjqs2HmwmBXm9vp1lxqh6Gcq/ci5mKZ4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=MFy+1he43oXAz0iSuJlxb8Z/4BbTfsKjdO2oTM2iaxa+UCy9+sOwywDk/5i+Blort
	 ie2QO2dzAOUXptLMVgcj6N0VZdtChESAX5oSsUJ2INonqYwKF5V2yb/S3PSqxRBzLg
	 jOSAxdQ0aTLlLShOOdIrIiGxTTGIjCmI/RauiFHYgAFfE9MiptAO5z1J9rYnKFUZI+
	 dMbSJXPPNHkYs+gY62hOfZGgYtxA+IVyD4ZxJH28eRZaKVSQGKXnDZNurrrMiPzrnc
	 yLvZV+/eBJcg7aQPt63q2ckNVDJXTA3F72UmWGUILYp8qo7x4UuvqiGvYWtY7YlU2o
	 ux6eRlXvn1kaA==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 1/7] mm: move clearing the dropbehind flag of a found folio into a helper
Date: Fri,  4 Dec 2026 02:38:50 -0500
Message-ID: <9bb3fc4392430339c93dbd2434fbe08c40fdbd66.1796367526.git.snitzer@kernel.org>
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

Move the code in __filemap_get_folio_mpol() that clears PG_dropbehind
on a folio found by a cached lookup, and takes the folio off
WB_DONTCACHE_DIRTY, into filemap_clear_dropbehind().  No functional
change.  The next patch changes the helper.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 mm/filemap.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 3bf31cc9d2709..0e7b02d5abb60 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1956,6 +1956,24 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	return folio;
 }
 
+/* Clear the dropbehind flag of a folio that a cached lookup found. */
+static void filemap_clear_dropbehind(struct address_space *mapping,
+				     struct folio *folio)
+{
+	if (!folio_test_clear_dropbehind(folio))
+		return;
+	if (folio_test_dirty(folio) && mapping_can_writeback(mapping)) {
+		struct inode *inode = mapping->host;
+		struct bdi_writeback *wb;
+		struct wb_lock_cookie cookie = {};
+		long nr = folio_nr_pages(folio);
+
+		wb = unlocked_inode_to_wb_begin(inode, &cookie);
+		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
+		unlocked_inode_to_wb_end(inode, &cookie);
+	}
+}
+
 /**
  * __filemap_get_folio_mpol - Find and get a reference to a folio.
  * @mapping: The address_space to search.
@@ -2087,19 +2105,8 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 	if (!folio)
 		return ERR_PTR(-ENOENT);
 	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio)) {
-		if (folio_test_dirty(folio) &&
-		    mapping_can_writeback(mapping)) {
-			struct inode *inode = mapping->host;
-			struct bdi_writeback *wb;
-			struct wb_lock_cookie cookie = {};
-			long nr = folio_nr_pages(folio);
-
-			wb = unlocked_inode_to_wb_begin(inode, &cookie);
-			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
-			unlocked_inode_to_wb_end(inode, &cookie);
-		}
-	}
+	if (!(fgp_flags & FGP_DONTCACHE))
+		filemap_clear_dropbehind(mapping, folio);
 	return folio;
 }
 EXPORT_SYMBOL(__filemap_get_folio_mpol);
-- 
2.52.0

