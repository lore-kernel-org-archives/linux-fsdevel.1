Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368652;
	b=bRvC2rFfm7Tz1zgRA7FwLyHL9gIAzBUqTmde96X0qO83pIcVsbQPcw7TPEOa++wzLjMh
	 moa7bXhQMPeViP8ZgGylo3/7d1itdbWS4FaH/mkKCcXqGlCbiV1wnjopy3vi/COjGz+GP
	 OSvbh6V0sO/+vqTvfD9W/kjvAtHK7vpgQg6scdP0FqsXO0+yEDUpg+IV2IzfkHWlyZl/f
	 YRNp1cj/BOdygCsPAUYtCwDvsvZdOSfbYsNfhsO7VSsb8pEwUUSGCYDN1LHAL5EplQlr3
	 tx1wW8Xsgo/KjZ2cods76k5SAwpKT4mRkLmUoJiDm6wA+YIQ+R3U7/2AaXZnW3blL0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368652;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=HgXCGfPHFZjPNO550o4+lWwmmsoly34pmY0FCbgCJBk=;
	b=LlP3/z1pqbFszA6+b5KWz6pzzX269uPLKD7meLiQNVCkUoiRSOgyUtz98AIz0nwyR/Yw
	 KkzxOqBjNtFh1YskcH8jsUd73Df6yJIF4Ouu+L1SlGgq8S78qpC6YJs7jptPtcYtslquD
	 gKG0MOyzcaXKZpyFkOI4zUJj+G7DFwSKBL/rCIWH9qyyNoRWXBZDfuLcUS0caYMgzeOjT
	 7kqIWDHnGH2vnVjPT9s47UjZyoBHoYOQr+VSoYZIVf/uiHWcnkk/Q56PJSQQDTrTdMk2m
	 k5zSwWzMJd2u1DuOQaJFxe/+vOrU1hivyoI4o+qXgsTV71mQhgAEIbol6+MFawe8KLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FEF+VUb3;
	arc=none smtp.remote-ip=95.215.58.23
Received: from mta1.migadu.com (out-23.mta1.migadu.com [95.215.58.23])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6572B606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 07:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6572B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FEF+VUb3
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QOxW3WtFmljPTMMcJ/UTYh12gOqp3Pa8r3WUsmixwRI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796368649; v=1; x=1796973449;
 b=FEF+VUb3Pe9C8Dz9DiuKYCNhzJ+eRD9iCKsOUwrvHpTh40xknwbcE3GLeCCE6G7o7OH8A2Ur
 IDW4Aq/Skh+jpYQiLs5fDJCPnCpCIK3nNr886mp/FZtOVMEvjYdt5obcHj6VKJjsTN4swAJ9x+w
 0qRLS3ZSXFwJUkiXxB8nbtx8=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 727cc1638c2b8086;
	Fri, 04 Dec 2026 07:17:28 +0000
X-Mizu-Trace-ID: 727cc1638c2b8086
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
Subject: Re: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203231317.a373d18fa27198137ea0e61b@linux-foundation.org>
Date: Fri, 4 Dec 2026 15:16:55 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Oscar Salvador <osalvador@kernel.org>,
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
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <4E14E5C3-3E90-4170-A2CF-55389448BD88@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
 <9CB3DC39-869D-484B-AAD2-D38432CAE612@linux.dev>
 <20261203231317.a373d18fa27198137ea0e61b@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 4, 2026, at 15:13, Andrew Morton <akpm@linux-foundation.org> =
wrote:
>=20
> On Fri, 4 Dec 2026 14:44:20 +0800 Muchun Song <muchun.song@linux.dev> =
wrote:
>=20
>>=20
>>=20
>>> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>>>=20
>>> When truncating a file or punching a hole, hugetlb_vmdelete_list() =
uses
>>> vma_offset_end() to translate the end of the range in the file to an
>>> address in the VMA, limited to the end of the VMA.
>>>=20
>>> However, the end of the range can lie far beyond the end of the VMA, =
and
>>> on 32-bit, calculating the address can overflow before we limit it.
>>>=20
>>> Consequently, we might unmap only part of the VMA, or nothing at =
all. For
>>> example, when punching a hole covering the first 4.5 GiB of a file =
that
>>> is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that =
VMA.
>>> hugetlb_unmap_file_folio() later unmaps the page cache folios, but
>>> anonymous folios in private mappings, and for example poison =
markers,
>>> stay in the hole.
>>>=20
>>> Let's fix it by checking whether the range ends beyond the VMA =
before
>>> calculating the address, which also simplifies the code.
>>>=20
>>> This has low urgency, as it requires 32-bit and punching a hole that
>>> extends 4 GiB or more past the start of a mapping. No need to CC =
stable.
>>>=20
>>> Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to =
take a range to delete")
>>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>>=20
>> With Sashiko's comment resolved:
>=20
> This?

Definitely.

>=20
> --- =
a/fs/hugetlbfs/inode.c~hugetlbfs-dont-overflow-the-end-of-the-unmap-range-=
on-32-bit-fix
> +++ a/fs/hugetlbfs/inode.c
> @@ -346,10 +346,10 @@ static bool hugetlb_vma_maps_pfn(struct
> }
>=20
> /*
> - * Can vma_offset_start/vma_offset_end overflow on 32-bit arches?
> - * No, because the interval tree returns us only those vmas
> - * which overlap the truncated area starting at pgoff,
> - * and no vma on a 32-bit arch can span beyond the 4GB.
> + * The interval tree returns only VMAs that overlap the range =
starting at
> + * start, so vma_offset_start() stays within the VMA on 32-bit.
> + * The end can lie far beyond the VMA.  vma_offset_end() must check =
the
> + * page offset before converting it to an address.
>  */

LGTM.

Thanks.

> static unsigned long vma_offset_start(struct vm_area_struct *vma, =
pgoff_t start)
> {
> _
>=20

