Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483306;
	b=TIWwGM+UruDw61LYORPe1wWEiN+TkeKZvnED+fb6ZaUs2asK6kIkhO4sdkibG43Ndhke
	 ZagXunJ7hqzoxg/Nn7vMvEzrYmc9pHVZs/4wi2F1tXl9gT8Bf76ManIYwKLdtpaenYyEP
	 el6SazgjqfaB6O8mpAcpg827t/+r/h1Cyw74zigxI4HGHJiLTqo/rkrR+2XvFSnC3nqVa
	 9pSUVlJfm0FBoJW0MPYHKqvWsgt53Pg7tJl9XgRwus/2x8kSNmaXqz8l3/NCn7gSdB8HN
	 IlfzaQiFFdyutlodsA+B/fpQidH4lanO6+GWO92sIjMKJ9vkm3jUbA0B0Bx0M8QjDFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
	b=wu/VHS3Aalt7DhzTHCxOuL2v4DiQ0g5GJVciJzJyTR1AxHbpmv+Y2TNou7AA4FHguAsB
	 wY3rxaH/VWa2nvEKKeaRTAI1zL9pFrAgPrjARTJmQNwG//pAQZ3lSdVCBkIH8OyAZpIFS
	 kuc+U9q43/JVDVezPCzHlIG3APz74JHBiHsTecaml+58mUYW9NKvaUjDl2uu9qktc/6kE
	 9VRZBrXL2mTOAaPVSs5zn3v9PM10yITrAJbiw8vVSRbS4iixC1zcmwEPI5cIsVtLW12W5
	 LEosGFa9L6rFwNpryNEgklR0K7UZD6J8DAEZPdoahHyxa1B2Cw8KeLMQJQkXO9BQpcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XOTQewkh;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611C0606A321
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 04:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611C0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XOTQewkh
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f3c616c84so33208085a.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 20:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483305; x=1798088105; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=XOTQewkh31LQKZoOoj3ywq5INqPKHeXinTnAwKy60+Sa6g6CqmfaFGXO6h8p5HYChf
         47n2plW4qhpN/45NUyVk9N85gGV9f433Pbu0RHOPSfLdAFJuL8Yyi0Cc4FFg8EDVyK+N
         0Ikzr/WMHTI9t8kmOWtU0mOZImpE0l7sqzJrWqZXbMFCps6Q8ucdkpquCHkWcX65lkkU
         IMmq75XRVKVNnHqc8EYtaoeX6lQ8zvvEifTw3mXrq3aiwIe5X0t0+A7n6rwHrCsUIXQ8
         HVNQURv9ZygPquaKGyC/VTRXc1/ETwv6Szrqb3phspNKuaIqEclReEYY2bv/fgZib2h0
         cmpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483305; x=1798088105;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=iEFTqdgtlxYbEU2RSlRzUEDrZpOaSTNcqvMpPd1cO/4mVircNfO8fuxL7XJUJbCOew
         gtMlgv3QHg4FvFlyYL+BzmlqAAR9jfckuSGp161pDzk4p/HU7ph2ktdm++UBVmQZc1wl
         t8cCrEZDNVmC4216/VvgX9g7qcdpCv8qUpZvrUAqkh001Vor6gDiatzZNSrpdZ5r70kL
         /8noAIkXGAXtmY1xF4XCV9e1H1AvhBgW8wBhiaTvNuGv6KyabkYyxYHJuYXCC+PgrwNK
         Ye8bPqu78neJ40Ov8hg5ykNOZUkvxUY34VA/vQS0NrpIfr0yxsvABJ23TrOK7wUICFUZ
         QZHA==
X-Forwarded-Encrypted: i=1; AL+hErG0TzXAqce/B2s85G9c7v5orix/w5mh6fa/FWGIRTmmEEcKeHQO5SgznLzjA94sLJUHfcFiYPp3u+9F9TvU@vger.kernel.org
X-Gm-Message-State: AB4q+uHpGkj2BMC/VrzAYqDUOv0Zt/XBIjE7KfSLhcmur7heDbYYYxMo
	wbbPupLZ++03UYU91S1qJCiHY/i+wRXbVJsTkc+kqXrgZzwiJQV+GRB+4ZEZfuHw2Pg=
X-Gm-Gg: AZFdTZd4wjrER/lfymJBu5GotSePdWt3+ItqcdsJSnJaqoslPI6f2dVUZ+APsMztKmq
	jObyd3/VQbfJkt65pJh+OpIH6bKnKcGX3czC72vrQAbAijI3Wfs8oB7hV8mV+8ZzwREt4Ilo+qM
	RhZAXSIfeGw/QQQ7pBpgwk/B7yuIc0at58w0EBlPR4sOby0ymu/RtIrUiI6K2/Fh3CRXBbKY1j6
	UI1UcmkVRrmYO+YKMV+tZGhZsrzylpqpfGo613A0dYlLFLrnzYc5jGZt366ZD+Keq8xAfuRLzhp
	FISGe9c520o060wC8AgmRLWlkHWk+5yEE4nfx16JsvaAcUtwzAUmHHocjHmN/OjkeSi1hkurwih
	ERmYkd52W54BDz+gg59xwyTXZvVco6q39qhcd+/c3UPr1a0LziTxFbJFvopqeVdAgmzwfPvSdKp
	YczWmIbyPiDpPPWMz3gPpvXklRWT1522fcznNUioim9IenVDomZ3pswaZJwoynW8d6OGqOqCRA0
	fstEiskcpmdTDbxi/KDrJhDpKhZSwExDI8gcUVm7/X/OJSmQK3ezT9bDAOOHiaLX9vLcSn6+unU
	vyOMBxlS67+SvM9XtRgPAXK8+axFoIJLjulO/88G7D8peo95gAGTCEXSO+lh7JziCj3Xsdj2S+V
	pivH69ip8Ga2aa8Jec6bumoeOr8M0SI99sdPOIV1m9SoR0g9b
X-Received: by 2002:a05:620a:288d:b0:94c:9063:a9ed with SMTP id af79cd13be357-94f0b74d5acmr111958985a.0.1797483305294;
        Wed, 16 Dec 2026 20:55:05 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244fc4d319sm10399336d6.37.2026.12.16.20.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:55:04 -0800 (PST)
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
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries
 of all processes
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:55:03 -0500
Message-Id: <179748330376.2329398.4656512806978071581.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Ordinary folio migration allocates the destination before unmapping
> the folio, which installs migration entries. If it fails allocating a THP,
> it splits the source folio while it is still mapped, and only afterwards
> unmaps the source folio.
> 
> Device migration, however, installs the migration entries first, and
> the driver allocates the destination pages afterwards. If the driver
> falls back to small folios, migrate_vma_split_unmapped_folio() splits the
> folio and the single PMD, but leaves PMD migration entries in other
> mappings in place.
> 
> If the THP is shared with other processes, for example, after fork(),
> remove_migration_ptes() then finds PMD migration entries with a folio
> that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
> remove_migration_pte(), and installing a PMD that maps a small folio.
> 
> Let's fix it by splitting the PMD migration entries of all processes
> through an rmap walk.
> 
> Reproduced with test_hmm by migrating a THP shared with a child process to
> device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:
> 
>   kernel BUG at mm/migrate.c:377!
> 
> This has medium urgency, as it requires migrating a THP shared with a
> child to device memory and failing to allocate a destination THP.
> 
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and fix validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
