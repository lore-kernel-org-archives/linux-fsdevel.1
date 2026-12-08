Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741763;
	b=KbYDWNVaCPVBXm8C8MCUSvUHmbT8Gge1gP5/leAjryKCIDSwxVhJHl5RmWbYJg2GvNWT
	 QT8Q3r8FomV2vsiyp0XVXytb1lz0jqQaVaHjSRprovUKwWyAKIl3LaS4tPaOyCpe3uhFw
	 ZrzU3L38CmBfB1e1dqICe/6j0gtVHRunYMHdGaxzrYVw26hgY0xdus9o9kshxHSG8WcQH
	 Qv36ZgNz0t78EwQaMt7wM2eh1YObC5b38M3pajysa1h9EyQ9pqY9hvCCXf4ea3laHEo0b
	 7mL0bZnvHTa3AXtG5bYC4fJwqRo1j+Fn2R/lSGMWZ1b8sAGSvXOt9ZE307auHwJ7oOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741763;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aQWdStBx7+5kw3bys6YGHH0KiNdLtjF14BQiYcLDgog=;
	b=35zotzkyfn9Hj0kAQNet6oXk6pTs+iaDYHWw88lNdAgq9eGhT8Rc/PgqolJhWLbyeYXD
	 f/3ODvrfGSVqYCFKd/Z22inat8/7KqyR8pI+TPnQFykRLv5FEoSPjcraimMoUOUn+zU8Y
	 +uc7Ur6tZPRfleSo8YC25w64iU6pSKrTsSOASCzoxqqjg5oJrEgZdzffMURbC7KA9TUKA
	 k9YAmesgI7IRFU0gxfXSDA1THM/wYGHZ3cgBVmenwDSNu6zANA2a/1uPkIoFHjaD7u0dC
	 ODKJfiM93rTYsoo0jH5CxAZ+uDMJf5bTYNM5+1X2SfD7ghkDxxIFXkmZUOtjwObgcqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uhyxu9wc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C3E606A32F;
	Tue,  8 Dec 2026 14:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uhyxu9wc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B36F1F0092B;
	Tue,  8 Dec 2026 14:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741763;
	bh=aQWdStBx7+5kw3bys6YGHH0KiNdLtjF14BQiYcLDgog=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Uhyxu9wcfq+yLDTCJWXhfneIW6X2ryMgoH2HlT8DEqcAfTEcBc8CtgFtiCLTjVqOT
	 KS14ZZ6Nn1Thr2/D0hG+zbmeIlPGqcYGlPipdymF+LpHB0b6doaLLX1UCADybA9bbv
	 p9GyQNaB6TkxDCmW9RH9epGs7j1GQXR+ALZBEBy5p5fMsqIhoEQNOJx6ivVEoNGs16
	 G4XlDKYENBB3m+1pdSJAK1nO49yGADw+HN8cjrTGYL3gyuPEs6f50BKDc2PFZ1WkSV
	 iyVeZNwHZR5Hd2gYdBjQYthF+hlsEAObmaVX94TZVY0+f1UnsJ8ljrSr6MqJLWr6Xu
	 gMoKSBTbEnhqA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:15 +0100
Subject: [PATCH v3 23/33] mm/rmap: don't fail unmapping hugetlb folios from
 private VMAs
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
Message-Id: <20261208-hugetlb_fixes_2-v3-23-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2432; i=david@kernel.org;
 h=from:subject:message-id; bh=9eSd0C80Yu3DjcM2WjwI4j8qizvppPmmlQfa1aN4gFk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCUTj5zLjTec+uqlg+mj++vW8q1xL5uoHLax98vMQ
 7W2W7dO6yhlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAigZkMfwWWC97XWvdH0qqv
 7/7fUwyrL+aJS2bFqn7Oji//phoS9I/hv4/1Da7ps0+JKV+UvmjhcYmhylCos+3H5g8fssIlQnw
 b+QA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Before unmapping a hugetlb page cache folio, try_to_migrate_one() and
try_to_unmap_poisoned_hugetlb_one() try to unshare the PMD table, which
requires the hugetlb VMA lock in write mode.

As we already hold the i_mmap_rwsem, we can only trylock it, and give up
if that fails.

Since private hugetlb VMAs have a VMA lock as well, the trylock can also
fail on private VMAs, for example while another thread is faulting in
that VMA. PMD table sharing does not apply in private VMAs, so there is
nothing to unshare and we fail for no reason: migration fails more
often, and memory failure might leave a poisoned folio mapped.

Let's fix it by only taking the VMA lock and trying to unshare if PMD
tables can be shared.

Fortunately, we can drop the anon folio checks now.

This has low urgency, as it requires racing with, for example, a page
fault in the private VMA, and migration is usually retried.

Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
Cc: stable@vger.kernel.org
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/rmap.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/rmap.c b/mm/rmap.c
index f35b671d26514..fc5f86960e53b 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2049,7 +2049,7 @@ static bool try_to_unmap_poisoned_hugetlb_one(struct folio *folio,
 	 * acquiring vma_lock BEFORE i_mmap_rwsem. We can only try lock here and
 	 * fail if unsuccessful.
 	 */
-	if (!folio_test_anon(folio)) {
+	if (__vma_shareable_lock(vma)) {
 		struct mmu_gather tlb;
 
 		VM_WARN_ON_ONCE(!(flags & TTU_RMAP_LOCKED));
@@ -2580,8 +2580,6 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 				 PageAnonExclusive(subpage);
 
 		if (folio_test_hugetlb(folio)) {
-			bool anon = folio_test_anon(folio);
-
 			/*
 			 * huge_pmd_unshare may unmap an entire PMD page.
 			 * There is no way of knowing exactly which PMDs may
@@ -2601,7 +2599,7 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 			 * i_mmap_rwsem.  We can only try lock here and
 			 * fail if unsuccessful.
 			 */
-			if (!anon) {
+			if (__vma_shareable_lock(vma)) {
 				struct mmu_gather tlb;
 
 				VM_BUG_ON(!(flags & TTU_RMAP_LOCKED));

-- 
2.56.1

