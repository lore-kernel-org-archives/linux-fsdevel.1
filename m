Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023051;
	b=YOIuBRD8qwh7yc5psZzlIMkPSqWiGZxRPoEGOXee9Bj4qdr63A9vetcr3ppXBSunY2f2
	 BTids/U3KWROIER3chbY3xfW4YTjodUQjYh5DSVnxPqrTgmVoIP204odYz32j1CGdLJyu
	 FauBvxxX5cqEb8cWttDgd909V228bvPLSmJq1ncVvmlv9CSTApr6A6aUTcGMlppWrpUGv
	 UcAV6IovH39qN4oN4N3cMWUQid5F5WCAMuF2K23TmpXv487FtC2HBw2VXH6LG9XD0+RDg
	 gyQsiVu6MYpqA+SI1dPlQfBYwhNAsitG5aKjNddw3WmmVMKBT+OvIMJhq2F3D+7acrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023051;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YN49Xb+Tv7VRdVbxdHXtANxAJLSy8m0ui86HnDgP58k=;
	b=r3N/XAvwgwMyKMQkahdU7r6ltBr8kVIL1SL6SlHWptCgcz3lVR/xCdlxjtsgoYWxi+L9
	 dCriIxtx2GXqyyDcKdz2+Yt86+WRNSBmw2LYzH4WlR4LFFp/8reyVcTkQIVV+sAgnj6Gf
	 8BoX0PH4Ydxdoiop40rooiypcXuyVVnKq/AmBxQdJSeR8CqBsbCeoC4UzVUwUNGeyiuh4
	 hYct5RywETUG3IWuW42pHk65egO93ByBLfxD9coXfOH27ccR97j3+7k8hXZJb23GQKuSb
	 fjFFti06zdusUvRTnKG8qDN3hy2s+YdJzSaniuQOWefvS/nXzm/fPhKd7FxeZgzZSqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jopB+9G6;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9AD606A339;
	Mon, 30 Nov 2026 07:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9AD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jopB+9G6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796023040; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=YN49Xb+Tv7VRdVbxdHXtANxAJLSy8m0ui86HnDgP58k=;
	b=jopB+9G6tET1WKAUU/2wnR8P+9Q3RWC2Sy6nLWVgT8y9GcIvPHVsrpNerv/OYFj86wtz8ih0Wsne5ioJFRJDT1+fMRXy5bhs+FzHuPQdqS7hcK3lkQISmOehcbcGmPaO3g++5JAFZkowG7RZvmWA1CWoQMzktz3hOkBENoxDMaE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=26;SR=0;TI=SMTPD_---0XFgxsJQ_1796023036;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFgxsJQ_1796023036 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 15:17:18 +0800
Message-ID: <fa878fad-3936-46e0-8dc6-65be23d8dae7@linux.alibaba.com>
Date: Mon, 30 Nov 2026 15:17:16 +0800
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
Subject: Re: [PATCH v2 2/3] mm/khugepaged: allocate page tables with NOFS in
 set_huge_pmd()
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Dev Jain <dev.jain@arm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>,
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-3-azpijr@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261127091344.113688-3-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/27/26 5:12 PM, Jose A. Perez de Azpillaga wrote:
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
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
