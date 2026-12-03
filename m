Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298094;
	b=pyrZ7Z1M/bG/WfLR/fdEBZOdEZu3Y5i8AW76oe/lwz13WhiYZknIYEIow8BWaY6VUFZj
	 dKa56CnAVRave2t96rz/dYnxC0pWGJbybAjl4qjcG8ukOVg9IyycJ6aCY63n3sbd/lMEv
	 XarMyIxE9/VyxhIX0VKJ71r2J3/LjisOVu4bysHNhGe1l5xlNvurD+aGYj0rLrhMTNOTj
	 KkaGmWZLHBjge0Ajx9eTIEScFqIK5/Ok/fS9SXKF6VfF+ib/Xmg6+VCX73td9Q5GiUZN4
	 myByrcer48VzGHMuZOzqBR86XPrgt5phJqe8v+HXUlxVW5dbBqHSmTEI/JvEhiQuMow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298094;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Q0DP9fTlWHSpFSkETYARJFOqfp5wX5Es7lTVhnbRTCk=;
	b=yJtimEwmommkV5zxXe1CjAy1zcJcHeAhaALySsklEnVOD6kNTSDI46NG/ilIcqDIzFv7
	 Bv5i3ficn2DEMrnIn5hG2T74olIKKtMjmcIfidYjpC+4/ualhi0MEJmgFuqioadfLQTx1
	 FwExMOlsvbVYbZQ49UErTspPH/VdDz8zkE9dIi8YlirRgRgyZkFQMi+JvkhdMVQV5GXEl
	 yGtaD3SrtgOxR6DmsFKTAGyvH1sjeknlvwwmP4z+rJ3UvC/CVMl8w/QrdrDRv8BMqdmVZ
	 myvMpTFStJLIDJO8IrlZliZe9/2BubwA+wSaC1O/+EmtchYij8PQGC2IgOYRMhb2m3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOnbo9qu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA9A606A322;
	Thu,  3 Dec 2026 11:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOnbo9qu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4671F00893;
	Thu,  3 Dec 2026 11:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298093;
	bh=Q0DP9fTlWHSpFSkETYARJFOqfp5wX5Es7lTVhnbRTCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NOnbo9qu9imoeOiBUZ5GxD1/+CILxj0WAb4eh/Rn7fOgEIkSIRgxAP1hTuh0ciZr7
	 XCUOV9WHdUVKtzG+BjGCiFCoyBIecixRGj+xuoC1rlMyZ/R+QVZbny7Llnx6tyeRsQ
	 M3fHxX6U/g7sQcUYw5wWOg43PC9E84u4N5ms7fh2ke8GyHcWHcVmGhHoWJFmduQHiV
	 Bgw4+gjzKFlLEdZX1z2FT6x32xUEKfMivAUrolSEzK4I0Zw6Ca8X/SCXHDKKl/TAGF
	 AwLd9/TYaocCgA2Ysn0vCpzuY7TEcgXCMPANLBftDOguiAFAsNeydYn1TaSZ0BvWie
	 julcko/516sUQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:38 +0100
Subject: [PATCH v2 15/35] hugetlbfs: don't zero poisoned pages in a hole
 punch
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
Message-Id: <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1830; i=david@kernel.org;
 h=from:subject:message-id; bh=80KVCaKO68SPJoud2i6XOjnr2pmyTuq7CC+Hf5SEYCM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6ovvtM4fa963eq2vUETtL5+K9sVlmqZHLwh2OV9w
 XFXH5PZHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAExk2mlGhpPerrq1qz0XzXpx
 K616VVXdt3j9qVzpU+9ZVt8Xanq3XJjhfyK/yRIN5q6e1U2a7Z3xYtWKU5b2X5i9dN23q90tD89
 +ZQAA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
pagecache"), a poisoned hugetlb folio stays in the page cache, and we
must not access its poisoned pages.

However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
unaligned hole punch without checking for poison, which can cause
issues like machine-checks.

Let's fix it by simply not zeroing poisoned folios. We don't really care
about their content: the folio can no longer be mapped, and read() only
returns data up to the first poisoned page.

Only zeroing the pages that are not poisoned would need more thought, as
we cannot reliably identify the poisoned pages; that is future work.

Note that a folio that gets poisoned concurrently, after we checked it,
can still be zeroed, and sync'ing with memory failure handling is also
left as future work.

This has low urgency, as it requires a hole punch on a poisoned folio.

Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 8ac8925d7ad8b..dd0cc0384a181 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -656,7 +656,8 @@ static void hugetlbfs_zero_partial_page(struct hstate *h,
 	if (!end)
 		end = huge_page_size(h);
 
-	folio_zero_segment(folio, (size_t)start, (size_t)end);
+	if (!folio_test_hwpoison(folio))
+		folio_zero_segment(folio, (size_t)start, (size_t)end);
 
 	folio_unlock(folio);
 	folio_put(folio);

-- 
2.56.1

