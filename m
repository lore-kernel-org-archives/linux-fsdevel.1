Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741907;
	b=mQOg31Ry58mpDjc/prz5Bog1FdXTBJk4g8PUX5JcS1LCOQH66M/7HDDUTZj9sy1l+iHi
	 4znpxnmQVhFuToDZXHOqqFVPcxzGiWZPDEQEvMC7MfGFCDqjomIjwt10gYx14aWTn6FoX
	 3RdDMLsZYuYBfXIsIbw5H6b67SdrrUEdEw4hpY1TQH71DcUmYNIKbbfIZDXlImuDFkMln
	 pMsScpXzFogJAjyW9pZg+gpXHNF0H+yWJI6ITnfIiXsgVKFafI4jsM5TOQQC1fdPJOVwr
	 WSoKaH8bUYbtgDJ4AvNQ+XanKmnGyjn13qeWzc0eo8xye4c7WjgtteTtI34oBMh3Gqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741907;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JTiYHggSgEL+YH3VkqekVDLGJtqBYBekjTCjr/SNxsM=;
	b=e89zn3Irnz9Dcdi8cUI2YpTuwf6wMMQ2GGMzC+lrYrRUlOZGUrdGuO4ATYTSijGyG3zz
	 ue2C2Kbs8rmxavXD8lo1+0WCl5B/GKBUAgXqNktfiKUXgvVIGhYUeoGmvmrNy2FqlD8Ym
	 rQMv2cd73mCQswpMzd+L3oFPdHAiw6ENwNvSbftGiFuB81iNhGZmxqX8liSBQcPeqspgp
	 XFowvkFFHzg0sETkfnLj2fH+PGkO6zkNR6WHgkBtT5YgnanZpAl6H59q+nJFs4CqlGs2T
	 G9EUBM+jtgCL+FZYa7sS10Ou6fhLK3+fvTRXWlnBB+ego8PB5AE0QmtLyK/kAZfRfWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUsJAZLV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9202C606A336;
	Tue,  8 Dec 2026 14:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUsJAZLV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029C21F0092B;
	Tue,  8 Dec 2026 14:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741907;
	bh=JTiYHggSgEL+YH3VkqekVDLGJtqBYBekjTCjr/SNxsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LUsJAZLV7CbWydJOpEiYtrVSfc+xVlmk2NVCpdd1EooIDTqlpAM6WfNs7ANuQW4Fx
	 9060ID7C5qoDZEEckM9eezPFdd7wr3vjvHIkk69v8+Z+XxjJ9lR6FSIvRiV/u+DDku
	 ASJpW14YTUnE73+k0fPpyLRYNyQKikjrUO8S79MrisxC9DRmr6Y7j2uDcWpyqjBmTe
	 Cz2BRAjNj892xVML1mWsrTMprCbmNlvuYkOYuZBqwu1UcXGRXiaBiGAWjBskRofoHp
	 655q/CPZWYQhoxWkCjZwgg5deqCBS7Licea8FWXmCIQ4JrMDWCkCHljCvWw8cJ8Y5E
	 8UNb/oaPc4eyQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:25 +0100
Subject: [PATCH v3 33/33] mm/hugetlb: resolve protnone faults without a
 uffd bit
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
Message-Id: <20261208-hugetlb_fixes_2-v3-33-c58829b0625c@kernel.org>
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
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3147; i=david@kernel.org;
 h=from:subject:message-id; bh=VG/N2rhVR81z4BKnqw1UuJxH062vrKfAihLGEsIkoco=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJKW+3Rc6cq0i4cR5m/edL1qvCj1Wa8lvWXNzqYJD+
 0fWYq17HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAExEn4GRYfMblwkxLL/vH5gz
 81aTwTMrN6uaHq8A7uRVzm1++2cIWTD8Zpt4ec087Sf39u8LnJIe37XjUUx4UMg2ptSogw2qE8T
 mcgEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

hugetlb_fault() only restores the protection of protnone entries that
have the uffd bit set, assuming that accessible VMAs cannot have other
protnone entries. If such an entry existed nevertheless, any access to
it would result in an endless fault loop.

We are not aware of a way to trigger this: paths that drop the uffd bit
(fork(), mremap(), unregistering) restore the protection, and
remove_migration_pte() only drops the uffd bit for writable migration
entries, which cannot be created from protnone entries.

Let's be defensive and make any protnone entry in an accessible VMA
accessible again, unless it is an RWP fault that has to be reported to
user space, like do_numa_page() does for small folios.

Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comments and description ]
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 55f72f852fbf1..89474df227a40 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6380,32 +6380,33 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 	}
 
 	/*
-	 * Protnone hugetlb PTEs with the uffd bit are used by
-	 * userfaultfd RWP for access tracking. Plain PROT_NONE (without the
-	 * marker) is not an RWP fault and is not expected on hugetlb (no
-	 * NUMA hinting), so let normal hugetlb fault handling proceed.
+	 * Protnone hugetlb PTEs with the uffd bit are used by userfaultfd RWP
+	 * for access tracking. Without the bit there is nothing to report, so
+	 * just make the PTE accessible.
 	 */
-	if (pte_protnone(vmf.orig_pte) && vma_is_accessible(vma) &&
-	    huge_pte_uffd(vmf.orig_pte)) {
+	if (pte_protnone(vmf.orig_pte) && vma_is_accessible(vma)) {
 		spinlock_t *ptl;
 		pte_t pte;
 
 		/* Sync: drop hugetlb locks before blocking in handle_userfault() */
-		if (userfaultfd_rwp(vma) && !userfaultfd_rwp_async(vma))
+		if (huge_pte_uffd(vmf.orig_pte) && userfaultfd_rwp(vma) &&
+		    !userfaultfd_rwp_async(vma))
 			return hugetlb_handle_userfault(&vmf, mapping, VM_UFFD_RWP);
 
 		ptl = huge_pte_lock(h, mm, vmf.pte);
 		pte = huge_ptep_get(mm, vmf.address, vmf.pte);
-		/*
-		 * TODO: fix all cases where uffd PTE bits remain in VMAs that
-		 * are no longer registered with uffd.
-		 */
-		if (pte_protnone(pte) && huge_pte_uffd(pte)) {
+		if (pte_same(pte, vmf.orig_pte)) {
 			unsigned int shift = huge_page_shift(h);
 
 			pte = huge_pte_modify(pte, vma->vm_page_prot);
 			pte = arch_make_huge_pte(pte, shift, vma->vm_flags);
-			/* huge_pte_modify() preserves _PAGE_UFFD; drop it on resolution */
+			/*
+			 * huge_pte_modify() preserves _PAGE_UFFD; drop it on
+			 * resolution.
+			 *
+			 * TODO: fix all cases where uffd PTE bits remain in VMAs
+			 * that are no longer registered with uffd.
+			 */
 			pte = huge_pte_clear_uffd(pte);
 			pte = pte_mkyoung(pte);
 			/*

-- 
2.56.1

