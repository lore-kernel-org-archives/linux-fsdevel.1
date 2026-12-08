Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741434;
	b=1qR/AM7eKhKUNGVS/GEaf8IzpTxtHPf8Ru8vp/oWOYQawbcdEFipIFwYiMbjDW1OwkYo
	 HRAH5Rr6vRySg4GkPNWm73vwN2NUV0ES5xabCIdpyLWZbWkIRT96XhapxaO/GHcAvyXy+
	 fXggTJTyiZhp+v3wNRhKlzOdJDKSBP/ArkHD+rwbMQMKBKx6sZA0UeJpJqQIuJuIotW1r
	 44cOAys3Au2XJfWfx6KHlS0+ieGvlwjR78F7R4ZwS1G5j1RP6pQJK/kozIRnk5QWuR0OO
	 KhnPk8FREFEKzd5HgIw8CfAeFYhT8RXEkU/+ntztv1VIfTaqpH/wV2FXSJjJbdgU1jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741434;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tMygRg7/JPkpNJXB9KOMXZMvIN62qnxw+kFtQ5ufuo4=;
	b=2rhR97mt3Tr8PrGshNtJdukjduZK116faphArNingVUMTNwTqgVZ/CF3zpyHVQrhqEIC
	 G40w/fFFwhzY5KWTbWVAamRBARjCdPrTXN55w7q0B01tP6iiDL+W8m8l9wMPz2a/fq85x
	 zmEwosnk6uQKTqkhCKNpNueOikT3a6kfiEj9+vqXpcElzQ22OAB0p2QVOBIz30NlAQ+0e
	 5T4s6zbItwbziUqlRRe0fjpDpRBnbpDWYUenBBam/20zQgMYwLdvtInoB7UH67UphGSO3
	 W609xPL+yBL81rVg0tPyNf/HJLM/FCy4+BEXxcGcPZJ5cYHAfz0HuTDx/aBNJdXFtFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqJzUfVB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9814606A31D;
	Tue,  8 Dec 2026 14:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqJzUfVB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92DAA1F0092B;
	Tue,  8 Dec 2026 14:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741434;
	bh=tMygRg7/JPkpNJXB9KOMXZMvIN62qnxw+kFtQ5ufuo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oqJzUfVBihKPaz4aEYTSn1NsyJLjCFwM2hM9/qORRGKKSPf3I0u3n8O0FiVjIneE1
	 JwxkIiXMoKeRZMF7is4IRHDCotX0ZS/EcAh0wapXx2U7+V0eE9bl/wz9oDgVBGj5Ss
	 ISaZtQKBfWKww12qCEix3062plxbXZNqH33wyqkl9pS1sV/W/7xLmi0RT8s+Cfd0/b
	 3NcaT7qGg07hAUElX8PB7TwrxHHKGBYZ484mLZQ1Y4q5vitNxOx3IVEmXwzVQhHwke
	 TxXd4unrpioVhnOdNPpF7s5UHxc+ESir0SBvrIGWu3hsjaeB10FwX3H/UhEPymj0ND
	 ERH0s6jLia5PA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:53 +0100
Subject: [PATCH v3 01/33] mm/hugetlb: charge the copy made at fork to the
 parent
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
Message-Id: <20261208-hugetlb_fixes_2-v3-1-c58829b0625c@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3280; i=david@kernel.org;
 h=from:subject:message-id; bh=+7rHZt5Lp/kATTqgAUeZmPufIa5ERVyde6DjI+MDFQg=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMX35at8fjNTiXma8LQ5s/1vrRJJy5jOlqXl+etTX
 09SxuKmjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACay7B7DXzH73Qbel3OdmMSb
 jzUf5BE/s1mI50Zn/7892iJNrSrqmgz/0xl+KHFMn7JRlPVL2+WvJrJRN3csNNHMMGOS9GG2vVz
 HCwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When copying page tables during fork(), the child is not yet assigned to
the right memcg. When copying possibly pinned anon hugetlb folios, we
must charge them to the parent's memcg, otherwise we can end up
allocating more hugetlb folios than allowed.

Let's fix it by charging the copy to the parent's mm, like we do when
copying small folios in copy_present_page(), introducing a new helper
function alloc_hugetlb_folio_for_fork().

This is a hotfix for v7.4.

Fixes: c2deb1356d82 ("mm/hugetlb: charge folios to the target mm's memcg")
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Michal Hocko <mhocko@suse.com>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Tested-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Acked-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index d0e66fb306221..f46c85fc0cd0b 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3103,8 +3103,9 @@ typedef enum {
  * allocation).  New call sites should (probably) never set it to true!!
  * When it's set, the allocation will bypass all vma level reservations.
  */
-struct folio *alloc_hugetlb_folio(struct vm_area_struct *vma,
-				    unsigned long addr, bool cow_from_owner)
+static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
+		unsigned long addr, bool cow_from_owner,
+		struct mm_struct *memcg_mm)
 {
 	struct hugepage_subpool *spool = subpool_vma(vma);
 	struct hstate *h = hstate_vma(vma);
@@ -3187,7 +3188,7 @@ struct folio *alloc_hugetlb_folio(struct vm_area_struct *vma,
 		.nodemask = nodemask,
 	};
 
-	folio = hugetlb_alloc_folio(h, &mpoli, vma->vm_mm, alloc_flags);
+	folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
 
 	mpol_cond_put(mpol);
 
@@ -3249,6 +3250,23 @@ struct folio *alloc_hugetlb_folio(struct vm_area_struct *vma,
 	return ERR_PTR(ret);
 }
 
+struct folio *alloc_hugetlb_folio(struct vm_area_struct *vma,
+		unsigned long addr, bool cow_from_owner)
+{
+	return __alloc_hugetlb_folio(vma, addr, cow_from_owner, vma->vm_mm);
+}
+
+/*
+ * Allocate a folio for a copy in the child VMA during fork(), charged to the
+ * parent's mm: the child is not in its memory cgroup yet.
+ */
+static struct folio *alloc_hugetlb_folio_for_fork(struct vm_area_struct *dst_vma,
+		unsigned long addr, struct mm_struct *src_mm)
+{
+	return __alloc_hugetlb_folio(dst_vma, addr, /* cow_from_owner = */ false,
+				     src_mm);
+}
+
 static __init void *alloc_bootmem(struct hstate *h, int nid, bool node_exact)
 {
 	if (hugetlb_early_cma(h))
@@ -5110,7 +5128,7 @@ int copy_hugetlb_page_range(struct mm_struct *dst, struct mm_struct *src,
 				spin_unlock(src_ptl);
 				spin_unlock(dst_ptl);
 				/* Do not use reserve as it's private owned */
-				new_folio = alloc_hugetlb_folio(dst_vma, addr, false);
+				new_folio = alloc_hugetlb_folio_for_fork(dst_vma, addr, src);
 				if (IS_ERR(new_folio)) {
 					folio_put(pte_folio);
 					ret = PTR_ERR(new_folio);

-- 
2.56.1

