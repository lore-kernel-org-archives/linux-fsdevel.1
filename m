Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909495;
	b=SdrSRURJg6439mI6FEqV4Y6hwlpGJdnxXDVR18bi/ssiUFcbujGW1KHl+ebguwsOAwG4
	 v4/rMN9IBgtmQNYmXinwJZgdpLGHX9bbHjtAJBOvqV39rFkh6GsUys87DBe5e/kje6vMX
	 e2PVcsHFRroNPRhyou2TgcU2UvX+GzTrqvTfm9Ivxr+H5xo5lf7xxE4mor3s0m5jlwMKQ
	 v5frKQIw9fDZprL5OCsiGHu9obGAEI5k0gyhwwelJk5JeqGC4uCDBOiCZ2jEDhC6etUIA
	 553eOVkBLeXo2pA0dtNpvZvabTGnBE5h4abiKdc7k9ZJA5Wl6ihcgv+5YkdvvcWO5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909495;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v3m+W0qzAYjQgodbtQe1KIczQvVzTeMGyIhg1+8ry9A=;
	b=Zlhb/LOnSmcROaL9pcC5vXPETRrNwxp8qZo0oVLntbwRwhRPDWT/4fVCi0kXEGikj0Uu
	 hBezsXqTIa9d7J2A4OMiKb2F/n7jB2WGKcW8xpU9RA6rDbaxhhrA4+3+RvU934EovYwP6
	 +KQ6CZCIb18k2X8/7QbaNgJi/i7x5L4lKWScR7k5bmp4MdvTtmx5ErJR4sAlADN+AdhWo
	 C1bMU2HQKhdSJ72F1tqF16XVHwRf6fi/ZvGjVebrqXrW9K2nv0ekc5MVB9jms3Jl/8xVv
	 ATSqTdfx0RDx0QelRJR4Uxr8jQS3tCsh/wVUhtxZ+BxQGiaTfl/1Y5MBwKxhCMsDskA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L2HJbKwp;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76599606A680;
	Tue, 22 Dec 2026 03:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76599606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L2HJbKwp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=v3m+W0qzAYjQgodbtQe1KIczQvVzTeMGyIhg1+8ry9A=; b=L2HJbKwp/Z14sgrETMvLyvwgUJ
	Qan3oZgmA1d4rLQwAdQK70Ox6XyzDVuRbr8b7jJCFTqdp6UJNCkjXnAD7ylQ9upnIlYAouiCcA7rC
	MzUi/3R1VsiCfsSR5ktxaq13SkbsDSQzQ1pMCCE867B1zdS7k58vCvj9GYL9hGmUVdAZ2gWkxGkYA
	/leyUwOza+CT0ZwgMTXRQII25DsrhpfsaFK8uFMvzicv5s/HswopKOs+OaG94n502F/LOPmSijsvs
	HQBMpLLIRK0DVhm77D+XM8WCLK+lcuDl0GEhS6MOtE7XLt0a2JATCQrK7jIMAaE+TNlXg9T0S5Jw1
	n5XcdC6A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOD-00000009Yl5-2PYa;
	Tue, 22 Dec 2026 03:18:13 +0000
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
Subject: [PATCH 37/45] maple_tree: test overflow and underflow single-index boundary resume
Date: Mon, 21 Dec 2026 22:16:29 -0500
Message-ID: <20261222031645.121343-38-liam@infradead.org>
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

Test resuming forward and reverse iterators after overflow/underflow on
single-index and range boundary entries.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 71 ++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 1c9f41bed7eb8..34466c9b8c250 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -36629,6 +36629,76 @@ static inline int check_vma_modification(struct maple_tree *mt)
 	return 0;
 }
 
+static noinline void __init
+check_underflow_overflow_single_index(struct maple_tree *mt)
+{
+	static const unsigned int flags[] = {
+		0, MT_FLAGS_ALLOC_RANGE, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_USE_RCU,
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(flags); i++) {
+		MA_STATE(mas, mt, 0, 0);
+		void *v0 = xa_mk_value(0x10);
+		void *v1 = xa_mk_value(0x20);
+		void *v2 = xa_mk_value(0x30);
+
+		mt_init_flags(mt, flags[i]);
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, 0, v0, GFP_KERNEL));
+		MT_BUG_ON(mt, mtree_store_range(mt, 5, 5, v1, GFP_KERNEL));
+		MT_BUG_ON(mt, mtree_store_range(mt, 10, 15, v2, GFP_KERNEL));
+
+		mas_lock(&mas);
+		mas_set(&mas, 0);
+		MT_BUG_ON(mt, mas_walk(&mas) != v0);
+		MT_BUG_ON(mt, mas_prev(&mas, 0) != NULL);
+		MT_BUG_ON(mt, !mas_is_underflow(&mas));
+		MT_BUG_ON(mt, mas_find(&mas, 0) != v0);
+		MT_BUG_ON(mt, mas_find(&mas, 0) != NULL);
+
+		mas_set(&mas, 0);
+		MT_BUG_ON(mt, mas_walk(&mas) != v0);
+		MT_BUG_ON(mt, mas_prev(&mas, 0) != NULL);
+		MT_BUG_ON(mt, !mas_is_underflow(&mas));
+		MT_BUG_ON(mt, mas_next(&mas, 0) != v0);
+		MT_BUG_ON(mt, mas_next(&mas, 0) != NULL);
+		MT_BUG_ON(mt, !mas_is_overflow(&mas));
+
+		mas_set(&mas, 5);
+		MT_BUG_ON(mt, mas_walk(&mas) != v1);
+		MT_BUG_ON(mt, mas_next(&mas, 5) != NULL);
+		MT_BUG_ON(mt, !mas_is_overflow(&mas));
+		MT_BUG_ON(mt, mas_find_rev(&mas, 5) != v1);
+		MT_BUG_ON(mt, mas_find_rev(&mas, 5) != NULL);
+
+		mas_set(&mas, 5);
+		MT_BUG_ON(mt, mas_walk(&mas) != v1);
+		MT_BUG_ON(mt, mas_next(&mas, 5) != NULL);
+		MT_BUG_ON(mt, !mas_is_overflow(&mas));
+		MT_BUG_ON(mt, mas_prev(&mas, 5) != v1);
+		MT_BUG_ON(mt, mas_prev(&mas, 5) != NULL);
+		MT_BUG_ON(mt, !mas_is_underflow(&mas));
+
+		mas_set(&mas, 10);
+		MT_BUG_ON(mt, mas_walk(&mas) != v2);
+		MT_BUG_ON(mt, mas_next(&mas, 12) != NULL);
+		MT_BUG_ON(mt, !mas_is_overflow(&mas));
+		MT_BUG_ON(mt, mas_find_rev(&mas, 12) != v2);
+
+		mas_set(&mas, 10);
+		MT_BUG_ON(mt, mas_walk(&mas) != v2);
+		MT_BUG_ON(mt, mas_prev(&mas, 10) != NULL);
+		MT_BUG_ON(mt, !mas_is_underflow(&mas));
+		MT_BUG_ON(mt, mas_next(&mas, 12) != v2);
+		mas_unlock(&mas);
+
+		mt_validate(mt);
+		if (flags[i] & MT_FLAGS_USE_RCU)
+			rcu_barrier();
+		mtree_destroy(mt);
+	}
+}
+
 void farmer_tests(void)
 {
 	struct maple_node *node;
@@ -36708,6 +36778,7 @@ void farmer_tests(void)
 	mtree_destroy(&tree);
 
 	check_full_root_erase(&tree);
+	check_underflow_overflow_single_index(&tree);
 
 	if (!MAPLE_32BIT) {
 		mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
-- 
2.47.3

