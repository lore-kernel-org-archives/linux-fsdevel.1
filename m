Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798259365;
	b=oH7DGNSRbvnr1T7YIMRpfz1TouDKujIf5kPPbTj/GFmUlgBJFmbhpvzN54Uif1Uf8sSM
	 zlGatA7fo/bLjpMIibg7Ig1qwBLNHYrrBEslYkebqj9OkPLt4XB03Jad+50JH7ERYpN2q
	 5pxQyaWFZTkLVM/3+MYEX0zuJODzmkx/2hwHPo9Ju0xFzwhVn1ruWXYR60eoAEaQt+n+X
	 RHXXMMJowOc2K1jLxFdcRXl1lbiaiV1wVIVKe9lE0jztVQ/H9CNMdIljnwaWxSMCvwXZ2
	 7V1H+QAA2ccnUTYIq6mpU0m7x96jSuolZfRCiuHv3HffX1aE5geg8phVSxkK3uhiFmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798259365;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=GS4se5YnzSzTjnu9vEoFIk2sclbuNs2ZYeiZZDv7SsQ=;
	b=Wgu4F228ZqwRGlQHgQnWNzECMuZhKFvfQEABFCFr4x0rcSeOlhnSS8BesyA5yvQXpyiz
	 Qf5/B7RxI/8zPoyx0+yzobjJWd0i/pyRuQc2ltWK8eHZMtTa4/8HBpvR3Tc6QQzYde0ag
	 uC+ZsLRr9+jknDotzqN5S7HYRycAP2wPBbxQiBho0urBAlPEd3nYeLdjpGJ2lpfFi1X/n
	 lTwggQxaIbnnvE/uOrx6KaZMSkO7oVUFiIpOLVqhEvxjO/c1xbmTPqmUzUhujeGl3Afrz
	 CIjf6/EMIGCcx2Y1d26oUfAq0BZPVEgujQuZTsb+jnSPRVcNIuIlrIJlTBeqhyvojxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OVwrDSRJ;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924B5606A324;
	Sat, 26 Dec 2026 04:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924B5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OVwrDSRJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=GS
	4se5YnzSzTjnu9vEoFIk2sclbuNs2ZYeiZZDv7SsQ=; b=OVwrDSRJuw1abfKmuE
	Abb0Od5jivHjlF6p858GzN781GOBa/kO+RAsrv251rpKEIvBfiKk8NbenGAZV1aG
	SpMX4DC8pAu18qvZztHNMJC7atAOfUrc5ZRdI9cjuuVkmutGzkI/xHYXxzMLqSsg
	RQJMvNnneu56G3E+3mvDEZ0aY=
Received: from czl-pc (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHH0NFQi9rcjW2OA--.22350S4;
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
Subject: [RFC PATCH v1 2/2] mm/readahead: use large folios for initial readahead windows
Date: Sat, 26 Dec 2026 12:27:43 +0800
Message-ID: <20261226042743.1976694-3-chizhiling@163.com>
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
X-CM-TRANSID:PigvCgDHH0NFQi9rcjW2OA--.22350S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFy5XF1rKF4UKw1rJr47Arb_yoWrWFWrpF
	y3Ga1rtrWxJw45ur9rtayDZF4fW3s5Jay3ArWrJa45Zwn3Gr1a9r98X3WUuFyUtr4kZa1x
	Zr4q9rW3AF1Ygr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jztC7UUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC3AdI5WsvQkccewAA3Q

From: Chi Zhiling <chizhiling@kylinos.cn>

page_cache_sync_ra() always sets ra->order to zero, so even large buffered
reads start with order-0 folios.

Add page_cache_sync_ra_order() to accept a folio order hint for initial
synchronous windows, capped at PAGE_ALLOC_COSTLY_ORDER.  Use it from
filemap_get_pages() with filemap_get_order(count), allowing large reads to
use larger folios sooner.  The existing mapping, window-size and alignment
limits still apply.

Keep page_cache_sync_ra() as an order-0 wrapper and leave the random-read
and cache-history paths unchanged.

A cold 4 MiB file was read with one read() call per sample.  Each value is
the median of three runs of 1001 samples on an 8-vCPU, 2 GiB QEMU/KVM guest
with performance debug options disabled:

  Metric          Base           Series         Change
  Latency         2040.46 us     1733.45 us     -15.0%
  Throughput      1960.3 MiB/s   2307.5 MiB/s   +17.7%
  CPU time         761.84 us      493.66 us     -35.2%
  Folio count      1024           128           -87.5%

Co-developed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
---
 mm/filemap.c   |  3 ++-
 mm/internal.h  |  2 ++
 mm/readahead.c | 14 +++++++++++---
 3 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index b74bc1e5015c..be430934fdd2 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2729,7 +2729,8 @@ static int filemap_get_pages(struct kiocb *iocb, size_t count,
 			flags = memalloc_noio_save();
 		if (iocb->ki_flags & IOCB_DONTCACHE)
 			ractl.dropbehind = 1;
-		page_cache_sync_ra(&ractl, last_index - index);
+		page_cache_sync_ra_order(&ractl, last_index - index,
+					 filemap_get_order(count));
 		if (iocb->ki_flags & IOCB_NOWAIT)
 			memalloc_noio_restore(flags);
 		filemap_get_read_batch(mapping, index, last_index - 1, fbatch);
diff --git a/mm/internal.h b/mm/internal.h
index 566cbd2dce48..16c5fc515589 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -616,6 +616,8 @@ int folio_unmap_invalidate(struct address_space *mapping, struct folio *folio,
 			   gfp_t gfp);
 
 void page_cache_ra_order(struct readahead_control *, struct file_ra_state *);
+void page_cache_sync_ra_order(struct readahead_control *ractl,
+			      unsigned long req_count, unsigned int order);
 void force_page_cache_ra(struct readahead_control *, unsigned long nr);
 static inline void force_page_cache_readahead(struct address_space *mapping,
 		struct file *file, pgoff_t index, unsigned long nr_to_read)
diff --git a/mm/readahead.c b/mm/readahead.c
index 0cdc690d77b7..c8c42c12c61b 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -580,8 +580,8 @@ static unsigned long ractl_max_pages(struct readahead_control *ractl,
 	return max_pages;
 }
 
-void page_cache_sync_ra(struct readahead_control *ractl,
-		unsigned long req_count)
+void page_cache_sync_ra_order(struct readahead_control *ractl,
+			      unsigned long req_count, unsigned int order)
 {
 	pgoff_t index = readahead_index(ractl);
 	bool do_forced_ra = ractl->file && (ractl->file->f_mode & FMODE_RANDOM);
@@ -621,6 +621,8 @@ void page_cache_sync_ra(struct readahead_control *ractl,
 		ra->size = get_init_ra_size(req_count, max_pages);
 		ra->async_size = ra->size > req_count ? ra->size - req_count :
 							ra->size >> 1;
+		/* Avoid costly allocations until we see sequential access. */
+		ra->order = min(order, PAGE_ALLOC_COSTLY_ORDER);
 		goto readit;
 	}
 
@@ -649,11 +651,17 @@ void page_cache_sync_ra(struct readahead_control *ractl,
 	ra->start = index;
 	ra->size = min(contig_count + req_count, max_pages);
 	ra->async_size = 1;
-readit:
 	ra->order = 0;
+readit:
 	ractl->_index = ra->start;
 	page_cache_ra_order(ractl, ra);
 }
+
+void page_cache_sync_ra(struct readahead_control *ractl,
+			unsigned long req_count)
+{
+	page_cache_sync_ra_order(ractl, req_count, 0);
+}
 EXPORT_SYMBOL_GPL(page_cache_sync_ra);
 
 void page_cache_async_ra(struct readahead_control *ractl,
-- 
2.53.0

