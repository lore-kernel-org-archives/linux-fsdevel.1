Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593555;
	b=h95cQD+m+QpIo5BTnN3WF8rF8l/BERYqMsSywnZHXKg3MqRlLjHNscmf8jnXQja4yC4w
	 DjK4yBEYbIv3fhVNPS97X4MhSXmghLClps8q3W0LrNzNxXuup9ocuXJTQLFYy8EddkK+g
	 cWA9QMIsrlcVvbU7EOmOpcEqLmj6j9pmcIMTYZqjh7jCQa3fFDe3VThtEW96y50VNlATl
	 QNO8iBOhFyxJNEleOsJU3o7bRDsvYDv0MHJNfinSNi8MLro835QAt+55cqKoYf5qCqPo/
	 aw+qhTaYr1JxXbrYiPHQSnP364MxnGleFmlLXkL5Eh6mos0IC3O8AsZ9nXRbs4A6tpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593555;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=smm1UqxCTUgzYGVXTh8giHIrA5NqyxY+WsTXPUZhgi0=;
	b=Uadk036ANzhFJIqlbPpvAAYojV9M9abbeFw42XO0lbqLX0XIA78oEtCUGqskcrSwWK1S
	 BxCsU9rHatePVk0+KuimtkuzlT4JheDmRnlWUoDoz71+LB7NshkI1T2Qzzh5kxEbWM4AM
	 0Q/8Z9fqsJToqe784vrjA+WXS+ODu4Uy+bMuC3NSoB72MmMPipBUGip9SHF64Nc0/qMxf
	 HbMWjFJYYda1fUN7Hv85vNbQbnhHKFK1IYkZTqqf17QMD1u0KzPnAMHaDHvpQnRD0jT8Q
	 6801ifFIA4MjZGFzKZa8GAtkhVZa44ofPz2I9fNJSDNBw3gth3KwOKtIogEuLNugCVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YZCdeQob;
	arc=none smtp.remote-ip=91.218.175.22
Received: from out-22.mta0.migadu.com (out-22.mta0.migadu.com [91.218.175.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE68B606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 01:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE68B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YZCdeQob
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VT6dgop8dG/xm/QEw9RJz9be+IYmvGoMqU/0+hdrfj0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798593551; v=1; x=1799198351;
 b=YZCdeQobQyqGi3JM7gLy+XIzNBGA2EUQe+sg2BMJWhjWAg9nK7vYMVUM5WnTlLN0iHjsOvX+
 UzP3M3dpgDnY1DEvCQEWwcxZcYJr15MMM++NQXpzLMiEFZXF0rkbXEky/N1Wzj1UE3IilRqumL/
 lxZ+PeJS5pR3j4BUKOFNs3Pc=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 57a05989dae9b3e6;
	Wed, 30 Dec 2026 01:19:10 +0000
X-Mizu-Trace-ID: 57a05989dae9b3e6
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that move backwards
Date: Wed, 30 Dec 2026 09:19:01 +0800
Message-Id: <20261230011901.1318728-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev> <20261227224653.0c5013ef4c3e02f3748ab255@linux-foundation.org> <20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 15:34:10 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> And boy I agree with myself now!  I've done ~7 rounds on this and every
> damn thing I tried ended up regressing some other case during testing.

Thanks for spending that much time on it. I ran into the same thing.

> Qiliang, am I correct in believing that we've never adequately handled
> this access pattern?  That there's no known previous kernel which did
> this well?

For MADV_SEQUENTIAL, yes, as far as I have tested: it was already slow
on 6.17.

For MADV_HUGEPAGE, no, it worked until 7.2. The 2 GiB walk took 1.42 s
on a 6.17 distro kernel and 0.53 s on the parent of 0b9c0aeba938, with
read_ahead_kb 8192. That part is a regression.

Without madvise(), current mainline does fine: 0.6 to 0.9 s and 514 major
faults, because read-around also covers the pages below the fault.

[...]

> I'm presently trying to find an adequate solution which avoids adding a
> field to the vma to track corner-case readahead mmap access patterns
> and which avoids newly introducing page-table-peeking into readahead.

I tried something after your first mail that needs neither. When the 2 MiB
range above a MADV_HUGEPAGE miss is cached and the one below is not, read
the faulting folio, then the one below it in a separate call, and set
PG_readahead on the lower one. The fault that reaches the marker reads the
next folio down. Misses still count in mmap_miss as they do today, but a
backward walk hardly has any.

The walk then takes 0.38 s with 4 major faults. A mainline run earlier on
the same day and VM took 16.85 s.

It is not free either. With 8 forked processes reading a cached 2 GiB
file at random in a smaller memcg, it reads more than mainline (medians
of 10 runs, 20000 reads per process, measured on an earlier prototype of
the same idea):

  memcg   mainline (MB)   marker (MB)   change
  1536M             928           981    +5.7%
  1792M             729           840   +15.2%
  1920M             547           622   +13.6%

This comes from random misses that happen to have a cached range above
and an uncached one below, until mmap_miss stops them. I can send the
code if it is useful to you.

I have not run your patch yet.

On your first mail: two of the problems on that list are real in v2, so
please don't take it. In the forked random read case with a cold cache
and a 1792M memcg, mainline read 1430 MB on average and 1492 MB at most
over 100 runs, v2 2914 MB and 18604 MB. And with 8 threads walking
backwards, only 211 to 323 of 400 ranges were mapped with a PMD, against
361 to 400 on mainline.

I also have to correct my cover letter. I said that loaders copying large
files out of a mapping hit this. I have since tested memcpy() of a 2 GiB
file in chunks of 1 to 32 MiB, with 1 and 8 threads: mainline takes 0.3 to
0.4 s, because the copy only runs backwards within a chunk while the chunks
themselves move forwards. So far I have seen the slowdown only when a
whole file is walked backwards.

Thanks,
Qiliang
