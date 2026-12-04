Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424363;
	b=rM3XR2xfqI92JGFY3Z2F5nw9DTNgMwwzuHrxuCKfp9FYIXiELIFB5XpaxHfvkPD/syQf
	 Xu+FhPOM2Ns+DwZcM4D5uuWSvNFXc4cvv0vEJBnxJftZhI5ziRBIrJwSFqbW71JvRXbcr
	 soAJBx2Aql4JYiMhYg+85HFMmULCRll0HXm4GDVOpRGUBlU7rlGsok+BRkMqCg7zd8Mso
	 O6TCUoii3hwaw5iZpelFwcSVw3vant5wNqz+Oyn/3q57j3D+3uhfXPUDrA5ma7ChrTUED
	 /Ptbdr1JeXDyTuSFFlBHhyV1GJgf52YJhJ+XBcOk8EIPfq1loIafwI/DbwXpJkgWQEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424363;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VzWTrrH5rqQlTz2ei7QGlbz6QW1AZbXnFH36NbTM3PY=;
	b=fvI1XbzbV5WgN32Ix5HaMCUxXghN71a77WVvPu3TrdHo5qs07dQ2O4jXdh7hVrmnWA6o
	 mCnGzXNomLKHseq9azgXXE0GSIzjtQMLgZJIy8iAgKKN8ItyshF95NgYrZAWaE4QVcrwr
	 omK42uJEYRKk6PPk9GUVPE7kRbMrYueO10Ki6uJKKI9pMYYI3YDu8QGETeW3v/NVrhAgG
	 j3kAtB7kfGzOwq4/DMuiCHPuhnsFylupIjIeTMPe4vVQ3+ms1fRBODxhTWCfF2G2gyfD+
	 ZN/yfZOuHWJUWOOS2dMiNg+WtbYB+I2HimUN8gmycp78y9vFXZBsPyUl21tlOpNircA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiuydW00;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AB5606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 22:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiuydW00
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064631F00A06;
	Fri,  4 Dec 2026 22:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796424363;
	bh=VzWTrrH5rqQlTz2ei7QGlbz6QW1AZbXnFH36NbTM3PY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZiuydW00Kk1qtj3SRZmAOmCfOy+MLySOLa3xV0iCo7r7L9lVn3fZw94ERS4b4OV3k
	 eUC6vCiEVX39tQRjUACFyaDtbO1PF4taPVZtVmv+7Uaxq99bNV3sq520uot32zRF89
	 4JNPNdIkKSF2nkKps58bWGOjy/nnelq9zqTqTg12j+5Pxld4+2i3Q06wNTKz8hixuR
	 gmR9Cv19IiPwP0X43Pkq2BlpwwzQf9FyOUPsENQJ/2WGoRNIcjGB2AdS3o2pwDyrCV
	 IodvtmaydvM7TPuQiN+o+DT+UNeqWSHh9DgmE7nOh4JwedZ5SeqwIEb/+Gr3EK1MqI
	 go1kwJFdFBtuQ==
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfauth.ams.internal (Postfix) with ESMTP id 84643198003A;
	Fri,  4 Dec 2026 17:45:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 04 Dec 2026 17:46:00 -0500
X-ME-Sender: <xms:okITa9u2CBJA0_HNvl1aP7ARis-oMysqg2gnhxA1DBoLCm3M6ylb2Q>
    <xme:okITa5dTgXgXVPqtxCk0jnNZnQ13LJmuwKXnf-nfuBVwLWaFVFYdEM8w31MBskW9W
    a2MM9prqRlnjeQePU3XFYojOxcUjlopKDxGgfG5L2fvC5lNZg1cWTDs>
X-ME-Received: <xmr:okITa8ZDYl2nbKMsSyBhILtCnVVjAYrXg4_bjM1zQhSP5ROcnMuoJatpCvw>
X-ME-Proxy-Cause: dmFkZTFC5LXTcv36HxrCZC7SLu2dOeAJJXSH/JcSsE+wpUYvT4pz7QT05FXGZ0qNcwS0U8
    h1YI0D08+EqqWDkKPehiYzirh1bcI8Ntj77cEc0kSs3K5dZ57kyh15526tYF7uHEZt2HBL
    gwMkS3Y2kIxMni5hfQT4M6f3oxfWfR5GwToJoWcDRt+2t71FFw5gEJ/ivTxszkKfMtt+wy
    XMIFj2l7MP1/hPX1wfQy57GYyI6+EgzVqVFyxemk5tm1Gk9N0yoOKy1SPEaSlc1yvo6z8+
    k6HaXYaZGkrc6sFN5nl8hCeFY3U+UOOnT1x9QMdYKS9rLwG6eYJ39lvS/9YqHyBDDgaJH4
    +cl3+KimeDMX6t7+clZqvBXqt2Y9HSym1ua0Pz6ej+2NNTKnoXPZctSOpn162W7V4Ln+la
    Ws3B1STj3fZrH1JJY7n44YIWEU89up2sgDNqz7mcGc08c9SZbVVSWnCgMlau2CFWfyCa41
    z/2xJTmFLHGl4rI7AwBhiIisYX8/QaHF9UOLioEXV6pknEYBDULNHqX749SWbXqahWHj3F
    Cyn5JN4emDgNhQfTvzs5RSCYsFnL6uNX3ijKdNEmAmPc+36ky1NOCWC+Hc8iPOMDy5rfhS
    kdDlL35F4E5/0Sp2GHnYPE4MHbK0b7nU9Y3FCroLBOoS1m2149rauDEhXzUg
X-ME-Proxy: <xmx:okITay5KCn2J5JFWI-mC4VKiO-gbqoti6tTvP-lZz4BKRyoIa4mKTw>
    <xmx:o0ITa8A4kSWOeZBaDAHnVpavadIj3j-2MVNpeNPM-9jjgHOHqw1cLQ>
    <xmx:o0ITa1l2Y8pEQORma3PyWB5HduOlg43pHqY_sQ84j6Cm1XkZcdCW6g>
    <xmx:o0ITa3mi7h-J4nKddZ3-oN_CoL-B0r8So1HSut1FWW-xZ9nu9wqM1g>
    <xmx:o0ITa0fwfzRryaKE8XhHwdQ22qJ5QLs03ydOwZ4EWEBhrR5L6lmKpHJv>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 17:45:52 -0500 (EST)
Date: Fri, 4 Dec 2026 14:45:51 -0800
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
Message-ID: <axNCXqd77MnUVhlO@shutemov.name>
References: <20261001082152.2879289-1-dipiets@amazon.it>
 <aw12ZA6QugnWNSnX@thinkstation>
 <axHjfsDZpq0Oj3-W@shutemov.name>
 <axK6nSmiF7FYG4kM@thinkstation>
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
In-Reply-To: <axK6nSmiF7FYG4kM@thinkstation>

On Fri, Dec 04, 2026 at 01:12:34PM +0000, Harry Yoo wrote:
> On Thu, Dec 03, 2026 at 02:05:24PM -0800, Kiryl Shutsemau (Meta) wrote:
> > On Mon, Nov 30, 2026 at 01:27:02PM +0000, Harry Yoo wrote:
> > > > @@ -4802,6 +4802,18 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
> > > >  	bool can_retry_reserves = true;
> > > >  	unsigned long alloc_start_time = jiffies;
> > > >  
> > > > +	/*
> > > > +	 * Costly __GFP_NORETRY callers have a cheap fallback, so don't stall
> > > > +	 * them in reclaim or compaction. __GFP_THISNODE callers are exempt.
> > > > +	 */
> > > > +	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
> > > > +	    !(gfp_mask & __GFP_THISNODE))
> > > > +		gfp_mask &= ~__GFP_DIRECT_RECLAIM;
> > > 
> > > Does this apply when the order is not costly but reclaim_compact_order
> > > is promoted to a costly order by defrag_mode?
> > 
> > No, the check uses the request order and the promotion happens later.
> > 
> > I think the question is whether, under defrag_mode, a __GFP_NORETRY
> > request whose reclaim and compaction get promoted to pageblock_order
> > should skip direct reclaim like a costly one does.
> 
> Yes, that's what I meant. Thanks.
> 
> > Such a request of order 1-3 currently compacts at pageblock_order,
> > reclaims at pageblock_order and compacts again, then fails without
> > dropping ALLOC_NOFRAGMENT.
> 
> which should be avoided given the purpose of this patch.

I am not sure. I can see it both ways.

The request is not costly, but under defrag_mode the only way to serve
it is costly work: reclaim and compaction at pageblock_order. That is
what this patch spares costly __GFP_NORETRY requests.

On the other hand, non-costly requests are expected to reclaim and
compact. If these skip it, block device writes get order-0 folios
whenever no free unmovable chunk is around, even when one pass could
have made a whole block for them.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
