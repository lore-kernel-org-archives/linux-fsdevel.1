Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677934;
	b=HIQRbGOMIm/NUGLFjBuS93f9FwkGutnGVEuuXZ42gLozJq3D/skxangJrdDbMZWHPCh3
	 u2poQvL/kztbbZRlwVthsY94iL3KfTE7HcrnispIqI286BVRmvoWmvU0JDAqpFxDaRY1Z
	 D7erV1NIeIzjTjulIXTum8Ur2oUCRdnU0Ns/OWA9fhu7GGPVp5wn6rRJVIhWmCj5e7+E2
	 +DBFlgsioA5sKe4OAJTfsXU2Ndh+nmAZsq5tfN0OUGrkc4o10TFCIVf/dEr4ieyaLVNwp
	 lAWCE422ALlcOnEk5uKlQ9QzTMDakOZSWIL+oa+pQeYcEnXdns0hos7HybkWC+VhPPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677934;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Hpxp4nRT+iYeOI9re4HmcvtVUaKaEpk/VqcWKRsEI1I=;
	b=b0IzMbZhfAP467lHcSMhvUzyrnffZpM5GdfHcqLrXOn6mmY0xFtLy3nf0KV4WUgNN/Ke
	 KTeOcqvlluF2gKyVpT0Xcw9bjhnG3CrNXCi6/bFiX8JBlflFg/cuAKMRR4O8cpStOPy0L
	 XHUTEppPifhZfgu7+ldrGHv6vOpQyWafv0hk5yIyNW7bP/dDbQalfwglS/71hSQ2MHoqP
	 ZL+edUeFWHlfa9vVyer//FI0UBEJJQeNgvRSoBxfaLZp1/VGFIK6kLE/5bS8IjnL2v0Yd
	 DXC8ROrRmuqE5c5uNWxefOoNiK5zrodkAsNiJ+Ma0IWEE9xUHGhmsZzkvrR6Gh/waJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=d9sRBp4l;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EF9606A31C;
	Mon,  7 Dec 2026 21:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5EF9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=d9sRBp4l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=Hpxp4nRT+iYeOI9re4HmcvtVUaKaEpk/VqcWKRsEI1I=; b=d9sRBp4lDu/t0Vlg6m0lAFpDQz
	Op3y9g+lSMNaIschAieHjgNloIc2zc9ceCeIgWsqtShleUWioupXCyLdaGM9EY0egVBUcQfzq9I/Z
	FU0iCxiWmyu/8hQTzGD2mpFqpBePYSWKUFY3YmcQj77LEqnSdp2wAA0dly0yBVJcHk7k4tPIRgLBx
	7OjWxAdfgP1oLBmLX3mIAo7aTnYzTz35iSCLNJQloOdant14Taj0WZ4ihTMbc10QGT1nmMVpPjytb
	anWzdrp7d2v9Xbz9OSoZDHIpC8eenukBuzuAiPB/eZ/k0hpWVMagWgmaCWFoF3UHTy64z+bff1MAM
	1mJwkobQ==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag0J-0000000DaAT-3jqU;
	Mon, 07 Dec 2026 21:12:11 +0000
Date: Mon, 7 Dec 2026 21:12:11 +0000
From: Matthew Wilcox <willy@infradead.org>
To: Carol Soto <csoto@nvidia.com>
Cc: jack@suse.cz, akpm@linux-foundation.org, linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	John Hubbard <jhubbard@nvidia.com>
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks
 below EOF are uptodate
Message-ID: <axchK-QQGFwEeB2X@casper.infradead.org>
References: <20261201212140.1168851-1-csoto@nvidia.com>
 <axGf1SvDeY8TGboC@casper.infradead.org>
 <cda86b75-dcd8-4958-8f8b-af89d0fe8133@nvidia.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cda86b75-dcd8-4958-8f8b-af89d0fe8133@nvidia.com>

On Mon, Dec 07, 2026 at 01:26:51PM -0600, Carol Soto wrote:
> On 12/3/26 10:59 AM, Matthew Wilcox wrote:
> > On Tue, Dec 01, 2026 at 01:21:40PM -0800, Carol L Soto wrote:
> > > When a filesystem block is smaller than a folio, a write that ends
> > > before the last block of a new folio leaves the folio partially
> > > uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
> > > clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
> > > file is such a write.
> > Thanks, Carol.  This is a really interesting corner case, and it's a
> > legitimate performance prblem that's worth fixing.
> > 
> > I don't like the particular solution you've chosen, partly because I don't
> > like spreading the 'may_read' information into the helper, but also because
> > callers that set one of these flags are supposed to have a fallback.  eg,
> > io_uring will use a helper thread to do the read_folio() call.  So if
> > nginx switches to use io_uring, it's going to see the same contention
> > on the folio lock because it'll always take the partially uptodate path.
> > 
> > A solutioon that might be worth investigating is marking the folio uptodate
> > in write_begin for the special case of an extending write.  We'll need to
> > make sure we always zero the post-EOF tail of a page before it's mmaped,
> > but we already do some of that to handle shared mmap writes beyond EOF.
> 
> Hi Matthew,
> 
>   Thanks for the suggestion. I tested an unposted read-side v3 following Jan’s approach, then a separate ext4 write-side prototype. V3 retains the nginx benefit but leaves the slowdown in the buffered io_uring test.
> 
>   The write-side prototype initializes unused tail buffers for writes starting a fresh folio at or beyond EOF, leaving folio promotion to the existing write-completion path.

Your description of what you've done for the write-side prototype leaves
me unconvinced that I explained what I wanted correctly.

When we do writeback of the folio which contains EOF, filesystems already
avoid writing blocks which extend past the block containing EOF -- they
have to, because there's typically nowhere on disc allocated for those
blocks.  So it doesn't matter if those blocks are uninitialised.

Where it does matter is on page fault.  Mapping uninitialised memory
into userspace is obviosuly Bad.  And we can't limit what userspace can
see beynd EOF.  Fortunateely, POSIX provides us some guidance here:

     A  file is mapped in multiples of the page size.  For a file that is not a
     multiple of the page size, the remaining bytes in the partial page at  the
     end  of  the mapping are zeroed when mapped, and modifications to that re‐
     gion are not written out to the file.  The effect of changing the size  of
     the  underlying file of a mapping on the pages that correspond to added or
     removed regions of the file is unspecified.

So we can defer zeroing the blocks in the tail of the folio until the
folio is actually mapped.  And since most file folios are never mmaped,
that delay can be indefinite and we actually end up doing less work.

The fly in this ointment is that some code may assume that a folio being
uptodate means that all blocks in that folio are uptodate,  For example,
the iomap code contains:

        WARN_ON_ONCE(ifs_is_fully_uptodate(folio, ifs) !=
                        folio_test_uptodate(folio));

and that would need to be fixed to understand that we've changed the
rules around folios and blocks that dangle beyond EOF.  There may be
analogous assertions in other filesystems, or outright assumptions
that don't involve assertions triggering.  For example, buffer.c has:

        bool uptodate = folio_test_uptodate(folio);
...
                        if (uptodate)
                                set_buffer_uptodate(bh);

... but Sashiko seems to be pretty good at finding these kinds of
assumptions.

>   Results on arm64 with 64 KiB pages and ext4 with 4 KiB blocks, using rc5-based kernels:
> 
>                                 Unpatched   Read-side v3   Write-side
>   io_uring short-create (M/s)       1.970        1.746         6.355
>   Short-write call (us)             1.862        1.753         2.303
>   File lifecycle (kops/s)         113.463      117.391       110.302
> 
>   These are medians of three runs. The io_uring test uses 32 threads reading the same 1280-byte file. File lifecycle includes create/write/close/unlink; the write-only measurements perform no reads or fsyncs.
> 
>   The prototype improves io_uring short-create throughput by 3.23x over unpatched, at the cost of approximately 24% more time in the short-write call and 2.8% lower file-lifecycle throughput.
> 
>   All 80 targeted correctness checks passed, including short/failed writes, extension and mmap cases. A separate probe found the EOF folio uptodate before the first read in all 30 fresh-write cases.
> 
>   The prototype is deliberately narrow and excludes existing buffered folios, encrypted/verity files and data journalling. Would you recommend pursuing this direction? I can share the prototype for review.
> 
>   Thanks,
>   Carol
> 
> 
