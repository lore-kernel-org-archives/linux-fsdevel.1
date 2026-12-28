Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440414;
	b=inwTWCxWwTAlToLdtN4jrlMjhEeBP1f5VToDM4LdFHXWmMoyu1JupIK2SM5kV5Nfx3Ez
	 iSnw4DyEVh3RJzf61WBzCADNAutdtEYWgv0I/2EJIH3kK98eTfBlQdtD8gIxQT1Py68Zc
	 2DOndX+kstq4YDrUJ+IodfMyMNvquP67rhBRgXFatbJTi4SihboQZqJjJkbDbk0e7EV9S
	 6XxSQmGfjc/ttB7xniTpMMCzi/kawHu/MfQYR/c6v1yOABzqfKqCN98dnlWzOYJ7J9jtf
	 zLXuQ+qFgQ7yEGECVGU1p+DZhkdquZw+6NLsIIOFiuqrp5EDMMQ40ZXOnG0K7uYKsSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440414;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1XqcjOw7yj5CQ70nMrJhjimSwHXAfnyz7YU4/jz/YLc=;
	b=uqXQmwvE0EfPdgYiaxLgIar+x9Fl0jfW/ppg2+VnSLlcJrc3KhW/+9u7V7qRaZf+RpCx
	 ZaQL3OgWGSnw7D0PggECA7mMqchMKR92pDzc6YRFlyhGEs+9M0BgCWjvf4/Sv4ZG7M6cU
	 dF+D/4ljsaEVeMqtxJ60TCw92hKDtGsvWaTNNBaMP7CanfRuuIcv5frzrnG34KVOEwDMY
	 ufuuCnnjUf48vKBWrfFGN0mCiD5UpZ130uFWEfZn3aqVK+n/cWQJMCHaZG3gF1h4LZih2
	 dSdgCkRPaT5R0iUWOlIu484Zp0+eU89nBW0n9YCw1sYrCZOO5YloLGajhD2AfCy7g2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V6zAiJ5I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DDC606A31F;
	Mon, 28 Dec 2026 06:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V6zAiJ5I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2CD51F000DA;
	Mon, 28 Dec 2026 06:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798440414;
	bh=1XqcjOw7yj5CQ70nMrJhjimSwHXAfnyz7YU4/jz/YLc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=V6zAiJ5Ij+5YksR3lQT8DGcUqVYv49B/WF5L8IS/6daU351rY48yYoUonTQcSae2f
	 UGpVwRS/TfHfXoEyuE36owqjiG+WuQYBXgiK6HegGQUv9NQoquQx2cxNk30lLMer14
	 8GdUYrk/bdCxv/WdLLxiboDsDGE+uH1JkDx9tBsE=
Date: Sun, 27 Dec 2026 22:46:53 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara
 <jack@suse.cz>, Vishal Moola <vishal.moola@gmail.com>, fujunjie
 <fujunjie1@qq.com>, Roman Gushchin <roman.gushchin@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that
 move backwards
Message-Id: <20261227224653.0c5013ef4c3e02f3748ab255@linux-foundation.org>
In-Reply-To: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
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

On Mon, 09 Nov 2026 05:34:10 -0500 Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> A reader that walks a file mapping towards lower offsets gets almost no
> readahead from mmap faults when the mapping asks for it. glibc's
> memmove() and memcpy() copy backwards when the destination lies above
> the source, so this happens to loaders that copy large files out of a
> mapping, such as LLM inference engines copying model weights out of a
> safetensors mapping. Both MADV_HUGEPAGE and MADV_SEQUENTIAL read ahead
> only towards higher offsets, so each fault of such a reader reads just
> the part it is missing.

Yes.  It's a minority access pattern but we should support it well.

> MADV_SEQUENTIAL was slow for this before 7.2 as well. MADV_HUGEPAGE
> became much slower in 7.2: since commit 0b9c0aeba938 ("mm/filemap:
> count only the faulting address as a mmap hit"), the PTEs mapped around
> a fault no longer count as hits and PMD mappings never did, so a
> backward reader's mmap_miss passes MMAP_LOTSAMISS after about a hundred
> folios and readahead stops. Each page after that is read on its own.
> 
> Patch 1 moves the mmap hit check of filemap_map_pages() into helpers.
> Patch 2 fixes the regression: on a descending VM_HUGEPAGE fault it also
> reads the folio below, and it counts a PMD mapping of the faulting
> address as a hit, as a PTE mapping is. Patch 3 reads the window that
> ends at the fault on a descending VM_SEQ_READ fault.
> 
> Reading one byte from each page of a 2 GiB file, last page first, with
> a cold page cache, read_ahead_kb 8192, in a 32 vCPU VM:
> 
>                        v7.4-rc2      patched
>   MADV_HUGEPAGE          42.23 s      0.58 s
>   MADV_SEQUENTIAL        52.42 s      0.96 s
> 
> The same walk took 0.53 s with MADV_HUGEPAGE just before
> 0b9c0aeba938.

Compelling numbers.

> Forward walks take the same time, and a fault on an uncached 2 MiB hole
> between two cached ranges of a MADV_HUGEPAGE mapping is still mapped
> with a PMD, 300 out of 300 times with and without the series. Megabytes
> read and major faults for other access patterns over a 16 GiB file:
> 
>                                     v7.4-rc2           patched
>   1% random, MADV_NORMAL         1002 MB, 39617      1013 MB, 39617
>   1% random, MADV_HUGEPAGE       1584 MB, 38760      1587 MB, 38756
>   1% stride 64 pages            10503 MB, 2          10496 MB, 2
>   5% random in 2 GiB memcg,
>     MADV_HUGEPAGE                2205 MB, 187416     2225 MB, 187402
> 
> The walk above, run as "revwalk FILE" for MADV_HUGEPAGE and "revwalk FILE
> seq" for MADV_SEQUENTIAL, is below. I can turn it into a selftest if that
> is wanted.

We should be very careful with changes to readahead.  It's total
whack-a-mole - improve one thing and another thing worsens.  afaik
there is no comprehensive performance test suite for readahead.  It
would be great to have one but it's a more complex undertaking than one
might initially expect.

I asked fable-5.2 and 6.3-astra to find potential problems which might
be caused by this series, Please do this yourself when considering
readahead alterations!

: [2/3]
: 
: The addition of PMD hit accounting changes behaviour for all sorts of
: access patterns, including ones which have nothing to do with backwards
: traversal.
: 
: In particular, there's a risk of undoing the benefits of Roman's
: "mm: readahead: make thp readahead conditional to mmap_miss logic".
: 
: https://lore.kernel.org/20251006175106.377411-1-roman.gushchin@linux.dev
: 
: Consider several processes which inherited a MADV_HUGEPAGE mapping
: across fork() and are accessing it randomly, in a memcg somewhat
: smaller than the file.
: 
: They share file->f_ra, but each process can independently take a PMD
: fault on the same cached folio.  These hits could outnumber the misses,
: preventing mmap_miss from reaching MMAP_LOTSAMISS.  So we could keep
: doing up to 4MB of IO per random miss, potentially evicting a lot of
: useful memory.
: 
: The folio_test_workingset() check will mitigate this to some extent.
: 
: Some modelling of this scenario suggests that the increase in IO could
: be very large indeed, although the results are sensitive to assumptions
: about reclaim and workingset detection.  This hasn't been demonstrated
: on a running kernel.
: 
: The reported memcg test has a file eight times the size of the memcg,
: so cache hits will be relatively infrequent.  The more concerning case
: is where most of the file fits in memory.
: 
: Another concern is that the speculative folio is now allocated before
: the faulting folio.  If we can only allocate or charge one more 2MB
: folio, the speculative read gets it and the faulting range can end up
: populated with small folios.
: 
: There's also a race here.  Two threads fault in the same uncached 2MB
: range and both decide to read the folio below.  One adds that lower
: folio and the other gets -EEXIST from ra_alloc_folio().  The latter
: then falls back to do_page_cache_ra(), which can populate the actual
: faulting range with small folios before the first thread gets to it.
: 
: So the check added in v2 for an already populated lower range doesn't
: entirely close this off.  The result is loss of PMD mappings.
: 
: [3/3]
: 
: page_cache_sync_ra() limits the request to a single page when
: blk_cgroup_congested() is true.  The new path calls
: page_cache_ra_order() directly and can issue a full window of
: speculative IO under these circumstances, potentially aggravating
: congestion and increasing latency for competing workloads.
: 
: Also, setting ra->order to zero on every descending window means we
: never get the benefit of increasing folio sizes as the read proceeds,
: subject to the mapping's minimum folio order.
: 
: The faulting page is the last page in the window.  So the fault can
: be delayed by IO against all the preceding pages, potentially nearly
: 8MB in the reported test configuration.  With no readahead marker we
: also lose the opportunity to overlap the next window's IO with
: processing of the current one.
: 
: Both patches
: 
: The page cache tells us what all readers of the file have been doing,
: rather than what this particular reader has been doing.  A cached
: page above the fault and an uncached page below it can also result
: from concurrent readers, partial eviction or sparse accesses.
: 
: A misprediction can cost an unnecessary 2MB read in [2/3] or almost
: an entire readahead window in [3/3].  Presumably this will usually
: correct itself quickly for a sequential reader, although repeated
: mispredictions are possible with other access patterns.
: 
: There's also the additional CPU cost of the XArray lookups on
: synchronous mmap readahead faults, and the potential for increased
: page cache pollution and reclaim activity from unused readahead.

