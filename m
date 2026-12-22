Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909458;
	b=aF3kvAeWq5EYFvN3VFZDtyTwQJI7fO9DS+62s64g4dvRY7Um9bxQA4Fwo+E4mkspZBxA
	 tVYZtAG+QaHK6invZKxnpNeLvqOq6tBJD+AhZ2DaQzZrgN6EFDGgFC1WWmoFw6rl+Ou7n
	 5hyN1IUpefzmYIPAWCSuUqmm8ZxNMsbzNAJdA0f9Ec3nQEqPUydj6IuqrS5P2RD08PH5M
	 CTsvkLwvfxGX5OAusBjNrkeRTOywqxGa5aBvSdZuWxoJ/M/GE9QdiDiq2ME/MSL+FjjMq
	 NmFRwSPCRuibGRoDTxSKRcZoSldX7z3W11M4tGaUd0wBWm/gGnIYnSHO59R7/esjJ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fg8g44dYsw0hTiNL8z4LaaFVKKcfrFeZloNSxCw7TNM=;
	b=jPa/WgVvUVNnNXw3uW8QHeX7NY1K/BrEZH1TI0TjZpNVVtva8ZVkv+dibXATeGcTalAu
	 eBezEbdF7zP2etkdl4LLuMWmGdos4r2NWkJdEvcQ+UgYTY9qmNY9khH3CbDC3F8e52j8j
	 bDcH+lmO2FNOq5zkJHrPvy2sk7a6XLdB1s6KFek4R8GbWLqCMZlx/3j+pIeJRMKR3Q+Eb
	 ox+ixsQSTnxMQIPWvORlhb3tZ+u2QWt47wWRCrFIxDVXR15a4tkImIVlEPdL/apbb5HQR
	 lW6MRjUWiDrk3LOetDhG8EMWBTrrmMcn3U+3dpZ9w0EeidKFJYkGvfa75ic+TfRwByw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HyhRzXlS;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F82E606A688;
	Tue, 22 Dec 2026 03:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F82E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HyhRzXlS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=fg8g44dYsw0hTiNL8z4LaaFVKKcfrFeZloNSxCw7TNM=; b=HyhRzXlSKTvKbxj1cu4xzV71Dj
	78rjmoWpY+vpQLVHwD2ohCXc//AyYcw5Bpoteg3aozMRCGKY8ut9AYyK7E5bHH5RdtI3LHOPt2VCD
	dil7VED09XrXxQNmwlD+cw/RIuNzdZQSadVgpCFZTrjwvegfWP89Vx4nhZl4QqyLIM38BWGydxm8V
	u4qk6qJB2G9eoDJwmx1Sjn/7r/7iMemnJvpv7HtX/3bMqC/FZsffs3+mfW8iGaa3rtvzQkGoNeBch
	PhsCX5wMJNHFBjzaDoXgyGHYaHcPjtXDaYnFFhBm0sMXSs82PM7uhtzhO4dVkA5foXg37EWKIoltU
	kS0AUZdg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNd-00000009YWU-4AZ8;
	Tue, 22 Dec 2026 03:17:38 +0000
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
Subject: [PATCH 20/45] maple_tree: test erasing a single-slot full-tree root leaf
Date: Mon, 21 Dec 2026 22:16:12 -0500
Message-ID: <20261222031645.121343-21-liam@infradead.org>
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

Verify that erasing a single [0, ULONG_MAX] root leaf entry empties the
tree without allocating a node, while keeping allocation-free wr_exact_fit
overwrites and full-space gap searches working.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 787aa184faadd..220a57d6b6740 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -36195,6 +36195,56 @@ static noinline void __init check_erase_rebalance(struct maple_tree *mt)
 	mas_unlock(&mas);
 }
 
+static noinline void __init check_full_root_erase(struct maple_tree *mt)
+{
+	static const unsigned int flags[] = {
+		0, MT_FLAGS_ALLOC_RANGE, MT_FLAGS_USE_RCU,
+		MT_FLAGS_ALLOC_RANGE | MT_FLAGS_USE_RCU,
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(flags); i++) {
+		MA_STATE(mas, mt, 0, 0);
+
+		mt_init_flags(mt, flags[i]);
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, ULONG_MAX,
+						xa_mk_value(1), GFP_KERNEL));
+		MT_BUG_ON(mt, mt_height(mt) != 1);
+
+		mt_set_non_kernel(0);
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, ULONG_MAX,
+						xa_mk_value(2), GFP_NOWAIT));
+		MT_BUG_ON(mt, mtree_erase(mt, 0) != xa_mk_value(2));
+		MT_BUG_ON(mt, !mtree_empty(mt));
+		MT_BUG_ON(mt, mt_height(mt) != 0);
+
+		if (flags[i] & MT_FLAGS_ALLOC_RANGE) {
+			mas_lock(&mas);
+			MT_BUG_ON(mt, mas_empty_area(&mas, 0, ULONG_MAX, 1));
+			MT_BUG_ON(mt, mas.index != 0);
+			mas_reset(&mas);
+			MT_BUG_ON(mt,
+				  mas_empty_area_rev(&mas, 0, ULONG_MAX, 1));
+			MT_BUG_ON(mt, mas.index != ULONG_MAX);
+			mas_unlock(&mas);
+		}
+		mt_validate(mt);
+
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, ULONG_MAX,
+						xa_mk_value(3), GFP_KERNEL));
+		mt_set_non_kernel(0);
+		mt_zero_nr_tallocated();
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, ULONG_MAX, NULL,
+						GFP_NOWAIT));
+		MT_BUG_ON(mt, mt_nr_tallocated() != 0);
+		MT_BUG_ON(mt, !mtree_empty(mt));
+		MT_BUG_ON(mt, mt_height(mt) != 0);
+		if (flags[i] & MT_FLAGS_USE_RCU)
+			rcu_barrier();
+		mtree_destroy(mt);
+	}
+}
+
 static noinline void __init check_mtree_dup(struct maple_tree *mt)
 {
 	struct maple_tree new;
@@ -36571,6 +36621,8 @@ void farmer_tests(void)
 	check_erase_testset(&tree);
 	mtree_destroy(&tree);
 
+	check_full_root_erase(&tree);
+
 	if (!MAPLE_32BIT) {
 		mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
 		check_rcu_simulated(&tree);
-- 
2.47.3

