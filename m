Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483717;
	b=RI6cJMVDm7YGl5l+xpEG5mitKrCD+QBIJfaeKkz4UaeR4ovLnmY83rGXHl8jDp0t0TnL
	 1OXcWdiMKCYEN7bNyc1H3ujrqeNjTsi4t1kulydxfGYySqIidufLdwRt5Lp8ycfbvo/+X
	 qH+nHE3XF6r/yjKjZhV2jlTemZODwdIuHG382nqXe3zLqfcbHC3QBcIq9lBC7KlSL2rQP
	 YcjDe/ClgMk3aqrEAIhqvtR7pTxHAvDdFTPrw0sffsZeJvxjd+XuDDDGfYhZiDwINO0x5
	 7LhkBq3oHlQgFldih3eeBXClF9zOFpdp9jGsEFqBivrJnqETx+2lq9vmBANbZqJn4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
	b=CWuyUs68DUPx4Yb8SFA/syO8CMJMOzhSS8VcuoO5wpsYCc38LQZtMKMk8W3zUnDL+e0q
	 97Smnqs9tMJuWW6Z7zx7O5+HLH1I0inbRdoVMyuWjENh0c+iAsNQBVmuAjdG6Qfp3Qy+/
	 UgGQ9nPkp1nrLu1ZDt7SYW+yH6fPCeq4wRM2sD39kNGx9NstfXipNCVTZc6i6T40FXjw9
	 NCKlO4RUI1jKnjWcOuuF4frTPlfhxZR8aRTuJgycT4ADTdWhPkvInLWUsMCpwhwfOXE/i
	 zvMHocvhsjQtZ634nCLmKEDdUAh1R7kNO/1JaPWY0gmMnTIHL35AVuhPF6d24OXSCPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=f0elHlR5;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D972606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D972606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=f0elHlR5
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5365d26ccbdso4814041cf.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483716; x=1798088516; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
        b=f0elHlR5GVpP2Sv8WgenVFf7RfXxBKqPSJsMIJAbrwzoNVYlEpYO1p5u9YYKW9J0XI
         46AyFFDHTPqwKBO1yyK9Lpaag5BEOisPKhQ7KFizcGZRmceOKZ6OuaRwJlc/wcZPymSH
         B1kjS21VRPbJOhGSucxfSPPfHTgY276+8fSz+0gkvscOk80dwauoI9bMzZNBfhvLjWSX
         TT/fHOmUYZ15i82aho0sM3bzCZWm5LiUIa3GHgXyyxxfpDjAflzCzpt8LqW9SGe/C0EV
         udsGkDYJLfEyFYPTDt9FMckVp7os0J3spSOW2Y5S4SfWW3XHwd4+BfbmcJJ+A7Mc7B6A
         YvMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483716; x=1798088516;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
        b=SqBZMfDd4+uYqSHwkkkPmj3V2Trh/c2hOPwO4F1tNYNtweu9lXoPtfjn3KLQa6aa3L
         xTghLlL0MBLvN9SHO5OQyse3YTsahRrJzoH0arSoCAjA7bFJRLDq6FkwzlRn+GfgiY6w
         I+dE5E/sJsji2/sHUGgJNs52Buiibff6mU6HbsDjl6QsO9gGJRSL9LzHKhyGPvi1mrwc
         82NYs9f3pSwcVAMTzNt38uLjxtXtd5lfIgeWEXZOWAQEQf2kbmPZK18Gvv6mpO2vNKnG
         ZwKVlAHLxY1tcNBMP344Jr+xQ8tBWt00eOySIoC0NzFPUyqpQqJIIlbLigg6LL4kQ7PH
         GV9A==
X-Forwarded-Encrypted: i=1; AL+hErH02kOdNAOG+4I8Cw7+KF5ta/vHuT9g7MNX+ikH+FIB+0WlklnCBOEL+1Q5zaY8MspU7LMNAHKE8sUd+NPL@vger.kernel.org
X-Gm-Message-State: AB4q+uFQtWGAF9V54d+eQbWzjwWMtm+seAjYIhsT3LpWGjZcaP9uIrG/
	RC1vEOK5yGbrPmP4dZqTpj96jehAU8CGlAwy8azGywTIzlGWhx81rqwjlAHMN9gc7Lk=
X-Gm-Gg: AZFdTZf2e+cYWy8ARtJn4+QgvQcm1khCRjhdD50ctc730vrkw7+FtZZfZsB0m2oxlDZ
	KT9QFRwK0Ntx81rPciKvryZ+sz5jpVJeDPzXY71Xf4le4OaJawVZ5yMIDd7ngp5zwt17OISE6LJ
	+5aBaeI9g2UDwr6B+kDoplH+nBR7YiUcpC2VUnW2y++PkOB9QLMQUG+Of2Ga/uut5pIk1le/EzJ
	Vl6gpI4cRnMKppJjY4YgsJQXJK6G4SjXPS3T/2T5PyVuKZlVJ/4/yXZtwDbBhkqYh+dHKLwXav0
	7IZFak7C4n5sLmNTYYdzZms/oX12/MJKsppjouD4Qup3al6mWmmz3M1uBjnvpVXRofrew/+Nd6u
	R2+na0tlqJbll4RtebhNkbBzqC36GEUX1WWPV5Zi18WJBCsl2OU7WqwUh4hqvCadSFb+jcYEKat
	yWuNhVx64eK4+GiWKMzcT3frvvlokmRrxkQRDiHujJvwOZk+fzfTIB2be1bQuW6o/S9+JO5isai
	LrHcsVeWmv8F/vTGo+Q1vAmGiFaZGqeqjF63I1WtD18SwRFIalR7B2gsFuYr/ADNsxL3HgW9C/x
	ztD0SgkZjhHLMg5XeVgcILmXVAqA7b8jqcUZTaDHrS8fui802AR3NlybZ/DvvpRhVPeKFGFAw1l
	j9zMad9pd2e9gj5sloPVH+hAw35Y=
X-Received: by 2002:ac8:650d:0:b0:536:691f:b7a7 with SMTP id d75a77b69052e-56050a346aemr7310651cf.29.1797483716171;
        Wed, 16 Dec 2026 21:01:56 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b01f9sm36876321cf.16.2026.12.16.21.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:01:55 -0800 (PST)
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
Subject: Re: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:01:54 -0500
Message-Id: <179748371445.2329398.18221404190271996307.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The page allocator clears the page flags when freeing a page.
> For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
> lowest flag bits when a driver reuses a page.
> 
> Consequently, some flags can survive. Even though ZONE_DEVICE folios
> don't participate in LRU, we can still inherit some flags, for example,
> during migration.
> 
> For example, migration only ever sets PG_swapbacked on the destination
> folio. So if a device folio that was previously an ordinary anonymous folio
> (PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
> swapbacked when migrating it back, and reclaim swaps it out instead
> of dropping it.
> 
> While setting some of these flags on ZONE_DEVICE folios is nonsensical
> and should be cleaned up, let's fix it by just clearing the same flags as
> the page allocator when reusing a page. Note that we have to keep
> PG_reserved set.
> 
> Reproduced with test_hmm by migrating an anonymous page to device
> memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
> device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
> page is swapbacked afterwards.
> 
> This has low urgency, as it only affects device memory. No need to CC
> stable.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced and validated the fix with test_hmm and kpageflags.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
