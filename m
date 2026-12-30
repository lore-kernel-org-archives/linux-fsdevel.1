Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603081;
	b=XJchOQGE3R43EhfhmKGLOXwcHwElRMOeUwTiTwQlOCHJ5xV5dAd5tfvfUmgVs7TK8KIg
	 G3aWFggSwHBzhUzI4X9/2yZsFmfa9w2PXB/nO09nqTyxxt72PWNiJaA6QyCs+i+ZrwhRw
	 hOm+Mn8wqU/hHXvc9y7X0wACnPiHXuRVEBLnEvtR8DCBkAaQHANCC0f0R80dpM3Fu6Buj
	 ZcyxABNWBHTr2rFJQVOXPyXu8csZ33xyc9pwqdmSjd2u3EfWfYdgeNO48M7gvQKJ4YWUX
	 0imEKRHPk8AwKRkqm4GKGS1LLO0+SQRFmWQdrH40NtEQSGF/FlKSVxGi0Xr9L44ePHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603081;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iI/3ifE1h07ev0+/BWzrHdhlqzYUZ9GUaWOU6HfYJZg=;
	b=sHrLIV/ZyutqocumE1JzHtU4bcbG/bqURAY644WSJ3gTQfus2V0Alx/Glq2vqzXjl+kY
	 PxKps2ZM21D7spBG8jeNe9/H5h/D8h58q3vjt5lxeNfwufuX0sRqglu6XKAr67+uJzdTB
	 ckQcsgCUF7S4jtkDTDqopWRgIbeK8G+Zh0jgKZwrKWkO5CMbARehsGd7qetwGQAoAiT0F
	 caWcCi1PVTbwKFQoqtJ3/b+M9vRe6bThR/qnfyjIt7skZ+wPHuRGxuOEG3Hid5n1v6hmq
	 43bMuns9ng07hHhV5DD2X3MpP6LtGTKPCbEtoUSQljwCIbSzEtKVQKwINzuk64sCfdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r6PXNznU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2E1606A31F;
	Wed, 30 Dec 2026 03:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r6PXNznU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9B61F000DA;
	Wed, 30 Dec 2026 03:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798603081;
	bh=iI/3ifE1h07ev0+/BWzrHdhlqzYUZ9GUaWOU6HfYJZg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=r6PXNznULxx+0yKBAGbJKrK5M8+xUk4NgzGi4SK89Jq8f5kYIYAvOLcY4yh89IRtO
	 XDdQ6zWBTQ+Z1VaHvwSRkge75fuWdEark1tDol5X+h8JTGC/EpcsRovVduPGSorl0D
	 XwmQhXm5BPIVa122S4inO5SehQedkBYY85cKmCIk=
Date: Tue, 29 Dec 2026 19:58:00 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Vishal
 Moola <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>, Roman Gushchin
 <roman.gushchin@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that
 move backwards
Message-Id: <20261229195800.4346e02d6ae8285f37fe9737@linux-foundation.org>
In-Reply-To: <20261230011901.1318728-1-qiliang.yuan@linux.dev>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
	<20261227224653.0c5013ef4c3e02f3748ab255@linux-foundation.org>
	<20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
	<20261230011901.1318728-1-qiliang.yuan@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 09:19:01 +0800 Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> On Tue, 29 Dec 2026 15:34:10 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:
> 
> > And boy I agree with myself now!  I've done ~7 rounds on this and every
> > damn thing I tried ended up regressing some other case during testing.
> 
> Thanks for spending that much time on it. I ran into the same thing.
> 
> > Qiliang, am I correct in believing that we've never adequately handled
> > this access pattern?  That there's no known previous kernel which did
> > this well?
> 
> For MADV_SEQUENTIAL, yes, as far as I have tested: it was already slow
> on 6.17.
> 
> For MADV_HUGEPAGE, no, it worked until 7.2. The 2 GiB walk took 1.42 s
> on a 6.17 distro kernel and 0.53 s on the parent of 0b9c0aeba938, with
> read_ahead_kb 8192. That part is a regression.
> 
> Without madvise(), current mainline does fine: 0.6 to 0.9 s and 514 major
> faults, because read-around also covers the pages below the fault.

Have you done much testing with MADV_NORMAL/MADV_RANDOM?

> [...]
> 
> > I'm presently trying to find an adequate solution which avoids adding a
> > field to the vma to track corner-case readahead mmap access patterns
> > and which avoids newly introducing page-table-peeking into readahead.
> 
> I tried something after your first mail that needs neither. When the 2 MiB
> range above a MADV_HUGEPAGE miss is cached and the one below is not, read
> the faulting folio, then the one below it in a separate call, and set
> PG_readahead on the lower one. The fault that reaches the marker reads the
> next folio down. Misses still count in mmap_miss as they do today, but a
> backward walk hardly has any.
> 
> The walk then takes 0.38 s with 4 major faults. A mainline run earlier on
> the same day and VM took 16.85 s.
> 
> It is not free either. With 8 forked processes reading a cached 2 GiB
> file at random in a smaller memcg, it reads more than mainline (medians
> of 10 runs, 20000 reads per process, measured on an earlier prototype of
> the same idea):
> 
>   memcg   mainline (MB)   marker (MB)   change
>   1536M             928           981    +5.7%
>   1792M             729           840   +15.2%
>   1920M             547           622   +13.6%
> 
> This comes from random misses that happen to have a cached range above
> and an uncached one below, until mmap_miss stops them. I can send the
> code if it is useful to you.

Please do.

> I have not run your patch yet.

Not worth bothering, really.  Let's find a fix which uses the existing
readahead machinery without introducing that pte-peeking.

> I also have to correct my cover letter. I said that loaders copying large
> files out of a mapping hit this. I have since tested memcpy() of a 2 GiB
> file in chunks of 1 to 32 MiB, with 1 and 8 threads: mainline takes 0.3 to
> 0.4 s, because the copy only runs backwards within a chunk while the chunks
> themselves move forwards. So far I have seen the slowdown only when a
> whole file is walked backwards.

Well that's the access patterm we're trying to fix, yes?
