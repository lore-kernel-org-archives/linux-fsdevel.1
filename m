Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798259375;
	b=zcoh0H0v7/WZ1v1GADLPBydUc/n68tcgjI7S0WaVfU7VtTOHNbJBQo1UyI+SbWxbQfwL
	 iQLm0SzW/A5jujhXIyEH4swN7Lax5C9gS/PvgSTTcfBpK+C4Zkf3bzAfotbBDS8XpwPmk
	 eYNvmHHhw8ZnAWHHLBoINb0cyRqwzLLhot4MCUW9Aja79pqb5T5Rz5scu2sIr43pmpo8S
	 dlFd/b9PHJzhgSIJG9k3qdajTWoiCMN1Fn0oozzgyys5zuBoQuMX+L+OnUm2sCRXq6xop
	 GDfXwml/eeHX3KxaVHpybVUGiuu6tFFQgoN5BRGvv6tLto6z6YBk0+nSjDdzMTZRsag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798259375;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=BQ2k/XsgfG2ni0NfLgyTOCN8rzCVZZFQZvHE09HqRJI=;
	b=s7eCdbETidwpip2NUop4YyFZyD42shcUqFYaNcXo1ENnfoi/i9LeKH9zI5DmcFdNyuIp
	 KJkbfUxxibv5LL+idVkpwJhVA3VaEqElSl+PizNceDre93zV0/GChKzAT4jAA4d85Pa8v
	 loQTUxdT3AGVpfrn0gBTPspqw1tb1f5BYbNyfMPh+8kw+1KIPIfCEK1fDZmrr+qDNKpWm
	 VGHNUlxFFUoS0SL/eUNLkSpNGPZTfZHClvkVzQB9rWStemI3RSHTToNIQcjEOCehBqS+r
	 52ER7xPnMpez7xsd1rBGwnF9WMynLEAA2VViEyGhbVA1TZZzcvBmuePcA+N1fGqEP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=K7AywGv0;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010CA606A324;
	Sat, 26 Dec 2026 04:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 010CA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=K7AywGv0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=BQ
	2k/XsgfG2ni0NfLgyTOCN8rzCVZZFQZvHE09HqRJI=; b=K7AywGv0uZoR8ETDi1
	lpQbVOiw+KhV1qDJmAag4a2NL76HIHalNVMetP+HHv/IPrz6vN/kJ/ub715bDxIH
	pubu4ykn1hOTQlJPRoBPVFznYhKtPCmDhIjzHUm6BKt9raTn/+aJKsa0zr0y3Ii5
	4Iba/O6SU5v8HwTkzVNRYMIxc=
Received: from czl-pc (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHH0NFQi9rcjW2OA--.22350S3;
	Sat, 26 Dec 2026 12:27:51 +0800 (CST)
From: Chi Zhiling <chizhiling@163.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Chi Zhiling <chizhiling@kylinos.cn>
Subject: [RFC PATCH v1 1/2] mm/readahead: keep async readahead marker out of preceding folio
Date: Sat, 26 Dec 2026 12:27:42 +0800
Message-ID: <20261226042743.1976694-2-chizhiling@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226042743.1976694-1-chizhiling@163.com>
References: <20261226042743.1976694-1-chizhiling@163.com>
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
X-CM-TRANSID:PigvCgDHH0NFQi9rcjW2OA--.22350S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrWDAw48ZFWfKry3Zr1fWFg_yoW8Wr13pF
	43Gan3KFWxWr4xAwsrJFW0yrWfW3ykJF45AFZ7Ary7Cwn8JFZI9r9rXw109a4xtw43Z3W8
	Zr4YvryagFsrArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5qXQUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC3AdI5WsvQkcceAAA3T

From: Chi Zhiling <chizhiling@kylinos.cn>

ra_alloc_folio() rounds the async readahead marker down to the folio order,
so a folio that starts before the first asynchronous page may be marked and
trigger the next readahead window early.

End folios at mark - 1 and start a new folio at the marker.  This keeps
PG_readahead off preceding folios without preventing large folios
elsewhere.  The normal asynchronous sequential path already has the marker
at the window start and is unaffected.

Co-developed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
---
 mm/readahead.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/mm/readahead.c b/mm/readahead.c
index 6e5563290287..0cdc690d77b7 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -525,12 +525,18 @@ void page_cache_ra_order(struct readahead_control *ractl,
 
 	while (index <= limit) {
 		unsigned int order = new_order;
+		pgoff_t end = limit;
 
 		/* Align with smaller pages if needed */
 		if (index & ((1UL << order) - 1))
 			order = __ffs(index);
-		/* Don't allocate pages past EOF */
-		while (order > min_order && index + (1UL << order) - 1 > limit)
+		/*
+		 * Keep the first async page out of the preceding folio.
+		 * Otherwise reading that folio starts the next window early.
+		 */
+		if (index < mark && mark <= limit)
+			end = mark - 1;
+		while (order > min_order && index + (1UL << order) - 1 > end)
 			order--;
 		err = ra_alloc_folio(ractl, index, mark, order, gfp);
 		if (err)
-- 
2.53.0

