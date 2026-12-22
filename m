Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909471;
	b=X+yiqm8U3z50IycF691xEJQEANiR0hZuGrPwGLrFjtIkCWJoE/WfOHZk8R7wjwUrqG9Z
	 0F8eGkjUHxlSHUgx5ZHtAd0rao5KOB3ZD/oj/ItQytTVX8vzQtNfpFO6AXv2495WSOl/n
	 heDfhcEjfxB+lbi7O1H6mXSWIr3kHTU1fXKxNesaEhecwPu0J+IojGAXGbWkirwfVZbjZ
	 3Coe2G/W5ZOAqNYksQ4BGiP+Q+82ktnF5Moq8UiO3/Zx1UjgQe13MeTQRVmBDpPsf5fH4
	 7ypeKA1z5EVe5EZkuaBr8diQjp04u4MO8l4JU7Op4hGSFQOgpIYRqfK3S+XmpriT6CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909471;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eLjysP5QicOKGjOdsigGQ9KZhFYi8MPaAStjJOSEoHY=;
	b=i5MqF9AO5Gv297ALMlt8PSNIdFcH/K/rPUX1j81BcahtG4epLanCwklfCiBctxmANk6V
	 lEEbvACCg4uw3DKFo4M/ns3LSJubY9B8SaBTKHzRit8EvbJo0NzpjUWa+Mue0UxCcqMl6
	 SfML5kIoFW6AqfgUsvkPF+pq4RpizKGG3LTR+6GSoa5GCtDQbx/ldP62A9LuUQBqeJYLA
	 kKGIiuqgZ6S4C0oJD92rAWvEQxs7T/6WFXy9WCsc5Pr2JVQPWYCYqwe84DI3g1Jb1fjpL
	 TZVlE+l1wXNsLK8tLi+QdEh449/9SAPYttJrx0WgdtORxLzkEAEu8rIMBp2bG4nX3Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j+eyjn2v;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E31EB606A33F;
	Tue, 22 Dec 2026 03:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E31EB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j+eyjn2v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=eLjysP5QicOKGjOdsigGQ9KZhFYi8MPaAStjJOSEoHY=; b=j+eyjn2vcmjILCIYNZOhReG5Jv
	8BuDpCeVAnpj5qm37uH58KqvPRks4ZDXgi7STBynI/a+k7Az4YfJJiKrTVfS5tFgoBiLc/AR+tVIs
	hiZmHzUZFz7AAf+vtIp7MrBbN806eSF+Vb8Zn+4ffuLJJFvobDF5x6vAumqtg3YCs/6wnlWM+hBqb
	NAETBKCI5yRfBfsieu/BV70sIuIHZ/AJwY/M0/V64zhAZChLwAn94Vd/s/mL9X3LRfrrFID2zIRPW
	0rO5o7hRkVDUIkbZRf3Wgbf4KmUwbCc72Y+h9f9WsCoRjoT6o/s7wYqfEYypn9XQxXF6k6O4XDzYX
	gsrqLl8g==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNq-00000009YbK-1ZRf;
	Tue, 22 Dec 2026 03:17:50 +0000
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
Subject: [PATCH 26/45] maple_tree: test sheaf refill failure in check_nomem()
Date: Mon, 21 Dec 2026 22:16:18 -0500
Message-ID: <20261222031645.121343-27-liam@infradead.org>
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

Verify that mas_alloc_nodes() clears mas->node_request on reuse and that
mas_store_gfp(..., GFP_NOWAIT) returns -ENOMEM when refilling a smaller
sheaf fails.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 9183243480a24..e0b06f739cfb1 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -35813,6 +35813,33 @@ static noinline void __init check_nomem_heights(void)
 	mt_set_private(NULL);
 }
 
+static noinline void __init check_nomem_sheaf_refill(struct maple_tree *mt)
+{
+	MA_STATE(ms, mt, 10, 500);
+	int i;
+
+	mt_init_flags(mt, MT_FLAGS_ALLOC_RANGE);
+	for (i = 0; i < 60; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, i * 10, i * 10 + 4,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_preallocate(&ms, xa_mk_value(999), GFP_KERNEL));
+	mtree_unlock(mt);
+
+	for (i = 60; i < 6000; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, i * 10, i * 10 + 4,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	mtree_lock(mt);
+	mas_set_range(&ms, 10, 50000);
+	MT_BUG_ON(mt, mas_store_gfp(&ms, xa_mk_value(777),
+				    GFP_NOWAIT) != -ENOMEM);
+	mas_destroy(&ms);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+}
+
 /* Checking for no memory is best done outside the kernel */
 static noinline void __init check_nomem(struct maple_tree *mt)
 {
@@ -35850,6 +35877,21 @@ static noinline void __init check_nomem(struct maple_tree *mt)
 	mtree_unlock(mt);
 	mas_destroy(&ms);
 	mtree_destroy(mt);
+
+	mt_init_flags(mt, 0);
+	MT_BUG_ON(mt, mtree_insert(mt, 0, xa_mk_value(1), GFP_KERNEL));
+	mtree_lock(mt);
+	mas_set_range(&ms, 5, 5);
+	MT_BUG_ON(mt, mas_preallocate(&ms, xa_mk_value(2), GFP_KERNEL));
+	MT_BUG_ON(mt, ms.node_request != 0 || !ms.alloc);
+	ms.node_request = 1;
+	mas_alloc_nodes(&ms, GFP_KERNEL);
+	MT_BUG_ON(mt, ms.node_request != 0);
+	mas_destroy(&ms);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	check_nomem_sheaf_refill(mt);
 }
 
 static noinline void __init check_locky(struct maple_tree *mt)
-- 
2.47.3

