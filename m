Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741793;
	b=twJmtjzWQKA/md/lmOYVVXB2wp5FA/QT4FBkyJqUejiW22udWE/gM+rafLQo9LM6nMca
	 4vtC71CKzMBCim1N5KPapES9ghocH2DWxbpDT2M57elYz6pnibyu8Y4PvIepb2V3dNURs
	 2Oe80kJ782yyl2sfPC12taRuIOUa0i0Gu+Fc6XP/XI9giE+I1vPb11SLBVrXcE0RRlB7s
	 TRod7KISuNfp/POLgioRCms2wnz2/AGeP/jilaSoAUfd8W5Z6cRaowAj2j1Yx9dXFBLBV
	 s1fJOZvKqrh3/40O/fB4t+d0t7Zo1KyeQdRRihzqniEmqBW5hPoMiReqgD8w5rD1lkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741793;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=E1INNRc3s6qUrQt/cMtgpLB+oNERb0ELY0IiwgHrIsI=;
	b=T2da5sVAIbnjqAi4ggTAIwR2f/YIu5Hahd/nK11RQJLSrTaIiJxCVq3SpcARKbZCxqKJ
	 HVTSnS4w5H4KeJCvub49ftLbVBWhdV/+PW/GEoDy/hLSMmEtXIR+j6KbWCyqxsHS4IT2+
	 UFWv/F27u7bbLn7mPbA230htGnOAH7BWoR8AzCAWDkk9s0irVu6T192YciqGBtvNBTkgr
	 LuSHLsaw+X1pwicL6Dx/FyLYPmIEXp2mcddiK1VLaP2tlBzIp7nYknm6CipMLb0LyLpUR
	 Jg4R/N1bImNh9Do+CEPiMop8WlL9psKXGWI9d/0sr41UhohsuL6liTariGCRlBjKKgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8tPMxt0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43630606A31D;
	Tue,  8 Dec 2026 14:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8tPMxt0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800391F00936;
	Tue,  8 Dec 2026 14:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741793;
	bh=E1INNRc3s6qUrQt/cMtgpLB+oNERb0ELY0IiwgHrIsI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c8tPMxt0S+t+thhg5v+n6CO6rpWLIpChfmcJmW3Gik0HDvdsTcCE/mik+YqNlCS9d
	 Q7rGMyPTQNrwZmxVg0hdrSra9ERX9W9UI42QHNjM6L2sbQOPzTFQ1xaGj+IeFFkUG1
	 +Y3NPigOhrOeebbjEoQ11e+pQOEzPdYCWsOoEofhctvBmLpWOFj1GNoDSdmGe34OES
	 NOGCFTKd9gXEX4EsDgCU/QcbrZYhZiNH1y4bz3ieCuZ5ebYQtUzUfGLd4Zx7pAQj3h
	 hQJD0L+gRchwvzDohYXP1eBTA2tG27zphPWA9UTrtdqBV2YMNlFYZOyplk3qS+UZQg
	 Ra7WiPEJ7O52A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:17 +0100
Subject: [PATCH v3 25/33] mm/migrate: check hugetlb PMD sharing in
 move_pages()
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
Message-Id: <20261208-hugetlb_fixes_2-v3-25-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2966; i=david@kernel.org;
 h=from:subject:message-id; bh=shqFMhEBca5kQPBVSmvaf5Lc5Gr38bbofa3WJ3VypZk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCUD3r6UWbnmeLXVKr+VufZTD15VClroLa2e+PpHB
 t/v4t07OkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjImWyGfwbLtvFksAZtXKNf
 eD2/MXL63S9OGuqxcncL7s299VQ8vIjhD88tmWiJKf1Xfq60WSxTqST8f5mP0UHB3IxES60ms/C
 DjAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Without MPOL_MF_MOVE_ALL, which requires CAP_SYS_NICE, move_pages(2)
refuses to migrate folios that might be mapped by other processes.

However, folio_maybe_mapped_shared() does not check for page table
sharing. So move_pages(2) with MPOL_MF_MOVE can migrate hugetlb
folios that other processes map.

mbind(2) and migrate_pages(2) already handle PMD table sharing since
commit 73bdf65ea748 ("migrate: hugetlb: check for hugetlb shared PMD in
node migration"), but we missed move_pages(2).

Let's fix it by using hugetlb_folio_maybe_mapped_shared() for hugetlb
folios in move_pages(2). Such folios are now reported with -EACCES in
the status array.

Rework the code to have separate checks for hugetlb vs. !hugetlb.

This has low urgency.

Fixes: e632a938d914 ("mm: migrate: add hugepage migration code to move_pages()")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 0430197fdc04b..194d74152e8e3 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2279,8 +2279,9 @@ static int do_move_pages_to_node(struct list_head *pagelist, int node)
 	return err;
 }
 
-static int __add_folio_for_migration(struct folio *folio, int node,
-		struct list_head *pagelist, bool migrate_all)
+static int __add_folio_for_migration(struct folio *folio,
+		struct folio_walk *fw, int node, struct list_head *pagelist,
+		bool migrate_all)
 {
 	if (is_zero_folio(folio) || is_huge_zero_folio(folio))
 		return -EFAULT;
@@ -2291,13 +2292,19 @@ static int __add_folio_for_migration(struct folio *folio, int node,
 	if (folio_nid(folio) == node)
 		return 0;
 
-	if (folio_maybe_mapped_shared(folio) && !migrate_all)
-		return -EACCES;
-
 	if (folio_test_hugetlb(folio)) {
+		/* fw->ptep aliases fw->pmdp and fw->pudp. */
+		if (!migrate_all && hugetlb_folio_maybe_mapped_shared(folio, fw->ptep))
+			return -EACCES;
 		if (folio_isolate_hugetlb(folio, pagelist))
 			return 1;
-	} else if (folio_isolate_lru(folio)) {
+		return -EBUSY;
+	}
+
+	if (!migrate_all && folio_maybe_mapped_shared(folio))
+		return -EACCES;
+
+	if (folio_isolate_lru(folio)) {
 		list_add_tail(&folio->lru, pagelist);
 		node_stat_mod_folio(folio,
 			NR_ISOLATED_ANON + folio_is_file_lru(folio),
@@ -2332,8 +2339,8 @@ static int add_folio_for_migration(struct mm_struct *mm, const void __user *p,
 	if (vma && vma_migratable(vma)) {
 		folio = folio_walk_start(&fw, vma, addr, FW_ZEROPAGE);
 		if (folio) {
-			err = __add_folio_for_migration(folio, node, pagelist,
-							migrate_all);
+			err = __add_folio_for_migration(folio, &fw, node,
+							pagelist, migrate_all);
 			folio_walk_end(&fw, vma);
 		} else {
 			err = -ENOENT;

-- 
2.56.1

