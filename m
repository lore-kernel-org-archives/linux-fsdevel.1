Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500921;
	b=nKU7hgk2EmOnZQ2tdBjYfbyajyvT+ws+vVDZeDO6X3Az5Ok6fLIPLHaA7eL8mGP5SEqb
	 hw4FzCnVhxCtMB21wdz6EUtOlqRIDuJdMwYikj5BOEXVNjCNEaREShrJ6OaeVnX7RQOds
	 6VFKXyzgdpN4G1XK31wdxs+GweUBjwRLgU5JqIqIgMtfS3SjeNtC4zhKq+NrjIg3BKOZd
	 EbU8vzxhOsrdbsMPrgdRVvPC5L1yp147MQVcSQHsCvA6oCvHbG8QCJKph82CpTgq6O+Xu
	 Y2GOkdMhp2Ezt9COML9zypR0WjZxkVqPPDeIq3h/1+sBRreeK7QwJliWAcvOMmtIf5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
	b=IWjiZQye4gbwod5BULOoYNxSaIS+iwsz1vqBLLkVx+6ti1L8tVrFdt2Y2aTeqn6AGeKc
	 plsyyb3kl6gcd0Y2pWA9MBhD3oryDvll6hpB6MIy5blivif8qxESPzC/XSZo5FAIhB1lS
	 vlnSDY+BOYjuC7FfAPaA2S6kSJ7aEGY60Y87/4JKZV8sKlTW6CzXNMEYjF9/6gA3LrXt2
	 JE2Ricgue+KYYNkKQgiZIHqmdBixpbt9hb9b9FAlz1QnmSH6zvHkI1TPqxfQfaIXboXQf
	 CEFEeE2L61/64Jj94fLarwi63oOeU7Z/LL/hXW/6na+6nGav0P09L3ZZeTv7M6JCP5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kna2u5NA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2A5606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB2A5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kna2u5NA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso375770f8f.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 01:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500919; x=1798105719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=Kna2u5NASSce7qTzCsZJZRB5Df7pnoxWkCQQLH438uCKzbNa6sgM9ry+qMM+S6eaeA
         ZAMPbHjxW+/pu1dR65Irv8oFtreBf162WcZzhLIaQpqUyETLSN3OcQP98E4CAogjeQKk
         Fb2aq2yO9xbh5hR4VjAfHl4GEmj8em+IhjWq4h24vtTYxFS8vBH6FKcN7tCWkCj3SrR0
         alF2FH8QxKdx8XoIhkUivIvsDHNg+ZoceWZlep8DqXxk6e5+SCoTl8W3ISMfuzmS3sdt
         ktnlWOM8VUTIWVq06zCN8UFHwjgYKdazACSHOBtSMzZrPIxVKliT+dF0r5Uqw121AMtV
         B71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500919; x=1798105719;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=HW5SmA8rjtJxVQ804iy+M/MeUqJGEuFZkKAQId5hMK1QH8E175nH1Ompt0kdtZQElG
         SA1KFSTtOPOLV2jSkjaF8B8IUJD6/hGENn2E3cEscBUFoXgPIHGyn4aPZGykL+uyq/l6
         YZH/xbcoK/yNoOFQ//eaNWxpzuXrhxitZ3WBpv1IvQwhfW/r1JQFItF4TCvTNwertnqT
         idQTBZUFgqO0l1UkVup88ep0XKzXSZumTDTqtiFAJ2DWdAhXNZix1xiTLLeW1sIa44Wm
         OZIaumSijSHzgKM3sMADsAp0aK5+f+6Ai85yM2uSwi2rIcsPaw6uDBTquu/Yl+By6TDS
         2FvA==
X-Forwarded-Encrypted: i=1; AL+hErEeJvHsFtSZ06B/N+Vxz+HDFF0s0AP/4ZHGXlT4N4+zQZ+qP4XTVA8mFMhrk9P4/Si1DKsUtfmrGenbKWks@vger.kernel.org
X-Gm-Message-State: AB4q+uHxtrRIdQKo4LjDbZhIUibbUrLiMfDVifjqJ1l/8PBmJu15Zlih
	P6M2F7yCR49JPqS06f1GdtoVMXolDUxQI0vnNgm3PE1CDjcHlapIR76c
X-Gm-Gg: AZFdTZcTYFYIlicBF/9u6+vxknNfFu52m625YJGYj83K9PjrqO9ZQdMn1kBA/0xy4bC
	FJNlA8HlqhdD2qWbuKECBRTS0OgOHMWVTwRFiU8JnBGS+CuZn5AtX/pUnvPaDJD0cqOwSkMhOnU
	F4Ac9aSocWSiRbHqBZmaS25D5BaTRfPz4P22yDC8L5aPse8QpvijE8KQozyMsxJ+1haS7Nh5svQ
	VDnKe8xIj7W5tFXrupiC5HnDZMEMJGJN8Th7VaHAXXSSg0rx/Cc3FS7qjNKm9RO0ini2q9wkSYh
	iBVxxUw7slnp2vawoTqPbISTh3MIyNyalepvfFUtr1CORr5pb0bmtR6O0L/sxitu7e297ml2P6J
	cc9B3//KRMWqzepsBrf0Mol2KI8a9dTNb6LsveMyEP8/yniKAaoAyeHd08vJdQlEdxd4YRJCK0y
	4jVzbg5wnkQERVzSUFLdJYD1+z6zAY8rSlWyw+KwHMKMM3dJutPR1NFGpF0+IzeCOk6KYOURXaX
	RU7LGUw40/4M8RH1VBLgdDLlZnlOWG6yzG3rfcA5F2HK5f36//vW5v8SlDkkNf5lSR0Pkp1TiNM
	1xP4gjuZWbzfMtlse4CVKxAXgulVx6J/z1pcggIv7bBMBVyHjgbsEoLOhmRkCZFsdhrLhMQBz23
	DUQlhJfU2OE89PbAXtmnftCI=
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr1395327f8f.9.1797500919119;
        Thu, 17 Dec 2026 01:48:39 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:38 -0800 (PST)
Message-ID: <89129ba9-3032-44d8-8d96-25c611199b8c@gmail.com>
Date: Thu, 17 Dec 2026 10:48:35 +0100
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
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> Guard markers belong to the VMA, so we must only drop them when unmapping
> the VMA. In contrast, uffd-wp markers of file-backed memory must persist
> until a page gets truncated.
> 
> However, unmap_mapping_folio() currently sets ZAP_FLAG_DROP_MARKER and
> ends up dropping both, which is wrong. As it is used when truncating and
> invalidating folios that are still mapped, we can silently remove guard
> regions, and when invalidating, also uffd-wp protection.
> 
> Reproduced by mapping the first page of a loop device twice, faulting it
> in through one mapping and installing a guard region in the other:
> BLKDISCARD on the loop device removes the guard region.
> 
> Let's fix it by splitting ZAP_FLAG_DROP_MARKER into ZAP_FLAG_DROP_UFFD_WP
> and ZAP_FLAG_DROP_GUARD, and only dropping uffd-wp markers when
> truncating, using the new unmap_mapping_folio_for_truncate().
> 
> To reduce churn, keep ZAP_FLAG_DROP_MARKER for unmapping the VMA and in
> hugetlb. For hugetlb this is fine, as it does not support guard regions.
> 
> This has low urgency, but as it can silently remove guard regions, do
> CC stable.
> 
> Fixes: 999dad824c39 ("mm/shmem: persist uffd-wp bit across zapping for file-backed")
> Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
