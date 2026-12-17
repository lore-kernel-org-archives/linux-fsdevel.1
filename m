Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495945;
	b=hom0+Tm1XDFrcv6jEbKO8OCjfIy5LrMJ0leDNQBGSBca2vBxoyNGGOQKGKpu3m2MfTaf
	 vzUMmPPzMOwTqVVmfzAVv3OuqnedpG1a3xZbjurQIcPXeczDzcA2uH0Q+CBdHBZaXVNya
	 5oilmQxh2b+OPgItIt/0WSCU3P2PfmyWLhzxpXO/IGx/tuw43ozaRJH2H3CUviZfszJSw
	 +I5WFYhj+7rGqhkLXqEcLVu4+ejHlvw6aeCJOgMN12Y4DoHUEK0OrqgSBbQ9pNvIG+NEv
	 4o+HYV2cI+/vDTqjwWELeu1P2vdEbFeOt/BzQN46bmbYl5PcX3kRCNHp0IhzKG7ulsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
	b=UPcgfKdoLhPlcuF5U9kqzxiy+KjjhMXtJCw/MnY5SMDT4JKdpyFEtNiycW29R8Ih+NHd
	 FrdX5UbhLbqPHELQVtNmmhivTo9gjkqTnhXakQHvKgxRkA0RyHhJz4H+X4usiZ27QdzkC
	 vSaI/ylYoTL+QRnQ4jcETc6896f7w/kXvx+mNJXzG/VEA4KJ217IAS0yXeUGesmB6P83l
	 7HKV/Jo8iVLnrBUZjxvOWXbUncvazwu+3b8jr1qGHFbXdzOycazIvga3ki6LbLUI91MLe
	 buT9iN6auJWw30hlZ91KzpOjaVwDlmMQmgUWMflVM6CufcFC60ga3p1xnqSgraItmKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Jr4Pta7k;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD7E606A32D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 08:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Jr4Pta7k
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f3c616c84so46109785a.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 00:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797495944; x=1798100744; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=Jr4Pta7kOq3q+Qi6OMDbux9+5qUCOwXRfjC1OojNu5eF2iQyuAGDNbAzsgAJsNKrh7
         qbYqyU2K5VcBtGNinyAyLD2xA/Cu++DAQ9KUrj0ElNXfJx93+xtdv3EIMELokciz7T9N
         H9igV+Z972Z2px/C/UvYAlYKCHuHQLHstErgVy67KuofETpAv8s+vxewMvNk2Fi/cZeh
         1m+K38WQAC9bfPxcj2fXOasJtozzTQk0G81Kjw6zZaSX9jA76BppoPcJVsXoWu6Qt4Dy
         8Eyr4C5MYeqWH2yjYxNbltRXdORCWamubYMmYmDCZZYh9dbhBSymeivJdo5m/ucD59MM
         Sozg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495944; x=1798100744;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=PFdr0HuJyDIjMW/FhEEVQ4eE9SfNLVe5NlXY6QJ91VMujUs9RKiCW4NK9GjpAlX5pN
         ETPKQxGsmsNqMH/mheELfPeUOpqtyRMxXrG5e5V0po5FLdfLK67uXs9H7s+GNqXKWMI8
         0Oyod/fORQXG7NxUYK9hr1zrpIDORMN9omr8dFwU9s2lr3pfhLtk+0wXJ/UEcftn6wXa
         MwEfkK7Y90/7Z7pZxA49yEZioqmXgIRLIyCqDtgPrP3GuUejDLdoRm1vh9yFefhRud3D
         xDPclWXZIOxqo9GvCxixBR6tlYgcdCrVz96dgoxr5Qd2WsrhsfrPHw30/CPmOnqOPSdx
         F1Qw==
X-Forwarded-Encrypted: i=1; AL+hErGX4KxgE/V4/LySLqGELCVi1RzjEkFup6cMLlSZkWorU3emCX6+/vqFAy4yBe12nJv1N9YB+E6BD7LoX6FN@vger.kernel.org
X-Gm-Message-State: AB4q+uG9U9gncxSWJIzYnZq1pAYd8UP0G7Y+N0pIlOQmlJ9M/IgPM+TM
	4zb8OtfrHaIN88lnx5SIgnhw9+Vfrp4uaBSIKDHd+q6tbNSdMV5OYWjMx3MU7grm5TU=
X-Gm-Gg: AZFdTZdTSNHhhCd1yt9J9nqEgz21yxDPnVQoYfWylmrtyUP7W9Nf3lHJHuZ7K8ROdnZ
	2Si8mYRCeOHgA2K9VovS7RQIwFmoABmL1CVKdURHxQhw/ugdon32DB8nBDFS9/PLN1b5XIzew/g
	qZCCsXJYpn6uhks2hCeVXY5c7gp7f3yaUCzbGA1l1gkBmqSjHHNTK8OQdFroCCC4BNio4jSwAvZ
	V24GtkQk+6SKiojzTl1Fp6TvqMG/AlHYpYn2smbNhj2GFiyN0MlwbJ03t8PHzRHSIgmsrZXAQjm
	DwigtuR5PbCF5uKj730H73qEq+mWY3n2zGZ+rXqeh+hw0m7Qfgsid1wOuGnDb7hs+vj8MWlmxns
	6cjSD0AvAvBKctVvH5/DeUmEtQ868s9nHrvh532bhTb2zOWU/e3B0/duL9CoZSzLypYwnOp0So+
	Vtlmd39g21+nXWP7wgaQX/q85H/XQfZ25IxpwaMCgY+FE1DHX8eiX2kQ3V7N+rhFIjo8IioAe63
	6/sdEhqyU2dVwZb4IzZr4Epv6/c15u/zIWUkoXyf0tcCwHHPz+W0EenxqkvtUmJiymCPaX3HNQ5
	LxXXfQv+NGBQ97wGfnc6tSoOYvSvamZraESVwUuBX5klgiqDU4bbJAiHbY9MV8OmnU5jdx/qDuI
	g2r2R7JZVGn0iI2mWM0lqROCCLr4=
X-Received: by 2002:a05:620a:2a10:b0:949:bbc8:4965 with SMTP id af79cd13be357-94f12b9f026mr167972185a.60.1797495943765;
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e04070bb8sm250936185a.19.2026.12.17.00.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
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
Subject: Re: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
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
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:25:42 -0500
Message-Id: <179749594212.2329398.15834224923485483660.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> GUP-fast must not grab secretmem folios, as they do not have a direct map.
> Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
> NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
> folio without a mapping as not being secretmem, assuming that secretmem
> folios always have a mapping.
> 
> However, truncation clears folio->mapping while GUP-fast might already
> hold a folio reference, and secretmem only restores the direct map
> afterwards, in ->free_folio(). Consequently, GUP-fast can return a
> secretmem page that is not in the direct map, and the kernel can oops
> when accessing it. This only triggers if IPIs during TLB flush do not sync
> with GUP-fast.
> 
> Let's fix it by detecting concurrent unmapping+truncation by looking at
> the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
> and fall back to the slow path.
> 
> This has low urgency, as the race window is tiny. Still CC stable, as
> unprivileged users can trigger it and it is easy to backport.
> 
> Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced and validated, otherwise seems reasonable even if it's
kind of a wart.  Makes me wonder if there are similar issues with
secretmem elsewhere making this assumption.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
