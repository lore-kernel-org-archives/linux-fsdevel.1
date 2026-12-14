Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242676;
	b=OlfTGXUWBdNej3gETn110lEG2SKYiZwfgmRAPTBY00HtttWfEn6IpRz9L0YmSQgayMWr
	 rQaYJpwnqvCckZPW1Qm3241hqgoF5tSCULUeOw8h2SZQcovbiFZE5a97wG+8ioZXJ0Xj1
	 wuyREzq3R4VtFuGlz8DgD0x4IB+PrIkSHlOCVOUIFkjwj8H3FwJE/A9hxgTCrbKOWXM8g
	 3ggDVnhKg0FCJnPVU9DX2+v9DIRHC3BUQZrLghJZNKtraGQLRHgryVbLVk603mwBr8VS8
	 +IaQEDY3QpJdkY9VnHPf67UsKXmGsVHew7k10HeN8puCFxudoelqvliw1TJsIde7bhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242676;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FoxjKtqV8uf2ttjNAV5xQvylAHIIDuwuUUvAv7pHJu4=;
	b=yvOIp5NSRplYrtRmSpqro/EG8SFjSl1CU4BGSzm9p4ZcccYTKBXzEFQvheg6JBKD7SwV
	 SfaEQykJXDauZ1ZdBfnqxuye/mVZHf8b1IXavTUyVYSALfMI6/fKR8wOcnXOWRaXD7HhG
	 arI3bj97BgbRFTL7PLuJmYAK3Wt1YFcSDcaBPOSk57EN6Yy5d3H6gcxNDYfKxCSVfTJpG
	 HII2pQkWRreOymNsBKvw12kdrKmWKLljAPqRZHKolkwHhKyPTGZhTyTEmWOwc7uijfKK7
	 SAkH+159fAgUHFoln8hUn8whR3MQqbtuXu/fQ1yRSXaVNlY+bnQ5X1zI5nEv8HNY5Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFLNk6tq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C015606A33B;
	Mon, 14 Dec 2026 10:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFLNk6tq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDFC41F01563;
	Mon, 14 Dec 2026 10:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242675;
	bh=FoxjKtqV8uf2ttjNAV5xQvylAHIIDuwuUUvAv7pHJu4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SFLNk6tqvN9cYTn92W2ngRb71EXJX4AYLi+UyAC22DjXwEo1UdYM813MpTby6JA1Y
	 jEx6bjLSi/NeXW7YoVKoppF+LMRJGfYUsIhx66Sij2FxuYRTFHBRGPjgZSAWNOV72P
	 pVlebgon9APKGy4WokaMQO1ekhurwsSxhSsylhKN5ItzEwsO/Pd++X94GcDpElhrGF
	 ojDhf5OZZok2Cj1mBxFXv7T6pp7fRfsaoDlYANfoUi4GpbcA4XpCWsQbUVEou0obZB
	 7OfWN+IfdNbv7amRXAtf6ZW1+RLQIZmjiThJ6BSebT1OhJT3osHXiau3fUU/rjfM6J
	 hPW2y93+1cy3g==
Date: Mon, 14 Dec 2026 11:04:13 +0100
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
Subject: Re: [PATCH v3 15/33] hugetlbfs: fix deadlock between hole punching
 and memory failure
Message-ID: <ax-_HY3AeTX4uSQ4@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-15-c58829b0625c@kernel.org>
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-15-c58829b0625c@kernel.org>

On Tue, Dec 08, 2026 at 03:50:07PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Punching a hole that isn't aligned to the huge page size can deadlock
> against memory_failure() on a mapped folio at the edge of the hole.
> 
> hugetlbfs_punch_hole() locks and zeroes the partial folios with
> i_mmap_rwsem held for write, following the hugetlbfs locking order
> documented in mm/rmap.c: i_mmap_rwsem before the folio lock.
> 
> However, try_memory_failure_hugetlb() locks the folio first, and then
> collects the processes to kill under i_mmap_rwsem:
> 
>     hugetlbfs_punch_hole()              try_memory_failure_hugetlb()
>     ======================              ============================
>     i_mmap_lock_write()
>                                         folio_lock()
>     hugetlbfs_zero_partial_page()       hwpoison_user_mappings()
>       filemap_lock_hugetlb_folio()        collect_procs_file()
>         waits for the folio lock            i_mmap_lock_read()
>                                               waits for the writer
> 
> In fact, the documentation is outdated: hugetlbfs_punch_hole() is the
> *only* one that still takes i_mmap_rwsem before the folio lock. All
> other scenarios always take the folio lock before the i_mmap_rwsem.
> 
> Only memory failure can deadlock with the hole punch:
> 
> * truncation and hole punching of full folios are serialized against it
>   through the inode lock
> * unmap_ref_private() holds the lock of an anon folio, not of a page
>   cache folio that the hole punch zeroes
> * migration only tries to take the i_mmap_rwsem.
> 
> There is no need to zero the partial folios under i_mmap_rwsem. The lock
> only protects the VMA tree and PMD table sharing, nothing about zeroing;
> the inode lock and the folio lock are sufficient.
> 
> Let's fix it by only holding i_mmap_rwsem while unmapping the full
> folios of the hole.
> 
> Update the documented locking order in mm/rmap.c and the function
> comment above hugetlb_folio_mapping_lock_write().
> hugetlb_folio_mapping_lock_write() could now take the lock
> unconditionally, but we leave that for a separate change.
> 
> The order of the folio lock and i_mmap_rwsem now matches the one for
> other folios, which is nice.
> 
> This has low urgency, as the race shouldn't really happen all that often
> in practice (never seen).
> 
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs
