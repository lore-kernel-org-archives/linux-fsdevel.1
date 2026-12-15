Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344644;
	b=1CLTBvbEiqCdf2vTr5r0UI14RLVCc/76EbVUGUgjmplqGAH3/CK9hGJlAMF9Qz29YghQ
	 AjK7YKJhmjlXXXxoh4PLWleSM6oTIiR+jTVLXR5eHZ0XbrIA7LtSc8oK7+Nau01uQM2FF
	 4+VUDKnMSIfnAjDabsfe40pEPGuDKGBnfnsX7txTqiBmiC2QiKBvMlzABukdcp55MISRn
	 paBsx1sDNvcW8viCBiZaHqC4QTXqxU772F5OkwD2sUKsLLg4cx3zh3EbhEhb52VFV2KPA
	 fSqZSV+pXHNeKIN1xueaxyI5w6UjQkGMlOA1rT9a1aUVac909OuzGlyvVFxFeGFKZew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344644;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=O3i1+71/hVoKWeFiD3MBodRoOBG3cptGwH9QbkREu/M=;
	b=WaSWJyoszNpvHBBiL9f+WHU4l5OoRNeldELkfacZRVkgmPLM5Nv9sqmikPyesOyyaMRK
	 ubTpJUpVDo+FPeVoPrkcYm+bj11LQBtYbh1qW+vn/e3HNeboznNCVJMQDR+sqRT+wSG47
	 XxCfmBAQfKg74GYFIjJ+erFFDbt7rwBlAKY8Poe0uOMyR0+yuPeCYVSpdm1OLlb+Ub4i8
	 6VVDCuAEFMG8uC+eurRd62Wc09nt5+pgeFBdJzdZEI6+svZD3J9wKoDCVQPIsLXmiT/VN
	 SE/mSC6xdRhTWvFB8VaX8lwuzPkNhypIOV3mBGblTVO4lHua7ZtzQvuhGW8NucaHjpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSPRKiWt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD9E606A324;
	Tue, 15 Dec 2026 14:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSPRKiWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6451F01564;
	Tue, 15 Dec 2026 14:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344644;
	bh=O3i1+71/hVoKWeFiD3MBodRoOBG3cptGwH9QbkREu/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JSPRKiWtaizxpHeXbUMsVPm59/ZZwWjK7rGAxyelP+22QoR/ACChxGX3wCaRuCwfq
	 IUzSi3WFzZle+L4YSul9mdXEG5p+G8gEpjwweOD+91TymgGeZDK6MmLEZzz7xyvhDn
	 ctYXE0+YG6+UlrZ+ioTcvcetfAmiR7tAviff0XeghDXKdAkIy6o8nU8ACOEh0q8lA8
	 YWmB23OTTVtT5xnlIYs9LCEQt8S9Sr8GJAk/pPgAdNEkPLL0nA+njcpGNPRwl8wWnU
	 AkyMSmYZ0MLfiOPwCxM4gVPzZqD8qkGuonEU/tOqF8MeFjvgT5lVal77D1J9riwCXI
	 TjHhcaA5aXV0A==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 14:22:47 +0000
Subject: [PATCH 1/4] mm: support PFN remap mmap actions on nommu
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
Message-Id: <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2226; i=ljs@kernel.org;
 h=from:subject:message-id; bh=fhanKn23CLDvbS1b+cWg03W5Q8V8UUov/wIXuOCesVI=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVfUtzYgwLfmmZBXDzsjXumCb61dptSbjEVWbBnoepd
 +Z1Jb3sKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwESOtzP8FWE69Oj3+RvaNXWR
 0h9fX2iMcFX5V8Qn+cfky2+B1JWsYYwMV3ZYurz7UrOqrbgn5emXileGhRrbX5robFzOtfaW/I5
 cfgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Commit ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
converted /dev/mem to specify a PFN remap mmap action rather than invoking
remap_pfn_range() directly.

However, on nommu, mmap_action_prepare() and mmap_action_complete() treat
PFN remap actions as unsupported, issuing a warning and failing the mapping
with -EINVAL.

This is despite nommu providing remap_pfn_range(), which simply checks that
the address matches the PFN and sets the appropriate VMA flags.

As a result, mmap() of /dev/mem on nommu, which previously worked, now
fails.

Fix this by having the nommu mmap action handlers invoke remap_pfn_range()
and io_remap_pfn_range() for these actions.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/util.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 8073af6708fb..f918d4f47e2e 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1600,14 +1600,14 @@ int mmap_action_complete(struct vm_area_struct *vma,
 	return mmap_action_finish(vma, action, err, is_compat);
 }
 EXPORT_SYMBOL(mmap_action_complete);
-#else
+#else /* CONFIG_MMU */
 int mmap_action_prepare(struct vm_area_desc *desc)
 {
 	switch (desc->action.type) {
 	case MMAP_NOTHING:
-		break;
 	case MMAP_REMAP_PFN:
 	case MMAP_IO_REMAP_PFN:
+		break;
 	case MMAP_SIMPLE_IO_REMAP:
 	case MMAP_KERNEL_PAGES:
 	case MMAP_DISCONTIG_KERNEL_PAGES:
@@ -1628,8 +1628,17 @@ int mmap_action_complete(struct vm_area_struct *vma,
 	switch (action->type) {
 	case MMAP_NOTHING:
 		break;
+	/* Simply use nommu helpers in these cases. */
 	case MMAP_REMAP_PFN:
+		err = remap_pfn_range(vma, action->remap.start,
+				action->remap.start_pfn, action->remap.size,
+				action->remap.pgprot);
+		break;
 	case MMAP_IO_REMAP_PFN:
+		err = io_remap_pfn_range(vma, action->remap.start,
+				action->remap.start_pfn, action->remap.size,
+				action->remap.pgprot);
+		break;
 	case MMAP_SIMPLE_IO_REMAP:
 	case MMAP_KERNEL_PAGES:
 	case MMAP_DISCONTIG_KERNEL_PAGES:

-- 
2.56.1

