Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221975;
	b=J1f1/2e2mgSSqXWy886AhwH0/Rb5eP73Et/eY86AqitqD+ZFaKXQatwiE/dNcQ0fTwvQ
	 uOGGCbyh8aJIda4neOn8Lh2VD0tvRB3mK3MqJeEH3FbL6SRVB0NL9HVMEKqX6mLrBAohR
	 9xXBAf7BywvcxptGPvOIa18Qeey7A/E6eU1FgUsvpvSFpQYoTRhUxbl3WIoqAdGVI6bXB
	 wV6rF9Ju81UNF84QHcFOUvwSdb+qUvS0mmi3CNrheAKL/i/3x+PM3vXQX0V2KYW2Z7iHa
	 KIlTKdQ0GOqy0w/52u3N3s4hmHuEK4QliBK+XlTPwBGBrZR4lwGRCHSbCT79+rUMsqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
	b=3tGvmfd0tZ21AlpvBBtMorRmDzQizmkhSQqgbyYm25UYiIzKcvi/rBC0VdwFAFQjEApu
	 Nm4lLq0aZSCqHYNk1kkq5eYuteg12xTLPACXY2OUgHmFF4Cqsae3oADJOyp+Tp1gBxMBi
	 UnvO+jrL7sRZrlpEJPgH0P0opo8HcmriOPAqfCf8b9L2dQjgV6wrmIGkPnAQW3HlZwPq6
	 NfYNq2ZOA6kEIUiB7itM24R+wMQuRw3AGfisPP7CopvaDGGrsfqavQDu0wOayd9SGAxvv
	 xgxFfhObwBIfV5xpUbXG7ZOdR5SDAHFJsIL0CEtvaJh8vd05dhfyAZvJszZfAMzC16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCj2n6eI;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597C8606A339
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 04:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 597C8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCj2n6eI
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04bea9a93so26581325ad.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221975; x=1797826775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
        b=PCj2n6eIeMZmL4BvVSdbEBQt4dNqq/LVHbFU9//OL7VYAnYizT43F3lxIvNJxJCOLa
         RBf8/SQQjTO8APbf5LfVdzAUOmVkv6AXip8edCGAuYOE1a5xhONAk+1a5pkVxNO6LwzY
         FjBIKM7BB+52JEB5PKGFKkj63LnxqufSoCaTk4NnEvYQ8kgBR3FbHKR+AFsrbx/wzFrL
         EFRHSUSoZHlcVC6zyofhjsJ1LJki2zkNavWd4gvQ/YRe59yRRmR2mVS4lkBgVI7UtvIF
         lrRVG9ZjuGx/fi/v/6fueG8flyMvH16c5iCjWiQxDDG31iSH/3z6cp7XJpG4sVh0puGs
         MOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221975; x=1797826775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
        b=LnEQdl/A6yNeoz5kakuJsHby6BCj2TWAzW1+gA6tLfBTP73xwTKBjCrsjOgVMIiR45
         FuVd4N/krvK1H8ab64je7Nao99ZW6FDkZlCoNU1BRUK6Q8sZ1W8DlVk2bfGNI+jlbFWq
         p9TlEjO1sxWdEdqz5fE2nKSHGtimhSNAv8b89B3kJrXNgtAsI6l5PCPcyEgND6GQZxZp
         4fgWBs8IkKDCyEXsqNWiivFto4IyeWoEHF62uzDemTGKVeZqdD818++0VEEAXPLibLpE
         X6+za2vARFyqqfVJ45jtsatLE/wuIBVTh+Gu9ZoYpQhsjy8ILqIClSmhh3iyz51E2nRI
         mD7w==
X-Forwarded-Encrypted: i=1; AL+hErGnnBCQ7DuQWKYOBPUTUXKlRTcvEhQADNBOv70ty7raueYdsuSo8Nb4jXm/pKsIOmVqMS1S6KlYIs0rI5FZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEnyw5K6iCX12hJH+KTKqqYmJ0x8an3LY2RQe8Cm6tlO9HeK/0r
	+S8OMsm52tbciPNTi/L5xGq55QHFuUgh9eIPf2ofEoBt7D//5KkCfSaq
X-Gm-Gg: AZFdTZeIDG6Wx7IpDBuCo4+M/VxyXvL569dgv8EyU+U/gepoGXcqTNh7ZqLsALBQ3m7
	VLAIZ04d4h4+6jValAi0opthc9OksbAs2c1GcD+/d7k3XaNPDzn+m0/C+Xua1GNr/138X0nuVJt
	IMANt7bWyKBq+a4dbvqDoR+P6q8SfPgJW4gT9MQXxnLGRuTNz3bwfXXv+vX0uIwd3mUZ6gxXrhB
	/fdIIUx/ftzPLSErhseq/D2CZhanYFfcC1VVzoNxCdgKgxTlUx9uh0jqjiXoEVwzFcBT+z0lmb9
	RhpXQBBTc4HebTzqsiI0gbeR1J/IWCiM5phnruhvCrx3lxvSom9sikc8LhS6sKRsaZJSI7f7aRV
	K3dbC6AEKbUIE458uLlo0XEgY8U+ofe0nIVzgJItBR2dNwYDi3W2f8B2j0z9ZZWjUp2RJwnFSbh
	9fSHUMDr+Ht20PL7D9abaCwLlMsO8sFrdhU+Ga+djhSSUDIwM4ycobrBDi9oyuNNcpvMFZeurvX
	pJd3guM9XFO5jLOJexojW1XxFaXmfhFU3XdpxhNFRa2Sw+xCHw11FZspDPTvJd1rXIT5hNNxsCh
	JWidj7eNv5bWOLSNYuwN1XU1fj/XP4U7gPbvG2UoeOD/gEtIF7zBE/MDL2HglqZAkN/fF+3R064
	DZ68wA0BfIwluiDdS3rlqaC5GLBhrhCokzgnc5L4jmNNYv89s6Qr0yQxNMks2v3QljQ==
X-Received: by 2002:a17:902:d510:b0:2ef:ee74:792 with SMTP id d9443c01a7336-2f4a973bd5amr38981745ad.41.1797221974529;
        Sun, 13 Dec 2026 20:19:34 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:34 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] libceph: use alloc_page() for ceph_pagelist pages
Date: Mon, 14 Dec 2026 09:49:16 +0530
Message-ID: <20261214041917.2370-2-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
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

ceph_pagelist_addpage() and ceph_pagelist_reserve() allocate the pages
of a pagelist with __page_cache_alloc(). These pages never enter the
page cache: they are kept on the pagelist through page->lru, mapped
with kmap() and freed with __free_page(). They do not need the cpuset
memory spread policy that __page_cache_alloc() applies, and
__page_cache_alloc() is slated for removal [1]. Use alloc_page()
instead, as commit f97509aff515 ("libceph: use alloc_page() in
ceph_alloc_page_vector()") did for page vectors.

This also fixes how the pages are accounted with
CONFIG_MEM_ALLOC_PROFILING. __page_cache_alloc() is an inline function
in pagemap.h that allocates through the alloc_hooks() macro
filemap_alloc_folio(), so the allocation tag belongs to the line in the
header, and the two call sites in pagelist.c share it. /proc/allocinfo
with five pagelist pages allocated:

     20480        5 include/linux/pagemap.h:664 func:__page_cache_alloc

and with this patch:

     12288        3 net/ceph/pagelist.c:110 func:ceph_pagelist_reserve
      8192        2 net/ceph/pagelist.c:59 func:ceph_pagelist_addpage

The numbers are from x86_64 defconfig with CEPH_LIB and
MEM_ALLOC_PROFILING, booted in QEMU, and a small test module that
reserves three pages on one pagelist, appends 6144 bytes to another,
reads them back and releases both. Not tested against a Ceph cluster.

Fixes: b951aaff5035 ("mm: enable page allocation tagging")
Link: https://lore.kernel.org/20260913-ceph-alloc-page-v1-0-c436f2f4c068@columbia.edu [1]
Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
 net/ceph/pagelist.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ceph/pagelist.c b/net/ceph/pagelist.c
index 40847d873cff..f848dfcf60cc 100644
--- a/net/ceph/pagelist.c
+++ b/net/ceph/pagelist.c
@@ -56,7 +56,7 @@ static int ceph_pagelist_addpage(struct ceph_pagelist *pl)
 	struct page *page;
 
 	if (!pl->num_pages_free) {
-		page = __page_cache_alloc(GFP_NOFS);
+		page = alloc_page(GFP_NOFS);
 	} else {
 		page = list_first_entry(&pl->free_list, struct page, lru);
 		list_del(&page->lru);
@@ -107,7 +107,7 @@ int ceph_pagelist_reserve(struct ceph_pagelist *pl, size_t space)
 	space = (space + PAGE_SIZE - 1) >> PAGE_SHIFT;   /* conv to num pages */
 
 	while (space > pl->num_pages_free) {
-		struct page *page = __page_cache_alloc(GFP_NOFS);
+		struct page *page = alloc_page(GFP_NOFS);
 		if (!page)
 			return -ENOMEM;
 		list_add_tail(&page->lru, &pl->free_list);
-- 
2.53.0

