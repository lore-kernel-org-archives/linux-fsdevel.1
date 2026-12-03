Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297959;
	b=H1POeG/DQEMC36P65uFYW4S8tGr5LKHpPBQxBEClL42ZWlBOU8jnTokANfoKRnW68ZxV
	 F8emazTWEGIDRwJgtwwqIg03FyYbdzxFuDDArgse/vqaHz3J4UJqcQMH5bV9xSFzhntE3
	 xStdIhZKFGN0jx5OiPR5WiGfYbr6tYtKfCYwIORPhJdDI3Czg7zl08wzS5vZWNXXbBA2r
	 N3vXIkmzhoTdM7BEkQ4OFjZ5urwJ3Tn/uCJKDPnBwqboa2nrWN/M4kGTls5Jz4c748pBh
	 6yGHsorBXsKjW4+hQSqJIpOiwtQOJYRJs0XbVCaQqGu4NmTNh0/EwRJ3oUuGilCfG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297959;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zkKfSQtb30Ku/2CQkfALnP9qKzuIObdkjHwip0slT58=;
	b=vt3frDhezygdd0qytHK/2mj2LL2jqn+SawDuw7gVqdqTaVoCGiMay2X0tv0SlCd1wuMt
	 bX+DRXo7Zxqv9nzREFf1Oym1Pm8RXKu88WBhbr+LptRuIFi1wHotHgI6l8xVKCq6W4dlq
	 pIqBNJvw/KruKY2DjHvd9F1VS+/byXkXq9naCpLxoviPdyzBHcICvwgYIsfsn8BFRp2ml
	 NqLYrTKikG5oopnxrMivqll/QPN6NE/Cqz/9HMaH81mSEGqgTt4SdqO9ltXxrhSeTgI15
	 h/lOqd7+2C/8FT8HCSOV22wX7w60ru8O2yBDJswLAARO8yDnmsrleYwrX4+EhtRL0/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgk38fn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583C8606A322;
	Thu,  3 Dec 2026 11:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgk38fn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6671F00896;
	Thu,  3 Dec 2026 11:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297959;
	bh=zkKfSQtb30Ku/2CQkfALnP9qKzuIObdkjHwip0slT58=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xgk38fn6nInA+amdXEWdKzojtn7nN1U3KF1RhwWtLCYsH6ukPmnM6vI/MFj+uKItE
	 DHhZXpfZmaOKkF+d834aDzWLF48z8vLheaoWz1ndhuyhW47GcvxEFAA4Ds+mWLNeY3
	 Tasz2AOu77bCN55D7OP2jQQZRdM+jd2sOOX3B06/8VCIb/sEeQ0gyZUKvn0I+hECUp
	 wGVqa7CnmT8f3vL2Gcgf83UTTNFnDf66mjPyeGHWNJ9zgjqoXQRs4NAlCqGZvfJzoW
	 UyTKMI3q4bxXhBHxbw7E49JaaeBJhTr2FMXepe2TwliFTolKuTt7RxWzWwqdpt8JNl
	 e4dLbnNpTZbWA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:29 +0100
Subject: [PATCH v2 06/35] mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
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
Message-Id: <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3101; i=david@kernel.org;
 h=from:subject:message-id; bh=W+RMXmJ11W15Efa31o5arL5YXUNAOzqAPz2JILD+Dy4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6rSpxSp+nHLMOs8Xn0819H1um3fHmc2tkjWvFB72
 2n7hGQ6SlkYxDgYZMUUWYKC7xu8fLmuttqNjxlmDisTyBAGLk4BmMifNoafjNOSipj5ZM7NyJja
 LvtLMHn/j+r9+5u2hF+4sfu11v4N7IwMsyxm7T7adklbZe991di2oh2me25qhd42MjPx1rjz56o
 7OwA=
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

