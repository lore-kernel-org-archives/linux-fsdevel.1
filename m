Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004511;
	b=R7qfUohBeO4WI1k0M0nGu/bcXvHx6rNPjQyARno3BLqgL+7/hbvzvODK+U2BmbQtkH7j
	 6EkGYVBU3XBQVM1ijKTaDI+t6nC5e45gmiNuPtcYYRoonVrvxQGv+sWYUJh4wdY5iX11G
	 UdATyNuhHFCdeXuylrAdodsa7ayI4QbiMoRBugQlVO1i3JWoC4fuT7rRwXAj0uAziVkFg
	 YxvMhb4mEe90WnyAkYhfWMQ0rPZ7bCJgJyaLDeqOvooeiOkudxOG9/zyW9wpK10qhac3c
	 Jak2sCjy2d8oNnyPygDkO09tj5VnMqQtE13hO934oSfcUJ2pFT1XcLmFfw+DCWIlTqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004511;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=3ekHMPhW7ZmP8ATM9lZfLXVB2hcs9DZe6GLsjH5h8fg=;
	b=JNrPgPPDw2f+NIEsKSoJW1iGKvlRrJpaQepqCtnzJaWnkh7s7/ubQwMIw5A0TsWw5jkc
	 UFX2yb2E4MoOri5K5bROdzx3dl2bS9eZUpbWrwtUg6sEaV+y+oAGmFAq8gUbcYgjinKf6
	 CY+LgfZB7bECsPkbj5+mdnxg/6nBSTjdWLc3Zt/+iUR2SOEFqV9wkKfFuIstWR8rHilWc
	 4dpRLwnuYkfuqp2T6NFKXoN03wq7Kl30lTS7KW0+xSlUfI5BQB8U/AzwHUfqf84qvUz/y
	 ZY5pCIJ2kkvbZJZkIGdIagaaWSZ2Qi4/opkNf0Lla4ya/LpoB7ap0pamQrQRTtvvSLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1F3606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 15:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 2C5DF68C7B; Fri, 11 Dec 2026 16:55:07 +0100 (CET)
Date: Fri, 11 Dec 2026 16:55:06 +0100
From: Christoph Hellwig <hch@lst.de>
To: willy@infradead.org, jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: what is the correct hugepage dependency for large pagecache
 folios
Message-ID: <20261211155506.GA25169@lst.de>
References: <20261125084300.GA23551@lst.de>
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
In-Reply-To: <20261125084300.GA23551@lst.de>
User-Agent: Mutt/1.5.17 (2007-11-01)

Any comments?

On Wed, Nov 25, 2026 at 09:43:00AM +0100, Christoph Hellwig wrote:
> Hi all,
> 
> we ran into an interesting cluster of issues with an LLM review for
> the (not upstream submitted yet but public) xraid code.
> 
> The LLM complained that largest_zero_folio might only return a
> PAGE_SIZE zero folio, and this can happen because either:
> 
>  - CONFIG_TRANSPARENT_HUGEPAGE is enabled by has_transparent_hugepage
>    returns false
>  - huge_zero_init can fail to allocate a PMD-sized huge folio even
>    when transparent huge pages are supported and
>    CONFIG_PERSISTENT_HUGE_ZERO_FOLIO is selected
> 
> This boils down to three interesting questions:
> 
>  1) should mapping_max_folio_size_supported check has_transparent_hugepage
>     instead of CONFIG_TRANSPARENT_HUGEPAGE, or do all the required bits
>     for large folios in the page work fine even if there is no hardware
>     support for PMD-level or other mappings?
>  2) should huge_zero_init aim to allocate a large zero folio even
>     when has_transparent_hugepage returns true so that file systems
>     can assume to have a file system-block sized zero folio?
>  3) should we fail to boot if the allocation in huge_zero_init
>     fails?
> 
> Note that only 1) really applies to the current upstream kernel as both
> current users of largest_zero_folio can fall back to building bios
> with multiple segments of zero_page, but for some of my pending code
> that won't be as easy, so if we can't actually reliably get a common
> zero folio of mapping_max_folio_size_supported we might have to allocate
> a duplicate one in fs code.
---end quoted text---
