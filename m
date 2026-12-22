Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909441;
	b=uLzFi7I0TGsFrtOp7H4GFbcic9dTpAP4RmSSt4Lb8YmvfPKVFvSbFQcf/7iYrSymb7Dy
	 RGFx16Vm7KwQjcHm1h2JJx6U3ClqxOu8geiVN5MWTgwDmSAkTlXMF/rkO3JW6NrJg32fj
	 ifwQxftnZMYiYrlwNOlFXeiDKOTw+DD2yD1KCOdaEDELZveTU6rAUtzCU1EjHoxt2ll+h
	 afOU+P8x5VYBLp92LaE38OaN+rE0WIUUN0+miDPsMWWKTnkCax9lCGXqHpU1JN1Q/JbqQ
	 nRh22VqimSPdCQ/rjsWSQylK5vHb55gXhj6AT+N9SXm1At6A1MJaNVJ+niNQGzx8R9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909441;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vLKzFD2HZw8hi3isWPIVh9ZLowdn4HR0OA3/LK3kEok=;
	b=uQXW3xXkvNjdxFTC7ylDQDQ8EfQco5K1cG5VS19XwjOrJ+4eOqXRrvYMXMaCTxgKL56f
	 fjoHXgpNkC1i7FmvPcH18w1Xp4lE0a2F0bdzhVluYTJv1/SdMsyVIZH+Yu09F/SWCg5Rr
	 dGejmMP9Wqm0z0DxcB7LrHxq98wJgpanEUx0qTmzCUtXLdxGFA09Cpx1ImVxkpkI6EWbN
	 xgvr8OssLMj0AE+Q2Wynon1lHaHvcJ3g20rvwcQsS124mcn2If7T5uPIPQBE09d4DcKCr
	 9WpQVpNWR0Nh3EpPDd0XJpDLcMzjeGB5yfWx+tQFW05cNvk4XVwBy8H3mOtgkSwF3xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxMpSnOd;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77064606A686;
	Tue, 22 Dec 2026 03:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77064606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxMpSnOd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=vLKzFD2HZw8hi3isWPIVh9ZLowdn4HR0OA3/LK3kEok=; b=cxMpSnOdXGwSbX5PkxO3MKmb6D
	g3EFG3VnVBGEnjsoKQXTaL3K8uGKePqtzPzCo/O/tqnPFfbpEBgCYT8JmsFddpaL0JHC0pIt7UjLe
	5dYxH6j2qOVNiLjM7H753SC2ckg2vYUw3nNg6IHeKWRipqo+PJcbCsElTP2hg33cC3A9a2n1OoPHY
	gsUlOAbvNxq+ivhN7RlFzq1Z+o7UpY7vohik9gESwz82uAAYKSARKsWQGVbQ5bwMpKuW0d62+XHWo
	y6q4KFLmSjpvFhbWr9U0XHQKtbOW7ciMiQ2magX8rpTFe9k9wkmS8ZVz2rg6IjDPY1PERh9CbEc4y
	TnoOeo1Q==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNM-00000009YP9-2yjO;
	Tue, 22 Dec 2026 03:17:20 +0000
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
Subject: [PATCH 12/45] maple_tree: Avoid 64B specific test on 32B
Date: Mon, 21 Dec 2026 22:16:04 -0500
Message-ID: <20261222031645.121343-13-liam@infradead.org>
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

When running in 32B testing, avoid running a 64B test as it will fail
validation.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 9d1c6c83f325e..2d15951917c45 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -36384,9 +36384,11 @@ void farmer_tests(void)
 	check_mtree_dup(&tree);
 	mtree_destroy(&tree);
 
-	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
-	check_erase_rebalance(&tree);
-	mtree_destroy(&tree);
+	if (!MAPLE_32BIT) {
+		mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
+		check_erase_rebalance(&tree);
+		mtree_destroy(&tree);
+	}
 
 	/* RCU testing */
 	mt_init_flags(&tree, 0);
-- 
2.47.3

