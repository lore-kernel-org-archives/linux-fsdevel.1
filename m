Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662444;
	b=EEkkH6du0vEpMESzd4xK3WNtiEmlDskwHaMiMoMdHrso3IlturXfVF7igsD9WJbIbq4g
	 g0bO+go49EAekAMaHxVXD19tOosgXaYg/WvWxvRJlNjrIyk+lws95Acq3Mezq9LUW14/P
	 DVr9iLJhlQFq4m9zxQ4pPqi3k9CRr3vdU5pWSLECKafCr4+CytlsUtgel/UuM0mFPPzbJ
	 /WzOv15uGx4nYdQ+75OB9qemrxr4XYtldNLK1Ibs1mJ1nw4lKDIdzt/xSrSrxb8BqIeEf
	 qU6iHvtWrf20hloxYf+Bpw62+0WSbkg3/xqimr1SjhPQYMr6kzQWskH6oPn73qtwb+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662444;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=elTjBQqgy+edjv8Gyrm2yI22uRRYfa3EUlPnUV90dLM=;
	b=1I3XqBHG67zWHaCMC1YGliAbmtiHi2LaDkipBWTOyJkzYWRWJ1hLafTCSVDBvxb+9gyp
	 HLGRdBcksVOAiM55VkTrdEyRj3aOrUiSSmJFu2IEGpAlUX3h/HUK5XCv6+cECUp4rZ+Mp
	 ISonrMPY/BHHPiqP35kplcqxx9I3tqz/yX65WUx9GgPrKvZsUsOqd1KlVqtPP1lFo18io
	 QncjkvagC+zjtsrERQQDVbJIzfz0k5l+gd5q8RaW+jjdCFWgx2/Itj3+T1t5hGLK4yE1z
	 RcS2/MQF211nLPBUn23P8IhNirliygS01wYZi0QkVvZFZaMwCWkJfQwu0DfuJy0UQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrSbaZtB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D39A606A31F;
	Wed, 30 Dec 2026 20:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrSbaZtB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534821F000DA;
	Wed, 30 Dec 2026 20:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662444;
	bh=elTjBQqgy+edjv8Gyrm2yI22uRRYfa3EUlPnUV90dLM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PrSbaZtB2jjZfHwduv0fcPsHYPW1OIX2uzaLR0hpn6Bzu+TRhQ0Z/C+CKuZE51ESe
	 VMgNqYoDJQ1PwI7WKPcBSPpK9SLHPqUTB7wWD2oM0XiorSo/QxWS+BoVad3fl132OJ
	 dl/pQd/RsFfVsW5gOZovgPnCZV1d9IYxQCpqNI291iOs33SnHmUWY1GZkMk8zZQ4Dw
	 Xdr+gyB4vi6MhtjE0shzi8GHkWlt/I4VQawgsuTq4GWM1lflhM8akZRENgNEHyN8z4
	 wN04ntvTPi10TSU6bibgM3FJRMNSSnrmRY7rdSinBOrBMfZ62S3osA/ZZZhPs+sr46
	 Tg1oLSm2vZs6Q==
Message-ID: <9662104e-5147-43ac-8b64-e9a6b3ae6144@kernel.org>
Date: Wed, 30 Dec 2026 21:27:17 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] fs/proc/task_mmu: avoid subpage loop for uniform PMD
 THPs
To: =?UTF-8?Q?Colin_Sch=C3=A4fer?= <colinwsnm@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett"
 <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222231710.319374-1-colinwsnm@gmail.com>
 <20261222231710.319374-4-colinwsnm@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261222231710.319374-4-colinwsnm@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/23/26 00:17, Colin Schäfer wrote:
> In smaps_account_pmd(), when a PMD THP has folio_ref_count(folio) > 1
> (e.g. shared across processes after fork or via shmem), the accounting
> path loops over all nr sub-pages (512 on 4K x86_64, up to 8192 on 64K
> ARM64):
> 
> - Under CONFIG_NO_PAGE_MAPCOUNT, mapcount and exclusive are already
>   computed once outside the loop, yet the loop still executes nr
>   identical iterations calling smaps_page_accumulate() for each
>   PAGE_SIZE chunk.
> - Under CONFIG_PAGE_MAPCOUNT, when the large folio has no sub-page PTE
>   mappings anywhere (folio_large_mapcount(folio) <=
>   folio_entire_mapcount(folio)), every sub-page has the exact same
>   mapcount equal to folio_entire_mapcount(folio), yet the loop still
>   reads page->_mapcount across nr struct page entries.
> 
> Introduce smaps_account_uniform() to compute the per-base-page PSS once
> (preserving exact integer-division rounding without 64-bit division) and
> accumulate the full nr * PAGE_SIZE range in a single
> smaps_page_accumulate() call. Use it for CONFIG_NO_PAGE_MAPCOUNT and for
> uniformly mapped large folios under CONFIG_PAGE_MAPCOUNT, mirroring
> folio_average_page_mapcount()'s unlocked <= comparison so transient
> unlocked mapcount races remain safe. Partially PTE-mapped folios
> (large > entire) still fall back to the exact per-subpage loop.
> 
> Also widen smaps_page_accumulate()'s pss parameter to u64 and cast
> (u64)size << PSS_SHIFT on the refcount == 1 / !present fast path, fixing
> a pre-existing 32-bit unsigned long overflow for >= 2 MiB THPs
> (2 MiB << 12 == 2^33) while accommodating (u64)pss * nr safely
> (fs/proc/task_mmu.o .text: 28195 -> 28371 bytes, +176 bytes).
> 
> Benchmarking /proc/<pid>/smaps_rollup on a 256 MiB anonymous PMD-THP
> mapping shared across 2 processes (128 PMD THPs, CONFIG_XEN_PV=y,
> GCC 16.2.1) in QEMU/KVM (-cpu host, 2 vCPUs, AMD Ryzen 5 7600, median of
> 40 runs, on top of the preceding patch):
> 
>   workload             before      after    delta   (mitigations=off)
>   pmd_thp_sh2_256M    0.123 ms   0.017 ms  -86.2%   0.110 -> 0.008 ms
> 
> Google Antigravity (Gemini) assisted with profiling analysis, code
> drafting, changelog writing, and the QEMU/KVM test harness.
> 
> Signed-off-by: Colin Schäfer <colinwsnm@gmail.com>
> ---
>  fs/proc/task_mmu.c | 74 ++++++++++++++++++++++++++++++++--------------
>  1 file changed, 51 insertions(+), 23 deletions(-)
> 
> diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> index 1c58b6864228..d25ddbc6f902 100644
> --- a/fs/proc/task_mmu.c
> +++ b/fs/proc/task_mmu.c
> @@ -836,7 +836,7 @@ struct mem_size_stats {
>  
>  static inline void
>  smaps_page_accumulate(struct mem_size_stats *mss, struct folio *folio,
> -		      unsigned long size, unsigned long pss, bool dirty,
> +		      unsigned long size, u64 pss, bool dirty,
>  		      bool locked, bool private)
>  {
>  	mss->pss += pss;
> @@ -1011,45 +1011,73 @@ static void smaps_pte_entry(pte_t *pte, unsigned long addr,
>  }
>  
>  #ifdef CONFIG_TRANSPARENT_HUGEPAGE
> +static inline void smaps_account_uniform(struct mem_size_stats *mss,
> +					 struct folio *folio, unsigned long nr,
> +					 int mapcount, bool dirty, bool locked,
> +					 bool exclusive)
> +{
> +	unsigned long pss = PAGE_SIZE << PSS_SHIFT;
> +
> +	if (mapcount >= 2)
> +		pss /= mapcount;
> +	smaps_page_accumulate(mss, folio, nr * PAGE_SIZE, (u64)pss * nr,
> +			      dirty, locked, exclusive);
> +}
> +
>  static void smaps_account_pmd(struct mem_size_stats *mss, struct page *page,
>  			      bool young, bool dirty, bool locked, bool present)
>  {
>  	struct folio *folio = page_folio(page);
> -	int i, nr = compound_nr(page);
> +	unsigned long i, nr = compound_nr(page);
>  	unsigned long size = nr * PAGE_SIZE;
> -	bool exclusive;
> -	int mapcount;
>  
>  	smaps_account_common(mss, folio, size, young, dirty);
>  
>  	if (folio_ref_count(folio) == 1 || !present) {
> -		smaps_page_accumulate(mss, folio, size, size << PSS_SHIFT,
> +		smaps_page_accumulate(mss, folio, size, (u64)size << PSS_SHIFT,
>  				      dirty, locked, present);
>  		return;
>  	}
>  
>  	if (IS_ENABLED(CONFIG_NO_PAGE_MAPCOUNT)) {
> -		mapcount = folio_average_page_mapcount(folio);
> -		exclusive = !folio_maybe_mapped_shared(folio);
> -	}
> +		smaps_account_uniform(mss, folio, nr,
> +				      folio_average_page_mapcount(folio),
> +				      dirty, locked,
> +				      !folio_maybe_mapped_shared(folio));
> +	} else {
> +		/*
> +		 * If a large folio has no sub-page PTE mappings anywhere
> +		 * (large <= entire), every sub-page has the same mapcount
> +		 * equal to folio_entire_mapcount(). Account the whole folio in
> +		 * O(1) without walking every tail struct page.
> +		 *
> +		 * Because mapcounts are read without holding the folio lock,
> +		 * use <= (mirroring folio_average_page_mapcount()) to handle
> +		 * transient unlocked races safely.
> +		 */
> +		if (nr > 1 && folio_test_large(folio)) {
> +			int large = folio_large_mapcount(folio);
> +			int entire = folio_entire_mapcount(folio);
> +
> +			if (large <= entire) {
> +				smaps_account_uniform(mss, folio, nr, entire,
> +						      dirty, locked,
> +						      entire < 2);
> +				return;
> +			}
> +		}

Just stumbled over this, there is way too much going on here just to tweak some
performance numbers. NAK from my side to the patch as is.

-- 
Cheers,

David
