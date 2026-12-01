Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126025;
	b=rTm05QyuQ7san4Yj2gIFrOpaonioHhonLN2IXZ4LKnS+urc4EkmCdt5sMLXjG3PJlUzJ
	 acoIUO2zbNLl7DrA9/yKXbNaSkWJprNZwG4yxNjFkPTtdxzvLkujQScAYLytwTNViRRpY
	 TW7V3v9aOqcIFjOdLy9YddxGwd6k4Xr9vz0miZaykgk2haedDHnEeraORdcYH18QZlHi7
	 0PDxhaTWilG3mJIge1Mq2mE8EF72hPteJCBbZdlv36RtlENKyJqf9wLhN/xlm3fB7Jfjy
	 qiR60z7EPPSqU2Ue7n02s4JdO8jgI5LsH60YE4aGjlVo1hWAY8JpaoDVh9zZo9PYeGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6/mQszcsScWe1VAB1dOzq06IF2cleGbNvSwDxHXK3E4=;
	b=fSMUjoqddwGbgUXy0sJl6hgLhHVFHbIsF7Uyuct0/TNi7ek7fj0KpH/is/ZBv6HGmbcP
	 9uvXDVTu0mE+oRuQjvzpNPCDZUhgXWKGr4uH8c2ARdekgpBJ/i3qZSJxmbrHvZUdPnxZl
	 uBDyNgIYWNDoPeefMmEZtfh5gPZzmmHDrrhIlsKQ0k/U5bCxVX45oF+IyQ+XA3w5gXrtW
	 A8nlOb/rMiLxZokuvUqxWubsfJrXUubEngUnHKoJ1EtZUJR2qw9zBfyjisKeAsQ2ZLPuN
	 XS7+4BCSAStEGn9GLWF2Etkel5FrlnVrW5xPqsjH8R9Vm5m9ZWFS+k1iAW+YP7A/ECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBBT6Jn1;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3D2606A32F
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 11:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBBT6Jn1
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so80203305e9.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 03:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126023; x=1796730823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/mQszcsScWe1VAB1dOzq06IF2cleGbNvSwDxHXK3E4=;
        b=rBBT6Jn1S7R53A+3kOZRN62aSSlth1BecuuU+BCFxeadUU/C6M0G0dAyJm5C3WtqAl
         GUYkrT+rXKt2zF6cxNea8E4SrL4KhnKuNM836uyXZmImR4VvpZyO9fdNha4guta7+G5U
         sLHPyho2MARFEgAxY7D6hZ5/+CWlqufF0k3OSaoQv6qXXS4F0TFcn7QwzkyHJSZjM8xN
         AY/iz+8f0pT/LHrsfoBsiUSUqpxR4UV+Q7uwbKwx4HE37WwDtue1wmQ+jznvfXVwAQRM
         YdrerGa7eJqiUnt7AjeQDpvJRJlwT8bPox9Kv7KojP/izlt48COZWI8QwMpwsRnrwnHs
         sfbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126023; x=1796730823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6/mQszcsScWe1VAB1dOzq06IF2cleGbNvSwDxHXK3E4=;
        b=vTaOxP6eVLBPjhtQczPEVLvp0qsB/Qiyd+DPyNra/yBXPnkWsY3Kdqw11VBfO+yD43
         K7LK3eUVagrj1JhVFa/e0SzUvp3ls5dr9QQPWsXJp0CNcKVG5YAgYfRgZOJbFY/txYv2
         Ekn7dGrib1q9KXrmQWZCG424fdS57RN6T+XiNMjKMQ7rOEDSfH3LwCqIq9BjfX56EI38
         kzGz0La+WsIYPqEl+EWs4KONXd+osdN96U+pU3ZzCSF4caQG1YbnQYsnxl9PEjvvDRsT
         GGYnvENETRyqINDWaJ1t6NESITbY86PCOrO6CrbSMS0uWd0gvFQZbDk2LVPCGzCSloDc
         Tg/A==
X-Forwarded-Encrypted: i=1; AL+hErGpjnYs+fIapMt715M3NZ+dcQOJ+DYx2O0HTalkXS7kTqey2enBUGCIgfOCbBiyEMRX/Q3Z+KOIvqG/txRN@vger.kernel.org
X-Gm-Message-State: APuU4Z8GZljpX0zy8BAhD0QUdqQ4Kdj9djEyte2U2GPZ4b0GTVhYa+NF
	s7NS/m+NGZeozo4J04sS3JFss8pVEDPva1K7278AL4ZS+C3HWRQqpS2q
X-Gm-Gg: AZFdTZfH6lYgEL/Epv1shxUdEt/Fq9rGpOX9OsIadvHn34D7RwvAaWO7SKWNAPHG/4C
	iOr3tCSZFPJsMiGV496wTKgln6gR+/nNiikSC+Ket6DzDpFzsNO+jKy3YrkVInNesdUKHLP54Cj
	NsHrpGUZlwHAa+nRWj+TU6dTp9sDqJXzWFe6tX44Rm1kvqQtqNJVJgW6ibP2re4BHkUZMi6CMwJ
	J4WXZUA0vqTg736QlvXD/Wrxk1PswKq1TR0ZzWavNXRiyKT6K52hoqQoPG9olTIBjMgssAZNGok
	8N+pM+gPM24UQEs+kFeGrmyuo3ZYGHy1KuS4ACtPV8zpCT0MbxJ319Y8N0InMfdbnGrlsnVp94D
	2ylBaQCVBMkaND1xbkvf/k2qV83RDAd1Glwj71wjK1A47ecA0lLU9TVvpjFsTS1z4M7M6UXfemG
	Sde9PFynKeKa5rNXhCzHurHPojaJk+z1gb+ejeSBoJk8T7OCdFCuYyV4nEhNvDYyvX78qf3t7d9
	KKOUju0J7p/nl4jd6Bx02xbkiFaQuWSaV1GQfQe1fcfqkw4aFobQ8/XByl5n5F2+THkQIWbu1RB
	BgfV8ahGJNdYqy0cvsWiujKXw7JbyCeCqNwHD0EyUp4rxEKtrmDkhB/3t52Nq/L8IY0=
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bb8881fbd2mr736303325e9.28.1796126023044;
        Tue, 01 Dec 2026 03:53:43 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:42 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Zach O'Keefe" <zokeefe@google.com>,
	Hugh Dickins <hughd@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Kiryl Shutsemau <kas@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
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
Subject: [PATCH v3 2/3] mm/khugepaged: allocate page tables with NOFS in set_huge_pmd()
Date: Tue,  1 Dec 2026 12:53:20 +0100
Message-ID: <20261201115332.88194-3-azpijr@gmail.com>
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

try_collapse_pte_mapped_thp() calls set_huge_pmd() with the folio
locked. When there is no PMD table, set_huge_pmd() allocates the
missing p4d/pud/pmd tables there.

Allocating with __GFP_FS while holding a folio lock can deadlock in
reclaim, so allocate these page tables in a NOFS scope.

Fixes: f8a01513f574 ("mm/khugepaged: do not fail collapse_pte_mapped_thp() on SCAN_PMD_NULL")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- rename nofs_flags to flags, one-line comment (Lorenzo)
- drop the memcg v1 example from the changelog (Lorenzo)

Changes in v2:
- allocate in a NOFS scope instead of before locking the folio (David)
- the deposit table is handled in do_set_pmd() now
- new subject, was "mm/khugepaged: allocate page tables before locking
  the folio"

v2: https://lore.kernel.org/20261127091344.113688-3-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-2-azpijr@gmail.com

 mm/khugepaged.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 93d4a6f159e8..d7fd5e471783 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1839,14 +1839,15 @@ static enum scan_result set_huge_pmd(struct vm_area_struct *vma, unsigned long a
 	mmap_assert_locked(vma->vm_mm);
 
 	if (!pmdp) {
+		unsigned int flags;
+
+		/* Folio is locked, so avoid deadlock against concurrent reclaim */
+		flags = memalloc_nofs_save();
 		pgdp = pgd_offset(mm, addr);
 		p4dp = p4d_alloc(mm, pgdp, addr);
-		if (!p4dp)
-			return SCAN_FAIL;
-		pudp = pud_alloc(mm, p4dp, addr);
-		if (!pudp)
-			return SCAN_FAIL;
-		pmdp = pmd_alloc(mm, pudp, addr);
+		pudp = p4dp ? pud_alloc(mm, p4dp, addr) : NULL;
+		pmdp = pudp ? pmd_alloc(mm, pudp, addr) : NULL;
+		memalloc_nofs_restore(flags);
 		if (!pmdp)
 			return SCAN_FAIL;
 	}
-- 
2.56.1

