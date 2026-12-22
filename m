Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909450;
	b=B3atiGQD+rmffJZuL6d/wWex3uENXkmY5K4ekwOvaWP4heA93PJOIq+i6xEf6mKeJCL/
	 EhJDNfpXJII1QR3kcpa6WGmtQOsl8LUusqQ2Zvi20dqVsTEFNAoY3y/H7zo/1FiWuRJ1G
	 W+JGrnpgYw/G2SnS6nkzGb1hALzHCFvuCFYT/qyp1Vy6JKS8+lVe7cDSzeL20XsJPpNKq
	 +FzKYH29KvMMZlj8PUakYYh9I/uy+/L0Xq4+Vt5tdYOmop6So9PTBRLXbb/B9mPPA5DXf
	 IITAI/dQD4rKRGImiJxjvzkhQ/S8X3slUexMHGK79xgvgq35otQ+e9itGk/peD8/azA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909450;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eDrju1y1WFMpixptU3Dmekn6lwcEa71Pw1PUuFxGNLw=;
	b=sqwPCDwPk6I/1K6YU97PJKQhuxJ4LSeCOGUDPueyGEXlS9lGfzDX3BzoDI/o+yB4Rb4U
	 iPlLAewHq8KbXTo1zSVvM+jhwdBcxk/pgKAjQh1xl5wHyl6v5w9DqFFH/0n2RqtudR74J
	 w4yqAnhjQ6XrHzhRYGCgXow1WSbMTmLBwzSSNMazfPjlLIJO9p38rwDEqZ0wffWQGVusq
	 d3366IawQ1uLxJxjfJl8GUTLETRagwO2kZ6x1kOXLr3yaU06hh8Pi+bxCT6d3n6XH9L8u
	 lao4ZcmJw0abVGvdD/EVaGiIem99rnvg7iD07E8ToeFs73SBcHgSDrHyEVOr/PCvBEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="0G5/V0fz";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A98606A687;
	Tue, 22 Dec 2026 03:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A98606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0G5/V0fz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=eDrju1y1WFMpixptU3Dmekn6lwcEa71Pw1PUuFxGNLw=; b=0G5/V0fzkUPYbR3bK4QK1cVgED
	5T0JqePqpDelmO7YRrK0oT5LM90B1rQuB+MVhaqz9b7NG2o/htAh8x2fb1vx5IviUftqcD4MoyvGi
	dDChWRTWV0vr2MAmAWfBvtyJb4GSWgXFJZXVDhvxxdV1EQwray/jN8PmwXct1bLuzJwT/QVIZwwir
	5tZsEhEF7LNFkR/+0G9wORr+fv3hd3F4FLKax0LSUpBpHRYzt8p5snYfssE0ppqIysXBAbyvVd4Hn
	+JMYGTpxPK6InygRmYAG5ZVxwd42Qca5v1rXFXtrEl8Qo/XYacr1bfhUKL8ghTCPEnRjNgBQHU0eE
	/nngopVA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNV-00000009YST-0TZN;
	Tue, 22 Dec 2026 03:17:29 +0000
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
Subject: [PATCH 16/45] maple_tree: test write heights across mas_nomem() lock drops
Date: Mon, 21 Dec 2026 22:16:08 -0500
Message-ID: <20261222031645.121343-17-liam@infradead.org>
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

Extend check_nomem() to verify that mas_store_gfp() and mas_erase()
recompute vacant_height and sufficient_height after mas_nomem() drops the
tree lock while the tree grows, shrinks, or loses internal sufficiency.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 214 ++++++++++++++++++++++++++++---
 1 file changed, 194 insertions(+), 20 deletions(-)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 2d15951917c45..787aa184faadd 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -87,12 +87,10 @@ static noinline void __init check_erase_testset(struct maple_tree *mt)
 					     15003, 15002, 15008, 15012, 15015,
 					   };
 
-
 	void *ptr = &check_erase_testset;
 	void *entry[2] = { ptr, mt };
 	void *root_node;
 
-
 	rcu_register_thread();
 	mt_set_in_rcu(mt);
 	for (int i = 0; i < 4; i++)
@@ -107,7 +105,6 @@ static noinline void __init check_erase_testset(struct maple_tree *mt)
 	for (int i = 2; i < 4; i++)
 		erase_check_load(mt, i);
 
-
 	erase_check_erase(mt, 2);
 	erase_check_load(mt, 0);
 	check_load(mt, set[1], NULL);
@@ -190,7 +187,6 @@ static noinline void __init check_erase_testset(struct maple_tree *mt)
 	/* Should not have split. */
 	MT_BUG_ON(mt, !mte_is_leaf(mt->ma_root));
 
-
 	/* Coalesce testing */
 	erase_check_insert(mt, 0);
 	erase_check_insert(mt, 2);
@@ -216,7 +212,6 @@ static noinline void __init check_erase_testset(struct maple_tree *mt)
 			erase_check_load(mt, i);
 	}
 
-
 	mt_set_non_kernel(1);
 	erase_check_erase(mt, 13); /*6012 */
 	for (int i = 0; i < 25; i++) {
@@ -352,7 +347,6 @@ int mas_ce2_over_count(struct ma_state *mas_start, struct ma_state *mas_end,
 	void *entry;
 	struct ma_state tmp;
 
-
 	/* count slots */
 	memcpy(&tmp, mas_start, sizeof(tmp));
 	entry = mas_next(&tmp, mas_end->last);
@@ -621,7 +615,6 @@ static noinline void __init check_erase2_testset(struct maple_tree *mt,
 						    true);
 			}
 
-
 			erase_check_store_range(mt, set, i + 1, value);
 			break;
 		case STORE:
@@ -721,7 +714,6 @@ static noinline void __init check_erase2_testset(struct maple_tree *mt,
 	}
 }
 
-
 /* These tests were pulled from KVM tree modifications which failed. */
 static noinline void __init check_erase2_sets(struct maple_tree *mt)
 {
@@ -33699,7 +33691,6 @@ STORE, 140501948112896, 140501948116991,
 	mt_validate(mt);
 	mtree_destroy(mt);
 
-
 	mt_set_non_kernel(99);
 	mt_init_flags(mt, MT_FLAGS_ALLOC_RANGE);
 	check_erase2_testset(mt, set24, ARRAY_SIZE(set24));
@@ -34085,7 +34076,6 @@ static void *rcu_reader_rev(void *ptr)
 	rcu_reader_register(test);
 	toggled = modified = deleted = added = false;
 
-
 	while (!test->stop) {
 		void *entry;
 
@@ -34171,7 +34161,6 @@ static void *rcu_reader_rev(void *ptr)
 				if (modified)
 					RCU_MT_BUG_ON(test, entry != alt);
 
-
 			} else if (i == reader->flip) {
 				alt = xa_mk_value(index + i +
 						  RCU_RANGE_COUNT);
@@ -34413,7 +34402,6 @@ static void rcu_stress(struct maple_tree *mt, bool forward)
 	mt_validate(mt);
 }
 
-
 struct rcu_test_struct {
 	struct maple_tree *mt;		/* the maple tree */
 	int count;			/* Number of times to check value(s) */
@@ -34735,7 +34723,6 @@ static noinline void __init check_rcu_simulated(struct maple_tree *mt)
 	mas_unlock(&mas_writer);
 	mas_reset(&mas_reader);
 
-
 	/* Overwrite 1/2 the entry */
 	mas_set_range(&mas_writer, target, target + 2);
 	rcu_read_lock();
@@ -34746,7 +34733,6 @@ static noinline void __init check_rcu_simulated(struct maple_tree *mt)
 	MT_BUG_ON(mt, mas_walk(&mas_reader) != xa_mk_value(val));
 	rcu_read_unlock();
 
-
 	/* Restore value. */
 	mas_lock(&mas_writer);
 	mas_store_gfp(&mas_writer, xa_mk_value(target/10), GFP_KERNEL);
@@ -34763,7 +34749,6 @@ static noinline void __init check_rcu_simulated(struct maple_tree *mt)
 	MT_BUG_ON(mt, mas_walk(&mas_reader) != xa_mk_value(target/10));
 	rcu_read_unlock();
 
-
 	/* Restore value. */
 	mas_lock(&mas_writer);
 	mas_store_gfp(&mas_writer, xa_mk_value(target/10), GFP_KERNEL);
@@ -35008,7 +34993,6 @@ static void mas_dfs_preorder(struct ma_state *mas)
 	mas->status = ma_none;
 }
 
-
 static void check_dfs_preorder(struct maple_tree *mt)
 {
 	unsigned long e, count = 0, max = 1000;
@@ -35168,7 +35152,6 @@ static noinline void __init check_prealloc(struct maple_tree *mt)
 	allocated = mas_allocated(&mas);
 	MT_BUG_ON(mt, allocated != 0);
 
-
 	MT_BUG_ON(mt, mas_preallocate(&mas, ptr, GFP_KERNEL) != 0);
 	allocated = mas_allocated(&mas);
 	height = mas_mt_height(&mas);
@@ -35239,7 +35222,6 @@ static noinline void __init check_prealloc(struct maple_tree *mt)
 	MT_BUG_ON(mt, allocated != 0);
 	mas_destroy(&mas);
 
-
 	/* Spanning store */
 	MT_BUG_ON(mt, mas_preallocate(&mas, ptr, GFP_KERNEL) != 0);
 	allocated = mas_allocated(&mas);
@@ -35639,11 +35621,205 @@ static noinline void __init check_null_expand(struct maple_tree *mt)
 }
 /* End of NULL area expansions */
 
+struct nomem_vacant_ctx {
+	struct maple_tree *mt;
+	unsigned long fill_count;
+	unsigned long k_h1;
+	bool ran;
+};
+
+static void nomem_fill_root_cb(void *priv)
+{
+	struct nomem_vacant_ctx *ctx = priv;
+	unsigned long k;
+
+	mt_set_callback(NULL);
+	ctx->ran = true;
+	MT_BUG_ON(ctx->mt, mtree_store_range(ctx->mt, 0, ULONG_MAX, NULL,
+					     GFP_KERNEL));
+	for (k = 0; k < ctx->fill_count; k++)
+		MT_BUG_ON(ctx->mt, mtree_store_range(ctx->mt, k * 10,
+						     k * 10 + 9,
+						     xa_mk_value(k + 1),
+						     GFP_KERNEL));
+}
+
+static void nomem_shrink_height_cb(void *priv)
+{
+	struct nomem_vacant_ctx *ctx = priv;
+	unsigned long first_k = ctx->fill_count - ctx->k_h1 + 1;
+	unsigned long k;
+
+	mt_set_callback(NULL);
+	ctx->ran = true;
+	MT_BUG_ON(ctx->mt, mtree_store_range(ctx->mt, 0, ULONG_MAX, NULL,
+					     GFP_KERNEL));
+	MT_BUG_ON(ctx->mt, mtree_store_range(ctx->mt, 0, first_k * 10 - 1,
+					     xa_mk_value(1), GFP_KERNEL));
+	for (k = first_k; k < ctx->fill_count; k++)
+		MT_BUG_ON(ctx->mt, mtree_store_range(ctx->mt, k * 10,
+						     k * 10 + 9,
+						     xa_mk_value(k + 1),
+						     GFP_KERNEL));
+	MT_BUG_ON(ctx->mt, mt_height(ctx->mt) != 1);
+	mt_zero_nr_tallocated();
+	mt_set_non_kernel(0);
+}
+
+static void nomem_erase_unsuff_cb(void *priv)
+{
+	struct nomem_vacant_ctx *ctx = priv;
+	unsigned long k;
+
+	mt_set_callback(NULL);
+	ctx->ran = true;
+	MT_BUG_ON(ctx->mt, mtree_store_range(ctx->mt, 0, ULONG_MAX, NULL,
+					     GFP_KERNEL));
+	for (k = 0; k <= ctx->fill_count; k++)
+		MT_BUG_ON(ctx->mt, mtree_store_range(ctx->mt, k * 20 + 10,
+						     k * 20 + 14,
+						     xa_mk_value(k + 1),
+						     GFP_KERNEL));
+	MT_BUG_ON(ctx->mt, mt_height(ctx->mt) != 3);
+	mt_zero_nr_tallocated();
+	mt_set_non_kernel(0);
+}
+
+/*
+ * Test recomputing wr_mas vacant_height and sufficient_height after
+ * mas_nomem() drops the tree lock.
+ */
+static noinline void __init check_nomem_heights(void)
+{
+	struct maple_tree tree;
+	struct maple_tree probe;
+	struct nomem_vacant_ctx ctx = { .mt = &tree };
+	unsigned long k, j, k_h1 = 0, k_h2 = 0, k_h3_split = 0;
+	unsigned long k_e = 0, k_erase_target = 0;
+
+	mt_init_flags(&probe, MT_FLAGS_ALLOC_RANGE);
+	for (k = 0; ; k++) {
+		unsigned int before = mt_nr_tallocated();
+		unsigned int h = mt_height(&probe);
+
+		if (h < 2)
+			k_h1 = k;
+		if (h < 3)
+			k_h2 = k;
+		MT_BUG_ON(&probe, mtree_store_range(&probe, k * 10,
+						    k * 10 + 9,
+						    xa_mk_value(k + 1),
+						    GFP_KERNEL));
+		if (h == 3 && mt_nr_tallocated() > before) {
+			k_h3_split = k;
+			break;
+		}
+	}
+	mtree_destroy(&probe);
+
+	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
+	for (k = 0; k < k_h2; k++)
+		MT_BUG_ON(&tree, mtree_store_range(&tree, k * 10, k * 10 + 9,
+						   xa_mk_value(k + 1),
+						   GFP_KERNEL));
+	MT_BUG_ON(&tree, mtree_store_range(&tree, 0, 509, xa_mk_value(1),
+					   GFP_KERNEL));
+	MT_BUG_ON(&tree, mt_height(&tree) != 2);
+
+	ctx.fill_count = k_h2;
+	ctx.ran = false;
+	mt_set_private(&ctx);
+	mt_set_callback(nomem_fill_root_cb);
+	mt_set_non_kernel(0);
+	MT_BUG_ON(&tree, mtree_store_range(&tree, k_h2 * 10, k_h2 * 10 + 9,
+					   xa_mk_value(k_h2 + 1), GFP_KERNEL));
+	mt_set_callback(NULL);
+	MT_BUG_ON(&tree, !ctx.ran);
+	MT_BUG_ON(&tree, mt_height(&tree) != 3);
+	mt_validate(&tree);
+	mtree_destroy(&tree);
+
+	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
+	for (k = 0; k < k_h3_split; k++)
+		MT_BUG_ON(&tree, mtree_store_range(&tree, k * 10, k * 10 + 9,
+						   xa_mk_value(k + 1),
+						   GFP_KERNEL));
+	MT_BUG_ON(&tree, mt_height(&tree) != 3);
+
+	ctx.fill_count = k_h3_split;
+	ctx.k_h1 = k_h1;
+	ctx.ran = false;
+	mt_set_private(&ctx);
+	mt_set_callback(nomem_shrink_height_cb);
+	mt_set_non_kernel(0);
+	MT_BUG_ON(&tree, mtree_store_range(&tree, k_h3_split * 10,
+					   k_h3_split * 10 + 9,
+					   xa_mk_value(k_h3_split + 1),
+					   GFP_KERNEL));
+	mt_set_callback(NULL);
+	MT_BUG_ON(&tree, !ctx.ran || mt_nr_tallocated() > 10);
+	MT_BUG_ON(&tree, mt_height(&tree) != 2);
+	mt_validate(&tree);
+	mtree_destroy(&tree);
+
+	mt_init_flags(&probe, MT_FLAGS_ALLOC_RANGE);
+	for (k = 0; mt_height(&probe) < 3; k++) {
+		k_e = k;
+		MT_BUG_ON(&probe, mtree_store_range(&probe, k * 20 + 10,
+						    k * 20 + 14,
+						    xa_mk_value(k + 1),
+						    GFP_KERNEL));
+	}
+	mtree_destroy(&probe);
+
+	for (k = 1; k <= k_e; k++) {
+		mt_init_flags(&probe, MT_FLAGS_ALLOC_RANGE);
+		for (j = 0; j <= k_e; j++)
+			MT_BUG_ON(&probe, mtree_store_range(&probe, j * 20 + 10,
+							    j * 20 + 14,
+							    xa_mk_value(j + 1),
+							    GFP_KERNEL));
+		mt_zero_nr_tallocated();
+		mtree_erase(&probe, k * 20 + 10);
+		if (mt_nr_tallocated() >= 7) {
+			k_erase_target = k;
+			mtree_destroy(&probe);
+			break;
+		}
+		mtree_destroy(&probe);
+	}
+	MT_BUG_ON(&tree, !k_erase_target);
+
+	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_USE_RCU);
+	for (k = 0; k <= k_e + 120; k++)
+		MT_BUG_ON(&tree, mtree_store_range(&tree, k * 20 + 10,
+						   k * 20 + 14,
+						   xa_mk_value(k + 1),
+						   GFP_KERNEL));
+	mt_set_in_rcu(&tree);
+
+	ctx.fill_count = k_e;
+	ctx.ran = false;
+	mt_set_private(&ctx);
+	mt_set_callback(nomem_erase_unsuff_cb);
+	mt_set_non_kernel(0);
+	MT_BUG_ON(&tree, mtree_erase(&tree, k_erase_target * 20 + 10) !=
+		  xa_mk_value(k_erase_target + 1));
+	mt_set_callback(NULL);
+	MT_BUG_ON(&tree, !ctx.ran || mt_nr_tallocated() < 7);
+	mt_validate(&tree);
+	rcu_barrier();
+	mtree_destroy(&tree);
+	mt_set_private(NULL);
+}
+
 /* Checking for no memory is best done outside the kernel */
 static noinline void __init check_nomem(struct maple_tree *mt)
 {
 	MA_STATE(ms, mt, 1, 1);
 
+	check_nomem_heights();
+
 	MT_BUG_ON(mt, !mtree_empty(mt));
 	/* Ensure no bypassing of allocation failures */
 	mt_set_non_kernel(0);
@@ -36405,7 +36581,6 @@ void farmer_tests(void)
 		mtree_destroy(&tree);
 	}
 
-
 #if defined(CONFIG_64BIT)
 	/* Captures from VMs that found previous errors */
 	mt_init_flags(&tree, 0);
@@ -36413,7 +36588,6 @@ void farmer_tests(void)
 	mtree_destroy(&tree);
 #endif
 
-
 	/* No memory handling */
 	check_nomem(&tree);
 }
-- 
2.47.3

