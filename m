Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741512;
	b=FVTtZVt4ZDPGpJIAskCoJC2Ll9eUf+a58+mbK3O2Fppl+XE3SB3vHfE9FC58jT7poWZ3
	 ogsfe2XGjbnsftEEyEjH4tkUd+kZBTSML8e0G2edgKOyMCy3R65AAOOsX7wewcCEJWE6W
	 63slQSzbQD6TgnirhFUQ9uaPOYkhiVEotcVrhCAd0Xdgi5ubJFmDvnR13RyEZjKyV9Sfu
	 4s6mQWLjsqGymA5+IT2Fc4nnkJQttimO+/TUFwKu39BbvgfM/nXkjU4UBW+Mj7WnR/Uiu
	 FiGwZsIc9MOWeiCIek26qQB9uJCNsUHEI9RjTYymWDSnVpLy1UhHMf8v93YA/hCIjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741512;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CS2RdsROlz/i4zxsxjQ3+soyHd4JevX7poiGmFqu0XE=;
	b=tE28zb9Zag5rWqqHcaP4oGNDRQcr9gYcT2CFAXnvwUqeu2xxDlCwt93rzjgvstuih6Jq
	 8s6m/bytcYl2vBGwBbuys8AoXgGjnAPTNXkl5sNWnsKvtbo5DMD4L/VKAzg7lIfTYUtb9
	 JodIoa3D7YD+PYhX1Ky8kmv5TmKEkGSORGq0H4uR7B5FDNAAEfRsFedRTQdnXezbDSkKe
	 dGoaa12Gvo4iLsv+wSRJnOE2A0XX/xskZebiV6ZJOz5RDi+/D3JxYHTNoVTlTofUdO/sb
	 pqzpGzyHGHaCeC721nt9FetRjVuWrpvaPX+o7PjLuV7A/Ar+QJVZ8ToB+YdXYfgBdoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrBSximR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071F8606A32F;
	Tue,  8 Dec 2026 14:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrBSximR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C691D1F00936;
	Tue,  8 Dec 2026 14:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741511;
	bh=CS2RdsROlz/i4zxsxjQ3+soyHd4JevX7poiGmFqu0XE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QrBSximRDTGSqxiV509HgVDh7zidaizyE3UthZosgxlXYV2BGHgtXbhWnEL79qVSn
	 6JJxvfMdSaWQ/EVhfBWo95w4PlqM36EmedrzHcmBjQqVZEYOR7MBm9aUWRAxQAc+IW
	 nxyBPDLlu1Fqcpasin536TmN348npjwljB4/4BPhGeKJRfEZYy/guosFTYOaTzlgqt
	 b4Gk1s6RIrjqqFO88mMEQZNRvQlgaJYGKRdaLtEqroHBjj2ZQQzTddRq/lrriAVHfX
	 Of4xZb7YDLk5x6mEwzEtuIHiOiwq6ZeqJlKQhC1d1c/CxIIkep1M7ymCif20wtmaYH
	 yZZkV0efVmAGA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:58 +0100
Subject: [PATCH v3 06/33] mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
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
Message-Id: <20261208-hugetlb_fixes_2-v3-6-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3161; i=david@kernel.org;
 h=from:subject:message-id; bh=DDSBv/hBPRIzDrbcJi6KBLo54hA+icos1+Upn3fnuXI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMWFD1+JLZLzePV30d9NCTuTZ9VP7uI+U//lu4Rqy
 qxF1ttmdpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCR/lJGhj0XpHjV9LaoJb0K
 7wje7bhyT2bBq9hpJgYKnR2L18q8ZGH4n/1U/b3e3+Y71QZH/29e4fupQeS9lE9G6OaTXy/bRCb
 84wEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

If a COW fault of the owner of a MAP_PRIVATE hugetlb reservation fails to
allocate a folio, the owner keeps the folio, and unmap_ref_private()
unmaps it from all other private VMAs that map it.

We mark these VMAs with HPAGE_RESV_UNMAPPED, such that future faults in
them fail instead of looking like the data was lost.

However, when a process whose VMA has HPAGE_RESV_UNMAPPED set forks,
hugetlb_dup_vma_private() clears vm_private_data of the child's VMA,
including HPAGE_RESV_UNMAPPED.

Consequently, faults in the grandchild of the original process can map a
page cache folio or a new zeroed folio without any signal, silently
losing the data.

Reproduced by forking a child after writing to a folio in a private
mapping, exhausting the pool such that the COW fault of the owner fails,
and letting the child fork a grandchild after freeing up the pool again:
the child gets SIGBUS when accessing the folio, but the grandchild reads
zeroes.

Let's fix it by keeping HPAGE_RESV_UNMAPPED when clearing the private
data of the child's VMA.

This has low urgency, as it requires a failed COW fault due to an
exhausted pool, followed by a fork(). No need to CC stable.

Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 68d90c7297921..f64c3293fd109 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1218,7 +1218,7 @@ void hugetlb_dup_vma_private(struct vm_area_struct *vma)
 {
 	VM_WARN_ON_ONCE_VMA(!vma_is_hugetlb(vma), vma);
 	/*
-	 * Clear vm_private_data
+	 * Clear vm_private_data, except for HPAGE_RESV_UNMAPPED
 	 * - For shared mappings this is a per-vma semaphore that may be
 	 *   allocated in a subsequent call to hugetlb_vm_op_open.
 	 *   Before clearing, make sure pointer is not associated with vma
@@ -1227,7 +1227,10 @@ void hugetlb_dup_vma_private(struct vm_area_struct *vma)
 	 *   been called to allocate a new structure.
 	 * - For MAP_PRIVATE mappings, this is the reserve map which does
 	 *   not apply to children.  Faults generated by the children are
-	 *   not guaranteed to succeed, even if read-only.
+	 *   not guaranteed to succeed, even if read-only.  But keep
+	 *   HPAGE_RESV_UNMAPPED: if the reservation owner unmapped folios
+	 *   from this VMA when its COW fault failed, faults in children must
+	 *   fail as well.
 	 */
 	if (vma->vm_flags & VM_MAYSHARE) {
 		struct hugetlb_vma_lock *vma_lock = vma->vm_private_data;
@@ -1235,7 +1238,11 @@ void hugetlb_dup_vma_private(struct vm_area_struct *vma)
 		if (vma_lock && vma_lock->vma != vma)
 			vma->vm_private_data = NULL;
 	} else {
+		const bool unmapped = is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED);
+
 		vma->vm_private_data = NULL;
+		if (unmapped)
+			set_vma_resv_flags(vma, HPAGE_RESV_UNMAPPED);
 	}
 }
 

-- 
2.56.1

