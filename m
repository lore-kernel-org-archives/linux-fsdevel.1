Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298018;
	b=brHbJXmsvmHytBUIw8Lph1RmcMnFfdt16LNtS52VrKvyruoIEmqW8WfIQMrIodydpNpL
	 bKAC9Peop+j73B7WyUvZ1nIrjfeUpnaJ1292OzkHiW0kx1ir48u9nThdIWunXSvAatldG
	 kpTunE8kDQsDKATTwK0FE9iaNEOzjQP/5bIxKsgAyZPpCzkEIxA2ekagS6moL4UNealrD
	 C7OgURbmV5/1B1u9qdDZP6ZeNFzxCTnUwmb0IDdt1I2c9GE9sA5dGQfqY6PKi31/sPfge
	 jss2b9mX6xeAFCITfekHdgROFDHA2mdx2sACq9sKbGjUmdf/qBCSV1HVn1jiYodPb5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298018;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OIb+PACEcOgimgb3OlVuSbPfgCj4+C0i3eodb9jq6W4=;
	b=Hw0IrwLlPaFBBArHHt4qgLGpB6JhqKwmID3/ZyLYCiCfGBO6ix+9OoeyUgfqvcsK2rVD
	 pYvrf2bGeIZ+2AFCpxnDD6l5Ew5fbBAWOPQI2dwQgzv5l6yo+/N2qYLSe0ycfRqvAa2qb
	 QHbs5aB3DCFXw/4gYrc4NwgNc+YjgGvoU39Yc6T7ABq2hA+4crtMsintvuMbr1l2p53j/
	 FBheGD7mtb5ATP+0aZgbGaU87vot7IEFOHjNye0LPvdS2ZbVW1CdG3IsbOwHqrSVKgupZ
	 e1TBifAksxIog6bElgDdyENhvaBKqaYIQWGpZBkhlVuN1rBDVqJS9VdAa6ufh+oJo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbkFTT2B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECED6606A32C;
	Thu,  3 Dec 2026 11:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbkFTT2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF26F1F0089C;
	Thu,  3 Dec 2026 11:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298017;
	bh=OIb+PACEcOgimgb3OlVuSbPfgCj4+C0i3eodb9jq6W4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kbkFTT2BPfPhsYPC1G9+XOPGfvtkawJEVjT6GPdzaE8xS9mL2MfHhtbmS8MEg+pt6
	 i7/cWT6MZby6diXvamv19nmWjvWinErb3YnP8LchXf6aM5ZYME2rvTc4PjoCXlrx2I
	 8as4rs3ukPYUrCK7erkw3daLOOUEjD2vLi356ItMX3a45LhdcS3JFOCb56r1Rvn4Vi
	 JnE5qcXYi7Eaf//rT8VQszCaMM7bsyKKxYRNYKuBPPNEo6mB90pguvaY1iSU4tr5Rr
	 RTvp3rGeil1/LjiFPq3dmZocR+WxGzmg2JCIVdAXy52bMlQuKim6dlgVJXXbbKET6K
	 WgdoE1Hg1oRGQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:33 +0100
Subject: [PATCH v2 10/35] mm/hugetlb: wait for deferred frees before
 failing an allocation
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
Message-Id: <20261203-hugetlb_fixes_2-v2-10-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1522; i=david@kernel.org;
 h=from:subject:message-id; bh=Yp7Dauh/8BxzvMvAtZewc2cQnMIcvWWPw934jg3Fhh0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6rm7ii7eOvuTgPnF6qvPt62OcLjWJVen3BPJHrum
 q7rb9zlO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZiIrxgjw6Q/srfjm/m3T4y9
 tVz05m+394Uh+Re2Fuc5sxmfWmyUPp+R4YJUwU7R5xuE+uO43379W7v8YsTXn8829Vf7vcjbPXv
 9P34A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

With optimized vmemmap, we defer freeing surplus folios to a workqueue,
which restores the vmemmap and frees the folio, or adds it back to the
pool if restoring the vmemmap fails.

However, until the worker has run, the memory is neither in the buddy nor
in the pool.

Consequently, a task that unmaps surplus folios and immediately faults
in new ones can get SIGBUS.

Reproduced by artificially delaying the worker, filling memory with
surplus folios, unmapping one and touching a new one: the task gets
SIGBUS.

Let's fix it by waiting for deferred frees and retrying once if an
allocation fails while frees are pending.

This has low urgency, as it requires overcommitting surplus folios under
memory pressure. No need to CC stable.

Fixes: b65d4adbc0f0 ("mm: hugetlb: defer freeing of HugeTLB pages")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 5984377160d37..d7ced61b4d2d4 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3218,6 +3218,9 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 	};
 
 	folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
+	/* Wait for deferred freeing and retry once before giving up. */
+	if (IS_ERR(folio) && flush_work(&free_hpage_work))
+		folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
 
 	mpol_cond_put(mpol);
 

-- 
2.56.1

