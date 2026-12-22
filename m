Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928673;
	b=C3O/8x81OskBLYq6D0hiv9qKx7/B60EAhCFRbg7Yq/pGaqPc16taEfFJjKb6Cw/ykOH+
	 7AopsZ8uoBIZTNZvKfynfRnKPKQFji/2MknrZI8kRAm+bllxrl97rRQ5dvtXeuT1ebhK/
	 aaDFuBeoclN/PPY/s1iV2qe8mi4GtIfaIbxUyIZh95a/Im3OmyW5377bdXGtxULtfuCXz
	 Uq/06YSh+B54cGw4pvS4oUQppywbO6Faq+PnBmD+qEG7ie1gkfjygmXaobcNUTltldEJT
	 cBasdpWg117ZQU5lvQsDizv8PUFlZN4u3LTayu8M7Lsgpk6uArxhOpNN9HCzZvo8O8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928673;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Pitslu6TfdEcaJvzs49qTRCdbrz1B4EFaRLXFEHOnnc=;
	b=DibCW7ekhc3OqNnEcuCTWOCKFW0+P/WvGCbpSgtIRPVCI2cG4uEYGs0hGd+HmK2KIauv
	 Fv4v0u96idKRKVq4ax4hYFyaYRDn1N4ogi/qzXIvTIlqICUlHc0ZT04EB2UgqS/l1dkEQ
	 oK2EYGuKNVvyeWIgpzq3DLjjTIIGv7YdPw7o1bAO3Aa2Vo6y+Fg6I+gM4H3ge9OpuFWu7
	 me3XFg2Q3NrKhUxPu04+NNqhGK31q4SCDrowhzf+8qGBFWUx8bldiisK2eV0T9J2AjGCN
	 Zstj2IpmspBuFxP3tlBwg9EXAQJ1kEAQj0vROlMRCZbeiqPYF8RSmax5cBBlB1hTKpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527DA606A333
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 08:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527DA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3236868D4E; Tue, 22 Dec 2026 09:37:49 +0100 (CET)
Date: Tue, 22 Dec 2026 09:37:48 +0100
From: Christoph Hellwig <hch@lst.de>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, willy@infradead.org, jack@suse.cz,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: what is the correct hugepage dependency for large pagecache
 folios
Message-ID: <20261222083748.GA13420@lst.de>
References: <20261125084300.GA23551@lst.de> <2c19a3d5-ffcf-4ee4-bef3-f6a965442286@kernel.org>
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
In-Reply-To: <2c19a3d5-ffcf-4ee4-bef3-f6a965442286@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 17, 2026 at 10:54:34AM +0100, David Hildenbrand (Arm) wrote:
> >  1) should mapping_max_folio_size_supported check has_transparent_hugepage
> >     instead of CONFIG_TRANSPARENT_HUGEPAGE, or do all the required bits
> >     for large folios in the page work fine even if there is no hardware
> >     support for PMD-level or other mappings?
> 
> There is ongoing work to decouple "hw can map a PMD" from "supports large
> folios" in a better+cleaner way:
> 
> https://lore.kernel.org/r/cover.1789695931.git.luizcap@redhat.com
> 
> >  2) should huge_zero_init aim to allocate a large zero folio even
> >     when has_transparent_hugepage returns true so that file systems
> >     can assume to have a file system-block sized zero folio?
> 
> We could do that. Does it really help to simplify things?

Yes.  Right now code either has to loop over smaller ones.  The current
intree code can do that, although it adds annoying extra code.  The
xraid code under development can't as it doesn't have extra bio
segements, so for now we had to switch to a separate local zero folio
instead to cater for this case and the above
mapping_max_folio_size_supported one.

> >  3) should we fail to boot if the allocation in huge_zero_init
> >     fails?
> 
> I mean, can we even hit that on any reasonable system? IMHO we can also just
> give up and panic.

I'm all for that.  Only helps once the other issues are sorted.

