Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385512;
	b=d+plWVS2n7ItEFGW/nNDA5nPnxjDX1DWJMLAdiqS7pK3lHOeMZC8YXDC8Ki40WOaJaXJ
	 D2qfPaslYi688UGcD/xKxKkl3qWHHVUwzEfMPIr/BlqPzNK727pUgUONhdH8SkSWZU5mA
	 vBAonN6SLKC5M1nk9FOKT/V51WAzfrDTr8o9DdoGCjasCvfflIOALe6Cmd/cL+73UZx1e
	 63ZJRGpqOPXFKnVjmdhhxrIVdJ6lxwdbkhBwYr7SNtq1jXZ5UmXmVEQPFTQdDWLYCckNG
	 quibED3AYGYgfCtY4msXkVWxQqJiJ9OnL6YXnQ+x7F/1nxmW5fUNKaxoRpTp0aX7iFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
	b=iqj/EapubtsgeVF6zFock2Ky7HCTF3PBnTNRkAPTNGTzv7UfZCfX41byxJvXifQJbGPC
	 D0SANU/rTvRcOnA4rkUlcuZFBy4W5SDxUnOjiopvyk/KzDbMFeyX2ipiwGLFjRPv7IVCj
	 3xjB4cP+eg1J3zU3R1oyxCHGNrHXx8gfEtthdAC8FT8AwMCC2JXRRHHNXQi0ME5OLWZ6T
	 yW0+7+jqP+ym4/Yu/67Q+w3pKnOWODTleqMW1S6Yuxzf1m9BS8wbU5HQwrhYg+/uL+nJs
	 WF0zQqYde2x+FOdoup1hC84BhN7hwp5/RbAHMJAT8mdF81n1m6AStfdo3I1cciBz6/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVGSinNu;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88B3606A33B
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88B3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVGSinNu
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso7275315e9.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385510; x=1796990310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
        b=SVGSinNuXzoFuI2jq2EEZGtaUOevcSwtiEAYjcHLXqHzJs7C0KKSkfdPb1xoMx0mHU
         /XN2WgB+3a9DsIOnw78cftc7/fnqSGQA8AtLZAFYjc7EC/mU4JFlemtB22apjbf3Gf/i
         Q9xXGFYatJx8oHgutuBHIvj7Nfg6yC/5yI+RGgeIGxhHYXJwd5mutrN35KFEmZwCwxk0
         7slAQf1Vp+k0X5nXygbncVc3H/mHpeLxX9rN9OSKl9tGXpiZxMZMpRhBrJRLk17TC/db
         Mp+xxobAqLF+Os677eLBffu3pPWFXu2i/9fkmo9+Z/I6osXcvTBCUD25l6tRueRdo4MI
         +mMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385510; x=1796990310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
        b=R1WVucpCHeDsJKZm7x9e20lEvCmO5dKBVd6fQj+GCWehiUruFmSpkSBJQp4CBmsJGO
         KsFsXCw81C268Q4H9z3FNfMjz+KjWvX9NQj3FlpgF3LCVZIHGardZWkqgB/DsegkK9Q7
         ZBCKdGfH0Pt54QG+8CTfy7FihMbVpzON9mCpb8AqilJ0tZVokvXSCsUhBBf9sZ1F4TaW
         nPzgiLA7Y3b97ygW0Pcd7mtMfRim6ZVJwN0cMpHtJoF48sBCgs/m4HyEif4eyLzhGEFM
         tCeFb54Dd/+uyosmZSWmS7q+VLk2f2tB3MmucsfBpkCrISmOF4IZhajWsMxBXMbFLQA7
         lYnQ==
X-Forwarded-Encrypted: i=1; AL+hErFqza/rDZOJJFpoABJUSQkWS4rPldo1pHMD14J0fPy7UidVBjT588jkhPuhr5YmyGFV71ULsDebAbw6wUTD@vger.kernel.org
X-Gm-Message-State: APuU4Z+zWKt63mOP7dPKA7jRGppFhakJ855zDsGceOxKPUFMc84tiGrr
	4n7iX2056KKzklKFgfBBG3F1TlpE5dojQaePPUn9i+OK9ls0n2QxH0Q+
X-Gm-Gg: AZFdTZdYge8ZYWfH1SBdLE/sqzmUqsrrfPV8qveiPSuLtFp4EYszmMkJXSc1QzwuXgr
	XmAKqSfWHz9z2AVRhiNqFtF5x/vzYUGnbrPPDK7JGuxZxiXe4VB3HDKhAPcMfPvOEybGk6VTZxt
	68hJzCLe0l7ikacJpq830Dvb9nB1a4CsQtvETGFjvcSGy/i0Ro0K7diokTDfXJc2GXqfLyzbUvq
	hjiT2r/tywpOTlkWpfb1Kp7142wBjXjbASUCHQ26+TR9dTkBftPOdhObWk5TjQHaEewveSz8Xal
	4jFJxNN4XSnUUpYU6EVIW8e1XABWdVK4VYvlmbwcdQ/slGtgjlEIf0tqUwRpgbTrfqRyihRPr2P
	37ZyEEyn78t/Frib6J3t6hdtVqKJnRyu1V8dge62M/0fbagKgOmQY+ziuWcm4JsiMq1nYSMuxQV
	qwN92avqKFEvTLxGVay1VMFfuPwhvvT5A1OQ4dmmdZsdrbbcoEQnrGEPjfwdbwLLH6aBzg7bTbu
	fLQFj8JSjPxanlgJ//oQdrNdcYsp/Bau4ftQQje/8mx0df7FcD/CKpDBRuYYGvtc7GZcLp5zdoe
	OnRielcoNo+G3DQpD3Ac4um95Z9buavsjy37lVkND43lNa48NtGS+Gps/71L0/+HHkmX97b+0jt
	R
X-Received: by 2002:a05:600c:34d0:b0:4a1:e6a9:4086 with SMTP id 5b1f17b1804b1-4bbeb602533mr30376805e9.0.1796385509866;
        Fri, 04 Dec 2026 03:58:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm48432435e9.3.2026.12.04.03.58.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:58:29 -0800 (PST)
Message-ID: <01912241-753a-4a89-bd8d-49c5a870be3d@gmail.com>
Date: Fri, 4 Dec 2026 12:58:26 +0100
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
Subject: Re: [PATCH v2 33/35] mm/hugetlb_cgroup: track in-use folios per
 cgroup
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-33-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-33-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When offlining a hugetlb cgroup, hugetlb_cgroup_css_offline() walks the
> list of all in-use hugetlb folios of each hstate with hugetlb_lock held
> and interrupts disabled, to reparent the folios charged to the dying
> cgroup. With many in-use hugetlb folios, that can keep interrupts
> disabled for a long time on every hugetlb cgroup removal, even for
> cgroups that never charged any hugetlb folios.
> 
> Let's fix it by keeping in-use folios that are charged to a hugetlb
> cgroup on per-cgroup lists, so offlining only has to walk the folios of
> the dying cgroup.
> 
> Process in batches to not keep interrupts disabled for too long when a
> single cgroup has many folios. Use batches of 32, like reclaim does with
> SWAP_CLUSTER_MAX.
> 
> This has low urgency, as it only matters with a lot of hugetlb folios;
> let's not CC stable.
> 
> Fixes: da1def55919f ("hugetlb/cgroup: add support for cgroup removal")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: add lock checks, add HUGETLB_CGROUP_OFFLINE_BATCH, simplify
>   comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
