Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500893;
	b=3dWOiW0+gRt4Uou7p14iGiwjamD3DMGdcbWhHOGyYGTM6XR9KArBMVvn0C6TG8h0txcG
	 MXr++aq0EAALJr5RBMRM4YwAQ9Q4QKSqkO8jFEieR84oulYuhnfoJTT8b6LYmtFmKq/zq
	 Akg8wXYT8cvLv2yMRyJymcuhDAjY1+/6cEHb5w9SikRRdC/ESB52d09xJ/aHaN/0/UIUY
	 OcCFu3sGAQJ1c7jqPHRoeiic0wm92YF8VXfSIBXA2Dt+cflrKaaUc8mTSFYFNzClfDV/a
	 8/wO49U9B8ODT0i6/HTU+VZBl6CJWATPw9lt3aNKA283So6DeCNAFsGvz3ARC9nRrrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
	b=egtKQM4zUgSntDdNPp/TI+YCnRxWTI/x593q9nqNFjrf1BCjybDuRNwXwVF/e1M7OCJg
	 QBV0K4GEx+k/RlVYHwc07vuJvR2f8sg0HZr/PB6e+8kqrmfGDosvKm2NHwGvA8Ing2C+K
	 vXdtwyA/dS3vXGHKgsAUkvJWtr9j+wTbqXtmDbriANlyfKrE3Cvgq6/9a5BfN6+iRZYls
	 Te1fgbmkvWt2jLQNK8H9kNS28U9Xw0nTvC5P9DqWVRMP7z6N/CrLK/a5sQvL44ulDg1wZ
	 8tiiIuly8+B5MTK9hnhNdffXvHE5Uq3LgjBb5isrKr3wN77IamxgiZ5gS3TIJGr8wiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOPAPXL8;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2D0606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOPAPXL8
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec72108a00so172299f8f.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 01:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500892; x=1798105692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
        b=bOPAPXL8viTBiaxtImVuUAF4e/2y0xe08PS/P+RwJ56Op54KI4E7OXXbKSXZbB/k8n
         wHTmaUdzLEAFHGodu71U8K9zzlFhPgJ3E9RSTjcU7zjSmlLprm9Z+yRaT/BcfNmr5pfz
         EwsSzXfFFn6E8hATOTj9cTHg1vCADHXeFRtUohOgsWWmyX/VOt9E2cOssC2OC5rdBBTA
         3LSIsyKwrNwz6S4HmgnCblO8NNW+fbCe93zgIWsvW2sEIkdlfLLpRjUtoZoaY+aB5QOx
         hOygwyjENm9/tNJvXTvbDZl22vnxkVZ4Bb/R5oS8H0y9GM6lfqvtuySFRWSG9e6bWeQ4
         IAmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500892; x=1798105692;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
        b=FqyAelZ/Gu9gISj6kYP1gyu3kxr/TYTzVFLgxTjDaTIKUrgptffyy2xgzWDjSIkMSp
         xpoi2OgefCjVjjX832og/vxEJc21qh4j/tYC+b5T5g2CposuyIFVUe3HExyTHC6Tfbgk
         Tnwsylj9fi26nPng0vXF7t0v7FXScpUsOnzveLLpSH+wud/U9L9ysyrym/yGwnaD1Kmb
         4PH/3xZWdkldu3frXB1hFZX3i1FNJeGZk+gSsdb3YUtbHhoOepxX2VIgmT8RlW+La4/S
         Y6sDsg4QJHhY6Xa5rPzPmF346sjd0tphtp9DyTDBxlW3RxQv5qEaCQxTIx6wHNkF5qHy
         uG1g==
X-Forwarded-Encrypted: i=1; AL+hErFOxxLO1VZxrQeT6dzH8+DFiEL47yHnfBc6JrzyyUYkGvtyHaa2U5oOZA5SZGpNoneA7KcTc1wc6WLbWyOQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHD4nEzQixDyO1luVaVoEscBxZ2MIsA+Y4wqGSf2z9CW0DeK3VQ
	U8dq1lm1ngKE8r2Me9a+bB7cRCNXThJOxCSF4yrw4ysYliq5aR3iNLtJ
X-Gm-Gg: AZFdTZdj1cUq0rCXs9MYWKV6gRn5tKpFsTiQuDnCcF5c8rsUw7hQ+/o05Qiue3XFJKo
	LkkLNxK5AzzbYFWNubDLHGQkjT9ObGNw1ISfd+o7508CFFMy8mea95Cj7QeTLjnmWTgBpIeHag6
	lCyL6xjt62AF1n3NXX03HS7R3pAtARiSyW1eKYLO28Pdwg+9fnWiAK2JQni2Thxou8/hmg4lTj3
	BhVuzHydzC4AVc88Df+GJFA/Gu6XRc5gj2yl0r/xMRdFbtQ5AF/JHJuRmX+Vak2HtdocyxsiR9A
	a2Tg3t8/caTT90lLMbelZomKjN9ALrqrLursKH60VzRKAUTcGPCx2hA4A1/06AduPEyhjK/jTsF
	NjFutYpGMyulcZXStSsGytpZrwupiWlRfipyr/lgh48D9J53iZexfB9wgPvON156DEW6dGtXks1
	Ptf7ZyOQmO3iFXn5n7n24+VrF+zUO0JKiO+vvsn0cK+Dg1++ObCVQYMpl+1RMP5BekDnScnbD02
	Sj5uPfnA5pvpA5GP02yREyqHtcF12FETvC7ZlUJSeSOi0ZOr+Jy/p2mRhc/rwrhV/DFi9c7RAFI
	IGNvo1sqGx+u7n2J9xVXJz7QCtk7wqSGqZyJeO1l8cEy14lgM2/DUmgI71kBufE=
X-Received: by 2002:a5d:5f46:0:b0:4e9:36a7:f96a with SMTP id ffacd0b85a97d-4ec1a883b98mr2652744f8f.4.1797500891647;
        Thu, 17 Dec 2026 01:48:11 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm11602596f8f.33.2026.12.17.01.48.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:11 -0800 (PST)
Message-ID: <766c8e00-d913-4d2e-b702-7105e75859d5@gmail.com>
Date: Thu, 17 Dec 2026 10:48:07 +0100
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
Subject: Re: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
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
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> We recently taught various places to check for unstable address spaces
> before populating empty page table entries in CoW mappings.
> 
> However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
> MADV_COLLAPSE can currently collapse in a completely empty PTE table,
> effectively placing a zeroed THP. Consequently, anybody still accessing the
> MM reads zeroes instead of failing.
> 
> Let's fix it by checking vma_may_populate_pgtable() in
> hugepage_vma_revalidate().
> 
> Note that checking under the mmap lock in write mode is sufficient.
> Collapsing file mappings already checks under the PMD table lock in
> do_set_pmd().
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
