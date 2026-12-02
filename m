Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221566;
	b=2Hyrt893XpBuuwplioHqpvYa+CCqhI/tRBAmkTU/zKOrbVsxFHGEXeM7XFwah+/qjgFQ
	 2pV10IadWHXo1ND5CZ0FIPv869VGwaC4r96lPkugrXGe45eTzFyTwB/grgskCzCWmQOnV
	 EAUo842K1yyIrVWYiQ+RFanY4Iu+AwjCzjx0LoN1WJm81GtM/OKCnbia6BpXm29aUZKC1
	 CqDOzbK+Ts4f3QbeBVqIfFCA4rht2/uPhxNxdtG9eM+7QFOiHIDDej3WD8W3Jt0VT67Vz
	 0s7IVim5M52KRmotXTc4rt3Ws0feyXnPVIEStKCEjPOOC/g5ZeuZ8Hn8/gYS4fMUt8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221566;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RMtAeSZveH3VHgQ53RF0HVq4dIpkaNpN9R8OsxG7l1k=;
	b=YXYCMmNzBoCkTEA4xuD5j2OGlJs2IKHfaDdtjkTIhXGz0OQ3G3c8Iu/z3wo68N324rEj
	 6H0ZEV4vz7xH4WKQmNglhwyqF/OGN0rPy3xgHjtOVm3/DMPtCMDVbAbxPMAZbliiHGj+d
	 Ar25A0FABlZcswV0D5M2pqym79gNEan7fg8C3GS1l3TLOkxjC+R4XnUTJnjryEYiKxc/L
	 zQmESEqwioAuEmkeHpksZXeG2/36llaxYPgK2hByocvZHd1ibwkk7sS6rZuyU2UeL+slu
	 gB/7noxdUA81NM0Df+oOAdDqFB3mjtP9qKNtm4RG9xn6agEBEExbIcj2fIE1usFxB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FqM7fi1U;
	arc=none smtp.remote-ip=95.215.58.58
Received: from mta1.migadu.com (out-58.mta1.migadu.com [95.215.58.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96039606A32E
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 14:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96039606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FqM7fi1U
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fCz9fDr406n0L0HmvdRPjZRliaEX2AZFk4mpornjfO0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221563; v=1; x=1796826363;
 b=FqM7fi1UQyn/4wg2uDr1L9TujXi0E4Hf5n4x5AHvX1rSIVVI5Ydov/tR3QNG/F7gdGcw/ARh
 47LI4isXaiLOoFTOAYJsYU2KKuqxipW7zRukVGVtT7/NjtoQIYXNCSeEXuYSuz/iRwqG5gb+dGm
 gn4wYIZ7qxfcpG+pyMqW+DmE=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 405b6214515c38cb;
	Wed, 02 Dec 2026 14:25:54 +0000
X-Mizu-Trace-ID: 405b6214515c38cb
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
Subject: [PATCH 4/4] mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED
Date: Wed,  2 Dec 2026 06:24:39 -0800
Message-ID: <20261202142513.2951661-5-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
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
of it completes, so on XFS DONTNEED right after writing a new 256 MiB
file left all of it cached. Syncing first avoids this but blocks the
caller, and RWF_DONTCACHE does not help writers using a shared mapping.

Mark the unmapped dirty folios in the range dropbehind before starting
writeback, and the unmapped writeback folios after it, so that writeback
completion drops them as it does for RWF_DONTCACHE writes. Marking the
dirty ones before submission lets their writeback complete in task
context, where they can be dropped. Folios that were already under
writeback and complete in interrupt context stay cached.

Skip the folio extending past EOF, which an appender calling DONTNEED
after each write would otherwise have to read back. Only do this for
regular files on filesystems that support RWF_DONTCACHE: those are
prepared to drop folios at writeback completion, and unlike block
devices, regular files rarely dirty an unmapped folio without its lock,
which would race with the WB_DONTCACHE_DIRTY accounting.

On XFS and ext4, new files and overwrites, written with write() or
through a shared mapping, were then dropped within a second, apart from
the EOF folio; before, most stayed cached.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/fadvise.c        | 60 +++++++++++++++++++++++++++++++++++++++++----
 mm/internal.h       |  1 +
 mm/page-writeback.c | 23 +++++++++++++++++
 3 files changed, 79 insertions(+), 5 deletions(-)

diff --git a/mm/fadvise.c b/mm/fadvise.c
index b63fe21416ff21..6e7b86f072fe84 100644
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
@@ -28,6 +29,43 @@
  * deactivate the pages and clear PG_Referenced.
  */
 
+/*
+ * Folios under writeback cannot be invalidated. Mark the unmapped dirty and
+ * writeback ones dropbehind so that writeback completion drops them, as for
+ * RWF_DONTCACHE writes. Only filesystems that support those can do that.
+ */
+static void fadvise_mark_dropbehind(struct address_space *mapping,
+		pgoff_t start, pgoff_t end, xa_mark_t tag)
+{
+	loff_t isize = i_size_read(mapping->host);
+	struct folio_batch fbatch;
+	pgoff_t index = start;
+	unsigned int i;
+
+	folio_batch_init(&fbatch);
+	while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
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
+			    (folio_test_dirty(folio) ||
+			     folio_test_writeback(folio)))
+				folio_mark_dropbehind(folio);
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
@@ -37,6 +75,7 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 	pgoff_t start_index;
 	pgoff_t end_index;
 	unsigned long nrpages;
+	bool dropbehind;
 
 	inode = file_inode(file);
 	if (S_ISFIFO(inode->i_mode))
@@ -111,8 +150,6 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 		spin_unlock(&file->f_lock);
 		break;
 	case POSIX_FADV_DONTNEED:
-		filemap_flush_range(mapping, offset, endbyte);
-
 		/*
 		 * First and last FULL page! Partial pages are deliberately
 		 * preserved on the expectation that it is better to preserve
@@ -135,14 +172,27 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 			 * file cache which is not what was asked.
 			 */
 			if (end_index == 0)
-				break;
-
-			end_index--;
+				start_index = 1;
+			else
+				end_index--;
 		}
 
+		dropbehind = end_index >= start_index &&
+			     S_ISREG(inode->i_mode) &&
+			     (file->f_op->fop_flags & FOP_DONTCACHE);
+		if (dropbehind)
+			fadvise_mark_dropbehind(mapping, start_index, end_index,
+						PAGECACHE_TAG_DIRTY);
+
+		filemap_flush_range(mapping, offset, endbyte);
+
 		if (end_index >= start_index) {
 			unsigned long nr_failed = 0;
 
+			if (dropbehind)
+				fadvise_mark_dropbehind(mapping, start_index,
+						end_index, PAGECACHE_TAG_WRITEBACK);
+
 			/*
 			 * It's common to FADV_DONTNEED right after
 			 * the read or write that instantiates the
diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a96e..7a64b5c27f3064 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -626,6 +626,7 @@ static inline void hugetlb_folio_restore_rsv_on_unmap(struct vm_area_struct *vma
 #endif
 int folio_unmap_invalidate(struct address_space *mapping, struct folio *folio,
 			   gfp_t gfp);
+void folio_mark_dropbehind(struct folio *folio);
 
 void page_cache_ra_order(struct readahead_control *, struct file_ra_state *);
 void force_page_cache_ra(struct readahead_control *, unsigned long nr);
diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 5939f781fc5402..13f4408f068d5e 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -2654,6 +2654,29 @@ void folio_account_cleaned(struct folio *folio, struct bdi_writeback *wb)
 	task_io_account_cancelled_write(nr * PAGE_SIZE);
 }
 
+/*
+ * Mark a locked page cache folio dropbehind, and account it in
+ * WB_DONTCACHE_DIRTY if it is dirty.
+ */
+void folio_mark_dropbehind(struct folio *folio)
+{
+	struct address_space *mapping = folio->mapping;
+	struct inode *inode = mapping->host;
+	struct wb_lock_cookie cookie = {};
+	struct bdi_writeback *wb;
+
+	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
+
+	if (folio_test_dropbehind(folio))
+		return;
+
+	wb = unlocked_inode_to_wb_begin(inode, &cookie);
+	folio_set_dropbehind(folio);
+	if (folio_test_dirty(folio) && mapping_can_writeback(mapping))
+		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, folio_nr_pages(folio));
+	unlocked_inode_to_wb_end(inode, &cookie);
+}
+
 /*
  * Mark the folio dirty, and set it dirty in the page cache.
  *
-- 
2.53.1-Meta

