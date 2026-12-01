Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126028;
	b=kf7ae5SzDavpY2WQMzR2+s4ukPZ5znGh1gGG13+5p+p6y3JNlBW2AbWKvVo9zvSrYEhb
	 LqzTiw24HPyZcg4alj1sI5IAy6/vhh1/5SFPmsrTNmkvwnoJYTyuC02JTl4pqV6glGpBg
	 tf8rNhJnIacmscTJcCsOuHX9wjTm9GSGVVvWEK4gIM0iMAJwjYa6riX+1I3JiMId7O8YU
	 ExThnCTsKXpv8m+AFITphGGOfq13seEE859M506aDYmlaGP+S8DJYweHT5mX5reFbQbHI
	 HiY/yQH5N1iQvgCi+txDNcvtNWunGcamXk4jqLvHmnpqAVmlVqpt7ptnEEhZt1vt/bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnehWVq6hR6Jp/JweY5xLj78JtLI1FYbR99TEX3bGyE=;
	b=t1T4dU4gry84AHZNWsJYg85H1D7k29EYZt1swwaXgvQ7Z8w9BXQHkGmtdzrU8UeToEsO
	 5zO5Qkw3KnTgQSDevdmvBuOI/exiJT6oZ1wOqWF/zNJqDV7P34XiGfIDbBbrb795QpJi2
	 /xIwfwcDR7Q1SI3rdf3OYFtQNiJse4HZHlHnzuQcvWRYhxLH734ilHCr+9nozXvcCQsAa
	 kPttzEox5gRLjpCh6I0qBeBnv2tMjLaWtIt2Bgkm0vGXBai2+poD8lDuqulpsf9PaxwCg
	 9Z/7bv3B/9zkDMrl01X0ixi/Wh/fr+zPrPBeOTF/HrvxeFGYTrXZtguG9jffJKReuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8wmaCCW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B775606A325
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 11:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B775606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8wmaCCW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6012300f8f.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 03:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126026; x=1796730826; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnehWVq6hR6Jp/JweY5xLj78JtLI1FYbR99TEX3bGyE=;
        b=p8wmaCCW0x+97y9odsBwrFyZNICV52Prh5g6RHGEmECMnmFCoRG9NWYoFIX8/c/DfE
         KfmOke3gki3F/Zr61JwlW9l3kYfL2iPIpNX7rKYQVj2bUZIqIr17cKwMe87t1IoOp82P
         uKBrhB9s8L+DGAyvH0cKNkB8sI1sPR+NIPzr0t7oPB1TJF0L3RT4sSjA/57uKKOKIIZJ
         Dmeksur724rPi7PlpQ3HHqiUI2X0+ZUA82xgkFpuOtRmevMjLa9D4IvOVz2g34LZ28hW
         D8aYqalgWk50mHFQzSDSX+alSw7ml54kvDL9K7QD8be0jBaN250xeM2d1v+FrJGK0CWk
         kKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126026; x=1796730826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnehWVq6hR6Jp/JweY5xLj78JtLI1FYbR99TEX3bGyE=;
        b=ObJj69LPQ1/ULg5HT+GW2szqmpJsHOt+tFn+U00OwW5qH2ZiuK2dLL843ZOKBcUjv2
         DLx7wFVTfxWh2S42o2yrLKsZpVWu8T7qIfPl4gEdBvMrNb056kt9rn6fBtSll4WLDLb+
         gypJhwUcytvEldAt7Uf+nRqoKWUWL2erO8vT1Ntxr46PDJaRwpE4ZCjFo8VYysL4JwZ4
         gUeQwpE+fl/3t86HYhd3L8djoTjP+nV/iq09AQ+UtOHGc0grN9izVXuhu1zAObBlYW8D
         ZoagbqG4/gXMMduBOEOA3HZ7NT52Co5nNFUkh/lY0oNMtjCwTm0OiZcjDAYDagCouCTt
         k/AQ==
X-Forwarded-Encrypted: i=1; AL+hErGcTsRp3j/+gBbGx+A5dVr5W4sdI1ZaxsAOhggxOGluxLRJtBryRGB26SexVmMHxGHmscf2FRbXfk31OnUT@vger.kernel.org
X-Gm-Message-State: APuU4Z/IxTt6XIYD3ML4d2cpcO8FF/4wCm3sbTL70tdwm8i742NNwCfh
	F8dHFtsrbbC7L/hrHnG+TRnE1m8hrlPcwtJj77IT3msdCPpACx7vLgus
X-Gm-Gg: AZFdTZdTb8JZ74IF8P+Gw62pihiOw8RiHAzA9qKm60yfvq6mQ3fGxJ4wZh69P3IzoWx
	8SlsSjRc44deyxnVujF6t86iFC7X+vHcyB5dqO+hG7Fq02nO3ITnoiUwawM/6MlTVh/XbSYAb5b
	pNSM2DlYo8lJ2eegQugWXQA7ab1Cv90J2DeD5DuVKSq8EmsxaAlWRqRszwi6IAHjoIyulZd7xR5
	2FsqqTM37fjH3oHUtamhpmxJHre9nTAJNPVNMSMdwvmbRGP7C4tXa65oWTBb7kl/f8yG5GvZWVw
	iKVofuvOYXlIVO5gvexMXcRJc038/6guOMsCdj5GHpSCP5fc76UDIUzrYgszstsZaTMzIWeo2pz
	894eJK6aQez/JfEyu9GWxl64UoNGdETQ4FQJ+xFFjIQHfDnIBYavTiBJcdpgUJMqQCH7dh8CweC
	+VE5Np1vhK604Fan0mvD3voxkCP3IwjZiES6s318VUQGpH349RUuuyGHDFjOMGXtvW71wOy+X6n
	5gg2K5XeayDyWaMVinfK9ggQollpObXksMED5m63D+8dLtrizZOq53TxeKpP7w9fL8NuAwoC7ZI
	RIM709ApyqqAzzWt3ROfXd7dYeXAyhCmFg1f9DYo9Wh0FQ==
X-Received: by 2002:a05:6000:470c:b0:491:ed89:a38f with SMTP id ffacd0b85a97d-4abb04b0a94mr67958322f8f.23.1796126026283;
        Tue, 01 Dec 2026 03:53:46 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:45 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Zach O'Keefe" <zokeefe@google.com>,
	Hugh Dickins <hughd@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Rik van Riel <riel@surriel.com>,
	Song Liu <songliubraving@fb.com>,
	linux-fsdevel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] mm/memory: don't allocate in finish_fault() with the folio locked
Date: Tue,  1 Dec 2026 12:53:21 +0100
Message-ID: <20261201115332.88194-4-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

__do_fault() tries to avoid page table allocation in finish_fault() by
pre-allocating one if the PMD is empty.

However, it is no longer safe to assume that a page table found here
(thus avoiding pre-allocation) remains in place, since
retract_page_tables() no longer takes the mmap and VMA locks. If the
table is retracted, finish_fault() allocates one with the folio locked,
which can deadlock in reclaim.

If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
as we already do when pte_offset_map_lock() fails. The retry
preallocates the page table, so it only loops if the table is retracted
again every time.

Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- take Lorenzo's finish_fault() comment
- note at the __do_fault() preallocation that it is best-effort
  (Lorenzo)
- reword the changelog opener, mention the NOPAGE retry, drop the
  memcg v1 example (Lorenzo)

Changes in v2:
- return VM_FAULT_NOPAGE after trying do_set_pmd() (David)
- drop the ppc64 sentence, do_set_pmd() is handled on its own now

v2: https://lore.kernel.org/20261127091344.113688-4-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-3-azpijr@gmail.com

 mm/memory.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index aab038740a8c..4f4a11bca741 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5701,6 +5701,8 @@ static vm_fault_t __do_fault(struct vm_fault *vmf)
 	 *				folio_set_writeback(B)
 	 *				folio_unlock(B)
 	 *				# flush A, B to clear the writeback
+	 *
+	 * Best-effort: the page table can be retracted after this check.
 	 */
 	if (pmd_none(*vmf->pmd) && !vmf->prealloc_pte) {
 		vmf->prealloc_pte = pte_alloc_one(vma->vm_mm);
@@ -5997,10 +5999,14 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 				return ret;
 		}
 
-		if (vmf->prealloc_pte)
-			pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
-		else if (unlikely(pte_alloc(vma->vm_mm, vmf->pmd)))
-			return VM_FAULT_OOM;
+		/*
+		 * Page table retraction can happen after we decided there was
+		 * no need to prealloc and the folio is locked, so to avoid
+		 * deadlock against concurrent reclaim, just retry the fault.
+		 */
+		if (!vmf->prealloc_pte)
+			return VM_FAULT_NOPAGE;
+		pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
 	}
 
 	nr_pages = folio_nr_pages(folio);
-- 
2.56.1

