Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133283;
	b=EwNVUO75mivsVvrHCPIt8hGg0U1V8jBVqTLda6YpMbF+hX5daXIYh5E7JuGzLch6z3ws
	 eqqVBTwls89yPJtDwmpcS3hzRLiK05xlTmczMZOXnEXNmFHFy/1a7bMfNU54oQqKitLka
	 uEQLVgiEVl7SoyA+rRNcFmg+BOB6Uy6TvC5V/xkfVat9q4ZLrw8snGbL/Kfiw0f5iGmoV
	 I7ttqBzs0Nimq0LITHCJz1FPVPL/xe67fN29i6hNm32ukvkVw1vBy0J/uD/jVz2ipZWLY
	 Eh6jUWN1HB4a0SkzzB1rlLAZ9Q8R6J1CRR/fT4uDPnnR32c6LHR+rQpIHQ5CCgAd/VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
	b=KFRnu3MboFAd6iOUaH1lJ0jtgDS+C+X1K1V1lpIJMJxM176Vt1y6RygL4hesRi1qNayR
	 sYsbaxrfE6+1nP5p36qInURUonkt2A3Zf9THoVOlTdROeuEKZV5cyR6Jzr1T9LWnJFQFU
	 gWPaLCTYIrhGInzdxKyZ0GPEKoWsBuER9raEL4BMgDDAIJrZvMbyCPc+J0q/6xQdtjVuZ
	 34y+d2TNhm3CV3ylngKL/fWulLPaOF5I3/hUYaGZsVdq3HOWHZNIKhFPROihAe5sLxng9
	 9VKnVwCSy94jIdqa5bmErSsBbjkGH8XJj0U7Qt1+aJ+mxH47whutPMhbFexkWuvPDZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="TqNjC6/s";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E083F606A327
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 13:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E083F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TqNjC6/s
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495f083657so1256419685a.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 05:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133282; x=1796738082; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
        b=TqNjC6/sCwk/fdihcUL7tbncrX/Xn5hcCphC2g7V5yVKii6ZDxC+aXd5onwnDDLSpS
         yEwnN56n0gCw+xzzIB4RnderwY+631myHPZDFy3wh83qP1LESSXqDcvhhXQ4xnwn2T63
         upmUN7zWhZQqJhiLt/JxjHuyUbMoM/FLlWBulTC3VBduJbneh3d1qyM+w/hXAP7e23UU
         /aucHaQSwFW2r/K1zM9VF7FhfxSJH52wmB7fA8/oT5pIw1CZ7HWIKI7CF6SKScs+oUq4
         Mldxlf9iYUgmV5ri+kzeg+5xb9N86o2uHgeNArQe/zqQcOADXFznoXSelj6/6yxrl5f5
         /tUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133282; x=1796738082;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
        b=hBWf4Ky+yre5Ym4qrQjeEleTus5y/e7B7AHE9+cFgb5y1aXe/OQsuHChiH1cMTaBmD
         vCMxq2NonvmOIXj+GcpbP+C/vMTuk0Zww0zuPL8KjuJtfE9rczNds6kjsuvMQRUQu/7Y
         p0SxZEMxfVUUNrOKt8hfh8Lipopl7MnO1yuTAoV47Qb5wc5KmJz5uFMKPHb5Qht1/XA3
         IT4vG1FpxU0W0mbVdeSWarT9T4V0HvRUL29w54V5TL/OSxdC0iR+Qv8i6BFlS3RRYb8N
         TC1iPLas1IYaU/cfLi5dgVYSg5FzpUSyu2eKV4VfCQYYtNcandpCWZbdRkVxLZ/CUbxV
         fX1g==
X-Forwarded-Encrypted: i=1; AL+hErHgyBAjEQrPRh6yE4FY1mSCEps4HraeGl+GbRrtzFO/xDUM4/qlehwBT8fmkpKOD/07nRXOBUCvbPUveqx3@vger.kernel.org
X-Gm-Message-State: APuU4Z+jDKKehGBHHPbvLu6D3KHFnA9Hl4PBAokXYc0Iirq/Nq3q0d40
	GSsr2n/DJtm9QlgQHc9Y84rsLRTYAIc4RLTRVZeBFY8Y5gKQl7/2qJfy+WATzJECJH8=
X-Gm-Gg: AZFdTZfagWC+b3sgPId3589EgCbYqKQ0fkdsAUYZVY95Y3wAo+eqGEW0bEaBU5ReHYY
	FT/0vKYrn097XHEga8hc6X1/SizW/RBRXcvnCeZwXxP87e95DnPR616KsbLj9euSP8ynezfzMJF
	1ysp9X8q5/RJTZ/ONR6S3YBcqwA7SXhwYu0mnsLEXdGQ70xKV/Lw6D/fjT1PYfeYPQeMzXTWfh4
	yt/+KfkijeRb3ruUbv7H7IPQKflPIm/rOFE6rPUTp4SyDH6wuS+A7v5xze5/1ALAYFWlVl2Yh3m
	iPweVrTakSIhO2mH7r1SoZTCcbYD+HC6mwy7pmMLZG0EgL+70glCd6UsZVv1CFjaPHDbhZcinfu
	YqnuBoe3QzLJPii3GfLDx6QhaDNOxj3U3JQQa+OR388pxAizFlM+a0mNtdSJwIs6kEmYjcXVgcr
	j1Sfjmrf6yDhOInOQbmv/kckdAP7Uo3vT0RI2MVvXME13wIruBy3h7SlugsS0wgO5y+Q+onZEU2
	WXYBViPcAki+znNS8LVDilD6BaSbV1c6iO9GZJ/4XidiZTNW8k9qVgZnydQ2QiQR2EpoC3AC3Vk
	7VRMobB0ZnH0WsSXtGQNYxEJ0gD/Nt6BBwP7MwhnxN3YIflqC3yIcoJLT1OVPlwmxr7lARPqEzV
	0hBVpGL8=
X-Received: by 2002:a05:620a:4591:b0:93e:5060:f929 with SMTP id af79cd13be357-949ba9b64d9mr6709455385a.19.1796133281824;
        Tue, 01 Dec 2026 05:54:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4219c4sm2840947585a.41.2026.12.01.05.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:54:41 -0800 (PST)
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
Subject: Re: [PATCH 20/32] mm/migrate_device: don't collect secretmem pages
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
In-Reply-To: <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:54:39 -0500
Message-Id: <179613327963.412063.14270849401121185844.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> secretmem folios are removed from the directmap. GUP refuses secretmem
> VMAs for that reason, but migrate_vma_setup() hands out secretmem folios
> to drivers.
> 
> Consequently, drivers that are not aware of this might access these
> folios through the directmap, resulting in a kernel page fault. For
> example, test_hmm copies the folio content using copy_highpage(), and
> nouveau and amdkfd use dma_map_page(), where swiotlb bounce buffering
> reads the folio through the directmap.
> 
> Note that migrate_vma_pages() refuses to migrate file folios to device
> memory, but only after the driver already copied the folio content.
> 
> Let's fix it by not collecting secretmem folios in migrate_vma_setup(),
> just like GUP refuses them.
> 
> This has low urgency, as it requires a driver to migrate secretmem to
> device memory.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

tested with test_hmm.c and produced an Oops - enoent after the fix

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

