Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497540;
	b=5G54oEUIubW+19/3kW8yRLrt9pIsII/P32YNuT89qGjo4mCUnsOYvdYX+/M9HNY8LPYa
	 5LqboshjhlFiQMgkfxjm/jfDr3M3XuA3Nm1hLKU7GB60RVfAlSHDqH7CXofRtrEIvCMQ2
	 zKiidc+Km20aFL+e2zPbH/0bWc3Nto0HcPLCbTqtTOxVUZPps5QniMD/7x0WDSCg4NKnz
	 9ER/btud7XkRh4d9nBBiNQYDq66C/UtCDT+2YQ4X4m8SEcxh/mYfXsYhaVrqt0hKXjTsR
	 13J1MBkcpL1sa4l/erhRAWG0BjLOlAb/KoZhyNTfPS+TAR8mcrA6vImUgyuSyOELHeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497540;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bDx5RZ8rajYJLWmhPgmInnSU2EzSj5UgvOUbzl/RCnI=;
	b=fBCr/5fC0I1gc5t5sssTvc5UX9MFfUO51rolGC3ETurH6ZrwgStH6k54NmUn390coVOV
	 7MuvM234G+MdvElDDtbrmrOhXhYRFYvqAtnMoV1AUIOEE7kIFRNz9PCRitLhLqe2/BXgk
	 U0t8QC+xHagC1WniUxZnShGtlaEppdBpC79YO8jHvlA8saToxW1aTbgaxhvY/YjpKSlUA
	 HSn7aXIC/mvLFvKJJHab5Pd5zhpd/aGJ+HXJQpysRrq+CcOsxbVZT0CV/5g9Tc3/xuPoS
	 XMxvLg/cn2yBxVx6UdCvuE3Q815fzgMW6AKbC0G49dnXBZajJwfvZEmGpKhWgU6DI9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LeU/VUfM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7C3606A683;
	Thu, 17 Dec 2026 08:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeU/VUfM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9BE1F00936;
	Thu, 17 Dec 2026 08:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497540;
	bh=bDx5RZ8rajYJLWmhPgmInnSU2EzSj5UgvOUbzl/RCnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LeU/VUfMErzt92cRzzEMo6jVIo0GYmPJsRJvXmL4rTkA1+oTTcfspz1oN/KgutIZ7
	 NAx0J5uJmc9hSuYPtK2AyMvA08VCDWPe/nZvnkEoAx9Qyn9LPSvBaP6y5Urn++HRRv
	 OHtDSdAUfEFF1qfaM8SlmBpFxNEEn3e9iQFBiBSKA/jW6U0u4YOU4itjO5tuuHnyh3
	 uD8diwmP4wb/ciy4OImbWdCgTsdpJNj6OaKKck9J8nmGA4ttQKDI68ox7ukjx6ibW2
	 AHm0aJIROwXij/3UlbiKk5qXwDxhfvMfWWvlICiwv0siLX4leBf8/TgttLcS87+2b4
	 Z2w8EqAKpv+Og==
Date: Thu, 17 Dec 2026 09:52:03 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hongfu Li <lihongfu@kylinos.cn>,
	Jinmeng Zhou <jinmengzhou22@gmail.com>,
	Mina Almasry <almasrymina@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Andy Whitcroft <apw@canonical.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Andrea Arcangeli <aarcange@redhat.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Guillaume Morin <guillaume@morinfr.org>,
	Yang Shi <shy828301@gmail.com>,
	James Houghton <jthoughton@google.com>,
	Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	Hongbo Li <lihongbo22@huawei.com>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Byungchul Park <byungchul@sk.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andi Kleen <ak@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	Joern Engel <joern@lazybastard.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 19/33] mm/hugetlb: don't zap non-present entries when
 unmapping a folio
Message-ID: <ayOis6w7msA5Hd8M@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-19-c58829b0625c@kernel.org>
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-19-c58829b0625c@kernel.org>

On Tue, Dec 08, 2026 at 03:50:11PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When the owner of a private hugetlb mapping fails to allocate a folio
> for COW, unmap_ref_private() unmaps the old folio from the forked
> children, and marks them with HPAGE_RESV_UNMAPPED, so they get a SIGBUS
> on their next access.
> 
> hugetlb_unmap_range() is supposed to only unmap that folio, but it
> clears non-present page table entries unconditionally.
> 
> A child can silently lose its COWed folio while it is getting migrated,
> or a hwpoison entry or uffd poison marker, without HPAGE_RESV_UNMAPPED
> getting set. Consequently, it would not SIGBUS on the next access.
> 
> Let's fix it by ignoring non-present entries when unmapping a folio. As
> the folio is locked, migration entries of that folio do not apply.
> 
> This has low urgency, as it requires a failing COW allocation in the
> owner racing with migration or memory failure in the child. Let's not CC
> stable.
> 
> Fixes: 8c4894c6bc79 ("hwpoison, hugetlbfs: fix "bad pmd" warning in unmapping hwpoisoned hugepage")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs
