Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741543;
	b=ivEVWMxj55tjj4b9jizsAPUNjfAKYsJ5Nf7YZ7Iq72MV2kslkJ+eXDMrL6ieOejjpw/9
	 lCsSB0076MyPHh0ozBy3/Hcn32c63bPShY4H+ULaext+lk2WCiv0VTTCqU78MLkuc4h1d
	 E5sqk+JaNBRZhnsppmPI6F1DJ19IOgM/r9lWZ7LA66Tr/Nyk5zVtYdorF5FXbjxOKR0BU
	 MjPKT0C5t2Ui3ffjy1peeouHZAxslkrLLjZj1q+YiFyWFFBMysPgRgUx4mPwaa0cHomLq
	 SkokSfIFulZyuXU4hWwA5NMc3QhqZQfxnwMd9NHLQx0IjGDuazGcbA12r4ks/2Wf5BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741543;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F+0Uol4g82xaOmmBeQN1fNLIXZmY8UJrDszrQyR2tGk=;
	b=KkGXIg/vdkbWsXCceT9u/WDa3c0cRzev9RoAbgjrEOt6oX9DJu+DOuk31L2SSZ63bkM+
	 i3ScwrosiK3vXnNGnNXkoMH+cnYyw87FPJF6Oq3rR6y5qq2qaGtI05bXQwbuNn2mZ3pjv
	 1Z1yctohL6/XwoiLHtuCyRTVake35ZHAvYPaWgXjXYac7+DP2HtBwuoadxccvPP8BY2OR
	 +VhRvAG1CxCbBiHZ/WiI0TFiR/gBgLpdu+nZmc3K5pPkeM/0xV6bDOFzJRrDdTJ3975hH
	 dbaSoNqH+sZsPWlNgw4JQYOyHY6d0mzjQVaODCSIL5UxSQiSi2a1ICf8yHhwu+tYQxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U44XrdFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAB3606A31D;
	Tue,  8 Dec 2026 14:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U44XrdFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7F31F00936;
	Tue,  8 Dec 2026 14:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741542;
	bh=F+0Uol4g82xaOmmBeQN1fNLIXZmY8UJrDszrQyR2tGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=U44XrdFUCsgFVUh3mph9n0e9/WHvuWMKd6kywK2+TQVZVo/6jKsqpIOXlriStkwcG
	 elEy2y+cFwDpjzw97rqIEngOq2MM7EeKCRU3eO3/2IUXIjuva6ka34TzEv/HsXINcS
	 xTUl0Q8eZ1zvCEBPmlNg5ahgBqeIsBNQ7FE7E2oHVdZBbq8Yeap0uYHpjgmOPxz0WD
	 +Cn8GuX7abUsorQATmzb/YmohixZFVEh8gGLBEjH8W1RRHVGcpv7uENiJ/87aKCejp
	 f2KSKfJfwdU+SXZiN4NHrjFF/G4pRKLHf+fdqj8B74pMuraxpbHxQn6uwPzEtNHiWP
	 FioftuXwE1o1Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:00 +0100
Subject: [PATCH v3 08/33] mm/memfd: mark new hugetlb folios migratable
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
Message-Id: <20261208-hugetlb_fixes_2-v3-8-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1442; i=david@kernel.org;
 h=from:subject:message-id; bh=jqIhvuO388yrXOBvLdjt5GujOV40IsRINtBqMeIHvmE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMVfLL0uxH4nxzSiNmDT8gi/GsZNylXeHIV/ppnvC
 Lge+3R3RykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABNxTWT4Z79obcLtD47qyzkP
 LkkzPmtl+V4gpNj8IntaemyZV9/hWEaGxSpaZ7N+LiiYWvjjrPAmGUnxN6+Tb9eIxLNl/Xk29bs
 hEwA=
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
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

