Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379489;
	b=mEdpNvMJJbLGQ7ES6kWLoVsY9cUKR5K/BQUCSS+KoxODA3I3LASvQRzRG0Hf8T8t3UYb
	 kXq9ZTQ7gtIoqKW4QeTbjZiOdYIMJ/1Eas3j3oq/ujOSYDc/kaxnUKfrdT3YYW4mLPF2S
	 UQtqJ3KnSoSJ4TLOQHvMrMYjaK+luSpfruusoVI0zMSW9FBv0QDsNQe3p8Rws/fWVqBrz
	 l1Nul74qChFcQmMXCsiRX7CLPGYFdbPP/DkGmdJiojeWxn4NpqnXxiOR4K4SN4/b47UAW
	 MT3Svj84v7lbCVNQMFuJDUIa4Nd1LfnKLuhmiWG4C1os7uq+sUOwqEOT5C4K3iRci7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GoJ6nwF+2t79uo4gr7r61nyf3PWq72TsZ367NX5FyvI=;
	b=R70fAdTIahlOc2LcFDD3i6CNDtX+u6i4NwINs15Vm0skudi7Mu5H0IUYlWr9kVi1/mAA
	 5GemYB+ct1N/3tGQ4nxrbR++UkHqL724uWXygfd3BELjyvDKzlhCZA7BcZTma57U20/y0
	 nqmrWoR8In1/TD7scmtxd7YIbXKGyVdaTfv1jJ13DSZ91U8jlBg2we0zqcKrQlTi5GeH4
	 jHG2IqOJxV4+NtLmL4YZeK9Eqarb80O2/qNIMOXdGlmzyGWcsyJ6tIgDRgI4wMlA6gc/c
	 cjiVE5jKifmwxDL4a+kdY2eiFytQjspGNmxVaZbxXH62rwcyQRI/SGjIyLfPgvFRGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+ufRuo9;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0221606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 10:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0221606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+ufRuo9
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so5183805e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 02:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379487; x=1796984287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GoJ6nwF+2t79uo4gr7r61nyf3PWq72TsZ367NX5FyvI=;
        b=Q+ufRuo93L0bG5JUY3fIDCX66dxErfM9L6YUYoYPzKuNCbIb5h4BCVVabQ6+wHQtuD
         cct5YLx3BDdSYlSKQfg7wVlE3yahlBieU045i7eNKglFJyhws7SQMPPAD8x3dV3RMEFx
         D6893P2ASgwLXr2ICHzf2ZaiGVyVXhJLa7ZtOofrFbubtf2di3IuqI7ys9k+BPDSQnUY
         2EuP/py4Jy6yhBFU/VNyKQnK1F9kejLt1WoI/i2TTFqtXhZ2vvzDHgL826C+mzRrPxs+
         +vfO5cIuVRJRb2j2dyAPPJIgyEDg9IzbEW4dI7QQq8xgVsaUL/IUf/GWNVHDGSmR3DrC
         kgxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379487; x=1796984287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GoJ6nwF+2t79uo4gr7r61nyf3PWq72TsZ367NX5FyvI=;
        b=hAre1vvkLzNJQOT4EAh+aCkoWeYydW2b2yNEUL/kIa3qdTsCBzZ+qtVNghsfBbW/Uu
         E9n0X7sSjj41EySChN3kDcJOPapig4MDl6aHMdaWXAtDkArra9Gosde4x8IQcHkuRTjw
         drv+TFis3AFnOhOBU24dmKb2Nu/R5OEwXRG1SpHKZ/q6Wh0G7ngIyYw+tZkdEEYYdfxO
         nw3M+L6RHBLKhnsqr8F2+2+eE6S+8Lx+jfVlYQP5ZG3OvYYfDnin0SpXRUKZLOrLUmKP
         0DzECrlSxl0CZhNvkkO+iGD+QJXjx+08wcuR3eU22OwZDiYA0+Z47biOAbVkkITkMV8Y
         hfTQ==
X-Forwarded-Encrypted: i=1; AL+hErHcL+cfkGNb0GrrUxoBFa2JCj/Zx9Pn24HHooY2Bt2uXyoDirAHmMh1hKtKJBW9yN7gAqaCrHBnGeUiVYl3@vger.kernel.org
X-Gm-Message-State: APuU4Z+QsnE78eOI4Fc6jUOOik6bPOFtnnAbyhcO6eXsljcNtlfrElEw
	V73+qbccv4X8+fE2hd6bzFikhjJafriAhVW598eCnpFnLxFHQE9ENLdl
X-Gm-Gg: AZFdTZcLTdg2OHMRdRtnzV5xAnes8Zg8uIg4IWCC9rrWu+T3LXZBi2kP+oGfJAAww3l
	CwKmkUjperAAfgpw9/sBCX9/yU+gBAGbS37ZUKnI2YSjDUd043PWXL/BmON7/+vRoX7E75yJIM6
	DCIsfk8qOmA7ldd6ZCnx+HZqV5waB8Ew2vP40R2EIkNcAaq9x+tvSxMA1HDNucYJSUr7eWQXUTm
	KHGmZzc1qqBG8ecSMl2ENGno2bXWkJOhlOlggClR6aTUdfmUPfuT91RUpRv9lNWeX0UKPTqFVlY
	FosoZ7/f9dsIp965XuO6DNDdgQ8z2w8ugcRQuahgWMp2Mu6i2640VJbMC4/b8OIyBUksVCwe6+y
	tAxRyjpt2zWnSfKbh++Kcakq1vtRSag870vxLY9kaYjBHTwBAv8LO3YAFErwQEThbw4dw5VzUZE
	XIWfan/WwBkZE6pgmvx4RGo6VgydE+C6bbfEzMFBiJpczqhuG8T/t06Pry97nTMbSkbJD78MpE4
	7EE23hAVnIPZzYU379KuubeXHGnD+uk9edKZuU8CBB0oVTdFQ1DbpEOLM8eefuA1GrEAX4X6iH+
	BX096fZsGlLOIuftquWFgcO1rWGFdxQKMfbJulyp9mxnMyxg0E/0Eps=
X-Received: by 2002:a05:600c:4fd3:b0:4bb:c0b7:6cb4 with SMTP id 5b1f17b1804b1-4bbeb8bd744mr28232665e9.11.1796379487079;
        Fri, 04 Dec 2026 02:18:07 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm138183625e9.1.2026.12.04.02.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:18:06 -0800 (PST)
Message-ID: <8cfc46d9-2679-4704-adf2-8f7ccf85a7e7@gmail.com>
Date: Fri, 4 Dec 2026 11:18:02 +0100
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
Subject: Re: [PATCH v2 02/35] mm/hugetlb: restore the reservation if
 vma_needs_reservation() fails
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-2-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-2-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When we fault in a folio in a shared hugetlb mapping at an index that is
> not reserved yet, for example because the mapping was created with
> MAP_NORESERVE, alloc_hugetlb_folio() is responsible for performing the
> hugetlb reservation for the folio's index in the reserve map.
> 
> If something goes wrong before adding the folio to the page cache,
> restore_reserve_on_error() will call vma_needs_reservation(), which can
> fail to allocate a file_region in corner cases.
> 
> In that case, we will leave the reserve map unchanged and free the folio
> without HPG_restore_reserve. Consequently, nothing backs the reservation.
> The same happens on a min_size= mount if alloc_hugetlb_folio() took the
> reservation from the subpool minimum: the folio then has
> HPG_restore_reserve, but we clear it when vma_needs_reservation() fails.
> 
> When we later try again to allocate+populate the page cache, we will
> consume the reservation for that index in the reserve map, although we
> never accounted for a reservation. This will underflow resv_huge_pages
> and the subpool usage.
> 
> Reproduced both cases with fault-injection, failing the file_region
> allocation in restore_reserve_on_error() when the first UFFDIO_COPY
> attempt into a MAP_SHARED|MAP_NORESERVE mapping fails:
> 
> (1) memfd, after the retry:
> 
> 	HugePages_Rsvd: 0 -> 18446744073709551615
> 
> (2) hugetlbfs mount with min_size=, after unmounting:
> 
> 	HugePages_Rsvd: 0 -> 18446744073709551615
> 
> Let's fix it by setting or keeping HPG_restore_reserve for folios in
> shared mappings in this unlikely error case, such that free_huge_folio()
> will restore the reservation.
> 
> Restructure the code to make it at least a little bit easier to
> understand.
> 
> This has low urgency, as the file_region allocation is very unlikely to
> fail.
> 
> Fixes: 846be08578ed ("mm/hugetlb: expand restore_reserve_on_error functionality")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
