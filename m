Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242546;
	b=l+KkOstUW2p11+wSNuKoD8rKk05Y/E9sLFtSyK3D8ZoatkyxWKE/i9d4/d4lHnC+sozJ
	 4S4yzkbFwHa8CgiVgpXmDKGmb6xJ7fGto+rUOICgIJjCx+YBBnllIX+fj+Stl3ufxsKFZ
	 a/hnmEd3JFDrGq51dLwrS1dsCqS88VvhmB9wJt9jlFGPNmw7k9EOfsn7g9h7wph4aAjog
	 1oyrxYNivYI6BkL6VHo9qvED8IV+ZsALTZfL4CgPV3HLPVZvruuauW80Gt17hgdpbgHKm
	 m4bzeAASFYX8LOLQnB1Z1zDmtkvRo0xVTky05j8+zjaklMhY3oW148/YuT7bfcdGQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242546;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9vuv5pTvU/nWB4jlC4cNIlaG/0gwAB9THEPI7DrwPW4=;
	b=m0dIsxRP8mgoWZC7cKBVtww/ZmvcDzhvt0ZNbx2MSZRFFRzz8I7WqI0za9FVFzBzycVP
	 uV4sqF5UPCsp5d+KerOCJyv5kFHts98g/+WwuwOMyx/WfkQthOfo5qQJmvxDN7U4ZhlRT
	 kwqyjuKxYgLSVl9FuPV3cVnwGOtuM1fay7mBsG+f+0YDvzO/ObVEGZWv4wXzXZb+UQGCo
	 cF83sCzkiK/KHEhQSBbRYg5MtIGnGQqx7wF+bybqbE1I2bVw//+bbQlc0iazAwSH+ANH7
	 55crRlx7YMpjJbn3tptL2BQmDj/lR9aTHWKdZPMvROwd1b41wQbjeRTk9EZZY6HrWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDOnTkLF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147F9606A31D;
	Mon, 14 Dec 2026 10:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDOnTkLF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC11D1F01563;
	Mon, 14 Dec 2026 10:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242545;
	bh=9vuv5pTvU/nWB4jlC4cNIlaG/0gwAB9THEPI7DrwPW4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jDOnTkLFP2ndAz0MP4l0rJn+G+IguC1q3htkpw6mTpHr/yo5PYUWOCePY9Q2b06xg
	 vWxEtFFs4ou/SIY00wE5UOBPRl240BsfSN4Sg0eQ0721JlhhT34E+cWjRtsZpZgr9F
	 yNr5zDQMpQahoOPLFuJLfxHy3O+QB//ls/m9jCrbQgU842tOpVb0rn0aCTNtKHMcnW
	 RQCe5p4hISvf0EYqWyUnyCO/ABDtfMmrX+moQI2UT5oL2Uhqzvft+Mv+Fa7iYszppM
	 0wWh79jypYBQ/oLfGim53hFe0Z22dZCh9u8fYLaBFjWv8sg1Wd2TADQYNQKzOQj14o
	 qNyBuJKuu2z9Q==
Date: Mon, 14 Dec 2026 11:02:05 +0100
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
	stable@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 14/33] hugetlbfs: don't zero poisoned pages in a hole
 punch
Message-ID: <ax--nQ9DiokrBzYR@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-14-c58829b0625c@kernel.org>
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-14-c58829b0625c@kernel.org>

On Tue, Dec 08, 2026 at 03:50:06PM +0100, David Hildenbrand (Arm) wrote:
> Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
> pagecache"), a poisoned hugetlb folio stays in the page cache, and we
> must not access its poisoned pages.
> 
> However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
> unaligned hole punch without checking for poison, which can cause
> issues like machine-checks.
> 
> Let's fix it by simply not zeroing poisoned folios. We don't really care
> about their content: the folio can no longer be mapped, and read() only
> returns data up to the first poisoned page.
> 
> Only zeroing the pages that are not poisoned would need more thought, as
> we cannot reliably identify the poisoned pages; that is future work.
> 
> Note that a folio that gets poisoned concurrently, after we checked it,
> can still be zeroed, and sync'ing with memory failure handling is also
> left as future work.
> 
> This has low urgency, as it requires a hole punch on a poisoned folio.
> 
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs
