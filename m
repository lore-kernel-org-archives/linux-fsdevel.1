Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365072;
	b=NuLUhSOlevqp1S6GZbXL9lCdOFXVIO4tgZeDqZZpC5qygwkeDh8vy6GgF9oPgpmw3FZN
	 37O5PdUWx8MRzHFPpp8VviTdMjzRQKOeiyxk9KpEjpvSyWc1a0PtaPO1stqDLLwQlvJQ/
	 tV+cDQqCiI5qvRfMAlhKupYyTnJArhKrPyx3KxvCpjOQkeOtAV4fUhojgeaXGCFhPmTHB
	 4gc53sRm4vVYWZjuRE00/aXl0RUXN23UtHuMzzK3fvCa8aHqvXBJqsGRhrqQAHZhwcFWI
	 ygr4/Xc5a9wiRDYFzydse/TRxwO6x2sFht53lytzJ4QfXACCcnQke5mguo3CVL+n+xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365072;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=NPHzG15zwfglpJGZs818FxGK8PBfkRn7bUepdpTX62I=;
	b=cP3/kh5Lfcfjl7vCOowON2jJaJ5TKu/Jt8JO2YFLWOa63eLrnf2Legd9v/OASP3db54n
	 JxvLJeJu+nWek5SDNzS28bJUaXAVqhs6tFcpnt0499TlPFv7BJB8A95NizcbOAur+yPin
	 m3qGLrIgj4K1Sedg2DQwXUDZA4PdXwwSq+ZVk6Wn9fJmg7m0/4gLvY1m65+6t4PMf0+mM
	 bKaygLhna/TZENDhPv9hO6Wt9XzJ/+yJIqLF7RywNRvprl7d2m8wOzI6IcDcpsSgRvajk
	 7kaSU8QbhfszAd0VZ9uPL1sRYrStyV/4x/DtlldB0Efk9XlLvjAb8SgrxTJ9n0KHf9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z4iXR4Gt;
	arc=none smtp.remote-ip=95.215.58.48
Received: from mta1.migadu.com (out-48.mta1.migadu.com [95.215.58.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFAC606A332
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 06:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFAC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z4iXR4Gt
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NPHzG15zwfglpJGZs818FxGK8PBfkRn7bUepdpTX62I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796365070; v=1; x=1796969870;
 b=Z4iXR4Gt8Z8kCpPNUHkhq1P0pO5UcncuWLkyuVBp2rIqZxpqmQevmWRQTz4gWcDr62/BMG1e
 WCaqrATFOuJD2V5sEkToy/NvCvO6C6ulnpRi9Z4XLkWH9nJN9Bjzvi65cVqRfHkYCXo9h1HKX0s
 Sub1s6naV/jW+9wSUhTYx8i4=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8abf6b67eef481a0;
	Fri, 04 Dec 2026 06:17:48 +0000
X-Mizu-Trace-ID: 8abf6b67eef481a0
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
Subject: Re: [PATCH v2 14/35] hugetlbfs: fix integer overflow when punching
 holes
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:17:19 +0800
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
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <6BB802DB-7E76-4676-AAAE-8FB643ACDB7A@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> hugetlbfs_punch_hole() rounds up the offset to find the first full =
huge
> page in the hole, and zeroes the partial huge page before it, starting =
at
> the offset.
>=20
> However, if the offset falls into the last possible huge page below
> LLONG_MAX, but not at its start, rounding up overflows and hole_start
> becomes LLONG_MIN.
>=20
> Consequently, we will zero from the start of that huge page, not from =
the
> offset.
>=20
> Reproduced by allocating that huge page with fallocate(), placing data =
in
> it through udmabuf, and punching a hole starting inside it: the data
> before the hole gets zeroed.
>=20
> Let's fix it by clamping hole_start to offset + len on overflow, as
> there are no full huge pages in the hole in that case.
>=20
> This has low urgency: hugetlbfs supports neither write() nor mmap() of
> that last huge page, so only something like udmabuf could place data
> there, which no reasonable use case does. No need to CC stable.
>=20
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate =
hole punch")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

