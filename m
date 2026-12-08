Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741707;
	b=1dl+cHJWOG2l6J8IzWFVWS6Ja6SW2heRLMXgsIQIKA6M1LXeYaGsM9rzZLkhJZPa3nBF
	 03/CSG16baQ3nvLO3/n8AEwotZzK1nXYZRN2vi4Nd69atzvJZLqrAVBVZpli6P+uz0ZZa
	 eO60D4iDvLXlou4wS4Z69r+XyT7iEEoCUU6KrJSP269z/GTPYVl0n9Bbj+OMVAlN/hgOQ
	 NmtrpWlJ0zKosL0FIx9Tk8txDE5kGUjy6bDoNAm6WF9TMnGUbPCRu7Cc4ioJRkYEJsD8y
	 m8WwHZcdSxERxjM6F30OrzCNXbp14w9lw3aRNRhgFkAjsKg1IEKZWDsqWMat2PK1MNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741707;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z43+siayt4BiL6vmZZlD1+8a8m2g+ZB3A6IIBb0nYIA=;
	b=MEEMN6C1EOvvLzLN2LXVzM5hP/PWCaz3/bNezfRq8bZ70rLXufz0APi8bNMBaPJoeLr0
	 XaFR5xsJXwviC1RI/8dOcuX8fFDOhy2MkvmLr7Df7w9zdqXRNc6YoziMBlSZCs8x5SDlN
	 OgmHGRNibE+qEVD4s3bR3oN9hp50pBSULd9ur4oChLuOuWu2lwJogazRe3JLX1QcGSLyC
	 anq8nI9EXmCpacTZEagxO3ZHKHEyMbAF4SMFMIlUssLNNSsmt24ZtraHZlSsLV0ObTG2I
	 xjtOVS9OcW2U3XWOXSFssFXQTKeqdNP5arcmoutz9YHx1v0p+ahW+d9UlR72AhABKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GQH/0gjs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F585606A31D;
	Tue,  8 Dec 2026 14:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQH/0gjs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C30A1F00A04;
	Tue,  8 Dec 2026 14:54:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741706;
	bh=z43+siayt4BiL6vmZZlD1+8a8m2g+ZB3A6IIBb0nYIA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GQH/0gjs5zzSjfLBoCepOvLxuPPFuXg9RNomsdrIMWyixgFVQ7mZR6CQ1TZiKcM3y
	 u/pNB68jHXnSp8kWKsiExObCIZTETPQdbniInmAPaIyYM43SDCuncoFAkDrGWRz5GF
	 KZHGuPEEOOt4AYPX9cCJ/3M8WnIgzpc0NXq2kIROdDbRqMu69NkkFFMIrFLyrqpnut
	 dkUcj8GIuYO1ojjJRvDRl5KX4gfZIZHj0FYWqWzkJSuWG98A4GbpOh1/LyPlgSKxJP
	 Sla5iO4VYf0hKRTUcWi1+FRSVgfjc4EErfHaR5C31ZR1VueKt0A3+hUHgm6YILKll1
	 cyQTOJ20HvkAA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:11 +0100
Subject: [PATCH v3 19/33] mm/hugetlb: don't zap non-present entries when
 unmapping a folio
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
Message-Id: <20261208-hugetlb_fixes_2-v3-19-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1980; i=david@kernel.org;
 h=from:subject:message-id; bh=+ze7rV8wTqKU4BlXjHunOnqYaspLVuMgPVEysfgWN30=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCXrNq389HBvq82CKYpV26foKJ8Xf9p9XEByirPYr
 0+LHD38O0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZiItSsjw98HSr+O2bFen59o
 bXgzXe1uzeHTf21cb0z9vuDDpj0H/8oy/I/tTZvJm/1SNuVXc+43xk2Lm6q9y19MvPJrdbDAvVW
 nLXkA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

When the owner of a private hugetlb mapping fails to allocate a folio
for COW, unmap_ref_private() unmaps the old folio from the forked
children, and marks them with HPAGE_RESV_UNMAPPED, so they get a SIGBUS
on their next access.

hugetlb_unmap_range() is supposed to only unmap that folio, but it
clears non-present page table entries unconditionally.

A child can silently lose its COWed folio while it is getting migrated,
or a hwpoison entry or uffd poison marker, without HPAGE_RESV_UNMAPPED
getting set. Consequently, it would not SIGBUS on the next access.

Let's fix it by ignoring non-present entries when unmapping a folio. As
the folio is locked, migration entries of that folio do not apply.

This has low urgency, as it requires a failing COW allocation in the
owner racing with migration or memory failure in the child. Let's not CC
stable.

Fixes: 8c4894c6bc79 ("hwpoison, hugetlbfs: fix "bad pmd" warning in unmapping hwpoisoned hugepage")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comment and description ]
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index c0421ae622d55..a0fc9e82dcb51 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5481,6 +5481,14 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
 		 * unmapped and its refcount is dropped, so just clear pte here.
 		 */
 		if (unlikely(!pte_present(pte))) {
+			/*
+			 * If we have a folio provided, we only care about
+			 * present page table entries (folio is locked).
+			 */
+			if (folio_provided) {
+				spin_unlock(ptl);
+				continue;
+			}
 			/*
 			 * If the pte was wr-protected by uffd-wp in any of the
 			 * swap forms, meanwhile the caller does not want to

-- 
2.56.1

