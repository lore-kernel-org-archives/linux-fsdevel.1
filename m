Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063850;
	b=zqFUjFavImQEDvIOcM0i+3PVWP83757O85/JHtfimaj4OQCVm5FLcPV+e2OadCxeGVJB
	 AJTs54Tf4V1EKD8wHLwQAgQmq6cU8zh9i58hQ6mEUdBRp52M/2NHUs2Lr2RumWLgvqrjW
	 6nbRrIeViW4/38oC0aVmqktncoUBKv8a+Sfw8laG5Jri4uDTCyo1p2J/jrZzINd2nMSZX
	 BRuksm6ajo2VbK6owvTay84kXXhXCm46Qpj3ihmbNfIpuGmm18pdahrOWivdkMHkPzpNF
	 opuQBETsm3cGV+QZAaGREc3nJgrr1k5jjGRnr4pIu7uLQQMcDoyn7iFSkPckFBkeXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063850;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dR7xcfDb5vfSOcLXl5zkn033LQLMUxGfSIyyZZKpsXw=;
	b=c7hq6ogtWmXsD/nEl+oyoteZoXyl/Z6E9SDDLrB4afhsUcL454W4GW1aWm4VVIZ2/8K3
	 iCPfJrYh3MQQk9jqX5zKfJ3d8GwoCe5pTqxAuyvDAMTedt9jpxX4yo+wz2Md7Og2cSvS5
	 aIOWMaU4Gnl3+SgDy2EFvShBbC1G6AOabq7ultM0CayyRurgfd0UK5xe6TJ443cXcrN+D
	 z8V0cTpiuCEVADDO5If5xAyiMi0lb3t06YVAYjBbJZvYbeA33tw3wFKq9MTuaQwlaxGCd
	 4Odrk4z9ArW0I2eYfp5a76PSCVEDoaFWPbzcA5/iHXEHsVeuWCw/AqlrO6/vWIBXP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njs+c8WK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A1B606A31C;
	Mon, 30 Nov 2026 18:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njs+c8WK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE731F000C1;
	Mon, 30 Nov 2026 18:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796063850;
	bh=dR7xcfDb5vfSOcLXl5zkn033LQLMUxGfSIyyZZKpsXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=njs+c8WKEn4Ia2dhRcLslrQF2cv2Hk5xh4XnWt3qmLVei+a4Usy1ozOMPYAMqJeIb
	 FbuHWib1ivrbDnjIi2j1YBVUfDkSRyCmixeTVI9GeqA0OmfXzCwa99cLrx8PqNeuZu
	 rqWoZPURfHbz7s2YzSChom2p6car+Ziac2E2T19vgUffIAdZgNKAxIuYR8Sdz+O8hy
	 /i0V23osq/RDpg+76RHwU/nRi0Ael+D//gc5JYEnXhYIrFbHbX/8EnupPcZpEI3bfm
	 kD50ig8Ikm1mTZjDxx3o80UfGxjq1CJH0lfcKKzJ39fHh5sCq3N+mFCfuOU16oxAhy
	 66AMYveUPAtHA==
Date: Mon, 30 Nov 2026 18:37:21 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe <zokeefe@google.com>, 
	Hugh Dickins <hughd@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>, 
	Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/3] mm/khugepaged: allocate page tables with NOFS in
 set_huge_pmd()
Message-ID: <aw3Br395ETojchM-@gremlin>
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-3-azpijr@gmail.com>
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
In-Reply-To: <20261127091344.113688-3-azpijr@gmail.com>

On Fri, Nov 27, 2026 at 10:12:15AM +0100, Jose A. Perez de Azpillaga wrote:
> try_collapse_pte_mapped_thp() calls set_huge_pmd() with the folio
> locked. When there is no PMD table, set_huge_pmd() allocates the
> missing p4d/pud/pmd tables there.
>
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim. For example, memcg reclaim on cgroup v1 waits for writeback
> that may be waiting for the folio lock we hold.
>
> Allocate these page tables in a NOFS scope.
>
> Fixes: f8a01513f574 ("mm/khugepaged: do not fail collapse_pte_mapped_thp() on SCAN_PMD_NULL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

LGTM, with stuff below addressed:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Changes in v2:
> - allocate in a NOFS scope instead of before locking the folio (David)
> - the deposit table is handled in do_set_pmd() now
> - new subject, was "mm/khugepaged: allocate page tables before locking
>   the folio"
>
> v1: https://lore.kernel.org/20261125100058.15200-2-azpijr@gmail.com
>
>  mm/khugepaged.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 93d4a6f159e8..2ac8b5621db0 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -1839,14 +1839,18 @@ static enum scan_result set_huge_pmd(struct vm_area_struct *vma, unsigned long a
>  	mmap_assert_locked(vma->vm_mm);
>
>  	if (!pmdp) {
> +		unsigned int nofs_flags;

'flags' please.

> +
> +		/*
> +		 * The folio is locked, and reclaim or compaction with __GFP_FS
> +		 * could deadlock on it.
> +		 */

Again let's tighten this up please:

	/* Folio is locked, so avoid deadlock against concurrent reclaim */

> +		nofs_flags = memalloc_nofs_save();
>  		pgdp = pgd_offset(mm, addr);
>  		p4dp = p4d_alloc(mm, pgdp, addr);
> -		if (!p4dp)
> -			return SCAN_FAIL;
> -		pudp = pud_alloc(mm, p4dp, addr);
> -		if (!pudp)
> -			return SCAN_FAIL;
> -		pmdp = pmd_alloc(mm, pudp, addr);
> +		pudp = p4dp ? pud_alloc(mm, p4dp, addr) : NULL;
> +		pmdp = pudp ? pmd_alloc(mm, pudp, addr) : NULL;

This looks like a David-ism :)) [ that is a good thing lol ]

> +		memalloc_nofs_restore(nofs_flags);
>  		if (!pmdp)
>  			return SCAN_FAIL;
>  	}
> --
> 2.56.1
>

--
Cheers, Lorenzo
