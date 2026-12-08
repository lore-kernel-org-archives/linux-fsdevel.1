Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741824;
	b=mSB68OvROPZDoOy+tZo3pnlXeCrooJEjToE9jGN7m64tTUt0HeIyrm1XGFucbcSR86tn
	 O3XasixRMm2t9CwVy000M+yhoJuW0KgpOKc07WLzrs9uOh+Fh9AXs3IvKs6G8jrG8VOB7
	 95CELztFSkInv80b/Vop2BvJcRgsq6T0Dv1oZ6yo8aKVexv1aPG4LC2+ppYOMsKLAGcSk
	 AfPmCm0QkyZBH6z3ZdQT73RVsxZZI+GqUIJU+NRw4zOtDgI/XRZfGhQp3hP3/JABL88Ko
	 vlbqUhMXHxnbzThxxAu8bVHO616R9oyJThYr5sBzSTuEvqd0bYceCrlBBexc2iznb6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741824;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=J0MgTaP509DYwv3q1/QQDEJyDZ1V3VuHX5ITgsPQEvo=;
	b=EmJla87GKzO2u/dL3e0lq2jE/Qbc7o60xC8Ce2v5DjPXokR0+xH3GhzmCjVHqTL/eBPO
	 ndcuHEOwbmChz6Wd4v4qNlxzvVlh0s0QvbJRTRLZmKw8pSJWylVNSsP7ILmjkN22H1x/k
	 MpQVmZWrjg/MonreuDBceCY1ytNHeaX1a44NybKWTreAD5Vo0t01nIE2tN7D6bw5EOuz8
	 NQh8MVPVfhlqFk7Mz//6Lftl1vNQLXO1qDmB31W1ItwpwhnCrZV3RSsGwZ6RYKJjfCND6
	 NUbUmTbxTmsCyJ+CByoThmCPGSLPqZ8nQ4vqoqR5BsazCA43MeGRTFyixjp7xelZlzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuvHpbIy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD57606A32D;
	Tue,  8 Dec 2026 14:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuvHpbIy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134F61F0092B;
	Tue,  8 Dec 2026 14:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741823;
	bh=J0MgTaP509DYwv3q1/QQDEJyDZ1V3VuHX5ITgsPQEvo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cuvHpbIytDfHaonGK0dAnG6y6TJhw0bhzRb5IkXZByBWAfNP7lKoGxXN7zy2xeU43
	 0tdkqygGfgc0FirEiv7ARkJyZVpRfx+4VedmjLUZGAQW0VnF4MHai25nmYEB9V7u56
	 fsdssimaNKPrF6FzOl4fArNzwD8/dhAcOSd+6zKvwOVHsb+K5HmLwm1bHNo0+O+k/h
	 LQUhu1f0dhLQIIw7OzanB2cEoueke7OdXp6LgoxgfQPBGi3VAuqiUI9t1AwCCGPPjt
	 ZgmOhrSHufySf2IbCuQW8DswTOOp1VrA8QrNVOOdeVH/N0Mt6xkqqCz5hrpVSc8aJa
	 sUXHWDSnEWB1Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:19 +0100
Subject: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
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
Message-Id: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2011; i=david@kernel.org;
 h=from:subject:message-id; bh=f0mYkmIkqJJaDgyZ3tJbFGU6LDM+K2iMPpgw2heAUOE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJKXc1oQaN7o1r3l8YdGq6RcP8GSf2/XRIn/5i8gjc
 1eUVdfrd5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRNw8YGeaWvnI5clX3WuW2
 kMUsitnbI4rfzLjO9Nr23YezHx1+Ctxl+MNfJmQRmcwjZb8kpfNtWJvUjcgLE+3VLbg63wRXLMy
 LYgEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
between vma_prepare() and vma_complete(), and hugetlb_split() unshares
PMD tables in the PUD_SIZE interval surrounding the split address. When
we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
unshares PMD tables in all PUD_SIZE intervals that the VMA fully covers.

However, on ARM and PA-RISC, vma_prepare() takes flush_dcache_mmap_lock(),
which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
mmu_notifier_invalidate_range_start(), which might sleep. On s390, user
space can make ALIGN(vma->vm_start, PUD_SIZE) in hugetlb_unshare_all_pmds()
overflow to 0.

None of these architectures supports PMD table sharing, so there is
nothing to unshare in the first place.

Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
might sleep in atomic context, and registering a hugetlb VMA in the
topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
time with locks held. It doesn't make any sense to try unsharing.

Let's fix it by returning early from hugetlb_unshare_pmds() if PMD table
sharing is not supported.

This has medium urgency, as unprivileged user space can stall the system
for a long time on s390x.

Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA split, not before")
Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing mode")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 67b33d732e136..71916cb21a75f 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -7719,6 +7719,9 @@ static void hugetlb_unshare_pmds(struct vm_area_struct *vma,
 	spinlock_t *ptl;
 	pte_t *ptep;
 
+	if (!IS_ENABLED(CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING))
+		return;
+
 	if (!(vma->vm_flags & VM_MAYSHARE))
 		return;
 

-- 
2.56.1

