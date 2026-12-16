Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445183;
	b=psEBhy74sx0Yf+JShi9xAEXLgXhP5FDURd9d56fxcjOORVTVq+1fYajWakWWZTgSmk+n
	 t2Cri0/d2XxEb0LwgOm2I8s0/dGOweJwufTKZS7qjLpltpwZU7TMPautfkwYS+FrpMpaF
	 rtd5qBGx5ULrIR/sgUCA3wzB521FMiXGCv7pkki1JVg+iV6DqjJMpjEs0gP+84S1cDowM
	 RKQFLPoBRdOn5eLy1f6qb4sAuw/Vd/btM3eCz6PP1PvdpQCYp9pHa78YlTwg93tjxbh8/
	 Moil5hItc8+ENcVMaJNjhtPiq6OjBHveTUDgDGlr8wRt2QlFlNnohzMVNMwIgG/O4Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445183;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0bfrQaleIgdVpTeXGwf3ClgEhDnci9UAoEit1X4/eak=;
	b=PJo3Pg5xg4l/ZBvRFPhk4J4d9JjIO2MBTkA1JPB5fOuCw1ly0gYdofnB4VI0jCi0VVyE
	 qvNcL8EwvHoAPkPpOF2sNsvlIGoB/HIVEvA+RYmNJsB5zXa8rHjiFZo6HrWrWHpITlx9+
	 1IZAogk/Pju3JR3mK/iIsesSOh8LZb4qTkNC9VP1V3EI603IZddh6pVQbRSvyQ2hQCRlu
	 Wnluk5Hl8j/qF8OZvCkiTEHAiwripqGHBWvseJB5gxacf3CpZkZOmlDn5aPIumX+UNNOX
	 CGNzeUUvGZSL9dvTSfmie+XGRTXcD5cmxzpbbcC+QY634aS84Msk20OjkUVegvty4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZT3VKls;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44403606A31D;
	Wed, 16 Dec 2026 18:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZT3VKls
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867D91F00936;
	Wed, 16 Dec 2026 18:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445182;
	bh=0bfrQaleIgdVpTeXGwf3ClgEhDnci9UAoEit1X4/eak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mZT3VKlsNwv1sWIS6XxryxHwnN0QRSDV+nKQ9PkN6PjiRhu304EBXRNVTGc8kGVyE
	 J8w4mUdwK+WlPJNCG/DAgGlTvTTTeltw6lNeAfSEh80zU9R2/si1vtZLp9qh4PZERj
	 QZfb3MNTRuti5IU0NlB30hDvJgj8c7TGju24dJwp5T5e8+gyiokYk/whKDMdM/A1th
	 RvA8mNr272zN4aWnGM97B119AoAOI6psISoJJ518YSazgj3r7LnGqLbXNwfQs7FzwL
	 PngzLcGHx7cc9kcFf5sO+GiPrg3EMFkWo1b0EASPGPcZIfQZcOBksiomYLVUEpJXZF
	 lh/JQBR+LBAwA==
Date: Wed, 16 Dec 2026 18:19:33 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	James Houghton <jthoughton@google.com>, Peter Xu <peterx@redhat.com>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	Arnd Bergmann <arnd@arndb.de>, Andrei Vagin <avagin@gmail.com>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial
 hugetlb page
Message-ID: <ayLWHEtAO5lIhq94@gremlin>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
 <179744217098.1830275.13523947604172975022.b4-reply@b4>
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
In-Reply-To: <179744217098.1830275.13523947604172975022.b4-reply@b4>

On Wed, Dec 16, 2026 at 12:29:30PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> > When using the PAGEMAP_SCAN ioctl specifying PM_SCAN_WP_MATCHING, hugetlb
> > pages cause a bit of a headache in do_pagemap_scan().
> >
> > This ultimately calls (via the pagewalk API) pagemap_scan_hugetlb_entry(),
> > and if a written hugetlb page does not fit within the remaining
> > max_pages budget (i.e. a partial hugetlb page), it skips the range by
> > resetting walk_end to the start of the page.
> >
> > However, when it does this, it still returns 0, so the walk continues.
> >
> > Subsequent smaller entries may still fit, meaning that pages beyond
> > walk_end are reported and write-protected, and walk_end may then be
> > overwritten such that the hugetlb page is skipped altogether.
> >
> > Fix this by returning -ENOSPC to stop the walk.
> >
> > Since the range was reset, do_pagemap_scan() would then retry from the
> > same hugetlb page indefinitely, so also terminate the loop there if the
> > walk made no progress.
> >
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> bleh, looking at sashiko and reproducers, seems like we need something
> like pagemap_scan_private.stop or PM_SCAN_STOP.
>
> since we already check p.arg.* values, maybe pagemap_scan_private.stop
> is cleaner?

Yeah I think so, I wouldn't want to expose a new flag to uAPI or confuse
things there. Will fix for v2!

--
Cheers, Lorenzo
