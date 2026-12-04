Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364547;
	b=FV86n8tzKj7owrp9UZe19ZA+UUPUVslK0WBCJ3ay09anAvDjLoER/LiG3B3kaZi2QEEd
	 tncCv53gSQfSxAVo1dxuhT0YH0HIGI9qQJF8rbEdVTcgDiIpmdLQ2ApEtI49B+baFFOu9
	 qfUU29Z1P1AEcBXnaWE4QXza/uDGgw3LgCloYft72QGRmAndqRSMx+XFunzBgOpW/FYHn
	 WrhTNwo+vLrS0WDokEjUTGtL+OWqc+grQp6DVNa43Ggeq9TPn6Izf9zb9fcSOD6+UhXnv
	 bncvSGKCtdlTEgoADYfNrUJk43iybtLpRVRrFG43/pQ9GiJ4M1+UybyaXWbMsYXVrAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364547;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=IaOzCnKCkzv3IMjGZye/03ZRfdKziSQwqPI4hTHuG5o=;
	b=RjiwsDDwirhZAM5OFL5VrzNw97gYsPFwnT8+guGsu8UZiZ/oAEASL9MqLPxx0Z9jzA/R
	 cZPm2Tiy6WOz1MNgppCI0KSCrS4LQTpX1yWRkyNXX0sOCY6Lre6O216wO92po3usZSNKm
	 qLsEWn7s82f+ehPgKv9xMrxheq1PbeJ6/hAtlTS9vHsb464rg89IlH7ZydEYDJ5677Mi3
	 F60EKcRu1kxxl0sBXHQDYdCwEsZNUC22Dsd3em3D8eoTMPZi9FAIZ6zqbprWKYSxhMPfi
	 mO3Rrm/LKOtwfdJKFAjaLyY5vX3hPp7Qg2Pt7cDxmmztlU2tqRr5G3OHFPgCxiv6XhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WsGT0ouy;
	arc=none smtp.remote-ip=91.218.175.218
Received: from mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B99C606A332
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 06:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B99C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WsGT0ouy
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HSS15Gom3XJ9Q9BwxFm9HJkkF6nlYEMC74kmeekzf2I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796364544; v=1; x=1796969344;
 b=WsGT0ouyBfRLZn0/nEhreKJjP/bVwBTTHnk3NNuFbghI/UZoj3JfBiFQ/NmLAJPv0IUmG7t2
 BKsDW1kWE2xKeA+rDnXR4RRaUsuhYHzE/1BO7+2/br3KPmsJrNRyx3XkcLZM5vcxoX0RJ86udWE
 Rq4IFvUUE9Rd3ZDgFVDDGFXg=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 77fc720296ff5aa5;
	Fri, 04 Dec 2026 06:09:03 +0000
X-Mizu-Trace-ID: 77fc720296ff5aa5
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
Subject: Re: [PATCH v2 05/35] mm/hugetlb: report reservations that we actually
 added from hugetlb_reserve_pages()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:08:36 +0800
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
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <A554CD6E-22FE-4938-BCEB-9634DE5B5A7B@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> wrote:
> 
> memfd_alloc_folio() uses hugetlb_reserve_pages() to reserve the index
> of the folio it is about to allocate. If allocating the folio or adding
> it to the page cache fails, it undoes that reservation, but only if
> hugetlb_reserve_pages() reported that it actually performed the
> reservation.
> 
> If the index was already reserved, for example through an mmap() of the
> same file, memfd_alloc_folio() must not undo that reservation.
> 
> However, if hugetlb_reserve_pages() races with another reservation for
> the same index, region_add_limited() can reserve fewer pages than
> region_chg() counted. hugetlb_reserve_pages() will then hand back the
> surplus charges, but still report the number of pages that region_chg()
> counted.
> 
> Consequently, after racing with hugetlbfs_file_mmap() reserving the same
> index, memfd_alloc_folio() will undo the reservation of the mmap() caller
> on error, and a later fault at that index can fail with SIGBUS.
> 
> Reproduced by artificially delaying hugetlb_reserve_pages() after
> region_chg() during IOMMU_IOAS_MAP_FILE of a hugetlb memfd, while another
> process mmap()s the memfd, and failing the page cache insertion with
> fault injection. Once all unreserved huge pages are in use, the mmap()
> caller gets SIGBUS on fault.
> 
> Let's fix it by only reporting the reservations that we actually added.
> Other callers are not affected, as they only care about error vs.
> success, not the actual number of reserved pages.
> 
> This has low urgency, as it requires an allocation failure after racing
> with an mmap() of the same file.
> 
> Fixes: 717cf9357325 ("mm/memfd: reserve hugetlb folios before allocation")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.
