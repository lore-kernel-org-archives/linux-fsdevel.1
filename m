Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335537;
	b=Vn6iJIG76nGgd7WzD+rUoy7mBBe3vi6xjEs2POuT8LJ5AefWr6jV0ajkSUYhezbCoMh1
	 12ChtfjLgIkC7WZ9T1UGUN7TpinAJs9QX/DTZu4hhMUAISfz06anhaQe+8UsgRsYVXlUy
	 nUy3qalcpraLb7+RF+gUSnIm5MReV8drt652/G20ZR93ztvTg6LwxeR5HXmpSomIcvwZg
	 th2MLMnLJBvGXbkTu4q+O6guE57MGJPMfIkJwmiL6J+Ld0IjzHCyWLgA28CgDCeSlGnli
	 DOc3s7enQ2w+uWDxlZZlFNcATa/qtfzNEg9XcLlBMgD7ljOWHQ0ACMsUa/teF61GhhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335537;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CYJosfxzXS/bTPACOb0C7yTpfogRtFIVlC/1sGE/t4Y=;
	b=autVIQ9aNAXBmKeuPvlDF93xIAu7wtNhw+k8uzgJv6FkpamHTfUndjqvWiDdABUxqj0k
	 B0MgEb3RtSepdym4en5uixYKnyOlvuwpQxc72PDD0nyYeRPRR1ezJVGNVgHphypgp7pIz
	 U6F4gxKuNYJkWSbWnwqlQtN0sUp7QLT/s8o5RDy28QBJ66k/HgW9+10UbiYkqndQX/KGt
	 fEw3If3aAojRhX6q8drGSAA6dOX3/6LGURg78ET2Lr6PWn/5L2NYLtGeaBt+mtEG4l+lN
	 Um5HI8kIp4pQTqQqeiPIk/JLanew/ISV5T5O1bUYZmyhCYY3QtADzSDRSu6KGQ3zAfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCbR86So;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F38606A33A;
	Thu,  3 Dec 2026 22:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCbR86So
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0AE21F000C2;
	Thu,  3 Dec 2026 22:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335537;
	bh=CYJosfxzXS/bTPACOb0C7yTpfogRtFIVlC/1sGE/t4Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CCbR86So/mj0orBn7vnEMCPUZy3D4VkDLmiKOXEjjMJrCAoo0Jz/WLNmNFnX9idlA
	 mgWBtfMvjf9BNyj6K4gvk5WU+XeYBFHBXOXyLxF1YORuvJxxzS+uc6p2aTtFifGLCE
	 yhrB4cZQLDZBd8xXY4GBwmMgVLosDMYe40hgnlffmWLvXYAg9LQiznm+E/xamlHs3E
	 g1UFlcli3AhQXCPXbTaxShftYy7hrbortKpe/m9HX0IdV92pFqBCUXMH/AxHr7T4g9
	 YhdUWxCGBWRaR5asaWW7Ic4IZBXbP8jxCmTcMIBVKzSbokHK8Hjxns31hw57t5zXJv
	 oHwSsEE7bWOGA==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 77441198003A;
	Thu,  3 Dec 2026 17:05:28 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 17:05:33 -0500
X-ME-Sender: <xms:p-cRa76DK51MAWKqUG9N_qHJz8uPMcKx3EE0VUtY7EP7YDNKcgL8_A>
    <xme:p-cRa2HODxfkI4T_rrMbhD5MaDCkiP0_kh9UJYjf1Vs2PyEVM_Vw7HLKNpyKW6kA_
    7HVnXUc6kmRwiB0xPqaGjJFN1ZYSutGfL2OXJMrfa6wEF7rbaePYPzogA>
X-ME-Received: <xmr:p-cRay2QWadDJlFZ2H7rmcoMjNGlfY3MU9McU73HdrLSu4ovmRZG0qK3qjI>
X-ME-Proxy-Cause: dmFkZTEE6/L/FrJvnTQI+lqdmizkAo2UYmsbMOPa9Cd5DeGohrQbjq//md289iGoU4lc8b
    eHuJtnbwee5oztI3eTvnpJpOvYxUf79+8y/23BQQOY6X6R40jopygnK3Lyol3NDUVXVTXU
    Z+Td9wtipZgO8VnxFU1FrblnZyzQy/5Nwrp5WjYnkDTBmDBk/4freRPKtaCJz+f0K8QEcp
    t4TAcLd+SxxGTCzzbIh5/7J/DoQcYJk/GQRQJJnxLMOPZ9jFGCwKfRr7pcIWzNt+k6V7Jt
    PPf3G9neV89cr0HaiyfP5Guf3fUnKTDXkJwv4xOlMDKMpgqd7kicwJzquO0738Y8e+pGSA
    n/s4WecRcYMBbqGuGV6VvxRwYpljkqQnzxIFQCwQd5rfjV1Cwi4xOd1v/sHKan9wHgAio3
    2Pc+IY2vNC7RMJ+iH6nfXd2tfM+XGB6gi1GEVHs/WzS8EVFsAbZqUEtjAOCV/WiO+d11hL
    O2uHb73K1hbx9Pomc88c8b4gxPnbfk138F0fRLxSz86lwbDSidH4wIMUJfGVsWSJpBgUZn
    xCUxZYQiLgfvxHAIXQKGjJCBhdnqXqxp8G3axtuCUVWCiiN5ZIGOR1FJ3mXpNxBPArwvMS
    +95E5LMMViSA9YetQ8Qyo2Wkgx9+kv1J3j3ikBJvXqp945uP9iCfdI5RZDrA
X-ME-Proxy: <xmx:p-cRa1MgSQsTaEce062aiaK5Y2PMCdh5MfMRrosyVNypUt8i5wH9oQ>
    <xmx:p-cRa_AhQ8lTB6_X89YyBFIK8TAsEYGvPoMZ1PVg78JA1jdpf_H_-g>
    <xmx:p-cRa8RbiLrwu8Kz-kBxSctmvgKW8Sw1Rkspk7Gm5xXUFbWo7Jp-Zg>
    <xmx:p-cRazY3kf8p3GDEI5cPvJMjbyR7Io3NKesGtRoCcV32VAcfxKQN2Q>
    <xmx:qOcRa2czuGXUccBQoov2lkbt7eSXHOnh_C9L43WiV-VP1qwQ3WQ4Ye3l>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 17:05:25 -0500 (EST)
Date: Thu, 3 Dec 2026 14:05:24 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Salvatore Dipietro <dipiets@amazon.it>, linux-kernel@vger.kernel.org, 
	hch@infradead.org, abuehaze@amazon.com, akpm@linux-foundation.org, 
	alisaidi@amazon.com, blakgeof@amazon.com, brauner@kernel.org, dgc@kernel.org, 
	dipietro.salvatore@gmail.com, djwong@kernel.org, hannes@cmpxchg.org, jackmanb@google.com, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-xfs@vger.kernel.org, mhocko@suse.com, 
	ritesh.list@gmail.com, rvvandan@amazon.com, stable@vger.kernel.org, surenb@google.com, 
	vbabka@kernel.org, willy@infradead.org, ziy@nvidia.com, 
	David Hildenbrand <david@redhat.com>, Christoph Hellwig <hch@lst.de>, Dmitry Ilvokhin <d@ilvokhin.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, usama.arif@linux.dev
Subject: Re: [PATCH v6] mm/page_alloc: avoid direct reclaim and compaction
 for costly __GFP_NORETRY allocations
Message-ID: <axHjfsDZpq0Oj3-W@shutemov.name>
References: <20261001082152.2879289-1-dipiets@amazon.it>
 <aw12ZA6QugnWNSnX@thinkstation>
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
In-Reply-To: <aw12ZA6QugnWNSnX@thinkstation>

On Mon, Nov 30, 2026 at 01:27:02PM +0000, Harry Yoo wrote:
> > @@ -4802,6 +4802,18 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
> >  	bool can_retry_reserves = true;
> >  	unsigned long alloc_start_time = jiffies;
> >  
> > +	/*
> > +	 * Costly __GFP_NORETRY callers have a cheap fallback, so don't stall
> > +	 * them in reclaim or compaction. __GFP_THISNODE callers are exempt.
> > +	 */
> > +	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
> > +	    !(gfp_mask & __GFP_THISNODE))
> > +		gfp_mask &= ~__GFP_DIRECT_RECLAIM;
> 
> Does this apply when the order is not costly but reclaim_compact_order
> is promoted to a costly order by defrag_mode?

No, the check uses the request order and the promotion happens later.

I think the question is whether, under defrag_mode, a __GFP_NORETRY
request whose reclaim and compaction get promoted to pageblock_order
should skip direct reclaim like a costly one does.

Such a request of order 1-3 currently compacts at pageblock_order,
reclaims at pageblock_order and compacts again, then fails without
dropping ALLOC_NOFRAGMENT.

Buffered writes to a block device look like they hit this: the bdev
mapping is GFP_USER, so its large folios are unmovable, and
__filemap_get_folio_mpol() steps down through orders 3, 2 and 1 with
__GFP_NORETRY. With this patch the costly orders fail fast, but each of
the three small ones still pays for a pageblock_order pass.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
