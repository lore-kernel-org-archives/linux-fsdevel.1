Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382306;
	b=FOG5WWcDly6nCbrFCjLgcESX97R10Pw6AoL66+T8c6nxe2d5NPgyR2zRCkZ+w9O1LMzh
	 dMK7llo8WN1gkr6QthS1w2Uu4AU/rbT6SM6VvtK9y2QhE2SKzKWpHz3hhajrRi4s8mNx7
	 /3udePzoiVeeJ/ftoGggisjVprjs4AKAcyRzHqNNEPIAhtxr3le1n3KUv0CePfCS/XdVr
	 f9klml0/bM9FhHWFXSfzB8BIn0mEac6HDngr9iHLp88pOnbIp4EXAWaKknsSVZ+w397y3
	 egh70xs3KoiGg45COEV8QlURAHlTNJ/MEPRQzsDmC9rxvdRpiLu/G2aGrhAzFIxEDbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FU6xSL+XUAbO79Yd3kUyNp0XYiPDoEGuvohe/48ZAw4=;
	b=39uYZ45HxMOqbxFAtDTRLEXOUhsGREzLp14oqtm9r2bfxhg+fyYgkMxyesXl2wRVEgiR
	 9ZBQ7Pqg+aM+jps69+Gg7zadjaa4f9mulmtkDafiPZl3PrLzbZa5IET1hZhstRaZrBNdg
	 ZpRZK9Ndr51/AJwWcUKYPgfyCAeJW/t03mwCdl9cBJWiJV1RdJUQsga5tWhXD+q62+xcj
	 5MLGwhLNilykQF20BeZ16Rl/ssjpqUN39vmp2vdMjNnTUpBiqnEqFgaomt2tmK637pINN
	 rXsC6iuXCLOfuGs69nZ/KGcG8Li+HSkqkg0givs1aCVOEJ42VGd0mRmJ4syCoRsQ/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgViS4AB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFDD606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgViS4AB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso6093845e9.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382304; x=1796987104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FU6xSL+XUAbO79Yd3kUyNp0XYiPDoEGuvohe/48ZAw4=;
        b=VgViS4ABuyFVdtwx7qddpt6Uf8zdG/E4ru9dtpxtarjfm98/alP3nrEAob0L6GlZhz
         CkvCVWZ7O/ayFbVZrZqMSqDPglBwoRVajSFBxnvrbZu9LURoebuG+Ipzv9ZYVzOfJ7v4
         q3MFZjApGyRgWYNLnve/OXFv2NVi9uSpturi4oagf80X5obSEmmH/IBajeBYnta7T6P+
         k/kbMGTcg3Dl9lZAtSWFgmJlnNjysZ0JCkqy526wEtXac+s4CnyzSyynYQqlq2Q11yj5
         dSFe0L74lASmsTdjO3ov9xpG/4LL1SZamPezTpQd2y01qaQn7bpjR7mtowbM/tyzUT+R
         4/1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382304; x=1796987104;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FU6xSL+XUAbO79Yd3kUyNp0XYiPDoEGuvohe/48ZAw4=;
        b=OsAB4iYfbjrqLQzHBYXJZQiRUWGAE2C2sLDMfFCxe2ZCfvI/e8r/c3FJlqOq/pFRrq
         mE2r0Ko6DJ1osA+/q4pwmyd8MNcZ0o5VYPDsD7aVo4bj5DCfehphAslmk/a1GQNYlMEh
         dMhhogHORAeAdekyPAddWOCsQxu3BHrYfZSTUGCi9RL2avjEYW/uZ+/ETmeTQenuGte3
         wxTPiAKtlTIKEAegq2n9gsz3615eHB7qqTBEEXqc7xSa2WcDxI+MRSRsIB+afqPryoh+
         +5ZjOqHs3eZbltw/t2OfxXp/PZLtDOF0QdkQzCym4Q7kZdWSMUNqv31Zi6Of0tQQxyYQ
         4/kg==
X-Forwarded-Encrypted: i=1; AL+hErF7qGjonztE4POlE6bfzkjDJLSrJevBmdfqbg77OF8YMilhunqmLhInfAJlhWs7JYyZgHhxnhY13/brwtCt@vger.kernel.org
X-Gm-Message-State: APuU4Z9vOWQj3CvF6kPugTvSMDCSN37xXi08W1Tadyv591CpNQBug5Gh
	G0xpg4/yqNeSLRSmJZ+SBB1f3zyJyXcwsgcSdYw9h62asn3yBbQwlxcI
X-Gm-Gg: AZFdTZcfbKx1NVR/0c1M+xwBZ7RMD/VV+4p7MLGvNfRo7ah2dWyCrBBNI2MUgVqtRKZ
	VelJ4df1HmEF5fkO1IsW2mJIX2ggg1JZDTiMqwIfX1BjmGShruTX5PfeF/VXEj8yZjB/uDAjryF
	LEpcfE518C/DliqrhOHEkrBMygNnto9agHJifel2JBg00ZPs8lERgWR22wggaePLAYn7BDSyUn3
	Kx3II3oqsZaBO9J072jBaL5hGSqSy6gs/tZVoO3LYaUykknUWwzOgyLFHPRBbrLM2bKsr49z9Gp
	W21J4obqaVtz20uphwS1BLHdrWPmSilAjXs/0cF1VZliCfsSU+bRt7jt3TkKTDpMxP0rSwhTJDN
	KpxV0mZVYJ7eIvUbk/xkNh1Vr680b6MfMPhvwFWQOqcKDPassx/hcm4LH2gy+aSU6QATtgOsN2E
	sfgtM892Sc1p0XGJsfYGYmrvJeArVz60hlEykQ/lu9RVtmHcPFzvv/R+dpnY3V+JazG+UzBZFNi
	oyHMplcpr0d2CfE2lUmlo9amBKbhAS+f5WeqbpqgW3T14GVMDF1/chDD0c/9bpXIwshNgDxLoV5
	wE869bsOLWiDmkEnwfKJQU3ENrRTcqwMYXWhdySO5wdsKNGJcZJ7AJ8=
X-Received: by 2002:a05:600c:8b67:b0:4bb:e1f0:1fd6 with SMTP id 5b1f17b1804b1-4bbeb6fbfa9mr31402305e9.4.1796382304289;
        Fri, 04 Dec 2026 03:05:04 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea297f3fsm42914465e9.1.2026.12.04.03.05.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:05:03 -0800 (PST)
Message-ID: <adfca234-d8d6-48f1-9604-7b3ed69c258c@gmail.com>
Date: Fri, 4 Dec 2026 12:05:00 +0100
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
Subject: Re: [PATCH v2 16/35] hugetlbfs: fix deadlock between hole punching
 and memory failure
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-16-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-16-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Punching a hole that isn't aligned to the huge page size can deadlock
> against memory_failure() on a mapped folio at the edge of the hole.
> 
> hugetlbfs_punch_hole() locks and zeroes the partial folios with
> i_mmap_rwsem held for write, following the hugetlbfs locking order
> documented in mm/rmap.c: i_mmap_rwsem before the folio lock.
> 
> However, try_memory_failure_hugetlb() locks the folio first, and then
> collects the processes to kill under i_mmap_rwsem:
> 
>     hugetlbfs_punch_hole()              try_memory_failure_hugetlb()
>     ======================              ============================
>     i_mmap_lock_write()
>                                         folio_lock()
>     hugetlbfs_zero_partial_page()       hwpoison_user_mappings()
>       filemap_lock_hugetlb_folio()        collect_procs_file()
>         waits for the folio lock            i_mmap_lock_read()
>                                               waits for the writer
> 
> In fact, the documentation is outdated: hugetlbfs_punch_hole() is the
> *only* one that still takes i_mmap_rwsem before the folio lock. All
> other scenarios always take the folio lock before the i_mmap_rwsem.
> 
> Only memory failure can deadlock with the hole punch:
> 
> * truncation and hole punching of full folios are serialized against it
>   through the inode lock
> * unmap_ref_private() holds the lock of an anon folio, not of a page
>   cache folio that the hole punch zeroes
> * migration only tries to take the i_mmap_rwsem.
> 
> There is no need to zero the partial folios under i_mmap_rwsem. The lock
> only protects the VMA tree and PMD table sharing, nothing about zeroing;
> the inode lock and the folio lock are sufficient.
> 
> Let's fix it by only holding i_mmap_rwsem while unmapping the full
> folios of the hole.
> 
> Update the documented locking order in mm/rmap.c and the function
> comment above hugetlb_folio_mapping_lock_write().
> hugetlb_folio_mapping_lock_write() could now take the lock
> unconditionally, but we leave that for a separate change.
> 
> The order of the folio lock and i_mmap_rwsem now matches the one for
> other folios, which is nice.
> 
> This has low urgency, as the race shouldn't really happen all that often
> in practice (never seen).
> 
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
