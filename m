Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488154;
	b=kQqxqCgCjYqpSwSyWPan8MiUtJDIFR02CxyphT3+ZS3BXgGHeSIhhUEWcks8tL0RAiZk
	 63CT/0WUwa+wEpDSj6hTNMQMHLqbjDRhF30Qsh16ayoPL+MIq6kN2a7QguTUbZE5Y4TNx
	 7FMfTzx0YlA7RyqK97cXYf76cREJ5UdmyHEcX7Njh1xy+u8Og1R6h2ZbH9+sif3FZ8wFf
	 HhBV6mvYRXb7jUOfHOpuYAxSiVcF1M5E7IS+tKgcqnylOcmjKaKD5quRJn+NxmzRkE2VU
	 8pvq3GOcmgjUXGfaJR2PGz+DKxMEZ3qLTUhl+aH4EXsXqxuScYiBMvO0K2sJYgZfVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
	b=BYM3kSONgiaPGvwFNYb0HXa0jGMuG2N3eTNwZHIPtwHumzdBfrouc+ITdewxhjjjtju/
	 N9RsZPZcy1eermkv9HHY9znQ2YXvcyXjwS4UdabS0Bas/NNMmK9Zq5yWgYZz69qrzVr11
	 gYMybvq5CR6kq6k9pQW6exdIRRS6L5y3ktX2rJ6zgSYZcdDDZohKHSTwlL8HoYT8APjpY
	 z8fraA00L9uTm+A9Q+Kshl8KpAMfDNahC+s5NIq/iaYosnOH9ABQlQtfkf9hvbxsuHmEd
	 3Uqv8Wd3jBvlOspxrFSV8vetZcuuQKwvHjtgsMjOTxyT57j6Jd+qnEXA4/DxsQVf/Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Z781fj0z;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B59606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 06:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Z781fj0z
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9215934a14cso3723846d6.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 22:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797488153; x=1798092953; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
        b=Z781fj0zpww61p1HwFXkLxQCsEpEUo5r15i47S6yRScYbT9J+qpY3gnvxTujo1WPFc
         36E7u3YonyCh3rYP7aTgM1sDehmZsReBU3dzrb5jSkGKTOF7xTTbxM11N8UNwdtAPezD
         emnLsFONG4t1WCRVDNLYBdMobfY+79PsPNSGOr2HTqx+hhajtRc22qs9wATvOOFkSTLv
         HRFUM1q1GISnWjCccN5gbijBlKK7m9wBDGIv8kbh46bN1wu6RtKl4429dAC336Bpy8OF
         Jq5puaYid84xO9Zn4iUT/rs+Ha60+WlwFWhJPt+EuRHF/vi68GNVOoA6zuvZBAqBYLO0
         PtFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488153; x=1798092953;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
        b=Ib3Oh3Tpz90UFC2hyfwuoe8pKRWx/jEgMIlyjOFUxieyPP2utd5KpsQ5f9qX52ez1v
         OXXZuzSv76y5Jt5zieWdE+fl3rWrB/55u8qOYGh/I4esk/hOGBhPijyF1i3wqZbes2Q+
         tC1G8Eh/PffUUX/CRJaJTKEc2o1dVgFiTRae2bDGXpSa2J72k0quYFnyuuBYqMCgohnb
         WWauTIQjJVdhhp9nxx2QbcPdj39nMBDXQez5SfnnimCnynfKLY5BTgVCGAQEtd9TgCNZ
         x2fk8tUyvJvZKiqPHSqvzynXlf4o37oxzj+Lv4Rzm1Eh7RUgWB0qptAdgIYZDUNwzA/a
         pSlQ==
X-Forwarded-Encrypted: i=1; AL+hErHXAydMJrlpC5e3rQ2BeQSwu1FPL8kyzQK6ktYRLOD52OMkzFKNoa98L15EtNoVgsk5KsvfziuIHew/lRQV@vger.kernel.org
X-Gm-Message-State: AB4q+uG+c7m+gddfIrswYAyvl7s7ncimVMoDIzEG8hx0VUbcGmnx3R7v
	TwiYbTSSsyDyjwjecenwIQz7y8gD1Cc0EHIsaxevHN13vucIF5DKt2zIaq8JWcIpOlk=
X-Gm-Gg: AZFdTZeUCj3m+oDX2inlOtRf1gQRZCqZ6Fd+yaR98q0Wrcwf6NHsUq7VdzXaa2MQaLi
	ca7xm4HgsuX4Die8jwW3PcJlsRio89jX5UQ2SPKbnhhJtMDm4pDPLXyBMKg2495pWaC/H7KsVVi
	lHEQ7/zR28fp9R85SwDMYhXp6O2XFbqjknIVnyJ2h/A3G010KzoYpCyqrzcwoD5xyom9jFZGqm4
	qfgmVS0JR3Xw15G+NoKxvKJK2/ywfwKn7MkttY+dSMDSHUYoR/YYCWOd1Ye+ZO+kGP4LcKC8XfK
	X6/Dv94OzcU2zu98ICsmAWZ09Q56zoNA+SMXn26SYBF2FYb/MpyeU82eFfqbfFLESoHKJadIg8s
	8th26dYym1tBX+ijMlofIQgrpRxA/OQFwYRvP2nZCpx02Mwjynf3gZH9Ks2d4sSWVCrCdcVepjy
	WIA3QqVWdAmxDwsyZfyqyioZs1MXtLGT2vTIEVMWRwP7pcElhqcaPnlUlj9mSp8OyPxC8nRFBaX
	UD98tTx6m6e2C8lKMgNDCLRBt9v7YeqtLHCGmjotdOu/KyTeIfA+R/48DpypR4De8s7oTFe7RE1
	tz7kXXmunMD0dsh7NuwIIXf2AjdanVjTkbgbI8acIDpS4Cx0Nn2fzri4LH0Ed1qLQfB++jArQnk
	1oKIC6q15x4613LPEohe5Jfz7QVc=
X-Received: by 2002:ad4:576c:0:b0:921:7815:2632 with SMTP id 6a1803df08f44-924533bbf82mr15180136d6.57.1797488153333;
        Wed, 16 Dec 2026 22:15:53 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92455fd410csm1810426d6.24.2026.12.16.22.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:15:52 -0800 (PST)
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
Subject: Re: [PATCH 25/28] mm/pagewalk: only walk PTE tables we observed
 without a VMA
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
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:15:51 -0500
Message-Id: <179748815160.2329398.14679420506482638529.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Without a VMA, walk_pmd_range() reads the PMD multiple times to check
> whether it points to a page table, and walk_pte_range() then reads it
> again to walk that page table.
> 
> However, ptdump only excludes page table freeing, not vmalloc clearing a
> huge PMD and installing a new one. So the PMD can turn from none into a
> huge mapping in between, and we walk the huge mapping, such as an
> ioremap'ed PCI BAR, as a PTE table.
> 
> Let's fix it by reading the PMD only once when walking kernel page
> tables, and retrying if it does not point to a page table, like
> pte_offset_map() does.
> 
> This has low urgency, as it requires ptdump racing with vunmap and vmap
> of huge mappings. No need to CC stable.
> 
> Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

one question below, though i don't think it makes a difference

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

> +		if (walk->mm == &init_mm || addr >= TASK_SIZE) {
> +			/* The PMD might change concurrently: read it once. */
> +			pmd_t pmdval = pmdp_get(pmd);
> +

I think there's a preference for pmdp_get_lockless() here isn't there?

silly things like x86 PAE will tear the read, but also I'd like to
forget about x86 PAE some day bleugh... some day.

-- 
Gregory Price (Meta) <gourry@gourry.net>
