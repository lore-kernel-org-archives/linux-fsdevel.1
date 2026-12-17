Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497234;
	b=crPDT8nBH+WdVfUiSljUNIwRZsPDGgHZ05vGbR8CRbEsL//isHY/bHIvHho8ASwRiWNP
	 /EAVtVjj88emHJijoSJdsTonl+Ljkzw5vM4oqk9Af5e5ZsipmY/p/Jtk+YYObyJ09Ukge
	 LoVEONlDmRaShmqaZBfNcBAVfjrkcD6bfqlnamRXTgPcV9pZmT8jUzzGvY7CChDQhp/Z7
	 RxeCP2ZDQMO6k12dwaDiPWAMgiC3HT/iybIkmpln7aoRkkSdG50kzx26fppg2/P9Outul
	 OSSwntk/EMBvjMXA3937jFUdHgWV9HPxEsG4b1tKhC9HhIYf9nuTHgdU6rWB0UxDLPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497234;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/dJT2CHCnug5VEjuuvwWqK00hecgrkzJX3RvHS3B3wI=;
	b=qOH+rNBjkg9Mw95afOpYLKWz5w5v1VtzdVUgjQxX/0mv4G72XjSI1VEdxZC2EOe+Urur
	 TOvhIjmii+9gxku9AiN3i926cPhL93cFxwCQzvVDQyH9n/1haO9enqFE7yPo44XIYdu+8
	 70VdeJQR0Wc2dySGsYhSexGRcT8d/GrTlVn4DP06VavSj7rJw9mvTBioihDWzgk+beYvq
	 FcXp5Y9TWQG4XuzHvsnFeV1tyHRJ4UnKWI0Y1nJqzsK89iKhBr00stTeLOS4J4WUEvnGi
	 J7neIVx/RUqSvlnOCxuXWsYW2cfMbcA1u4kG27R/kbPeqEahkmF/JdrECL7M6+YfSoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dws+JVn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B803D606A695;
	Thu, 17 Dec 2026 08:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dws+JVn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2268B1F00936;
	Thu, 17 Dec 2026 08:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497234;
	bh=/dJT2CHCnug5VEjuuvwWqK00hecgrkzJX3RvHS3B3wI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dws+JVn++zLpdF4ff1nBLAIGnij+rHzH5nmtgG1MNzmE+UzjR4wlpLPHzS4508Rhy
	 3bb6mgyPV0fw2KtF/jYf7KDdB/MvwMxF9NpqGe13eTNCXMD7KvpS07mi4XcIwf6XHS
	 eJnmEN/6Cxpv3nJrT5bU1yL34IZXy5xCuo9HbH8GwOswT5aypYrrWNpcUax6IkOTdd
	 gKN/iwbvFAslUGgCnbXjKJv2QHUbaN8vsO8yPexLsJpJ0Fi4XFtDOpEpBhzI0SE/5E
	 bmKPl/z2NwCBqoXS6DV167gqga4W0e29tguP4Dwn2ieWC52b4debWthD4U8M0V5udf
	 LIIuWQl3BO0aw==
Date: Thu, 17 Dec 2026 09:46:58 +0100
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
Subject: Re: [PATCH v3 17/33] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
Message-ID: <ayOhglQnosbZMmuR@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-17-c58829b0625c@kernel.org>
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-17-c58829b0625c@kernel.org>

On Tue, Dec 08, 2026 at 03:50:09PM +0100, David Hildenbrand (Arm) wrote:
> When truncating a file or punching a hole, hugetlb_vmdelete_list() uses
> vma_offset_end() to translate the end of the range in the file to an
> address in the VMA, limited to the end of the VMA.
> 
> However, the end of the range can lie far beyond the end of the VMA, and
> on 32-bit, calculating the address can overflow before we limit it.
> 
> Consequently, we might unmap only part of the VMA, or nothing at all. For
> example, when punching a hole covering the first 4.5 GiB of a file that
> is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
> hugetlb_unmap_file_folio() later unmaps the page cache folios, but
> anonymous folios in private mappings, and for example poison markers,
> stay in the hole.
> 
> Let's fix it by checking whether the range ends beyond the VMA before
> calculating the address, which also simplifies the code.
> 
> This has low urgency, as it requires 32-bit and punching a hole that
> extends 4 GiB or more past the start of a mapping. No need to CC stable.
> 
> Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to take a range to delete")
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs
