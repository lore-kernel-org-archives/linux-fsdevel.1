Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741646;
	b=Oz5uQwePPSfrERbTknLyiru/bBLOTqX8SJj7LsWzMZCKbOAxkoIhYQmTw7lViUftC6og
	 1xzebdqP72zRKUajU1Q+8iY9MYPcXG/kp6+lOI2ehPW0tNj6bbB6ulAUs9PGEyaxwkDuc
	 Fn7CYBU11if9Z9gHxmj0dPX9ZchM1v7hgE6JJp58HEl9Y4eU1cHdhwyobhqX6BBpLsU0p
	 FFU8V/L+EjleZMfxGjxZvjpRwimZF8W5wVVaxjGQ4gqSQ7fk8RcbuIrkirAsjKMQoBISb
	 Xzog3UFO0bKpVHJanvM6qLrwBMtgu2FWkori5XrtMBc2ucjcWYOjTqF0xtRZISnznbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741646;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MYpmnMLgf9hzFBXLZPmoM5eVJFj8eM2HlRVsYpHNYcw=;
	b=j/dM0WKPZeGjPJM1uvXhmptyEsL2a1vkk8VPqLxOywotfX3crfvnWFRZ2FCpm6xeVU7f
	 kLJdvD7ST2YO7zLCSXipYhulA354n1v9R6rWTJpXFfQpYe1sIDwkOZC8v3Co+a/rm2tfI
	 QJY7TX1H6mmL622CFlUfZYeLx9uw1i8IZavJwRPeS9ChxE3KdbOLPBCqnYdQv2PNAT7jx
	 Qc9U4BTq6an7biqStAFA530rQK9EScx4x35GxQriLQd45QfWRleUSX6l69pAyRca6tclc
	 hKjSPHjOyDO263GEt/TBTAvgshn8Yiu+D0HY9bo24lcMHjIisirM9XfkuMJnkbGv88Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0DZ+geb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAD5606A680;
	Tue,  8 Dec 2026 14:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0DZ+geb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5B71F0092B;
	Tue,  8 Dec 2026 14:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741646;
	bh=MYpmnMLgf9hzFBXLZPmoM5eVJFj8eM2HlRVsYpHNYcw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=o0DZ+gebPceZIYOCqMviPD2dh8KmTSK2WzEPOXFmJ9dw1PMw0zrJGxcQFvZCjr2BT
	 NFpzmirUy7O67+rh8CEQ9uD9C0zMvE9MJjI0AAxkoH+5wSg9uAX3oOs7sQD6A81j5B
	 biT3erI1TO0BPU1AWRsGswQr3XnsjqCuqYsrkwBw3EA00682WMQbHJ6aBis8x6NyeW
	 K5Kr9RmU7ZqPjm7NWjhlJ5Mi4klKfs0Fq/KnMMLe3jwJtmMvH4uNhyKHTL8O3mGKpS
	 yet4I+VlhN4bZWS7MI1eRlET+YocOaKf09QgdjrpxNoTw7ddtpVLp+rFkNQR2d3RT7
	 BOOL1GbL85/sg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:07 +0100
Subject: [PATCH v3 15/33] hugetlbfs: fix deadlock between hole punching and
 memory failure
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
Message-Id: <20261208-hugetlb_fixes_2-v3-15-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5223; i=david@kernel.org;
 h=from:subject:message-id; bh=QGJ/m50PA4CvI7H9S5sHmNUbvZzurq52VxKtbpztqnA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCUmBh+ZdGyiDW/PErXvVyYwlYeI/p62uvA0R3K4z
 T6dpbH6HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEykMJjhv8ffuE+xE2XfKMXV
 PJ7KZ73L+BrLT5XAW3kCNtl1R7hzLjD84Y3dPsNphqKifFb4tl7R/9Kq1zpWS69VMOjREMtMXbu
 SFQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

Punching a hole that isn't aligned to the huge page size can deadlock
against memory_failure() on a mapped folio at the edge of the hole.

hugetlbfs_punch_hole() locks and zeroes the partial folios with
i_mmap_rwsem held for write, following the hugetlbfs locking order
documented in mm/rmap.c: i_mmap_rwsem before the folio lock.

However, try_memory_failure_hugetlb() locks the folio first, and then
collects the processes to kill under i_mmap_rwsem:

    hugetlbfs_punch_hole()              try_memory_failure_hugetlb()
    ======================              ============================
    i_mmap_lock_write()
                                        folio_lock()
    hugetlbfs_zero_partial_page()       hwpoison_user_mappings()
      filemap_lock_hugetlb_folio()        collect_procs_file()
        waits for the folio lock            i_mmap_lock_read()
                                              waits for the writer

In fact, the documentation is outdated: hugetlbfs_punch_hole() is the
*only* one that still takes i_mmap_rwsem before the folio lock. All
other scenarios always take the folio lock before the i_mmap_rwsem.

Only memory failure can deadlock with the hole punch:

* truncation and hole punching of full folios are serialized against it
  through the inode lock
* unmap_ref_private() holds the lock of an anon folio, not of a page
  cache folio that the hole punch zeroes
* migration only tries to take the i_mmap_rwsem.

There is no need to zero the partial folios under i_mmap_rwsem. The lock
only protects the VMA tree and PMD table sharing, nothing about zeroing;
the inode lock and the folio lock are sufficient.

Let's fix it by only holding i_mmap_rwsem while unmapping the full
folios of the hole.

Update the documented locking order in mm/rmap.c and the function
comment above hugetlb_folio_mapping_lock_write().
hugetlb_folio_mapping_lock_write() could now take the lock
unconditionally, but we leave that for a separate change.

The order of the folio lock and i_mmap_rwsem now matches the one for
other folios, which is nice.

This has low urgency, as the race shouldn't really happen all that often
in practice (never seen).

Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comment and description ]
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 6 ++----
 mm/hugetlb.c         | 3 +--
 mm/rmap.c            | 4 ++--
 3 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index dd0cc0384a181..4290e88f23c5b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -689,8 +689,6 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 		return -EPERM;
 	}
 
-	i_mmap_lock_write(mapping);
-
 	/* If range starts before first full page, zero partial page. */
 	if (offset < hole_start)
 		hugetlbfs_zero_partial_page(h, mapping,
@@ -698,10 +696,12 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 
 	/* Unmap users of full pages in the hole. */
 	if (hole_end > hole_start) {
+		i_mmap_lock_write(mapping);
 		if (mapping_mapped(mapping))
 			hugetlb_vmdelete_list(mapping,
 					      hole_start >> PAGE_SHIFT,
 					      hole_end >> PAGE_SHIFT, 0);
+		i_mmap_unlock_write(mapping);
 	}
 
 	/* If range extends beyond last full page, zero partial page. */
@@ -709,8 +709,6 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 		hugetlbfs_zero_partial_page(h, mapping,
 				hole_end, offset + len);
 
-	i_mmap_unlock_write(mapping);
-
 	/* Remove full pages from the file. */
 	if (hole_end > hole_start)
 		remove_inode_hugepages(inode, hole_start, hole_end);
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index c3478c4d3eccd..c0421ae622d55 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1883,8 +1883,7 @@ void init_new_hugetlb_folio(struct folio *folio)
  * Find and lock address space (mapping) in write mode.
  *
  * Upon entry, the folio is locked which means that folio_mapping() is
- * stable.  Due to locking order, we can only trylock_write.  If we can
- * not get the lock, simply return NULL to caller.
+ * stable. If we cannot get the lock immediately, we simply return NULL.
  */
 struct address_space *hugetlb_folio_mapping_lock_write(struct folio *folio)
 {
diff --git a/mm/rmap.c b/mm/rmap.c
index fe354fa6cc43a..f35b671d26514 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -49,8 +49,8 @@
  *   hugetlb_fault_mutex (hugetlbfs specific page fault mutex)
  *     vma_lock (hugetlb specific lock for pmd_sharing)
  *       mapping->invalidate_lock (when allocating page cache folios)
- *         mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
- *           folio_lock
+ *         folio_lock
+ *           mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
  */
 
 #include <linux/mm.h>

-- 
2.56.1

