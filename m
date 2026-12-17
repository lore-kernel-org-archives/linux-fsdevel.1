Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497109;
	b=EjsyqGZt3U0qMm0Us3rEZyid0Z8cbCX0twLaH7Cp1penbff5UbCu6hEzECaaEDautXRk
	 XJp1a52OsyWUEOfxet8Mm2Fzjm43wCbaQquGLNhoPvHj1TcaQXZtkzGrKC0EiABKlkU+Z
	 uxLBkwnE6ZRpbBiSidLo9avhp6ixwFykj60n4084+zSZYlBVOa+lsRhLw86NZ/v7NXhHF
	 NsolYZ5pm3epbta9RTY09NCohbTSkOej9ytP+rCZjsYG63IO1hMgqJfth4dwD7wrYYO+c
	 NtbsOnqMacQO/CacNejGlrRTGTvuCXHPjZQfIlXhK+7OnlKJ9dJ9BDbrrmUBax1saXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
	b=WtiLJuXjSv5ryE7ehbZrM+SxfXv3zWz6aqlPWXkAIbiK0QN7sC7TJNNOGDn5ecd3yWvH
	 zxsTYbHWWxCMHLB04tBXgKMyxqSl6NCXwsQXEwZxucXl4lsJT5m5xep577X17UCnJMtnx
	 BvZfYJNqbeAtcBnnpNVFc9IHzm7dTrTl6/vfH1TeUwR1NtWHnk5dwfxUXW7oM8Djl2WLc
	 REp3hUabfcZxJFZOJn6UhVKvK44WNdsCtr83h+A/urBsbNz961CIFzuCP3sZEiWX9gLCY
	 E7SMmxVCYiXcmAJcRcZiv+LWmPALep+w/qHz6DesnY8miNyyzRwGWYMQoSsOB5Etzyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Q5x1ULqZ;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4B8606A69A
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 08:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4B8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Q5x1ULqZ
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-943e8d35f74so61149185a.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797497107; x=1798101907; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=Q5x1ULqZwr9kkLsaPwhEK4VcIznj8fdtSo/nnN6azuJTtDxXut605nLarsHHeHUWxE
         Xvia6nZ9jyKpofEJTEA50rLGRDS9uFS6YZbnMePe2RCRQ/4JlIBLRGpi+OxMA5RMt8BK
         MJEokl5urIEFIfd3D7qb+R9vBasnLjzgLPC2+a9Ax2mv1sJmVuMKDf+YhSh35fP1Bn4x
         zj3CzqdLu1+bFf02hWtL6ehkkce4EwBJT581zQwT8ekB0yfHjKkCrkpTrOr6Hbnen8lz
         AisU4LSEtgyFChpHR/2lxpWnfd4DVn1rdYQhUdQYBLtR5Rua2ueVyp3Keqm1Si9NlnlK
         T+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497107; x=1798101907;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=Q8IrMPovDVIrmvAZqoIhQsv3p6TBefIS+C+aA8MbFHUp4+O6VzHTSd/PSsSQMGpxIk
         OPWpEqYrmWFLdRbvL7uoBHP1qiiMgkOHXuQsiYDM0dBIbEgpNGjgzoj+DBUMZweBasPv
         eo61OmONOUU6YCGhl/IrO1/U3GxCgcwXTwNPTyvLODiJi9kuvnEUeUzV2apXexDTSKYN
         ff2mVYPmT6k/pK+6yMQsVqB/RL7hjULJYfC3fC0uaouwwJ82fJr0EvfH6AuXD2cIsiej
         k3rNkfjzqjXuf1MrCqBgUnpfJPEhiH1d0Eb3yCvF/puoWtH0J2jQzxvrUEeTo7eOabjg
         HUDQ==
X-Forwarded-Encrypted: i=1; AL+hErH94mt33/fevsB+ajFzPZ4wTl+ermAEGty/XpXXo+PvXXvIZOocIzdIe4uddJsWvlvRiC1rkiBpQMcIKOwz@vger.kernel.org
X-Gm-Message-State: AB4q+uEdCWejaOrJykPTkmdWIjQl+/cnktLH3ZVnf3hQKJ+XHbmeo2T0
	ceHQd0C+UaLdpg40SqeBabNmEp8nAKtKTdbqm9SuaV0L9FYuAUxxyDxue9eNCc1hmRM=
X-Gm-Gg: AZFdTZfpFS0ySuKO6UeaBu2pM9R0DdCpjdw6Uhpp73VFmlF2HOEtnuJfAWl/Xa382sD
	az6AXNd8GQx3522k83IF2ByzI2p3Qm917ggHDKjWweqZMoqUXY/tFWO9mLv4TW+k4slIfKE5OGo
	JfCyNO3pMTepy1LJMmzMXyZwDUNdpgfpV/RR9uq7WfTFFSq/vjvAMqa5FQwUp+o2TGeD+D+Cfxd
	5xEUBePOnxt3qGgQYeeaw7q+WyuTYyjfRhSvFHx5c0hTV3rRi8s42GYbB4/n6gaXiwsYkMY5YNn
	WmY52kJwtTH6JCyM4ndorBq9lJH+hBlphBnqVGi12eqIqd+aiIdPXK3vu6th1C6I6IrksdB3hW2
	Xj8hpMPUBA8HpXVAydYw3OpQAZUlzZlSeBg3KbNKrY2SdxIFgHiGlkRC32SSEm2y94MwfFIAdYa
	GLFystTlh54lNBzPOXiW8GaKR6UxeE0l9w4oCIJhmgutZ5dmYUJMu0F9lvsGbaqBbEq2VvORqCm
	416uGYU8wwqgQFRA3wj5VWGkO5kv/6YXIwci4m9qf5FjLaPNj13c8s4lTJSIgY4PYl49/cKpdJC
	SA4g6f/ZQ2oj29U/YHaP9Fqpy5oTIPCOX05hHARFpqkHNyCE6D0BSWjd4Ay+h/M+HhC/iZ1smMT
	ZQAo12NwyYnjMXnS0gcMH+TkgfPDFkuos423uF/IwmSL2nVYX
X-Received: by 2002:a05:620a:2947:b0:94a:7665:6ea3 with SMTP id af79cd13be357-94f12aa89a4mr161271885a.48.1797497106732;
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63e14sm376234085a.13.2026.12.17.00.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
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
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before
 mapping the PMD in UFFDIO_MOVE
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
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:45:05 -0500
Message-Id: <179749710507.2329398.4667158629337819311.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
> 
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.
> 
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
> 
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
