Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909467;
	b=SUSjmH2cSTYIIOwKXZsxAIkPsrdC9IZ8P/jHqVts0Pe0giX4TcTle7ZDKRGOdkb2l8kq
	 1R3YfA74jcMg+4hZO3ipFb4YCF8+jJQG+x6yzBLvl0ePx2gbTDz9syc2CAsWVkVBXTv9E
	 vczmNTqEQLwJXf94LtKn5IfZQ4o89/Tx8v3uP5+Fk6fmD2j8epGeuqSc+WpUv1fTvVjWX
	 FQPjPHgC5RF4cuOd2osOKp/SmjU5Yg4UAbbcse+rlBlJoEYjQismvpwXE5HmKJdMWzNOv
	 bziRMgoHz4TupNAFXcGM+T9PpZFzI6qLRJ6H85uzbxknQE2DyJ+u+Lm9ROwFh5M2JEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909467;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+fzVW+g3WkTKe07Y2dhFFh/bzoWc/fsiQKrh5nxGE1w=;
	b=QXDF/XHeoW1OuP4pOGv4Rad+0P7/NnyDz+cYIdQ/e63Lep0Ezz7m1/bA6SlUJG/Aw2r7
	 EVze4QLFoSprEtb0lpz8yTccN83+YhddmqRhH1cBZI0OBd1esQkNWRxpOllQyqiPzOYSG
	 OKp7tj0jGu8+BktAtCnRCXRNswpBuh5oTs18TTgAR1AruoEo84opRg85oX3UVZ8sYLo9V
	 k+Kj7kG/e3rk5F7djxZqLOnFnrypGgXdKdVuozjLVi8+qWIHWMEDbs6MQWAP8NQJ6z8K6
	 UZrGiWZCRHJl2i1yCFNrreuimq4yNJRYeq0UklGabXAQU6CSNfvR0P+SC/hSQXqLi8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ud6aZGFf;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9778606A6AB;
	Tue, 22 Dec 2026 03:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9778606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ud6aZGFf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=+fzVW+g3WkTKe07Y2dhFFh/bzoWc/fsiQKrh5nxGE1w=; b=ud6aZGFf8QY1EyhmOXu+Y9hTXN
	vow9Bk3VYjHjZth1I2khklZLBOLktpyReGa2zgZe4ulQzrUkaGmg7EkFHKYPxFfr4NwYt6GusHZ0e
	aDfeybz8d26yLVjGE40Lwhvi77uzTW5csd1bkiBajQmFzOVNOatpPpYA83eu1nR2RejDwVJdL0icI
	vCYXh2Qeq7hz5sFgrrkcW0OD0xmLuGnE2vGTG+6mb3Lj55fmpEmqJOp/wxDwnZeJNe1ohhbQ+CHaM
	K5liJx42uPCN2tk4YmURBYfvCK/2QUXYT1crn9LAOZiThZwxrQEvMb/HhasedIDh0jELTfypAvKFQ
	4/z4Xg5A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNm-00000009YZY-0a1L;
	Tue, 22 Dec 2026 03:17:46 +0000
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
Subject: [PATCH 24/45] maple_tree: test mtree_lock_nested() in check_locky()
Date: Mon, 21 Dec 2026 22:16:16 -0500
Message-ID: <20261222031645.121343-25-liam@infradead.org>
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

Call mtree_lock_nested() in check_locky() so compilation is tested.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 220a57d6b6740..9183243480a24 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -35859,11 +35859,11 @@ static noinline void __init check_locky(struct maple_tree *mt)
 
 	mt_set_non_kernel(2);
 	mt_set_in_rcu(mt);
-	mas_lock(&ms);
+	mtree_lock_nested(mt, 0);
 	mas_store(&ms, &ms);
 	mas_set_range(&ms, 1, 3);
 	mas_store(&ms, &reader);
-	mas_unlock(&ms);
+	mtree_unlock(mt);
 	mt_clear_in_rcu(mt);
 }
 
-- 
2.47.3

