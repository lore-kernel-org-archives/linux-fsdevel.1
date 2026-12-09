Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808247;
	b=3FR3MPEJQoIrhpgbYyxqybyDUxSzdjtw4HD28zCpTgjQcUV4XzUBrN2ZhGNtlFaxcl+Q
	 WXTgl/7PT5lRq389U6eElnuVO+hZWnw+7+4Y5qwacIqbaMLD/0uzAHvzDtDDwYT5Asing
	 +BtfMZIRy9BAsvRzCM1hxLjP+jZfqP5HJ+jjGfGD1dLVhsX6CtcWaujmIZjvubb9MGM+m
	 8bBSc0RwGLVoEnYKdyBlejus3u30UoZcYFLXIIRmctG0+L/dNg0ZeNs8CF+B1QWK6rDxN
	 e/+TaZ9gZtyOfrNUENbDeOQcQh/94/+ecfwDxlv4kVmgFsHo8pUdLPX0HZJxa+WN0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
	b=W/lKd9xSzy8F7xfYOrhWdzXz/VIdcBVED0YZIhw2qm5b4+QVJG8BTa0qjNNgeJDT7LEt
	 AKEmbe74zkgOkGeQQvtmMe2IHNGkx0JuItsZXNCWKpXOV/wns36pXDPcUdYcKB+xmEbK5
	 7kNt05SlqZ38KQmAxr/jtwT647K7aQj0l7feS8jLxBPJCAxyeWsIK3PtCmTRV9rDzAUmt
	 LpDxAqs2IzKeEyDyL2y5WocUXEZpMZR38j0PTxhTM7OA52CFMYvuGlNPFpimZP5rBLinM
	 zwf2Q7qpXU9sJMVqkRM8XcfHV1DGnAb7cU2O1Yxjuwd4j67XahAz5p6BnNAt7BoIylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkseM6Ed;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B2F606A335
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 09:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B2F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkseM6Ed
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6486515e9.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 01:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808245; x=1797413045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=hkseM6Ed96IGScKgGEwspqww3CeBJGH5BZjfmBRb5mGJsUF3SPer1wFAVLQkZdYAqh
         0Y91uiDMn1eGK0S05rEC5MgJuU+M3lLWChKNysuSYsFSD5piirzao6SD7nt+a6ex7gVS
         Liy3rIGgN5wsX9U/DwoTooYK63s9s2ROq6EpvX2HFF5tNa3k4wpEmk0kQMW285B1hQpR
         QGkBvUWVdvs4cHqsn02ck+mgvJ30A1G5qd5hQ4TN/bJz0pjpmt5C1WV7zYYHsvBtznah
         JoOA1j3WS4z9bKheuAOU0YVxyoomAUv9BrKDH1yKr/2wJk6KdgqbebwaePL75tYVVTQI
         E+rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808245; x=1797413045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=sZDeBPjugdDEb/dhjhNKKSO5lT8BuARE6J5mDSI3XCrkiAZCW+Jnu5xCPioWTEuk05
         pxieeebrJlD+zDGR8DTiNpvinM5Ai2GNV/juthnw8zGsaUfpRs9GFbE32hcGx3UieU9J
         7lAVX9tfNdGsi4Ae8g+5InXO14c1g2F7V4fKz3cqYJ3Pnay82V4iPmwwvmYhx6VvvfZO
         jwwy4vDc6koYk49J8/6eWLT42noumf2clkIPorM5zJezWWvBRvVtrMayTLyrb9nd09EN
         c6CXwouUa/Zp/eDH7jrsbhbfD7I8N2yrtyXbLGFzPVCTWdjW0iAZX5QJQTJ9HiaKk3Xm
         nNhQ==
X-Forwarded-Encrypted: i=1; AL+hErFn7j3vQrjNzkIclmiqwzaS/Ap/qB80S/hqLut+1eDH0KiNB151UHXjXThR4XwNWugyo6gajSwfOF/sd1+z@vger.kernel.org
X-Gm-Message-State: APuU4Z/ulfvfAv5o/dwRdBULOvGuonatLI0PkpyIfHMg4/zs0+I8n0Kt
	V5Bi+8cTPivteij5JcSsTpf8SQ0JcTXaoYVulY9nCEnoKzGNCb7/HlyQ
X-Gm-Gg: AZFdTZePDerfXgzZNjo/b71dPFMoQCYS4rFakcEiSV5KAsX4IEaaA1wiAxJsV5t45NC
	JiDQndnnvInBS4SLhNyoVcEEwlOKejKwbSXzclasreUlw8cOmu6t/8y8huXYV/HRtG9yzHO3vW+
	XCvZNOqnOBiFhl7/6y4mkGierqyiB/WSEPal3+Qyn7plyAw3DS08+hIoMnGwOTup0BP+BWLueIU
	fWhtIapTVxlyPEi6EvVEIcbjsl0fuSol7tQUJGtD2DlcqOCdSTSL42GNA8gsb/WpDihsQeYXJSO
	wEn+iDuJEGbmALC4b5CuQL2k/nF12PwGtimsCNqS3E015OuxLiQ0PM+XLtP7P96fBzivXunrSTN
	cqCbJjhBZZGCgACf45XiaKMTFqo852duGpWMTxCSnVZsNbVh4PAJKnPU4sSZ+tjlI2+661yxljA
	+yFlyZqzexD765d4d2wQz7nurzlNqEJwEpZ1f9RH9KFUCiRQ5L8JgahgRQk5ly8NhP5VeqvbgzL
	pdp+EIgX8TtlOKPe6redNE7tFLFOtxISJwcyUWvlITk9DRD3JmYsxapwBaaGQg44Flxnxp7mTSf
	EYJ0mjcQfmeZqcSOqcT32I+hT/HQSvg8+wZDVVvNHpiex6UqbtS8P0jA8KXneLIyY6ODLwoSV7l
	T
X-Received: by 2002:a05:600c:198a:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc0ed0dd74mr34720085e9.3.1796808245012;
        Wed, 09 Dec 2026 01:24:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc66a1sm32988415e9.2.2026.12.09.01.24.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:24:04 -0800 (PST)
Message-ID: <6c69d72c-9dd5-48a9-8b68-09f37c95eaaa@gmail.com>
Date: Wed, 9 Dec 2026 10:24:01 +0100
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
Subject: Re: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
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
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 3:50 PM, David Hildenbrand (Arm) wrote:
> When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
> between vma_prepare() and vma_complete(), and hugetlb_split() unshares
> PMD tables in the PUD_SIZE interval surrounding the split address. When
> we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
> unshares PMD tables in all PUD_SIZE intervals that the VMA fully covers.
> 
> However, on ARM and PA-RISC, vma_prepare() takes flush_dcache_mmap_lock(),
> which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
> mmu_notifier_invalidate_range_start(), which might sleep. On s390, user
> space can make ALIGN(vma->vm_start, PUD_SIZE) in hugetlb_unshare_all_pmds()
> overflow to 0.
> 
> None of these architectures supports PMD table sharing, so there is
> nothing to unshare in the first place.
> 
> Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
> might sleep in atomic context, and registering a hugetlb VMA in the
> topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
> time with locks held. It doesn't make any sense to try unsharing.
> 
> Let's fix it by returning early from hugetlb_unshare_pmds() if PMD table
> sharing is not supported.
> 
> This has medium urgency, as unprivileged user space can stall the system
> for a long time on s390x.
> 
> Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA split, not before")
> Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing mode")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
