Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531265;
	b=fMPRpdH/A6LsiAT9NDDXjIYeXIt2Ni6zTrxtk5Tps507ys+93AhkFt3i5ZKdMuRLi5JO
	 jX/BxkY1ixSvFmnE32pXWyYaohVhdkEFC2xX2oPZBFb3t8eq1Hp3gaLMwTDGFxjlKRy8t
	 48+A17gLJgFhgX6scxnn3wnZxNpNdlirQvJmsxy0Na2HgcIWRdYsv2+bLcTwJPpOEiELy
	 Txf7x6tAFT7F7B8ZXZet9/khRemEVMPaQQwlqMvdceXqfA3WquSySDQALPS7yZjC/SHPL
	 gzxFbjDKevsDhiBPoTtNPApONtrh0v2tD7bDqIbXskDoTbb1IzFcUj3wDmkOUGFTkkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531265;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XT7M2sYIvxw981yUy+ZHlC1s87bSHPyhp/r3a2JfZLA=;
	b=e7BBZ41wbQjoc8cWYWuMTjdZ6ELVotTb4UI9ac5ZxhOxhc1p6bjj8lRF7y/FvSPHL/eJ
	 BHHcSImmwjQkBrtWH4GjfurWz53mNjGrw7CGhWb9ssUUUwyd4T9fWBrnDz9Hs7/i2tSak
	 zpPys+aoSxeKu95xHJuyXMvnIu3zHJLOpFv5h+VS3ks+CgHr9Bz+jey/UVK73mYKaFsve
	 S0rOZRLaBsHv6jUPnXk9CxMPzNPuUfiU/UcPOT8y0iElov0043svxN8AoFgLLdchVXCIR
	 z8ex8rOCGexzreRBxUgxRKajerneAVxsPJ+HM5978QRCvRkGolfDxBhuqqRkyqWYxKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BttLR3//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D834B606A31D;
	Thu, 17 Dec 2026 18:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BttLR3//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF1B1F000DB;
	Thu, 17 Dec 2026 18:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531265;
	bh=XT7M2sYIvxw981yUy+ZHlC1s87bSHPyhp/r3a2JfZLA=;
	h=From:Subject:Date:To:Cc;
	b=BttLR3//rNeE6gSjqWotdbsPptGVNKjMSh1lo2UybX6oZUs601Gtv5x06E/012wlW
	 /Utk3PqAtyxv78i/ejRoEDvxiGuIirWalbuKLlqIvq7DjfB0u0qjmAbBxPHoVJ0ItH
	 ggs0xBE3UTKbOA+ichsqz32qF1GMI5piCLghLFufSHyPWwoZn0N0ZggpboJHi+uDLK
	 E5m/Xda5L1OhFA3G0Wp24Aq9TM6X80OkVGaXGO82HQ+yitXpFB1yfYqva69opaXSZA
	 19A873isCZBFRfPBmx38wwlNZBOFvvYfyCNkJpWjF0HOpq3twkqyY8x/bCx3E/5nvJ
	 o680B2eBv8AYQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH v2 0/4] mm: various sashiko bug report fixes
Date: Thu, 17 Dec 2026 18:14:13 +0000
Message-Id: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NPQ6DMAxA4atEnnFFQvlJJu5RMVBwwKIiKC6IC
 nH3qhyg6xu+d4BQZBJw6oBIGwuHGZwyiYJubOeBkHtwCkxqCm10jtLKyFPA5zqg531dBDNfFpZ
 snlf3DhIFSyTP+4U+mkTByPIO8XM9Nv2rf7lNY4qVLTNPlbFZX9QTxZletxAHaM7z/ALWKD4Xt
 QAAAA==
X-Change-ID: 20261215-sashiko-bug-fixups-3f769e95584c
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1487; i=ljs@kernel.org;
 h=from:subject:message-id; bh=KroGmKr0B8K+SwAU3w2N5/HTJqMIAKSkczKizZOBhbE=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJV1Covlnx4ZLK6LsJ0td6CnUsSvmj8alfOuZaumbvcL
 49jdbdjRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACbyWprhryDf6o2KnSYmc76u
 nXlGzjmSdZ5H+NS2pNVP95+R64tSymX4X96WqtORX3prwvNSVafFn1qCd/5dIj9v/orGNLEs8b8
 HOAE=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

A miscellaneous set of sashiko bug report fixes, various edge case stuff,
probably the most interesting one is that I seem to have accidentally
broken nommu with the mmap_prepare work and seemingly nobody noticed
again :)

But that is fixed here.

That one is probably the only one worth sending out sooner rather than
later.

But since the merge window is literally around the corner, maybe
easier to just take all together then?

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
v2:
* Propagated tags, thanks Gregory!
* Updated 3/4 to use a stop field in struct pagemap_scan_private rather
  than checking for lack of walk progress, avoiding a redundant second
  walk, as per Sashiko and Gregory.

v1:
https://lore.kernel.org/r/20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org

---
Lorenzo Stoakes (ARM) (4):
      mm: support PFN remap mmap actions on nommu
      mm/mprotect: do not add error to page count on page table alloc failure
      fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial hugetlb page
      fs/proc/task_mmu: do not read young/dirty bits of non-present PMDs

 fs/proc/task_mmu.c | 14 +++++++++-----
 mm/mprotect.c      | 25 +++++++++++++++++++------
 mm/util.c          | 13 +++++++++++--
 3 files changed, 39 insertions(+), 13 deletions(-)
---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261215-sashiko-bug-fixups-3f769e95584c

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

