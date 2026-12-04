Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366685;
	b=3Z6wfRK6ZEW7jp3g7x1tvbSFrKSTX1hLBmQMq2S11ejW2CGR3RZvPZ9b2eBcllU7j0BJ
	 /Sex+3cFpfR2mfYRHA6C4mAg1SyxL3JcyiQSoIu4iKocR+MptJkMJp5kx0X4Q2SzvZ7DS
	 uysUWYojKJKEA9hkGwQgC/3brGkSaXOE/264psqAXZstLLUfeqnIh8o71wnPQoGb6y6oW
	 acSrcAQqn4r1fBzcRqOIw7LqYhjYratr/+50HSZvFe6zavQ3ZYFh7pkXlrVvH8D054NYb
	 WXScfyNc3vVXgB4KQQzN8pSsF4TI6o3PrVkamhkoSLQUp/85Fw4imJ7PGtB5y+Y4b0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366685;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=eJfDd7WtVkOl/2OEDH/PC+wRxnj6xJYIxeVMKZ/MnU8=;
	b=in7Xg0r00NCsXEFUgxLxl+GRTsXfFdkv+eojkBEyreI/qpVWzuxirXBJdDixVYzsQahS
	 zuCv6N9X+4nsJfo97y1VypZ6TNlum6Pp14vAFmMo0ozcGKg5xYI/kkn3RXnQRSf0dq1YW
	 3zin9URPSQQ+d7O7/gBmAlMu8hOiUQMZ89TU0HiOTCEeTjE75uw1f5CgyIpABnPRxuv3C
	 3y709wggKtGzdc1UrjsOvDxRPs79g9peIt3krNn34PcvFLXFJhiltvoZxHqZm8gpZcdnU
	 g3qSRiTXaiVsDxdGqOdSKAmMfcowTtP2nWdq3jht/Oi4HWArlISK3VufjOHlUnUQaaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ETG6pQ9s;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C00606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 06:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C00606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ETG6pQ9s
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eJfDd7WtVkOl/2OEDH/PC+wRxnj6xJYIxeVMKZ/MnU8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796366682; v=1; x=1796971482;
 b=ETG6pQ9sWLsMIKXbrI2yVJR4kspIegEHfNQyJP20PRgZbUXXlRdp6heyrjSj35q0SwdsZbRQ
 ltSCe6PaAqDwXwOhlYSX4iCadlAf6MfvN4MTdkzgOF91mwXUm84haEJu9Ni4dacDdcCr6S7sune
 tl/63RVY5zG+WwXRI4VrMMK0=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2433ab3a15a407d7;
	Fri, 04 Dec 2026 06:44:41 +0000
X-Mizu-Trace-ID: 2433ab3a15a407d7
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
In-Reply-To: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:44:20 +0800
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
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <9CB3DC39-869D-484B-AAD2-D38432CAE612@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> When truncating a file or punching a hole, hugetlb_vmdelete_list() =
uses
> vma_offset_end() to translate the end of the range in the file to an
> address in the VMA, limited to the end of the VMA.
>=20
> However, the end of the range can lie far beyond the end of the VMA, =
and
> on 32-bit, calculating the address can overflow before we limit it.
>=20
> Consequently, we might unmap only part of the VMA, or nothing at all. =
For
> example, when punching a hole covering the first 4.5 GiB of a file =
that
> is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
> hugetlb_unmap_file_folio() later unmaps the page cache folios, but
> anonymous folios in private mappings, and for example poison markers,
> stay in the hole.
>=20
> Let's fix it by checking whether the range ends beyond the VMA before
> calculating the address, which also simplifies the code.
>=20
> This has low urgency, as it requires 32-bit and punching a hole that
> extends 4 GiB or more past the start of a mapping. No need to CC =
stable.
>=20
> Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to =
take a range to delete")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

With Sashiko's comment resolved:

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

