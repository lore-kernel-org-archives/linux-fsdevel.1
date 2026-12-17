Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497174;
	b=2qz+//CUKpltrsjhCO/xF98XLu/BgNSvUCZxQda2dXJunLACHbHSbDfmXFh+VGhLuPAI
	 9ymlOeGcc4YltHab45k6x4UUEYw+txDW3TBobsLoz4x6i9YwX31VOcjUVXn2m0QbZZy/S
	 +eAbbvj4yzhliRhrrjq4TEdWKfvNspW0ONCdyViduEObiRcDE17gQloh1Lwc8K6nO2dVq
	 h8PFmDZ29T7rOp0+1A01dG49QhYeqfUUc02WIaPlLx9M0tNEDuRmHMjqsXV14vTrnt7Gr
	 oXm8rnEh4kH137Bff7cxYCQ3ZnzUdFtdxA7oLW5Kt4Fp+vp1PnyyfxLbr7tBiKk7VrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497174;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2PPcxj5/2ZFmDhYa6vL6peodPrVB8BT7PhgC0E0swEk=;
	b=e/s0Xuu0BotHgoNUnN8hWoc3tmiNgJWQIXNMpPKxelI/yG0h31TRGbaQ5FsVy+urq6Ph
	 FkZhxFJBT4VcnHxVQVuM16TafwU43dLDu0gsA/fJYVJ96azELqpXdQqhWgaIrHZOaJBqy
	 bgdcHWe8pe9QO33WqtMbtVmdFDUbhpumekFB25DCDxUEr+83yAKVPRo8tDAA79tB7rPb8
	 Zb+JdxtSnU56BWNVeHIoPvjebOrlxJz5k/VqBZVI8u/iquPMocISd+sZZblbmk5i10Ww6
	 DSupaUwsejfn4XTcZDNNa+evHlNU1A0im9Vqdj0XwVZXm0JPJ6qVK680ZcVutQsEL7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rxh4A61S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4461B606A336;
	Thu, 17 Dec 2026 08:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rxh4A61S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29CA1F01564;
	Thu, 17 Dec 2026 08:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497173;
	bh=2PPcxj5/2ZFmDhYa6vL6peodPrVB8BT7PhgC0E0swEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rxh4A61Sd+7fgAjy6mZzJPMtqj5ccUT2gU57QYQeaqgE2k3sGO+TjP8EjHg5BjwHc
	 WJuSakx18XqjqwhqkPn9pDZJeF5xv+MC7qd6cMvFAutqm3el5B/U5YuUcGUZslzurh
	 NYCXUVBt14exDNjbthmvB5N4wGtA7ISZYl+hsZWrQ7WVaA66MlZO5n9JO1YP0zDjzO
	 6NvsNNQPeFFVbDBSpJ9b2KfvgLs4zrSApOH/wCiZOEBpXjOm8pOwSRdg15XhmzTuuc
	 g2q85QLZO0r+hNMuk5FQfweeNhAzBQ0rMgu40PsamdwB3iHViwAVG5DoBZqB/gamg0
	 rXDxLIfVo0iTw==
Date: Thu, 17 Dec 2026 09:45:52 +0100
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
	Sashiko <sashiko-bot@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 16/33] hugetlbfs: don't overflow the pseudo VMA
 address in fallocate()
Message-ID: <ayOhQGhYVUo7DipV@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-16-c58829b0625c@kernel.org>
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-16-c58829b0625c@kernel.org>

On Tue, Dec 08, 2026 at 03:50:08PM +0100, David Hildenbrand (Arm) wrote:
> hugetlbfs_fallocate() allocates folios through a pseudo VMA that starts
> at address 0 and file offset 0. It passes the file offset of the folio
> as the address. The reservation code then derives the reserve map index
> of the folio from that address. Confusing.
> 
> However, on 32-bit, that address overflows for file offsets at or above
> 4 GiB, while we still add the folio to the page cache at the real index.
> 
> Consequently, fallocate() of a single hugetlb folio at offset 4 GiB
> consumes or restores the reservation at index 0, messing up the reservation
> accounting on truncation and eviction.
> 
> Let's fix it by setting the file offset of the folio in the pseudo VMA
> instead, and passing address 0.
> 
> This has low urgency, as it only affects 32-bit kernels with hugetlb.
> No need to CC stable.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs
