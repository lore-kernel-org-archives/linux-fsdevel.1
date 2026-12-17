Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484152;
	b=jyadB6q/cBkYZYyh3JgNFtjsxgWGhVb+766xX0ckXlI5WesSdwrpf1GQ82TpB1CB+7kH
	 pQgaj1sbI4WtjLngMSYUj7vccBSM/T/YcHSJFTOC/YFbMuPfMNQB3O+k3xewGj7YXqcnq
	 PCKqSsYYPUSm4aFjADPmiXJHyZXd1tdhJJuEPpqqk6i+wG8L1qEwssL5O7NbXPudmJpLC
	 pc0Oq797h+2hpO0muC1pSMpoubY1QkjQ5HzN5lMhJNKYyAfIb0XgBpW108B4aUpyKdx4a
	 7MrzSWis5BVQ194DVXswYRjdlLl0/HwMOfRCfLUle8nXFv+wvWHIipDkZ5uELDljYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
	b=DylpRR+WI/h5SRaSwHdO9sHgf6J2ZZe1XUGBJUeQgd2W7cj3fMCFcazVDAuDWN6qmuHy
	 4Rh+W3bGoTgGkNWDLD2k7NpXI4LnneKbLxUM6r8KJQbDgFP8vSeRnBF3EKMOH2oyG5xMn
	 AZRREEQhsqv4spsMBPapY+egxXNcvGjRdJn8c4KE0PYk5Ta5sD/sqZwtYWYcc8xhi4/cr
	 TQQZaH70AbJ+vUPytCrIAlFUSdCpZfBkqIcwFb6epHZLgymXJC4QIEfLDWw1ZvvwqDMdx
	 mdoz3kMjEfEfj+pJjiL2tbLY94oQTHhmaC3Z4/dX+i5hrFnHeel+TaSBPGr0m6K3vfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jvzEiYz6;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E72E606A320
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E72E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jvzEiYz6
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c649bfee7so28803785a.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484150; x=1798088950; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=jvzEiYz6WxuQFOWQ6DQVWKy4gSrCtOfMGQiORN8FZ/6faochwmy2BMh/GqPwjlcISE
         HPIOu+K4PO7CRhxVuRxAtQPFwaXEJVscz6pXWkFuQtJct4EoikT1Rn9FnJFkvz2iIYT8
         jo5IAD11VfZrN1QADhiWftpj09Tl0PzVuXKzxYaK1CCps3yQ2Syre1QIxOxR+PExL5kw
         mD3iguu2skWpfuji1t9SlSU0PvdCk+/3saQIlL6IHffgQ6AoGH/L8vWPnNYWZA+GvBXW
         0QjhcsQCy7n5/0ddURWN1frcKdM+c+GpSve8PNoR/+7osyhvFFRwaTI9xcW5uxK/eA5u
         keUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484150; x=1798088950;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=YMjB49GOqBlKA2mgntkr2E3lVBXu0b91iDoGS3ERvoUWziu0dbnbY/UbicqlyCaEvm
         Xt2PYCX5p6+zuMJQZtWlt4diyknNpiJ8X3zacW06dd9HvwVqQswg+/el+QcRq8NXtbmi
         7pWi4cOQtN6qSnPDMg6VrrbJJLdmmwS+bhyMYoduinszKBe0Kwp3c9Gbm4He3geYZR0l
         DaouDtGWgkSvvIrjenEV/lWAGex6OmE55Bwe/KcrbvDWO0MOtdlZoCPCO/9JEAbYmjex
         L4MCDAuz0Eo1BgOKZ2M9TEPZ4tCF977tK7UTjs1FbepJg2Ju5ys/XsH5+5O+sWrnVAMR
         XMkg==
X-Forwarded-Encrypted: i=1; AL+hErFLTwz0VV6S9B2hUaVO9dA8sMEeHTxSYAwFzkoIs4hJlJjk+zxvHbGR6QxQY+Q7WJBAGjSnxxcKa7sX2Nxq@vger.kernel.org
X-Gm-Message-State: AB4q+uGwSkv8e3S4xzL4W3jC2FysLT8L5BGTtP9You3DK5VgVcbvYsS1
	vRzWXLPPG7KQu4XEVMENTqpUQmV8Go+0XBAcAm41DiYkU58rQj8RxEKpTaKlcxNNFi8=
X-Gm-Gg: AZFdTZeSi2m65lkcTfZ7yHyBwG443WHk41kdDlUcpKhtGZSWZhExgEmngvbUqFOS328
	LzuBiZb4Vx7IhXCwOpephvvETdSNupd1RBvRjtL3lNaCe4NWaQ0TQHgHBQanGLqyUAScT7ZGOGO
	mR1OB68axyasKxsrstHAaasi+RGbnYDc4/ZpZkhfIehzDiJBwnjunUKMAwTU//jOIECdXFiB5s1
	BtZMa8ds2CCBwx/Ii+PIeaeKuc7r0ExiHkIkbF/8fDtV6d2aWD8ao9+h+7f8zJ59fKraWJiQoY5
	THzTGlUMywog2lcntszLPTKjp+kb6uxj2OGiY8cVyyrhIjTAY+2Jd3jOYQ9BLYkB9yzK0urPJQk
	aXrrswXJYo/1b91Kjg+/bxBiaDP9v5eUrpkS1qENBF2bOgGFaUUzKtVIPYmFBHZpV+dBGS5As+f
	/Ft7VNCRgMFQxliMcRuqXt8PA5kSv+2Tv4j68t0/3l6x0UG8wnLhaDPh+5tuGN22ZA3R15GiBXb
	ImfQdRwQToJUimP4CFJ5jrWZzJ2ie3qruvG0uIl6aE1+K3ettrKyVgfWLEvhoz532bSybWI7wNK
	EGhTa8DskN/dh38+QZYDYHT3CfkXUXvLGxKJySXpgpL4XivMJyKGH45m1e9x2hfCijFHfyxALdL
	8TY6IEJbOT+0dVLIwOXjY4djk18g=
X-Received: by 2002:a05:620a:2308:20b0:949:6193:acc2 with SMTP id af79cd13be357-94f129afadcmr71206685a.69.1797484150264;
        Wed, 16 Dec 2026 21:09:10 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f5a6ac2sm335844985a.42.2026.12.16.21.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:09:09 -0800 (PST)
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
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:09:08 -0500
Message-Id: <179748414845.2329398.6883312153432095563.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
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

reproduced and validated the fix, though there are pieces of the zap
code here i'm unfamiliar with so will circle back around with an R-b
later.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
