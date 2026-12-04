Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366447;
	b=2NUZNb7VwuLLFP8FrDcGyLMmQd67SS1EqgMx2K7VgHMT3Hb2Gx/SC7rcdmhOxj16sAWQ
	 zsq2TA6kjSVjFOja93KfspgrVOANh72DIr48DTmc9l9SajhLuv96dNgE5GlcN1Wmul2Bx
	 T+Fr9d5uaRns1dA+orvHwDzeC25lJIaoWkzllhUDjqm5kBW5TZdadSXCdLtucoUmTt+T4
	 FpIKKqUMiGjQwPV3dKymHQ9SzR7rK0WAAcHsORoYiYL2ljyCEqrdTrmKWreEeEuA5cYyX
	 eHTemy1Osm4hPEUyrE8Gk/Zi+QbnCKz1StSM5kshYZsLwqRxNlVGofyxg2n+GmbbUtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366447;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=wSkCZ9ZzOSPsW/VcTHD3+dANl64QHLisB++o0dg9p24=;
	b=LaOxxbr+c04rUmBsu5TmcHsLvT4pYlkiYVRzt9UoHv80gwxD3rnq0wLBARb5kpUj9iSo
	 pVq83V9FZ0C0GKqvegCgy0eb4kOoI+QGvN2gJLhy2pXtlgObgmGzhqGd6Q18cZEjEGow6
	 zZbCXyiHYD4iAVRi0ocCi/pdkvAfMzIGvxIaNzqg9Cshiqdmy17+NklfsNQ8SAq7+KFT+
	 OD4m/DxAR2XfQxHsARFtvHQm3ZxIC1qIHI7tGissPJncsT/9ro8fC1mil6yjuXnGu3y+s
	 aAf2Xl7b8LZZ7GUi5Xqa9pctdNdPIF+k9dRc1MpKshPLhUMoy+8Usv13+yPODvDfTIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T0Ft6Hl0;
	arc=none smtp.remote-ip=91.218.175.5
Received: from mta0.migadu.com (out-5.mta0.migadu.com [91.218.175.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0064606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 06:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0064606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T0Ft6Hl0
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0TjfBM4eSq6WHc2m3ZDDr2kzaIBFNyAVWZwOqAFOInM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796366444; v=1; x=1796971244;
 b=T0Ft6Hl0kLIKKBinhryyi3lcNtKj/fzy+bRIRUEPJ62WDKvi5uauonRsZL1+BOXP/lap163W
 gd2e0+LkviD/6jwEEYBr0QqKxQ/U09Ce2gbL8J67Y/ZWJ1XK8SAUZyayQXobIWmZ214N2PHlst+
 PcQAEI2G0Pcp7H3NALz8qrMs=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 15280984329fc7a8;
	Fri, 04 Dec 2026 06:40:42 +0000
X-Mizu-Trace-ID: 15280984329fc7a8
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 16/35] hugetlbfs: fix deadlock between hole punching
 and memory failure
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-16-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:17:51 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6055BAF3-0936-4442-95DC-C93F83DF98C9@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-16-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> From: Chris Mason <mason@kernel.org>
>=20
> Punching a hole that isn't aligned to the huge page size can deadlock
> against memory_failure() on a mapped folio at the edge of the hole.
>=20
> hugetlbfs_punch_hole() locks and zeroes the partial folios with
> i_mmap_rwsem held for write, following the hugetlbfs locking order
> documented in mm/rmap.c: i_mmap_rwsem before the folio lock.
>=20
> However, try_memory_failure_hugetlb() locks the folio first, and then
> collects the processes to kill under i_mmap_rwsem:
>=20
>    hugetlbfs_punch_hole()              try_memory_failure_hugetlb()
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =
            =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>    i_mmap_lock_write()
>                                        folio_lock()
>    hugetlbfs_zero_partial_page()       hwpoison_user_mappings()
>      filemap_lock_hugetlb_folio()        collect_procs_file()
>        waits for the folio lock            i_mmap_lock_read()
>                                              waits for the writer
>=20
> In fact, the documentation is outdated: hugetlbfs_punch_hole() is the
> *only* one that still takes i_mmap_rwsem before the folio lock. All
> other scenarios always take the folio lock before the i_mmap_rwsem.
>=20
> Only memory failure can deadlock with the hole punch:
>=20
> * truncation and hole punching of full folios are serialized against =
it
>  through the inode lock
> * unmap_ref_private() holds the lock of an anon folio, not of a page
>  cache folio that the hole punch zeroes
> * migration only tries to take the i_mmap_rwsem.
>=20
> There is no need to zero the partial folios under i_mmap_rwsem. The =
lock
> only protects the VMA tree and PMD table sharing, nothing about =
zeroing;
> the inode lock and the folio lock are sufficient.
>=20
> Let's fix it by only holding i_mmap_rwsem while unmapping the full
> folios of the hole.
>=20
> Update the documented locking order in mm/rmap.c and the function
> comment above hugetlb_folio_mapping_lock_write().
> hugetlb_folio_mapping_lock_write() could now take the lock
> unconditionally, but we leave that for a separate change.
>=20
> The order of the folio lock and i_mmap_rwsem now matches the one for
> other folios, which is nice.
>=20
> This has low urgency, as the race shouldn't really happen all that =
often
> in practice (never seen).
>=20
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate =
hole punch")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

THanks.

