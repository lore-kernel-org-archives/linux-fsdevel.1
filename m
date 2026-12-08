Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741616;
	b=lap0yEEKXzTeyjP+MQhadFskdMMAsh6Tv6gkeuCi78Ws8rtVHRebVfpPHa+gR9OIMJzQ
	 0rp6crWOk0+mfScDvjZSBdp67zdrt8XozN36hmuB1OaD4J5nYofHkbhRJeWA8IaG0kGhk
	 gqDWbP9x/7x2r5Oj6gSJuHgx1rtNpmpqXs3+KZryZTSjuMoz1mR9YlYRmaoQA82gOubCF
	 i8taohPgzfN3qoIg2o/p9JOXK3c1OqzOWu257T0g+Thqu2zcQREe4RBgcr6Go51gr7jyr
	 hV3TNhCxalNYWM1ZCyvhaKip7ky9MxjwbMp5k6GeY/1bJmZpBZQJiT4yVo7A37/1nJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741616;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jL/PeC1ki6MaW92TOOXt+fo/Ry5vliRTBnIc021Os6o=;
	b=bpBVSWWOKHSexIKrwipfEY1mHM1fG3fyqXtjm2+lF+YX/9KhPktFORCZuYhmGl+N8Svp
	 jXUVM1a+a5nm8PT7P30iFlf7AuR3ewGKTppiwZupSEY4sInAVGJOc5/GubgzInAqYRTL9
	 h3Yadfu1l1E3x53rXWxurX+Xpg7aYzNyY16zyaHpQBHc4FJi+mj5y/uE72bQ4GRg5v7GO
	 t3g3sIqPKGFcZhPiB3JDgQHqXP7tCfmh9uJ1LhZ0eNuJV2T1QTc9KUGXy1rm7rEVxhKuC
	 Rgaoc4UH4FRhbhgSg2V1791/X/kdB7q3gXPHoLjdiU+vTnfImGALiZWYsUeHdkeBtGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FsxNdR/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF91606A32D;
	Tue,  8 Dec 2026 14:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsxNdR/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317891F00936;
	Tue,  8 Dec 2026 14:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741616;
	bh=jL/PeC1ki6MaW92TOOXt+fo/Ry5vliRTBnIc021Os6o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FsxNdR/uboup/qVnjVpaEXYQTd59Qs6XrTDBPGVnxE9Z2Y//xrmMTTaRhxqvTgTHk
	 TlI1fERNCQbjXPXTUNOFLZBzgMBvpfb9u8UePtR8eqOvD2qjeiO+d1ixK46Qa/ZPfw
	 Vo+RfIU5koqWFVhVkuSIuX/MrS1UL+zNA4QlQ+e5swhyGbRUfT6khu2YC/juPViiyW
	 GN/a28y6Pq4PzhrxF/erRwXkTNtu1pG3cWZX21yDyWJsQT3X6/IdPTpM/BqqSM6UqW
	 98YR/zAjic+X43ZlefRHYE80vS7OXwowJQEowyWmIAEzSoqV79ximYlBZrNNADWUKC
	 TFNN9AHbRkL3Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:05 +0100
Subject: [PATCH v3 13/33] hugetlbfs: fix integer overflow when punching
 holes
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
Message-Id: <20261208-hugetlb_fixes_2-v3-13-c58829b0625c@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1972; i=david@kernel.org;
 h=from:subject:message-id; bh=FyXQ/4cs4fALfZd+fDQNZUxO6Bv8SQGImjDAvrKF4Ec=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCUe+skrr5sfpZ+/fa2yfvpmP+GUguPBopuZm91qW
 xbcOXW1o5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIlIT2dkWOn28L5EhvSKRROF
 u1dmOjZuWJWYsPXkHpmzEyv6/82/qcnw3/es3f0n9kyBZndFs+yuC+2+dt/l2b8Psnur7f7X/7F
 m5AQA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

hugetlbfs_punch_hole() rounds up the offset to find the first full huge
page in the hole, and zeroes the partial huge page before it, starting at
the offset.

However, if the offset falls into the last possible huge page below
LLONG_MAX, but not at its start, rounding up overflows and hole_start
becomes LLONG_MIN.

Consequently, we will zero from the start of that huge page, not from the
offset.

Reproduced by allocating that huge page with fallocate(), placing data in
it through udmabuf, and punching a hole starting inside it: the data
before the hole gets zeroed.

Let's fix it by clamping hole_start to offset + len on overflow, as
there are no full huge pages in the hole in that case.

This has low urgency: hugetlbfs supports neither write() nor mmap() of
that last huge page, so only something like udmabuf could place data
there, which no reasonable use case does. No need to CC stable.

Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 4a92f31c88e1a..8ac8925d7ad8b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -672,8 +672,12 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 
 	/*
 	 * hole_start and hole_end indicate the full pages within the hole.
+	 * If rounding up overflows, there are no full pages in the hole.
 	 */
-	hole_start = round_up(offset, hpage_size);
+	if (check_add_overflow(offset, hpage_size - 1, &hole_start))
+		hole_start = offset + len;
+	else
+		hole_start = round_down(hole_start, hpage_size);
 	hole_end = round_down(offset + len, hpage_size);
 
 	inode_lock(inode);

-- 
2.56.1

