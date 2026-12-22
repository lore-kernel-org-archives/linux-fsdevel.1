Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909482;
	b=YxMnOeYb6ChYmDmAj35pjdPjhz0bTG8wl5C1NbmkzuZHzqY0o6DfFLAumjLosM03/Nad
	 mGwuKuH3TlsrPQXu3qcNAeEkCQ9oxGG514rMbZaQb0ThS1U3cGtAJIkO5emi8DlrFuIG/
	 ZRg1dZi67I6NQcgvUGFEGVDC35iE5PEydGq+hMrGxMuJhSmZHmcauZB012Od3QXgFFdQ/
	 3dcRZTc+rQJJPGsP/jlE1wUmFOVB3B6uYA1Fju0FfLPgIfvKCxHMIX6eqpIBS4YFHKhgu
	 R+SWgZErwZWux3yz8iojKsyMj+wqqbOytvOW1zshURm1aQD4wsZPZ4tDWHrl+sUC7CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909482;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qPT2taHTRLqHf74yO2BzNenEV2AczZ9bHqyUmUEVrkI=;
	b=XFuVhvInYX5eY1cAqznZWFW6/XMezzWYWpwsR5R75UJF34ff4x9HYOFO/j76T04PE1/s
	 40b71roavVW2s+ziztxCbqyoQqCy91n61KJUGyOuoqhd0VUjGkHM4ybzDEA48/Wo0Jke8
	 8hWoQj+0Ehgv31Yh3FoyfWpnTETvhZ97qCWKzZh6yEAYqaP5oiujycAaaXoSYqJu/hmiS
	 /LE5FXAAolMBQNZ3+LJwNTuAwEnCHmNf9pqalTrVHAiTL0KsgHefx5mCDy1UA0JrVShdH
	 j+fVpYK6ibHMF+XGpDpcZ3IJIuBbnevyQYbuRB/6+s/s+AkQX+ZkTkxYEOdbPtgZPNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=suVWL9Sd;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CF860A2636;
	Tue, 22 Dec 2026 03:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2CF860A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=suVWL9Sd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=qPT2taHTRLqHf74yO2BzNenEV2AczZ9bHqyUmUEVrkI=; b=suVWL9SdCQeinP2NBJpcsm1one
	/+RBwoD+6Il30p5zyHS+6X2rNZ4e+XX3Ws3aKR9zHboJZ+wl9MeiPz/X7/UOXo70jwEqAv+Mksy8C
	fhsGmx7YPLv2aMoCt2D80bl4XHx11Vs8X7eZRmjJYXdQhddQeOWIX+vDSdhi6wwtthXsf5XSdw/t7
	DKVrBJp2Vn3xf3RbLjK/hwU7kpFqRE+d2z1lrH1wNJIEGo36VWEz+pJFjPe08QwxaJhFYIwtP4Zqe
	KQsMefoXklKZ9J+Rnvn0SDl11x/vfYQ2S2Uoz783Y8Xv534vFDe4PcXk1+fF8SwAmkSkTxsG9RM0e
	Dv+BqU0Q==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO0-00000009Yg1-41dj;
	Tue, 22 Dec 2026 03:18:01 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 31/45] maple_tree: test mas_preallocate() error handling and range restore
Date: Mon, 21 Dec 2026 22:16:23 -0500
Message-ID: <20261222031645.121343-32-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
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

Verify in check_prealloc_nomem_restore() that mas_preallocate() returns
immediately on ma_error and preserves mas->index/mas->last after an
-ENOMEM failure.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index e0b06f739cfb1..1c9f41bed7eb8 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -35840,6 +35840,48 @@ static noinline void __init check_nomem_sheaf_refill(struct maple_tree *mt)
 	mtree_destroy(mt);
 }
 
+static noinline void __init check_prealloc_nomem_restore(struct maple_tree *mt)
+{
+	MA_STATE(ms, mt, 20, 200);
+	int i;
+
+	mt_init_flags(mt, MT_FLAGS_ALLOC_RANGE);
+	for (i = 0; i < 40; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, 10 + i * 10,
+						10 + i * 10 + 4,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	mas_set_err(&ms, -ENOMEM);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_preallocate(&ms, xa_mk_value(2),
+				      GFP_KERNEL) != -ENOMEM);
+	mas_destroy(&ms);
+
+	mas_reset(&ms);
+	mas_set_range(&ms, 20, 200);
+	mt_set_non_kernel(0);
+	MT_BUG_ON(mt, mas_preallocate(&ms, NULL, GFP_NOWAIT) != -ENOMEM);
+	MT_BUG_ON(mt, ms.index != 20 || ms.last != 200);
+	mas_destroy(&ms);
+
+	mas_reset(&ms);
+	mas_set_range(&ms, 20, 200);
+	mt_set_non_kernel(0);
+	MT_BUG_ON(mt, !!mas_store(&ms, NULL));
+	MT_BUG_ON(mt, !mas_is_err(&ms) || xa_err(ms.node) != -ENOMEM);
+	MT_BUG_ON(mt, ms.index != 20 || ms.last != 200);
+	mas_destroy(&ms);
+
+	mas_reset(&ms);
+	mas_set_range(&ms, 20, 200);
+	mt_set_non_kernel(0);
+	MT_BUG_ON(mt, mas_store_gfp(&ms, NULL, GFP_NOWAIT) != -ENOMEM);
+	MT_BUG_ON(mt, ms.index != 20 || ms.last != 200);
+	mas_destroy(&ms);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+}
+
 /* Checking for no memory is best done outside the kernel */
 static noinline void __init check_nomem(struct maple_tree *mt)
 {
@@ -35847,6 +35889,8 @@ static noinline void __init check_nomem(struct maple_tree *mt)
 
 	check_nomem_heights();
 
+	check_prealloc_nomem_restore(mt);
+
 	MT_BUG_ON(mt, !mtree_empty(mt));
 	/* Ensure no bypassing of allocation failures */
 	mt_set_non_kernel(0);
-- 
2.47.3

