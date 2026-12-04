Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383901;
	b=BYYgX8343UzTiFDyljQgDrhLlgKGntrl8bZtZwdMr9olcdjOHgmcNHDQYJV4SEPPNmO6
	 kF8mote7ycfPTzVDcqtKsQy9O2etnw7nFad2rZbZt9UmH3flUgDV+C1/Sj2Y/gu1oOxPP
	 KzK72f2mUuDHnX5uRIEnFIz5OX9gfnrMd0cuF3EG+ixjNl2hE1Zx57jX92X5kUxryVYbd
	 298COzAujhhves1U11lSXbialmMxCq16CpkyMVJ8QH8iyK0Gyw7SpXpXY1GRJWO31hIwq
	 +tQFqtY1CB3iL7HVoVH0sX62M39OpjG3wzOY90g75eT8SUqJQC2vE+evvVzak+ZlXxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lk6hlCDkLZzPkkijHQnk6Qw+vjvdmIDcakQOULDVJNs=;
	b=TFveIzmZJWt02MiaQ7wkg1SIpVPWeGziO2R1edEBrpIEZ1byrOq93rgIX/Hhb1lGmMdH
	 aZtGRH4YrhJ+x8dwPIKAB5pPciMKmQv68rQVGdvxvwuW8KA5GH5vcPGR4MEa+OqMkFETw
	 X4G7EhnZ2jnJki81pLJSnvgC1aih8Jgo/UlnMTDRzYRwNeztxhGqZ/4A9mBNYLtwrShKP
	 W/UQTlcPHmcOljwieBM0kb+fAMGuvxOBrbqZB3L+wY6dZF7CqQZPJqrnANzOWngLHYIeN
	 7Mz0iHDFJU8MFeumj5wfUGjvh4SmXLAv5x8gtVT2I+rXXGK+ojrA9KzLeZzb0h7VzbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PO+jhsfQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B4D60A3807
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B4D60A3807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PO+jhsfQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so5499305e9.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383899; x=1796988699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lk6hlCDkLZzPkkijHQnk6Qw+vjvdmIDcakQOULDVJNs=;
        b=PO+jhsfQYpvD3YXLsdkcBa2yuHQxvcDklx0NEqIN/sHxcvXfgiK2PXswLTt5SBbpIL
         sWO5Ms/y1gCoZdq2PBn0zmnvHsUq7rV8ci+aAoOfHM2JJRzcfp8DtpqW9dQZXjsTGNDe
         FL30LxnQUUoskGb0hsAX+rqGGN2gbdRKH5o3+Let2kpUJXw3nsNaiD6IM96VyjDc2wwj
         wXlSe7xsQx7+OdMaVYOslwl3E4iDToFzn7Oa572iHicgR+tpR8hBYXGOI6w1ueoKLiW+
         X+E1stAgMW+ZfFO5wd1pUHlQ2XoDl1TJiCBy2Fb5vF+mgxoZIdYIeeM6RCP1+4vZdO8X
         HUfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383899; x=1796988699;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lk6hlCDkLZzPkkijHQnk6Qw+vjvdmIDcakQOULDVJNs=;
        b=PffshKP/UkO7F+wbo45c72aKavES1FriICX42CkWpNIjrDPQG7ZaCsy4gX5iLQfmZa
         oTt3O67QLGdK8tWyBLCb+T/HtNXION/j3VH41/eyk6Er7uzCOCj6n0NsC+CA7oJ5yPIL
         7wLyT3g/2X9eut4QKvq0CnxYaX2d3Ofu3FP0lJ/1W+B4fnDrem3KP6n7mnJmXFEB9zwk
         sO6SzI99XjPsSxEPDCA2bR482XmWJhJ4W5FKqmZQJDGcRIgEZh6mHnR90xNisAujqI+N
         CbQnn5xcw4TrFRXPRTNk3C7o08iQ/1dqwn+QAhwf1qqAOuGAKD2wYs6v1RS5G/TcDawR
         vwMg==
X-Forwarded-Encrypted: i=1; AL+hErFjYBFqMObLLCAiUu5Ez0+Uute5xl2w1MsG1QVJBcj1QIl+6EKcJrqMfCXPwP7rQacJ5fIk4ch+PxlRB5P6@vger.kernel.org
X-Gm-Message-State: APuU4Z+1tdRciVJkWWTDWF0DayHVcxT996bSGNdW8ZxpJWxHjiquWVrl
	xV1D/0y92C+/PrDC79JfzTPygsWW2W8N1OLMbudIrJ9xTt9SdD/BSwBF
X-Gm-Gg: AZFdTZc6C9Wahf3CzpxM6rw6Mm91VyQe1YOA9r+g8Ek5Z7IPXSikXBWLjjQOTLvGzge
	KyUnigJ45yqeEwj0AGBIqTeHgByADu24MPAOUacf7fPJmhEr0l1FfSZZqHfMIOR8c3ZoGajahlJ
	8l5clZ/J1dKjGNAMZHm647s8MjE3g3lTPPhorQqrQ3Mizj7r6I6DIrXWyYoZveI+O6w3SQLfRCG
	tktTFXo3UWaL057rCBuO0d71sNfk0+XCCOJ5uxsVTzr6HDCdMQ6uRTFYoHWU1lBMqIz1WOaBWOL
	Co87C01GQ8u3ipQnN8sxMlN5jQWM1FAh7vfXDSFxNAdVpa3jaJwEOz4ZI/HwGsr+Swsd7WWyYjt
	gE7uzyTeAWLXRH/aEWNEfCRDj8l47xa3QDBmBWNuALjVE4pkIOZmVFMEukursrFLCFqHCFoPqno
	TyBJRS5d8GTFfAHN39N+y1Ev9Oycrz/KnjzgaAZ1iC3Fx0Ba40jY1Aqf3bZWbYObKcPd7exGXj5
	yV/8xtWsyRyYMebvFUGlHh4jEe+IGsxXUAiKgCdTWKSvw00lQvz0VgcvwHN663qfLQpxofeOhN8
	x69WSrbAKcujG2Sot1YxTszloXfLfDORFRpmdrRgRkyiAeY/Ft7yDAw=
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr30752485e9.25.1796383899028;
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm160240815e9.9.2026.12.04.03.31.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
Message-ID: <38adf826-32aa-4313-89c8-8f5ddeab9918@gmail.com>
Date: Fri, 4 Dec 2026 12:31:35 +0100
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
Subject: Re: [PATCH v2 26/35] mm/rmap: don't fail unmapping hugetlb folios
 from private VMAs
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
 <20261203-hugetlb_fixes_2-v2-26-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-26-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Before unmapping a hugetlb page cache folio, try_to_migrate_one() and
> try_to_unmap_poisoned_hugetlb_one() try to unshare the PMD table, which
> requires the hugetlb VMA lock in write mode.
> 
> As we already hold the i_mmap_rwsem, we can only trylock it, and give up
> if that fails.
> 
> Since private hugetlb VMAs have a VMA lock as well, the trylock can also
> fail on private VMAs, for example while another thread is faulting in
> that VMA. PMD table sharing does not apply in private VMAs, so there is
> nothing to unshare and we fail for no reason: migration fails more
> often, and memory failure might leave a poisoned folio mapped.
> 
> Let's fix it by only taking the VMA lock and trying to unshare if PMD
> tables can be shared.
> 
> Fortunately, we can drop the anon folio checks now.
> 
> This has low urgency, as it requires racing with, for example, a page
> fault in the private VMA, and migration is usually retried.
> 
> Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
