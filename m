Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599206;
	b=LV1PaSTtAthwqpOzjzLT/RmJSGmB6MYTLvUOlWFFm8dMPub1Dyrp662aD+EyYvS9pWM5
	 fxAEPYKm8c6/8JozBZLrt/fJT8ZZwWoM8gGLOx40vPaJY5McVHT9tKIKYcF0+XbUg3HcA
	 0qpHRnup4UOmFEteh1zoEjQCViduZ+ROnyAYb7w8FoHXnz/kWoicI/3RuN0hmf0cQePE7
	 lamGlzoR9LjeD8Y1VRKc6/z2eEx73TiV1wkBDdqTLbNcd8lMjWzBL4T0nWjKvcJ+4UhQJ
	 VHKeIjq0vsSFL0oumRd7PKdEdWIXTDimSQ4r86tTRr3UlXBejuD28tQdp4fVngAY1jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599206;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=127Qcnc2GMuVm186btPBmgqWn4TRuRKFlMDCin8Z1gs=;
	b=lbrJxos7CNxGUy2abhw8jpgDR093xpwrXHrBp/KFfJmd3fRZ7JHNR1OvbYBfZDfFyibr
	 /KTAirBwZHWv5bXHW+Vz7nk8d2b6zsngm7rCcfvZNsVvFeZOvyOXcHMZVxtlB56Nvosxo
	 yyWO19ijMXE91Nk50IqhEy5wzGecOV48iVO/E0USIsZFKien2NeDaz38ktO18R5Poif4k
	 e5FoODGqD8j5xJ1L0DykQSvQ2jTS1QPuVusTsyCAb7aU1dcdnjZelkDiJiqfltKho0JgX
	 xn3dtOy4G4PF/Cm1/dPA5IFqNokSGXYXij72U0d4G8N3FjA09yKy2k3E9o5rJX9NEpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aDZ8katp;
	arc=none smtp.remote-ip=95.215.58.34
Received: from out-34.mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806B3606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 02:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aDZ8katp
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+rnOoCpUolp/MVIWdKQdyy+mZ4kei1wddTj/ABG1+mI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798599203; v=1; x=1799204003;
 b=aDZ8katpK56ISDy0XeIlM08aTQY7zn2ECJCJnniSzUcbEpdY3eg5sLbCNONyU5VVI61tt+Hc
 QW9aW9FuSHB7CNUIkAQ3Ij2Cxy6stOoMvn2PZjREdNLtjwO9RnpYzfeEo/KH8N7ToYoY23WvuDD
 A+ot7LBm4Z1n8R66mutW89hA=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 997404e714429680;
	Wed, 30 Dec 2026 02:53:23 +0000
X-Mizu-Trace-ID: 997404e714429680
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Wed, 30 Dec 2026 10:53:09 +0800
Subject: [PATCH v3 1/2] mm/filemap: read ahead downwards on descending
 VM_HUGEPAGE faults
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
Message-Id: <20261022-bug-mm-mmap-readahead-descending-v3-1-30401a597474@linux.dev>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
In-Reply-To: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Vishal Moola <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>, stable@vger.kernel.org
X-Mailer: b4 0.12.0

On a VM_HUGEPAGE file mapping, a synchronous fault reads the PMD-sized
folio that holds the faulting address and the one above it.
do_sync_mmap_readahead() counts each such fault in mmap_miss and stops
reading ahead once the count passes MMAP_LOTSAMISS. filemap_map_pages()
lowers the count for faults served from the page cache, but only when it
maps them with PTEs.

A reader that moves towards lower offsets never finds its next folio
cached: the folio above is the one it just read. Every folio is a miss
and, mapped with a PMD, none is a hit, so after about a hundred folios
mmap_miss passes the limit and every page after that is read on its own.

Take a fault as part of such a stream when it hits the last page of a
folio, the folio above is cached and the one below is not. Read the
faulting folio and then the one below it, in a call of its own, so that
failing to add the lower one does not split the faulting one. Mark the
lower folio with PG_readahead and have the fault that reaches its last
page read the next one down. Random reads hit the last page of a folio
once in 512 times, and keep counting in mmap_miss.

Reading one byte from each page of a 2 GiB file, last page first, in a
MADV_HUGEPAGE mapping with a cold page cache and read_ahead_kb 8192
(median of three runs before, six after):

                    before     after   change
  time (s)           17.58      0.38   -97.9%
  major faults      473188         2  -100.0%

Fixes: 0b9c0aeba938 ("mm/filemap: count only the faulting address as a mmap hit")
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 mm/filemap.c | 109 ++++++++++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 96 insertions(+), 13 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index e23d36b6145ba..39f993845b7e7 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -33,6 +33,7 @@
 #include <linux/writeback.h>
 #include <linux/backing-dev.h>
 #include <linux/backing-file.h>
+#include <linux/blk-cgroup.h>
 #include <linux/folio_batch.h>
 #include <linux/security.h>
 #include <linux/cpuset.h>
@@ -3364,6 +3365,73 @@ static int lock_folio_maybe_drop_mmap(struct vm_fault *vmf, struct folio *folio,
 	return 1;
 }
 
+/*
+ * Whether a miss at @index, right below @nr cached pages and right above
+ * @nr uncached ones, comes from a stream that runs towards lower offsets.
+ */
+static bool filemap_descending(struct address_space *mapping, pgoff_t index,
+			       unsigned long nr)
+{
+	void *entry;
+
+	if (index < nr)
+		return false;
+	rcu_read_lock();
+	entry = xa_load(&mapping->i_pages, index + nr);
+	rcu_read_unlock();
+	if (!entry || xa_is_value(entry))
+		return false;
+	return !filemap_range_has_page(mapping,
+				       (loff_t)(index - nr) << PAGE_SHIFT,
+				       ((loff_t)index << PAGE_SHIFT) - 1);
+}
+
+/*
+ * Cap max THP order at 2MB: this is the common PMD-sized hugepage size, and it
+ * avoids memory pressure from very large forced readahead when
+ * mapping_max_folio_order() is high (for example, 128MB with 64K base pages on
+ * arm64).
+ */
+static unsigned int filemap_thp_order(const struct address_space *mapping)
+{
+	return min_t(unsigned int, mapping_max_folio_order(mapping),
+		     get_order(SZ_2M));
+}
+
+/*
+ * Read the folio of @order below @index, and mark it so that the fault that
+ * reaches it reads the next one below.
+ */
+static void filemap_ra_below(struct readahead_control *ractl, pgoff_t index,
+			     unsigned int order)
+{
+	struct file_ra_state *ra = ractl->ra;
+
+	ra->size = 1UL << order;
+	ra->async_size = ra->size;
+	ra->order = order;
+	ractl->_index = index - ra->size;
+	page_cache_ra_order(ractl, ra);
+}
+
+/*
+ * Whether the fault on marked @folio comes from a VM_HUGEPAGE stream that runs
+ * towards lower offsets. Leave the cases in which page_cache_async_ra() does
+ * not read ahead to it.
+ */
+static bool filemap_ra_marker_descending(struct vm_fault *vmf,
+					 struct folio *folio)
+{
+	struct address_space *mapping = vmf->vma->vm_file->f_mapping;
+
+	return vma_test(vmf->vma, VMA_HUGEPAGE_BIT) &&
+	       folio_test_large(folio) &&
+	       folio_order(folio) == filemap_thp_order(mapping) &&
+	       vmf->pgoff == folio_next_index(folio) - 1 &&
+	       !folio_test_writeback(folio) && !blk_cgroup_congested() &&
+	       filemap_descending(mapping, folio->index, folio_nr_pages(folio));
+}
+
 /*
  * Synchronous readahead happens when we don't even find a page in the page
  * cache at all.  We don't want to perform IO under the mmap sem, so if we have
@@ -3386,17 +3454,9 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 	/* Use the readahead code, even if readahead is disabled */
 	if (IS_ENABLED(CONFIG_TRANSPARENT_HUGEPAGE) &&
 	    vma_test(vma, VMA_HUGEPAGE_BIT)) {
-		/*
-		 * Cap max THP order at 2MB: this is the common PMD-sized
-		 * hugepage size, and it avoids memory pressure from very
-		 * large forced readahead when mapping_max_folio_order() is
-		 * high (for example, 128MB with 64K base pages on arm64).
-		 */
 		if (mapping_large_folio_support(mapping)) {
 			force_thp_readahead = true;
-			thp_order = min_t(unsigned int,
-					  mapping_max_folio_order(mapping),
-					  get_order(SZ_2M));
+			thp_order = filemap_thp_order(mapping);
 		}
 	}
 
@@ -3435,20 +3495,35 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 
 	if (force_thp_readahead) {
 		unsigned long folio_nr_pages = 1UL << thp_order;
+		const pgoff_t index = vmf->pgoff & ~(folio_nr_pages - 1);
 		const bool random_read = vma_test(vma, VMA_RAND_READ_BIT);
+		/*
+		 * A stream that runs towards lower offsets enters each folio
+		 * through its last page. Random reads seldom hit that page.
+		 */
+		const bool descending = !random_read &&
+			vmf->pgoff == index + folio_nr_pages - 1 &&
+			filemap_descending(mapping, index, folio_nr_pages);
 
 		fpin = maybe_unlock_mmap_for_io(vmf, fpin);
-		ractl._index &= ~(folio_nr_pages - 1);
+		ractl._index = index;
 		ra->size = folio_nr_pages;
 		/*
 		 * Fetch two folios so we get the chance to actually
 		 * readahead, unless we've been told not to.
 		 */
-		if (!random_read)
+		if (!random_read && !descending)
 			ra->size *= 2;
-		ra->async_size = folio_nr_pages;
+		ra->async_size = descending ? 0 : folio_nr_pages;
 		ra->order = thp_order;
 		page_cache_ra_order(&ractl, ra);
+		/*
+		 * For a stream that runs towards lower offsets, the second
+		 * folio is the one below. Read it on its own, so that failing
+		 * to add it does not split the faulting one.
+		 */
+		if (descending)
+			filemap_ra_below(&ractl, index, thp_order);
 		return fpin;
 	}
 
@@ -3527,8 +3602,16 @@ static struct file *do_async_mmap_readahead(struct vm_fault *vmf,
 	}
 
 	if (folio_test_readahead(folio)) {
+		bool descending = filemap_ra_marker_descending(vmf, folio);
+
 		fpin = maybe_unlock_mmap_for_io(vmf, fpin);
-		page_cache_async_ra(&ractl, folio, ra->ra_pages);
+		if (descending) {
+			folio_clear_readahead(folio);
+			filemap_ra_below(&ractl, folio->index,
+					 folio_order(folio));
+		} else {
+			page_cache_async_ra(&ractl, folio, ra->ra_pages);
+		}
 	}
 	return fpin;
 }

-- 
2.39.5

