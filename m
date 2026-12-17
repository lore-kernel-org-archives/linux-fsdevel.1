Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497647;
	b=R/vt3RgVBPpvXTUAK08EKJeimKsNWA3IyGdndveifvMcbe/GB1Xk5oYHBEymkkCYPbhK
	 JHR9OqBvcXNncEzmndowFn+gfNXBb8yNNenz6kKV/Hlpe7Gw4gkfb5WVNpyDANaUbvqY4
	 bePietXTgF2hJ8ugIOGl2JHyqK5U6K9h+pnA+Y2RyPqSdxsqXJbm0nmiXbUpNliQkbAAm
	 vT18ancqqOGSVSrnAyXZuvBRRJ3ZK2yYYI7kMKF9d0bGOk6IpOBbf2LzDaBWfq5yGBTP2
	 4FQEGIaSGlp9BD7i+rBFNkDl0NvagLLfXHBig+hToQmWsGwfSXBL1rUr414hRjumfCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497647;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YJ5xkpI7xF1mLv2/8UqlbSQc1stmu8zv+KK5J0+HnI0=;
	b=NBlp4ES2VGdePBYLfzUa8RZXXV/ohKohb/ErYY2W+irZOtvBOoi3sQUNQNKqjv+PQqUW
	 1kwjEst2Ecw4/5wynuY6fxu/h+M9DP2SXP/QvdMJRz3z5JwwxMIg6IzCNOjzhdmWNeayl
	 eafgMz9YxitTVHFwqkn0+5O8Ov0TeOsdIXjUtCf6qvLZrLzZNAwlFvnVYmhUL5jgBKyNB
	 DWs3+xnDaii6k+gnmpJtv7Q05E5SP5+Rr3T17VPbhhK8ejoa8l+II90QajpHJPR4aHhdk
	 Sg7w/EzpsOcs2VQqNB++wTaVbSvoeKJ0t++nb8KvJY5gVPP/HtW9n71lOtpVgHgxUYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhW2wv7x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8B6606A339;
	Thu, 17 Dec 2026 08:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhW2wv7x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AD2A1F01565;
	Thu, 17 Dec 2026 08:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497647;
	bh=YJ5xkpI7xF1mLv2/8UqlbSQc1stmu8zv+KK5J0+HnI0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UhW2wv7x0fz8yCAZrVVeANkIf2bR4Zax98MHuRrKIFFsE/NdOs4ny3MOqO+DEstMF
	 Pgmnq3RX6PtuP2xHknvePZWOrun9ajqxRGVj2M7HzWJuCG0J3Njz7CX/0+LfoHoO0w
	 gQz3tJTjJ+Ywq8AWssChAd6uzGFWS6xpAW9OQPmRT8G4VXHcL47p7FM060nWNzwZeA
	 bvODBp97uA2dG6eLnaJ/NOXiVXjaiedQ831dXLVkP5f9ZgR/JIZyH81SN1CJJMqZ56
	 c30Joo00yt45z17qTBY0hVFzYx5aGw9v1N5bFgnwJbR8IZPNSWfYnjwbVBhgRJe44u
	 luOCk4MoLq3Kw==
Date: Thu, 17 Dec 2026 09:53:50 +0100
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
Subject: Re: [PATCH v3 21/33] hugetlbfs: seal SHM_HUGETLB files against growth
Message-ID: <ayOjHh1nQCVdbKVM@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-21-c58829b0625c@kernel.org>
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-21-c58829b0625c@kernel.org>

On Tue, Dec 08, 2026 at 03:50:13PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The size of a SysV shared memory segment is fixed at shmget(), and
> do_shmat() relies on that by mapping i_size bytes of the backing file.
> 
> However, with SHM_HUGETLB, the hugetlbfs file can be grown through an
> fd obtained from /proc/<pid>/map_files with ftruncate() or fallocate().
> Also, remap_file_pages() with a pgoff beyond the segment can grow it,
> because hugetlbfs_file_mmap() grows the file to the end of a writable
> mapping:
> 
>     shmget(key, 4M, SHM_HUGETLB)            i_size = 4M
>     addr = shmat(id, NULL, 0)
>     remap_file_pages(addr, 2M, 0, 6M >> PAGE_SHIFT, 0)
>                                             i_size = 8M
>     shmat(id, NULL, 0)                      maps 8M
> 
> Later calls to shmat() will map the bigger size.
> 
> Using /proc/<pid>/map_files requires CAP_CHECKPOINT_RESTORE, but
> remap_file_pages() does not require any privileges, so we focus on the
> latter.
> 
> Let's fix it by setting F_SEAL_GROW on the inode when creating it for a
> segment. remap_file_pages() beyond the segment still succeeds, like for
> shmem segments, but accessing pages there now correctly results in
> SIGBUS.
> 
> This has low urgency, and likely nobody ever ran into this in practice.
> Let's not CC stable.
> 
> Fixes: c8d78c1823f4 ("mm: replace remap_file_pages() syscall with emulation")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description ]
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs
