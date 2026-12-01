Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130758;
	b=E5GNlQAorspCcpDPVbcOzkSKcYvjM9+yxpK9TAS6C3RPQ0pTgTFJn+K802fYmplgQ4pi
	 wIYqUbfTCSNszVhOgOcdF6OFhclLVTvVEUhv11/DBj5mZ704kavwT2kPhF8Usl9Yr2IAy
	 /QHLArN7rv6qZE+wzSnoTKspgn2jWPAKusppDOJv4GqjECxXYtnKBbJZIW1/TjqJzUmx2
	 ucrvGvjXhOAZspUYMMOhdGkUypwQNppfP9stq6H5UOFU4R9kjVvk2+ri08rStfoO0kjiN
	 5QiefeF2bIpk6uZnniV9feKnmxBoEM5jl52wsVMF7y0QO064kq0oSgtMEnFanv2ioUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130758;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bu5yXhQT5bS99uUQfoOUwfczWqxzyz8NG77Ybb/xiE0=;
	b=ymfmGPA1zqTN2Iq1i4kMQtIqauh/SeH5kkuO9sSkiKYKdQ6ENG3lbay5QWdt+4Q3FdRr
	 BaAsiKSRO3TOFFRZN9b91+Bragcil5FuWw4N29qs4AuO7yiZScLPPL+DnIFANf6+GDTBV
	 5H8EAYjU1i5CT+EJUjxeZRKL7r/mbN/BcSr65icue5Z2l7T7Xbi8WF1gbK0QZTYT16YPk
	 xbqBKOvj5E34pWsIRThonWlFTShZjh0qajELq1rxM0G8yojieaRWIWRCFAqyUUvurzFaU
	 2HkGqJsnOhjhQJQb0leHGsh57DwWxssO9pbtEtR1vzHtr03Wy1dHhBON9eUtSMRWtWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlwyfZxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF09606A681;
	Tue,  1 Dec 2026 13:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlwyfZxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D14AF1F00897;
	Tue,  1 Dec 2026 13:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130757;
	bh=bu5yXhQT5bS99uUQfoOUwfczWqxzyz8NG77Ybb/xiE0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YlwyfZxTR4VvUFuUqu0Vu3fPrqEXA2SLN+jo0jP8bqXYyndGNe3Xdp00FAuJKIbSP
	 fbN8ZVBxj4lE+ZxkiwIcVZY3Ez40ma0AGtwWCHXgvBPWP0B3DFwoNdpUJir8YEi5bd
	 PJgD30BAEwaWCa/5H6+QRRwdsw2JCT/yZfKOQiyuDe6xKWwpRs6X7vtdt//jSdYwRe
	 0iyV99ZsbXwaAue4jldvCRf1GQTTT0KnpkQXrV+X5xGYFmPMC/nx1IFcI+k88KrTA9
	 GXiINnrBoN9TtPpFYhqLZ0JTEMHm0YDIGJw615k6OsxnFO9yc1M32YOurxk+EWkzFE
	 7h5AhxRsxYE8Q==
Date: Tue, 1 Dec 2026 13:12:29 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe <zokeefe@google.com>, 
	Hugh Dickins <hughd@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>, 
	Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
Message-ID: <aw7HtMf_ALxIcTrv@gremlin>
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-2-azpijr@gmail.com>
 <aw2-nfMdne49Mf0l@gremlin>
 <667eee5b-03af-4c29-8860-c4b911b4c48d@gmail.com>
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
In-Reply-To: <667eee5b-03af-4c29-8860-c4b911b4c48d@gmail.com>

On Mon, Nov 30, 2026 at 11:21:17PM +0100, Jose A. Perez de Azpillaga wrote:
> On 11/30/26 7:33 PM, Lorenzo Stoakes (ARM) wrote:
> > Looks reasonable so with changes requested and to commit msg:
> >
> > Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> >
>
> thanks for the review! I'll address all of it in v3 :)
>
> [snip]
>
> >> +		/*
> >> +		 * The folio is locked, and reclaim or compaction with __GFP_FS
> >
> > It IS locked? Under all circumstances? Presumably so.
>
> yes, finish_fault() and set_huge_pmd() both hold the folio lock there.

Thanks for confirming!

>
> --
> cheers,
> jose a. p-a

--
Cheers, Lorenzo
