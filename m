Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981449;
	b=uURmgi0/OUAMnBIIKKqa93/JLo41k+H6Q7Oxh0rhE9c9fb1uXwjaJDJg60hGvyD2yq2W
	 tdRXS7P8vjXZweQZtnWEjQwGYOmf3+DTPzh0HSKB9OsO/qf6w+XwOTcyxcHMFfYWf1vV0
	 c5hCZzR/4rB+jMNmuDX4CYI2GdNJdCNPvePDPMQLdDWIhfTiTquet9PMrHVPr2yZkTXw3
	 w5JOIQJEEpU5VIJYMlus85Zn91pDCl7lVBC+/m18BfrGw6+9VOmGXcoxTM9Gt68EjQbnM
	 ad80HY5n/QQFsfyAUtn1ot1tMzIRCLN0lk4KsXrGUwvMRGKSynkc3kj+jfqPOQBOW7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZYBMB2iOuvwtNJYViBy9Z2IJIAGVxLWchuvsS2Y0vnw=;
	b=O3xKixuXmc8O0vnyFCKf9L/LwHlVZkULvUe3cD1wG2yZCt/cnh68Vu53mEMt44wi71Mi
	 gguilt4rwau/YKFILw1QNF5wLkXb1l1yGu9lxqLI0l2X7GlPAKOx6DMprvAhnW4vJmi1M
	 sp/gHpJj+RTcmKEsCjT+44lAZK+7Xd14f+3mRMP1Drx1WVjAGqlmtuA4N1nu2OEcNM+wZ
	 2FGbrlUM5FqJRm/fhFxWXISm4Slkbfo5GHbNE9fs+U7x747cTm78c/z0LdtgcWNQnfoIO
	 m17JCOweKBQA4bv4Bua+9GdZ4gIcvF3PLcQtg9wdzRWAA0GwTuAFttiuOwppYFsLKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wK29Rf0a;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF552606A696
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 23:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF552606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wK29Rf0a
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so12246805e9.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 15:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981447; x=1798586247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYBMB2iOuvwtNJYViBy9Z2IJIAGVxLWchuvsS2Y0vnw=;
        b=wK29Rf0aNeJ9hl+ZJswLpF7vVWWISYqgGXwjP4eupCYkoOphVKBGjahI/BBUqfvhrC
         nIpD7F6B3aQ+Okf4S2xXdmDFaavoce+JtIuyNe5YhLpiH+TBL+d2CRSBScxudLa/IXxQ
         dqIll/thAOwnFokBGcO1D2RdKA0Qf7RvY89pFtpt5Me7aMbJb3IXPUhcMP2BQZIu9+cB
         GBbs7mIHIyr9VUt8JYmJdbAhEDxFoAJG93cpMvGaz9iiOLQZeVS7rtyjRy3BzUxCyEWn
         yPCtmWf3Zj7mujAEmcWUUYKHv5iAL1kMGQPSUl8UK+t8zrZ/ODRgiIcCYWu8Op9Wqvln
         QV+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981447; x=1798586247;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYBMB2iOuvwtNJYViBy9Z2IJIAGVxLWchuvsS2Y0vnw=;
        b=KG3hTQDYzJnyxn8uoA2uizwc3b2vI3ktDQ685dcvH/+4oMuVPu2QtZxLlBiurVGpWU
         N9pgt5g4Aiq/x+JSeZ4au19TWJ1RW1xqLRqXhlUDZHiyHa78Jdkp0zI5pb7AAyvadt+F
         EBuZJV8yiSxeq5eRMCBEKNV99E5DCBXvDEVvF4pflYmTv+fqOxXidWWsNw4hLDW3BfVO
         qtj5Zp0y3P/5/L1XLS+0aNWX6aEWwcOSzkwSmsiyJnVOE3Ynq3Fnb6DuqHune2Al5Xf1
         LdcQ8w4OoDC46PAT1XuNTsOCdSTUfLzrRH4KgyrFcu45a2Q6lwIDs/8SGOOefpuipafy
         bd1Q==
X-Forwarded-Encrypted: i=1; AL+hErGSVZXA2CfmwYpjnGy2Y4S/eRdv6v/y5xI0ZKhjTdcDO0n64CJIlJ7FDJ6O7ihLdmWjnh3dBrQ/+wPmU5LK@vger.kernel.org
X-Gm-Message-State: AB4q+uFYC8slDex4XuJymIj5c02jpVmw5SgEMWkKpYGGOT4mCYQj+ZNi
	B+wE9ndWIEwVJDrXJXliDnI89nWHGrYOLlKaem+ujJiBzWacP/LClnNo
X-Gm-Gg: AZFdTZftlfhgD16oVkoMDSsGEaA73jPJjZLLd0XH/Iml/IIHmAwMyortZqIPc6EMcCY
	xqPSvxqBe7FPrmLzQgkIZcr77MjMabBA9M3+yTEJ4X+lAa+SGnhBOr4kiZbJWHf/IP6CvxnYkwT
	amhet9aAzfOxSIkqPx5PFUSPneMVp0V5itvWtC61iDqlSf++0yJk3HyLnY9zKmGLkRs8YM56f+v
	W1+pxoANztQowYI25lL7Hf9Hbor6Pjuriwv5jgij7wmj7Je94Y85BbcnY/vCL8i5+WCxGtDw1tN
	d5ee5a325wdGlZUatWBt7S1rWa+Q4QgpyqUAARBDm8aBJRutX3Aayq0dzOZkJITUzPS1jp65atn
	PoBbKZka/9osX8ormFvTMWxO5vzCR8GFLXVxId+EubwUGtbYJlrGZNX/C2wnQqW51MZpHlQqaJt
	TzqzsptUvxx6OowqCVMSLzAfrdqVERAIcixO0CjadNEkv8leKqTMF/hkkOOuefTmX1y44saUqVZ
	ilrjD7Hn93viaTt7450UJ+JEHmLkZznvW32KfdpKmv9Gkg6AhWit5yazkoyhMIOiTshOy3+e+6Q
	ZzUJKhbzHLaP8dHFqhgb4eZANWnv2shjRJfHf1c9BIKBYKJffc9JLMXLSzVUKy83bmf/qd0o0qA
	PcCeAAxqTbuZdwHl2uIqkxw2gApzMufG5mQ0R/RBpC4uWfB4xy6OSi2msTE4paCV/faMTOqtUjq
	vtFgOCc4k3CaauA8Hecrm2gWnr6aE4Ja0EP2ElyC7g3iRVDls9dU7HvYu9INFVaQ==
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr63253735e9.32.1797981447031;
        Tue, 22 Dec 2026 15:17:27 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18771863f8f.37.2026.12.22.15.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:25 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] fs/proc/task_mmu: avoid subpage loop for uniform PMD THPs
Date: Wed, 23 Dec 2026 00:17:10 +0100
Message-ID: <20261222231710.319374-4-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222231710.319374-1-colinwsnm@gmail.com>
References: <20261222231710.319374-1-colinwsnm@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In smaps_account_pmd(), when a PMD THP has folio_ref_count(folio) > 1
(e.g. shared across processes after fork or via shmem), the accounting
path loops over all nr sub-pages (512 on 4K x86_64, up to 8192 on 64K
ARM64):

- Under CONFIG_NO_PAGE_MAPCOUNT, mapcount and exclusive are already
  computed once outside the loop, yet the loop still executes nr
  identical iterations calling smaps_page_accumulate() for each
  PAGE_SIZE chunk.
- Under CONFIG_PAGE_MAPCOUNT, when the large folio has no sub-page PTE
  mappings anywhere (folio_large_mapcount(folio) <=
  folio_entire_mapcount(folio)), every sub-page has the exact same
  mapcount equal to folio_entire_mapcount(folio), yet the loop still
  reads page->_mapcount across nr struct page entries.

Introduce smaps_account_uniform() to compute the per-base-page PSS once
(preserving exact integer-division rounding without 64-bit division) and
accumulate the full nr * PAGE_SIZE range in a single
smaps_page_accumulate() call. Use it for CONFIG_NO_PAGE_MAPCOUNT and for
uniformly mapped large folios under CONFIG_PAGE_MAPCOUNT, mirroring
folio_average_page_mapcount()'s unlocked <= comparison so transient
unlocked mapcount races remain safe. Partially PTE-mapped folios
(large > entire) still fall back to the exact per-subpage loop.

Also widen smaps_page_accumulate()'s pss parameter to u64 and cast
(u64)size << PSS_SHIFT on the refcount == 1 / !present fast path, fixing
a pre-existing 32-bit unsigned long overflow for >= 2 MiB THPs
(2 MiB << 12 == 2^33) while accommodating (u64)pss * nr safely
(fs/proc/task_mmu.o .text: 28195 -> 28371 bytes, +176 bytes).

Benchmarking /proc/<pid>/smaps_rollup on a 256 MiB anonymous PMD-THP
mapping shared across 2 processes (128 PMD THPs, CONFIG_XEN_PV=y,
GCC 16.2.1) in QEMU/KVM (-cpu host, 2 vCPUs, AMD Ryzen 5 7600, median of
40 runs, on top of the preceding patch):

  workload             before      after    delta   (mitigations=off)
  pmd_thp_sh2_256M    0.123 ms   0.017 ms  -86.2%   0.110 -> 0.008 ms

Google Antigravity (Gemini) assisted with profiling analysis, code
drafting, changelog writing, and the QEMU/KVM test harness.

Signed-off-by: Colin Schäfer <colinwsnm@gmail.com>
---
 fs/proc/task_mmu.c | 74 ++++++++++++++++++++++++++++++++--------------
 1 file changed, 51 insertions(+), 23 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 1c58b6864228..d25ddbc6f902 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -836,7 +836,7 @@ struct mem_size_stats {
 
 static inline void
 smaps_page_accumulate(struct mem_size_stats *mss, struct folio *folio,
-		      unsigned long size, unsigned long pss, bool dirty,
+		      unsigned long size, u64 pss, bool dirty,
 		      bool locked, bool private)
 {
 	mss->pss += pss;
@@ -1011,45 +1011,73 @@ static void smaps_pte_entry(pte_t *pte, unsigned long addr,
 }
 
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
+static inline void smaps_account_uniform(struct mem_size_stats *mss,
+					 struct folio *folio, unsigned long nr,
+					 int mapcount, bool dirty, bool locked,
+					 bool exclusive)
+{
+	unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+
+	if (mapcount >= 2)
+		pss /= mapcount;
+	smaps_page_accumulate(mss, folio, nr * PAGE_SIZE, (u64)pss * nr,
+			      dirty, locked, exclusive);
+}
+
 static void smaps_account_pmd(struct mem_size_stats *mss, struct page *page,
 			      bool young, bool dirty, bool locked, bool present)
 {
 	struct folio *folio = page_folio(page);
-	int i, nr = compound_nr(page);
+	unsigned long i, nr = compound_nr(page);
 	unsigned long size = nr * PAGE_SIZE;
-	bool exclusive;
-	int mapcount;
 
 	smaps_account_common(mss, folio, size, young, dirty);
 
 	if (folio_ref_count(folio) == 1 || !present) {
-		smaps_page_accumulate(mss, folio, size, size << PSS_SHIFT,
+		smaps_page_accumulate(mss, folio, size, (u64)size << PSS_SHIFT,
 				      dirty, locked, present);
 		return;
 	}
 
 	if (IS_ENABLED(CONFIG_NO_PAGE_MAPCOUNT)) {
-		mapcount = folio_average_page_mapcount(folio);
-		exclusive = !folio_maybe_mapped_shared(folio);
-	}
+		smaps_account_uniform(mss, folio, nr,
+				      folio_average_page_mapcount(folio),
+				      dirty, locked,
+				      !folio_maybe_mapped_shared(folio));
+	} else {
+		/*
+		 * If a large folio has no sub-page PTE mappings anywhere
+		 * (large <= entire), every sub-page has the same mapcount
+		 * equal to folio_entire_mapcount(). Account the whole folio in
+		 * O(1) without walking every tail struct page.
+		 *
+		 * Because mapcounts are read without holding the folio lock,
+		 * use <= (mirroring folio_average_page_mapcount()) to handle
+		 * transient unlocked races safely.
+		 */
+		if (nr > 1 && folio_test_large(folio)) {
+			int large = folio_large_mapcount(folio);
+			int entire = folio_entire_mapcount(folio);
+
+			if (large <= entire) {
+				smaps_account_uniform(mss, folio, nr, entire,
+						      dirty, locked,
+						      entire < 2);
+				return;
+			}
+		}
 
-	/*
-	 * We obtain a snapshot of the mapcount. Without holding the folio lock
-	 * this snapshot can be slightly wrong as we cannot always read the
-	 * mapcount atomically.
-	 */
-	for (i = 0; i < nr; i++, page++) {
-		unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+		/*
+		 * We obtain a snapshot of the mapcount. Without holding the
+		 * folio lock this snapshot can be slightly wrong as we cannot
+		 * always read the mapcount atomically.
+		 */
+		for (i = 0; i < nr; i++, page++) {
+			int mapcount = folio_precise_page_mapcount(folio, page);
 
-		if (IS_ENABLED(CONFIG_PAGE_MAPCOUNT)) {
-			mapcount = folio_precise_page_mapcount(folio, page);
-			exclusive = mapcount < 2;
+			smaps_account_uniform(mss, folio, 1, mapcount,
+					      dirty, locked, mapcount < 2);
 		}
-
-		if (mapcount >= 2)
-			pss /= mapcount;
-		smaps_page_accumulate(mss, folio, PAGE_SIZE, pss,
-				      dirty, locked, exclusive);
 	}
 }
 
-- 
2.56.1

