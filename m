Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382048;
	b=2atcPlO5kJLomJ5YKdgXPsTynj1jvi85EQQ5LnYOL9X5ZY5T1Bwkczam5IL6Qy/nvAXK
	 ZNoxL/UZ9sqxpLSJ5bofS02kpGYVoKmSGBNHRmwrsu59QAjQ/IMcnHJ+Y3UjL91rvDmiP
	 83IAjsX9WqYRU1xrlYhQvelC2zQ0e5sv++XY9SbQPhrz7yOb1MHDZclzjLbhGSwtuEUyg
	 lv0K1GyShg62q6Tfs8U4DF1002xjYM2Ej58xbSO6ZB9BjHa6ahvU+T/MIdqXId7+3xRmI
	 GETMZszDCos3DhWXh9jDIQpolbl/4PlMCvioU+XriT9Jr8S1xejL8BJvyYYzo5mXckQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
	b=TvAiAIBPdB/qhGDUap98qa2VNHvGwvQGWoowheB2l0RWnfsAD8/Sc1obeskXlVTlomWT
	 6aLcFqQcAVz0h9mjpt3dTmN+2DgdUhFzxh1NzEgqMS05lhu+ceY6gXRto7HwxCEvorPtW
	 cQZhli9T59XblcwP0YKcneS7WnLejJqljKeZfNadRyymECg1lcqN+gjeT3ADQpewzMYR4
	 SBvAnydy5UUdG9qTMQ47xnoNUla2AdZcUrja5YNJuTNVX1USa2SxkdWDhdQ29PbxzNlxP
	 I3FyBvROHXcYCiQWprQp5/ZKvBEUv+WifQBmSWMa7L/+GdXdsKsQtF/Q4Tdz1fA3ghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q3cJ7/Ux";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F3F606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3cJ7/Ux
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e47347279so551742f8f.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382046; x=1796986846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=q3cJ7/UxO3cIv6eT6oPk6bIS4qJvm0nTtS0N9TipxipjGJl6p15SvEf1WvCwNm7dKO
         TPbLxjPwps0fCxymTxmdclQzJIndieNd8FvqJ1yHe6FGHpXWqu0SW+gB2cpKJbYfi9Fd
         wRnaueM2ZIEJG/xl/e3sslhTdTrdDifIyISY+SaOM8NTKjbxuheX1QGs5ZoQWV+OMJL+
         WSZuqLcnWl70yV9yhAGaWFO4o3X+EUv0/D6093tpfiQG0Yfstw9fTx95w1zjUPxX57bn
         UBknhK8ZT3m5ZEJilK9AyCc09mLgNMZFl/cQokIT3UckNoMI9Sc1DChJ9rwzerfA9egZ
         053w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382046; x=1796986846;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=sWseI8aFu3Lf36mh4UdtRW2nwO7mWdeyZQ2/6OPp4oW+j1OgiZTj3NqFl6we6djAbN
         OalZeOIJAohwWNBKNtxemscpUCFv9o93u5R2k18kODMu/Av3ZVvgICJS+vggeoJ5hhzp
         8xzevZA2ZvOi9ZMCY2P/90rDLgB4e8eSBS8n+MXye2EtQ9Eujed3BGzqGedM4FSohwMi
         eA3evuT7GKWxk/s4/z6/WZRoDl07qxTtHpI/WCpqLoGic9OHXc7G8Mvyi3gFMczMhZ3R
         qcPucZsTZ6QGnMx4KKOSMmtg4n1qCriP2lqzMv9VCjb+g2q6wwNcr3lweQh7SALcr5Gx
         BecA==
X-Forwarded-Encrypted: i=1; AL+hErE3W0MbQ6Vo/rAb5t8wJHV8hBMai/mkaW4L23iZ7KtakfOXobs4imp7tCHE+WE5efI+IjtuUZ85RgIwAgQE@vger.kernel.org
X-Gm-Message-State: APuU4Z8Yhk8JRPV3qL88uo6Il6WR48plAdp9DirWyRKvqXn5kFhJDnyu
	zPpe/mTg0aIjQPuu71/dLnQufJcAEFUUmIwizPc86pW55EGwxUZ2MmCi
X-Gm-Gg: AZFdTZcZp/DnievxsQRBFX/7TFsR2/lYnhi8YQ3RiDuvkIPWyMazzZZ0sT6O4TfSWUr
	YRbn0mK22rMl3sa5G1asOrV/t+ptCxS3BrBSZTIVtNtJP6SlWdsqsMNe4QiGibSYmp1F3VaV4gk
	2wpjxlfuK+0HbYVLBB2NabZ1DOkgV6P2g5MiP5gzeIA2Czb1wUlDuBVtHK6yD+9vD9YZWXEz6kV
	1nA7yW70hFMOI893oM6Zr08zZ56eyT7erFz0azvoPSldv24VBtRRymmEuayCrOjVWcaVIsDgzrk
	ce6MmxjC1UleYTbzBCIxKHr5+mfpaZ3drl4voqHKdFUTi3/JhQL6YKhGlGtUSD85IwpUuGYULPW
	Crxv916pGAKTJChvn1SC5UnVwdesnLsrlpvahpGiMiATaeRTAvlyldg9Fj45+zqnr4W8dZIfbsl
	qK6qkPPnGgLOWEp8pFeAmvx+/39bi0vDi9XL261VwdOlkf7Aa9SFf5057NApYGGufg3QRJGOjsU
	BCNO8xM8J1Cal/nh0HfoybhZ4c1pKZFDh6BN5CGZYoI4N6bZrQeEyq2gWTSX9icjyiSIu9Sa8AH
	Ul1kx4O/dzK0ERxIVhrpZQri4C7sUSoz8X73xbKoLw33pajfLRhBPspbsQn7aJ8ZZmMKGoVD7F8
	r
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr28070435e9.5.1796382040253;
        Fri, 04 Dec 2026 03:00:40 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6b5fdesm24860445e9.2.2026.12.04.03.00.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:00:39 -0800 (PST)
Message-ID: <ae97edea-48a1-4511-8744-3f50b3a8b397@gmail.com>
Date: Fri, 4 Dec 2026 12:00:36 +0100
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
Subject: Re: [PATCH v2 15/35] hugetlbfs: don't zero poisoned pages in a hole
 punch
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
 <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
> pagecache"), a poisoned hugetlb folio stays in the page cache, and we
> must not access its poisoned pages.
> 
> However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
> unaligned hole punch without checking for poison, which can cause
> issues like machine-checks.
> 
> Let's fix it by simply not zeroing poisoned folios. We don't really care
> about their content: the folio can no longer be mapped, and read() only
> returns data up to the first poisoned page.
> 
> Only zeroing the pages that are not poisoned would need more thought, as
> we cannot reliably identify the poisoned pages; that is future work.
> 
> Note that a folio that gets poisoned concurrently, after we checked it,
> can still be zeroed, and sync'ing with memory failure handling is also
> left as future work.
> 
> This has low urgency, as it requires a hole punch on a poisoned folio.
> 
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
