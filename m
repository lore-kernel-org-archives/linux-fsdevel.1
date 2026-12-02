Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248260;
	b=O8UFiQddDNUIcgU6qiQBnDpdKBaKM+5+2PkPpXe7Aag2lyWuryuoKJrZDvDMIJxLYZkA
	 pZTV7MMAOVtbT9G3RXw3QoBZZmvvm/xMdYnpy56JMGML4kMEKGG2o/RuAcuQTCRI5hpv5
	 nTgrFy3a0e4sPvj2LIEy6U9dB/OqUIr6EYvquV8sTi6SJPdgaC/sYtzc+PcPto7yxL1N4
	 vdA0NsOCauFVkSUUAJn6OvHyjv5V4st0ZsImjpq5021XCixeIS5MEaHGEEuK8kE32RjvB
	 ++z1vnUannOQSu+io063e8wbzCzRf2Zn+iMh5aOiI859J05tRbEzmx7XEdnaKmhpnYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
	b=JFkUEqH5gZJWkktI35NdXIBxH9nJcluHPXDyxNXLmG4JuRmLmdbByhIat+n0f17YWHT/
	 wwi/a7K2y7yHi91O8Km/D1TDJId2wxizaXqDvU7bRQMUn42boFdjhWEGx7Ls26sxYNJRn
	 b4dH03MOVbf4CcaxSuF3cdc4zYeWpMjh2L+EWLV2PAqpyLfJgu1aY7O0UirwgYseSSGBf
	 J/vvalLmMKP/gpa0NkYZCO8TPV93O/n6wWKUo0DGorCFuy8+4IWOhp7BpXI6URiKBw91e
	 eJDusNMc4113faf/SfaMoU1Uqa2j0lVtrZPBMc1wAoSoPq1Bb5Dt9/bypqZ1mZ6v4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tA20zSAm;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7173F606A32D
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 21:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7173F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tA20zSAm
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9214032a2fdso114129336d6.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 13:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248258; x=1796853058; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
        b=tA20zSAmOSPyk23DjE+5pwGgheeMTvIPIB83k+S75BLA/VlRS/HqXUrxbjZyeILcoc
         thHnR4S2uFe1E2K65EWDReIL1Ns7+5vZXCvLr5UYa5kdhxi5pV5EY5Dt5hQcTz4P6btx
         CCvkMutofJhVTIRsVS+ML8XEFG6Gl4rrOwzhFOMGhG/iM6S4Mnn2Fz1L+HedhExhTCmI
         jgYBjZAj4O3tYvRWFoyPNTskzizyPkLYygjEFaeL4VULyuM7nZT4UtTHPNDoGxkV4IAc
         JHZfgdM40YfMMxb+8T+tBlOsJVkdcZthoTC+9zjOi9r0ok0rHbHfCQWHORGtcVVXk1fc
         jr/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248258; x=1796853058;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
        b=XycDIqkf1y/TW9/ruDBbeh/2+9MIe9PeOmG1wnWU+cXo916wp2gPbpvkcmJI5tGqKx
         rgk7L06RNZQjMOKD1Km1Am5SXDwsdoXsCG6eppGRU0dYjoMzIHlreSO1zXI9rnWO/Ebm
         HyWKZ2EeIg4ywKnqXVQrBeGKZAYic99ZUt9od9stxiQPXySwesCsvoSyViUmKh3Duxlw
         IgirTrxPECTCn0e49XbQxT0f4+9GnxliCO83fDinU8UQSA22oVSu2aaz6Kz6PcgHA+i0
         PxLvPS7dh+770ombrzWZHjSvTkipWG9PuSZCaB9NKaSSPoVJTn5TiTupddFifRPNo9J6
         /4MA==
X-Forwarded-Encrypted: i=1; AL+hErGD04JST3E41tPJF4hArZwDHrTLxOGFMA6iAEH1zkQHK7wDiY7e6bLTJmXt2lVNpT6SXm8Vb9AXdbefDbMh@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q2yeDL89oes+IKsomIiTtmfkkmmdp5LjMloOqII4gnmM38wce
	9CDYk92ExV7fcNqc/8V5ZJX8G33bOYz9n9l1rG+6w2zuE8MZUtlLF4ylEwHP2/YA3Eg=
X-Gm-Gg: AZFdTZeH7I/BRdzyp6osVmLSQpaAQrH9yk/RxUjBw34we6dVj+2prTROuOAEThE24nO
	MQGVNnnuhIiQv/nARxSEZBINYgdw0PPkuzQmMHOMYbqTO1C+XjI5K9ZWH3wBGSseuBA1GuRs44x
	NMJSPeTBLQp/IBxVxP3J+UbsXJUvVuF7eCHopOm7awNlENUEXvnblBfdkV1z7gdrmKjX/ICbqJ5
	/C+VpMDfM9dGH3vPw4XbkqRtWawERopiO6Jiktchzn0rnADoz5Ce2aGauxsIOPqnCpq5g3J+vqA
	QbBbcqiyfOXFyWiwmxLhxr9wkXPL3N/sQ/s5xHsn2QzmQHAyO63eG91JKG+3f5i8TxA2bR1cTL3
	BVnNKOKXZR2ZuI4zX4MB2MuJnFn+31uv6bIFG/VWSGyhzmhNUQnRnVSPVTBoftIbBurFr/20gZF
	HglF4sF8SL0oirUjXvATx6PQHYXGGRSrQd9uXNfDZjpLsdfyHCe7ruKOEPDPWV++/hxlznkIry2
	VwG98B4H8xt0CYIWyOAp1kedXqcSQ5Idt+AeeKL0JaiVzIggJWBKwNm2n1kG66MY/TmGMCH8OGE
	4s1P9Ns1mTU3sSohie3+36UbeT/aNZKRmctsWdRc3t69qTdW/RvSKg7+UyRRpsJXHeM/LW8A/lF
	np2W8bro=
X-Received: by 2002:a05:6214:8622:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-9217b0344e2mr468044586d6.55.1796248258347;
        Wed, 02 Dec 2026 13:50:58 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm364754306d6.10.2026.12.02.13.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:50:57 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 26/32] mm/ksm: look up the folio again in
 cmp_and_merge_page()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:50:56 -0500
Message-Id: <179624825614.2841792.5165852931013364924.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
> 
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").
> 
> Consequently, we can end up locking a folio we hold no reference on and
> never unlocking it, but unlocking another folio that someone else might
> have locked instead.
> 
> Let's fix it by looking up the folio after calling
> try_to_merge_two_pages().
> 
> This has medium urgency, as ksmd can leave a folio locked.
> 
> Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

was able to prove and observe the folio changing with a race
and showed this fixed it.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

