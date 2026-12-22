Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981447;
	b=Rf6A/mjK+uaOgnHYiufI/5vNprYQbmVgMxaap9v7R66yTeQZaoWq0GXvT36KxJoGJ7tv
	 dltUGGLtfnXj6Mqy7tTclnHVe+ScN2inkbuXKmqUNTw2Pi3rz+PmFmg6QEs+4vOQPO8ZP
	 VE0QmgAUprlDPcYV8hfdFiyH/HblF3KFze23gIWWHiaA+w6t5fL+kwx7GW9diLBBymvwx
	 mDw/La2+s1ipggq9PJFyByzsxjo5vHSFabX1Ff+jDIwxb9CgLguO4QQOiGGoC9N+NfS6f
	 vCtrjQ5H2r6g5KMnsHmJ85jhywbupzMaF8Ivq9nQx+lbzedUAHTIRkafUGieCugzDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EPj9SqJZU9vJSh59cfoWcHaDtxJUOttKTo7/l7eJ8xs=;
	b=xtWclhphQrVEwiNN2XROtHhO5aeH2SlV75WTNqEc1UixqkUqeNmy8KhZEPIcF1zyGKov
	 7WQGzNwB9v3QzOGR9VgRKN19Dxj3FzfgaEp89m8MN/kKYTCjet3uIRtNogCMU/E2ELsiT
	 HGamyACJ/RB/Tx5/rTfmCg2y5a5siupjevhBtVShwLKiYlmcj3ARgndQylVwMgTJg9jQO
	 mVyITaCxY30H35YMHv48hbLOSJ09E5JrRTQnT4f5nxpNHKi7DwTpDYvRV5xDQoKiuOuPC
	 xbpgQRmsM9FIw9icy9bFxAEJXXFBfIu31vBsC7FwoN8L5/oyyOeS+H54pz5F9oIr4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4c9npq4;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365AF606A688
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 23:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365AF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4c9npq4
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso674707f8f.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 15:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981445; x=1798586245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EPj9SqJZU9vJSh59cfoWcHaDtxJUOttKTo7/l7eJ8xs=;
        b=C4c9npq4dV62ikFp0svroMVasM3QnBK8sba484zDnYVQutN/1f0VOBVYV48WvnmY2l
         Ib9YZ4IzLfVgdUAfWjSTLaqIUR/C2+urf2Gf9pGqtYR6MrfMAseC3jff6NpsXj9G2i9D
         DNpmG1gq5GnMGLBsxD7AOVLhBXbrt/TS1wKdWSj/ZKwsZJoOA5plFawIXtBl+qQko9fl
         OoVKKagJMPQXZBHj0g1zefdB5BkP5bQFw9rNeoZhSe7WIxLB5Y0Oc1nrndkrq3kZvXMc
         gBrTJPJHP5yDvsPRbDFuSLVTk4dvwqQ6SeX5aMSMZtkGTT01jxcPxRVvmL89HE9ePCHP
         xxZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981445; x=1798586245;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPj9SqJZU9vJSh59cfoWcHaDtxJUOttKTo7/l7eJ8xs=;
        b=2jjvYgyp5rqtC48hi05hszqqU7OAL/ThiNJmlEm3XLYhr9tvynSOqBbUXL8VXnsCXJ
         udKEgYtP2OrFuM5NKjkVVQJ6xZyK1hJkm5r+Qg2FAv5RsDscK5J8LoYbxnWiONROOGGy
         smwrMDt0CFEzyg4lpTjDiRaX+JguwRRgDhHyzC7wIVWBYMhA0CtAcTZa6arp2N05zJKM
         lVWnsFFY71/J24gWhrg6VM1+7gwbJwJIXkymy3SnVt0HcBdWrtpLCg6ecZRfFxaMai+W
         TS+s+w1uxGqNlAjZezNm+7AW7aVrLQkcKL3nuiSPI6nKJu3gguSmFmpon+tJk16WL0pD
         7s3Q==
X-Forwarded-Encrypted: i=1; AL+hErEZyEoFD6Y2naC/ShUMckiR0qYEIfA4O7pbCiPG16SXt6ZR+fVDlcciAwS/XKhj8rHfEG6q2NOy0JztuHb8@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ9WzdyIZcfALop9WOpjqQNDYyhSfbuYzd7TdlDMZCc9MTgOoz
	k/NNZCLPtyinOjic0T44Qtk6rFxcr/aPpCKW8DOwE0Lgdn5OuS3TFIIv0jyWLr4g
X-Gm-Gg: AZFdTZfQzBl6sRi6RXknHH0DvGEI0BJ+zMV9gkzPF9bchLQaJ5YPb3CL/ZZnB30GbwR
	mQ65gj24MnAO8iclii8Dl+WniPYZY90uxSSxdGxVse3m4uXHsC/SybJgzWO7LeCQBYzQMX4N4sU
	eC3extLxZXlFpyPwUXckIrd/xnxMW57/XSQ+g3Xz3jOKXW1rMokk9L3T+9qwXhX2+VXd+/XtSJp
	KBGT+aWEPgYOaYEbRl7TUr9VOYXh67qZJNJ4BLZRMCDQRh/MdXccysYbyn6bbaZYSYvVbmIhY+M
	ufFazfYFZTVnHWOOyowBsI5VMSAORq1YGYM0sf8I5Vrx79IKmrPoczOM8Ighxz/0FcifqNbleYR
	gAxVFJ+8jFBx6TRfNlzrLtdH7QNIPcjxwHJR67cFLwyvQKfEYbt0fyP9+ISCUxunYKDE2KBymAc
	ki27T78UUwBQ86VbFdIapssi8R73Atb3Q+Pkyf/0SZzPqCpIe/4p9PUcVn7jufHDReERKyhIrpw
	jcC0IAB3PpO9iRrlL+ZyjdTaVbsWhwSHANmQGBKTHIUoJoSAim2LHP16Q9ABXVgr6Kqn47ZY4KX
	sBPXxBRnjfakAAPikiSl1dsjoGO5v+tpo7GIiGihVIF1cNW7mTnNPyrfGhgUgSjLLq6DaPyqlbe
	gne4pvUfKl4yIXDDt/2ZSxPdiISp2upXeZLRs9qhYIHyrCf6kHrEQJzsmmuwFPESBK32plHie3H
	zsoI5cLJvEYdwk9Pv2ENi3XRmOTN0r4zlqLTBOnXbh6dG9nr7ZoeW/kv2NI198kbPJjBRehMIO6
	qQLe7CpiCk=
X-Received: by 2002:adf:f00f:0:b0:4ef:debc:4030 with SMTP id ffacd0b85a97d-4effb7a5b2bmr5243816f8f.7.1797981445469;
        Tue, 22 Dec 2026 15:17:25 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18771863f8f.37.2026.12.22.15.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:24 -0800 (PST)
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
Subject: [PATCH 2/3] fs/proc/task_mmu: split smaps_account() into PTE and PMD paths
Date: Wed, 23 Dec 2026 00:17:09 +0100
Message-ID: <20261222231710.319374-3-colinwsnm@gmail.com>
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

smaps_account() serves both smaps_pte_entry() (single PTE,
compound == false) and smaps_pmd_entry() (PMD THP, compound == true).
Because the shared function carries the compound-page loop and multiple
smaps_page_accumulate() call sites, GCC emits both smaps_account() and
smaps_page_accumulate() out-of-line.

Every present 4K PTE in /proc/<pid>/smaps and /proc/<pid>/smaps_rollup
therefore pays two out-of-line call/return round-trips (each hitting
return-thunk mitigations such as AMD SRSO on x86_64), passes
smaps_page_accumulate()'s 7th argument on the stack, re-tests
folio_test_anon(folio) across the call boundary, and executes the
compound-page loop boilerplate for nr == 1.

Split smaps_account() into:
- smaps_account_common(): shared size-dependent accounting.
- smaps_account_pte(): loop-free single-PTE path with a single
  smaps_page_accumulate() exit, marked static inline alongside
  smaps_page_accumulate().
- smaps_account_pmd(): THP path under CONFIG_TRANSPARENT_HUGEPAGE.

This lets GCC 16.2.1 on x86_64 (defconfig with XEN_PV,
STACKPROTECTOR_STRONG, MITIGATION_SRSO, THP=madvise) inline the PTE
accounting path into smaps_pte_range() without __always_inline
(fs/proc/task_mmu.o .text: 27843 -> 28195 bytes, +352 bytes / +1.3%).

Benchmarking /proc/<pid>/smaps_rollup in QEMU/KVM (-cpu host, 2 vCPUs,
AMD Ryzen 5 7600, median of 40 runs, on top of the preceding patch):

  workload             before      after    delta   (mitigations=off)
  anon_4k_priv_128M   0.859 ms   0.568 ms  -33.9%   0.235 -> 0.171 ms
  anon_4k_sh4_128M    0.892 ms   0.599 ms  -32.8%   0.252 -> 0.200 ms
  sparse_4k_256M_50p  0.891 ms   0.598 ms  -32.9%   0.244 -> 0.216 ms
  shmem_sh4_64M       0.452 ms   0.297 ms  -34.3%   0.124 -> 0.098 ms
  pmd_thp_sh2_256M    0.396 ms   0.123 ms  -68.9%   0.149 -> 0.110 ms

Google Antigravity (Gemini) assisted with profiling analysis, code
refactoring, changelog drafting, and the QEMU/KVM test harness.

Signed-off-by: Colin Schäfer <colinwsnm@gmail.com>
---
 fs/proc/task_mmu.c | 140 +++++++++++++++++++++++++++++----------------
 1 file changed, 90 insertions(+), 50 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 876fddc7afcc..1c58b6864228 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -834,9 +834,10 @@ struct mem_size_stats {
 	u64 swap_pss;
 };
 
-static void smaps_page_accumulate(struct mem_size_stats *mss,
-		struct folio *folio, unsigned long size, unsigned long pss,
-		bool dirty, bool locked, bool private)
+static inline void
+smaps_page_accumulate(struct mem_size_stats *mss, struct folio *folio,
+		      unsigned long size, unsigned long pss, bool dirty,
+		      bool locked, bool private)
 {
 	mss->pss += pss;
 
@@ -864,19 +865,13 @@ static void smaps_page_accumulate(struct mem_size_stats *mss,
 	}
 }
 
-static void smaps_account(struct mem_size_stats *mss, struct page *page,
-		bool compound, bool young, bool dirty, bool locked,
-		bool present)
+static inline void smaps_account_common(struct mem_size_stats *mss,
+					struct folio *folio, unsigned long size,
+					bool young, bool dirty)
 {
-	struct folio *folio = page_folio(page);
-	int i, nr = compound ? compound_nr(page) : 1;
-	unsigned long size = nr * PAGE_SIZE;
-	bool exclusive;
-	int mapcount;
-
 	/*
-	 * First accumulate quantities that depend only on |size| and the type
-	 * of the compound page.
+	 * Accumulate quantities that depend only on |size| and the type
+	 * of the folio.
 	 */
 	if (folio_test_anon(folio)) {
 		mss->anonymous += size;
@@ -892,51 +887,54 @@ static void smaps_account(struct mem_size_stats *mss, struct page *page,
 	/* Accumulate the size in pages that have been accessed. */
 	if (young || folio_test_lru_refs(folio))
 		mss->referenced += size;
+}
 
-	/*
-	 * Then accumulate quantities that may depend on sharing, or that may
-	 * differ page-by-page.
-	 *
-	 * refcount == 1 for present entries guarantees that the folio is mapped
-	 * exactly once. For large folios this implies that exactly one
-	 * PTE/PMD/... maps (a part of) this folio.
-	 *
-	 * Treat all non-present entries (where relying on the mapcount and
-	 * refcount doesn't make sense) as "maybe shared, but not sure how
-	 * often". We treat device private entries as being fake-present.
-	 *
-	 * Note that it would not be safe to read the mapcount especially for
-	 * pages referenced by migration entries, even with the PTL held.
-	 */
-	if (folio_ref_count(folio) == 1 || !present) {
-		smaps_page_accumulate(mss, folio, size, size << PSS_SHIFT,
-				      dirty, locked, present);
-		return;
-	}
+/*
+ * Accumulate stats for a single PTE-mapped page.
+ *
+ * refcount == 1 for present entries guarantees that the folio is mapped
+ * exactly once. For large folios this implies that exactly one PTE maps
+ * (a part of) this folio.
+ *
+ * Treat all non-present entries (where relying on the mapcount and refcount
+ * doesn't make sense) as "maybe shared, but not sure how often". We treat
+ * device private entries as being fake-present.
+ *
+ * Note that it would not be safe to read the mapcount especially for pages
+ * referenced by migration entries, even with the PTL held.
+ */
+static inline void smaps_account_pte(struct mem_size_stats *mss,
+				     struct page *page, bool young, bool dirty,
+				     bool locked, bool present)
+{
+	struct folio *folio = page_folio(page);
+	unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+	bool exclusive = present;
 
-	if (IS_ENABLED(CONFIG_NO_PAGE_MAPCOUNT)) {
-		mapcount = folio_average_page_mapcount(folio);
-		exclusive = !folio_maybe_mapped_shared(folio);
-	}
+	smaps_account_common(mss, folio, PAGE_SIZE, young, dirty);
 
-	/*
-	 * We obtain a snapshot of the mapcount. Without holding the folio lock
-	 * this snapshot can be slightly wrong as we cannot always read the
-	 * mapcount atomically.
-	 */
-	for (i = 0; i < nr; i++, page++) {
-		unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+	if (folio_ref_count(folio) != 1 && present) {
+		int mapcount;
 
-		if (IS_ENABLED(CONFIG_PAGE_MAPCOUNT)) {
+		/*
+		 * We obtain a snapshot of the mapcount. Without holding the
+		 * folio lock this snapshot can be slightly wrong as we cannot
+		 * always read the mapcount atomically.
+		 */
+		if (IS_ENABLED(CONFIG_NO_PAGE_MAPCOUNT)) {
+			mapcount = folio_average_page_mapcount(folio);
+			exclusive = !folio_maybe_mapped_shared(folio);
+		} else {
 			mapcount = folio_precise_page_mapcount(folio, page);
 			exclusive = mapcount < 2;
 		}
 
 		if (mapcount >= 2)
 			pss /= mapcount;
-		smaps_page_accumulate(mss, folio, PAGE_SIZE, pss,
-				dirty, locked, exclusive);
 	}
+
+	smaps_page_accumulate(mss, folio, PAGE_SIZE, pss, dirty, locked,
+			      exclusive);
 }
 
 #ifdef CONFIG_SHMEM
@@ -1009,10 +1007,52 @@ static void smaps_pte_entry(pte_t *pte, unsigned long addr,
 	if (!page)
 		return;
 
-	smaps_account(mss, page, false, young, dirty, locked, present);
+	smaps_account_pte(mss, page, young, dirty, locked, present);
 }
 
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
+static void smaps_account_pmd(struct mem_size_stats *mss, struct page *page,
+			      bool young, bool dirty, bool locked, bool present)
+{
+	struct folio *folio = page_folio(page);
+	int i, nr = compound_nr(page);
+	unsigned long size = nr * PAGE_SIZE;
+	bool exclusive;
+	int mapcount;
+
+	smaps_account_common(mss, folio, size, young, dirty);
+
+	if (folio_ref_count(folio) == 1 || !present) {
+		smaps_page_accumulate(mss, folio, size, size << PSS_SHIFT,
+				      dirty, locked, present);
+		return;
+	}
+
+	if (IS_ENABLED(CONFIG_NO_PAGE_MAPCOUNT)) {
+		mapcount = folio_average_page_mapcount(folio);
+		exclusive = !folio_maybe_mapped_shared(folio);
+	}
+
+	/*
+	 * We obtain a snapshot of the mapcount. Without holding the folio lock
+	 * this snapshot can be slightly wrong as we cannot always read the
+	 * mapcount atomically.
+	 */
+	for (i = 0; i < nr; i++, page++) {
+		unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+
+		if (IS_ENABLED(CONFIG_PAGE_MAPCOUNT)) {
+			mapcount = folio_precise_page_mapcount(folio, page);
+			exclusive = mapcount < 2;
+		}
+
+		if (mapcount >= 2)
+			pss /= mapcount;
+		smaps_page_accumulate(mss, folio, PAGE_SIZE, pss,
+				      dirty, locked, exclusive);
+	}
+}
+
 static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
 		struct mm_walk *walk)
 {
@@ -1052,7 +1092,7 @@ static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
 	else
 		mss->file_thp += HPAGE_PMD_SIZE;
 
-	smaps_account(mss, page, true, young, dirty, locked, present);
+	smaps_account_pmd(mss, page, young, dirty, locked, present);
 }
 #else
 static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
-- 
2.56.1

