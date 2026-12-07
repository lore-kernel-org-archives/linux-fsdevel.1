Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673551;
	b=pjW6DR178eJi21yKtaTASrcITChWZwwLbJ+JEELy0mFENM76g7ufg1UeIvEY+ma3OA1r
	 YGLRAwJ4+SMRAfEgyr0yLPEzy7arE8/1XQoznDoL+jsBEuxNRR9GRmyHpLMl6upFFhRKm
	 0CS5wANJsdeIHwZhMyLG4NtkKKY+u4LOb1x4i2XI02O8fhYYFY8AXiMnT45zQP5W5IfA0
	 RwXJrAci5eDhEL8p1XcXR/W+ktiAhp3UNYNaarYruEjea33rGDU34XSoEKQ6PFQOfMe3u
	 qwZa87BPgNC/wI886G2+CnfPVD8txhOWv69CGk9Flcursdp8AkdC+ghs1L0bAbtw8PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673551;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YWteH0wyMJIE8QHETXLgVTnhMRUHqgwCOftI0ETWKJ8=;
	b=L2uCRj+AYy1FAw8OjMfuoWmfYAn/rsUonUqvQkxdHQfLggG4B35egBAUl0AONox6YAwU
	 74Aal0qb4sfvBjoHlru220pj6AxIyPpx1Bbhopd4VvEpx0VPLvYdlXmzAMt6YadxykJ37
	 q2hXHhIDe6z+UHVcrJpA43+HD0MMlvPllGv0nMqwd1V80oP3/jIJ5k7ySUID3vz5EjzTr
	 ugcxYhs/c/BGsT5wLtFAIfunL6EXQ8FTmsuU+gphml1A2uwj74HoAb3z2ggWZOkmAPK78
	 dAYtTUXkfgWRYFrL8x5ugSpQqPagGR9ZGrTulavNFa5Vfz3jMt6xhXQRd1l9LeObxOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hdF0Gw1J;
	arc=none smtp.remote-ip=91.218.175.135
Received: from mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792F8606A32D
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 19:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 792F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hdF0Gw1J
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dk6T0Pu5GhXvbRQxotZwdwJiQjllhbMg2ZvFuq3q9Vg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673548; v=1; x=1797278348;
 b=hdF0Gw1JcliSDyFlbp1oo678PKZPENDeGXmEY9+0mvver6+F5J8kCm9w2IfW6MRbPD0GSH+H
 Tbe0xTznPfdjzB87dmRPUmCn97ci7e6TzDkVCg8YabyOHHlCkPtLbDoMOSkSJq8ThrqgC9lfmyK
 BE45whJxUC9gZ0idWR58tIbI=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id e7c4f6f3afcc2ec6;
	Mon, 07 Dec 2026 19:59:08 +0000
X-Mizu-Trace-ID: e7c4f6f3afcc2ec6
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH v2 3/3] mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED
Date: Mon,  7 Dec 2026 11:58:07 -0800
Message-ID: <20261207195856.2262491-4-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207195856.2262491-1-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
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

POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
under writeback when invalidating. With large folios one writeback bio
can hold hundreds of megabytes, none of which leaves writeback until all
of it completes, so DONTNEED right after writing a new 256 MiB file on
XFS left all of it cached.

After starting writeback, set PG_dropbehind on the unmapped clean folios
still under writeback, so that writeback completion drops them as it
does for RWF_DONTCACHE writes. Set it under the i_pages lock and only on
clean folios: a folio dirtied later is then accounted in
WB_DONTCACHE_DIRTY by the dirtying itself, while for a folio already
dirty it can't be told whether that accounting has happened yet.

Skip the folio extending past EOF, which an appender calling DONTNEED
after each write would otherwise have to read back. Only do this for
regular files on filesystems that support RWF_DONTCACHE, which are
prepared to drop folios at writeback completion. Folios whose writeback
completes in interrupt context, such as overwrites of allocated blocks,
are not dropped then and stay cached until they are next read or
reclaimed.

On XFS and ext4, new files written with write() or through a shared
mapping were then dropped within a second of DONTNEED, apart from the
EOF folio. Writing 300 files of 75-79 MiB through a shared mapping on
XFS, with DONTNEED after each, grew the page cache by 19 to 23 GiB
before and by 3 to 4 MiB with this.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/fadvise.c  | 42 ++++++++++++++++++++++++++++++++++++++++++
 mm/filemap.c  | 10 ++++++++++
 mm/internal.h |  2 ++
 3 files changed, 54 insertions(+)

diff --git a/mm/fadvise.c b/mm/fadvise.c
index b63fe21416ff21..3cc85731233d1e 100644
--- a/mm/fadvise.c
+++ b/mm/fadvise.c
@@ -13,6 +13,7 @@
 #include <linux/fs.h>
 #include <linux/mm.h>
 #include <linux/pagemap.h>
+#include <linux/folio_batch.h>
 #include <linux/backing-dev.h>
 #include <linux/fadvise.h>
 #include <linux/writeback.h>
@@ -28,6 +29,42 @@
  * deactivate the pages and clear PG_Referenced.
  */
 
+/*
+ * Folios under writeback cannot be invalidated. Mark the unmapped ones
+ * dropbehind so that writeback completion drops them, as for RWF_DONTCACHE.
+ */
+static void fadvise_mark_dropbehind(struct address_space *mapping,
+				    pgoff_t start, pgoff_t end)
+{
+	loff_t isize = i_size_read(mapping->host);
+	struct folio_batch fbatch;
+	pgoff_t index = start;
+	unsigned int i;
+
+	folio_batch_init(&fbatch);
+	while (filemap_get_folios_tag(mapping, &index, end,
+				      PAGECACHE_TAG_WRITEBACK, &fbatch)) {
+		for (i = 0; i < folio_batch_count(&fbatch); i++) {
+			struct folio *folio = fbatch.folios[i];
+
+			/* Don't mark the EOF folio, appenders write it again */
+			if (folio->index < start ||
+			    folio_next_index(folio) - 1 > end ||
+			    folio_next_pos(folio) > isize)
+				continue;
+			if (folio_test_dropbehind(folio) ||
+			    !folio_trylock(folio))
+				continue;
+			if (folio->mapping == mapping && !folio_mapped(folio) &&
+			    folio_test_writeback(folio))
+				filemap_mark_dropbehind(mapping, folio);
+			folio_unlock(folio);
+		}
+		folio_batch_release(&fbatch);
+		cond_resched();
+	}
+}
+
 int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 {
 	struct inode *inode;
@@ -143,6 +180,11 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 		if (end_index >= start_index) {
 			unsigned long nr_failed = 0;
 
+			if (S_ISREG(inode->i_mode) &&
+			    (file->f_op->fop_flags & FOP_DONTCACHE))
+				fadvise_mark_dropbehind(mapping, start_index,
+							end_index);
+
 			/*
 			 * It's common to FADV_DONTNEED right after
 			 * the read or write that instantiates the
diff --git a/mm/filemap.c b/mm/filemap.c
index fc97c41ed98afe..0b99954a1f6e8e 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1655,6 +1655,16 @@ static bool filemap_clear_dropbehind(struct address_space *mapping,
 	return cleared;
 }
 
+void filemap_mark_dropbehind(struct address_space *mapping, struct folio *folio)
+{
+	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
+
+	xa_lock_irq(&mapping->i_pages);
+	if (!folio_test_dirty(folio))
+		folio_set_dropbehind(folio);
+	xa_unlock_irq(&mapping->i_pages);
+}
+
 /* A lookup without FGP_DONTCACHE keeps a clean folio cached */
 static void filemap_lookup_clear_dropbehind(struct address_space *mapping,
 					    struct folio *folio, fgf_t fgp_flags)
diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a96e..50d57ed212818b 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -626,6 +626,8 @@ static inline void hugetlb_folio_restore_rsv_on_unmap(struct vm_area_struct *vma
 #endif
 int folio_unmap_invalidate(struct address_space *mapping, struct folio *folio,
 			   gfp_t gfp);
+void filemap_mark_dropbehind(struct address_space *mapping,
+			     struct folio *folio);
 
 void page_cache_ra_order(struct readahead_control *, struct file_ra_state *);
 void force_page_cache_ra(struct readahead_control *, unsigned long nr);
-- 
2.53.1-Meta

