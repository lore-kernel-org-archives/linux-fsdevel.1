Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654542;
	b=TBSlPmmnl2MJ57MiXwzeAxT+f7LjAGDwuGmWwz5hCoCZ2hdC3HHoSMsdpQtTnKiRpw7m
	 ZCwfsXWXsu7y1myTUiUpRqHDDlMo3Ta3k4iWAEmRYZZs+4DLPIP/BJ5smdpGoRgygjw4y
	 vck5gEPapRMfRCMgTLXqcdIWpDaI7Ds97Liyn4CJ+xVHHBTAXENf1ZH507th4Odxz19C5
	 eDrustAhh8iPR2bq1A3KUZwoPiWu0fvTX8i9iQk2idxCUngcFFgzJC7mr+Yj0MDbuOAmp
	 qhBhPWuCBUNQxQ4epCEeF80cRbImdHGraJ68BWKajrKv14QJ8U1+ciyT82kcjSdpsEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654542;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=160vS2fUgreh2TfeX5DPq7qpDcpzIYMArC2L5k9SgNM=;
	b=t1L8nA28qNH+v8Oehcf7QyhaqJlp1Gjg/U/NZZx7C/mngMMiPROAsaEX6UZv2lIm7yf5
	 GulSLipU+WVRqk+UBAnKmis5GENpHWjdGwDdL+yH5XcHIfQYgKTHbmWM+ylKrI5KDBxmm
	 ZBoHK50DNy6Key2mNA1yDUjCL68A+p8/AJUfeS9xLuCcYPNg2Mx2GSSvyC//mYLACyrQS
	 mDvDEM4aiR7tbKflXqf9IFmF93twZUlEedsP+1EG/rCACIGFDUzjL2n1o6q1duUubQ6kz
	 lgyGKwZFI1z3UXP/XfeYYRYP+NONbwUfPBvDtL+KtSGdD82ilGK8CVnooYsng08CrnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULv0tHxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2488606A68D;
	Mon,  7 Dec 2026 14:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULv0tHxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A841F00A1C;
	Mon,  7 Dec 2026 14:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654541;
	bh=160vS2fUgreh2TfeX5DPq7qpDcpzIYMArC2L5k9SgNM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ULv0tHxUMu85RFpdjFk9zGjoFDStq7y7Yeh13vg/z1LA9Hj9OxIIkcdKBQbPcdwqO
	 M2bOuX1v2qwwrYCbYi27hLita7AoD7m0qrYLESylT4LRLyIGTLTQ2u01kbs6brurei
	 po+tuu6iPIkfgVwfO5HOPVRZtiXQMNE7moqRo8oQUtCICqxemHwLc2yqnku92dO2Ag
	 fLFXYqtMuJTwiAndvRS+rKW8qY9gwHAHb3JIOLGgL41u8/pKtEbaqGC+Q30XmOPDwX
	 fxdXeatBWrnEXAi0brpKLXpUWAzG6vdkfedbyXN6tx8jy1Go0RFetJ8xIVmatcFMDG
	 cXgTmFfuSYFBA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:41:01 +0100
Subject: [PATCH v7 08/10] xarray, radix-tree: enable sheaf support for
 kmem_cache
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xarray-entry-send-v7-8-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
In-Reply-To: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
To: Tamir Duberstein <tamird@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1241; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=P1Sxf06ssHf1MjkVVG32ZjziE2PXVu4nAet8QXuksZM=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWu3mq00D41sRYex6YM+uOHf9siD58otwtLE
 nfrgMk+RQGJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFrgAKCRD6UCkIqsW9
 0E64D/9eubH65Bxc4WMO233hUBhEesXFrsH76mz1hkifEb5h22OQoVWEOYY0zJ8qM/KyAhl4GXo
 4dy9AwmC40JCZfGHMK+v7vdJduAm8Umz+P/1WWtd4+kPiSEGHAQUv4VhPtzNXPRKeBBn/cpJ1Lu
 a1d/Ji90wiEll+57L1OZUUI3e5R8xAxzP9ayXgOdc11it7SGSgXNcXkjO4IN7/9YXSfQh895aM9
 X78ZJXWHkowwKd9YklC2m371Qllle3Cgogl6dsJMMBcGvISbsh2HSxlLvxZkgU2gYZiLJ7UkJJw
 116ev1g/rf/GpzojNpWqx9ICl4y5cGi8VU8MnEf5XadqFWAlYRJDS+N8PrJonpfK49Mkhymzytx
 ZKOH0gWeh02BZqeuvU1def+jlFAhav8u4zHkuCk/xN9odUa3+t2zv1c1ISZefQmvOW/v+UaPcPx
 3jLDWXnSJm+4Ajq7wa8ZV4RQLZ55w+jDpUgNdHh+hn17zrbSnWyh6Mh7JsTvu75LTBo2K4d2lEC
 6XQKfnf46/R9bfNrpm+k88UFLcoTvSuAfoX+39KN0Ti3+z4ZAFQfwI4paTIWl7ifPbAurWI3wii
 jq9/a0Gx6WutlVJT+0U+2XhNc4GFGjtr4hUWQc3tcyCnc1+9llclKiqV1r0Cvx9gCkMepPPL4aq
 DA9KLPZ38UE50lA==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

The rust null block driver plans to rely on preloading xarray nodes from
the radix_tree_node_cachep kmem_cache.

Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 lib/radix-tree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/lib/radix-tree.c b/lib/radix-tree.c
index 976b9bd02a1b..1cf0012b15ad 100644
--- a/lib/radix-tree.c
+++ b/lib/radix-tree.c
@@ -1598,10 +1598,16 @@ void __init radix_tree_init(void)
 	BUILD_BUG_ON(RADIX_TREE_MAX_TAGS + __GFP_BITS_SHIFT > 32);
 	BUILD_BUG_ON(ROOT_IS_IDR & ~GFP_ZONEMASK);
 	BUILD_BUG_ON(XA_CHUNK_SIZE > 255);
-	radix_tree_node_cachep = kmem_cache_create("radix_tree_node",
-			sizeof(struct radix_tree_node), 0,
-			SLAB_PANIC | SLAB_RECLAIM_ACCOUNT,
-			radix_tree_node_ctor);
+
+	struct kmem_cache_args args = {
+		.ctor = radix_tree_node_ctor,
+		.sheaf_capacity = 64,
+	};
+
+	radix_tree_node_cachep = kmem_cache_create(
+		"radix_tree_node", sizeof(struct radix_tree_node), &args,
+		SLAB_PANIC | SLAB_RECLAIM_ACCOUNT);
+
 	ret = cpuhp_setup_state_nocalls(CPUHP_RADIX_DEAD, "lib/radix:dead",
 					NULL, radix_tree_cpu_dead);
 	WARN_ON(ret < 0);

-- 
2.54.0


