Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242423;
	b=3dVnYcBM4r/ONZ5O7iNXPsbn3LIOe5Lqm9DRn8XN+deQgJmN564Az6khN+lUE939NxFR
	 1uKesQyWppAo4ZpX+0KwtGMveghmuGvDaO9yO9dM5ScH0GKkbAN9pBzZa2ig1oq67fmLK
	 VVGNIq/8iZ9Mbe/NODszJJDfBh+KA5aK6z+L48UIVnfJY4azEKYjX3vCMD4XQHlG7aTz1
	 PTR1Qg+URYTp7xqKpduPZs0KwQ9/NkUqxKlC++GkKwabMZ0aCqC8G2rioxkfjFyIIV7XC
	 CjvvUxFHRUtoxds6v01Z8kZqVXfXNcUV67febsU2nu9JQMUgPRnqML85BGJuxIyiTmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242423;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Atcroozkia/0Xlu8txgumQtuZM1xAt1ZpxI0SfG8OXQ=;
	b=S/cn3lkZ3xqHw2BPx6gPSSxK0NA/aakjAiR/+hWRwowEP0+ehd57kLYK2Djz6dZahJo0
	 yEvy0re3cFOtZCbArP4atRZ296iGm9jyk1kzQaPv+3uLmss/Xhn7HoeJx3UdVHAtlq2vD
	 C8ikGdETtzfquWtHKSC/uNJas5PVTCAJRpwTNdCJA6CE7HnruvzB3naDQfIcmlVF4mjIg
	 149J9hQ+WbXPcAElqOaSN4F7JRjohiWuiChcYAKfD5KdCD/BKlZzXySCrhxan03EXQg4g
	 8yfp4p2GVWZaJBDJgViFsRlASycmFtR9j+pMg4QwVaehUamzxMWjw89nLyCq81pkHlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUGq3wDi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80284606A31D;
	Mon, 14 Dec 2026 10:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUGq3wDi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5D1B1F01563;
	Mon, 14 Dec 2026 10:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242423;
	bh=Atcroozkia/0Xlu8txgumQtuZM1xAt1ZpxI0SfG8OXQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QUGq3wDiSyY3KU9+GzSbx6fkIjgQTleUd9EiKPtz03jXY79lEsgkJOpsHNF57KD6E
	 DASrRIa3bZlNv3JeIZed0SePxzOOqB+qRTJynTggEGn39V5lz0BHQ4hWxmR1kHrV+r
	 +MiXr6mRh6jWmGe9GavyvVqa0oG2h1NJX7fsjqMuodEsA0ZvuEBqMvXC48jinU4Ie4
	 O8UN3mxjPt2+u2XsM7O4cY85kul58IQdw5uPmGfGdwBLjBh+2Wqls4V68spVpJqQyJ
	 7ynaWTjKC+cEH8IMtUSed6B3TzHIpjCYeX1RXAZUf+RJTr5O4EUif+J+wUcOLpOdXc
	 PaWlbhrd1gHJQ==
Date: Mon, 14 Dec 2026 11:00:01 +0100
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
	Sashiko <sashiko-bot@kernel.org>, linuxppc-dev@lists.ozlabs.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v3 10/33] mm/hugetlb_cma: reset hugetlb_cma_size if the
 arch doesn't support it
Message-ID: <ax--IZkQvVcPb5FB@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-10-c58829b0625c@kernel.org>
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-10-c58829b0625c@kernel.org>

On Tue, Dec 08, 2026 at 03:50:02PM +0100, David Hildenbrand (Arm) wrote:
> With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
> huge pages. If it ends up not reserving anything, it sets
> hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
> the hugetlb CMA area exists.
> 
> However, if the architecture does not support hugetlb CMA,
> hugetlb_cma_reserve() only warns and returns, but leaves
> hugetlb_cma_size as set by the command line.
> 
> Consequently, we skip the boot-time allocation of gigantic huge pages,
> which matters on architectures where gigantic huge pages are allocated at
> boot, like powerpc with the hash MMU in an LPAR, where the firmware
> provides 16G pages. Further, we disable demotion of small huge pages and
> don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
> at all.
> 
> This only affects architectures with gigantic huge pages but without
> hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
> an LPAR.
> 
> The fix is trivial, so let's just reset hugetlb_cma_size like we do on
> the other paths that don't reserve anything.
> 
> This has low urgency, as it requires passing hugetlb_cma= on one of these
> architectures. No need to CC stable.
> 
> Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: linuxppc-dev@lists.ozlabs.org
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs
