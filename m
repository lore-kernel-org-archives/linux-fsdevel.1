Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497190;
	b=K+KGS/TqUbIEvELe8qlBj7JjWk6Ac9ojUeNKHhaQdy/sLObJczxSdvvsEZCE4QBqMiQp
	 eVf5m9oEED80ouBzHJe43ufQQq1wZg5ra3rQriSRQ/BmioM+drMTwonD0nCBI8MNWe5qF
	 iK7LPPp93mLhMj4pt6nUGOJw7JAzN2ybUDzT+1b/75PeBxV/bGoj4TuTwYLXRQq5W/FaT
	 ukJbIqZcBjuTExzBOXXkWGslqRcQAfeBpxfncOAAm7NuzoXp7NSJ65shACqmZI48fkoYA
	 gWBPR9RhNZ3D32dl7B40p6QQPyMxH3a2pNt0BDZOZh5XsLlEWTtlX9fBn28lRrl4J0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
	b=2kOVxI/1O2JjkVMorrMmitqCWnVKpYid0t7Ew9tEID8vYrz49197WNYtXE6noQDcqQzH
	 1qnY4EnuTgKVnMbKWMJyrYt8159wcUzqh6rH1QbeqrDbt3M2aB70s1uA5x9OPmntL7CfV
	 gYKw8/vHsWXv2S6qAz/QuBzWNtRLSBkDAJUBYH498zlqElfj0X5lwb87k5pN6vrY7UVuc
	 WrgLThAxO6UVauO5V4sV7Kg4q60UfchiVJ5FiLTiX0caQnCXAaM1+1rF07SpsSQp1aP+e
	 uejeuBRSgCyUgWPNHYAyRYvKiaPAQvi78aPFbSpJd1IVYHAgqncvcIWGydZkurEvlfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FjdX9lwc;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697D7606A69F
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 08:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 697D7606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FjdX9lwc
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55ece5e9717so6867641cf.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 00:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797497188; x=1798101988; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
        b=FjdX9lwccTxk87Tir3EHpwXgk2G/LAg0DU3h2oNwR4Jd69SGw5lx2SMf8CvlCZktQj
         eKumvg1Xied19jtwompqwmP92AdUxQ3F9cZujVSV95/+NX4C44jW4ukG+AOm6cgByGVt
         LUVI4mH8qfTfoxWhQZ3haxkHDwxQ6mg1LLhspgtmDHkc3w3c2UTWM4YuQvKtG0EyyAbl
         4hLUukEOUXEvmzozycUVVhdozxgqvRfHBxtBA1s49MYC+yvPHytmwXbEeDxgU0vhMv6q
         RMl/ZsZFXv2v11xrzNuX7OSMPFm0VjR/7rM53Ikw+GVcJ08Szwj+xenO+Ll4rv0pJ1IN
         VloQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497188; x=1798101988;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
        b=EQRw1ic+9gxp04ov+6GaqOMravvtBaaL9xLPt517xJCjkGdo11Jr2FMvaO8QnMwcw8
         w+7JHLpI7E3vUW8DDIxcm4bvqcH2lBA7mWE+7KvCfgBgrinbkQ7lINTVWqqkntVe5kC8
         QIW8RivEEMI29DlcUlS8B6RIV5VQh3/IeB0iI5VgG5W7vc6holrfOU7Z6GmkfyDOfv74
         yMRSLOz0nYbd0nOOMbH2v2rS03ol8SEK1t7oZ5qVVnKKyczuH7q140tbCFHDWFypOfjT
         tAZ2453ZM5z17D0meD6fYGm4tSK96pg0a9TmSTUZn6A8v0zpohMg7LNEu/JeXyZ2+2gD
         tTPw==
X-Forwarded-Encrypted: i=1; AL+hErF/jpP52NQNV/VgE7hI/g5CAmwHSNSARJuJFqcavXgL5CZIgA8RLesLM7LMrJ+DZcxabp5jvW5rqkVvHcfT@vger.kernel.org
X-Gm-Message-State: AB4q+uF1hVSqMj0SKUm32U920ccFu192lVG9akPly628SBstDFvDFehS
	HB5STvr893xtp0tUqVrNbwNmcHV5br249UncykEcdMF3AP7Ce+xSK6tI+Jmw2LlqWHI=
X-Gm-Gg: AZFdTZcx6V39rLP60ZbMv4Qt6+tPht54KCEU0hbNSprfPcrvt5KwCxeCy9g9dQBV4NW
	2lkoxTiWnD7EMj7N9AuRj66oS0bOMvzYVOS/SA+imen7Yrwm/UTHflfK9YxIOvzqt7uq9hdre1p
	dU5Mc2kAYR3DavUh9ymaCi3w2108NPeNtx4vDpv/rY3A8JUn5fgm/eyhCmBjCkft130J/DDGNBQ
	yhr3lUYmBEjA77NpYABmq2eVxGlqPa0WI4e3Oaf4DOldLU7nQZLPCUe1ZKAz3RiH9HK3sK/G2/y
	b/JWfanLm1SMMdPU7uqm+LwvPZmCs6PEybGKqGzIo54sSZOQddnFIHedoTyRb5uzlWaE2UliVoa
	eYlkMpRFV4KOqTnbUGrATtCAcimZVs+wPAULA+/3Qlt/I/Ukhlv+bNzqMR7ls+/GYPUZ9l1eEcl
	70DgGHN7/cknALy1vqGZ+/vPmUgriLpEDfJWTFD5QHDe7tOSTk5/++jUjxk/9+my67Oi8eQlghF
	JQZZyCGBF/nFisU9YJ3LEXEjArk89joVu2+WvSgYnpDV5CJaL+GATzysE/IDo6zduFSCUcRiCuW
	1ULW/2ljOTn/GvuYdjl7a6IL4WQzKhN4SmmNvXe+pqQpluaDkLD0pSACMG44yVCeowvRJUJaB7S
	NA9fbOPTUOtqAfUniqR/cUE/qkfU=
X-Received: by 2002:ac8:5dc7:0:b0:560:48fb:8c8 with SMTP id d75a77b69052e-5605084a67cmr12977431cf.1.1797497188256;
        Thu, 17 Dec 2026 00:46:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08703asm39810261cf.5.2026.12.17.00.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:46:27 -0800 (PST)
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
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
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
In-Reply-To: <179748815160.2329398.14679420506482638529.b4-reply@b4>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
 <179748815160.2329398.14679420506482638529.b4-reply@b4>
Date: Thu, 17 Dec 2026 03:46:26 -0500
Message-Id: <179749718675.2329398.13515338342003952986.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 01:15 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> > Without a VMA, walk_pmd_range() reads the PMD multiple times to check
> > whether it points to a page table, and walk_pte_range() then reads it
> > again to walk that page table.
> > 
> > However, ptdump only excludes page table freeing, not vmalloc clearing a
> > huge PMD and installing a new one. So the PMD can turn from none into a
> > huge mapping in between, and we walk the huge mapping, such as an
> > ioremap'ed PCI BAR, as a PTE table.
> > 
> > Let's fix it by reading the PMD only once when walking kernel page
> > tables, and retrying if it does not point to a page table, like
> > pte_offset_map() does.
> > 
> > This has low urgency, as it requires ptdump racing with vunmap and vmap
> > of huge mappings. No need to CC stable.
> > 
> > Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> 

with some nudging, got this one tested as well.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
