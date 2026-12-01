Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129356;
	b=hWE9/U+b+qjRlEqf5ZVqtRbHCbOsYvzb4hvYpUcJWhXsnYVyd4wtANHffNl3fotUGD95
	 y7arHZym3rrQLTVa2f+lqbcfnbCX4sNakH8NpR0DjoXZA/sYLiNyWV2xjRWJ+Sn522Ce5
	 jCczO6CvI9N9st2UCaHAldcQiavp6t2SIKkwls2hifrA6VT/U8j9oFQ8QxDD4pTtvlwnx
	 kiNbu0JZBZxLUYmePO0egAY+YMlEITBA4QKr4Ixpw0EBUYs7V/kmgjaq0QYFzCmJusaOh
	 +ltRMadu4sl8KZ3hNhUP9o9TJadS5a3A/htPaNoNrGMZA3LMdW60dOLWWXxGqtqjBzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129356;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=K7vPsZzAvcpDAC44g7/mfnvt5Sq1IYLeeJTSP5hdNj8=;
	b=xvwZGPlTfckKvUFEkpaQQPCMYCRL1zsZ3v9e4i2hLKJveb6FcVQZvcPjqlrxkTxNjBQ4
	 COqFWlJQ1kcBHsdXSzXGZ0kFvQ1Sa9w4Y95FyPBFMFwYyZEn/HD0EHxDmI3hDQmjsHJIO
	 3AC3aL8xb4mLEczXFLORiKS8IBV0hs7k8vjWKeQIGKiQmUOTK8RghdU9T6ROfYL8w0S3/
	 wUQ1qTknUZIvOzHRcD2RU8H5Z98A9D/scDOYMjGnPTVD2QIeRrPcWKQk8W5Bx/sGgVZFx
	 UbiVEKYV3NXVs/TKqs7zI04kanueDeqB02qz4tAYEQLIkSZAtj4abtbadN0AFvdUpnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLtqtQsN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E7F606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 12:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLtqtQsN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7881F0089A;
	Tue,  1 Dec 2026 12:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129355;
	bh=K7vPsZzAvcpDAC44g7/mfnvt5Sq1IYLeeJTSP5hdNj8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LLtqtQsN/tegL9VYHDaTk/19PCL3uiyyqCxaV0F/RDvsmD1bsbtgc+5H+vw7ItLSL
	 pMhc4tRbju/xkOIGNO6luEoletRxJpEaCRf+OTkRCZiwmvOkJjBpJpWJBroLfsIWH+
	 bfW23NY8l+FUhmqL2BPQAGnpggBySxa3K2dm01v4qjvhK6dBq5HPFoKbGYRfHFoJYs
	 P9a5axgI1BN+Hi6DksE8kqrCeRu+/CwUK8EgXM5rINxrOg5r5evDD52EDq5Tak0D/R
	 b7AoUHDzhypunJ8V9DNpI1FIUNesTfyd15b6JrYe+SxPQCuSw2T2SY0G3vUX/+9UjS
	 PkvjG3E6NT6oA==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Zach O'Keefe <zokeefe@google.com>, Hugh Dickins <hughd@google.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>, 
 linux-fsdevel@vger.kernel.org
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
Subject: Re: (subset) [PATCH v3 0/3] mm: don't allocate page tables with
 the folio locked
Message-Id: <179612934784.21600.7678025931820477340.b4-ty@b4>
Date: Tue, 01 Dec 2026 13:49:07 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Tue, 01 Dec 2026 12:53:18 +0100, Jose A. Perez de Azpillaga wrote:
> David asked for the remaining places that allocate with __GFP_FS while
> holding a folio lock [1]. The fault path and khugepaged still allocate
> page tables that way.
> 
> Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
> Patch 2 does the same for the tables set_huge_pmd() allocates.
> Patch 3 makes finish_fault() retry the fault instead of allocating when
> the page table went away after __do_fault() checked the PMD.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/3] mm/memory: allocate the deposit page table with NOFS in do_set_pmd()
      https://git.kernel.org/mm/core/c/d1e37409
[3/3] mm/memory: don't allocate in finish_fault() with the folio locked
      https://git.kernel.org/mm/core/c/72b22043

-- 
Cheers,

David

