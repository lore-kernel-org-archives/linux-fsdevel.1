Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298033;
	b=TKhetYFsaCyxFG7+bTs384S+5qQHZidF6t/L6wAgotyDFfbeiFfqPP8Losu6T4LLnICu
	 EcuqDBhUPprjl2Onhtr297jdPd3h8DFpzIJBHFM+mkqzGAOHsfdVNCkNwtL9v6CaLtUX+
	 P+THQochql9wpnr85cbb+tcJLa5wAQUeOcJoRCoFvOSmc+hbYZ9Ed15AYVH43PHk0L3Y2
	 nxE+SS0jdgxaQB8CkB5MUPUTeDOb/BGXMa81otvI9OLgGT1cPRgjnXkiVUG+6nEYRM+GJ
	 FUIttz+0S8Pyd69VXmA30ehOblfAE/VxOh5SRa+siMD/jVmgSNPxgUciZEdkZsmAsDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298033;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mpslmmo7M1p9YubR+P2oBosAy4PFU4O2k+/LydEsUSM=;
	b=1X1E060Um/JMWLrpkMN70/8lUmt2lCNr6XADotzZ+nm+7O9QQji387dpQDPrqzNKOeWf
	 T7dVQFcyRDfkM41KFpoRAC7UuAFlGT9xp+IlNv0iLl71eAwjFL6EA+Dt1lppZYRY1I/Dy
	 Q/tcUF2/c8STUbglo24NghIAtPraqyoXZljktzQLkYXW9WsPRaSWCc+eijcoZCeVB/Lo1
	 fYUDkPQ6Lwz/NxIWtZIjFnJLkbL5d44gC8hNF8CJnM3Pnns0REmcM8kHynp04hRGg3Bbf
	 OtmL80ySMjyyNRVihDIvgKeO3LBpaD3MlSC8z5Ronr2/ejJV5qFk81O4oPVsZ+lJmOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggtMpf6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DFB606A32C;
	Thu,  3 Dec 2026 11:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggtMpf6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E681F000C1;
	Thu,  3 Dec 2026 11:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298033;
	bh=mpslmmo7M1p9YubR+P2oBosAy4PFU4O2k+/LydEsUSM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ggtMpf6qKwDOLpjWMV0z+12CEdvzBDGMyXhr48vZ/p2NREeeZRDJ/bLtoFOKERXX4
	 8ylPX90DbU8ofS0bwjg7CDcdo3GlVzkldSz8m+dGsq0wes/gtynutvBC9i2AibujXM
	 jk9bTcJpEgSb4b+5brhwLCsC5hUsKpHqRCVYSQd1gJAc+hrgiII6cm+BhhlLKjsJsT
	 H6GSH0cTprWwbHkh/XC98MFgsXxaLK2r+l+39kFm+JZuqxs8KDPE/gAFLHPgm+1DQn
	 +eF8QrK56uwj4YNHXRJnO7G6/v3Bdj4KqC24Y0Btj25RvVZ2IJQMZxQwoDlMHg6Zyw
	 mPcbsSPye8sEw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:34 +0100
Subject: [PATCH v2 11/35] mm/hugetlb_cma: reset hugetlb_cma_size if the
 arch doesn't support it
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
Message-Id: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1817; i=david@kernel.org;
 h=from:subject:message-id; bh=kwlKipZ5xk2a5/PgDdcrgCXIlnfrNs26bnjAtMPPqtE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6qY6j5ZJX7JZT/dyiszQ7HIRORI8UKRR5WdPe/lb
 1e2ZXt1lLIwiHEwyIopsgQF3zd4+XJdbbUbHzPMHFYmkCEMXJwCMBFOeYbfbMnWho5tzxlWa12b
 2vZ2muDBrfO5/q2YsFdyelnVnINC9gz/XdMOyYVJv/c/+dKv0e/3ckV/8ykvG5d93WbmwPhHtdy
 XBwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
huge pages. If it ends up not reserving anything, it sets
hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
the hugetlb CMA area exists.

However, if the architecture does not support hugetlb CMA,
hugetlb_cma_reserve() only warns and returns, but leaves
hugetlb_cma_size as set by the command line.

Consequently, we skip the boot-time allocation of gigantic huge pages,
which matters on architectures where gigantic huge pages are allocated at
boot, like powerpc with the hash MMU in an LPAR, where the firmware
provides 16G pages. Further, we disable demotion of small huge pages and
don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
at all.

This only affects architectures with gigantic huge pages but without
hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
an LPAR.

The fix is trivial, so let's just reset hugetlb_cma_size like we do on
the other paths that don't reserve anything.

This has low urgency, as it requires passing hugetlb_cma= on one of these
architectures. No need to CC stable.

Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb_cma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/hugetlb_cma.c b/mm/hugetlb_cma.c
index 3e5a30571524a..0a63197a9fc9c 100644
--- a/mm/hugetlb_cma.c
+++ b/mm/hugetlb_cma.c
@@ -249,6 +249,7 @@ void __init hugetlb_cma_reserve(void)
 	order = arch_hugetlb_cma_order();
 	if (!order) {
 		pr_warn("hugetlb_cma: the option isn't supported by current arch\n");
+		hugetlb_cma_size = 0;
 		return;
 	}
 

-- 
2.56.1

