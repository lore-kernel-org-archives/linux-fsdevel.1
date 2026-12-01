Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133362;
	b=gP4ui1ZI8AAm3FONiJ8zRNJ2eio+HNAeKXxJ1oJ6+f7EOnDCKaA0ybYKVLpgU9kdZKIe
	 FNeEESa3DTyyb8sFhVUEQCDaQwSWTwyXF5uV3yzmYXk7PBKzIYxDjqdm0P/roQGmi1cNq
	 31P//RMG4uzx2GCyx3PjoNZIAFzBMrHabgPGgQZG4yNhPsezZgne6xXfTqHvBIdjj/CaQ
	 XywPoYW+HoI/RPzfyyyWQA6yrr2nyK1DOp138lttiHemtdiwuBgaElsimx2TxNcc3M/LH
	 E0983V1JBV8rnzp3ny9f6ztpMaMipVhA7eh3T2Tf12F+XKYkB4ZvC6k1EoJD+p9zKdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
	b=rtEA2fY64KBPwzJ05doOcMoi5AI8gb71stXZdtm3Xo6m7OFVVO1Nk/jRrVpCyOGTrY3g
	 3+yUuVP7YGtwgKU6t4a1mEWZSInNfopIoFBOoEo+V75pn/dpPqD+PwjIpA3lw+cVOdIKD
	 5/CeL7Ya1ZEs0hifljbXJvWyLs5u8DKnHGht3N6oii0GnPyNULWI+Qh6VL7gp+ahAqOwf
	 kUhS+DbAY5lcHvTd4ppzJbWrtfNCJ4P/2atfnROHmlGQK8RvMEuvx6jDhOTPpfErLoVvZ
	 lWsyi0Ug+rjHYfVNddVgjxmdJ7PnBzUoWamtxyed/xi5Aa4GmHTUZk/HcDeegi/bBbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=alOagc1T;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D3F606A320
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 13:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0D3F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=alOagc1T
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-920fed989b2so110593006d6.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 05:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133360; x=1796738160; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=alOagc1TzGV4ifiuHTgWFTei7bVj/y3ry9mjaQ4EPw0oNC5Lu/saapESRs5usSDqri
         Z1ApqoUqyksuvyIw+k4vL2yIzqI8wg14zkHfMdv1axBNCIIvYpG0Pi0no1KhggE8YV2y
         ZFpG59k84GP6tmjVNs2erFK5ZLoz8WiKm9aaS+LZe91zaJZhKqEKdZVa+61Qe6l9oNkD
         GnqPgkIXlThY83majbTZlQq0FMTm+2RcwoK3WRrNs3FCLxWdPL50AkDqECZfGlvDcNPs
         bIkh/uGII4hSt5Fm1ndMjniLIgsX5ldvIGIz0YWKgg8IVskvwpicHft87V+MhFG6a5U4
         Yt3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133361; x=1796738161;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=eo6l8vZUknQI/Jy+LcQwsGrNzi8m3H4BmB2H2SJNQtJWG6M/7lFN0Zi2TJXxxDehRL
         FMMJMhj/dV/2vLIrETIzJgdrXHxE6Clx24pT4Fz6WmNwMBgfp2iqvoNDtZFy0NDMVQ4e
         djCBXt10WQn7Oqq/xAC/KKLNM964agRX0Zhhwo4/Pmwy9BC1iG1EpOcIMjXoiIMB7pwA
         LsIQ4H2Q2t+iwahXTVFUVoCwh26Or4mRf/YrQUXcegNOoqZSap11Ru9xrGYyp5RHXzBk
         sdf3nOyUN/g5hKtVFS1SKORzLpBGUE75c41evXRmmDi2aPgUbLOvFaLc6rx8IT7j26j1
         tUNw==
X-Forwarded-Encrypted: i=1; AL+hErGArOR6GFJhybeVrtY7oN3eIGsykaE5016oyaoGEGBQ8f4yo19DD3HNp9Wujv/APwE/30r7R0zZgh+4okFr@vger.kernel.org
X-Gm-Message-State: APuU4Z8LBlVvXPI44iwdMM4T7D8xIQehAkZC2q5D2fUs1fpIddD7JFga
	R5YxEJ13T74X961SCFUjBgWiQw4YbA8w04Xa+vZZ2071ar0F9q8uvL2bsaGLE/Zp8a0=
X-Gm-Gg: AZFdTZdebtAuUPnBy/qGwmrdSgKLDz80TjUpqjUZ6FPNYBrJ2jwtwnbCXMwYjFiALbi
	R2TZLExqWSFG24CvCAOwaXPb1oTJ+gjl0KdqQZ5CtDj6A3aif/ZKlYaAiWBz/aX4QqdwOzMjc16
	pqsGZdY8v2T0mOg6k4EG8ZGJ577XZwBlM//x5/CfbnTFeWrG2OozFQxgKE+dh3lci+1t+rn6Nup
	cPlh8zSv02X4gNGt1JK9wGEkwQVkMRy2EmZsEsvDolMU1ZIOAP7EGlI+zZ1Py3PMFALoAYAn6p5
	JyMlNC/NJ6b3JRYRAcKSeHUtJZ8IJ0Cch5EnSMtdllQJKenAnKwrWvtCmQW25FLcr4501FiH5wZ
	24pAHnuzd2EA7qd6/PqiEKLZ8H9zCiu75vgCDm7Sao9Jyn7QRNVyXrPCuq9R9NOdXQzkSIBqnS4
	VP8HlmGE//BPeqBoog05y3tBhfp43g0GtdUjJAlhTr9auniKo9fg4vtLWS0194oSoIHjq6jCwkA
	SV4uel2mPD1ZGoI7o3T2olNTLOBfoY9AjxfQ4AW3GEO9FmxNZoTgXogD/qaEWe4+AfVxN6g4LuQ
	SWAkkNVWKa3Aa3bhUlYnxJ75aD8fY0u31Hh2l1nYmG9WRCPKJQ0xPsduqxOIsHojMbzkr9iUC1b
	YjzGV+rY=
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr711625106d6.50.1796133360461;
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a08552sm321574406d6.34.2026.12.01.05.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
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
Subject: Re: [PATCH 21/32] mm/migrate_device: mark folios leaving device
 memory dirty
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:55:53 -0500
Message-Id: <179613335337.412063.6101109255640231969.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> Device-private page table entries are weird: they are non-present page
> table entries, and the device can write to the memory without the CPU
> noticing or the CPU page tables reflecting it.
> 
> So there is no dirty bit on the PTE we could sync to the folio. And
> usually, nobody cares about the dirty bit for these folios, as these
> folios are not on the LRU. Device-coherent memory has the same problem:
> it is mapped through present PTEs, but the device writes through its own
> page tables and does not set the PTE dirty bit.
> 
> There is one problem, though: when we migrate such a clean folio back
> to system RAM, the new folio will be clean, and will be mapped through
> clean PTEs.
> 
> Consequently, reclaim can discard the data if the folio is lazyfree:
> 
>  (1) MADV_FREE on an ordinary anonymous folio makes the folio lazyfree
>      and clean.
>  (2) We migrate the folio to device memory. The new (device) folio is
>      lazyfree and clean.
>  (3) The device writes to the folio.
>  (4) We migrate the folio back to system RAM. The new folio is still
>      lazyfree, and clean just like the PTE that now maps it.
>  (5) Reclaim discards the folio, and the data the device wrote is lost.
> 
> Similarly, after fork(), a child that shares such a clean folio can call
> MADV_FREE, which does not check a clean folio for other mappings.
> 
> So let's fix it by simply marking folios dirty when migrating them out
> of device memory.
> 
> This has low urgency, as it requires MADV_FREE on memory that is
> migrated to device memory and written by the device.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
> Fixes: f25cbb7a95a2 ("mm: add zone device coherent type memory support")
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

