Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239545;
	b=iP5jnm/ponCU2q7egiooqpUnPoXejas/YVGP7L7/e6CnbusbpVPl7epNUPSKRdASb8PJ
	 q/iLhUIBQ20oE6COBD8KeptQKoVahhaJm4u3wscdF5FXYBne0JOCAkHLSDO7+5moFBMKK
	 RmHwemE5OysKvnN7cieGPFS3F9MoHxtr4Q+JjUSj07aMmhAVdvnL/cZ/NHXtYz0zWi1q6
	 +ITGJFNXbeN+i9iqmkl7CnWNxUwLBAaR3MngzgdhElSdvcczDL7d+ljpQ5vD6SKTEM/AM
	 5To6WNZNNqbHXxzCgEiELwl3Fk408r+Danlq+UAHWrAhVLIl0onL8kMIc/lhEqG/qsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239545;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GKc50hBeFHEVHekZcCXdTqQ5Q86dGjVmVSKgv5AFDJA=;
	b=MGLFb91/+Mhw43YhvY5/P29jn1WkhxIVk4MCuJZbckbMRB1LImiNDNqQkX08VIusGWBA
	 zGwmWr2MXb3TSEhVlaCxUwNEvtDkCrOWskgc1tHiFk7K8N4HqsaKvAwABfF5MMujqWzQJ
	 PeQA+zPf6GIKMYe8tYkie8Hmd9BpmqKT4o7pw/CKjPBe19jph4kIkGyglugOu8kEe6XMJ
	 uumTZPx8aCLJvU3rrIgbWCtDPBD2K168m7bp2imy60AaLxUml3LID9h0bjVPP2Fx+sGm1
	 NteyRbwbGOMGdcelgPrKblSxYt0TCnTfb3BFhUco3UYCxuHkNLl7J5yz1EEH+eMmcIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcirwxX0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA9E606A322;
	Wed,  2 Dec 2026 19:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcirwxX0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB581F000C1;
	Wed,  2 Dec 2026 19:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239545;
	bh=GKc50hBeFHEVHekZcCXdTqQ5Q86dGjVmVSKgv5AFDJA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RcirwxX07RjemeS9nn2Pya8fpW1JksawZ0bVRs4urrKeDwo+20RjzVgrDl2U1kjDo
	 Ce0PjbS8BbHYziS93soUJA5UPtp0RyoVBvN1WrgSASXO+gQoOmxRu1H+Df6PRNp43+
	 Psv/3ByEFzhfVRRxaON8lfBm+8DuXxbetJl8ITTnNC7wOCmxqAL0qyODVeaB3jVOCK
	 X6NCC+abl0P8EkWrbFiy32YsGTznGY09vR6NJL5LgCc3TWSS/t8yEuiSUaDabTlQFO
	 hllqZxBhxBd446461M/FHGy1odTHC98PppTEcaXkXpb3YZPSdLbYQ57HQwHCT62DeB
	 lIv0wWY+IKZbQ==
Date: Wed, 2 Dec 2026 19:25:27 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Jinmeng Zhou <jinmengzhou22@gmail.com>, 
	Hongfu Li <lihongfu@kylinos.cn>, Andrea Arcangeli <aarcange@redhat.com>, 
	Mike Kravetz <mike.kravetz@oracle.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Dave Airlie <airlied@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, Adam Litke <agl@us.ibm.com>, 
	Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Lance Yang <lance.yang@linux.dev>, James Houghton <jthoughton@google.com>, 
	Yang Shi <shy828301@gmail.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, 
	Wanpeng Li <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, 
	Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, Michal Hocko <mhocko@suse.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Michal Hocko <mhocko@suse.cz>, "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, "Kirill A. Shutemov" <kirill@shutemov.name>, 
	Sasha Levin <sasha.levin@oracle.com>, Guillaume Morin <guillaume@morinfr.org>, 
	Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Andrew Morton <akpm@osdl.org>, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags
 for PMD sharing
Message-ID: <axBwH0Pjt7kyHr4D@gremlin>
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org>
 <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
 <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
 <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
 <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>

On Tue, Dec 01, 2026 at 03:03:06PM -0800, Suren Baghdasaryan wrote:
> > It's hard here: we hold the i_mmap lock, which guarantees for hugetlb PMD
> > sharing that the VMA can't go away.
> >
> > That's very very special :(
>
> Indeed, that's quite an unusual way of stabilizing a VMA...
>
> Sounds like this is an outlier and not really a performance-critical
> case (I might be wrong, so feel free to correct me). If we get more
> compelling cases, a dedicated API sounds reasonable. Ideally it would
> include assertions for the proper locks that stabilize the VMA.

We've literally already seen a case with BPF doing something broken that forced
us to change core mm. It's not a theoretical risk :)

And it ends up being VMA people who have to deal with it.

So anything like this would have to be explicit, i.e. a variant of a VMA lock
that takes or at least asserts the required lock.

Hugetlb is obviously not a great example as it's doing a lot of things you're
not supposed to do (their own variety of 'VMA locks' especially) and 'gets away
with it' because it's historical.

--
Cheers, Lorenzo
