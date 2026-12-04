Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384125;
	b=R/wRa/SYG0xuO6KOobUezbyHJ7jGt9YK/jtw5OXNfwOxAytD0JUMcXADUiXJ6f6dz0aJ
	 RWsS/JXtQiddvBcV7VwSVVMQkTRX0fdn8esagAtUFdYXy/kdMTNHjiYCkmWFdqWMutFXO
	 kSKlWVd6mKlVA2qrfwh2xaIpuJlR0GPVaMdSCPiRivn0juJjyIT6ULif+3lp6l/LD7jBP
	 4KWiEQ48uK6ZDhHLBwLxAmVmqMBGacfB32JPyOllLlKYSzgNX2UM623Uwx2l8l8ec4zs6
	 8V8T+qieFPwLmqAH30r11VyejCJSAJrwJycJcGbTyD+1N6pZ2WV+a4M89MrrzktgAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MfjQGwW9bCELn0V0eRImnvaxaltl77IQaHf0PSsrNcU=;
	b=n1uC84d7/eMpjkdBiBUAYEOfdGnADnJLuyA4FcQtrSlFtghPtD7s5avsQ9JcN0jsr8by
	 8J+s66pid0o8QXxW54wt4cGsC1HbD3FdTJTapePbXL9eM3aV+HujdPGBy8IUn271o9tSo
	 Fb1HuJCqIuuyl2GDGUi02gzWzpEPT4Al1I8OsYSdpML+Sd93prUjKaRr/pChJopt/ESlK
	 I4cVQkD86ug/tD+jvhWB4rP9xy88Qpl2lRFw60cIAahTpgndmXHBwprLuxD2rZQi8LwfE
	 7MQBKpY0Lpsa4iR1Oo8+DOVH0kUat7g1tawuhAE5GU+vhE8E2ln46qULV1SbL7JrKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSrPiKZJ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391B6606A336
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391B6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSrPiKZJ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso713295f8f.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384122; x=1796988922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MfjQGwW9bCELn0V0eRImnvaxaltl77IQaHf0PSsrNcU=;
        b=MSrPiKZJdoaTXMkTKk9StM8LdEckZm6znXnSUKKiGJXic4Ut3XzPlWnw04N3uIIRNV
         6NGchELBbKAuQlscFHovOUqBP3QTKS8VmBfgKhP0jvIGhZOasp7v+mOvbb5yYJ9bfg4W
         qAc4p/cTpKAFhAeLc5UtId5NJhmA6FtYZSChr57C/MlwgDZICqqPEcuTcEPPYpE2PZWu
         rYyijxZfvoi3a5rBXVM99m7F2wDLF6DM4vUhWkxcEkgRMyXZ94xwY9EEVJrO6o81YhlN
         EyPFqWF5n+weMokJ9CRvosyIgSDjEsfFg7u1Cxawo+3NenL1JYgJuvtL+MMNml6A7Ki8
         9ZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384123; x=1796988923;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MfjQGwW9bCELn0V0eRImnvaxaltl77IQaHf0PSsrNcU=;
        b=vvHsnaOM/uipvEkAJNWLGMXmVBbdxTSiP8/gC/ZgaIS5AJhx1mbPqSXkTztz9hIE3L
         C3E6QscpuzqHQBwmkUHzOLQqM+vIKhiZzFRDnUbLe8aaCkisq5RoTL09GgZGovDY5W4V
         Rht51Lg1WQ7XdxmuoOhTniLDCS5vXimC7tbvBps0fGJTus3RxQqEY86rnvOtPCOuIRAJ
         79vU3fC03SUZBBb8Q/gD1okRa+OgX4RlFCMhavfgWAuvVKCHwSlyJ9in7m+2JXVzT0Bi
         DWWU1eLwI6LFx3UmBFPMgu/PNGfkvlSjtr3fOPUHWyus/UQtYpTq+b34do6i7gEL8+pW
         VIaw==
X-Forwarded-Encrypted: i=1; AL+hErHfdfaghENLWqAOYhCVcnWZXbnvZ3Ia6bXdDi5dlKOXitBRQuoRRraUWsE4PNOePpPN46kdhl/Y/SPRSpFA@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ct5QSQiBOhM33vYbbg44FgVRMnVvxqNDCYHqN4JP4nDT8h000
	glTW6rN2cYqa1NdLfn0Urhz+Pic1lYjBbCVXR6KMbJ92rUyYGtgJnZ+2
X-Gm-Gg: AZFdTZdSqwoI45sQWyKN+n7DjBGPtcgSqi2HMYQor05+TZBsIZbbBzSVBu1z+O4S9nK
	MR25aoztBPDfZlIk5+Iyi6Slbc2nC+YdjF2PN3GYRc7Gq9Q5dyuPSXp9E8RJPPKNMQIB81ou6ZK
	b/1joznkKpOwdya8LnRCbpocuzeuvIqqCkdxDsTAb+Gpl4EjZvezcxQLrufK9pniLWyY5SbqVJi
	AhNoMVxgcwq6l8KanmDrEz1qy9Wq/FGvPJOY68Xgy5BPtn5/FWD22H+bR+PbCVzudhFUaN0ekl2
	U6yqRsT0rNyN0bo6qc15T+6W/p2RfFD+uOVYE5853c3izjJfYGx5hk/waTV1+3fCxFNTRSruf33
	sv4hS2Oh0DJQXZ+UwhSPZU5b+hYaV/hBC7eDvOqRKHNUtnRBhQhGFUJfXvoQflk668bE0uHgBZe
	cts7mf4LGTyEVXiJXi2rmZI97mb7t/E2Uvtt38F5f2V9g0FV1bmehwkI/sHtIYvMh2uodLXRH7O
	HazycXuBN5HsFU9hdVGCMASM6zGM1a9LpoK62Gma8AysGkzVqtUb9pIqFr9AlE4krsr/+0UeRuP
	FHdad7GaSdV5DvRpTTmgzK07Ze4IioiC7/V0eAoB4jDW9RxSh9E76+0=
X-Received: by 2002:a05:6000:290a:b0:4d3:7dc9:c2f with SMTP id ffacd0b85a97d-4d37dc90c3bmr450812f8f.42.1796384122504;
        Fri, 04 Dec 2026 03:35:22 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm5050149f8f.33.2026.12.04.03.35.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:35:22 -0800 (PST)
Message-ID: <24ce3352-f78e-49f5-98c3-cbfba8a0a957@gmail.com>
Date: Fri, 4 Dec 2026 12:35:18 +0100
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
Subject: Re: [PATCH v2 27/35] mm/hugetlb: only check PMD table sharing for
 PMD-sized folios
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
 <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb_pmd_shared() reads "pt_share_count" from the ptdesc of the page
> table that maps a hugetlb folio, independent of the folio size, to tell
> whether that page table is shared. Only PMD tables have a valid
> "pt_share_count"; for other folio sizes, such as 1 GiB folios on x86
> that are mapped by a PUD table, we read whatever another user of the
> union left behind.
> 
> As a result, such folios might be reported as shared in smaps and as not
> exclusively mapped in pagemap, and mbind(MPOL_MF_MOVE) and
> migrate_pages() might skip them.
> 
> Let's fix it by adding hugetlb_folio_maybe_mapped_shared(), which
> combines folio_maybe_mapped_shared(), documented to not care about page
> table sharing, with a check for PMD table sharing only for PMD-sized
> folios, and using it in the affected callers.
> 
> This has low urgency.
> 
> Fixes: ca1a47cd3f5f ("mm/hugetlb: fix hugetlb_pmd_shared()")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
