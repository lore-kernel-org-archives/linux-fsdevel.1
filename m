Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531283;
	b=ot4kHivncLLjdivlGLrXSEr7LHlGz6/XFRrUSvcDTjPzTBJja431zaMsQRaKS5NHHK1+
	 GzV0VrHBOBgSRpElToAzqW54O4BexwCkhzwiJxQCqiKlZ3kvJndRfJ3tsLlpZsEVsVxoV
	 WVGDh55QYzlLsh9ZkJPw+cwO0dpbz7peTb0khmoIv7cApz8uNdW8Eoa0cvhT0axxrqIJ+
	 rLO4kfgtmOTDF/+KCjV/O2UJULZHBGG+AgMbjPazVoO8f/Sx+YgrUNUUp1DZOtks7Bvfg
	 QKmfBYS9h2Y/HKz8IStVtSyrhpufTq8r59af4ITtYAwAyvTxBPpDjPtZ/1e1ZIeMcmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531283;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uu7nSqJmJRY1qrSO3b2eYLiT/xTPIsg0h1JonsWG9N0=;
	b=yw5Sbz6c1ls12ZigzMoe5W/rIrai9JgKoE5NFkHAUFO/19H5/8xyg4a8gCCcl6sU2m+8
	 L5juZiT27UxrivMKBVohoMyEMdJtjChxAexKG6sVsozuSraq/CWKuUzsbZNkf/O1CYR3W
	 Dysu2e6I8T/4SZWVB3OAHyMKcfIjr0E3epOetaCbxKro1Eji64Ua4RM87lbb14HC46zxv
	 lp4TO//yPc4wNAwSY8qGrLLo0RN9Rc2MANqPyxso4Y+gsOcJr49aN9sHY0jQofFQ+5QeE
	 3MoQp+lTWTumzLrK/bN2LoI79HyEBpkBLaOH5c2fQ0oYZYS1o1wV4Y2nfTx3bFQ4Sfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQLdoiYP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD81606A323;
	Thu, 17 Dec 2026 18:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQLdoiYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3311F000DB;
	Thu, 17 Dec 2026 18:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531283;
	bh=uu7nSqJmJRY1qrSO3b2eYLiT/xTPIsg0h1JonsWG9N0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jQLdoiYPXS/LoDxDjn/48pxMCeyRWMGcNlpobWZhBWCCeC2wWfI4GnmkXAM099mrc
	 qIpXNKng19MdwobHx0ZSZw2K3FgtoanWxA/OMrQEQnTM8aGr/K4Zs+ICE6NR59IAbE
	 wRZNR8kvMqDRMytGRscM0Cg9zqxUnruE5wJ8cvAXCZD2QSC0Vtu/YkJh47YtvlN9uZ
	 OhOYXojYuSlIvZWp9ggYfU+jr5iLTx69ajFQCHjCLQHWUen//C0gTS4fu4+043a4z3
	 o8/bbVBf7We6xHz9GunardWwqTIP0B6QN/PJOEMghvlz3s7czyZNc7f1EJjwDUn9tG
	 1lHWnIlK+4v5w==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Thu, 17 Dec 2026 18:14:17 +0000
Subject: [PATCH v2 4/4] fs/proc/task_mmu: do not read young/dirty bits of
 non-present PMDs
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
Message-Id: <20261217-sashiko-bug-fixups-v2-4-87011d1a841f@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
In-Reply-To: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1942; i=ljs@kernel.org;
 h=from:subject:message-id; bh=r/vLhK7NkzY1arn6+SKFWxbueX/wx4fKtQV9vRAGUh0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJV1GrvdzUuspDe8vBibe4Dy9+CyX75ct/mT9d/zSKur
 dr0edK6jlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAExk6X6Gf1bKOpEH7Gb51v0v
 v6/aJBHw7VJneXjxWoPT25zeWYkZLWH47znhCUNme67X995VX9cFNX+6o/ltdsOjOUzO599G7G5
 hYAcA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

smaps_pmd_entry() handles both present huge PMD entries and non-present
ones such as migration entries, but invokes pmd_young() and pmd_dirty()
unconditionally.

For a non-present entry these bits are not meaningful, so the referenced,
dirty and lazyfree statistics reported in /proc/$pid/smaps[_rollup] may be
incorrect.

Fix this by only reading these bits if the entry is present, as
smaps_pte_entry() already does.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: c94b6923fa0a ("/proc/PID/smaps: Add PMD migration entry parsing")
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 fs/proc/task_mmu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 3c44997b0644..0e883a835f41 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -1014,13 +1014,15 @@ static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
 	struct vm_area_struct *vma = walk->vma;
 	bool locked = !!(vma->vm_flags & VM_LOCKED);
 	struct page *page = NULL;
-	bool present = false;
+	bool present = false, young = false, dirty = false;
 	struct folio *folio;
 
 	if (pmd_none(*pmd))
 		return;
 	if (pmd_present(*pmd)) {
 		page = vm_normal_page_pmd(vma, addr, *pmd);
+		young = pmd_young(*pmd);
+		dirty = pmd_dirty(*pmd);
 		present = true;
 	} else if (unlikely(thp_migration_supported())) {
 		const softleaf_t entry = softleaf_from_pmd(*pmd);
@@ -1040,8 +1042,7 @@ static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
 	else
 		mss->file_thp += HPAGE_PMD_SIZE;
 
-	smaps_account(mss, page, true, pmd_young(*pmd), pmd_dirty(*pmd),
-		      locked, present);
+	smaps_account(mss, page, true, young, dirty, locked, present);
 }
 #else
 static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,

-- 
2.56.1

