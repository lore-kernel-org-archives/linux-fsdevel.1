Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741450;
	b=BT8LRGscjslKsJrqq5iHfTIM3yMOlnPco5AgT0tM4kE5j+Kg07c4LnsfcD6qveyfg0S5
	 ncq7RAu8M3sksLj+JmRKLLZZgdq5EVXSYkQDR9mVCRfly/K/ik3Fwn9mfq+V8l6HQGhZw
	 PlOokf9WCtjTAqkpj6UcMbHuj7kl/QUbjSbtnT+74yaSEGxVX2QO6UTo8neURLTLncI64
	 f+fbR0DxkMc/JhHqqF50IKcQup//gqq/j2jfqyrYj8kZEEHtjcSc06pdf6XwdayIFVCnI
	 5AlO90avrF61/eR8izbAhCANssNAibfLeusLH5tCPbFhaEdy5JE62etlzENaQjqeTQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741450;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9RiW2GCn1Qu6e3FdgeLepTXBc2ezcRTL22pJkQHcXJo=;
	b=uKejrCB/98nMF0KaxNgzZJ2Kfv2EGQt8bS38RCyMonqdALG7GbIS839TI8Q/39Irrd0O
	 W/U35NtlEDFSEiXKwL4r1uwXcN3Svp2LBBktwanyROC1Y+38TjRJqAFcKCIfSq529983e
	 s1VAuFoCbUa8LQdIUvsBTUZB5zvS3bDLG7BG7+aZCgUMY5g2DIp/UU7VKG9z0fX2C73nI
	 7c6UKiil6q8hd5RNd22ghR0wfS9IdVz6uztneDb0a4EMaKte2bbNNerR/pxzphl7wVXuV
	 C6+PZGO8eL5I5tTxbchv/qgSJz5WMhsPEk3ifRodYM7l49cKfdLla3OVO0wWbodLLVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pz2hXuKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C9D606A32D;
	Tue,  8 Dec 2026 14:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pz2hXuKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D9B1F0092B;
	Tue,  8 Dec 2026 14:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741449;
	bh=9RiW2GCn1Qu6e3FdgeLepTXBc2ezcRTL22pJkQHcXJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pz2hXuKZMV/Hd/uIY07z0NKr+DNoZKlh9LTLQDd4rB1HMVEWkGEMlTlnKF+7Ma21J
	 iL3/4MrFPvtqUQkaLCzIbf0G0byiAN70JNWbV6OJ2+ag+YO5a7SHYG42rH/elhhWeF
	 F29GnRbZ4LWDF3aellvQdv86OkenRLcHzSlHyPrk7CguOk0ARUKaeckMb+1ENfL2FD
	 SsYLB8kq+TindEeHfS2npkFIz2h102irmrcDty9LuIobKQXt1Y+FKPbcJXBNz3FL5/
	 +PHwhKogn6bXsx1hW+Jvbbm9NNvDKOzoU/Hk2eFbqrLf3kwyaUSHzTSIoC4hQWRVuw
	 UN4zodEAzz/CQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:54 +0100
Subject: [PATCH v3 02/33] mm/hugetlb: restore the reservation if
 vma_needs_reservation() fails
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
Message-Id: <20261208-hugetlb_fixes_2-v3-2-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4310; i=david@kernel.org;
 h=from:subject:message-id; bh=hLnUVbGypYRam3eb/XnqvpM227ngVD5Tp2iuXjvV8dA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMVjM7Zeev4s6mdq05detb27rZNWZ0+NXxjp3+7pv
 Mxs56yMjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACZiVcHI8M0xy7fmz9FAI0V/
 Y3H2+8lqq8v+xm08eeTx30gbpey4Zob/TqqPjc6cvtPeaNvrFVAy8Zb67Adeq8T1zmrNbXlU3KP
 NDgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When we fault in a folio in a shared hugetlb mapping at an index that is
not reserved yet, for example because the mapping was created with
MAP_NORESERVE, alloc_hugetlb_folio() is responsible for performing the
hugetlb reservation for the folio's index in the reserve map.

If something goes wrong before adding the folio to the page cache,
restore_reserve_on_error() will call vma_needs_reservation(), which can
fail to allocate a file_region in corner cases.

In that case, we will leave the reserve map unchanged and free the folio
without HPG_restore_reserve. Consequently, nothing backs the reservation.
The same happens on a min_size= mount if alloc_hugetlb_folio() took the
reservation from the subpool minimum: the folio then has
HPG_restore_reserve, but we clear it when vma_needs_reservation() fails.

When we later try again to allocate+populate the page cache, we will
consume the reservation for that index in the reserve map, although we
never accounted for a reservation. This will underflow resv_huge_pages
and the subpool usage.

Reproduced both cases with fault-injection, failing the file_region
allocation in restore_reserve_on_error() when the first UFFDIO_COPY
attempt into a MAP_SHARED|MAP_NORESERVE mapping fails:

(1) memfd, after the retry:

	HugePages_Rsvd: 0 -> 18446744073709551615

(2) hugetlbfs mount with min_size=, after unmounting:

	HugePages_Rsvd: 0 -> 18446744073709551615

Let's fix it by setting or keeping HPG_restore_reserve for folios in
shared mappings in this unlikely error case, such that free_huge_folio()
will restore the reservation.

Restructure the code to make it at least a little bit easier to
understand.

This has low urgency, as the file_region allocation is very unlikely to
fail.

Fixes: 846be08578ed ("mm/hugetlb: expand restore_reserve_on_error functionality")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index f46c85fc0cd0b..bf2265bc6eb71 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -2730,21 +2730,27 @@ void restore_reserve_on_error(struct hstate *h, struct vm_area_struct *vma,
 {
 	long rc = vma_needs_reservation(h, vma, address);
 
-	if (folio_test_hugetlb_restore_reserve(folio)) {
-		if (unlikely(rc < 0))
-			/*
-			 * Rare out of memory condition in reserve map
-			 * manipulation.  Clear hugetlb_restore_reserve so
-			 * that global reserve count will not be incremented
-			 * by free_huge_folio.  This will make it appear
-			 * as though the reservation for this folio was
-			 * consumed.  This may prevent the task from
-			 * faulting in the folio at a later time.  This
-			 * is better than inconsistent global huge page
-			 * accounting of reserve counts.
-			 */
+	if (unlikely(rc < 0)) {
+		/*
+		 * Rare out of memory condition in reserve map manipulation.
+		 *
+		 * In shared mappings, the reserve map has the reservation for
+		 * this index, so let folio freeing code restore it.
+		 *
+		 * Otherwise, don't restore the reservation, making it appear
+		 * as though it was consumed. This may prevent the task from
+		 * faulting in the folio at a later time, but is better than
+		 * inconsistent global huge page accounting of reserve counts.
+		 */
+		if (vma->vm_flags & VM_MAYSHARE)
+			folio_set_hugetlb_restore_reserve(folio);
+		else
 			folio_clear_hugetlb_restore_reserve(folio);
-		else if (rc)
+		return;
+	}
+
+	if (folio_test_hugetlb_restore_reserve(folio)) {
+		if (rc)
 			(void)vma_add_reservation(h, vma, address);
 		else
 			vma_end_reservation(h, vma, address);
@@ -2769,11 +2775,6 @@ void restore_reserve_on_error(struct hstate *h, struct vm_area_struct *vma,
 				 * on a subsequent allocation.
 				 */
 				folio_set_hugetlb_restore_reserve(folio);
-		} else if (rc < 0) {
-			/*
-			 * Region cache allocation can fail even if an entry exists.
-			 * Leave the flag and reserve map unchanged.
-			 */
 		} else {
 			/*
 			 * No reservation present, do nothing

-- 
2.56.1

