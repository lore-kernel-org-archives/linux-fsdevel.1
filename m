Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344637;
	b=ycecEIZ1MDi7g8M1TISWD51+KXK7zJs0tZVHsJKLZptlAAF9xrUSzgad6zk69ddfdL/p
	 UVaS5U1Byi2uhydJ1Si7YWMK6df2doA1TWBNpjAJUo4WOagN6ibVoND3dRdW7jgnGBh+/
	 P9Q/cbJ9tG5skATcmDxEchQBkIWPi00TVUr5QaSLorlTNGqgdbqX+rnx/4Av1UkUoKSnL
	 lhq2DfS9fw5/qqHvkZtvawAqvbHcNyTmCQAc/Xp3lONQbEBC9cE9lsRsYze2pk7uQ4S2X
	 cE8ON11htyCNnnc5OkgXm3bmpxwp7Yj81VjUfrK6OyitDiH5f4YBzN4FbzpSf1Yz92A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344637;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Patjl2LJ5qibv2ZILRafv7PDllBadQ1MNI3Aw9DgOoE=;
	b=RAFERug1rv+/98DqdIOlDXG9e/7ZExtUKeX7BXbQwEESV3SekGpUV7NBGk5JeUeVftdt
	 en0KoG953zwqv/Zo/XYcjPQYNbuwCv1LQvylJSH+oA6XAiMZ3v3lRyGp8v+xIFWgfujiS
	 YqIhZHMsICIvojKPvGkEBYoSEdr4SM9LimavBQRC/Nui92YFlnMSBV2jFVODb2wuBcQ3E
	 VUJ3yJRdfUdL42RujNlMe6RwNK7bdYoLIMW9wcQnGF+0uDU+7wmkiNqO4sG+cnC5yPi75
	 Skr4kZZjriq1T0pI8CNhcXsyc5c7TdYYcIqpeBigz7hcTCmAnLCM9ZYuwLOZJPEAWjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXOmWeDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A47606A31D;
	Tue, 15 Dec 2026 14:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXOmWeDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 070851F00936;
	Tue, 15 Dec 2026 14:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344636;
	bh=Patjl2LJ5qibv2ZILRafv7PDllBadQ1MNI3Aw9DgOoE=;
	h=From:Subject:Date:To:Cc;
	b=NXOmWeDXa3O1zEth2tAACiYXUbTjhig9Ntpwyg+WrNaCjdVpuVgWDQ+E/C4c6lUDB
	 p8FryMrXf6F2x6Z8pEafc5tk49oPEJLRko+cgRsBf85B5I0qoq4018EbLu5cLtM6HT
	 ktn55is1XEzyHma4IJLcV4CNnMjjGm6mI9wuquba8f3R1YpJ11jr3Kaf8QTvkUg4MP
	 nY5xeebF9PDc2o8mtXVUH4CM/WtXoxyB6CiVw5Vvo++qeQx0s6jOySf1+jj38VuPax
	 +MZZ3swjef8ytQha6GV3NVksZv8BnUFyEeNg1TS9QrYAQG6PkZd/PS53GUumXsYdag
	 C7oiG51/1gHaQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH 0/4] mm: various sashiko bug report fixes
Date: Tue, 15 Dec 2026 14:22:46 +0000
Message-Id: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AE43WXEW6UDvRoaCSwSKId
 xd8B3gnTLKKIdKJLH81XRdEcgVhnPtlEtYvIsG/fO28C2y9zfpbedgnTnrsm3GZmrqVNoR3NaI
 gbFmSHk/afa7rBt1RSNJkAAAA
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1164; i=ljs@kernel.org;
 h=from:subject:message-id; bh=sgOP9tQKJwinpM9daymSgJjNy5Oc5dYhhzqDHq73mJk=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVfUsKgoPZRJ88zBb7eWDzaa6P5Wu+ccYdVd7utbenb
 w3D15oJHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhItyfDbzaHy9mWx1zUGP7c
 nCTP/7NZ59qc3kP/w2Nmea56tPDFlHuMDNtvf/s45dcVD3+ZadIWrw3mbVfolOv/07G98MXkqjU
 RsRwA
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
Lorenzo Stoakes (ARM) (4):
      mm: support PFN remap mmap actions on nommu
      mm/mprotect: do not add error to page count on page table alloc failure
      fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial hugetlb page
      fs/proc/task_mmu: do not read young/dirty bits of non-present PMDs

 fs/proc/task_mmu.c | 12 +++++++-----
 mm/mprotect.c      | 25 +++++++++++++++++++------
 mm/util.c          | 13 +++++++++++--
 3 files changed, 37 insertions(+), 13 deletions(-)
---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261215-sashiko-bug-fixups-3f769e95584c

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

