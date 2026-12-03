Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297989;
	b=vBlNgyTkZ1EI1w3OoL8odGrPQiiRdOQMIQrk/goRzDbLFqMVCSob9r6yvJiR2Sg7CIS1
	 hRZNj+OQVepiYc6wTg4FHzKEFrTvPR1sJHFxOaHRp/ss/T4gp7lSD1ZL+skobkJyiZXOw
	 I71vrBcU4McDbX/G/DllFFyzDY1SeOlatXviiNwLvtpFD+B49PGyTnKXoOpox5PeJWdbL
	 +zTzmM5ru2Jk4xEhz5YWMw0r2AgJ6p4KyLT+X04atcksY0HC5B3Q3mAZ5pHy+sPqdpFFO
	 JxJYBPDRxdF70CeM6URTIvSDe3XGrTPFmx98d5je8DMj7RbmCThmfzY7/w6F2/UDIfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297989;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MPnnrqGJhlXg7P1iqmmF3gG9tQL8F7o5KFhZKLkg+qQ=;
	b=bS4ixCvngO+5HMvZDfMYIAYjsTf9pCXZ0JFSVdncQle7uITRW5GZ/uzwE9SxNL1+w4sO
	 uRXxpqW5ItO8SsTfQZ9oVXl3V2HShI7IjUiVDFztUF+kDj+QFmyQ5EHY2mrplgM7u1pIH
	 coPGBFK3bNkBk7RqCQtgqZ5clEsLk7ZcDNUKGSkR2WeYSPc4ZzDrjQtNSPPPnV3SXJSqx
	 QwM7H2LIrrRGpvAimdva/8rancoHhC8e0/T5D8cew/h7pbrkvqZ8SrKnVCWMveUJTPZLw
	 JvPvj+DZk6xQOf6u1Kbw6krft7yvnCQtI1Gz/GGkOSBDCHhW9iF9uIsNdzGOhTcl8Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ke0xKUzU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7669606A333;
	Thu,  3 Dec 2026 11:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ke0xKUzU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4351F00919;
	Thu,  3 Dec 2026 11:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297988;
	bh=MPnnrqGJhlXg7P1iqmmF3gG9tQL8F7o5KFhZKLkg+qQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ke0xKUzU3S/BBJKwgea3WDITsegC7JA8k6hDR6TMaOy/TAkwxD+lcLacdIdR3NN4X
	 phQlSq0i7Vun/dlo//VC4d9KTXoon88EExq2CeP9r6PwnMdOv9oWkNZc2oe1FLCykc
	 YU+5hjZSnE+Qwm9WlGnENU+9l4b+YnBa80wgssz7wWL01dGaom8LNRuVHZV+ZLQVjE
	 9trSBOqwDmlthZ0nmXL6xD2JAlQmzt4MoD4ZthGroTYrZXrkwTlzPEXZDNZygwxkK7
	 Hz6MpzApJ3zptcaGydF+nQhbJSOiWtKwboivl883b/PsKiFb2mpOHPlBQoVviY1QYn
	 ZZV6ooYMuRufg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:31 +0100
Subject: [PATCH v2 08/35] mm/memfd: mark new hugetlb folios migratable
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
Message-Id: <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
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
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1382; i=david@kernel.org;
 h=from:subject:message-id; bh=QmXHPJVr6Ke3nVaRfJTX+tAot9y4q/mkItVsxYV22AE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6raV6VfC1vZuaV+woPpz6UL60s2+8vJ6J9ZVi7Fy
 30k5q9tRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABP53MXwV2D+zKdzD+4W2PpN
 4lz63Y5/Hxf1OJ3a+08taVauxJQrZ8sZ/mcefao9k2tRxS5DpcxLLBMDLsdfnLbMNiFkt8zHbf+
 E1jMDAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

memfd_alloc_folio() adds a new hugetlb folio to the page cache, but
never sets it migratable, unlike hugetlb_no_page() and
hugetlbfs_fallocate().

Later faults will find it as an existing folio and never set the
migratable flag.

Such a folio can never be isolated for migration, even once it is no
longer pinned, which breaks memory offlining, alloc_contig_range() and
memory failure handling.

Let's fix it by setting the new folio migratable after adding it to the
page cache, like hugetlbfs_fallocate() already does.

This has low urgency.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Cc: stable@vger.kernel.org
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memfd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/memfd.c b/mm/memfd.c
index 0e02ca69d27cb..6340e8a7c4355 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -152,6 +152,7 @@ struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx)
 			}
 
 			hugetlb_set_folio_subpool(folio, subpool_inode(inode));
+			folio_set_hugetlb_migratable(folio);
 			folio_unlock(folio);
 			filemap_invalidate_unlock_shared(memfd->f_mapping);
 			mutex_unlock(&hugetlb_fault_mutex_table[hash]);

-- 
2.56.1

