Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741661;
	b=ZjFW9RrdWFTfoN903IKN6u1/tkcVI4plzH7w7ZFWRLbD+U28Ysx3Lcaq4soeOTcHj0b3
	 8LjmldQe9zVTl5g8tLuqxrIWbw3C4Z3DfDuUDn91aTx/2UbOGT3mtR+cNwXruAFyUZfrt
	 5UTeuAfW54sMDjq3tx7r73i91gbELip4N0ASzEq1yimC+hhpVFn5ZUEV2fFt3lRJ4704B
	 jiJaOLRog6OLRShe+JbyACDLiRCzI5jzUl+sSWKr+cer4HHKLld0060MNo9Fpdowk5qVI
	 ugA4VfBHHmb+248nvHQyNWZ4vmzfDly5oakgA7RYvXVurFkFHdHZfVztfPvka0+tjLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741661;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bVckLk8KPYXrZEr1ymhl+RmocRexTmEfcOv/asxFmLY=;
	b=r2ewH24mv8pvcJ9iPafn8Hc9K61hVZ7DDJ8hMxyKf7jLVcd5Aj+D9Q+dwhkevPF9AtMW
	 IVUI4ZavEWWJUqpauqStxgg6Bs+6HWzk/k7El8q2svAVJkQFlgr3LB5q3gKvi7HSymnYs
	 dttYYPWl0YYS6MKh12f9FoDLvg2ollqCH8QxedlPPCpsUC2aGFybGvjnaNF931aaiZgqQ
	 AlQaD1DD/zy8x3efkaA1lZQMGYPAPWqa1CxEJEnrXQwOhsnjv1bkcGdDQQ4z2HqkZrvu6
	 sASWoBzlIPBvMuIE4a+fsfu+tjITNcIZaH5jKKk8C+qsXwF7zRHSmSNvI963gyjLc/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eA4m+UsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EA0606A31D;
	Tue,  8 Dec 2026 14:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eA4m+UsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A871F00A04;
	Tue,  8 Dec 2026 14:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741660;
	bh=bVckLk8KPYXrZEr1ymhl+RmocRexTmEfcOv/asxFmLY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eA4m+UsD12RORtAvElNXSWsNJoHe3HrQ/PWCBktUn+wS90+wp70isCwDp0V/ESCai
	 La82tfLD23qKrnlbEdrF4igS2SPhUREpLNncMaa7UZk4IIqERf8tWymWI5rtkeL1A7
	 n8zvPytPk+7jefEcUV8tpVz4RpqUUfE8frUw2/CreSvAea8tDgSh+m+Uo8dhEamfo7
	 d7HpUui1gtNCRB4RPvXsX8IYqb/qo2gKNpAAxGfo85gZeGTrt1c0GOOXYPYtgNme76
	 7IfQUaZ45MEHZZDAtKy1vVIqoW0WlAOccZKx7Wyo7d6PDpqtz2eixkrmnqRG/zyLp/
	 tUbpmP6g1eamg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:08 +0100
Subject: [PATCH v3 16/33] hugetlbfs: don't overflow the pseudo VMA address
 in fallocate()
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
Message-Id: <20261208-hugetlb_fixes_2-v3-16-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2581; i=david@kernel.org;
 h=from:subject:message-id; bh=kIqiSvfXSMlJAjBZbMXdivfhyuuc+Zfv+cK8/JDsa7M=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCVeK+9jdO0XseYIFl396imft6vlVl6b/JQ69sn7V
 p1qnrCso5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgImscWJkWOZmO+fz3HzTst8C
 XvXFe1tez3vPzWq7LYufodDB6qjxWob/Due+nP6k8izk0A2RCsbv0xcwuS2QDcnMnvR635fPzy/
 0swAA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

hugetlbfs_fallocate() allocates folios through a pseudo VMA that starts
at address 0 and file offset 0. It passes the file offset of the folio
as the address. The reservation code then derives the reserve map index
of the folio from that address. Confusing.

However, on 32-bit, that address overflows for file offsets at or above
4 GiB, while we still add the folio to the page cache at the real index.

Consequently, fallocate() of a single hugetlb folio at offset 4 GiB
consumes or restores the reservation at index 0, messing up the reservation
accounting on truncation and eviction.

Let's fix it by setting the file offset of the folio in the pseudo VMA
instead, and passing address 0.

This has low urgency, as it only affects 32-bit kernels with hugetlb.
No need to CC stable.

Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 4290e88f23c5b..81c5a3efdc4dc 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -727,7 +727,6 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 	struct hstate *h = hstate_inode(inode);
 	struct vm_area_struct pseudo_vma;
 	struct mm_struct *mm = current->mm;
-	loff_t hpage_size = huge_page_size(h);
 	unsigned long hpage_shift = huge_page_shift(h);
 	pgoff_t start, index, end;
 	int error;
@@ -774,10 +773,11 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 	for (index = start; index < end; index++) {
 		/*
 		 * This is supposed to be the vaddr where the page is being
-		 * faulted in, but we have no vaddr here.
+		 * faulted in, but we have no vaddr here. Let the pseudo VMA
+		 * map the folio at address 0 to avoid overflows.
 		 */
+		const unsigned long addr = 0;
 		struct folio *folio;
-		unsigned long addr;
 
 		cond_resched();
 
@@ -790,8 +790,7 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 			break;
 		}
 
-		/* addr is the offset within the file (zero based) */
-		addr = index * hpage_size;
+		pseudo_vma.vm_pgoff = index << huge_page_order(h);
 
 		/* mutex taken here, fault path and hole punch */
 		hash = hugetlb_fault_mutex_hash(mapping, index);

-- 
2.56.1

