Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126019;
	b=r3x5oykflC3Y36vH4A+6aFVjd+TKpufHKkUMFe2A9OxxA+2u9SFYZcX7wjH+pYiHiPvu
	 mIuPjjpEJAeZGKemBfPsTXm8ZK9PEm9CbZjtX75+8zt0oU1iEgl/KiC5gnPRf+5phijek
	 9fFm7L5Wd2YqgOQYeGSzc0Bj9surcqa1Etf4fEkxDzeybu27xcdk9BoT9XMyf5iEOa+pJ
	 Fmj75wsvtjT15/uSTr6O4aWWrG/wUf2GirbDS3j0WQwGEYLyTCaxojHmvS6gbsz5TIXbz
	 Hm0B+W8z3+HKHDCtL3GbL+KbV7qbnoeg4mq+RMlcZvaDgy19K2OGfdL3uRvjuv6HjaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=12DNwWtBr+4dQqIYdnBm2VjCqgsAdj2uSvISpF4ym9A=;
	b=MC50JyAhawTk/86VLAru6GASmqdExYYne4+mT7DCUTY7PEBj7EBg/bhvb3gSBpLKm37X
	 vySWNh7+fJgnh2mMYrgOboGdbJTAe4DO9bknAN6v27a5AcMRjfja1v+4Rj5STtUMMjenh
	 aGDttPMMPdlK1sWDIJs4jyHYtP80+rtndFMvtEEg2Eao6fXmiQMfPBdmm/2k1nviyQEJX
	 muHRm25wm/1J9UplNKYWK0L+jH86yLA2mLT1d//cKywfDHBLBYkfCgNf/jAZARljgJeOq
	 1Z7OhtmIaiK1C3poSX4wcpd0oNDx9K/6HEKNsn5jO8TmAv9kjN1oQugzVoSEg+CTSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UJF/RqNj";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C9F606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 11:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJF/RqNj
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso5392256f8f.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 03:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126017; x=1796730817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=12DNwWtBr+4dQqIYdnBm2VjCqgsAdj2uSvISpF4ym9A=;
        b=UJF/RqNjfbMBp+ty7C3+PuOpO7jzqgQf30fBs94gYDLl3pbpzbanNokvg+xNrIUe2d
         ne3ZjE3aGso23L/Wk/ZM7m1eji1kXlsPIlCkuM/DcgsHcR76vC6dxdULZvz+mtk3CcS6
         DHncDscEaULZ1hGEojFqtSoBNIXiJmqGH1yC+sReS5ePmuOTdyHLRD+xokWiP9p7u2OC
         hJmmNJTCZta1bOGWfHnne9YVzXMCSDHFuwQ2HW/YOQwxMn9Ura0RtjxUN+MLbalRobMO
         LXFcdwfJHK8YtiY0l40YJpvQu8hG+nuuVyvsip1ChotPLfAVk5YU5WLElpoChlO1DZ4s
         15Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126017; x=1796730817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12DNwWtBr+4dQqIYdnBm2VjCqgsAdj2uSvISpF4ym9A=;
        b=HrIRoK55H2GIPtG6VEmUpnAiUybNZnbY4XvO+VZf02NAlcnUJVj6BpLEAFO/XUzPWR
         9WGnt6nUUUkImTYKAxASoeyefajtzzjmq1DXFIas3Y//fpzkM4nqhJyEJwfqlrLfDUMd
         Y/tWVbsFxZ8msly3mXZGmXAPEAyAKwpnzE7/lhldRn/qSnHQnLeQrwH14Rs1R5MPAqNa
         07kBfekjctNPQTOzd8vvchqaS2DAgzIy/YLnlC6QBv/SgDkBOhInnuOxhdVgfU45Hogv
         W8vLQxRXbG8xdRSzyr8AbmL8cd6mbSzpXhnT9HxZ9oGkyLoUL1ir6GXqwBnb2Xty6LD6
         xLIA==
X-Forwarded-Encrypted: i=1; AL+hErF9nkAzsSc2zi/pdFGCEDdCmwj9AC4f/Lkt/VCLvn0qm1axLMgBa7pxegzCzt18ZjS2dueXce9aYO4Nddlb@vger.kernel.org
X-Gm-Message-State: APuU4Z/OZxMJql5c0a+gaYoq15Y4brytbMDhVJiVD8NoNquEN0AmsQ4O
	HCjK0NpkkiVlVAxIWInc6UIzdTZ1xaSCkE+xCQiCunl40Ygonlc+YrN3
X-Gm-Gg: AZFdTZf+oyAh5JnGM3NbBX63MV3K49PxVuVyyeGf/Np9Q8l0k8PQRUapR5L59nN1xmw
	GcWMA+PvJCM79ZjnNIph/yLhZMvUrmHg9jdeAB/a2eRYXhGuBJbtAqZVXNFLUMCUSRgvJDhmQHk
	Yr0/GAQg02bfSylc+aiXK5RyD4LQNY60kWQEXcuSJgbovia18ChEVF0dDuSC4tvK8Ny/KlgFu6J
	waNyYQthOtqGs11bCky0W9ucDlTSYOYa38mcwyD6WvVGUyNmCID0Zqab7KihYKR5IWzmSs/as/W
	17FpMkaiNmnfgAlkojh2xCld/I9Ds93BixqCYDm34Resy/GpWdaj8fUQ70IuHo0FWllPLLgSRLh
	gk612t633Y7QvZF2oZwFLrIhZCx+81418o2QfNgJzvZ9f3H9Rej3t8nAqiVYRPR82uyjJSbrBT0
	fzzn3RMXcZJjTPndaQ820A9jtnSB0XeMxiwrKevtMgnFLm2tsRXAPdoMyaJ19Pi7UwBm4iLKlWM
	8iG/aqhnEeigC9g4KluAc+2q0dxYJg6C7GosfO0TaTuZaCxcIYZnzvQRcWUCNarHEtcAQbabv6n
	nGcEYdVDH+3OwHqMJS/eaC30eXu3UAt6BhjCYp2Dp1M013rUcFaQfn57+1qEUqGpkqg=
X-Received: by 2002:a05:6000:184a:b0:48d:fd4d:7fbe with SMTP id ffacd0b85a97d-4abad6a42f2mr80275988f8f.2.1796126016550;
        Tue, 01 Dec 2026 03:53:36 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:36 -0800 (PST)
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
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [PATCH v3 0/3] mm: don't allocate page tables with the folio locked
Date: Tue,  1 Dec 2026 12:53:18 +0100
Message-ID: <20261201115332.88194-1-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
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

David asked for the remaining places that allocate with __GFP_FS while
holding a folio lock [1]. The fault path and khugepaged still allocate
page tables that way.

Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
Patch 2 does the same for the tables set_huge_pmd() allocates.
Patch 3 makes finish_fault() retry the fault instead of allocating when
the page table went away after __do_fault() checked the PMD.

Tested on x86_64 and on ppc64le with the hash MMU in QEMU.

[1] https://lore.kernel.org/66e5f9e3-17d4-4635-8919-c67ed562f9f0@kernel.org

Changes in v3:
- 1/3, 2/3: rename nofs_flags to flags, one-line comments (Lorenzo)
- 3/3: new finish_fault() comment, best-effort note at the
  __do_fault() preallocation, NOPAGE retry in the changelog (Lorenzo)
- shorter changelogs, memcg v1 example only in 1/3 (Lorenzo)
- collect tags

Changes in v2:
- use NOFS in do_set_pmd() and set_huge_pmd() instead of preallocating
  in khugepaged and dropping the allocation from do_set_pmd() (David)
- finish_fault(): return VM_FAULT_NOPAGE after trying do_set_pmd()
  (David)
- drop patch 4
- rebase on mm/core.git for-next

v2: https://lore.kernel.org/20261127091344.113688-1-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-1-azpijr@gmail.com

Jose A. Perez de Azpillaga (3):
  mm/memory: allocate the deposit page table with NOFS in do_set_pmd()
  mm/khugepaged: allocate page tables with NOFS in set_huge_pmd()
  mm/memory: don't allocate in finish_fault() with the folio locked

 mm/khugepaged.c | 13 +++++++------
 mm/memory.c     | 19 +++++++++++++++----
 2 files changed, 22 insertions(+), 10 deletions(-)


base-commit: 89b4b2b15b2063e1bf593e609c3c63313b7ff160
-- 
2.56.1

