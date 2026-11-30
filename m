Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077695;
	b=nKY01cUEfx/p/fGowaBvMhdl0I6PFURwHDEAEvQcH/1m1TU1b4eja9vNN+Yh/igkGVjU
	 a9sb9kg4/6O+bc8POlZTZgbT2n1Ga3/Q4Tz/cLhVz2A/r7Q9GFjwbo6YsTiWY2lgl3GOc
	 5OfcC2dl0DcvUSmGkGAbTamcyAWUI7cjXxAJk/3CABuc/UvKogTU/oz71G/XLM99Q5zPI
	 cqYzg3Ex0MoZNLhrS1oH0VzsABgPX7FIhztxzWAO+FoNW1H1N7Fh/RqlEes1hlF+pwhip
	 1FOMHbmZiVCKpdX9xhtjswqrpu7B58LmWGV2D4mM8JTv94RpFDB0ix77mlgVec/AMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vVgjE26QiV+2+o3nGpXvuSm7yL6PwXN0RptrpOzMaIY=;
	b=Sef64DhUXVbK/QOtlDvQn6nr2+8sxiQ0pHDb51kYMABKWkaQYT2mFsPz/iMT/CWZsrEe
	 61Udle366rL+hn/VWkOLKa5Pmm9S/O/lzxdCZPv2nty1rBUtRYWtLI5mLq2tXkbuLSszs
	 zk2Q6XmN0aU63YxCpTyqe0lgxgpJNx9tIYgsm3VzMylVk5YffEAWoP39C1SGSmFYxolMa
	 744QQAMzrcm4t+d4835DEyTlErcC4NdYvJfn4wRDnGxlMUDnwsm0JSuedV/g6uXEjPIFS
	 OwmVst2NAJw08dLBqkYHQ28PquGfzFqAoYCcQVfpoePs5jIp7zoY1ybH/Vu3ZNv/08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EZk01OT/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6994D606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 22:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6994D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZk01OT/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso136480115e9.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 14:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077694; x=1796682494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVgjE26QiV+2+o3nGpXvuSm7yL6PwXN0RptrpOzMaIY=;
        b=EZk01OT/XqG/Y5QqDqwcPv/uZWT4pq4mnxnS77crjv5QWThbETKiPQc94hYlXisbzh
         d+Hgy5VPy0HXjUJdcU+jh0tJiNvmC/Pdh3W7nQFBHz2QnouyGVZp1SaaiY9KZPm2ztf4
         DuzplV847xYjmdvIbsNG2zCzdk14BXgTqb5YxLzlGTZoQJOg1c6ciytqvQyGEHV07JIA
         BfUeUL9FE3OCmfweHXyqcLSOjh54L+ECzJWKgnm6kT0IuePolYCrO+JGkxJXfpkAV5y5
         zfygThfm9p7+TnLfJUTh+gmdqt21b6IpYGB0I7idgxZBiJTNA4eNjGNcjPugGVh2ZLed
         0vog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077694; x=1796682494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVgjE26QiV+2+o3nGpXvuSm7yL6PwXN0RptrpOzMaIY=;
        b=wAa7pf+2KWR38XIkTYy8baaxxy4TE1LMcD4w6qVFUghIEseeGCEHNJTBW9tpxRImcW
         yTcV/WBADXv5Tj+t47nt1ui/K5fM/wXevvO2kt9P8yixEKkOiNf7+tqSFUOkfMW5TAmE
         T5cM4sWHsYmnprnTq7MV65Y+3AJ+HPKW9j4820DheeUbVUB9w6lEdiP+7Ce4UoM71BH8
         6Zm78zJDqK7dzfzU2L8weFCZK2VmgziXZTwzCY/Uo/Xi5neOisGc2wz1BYQC5GiBuR4g
         UIdmOM6b129Sg9PriLFpkVTuM7TQO0BCYL1a9mpWulGV06p0tFjCHBx/VEOt+q494q12
         o/WQ==
X-Forwarded-Encrypted: i=1; AL+hErGKl3c6Mu12i2cQk65NjWK5S1U+EtQcEu4dm+as34ISNOzBi1jIxcUKPUjzMrCI3YtLXMtV4ma/FA9nxaN1@vger.kernel.org
X-Gm-Message-State: APuU4Z/AhkXg4HfagPQvIHixbRImBRHYK+5fB46jo7Osxp6JJJfgYfZ7
	14Wwk3P+NgVDoxUiO5uwBK8I5Oo+epaKIQqBjz7xUR4qlTopD/4kW82y
X-Gm-Gg: AZFdTZf5Pt1yR8hfli1AYOxGhwXqjPYzMcSK/jCpb0jyvs3L4H73JIo0MIHhMftOXcY
	i2gai/WOSKKhLP3BPzSo2YtN0IlGN9RxCV2YnZZ+vWj5BEHhEAWVl5UxaUaInCEiaP0MeKFWe+X
	3Tf0UhHLaAlzBqYyR0tOLV+6INix2hrBubZkHlba4rYJ+wQ20o1skItcN9ELQtZjHxhMJykapp2
	D+cQ9u/C3y1JOw1jFNkYqnwXUN4g/jFa1krAQfPJmjesQVH0ESh3Y9Am+jXhzK1HmgC2/e6SndD
	FedtTMvdXy6ZzD6RtVvgwQjLUkgBc2yFjMolFlZpvXVd9Ojj6Bluar7fM08dM9Aj7yr4YBdMdmy
	YoCUnHKhx37sQFMU5CUQmjxFg2mvahZGwmKVeivq/lAZsZkCSCKOPqF1z5KS5tsXmY6CTsgIcqG
	Rj2COP7COXojIG8kQpFpxhi1qbFGhfXPCP6kupxdB2XgoVY9esZ7riDG50ZIhiiVnKMhsYSCXv/
	0hZKcPR544zx7itX6y7VboEMQOw/CFE1NAxHPQyU71PzeoFI2mHMf/H09O3+9S3xpBnQHNZ6GJJ
	VcNsn4LigJKLdU9mZzuVJWg4scCNSJT/9HTFp+1bkZH4srZrGzMPKr9U
X-Received: by 2002:a05:600c:1548:b0:4a3:5aea:21e5 with SMTP id 5b1f17b1804b1-4bb887fe7e0mr716324075e9.9.1796077693532;
        Mon, 30 Nov 2026 14:28:13 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm883884635e9.1.2026.11.30.14.28.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:28:13 -0800 (PST)
Message-ID: <a54fc3e8-1a6d-42cc-b7dd-9b31f71079a7@gmail.com>
Date: Mon, 30 Nov 2026 23:28:11 +0100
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
Subject: Re: [PATCH v2 0/3] mm: don't allocate page tables with the folio
 locked
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>,
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>,
 linux-fsdevel@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 11:49 AM, David Hildenbrand (Arm) wrote:
> On 11/27/26 10:12, Jose A. Perez de Azpillaga wrote:
>> David asked for the remaining places that allocate with __GFP_FS while
>> holding a folio lock [1]. The fault path and khugepaged still allocate
>> page tables that way.
>>
>> Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
>> Patch 2 does the same for the tables set_huge_pmd() allocates.
>> Patch 3 makes finish_fault() retry the fault instead of allocating when
>> the page table went away after __do_fault() checked the PMD.
>>
>> Tested on x86_64 and on ppc64le with the hash MMU in QEMU.
> 
> While doing some digging over the weekend, I think we have another case where we
> allocate with the folio lock held: shmem_replace_folio().
> 
> I think the calling code can make the decision (shmem_should_replace_folio)
> without holding the folio lock.
> 
> Can you take care of that as well? Can do separately from this series.

sure, why not? I'll send it separately :)

-- 
cheers,
jose a. p-a
