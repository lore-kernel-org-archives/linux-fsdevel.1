Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484403;
	b=ETSUcCnGoB3KSDigjXwL3Lr8SnEP/hb3ewQD9T9DU1dnJw7Dynry2hHA3HS1pYPg7Z1Q
	 azUVNJRc4W3XGRAJID5bCOs/ONG35TlT5NdaFz5lJYLrIuMPgUnaab6CppzuiCGfqIbU2
	 2apmJwduUjBhgmY4EzD9G30xkheJwKi6aPeKokjpIP85+joDKzin4PtCv+q2bQaN5gDMv
	 9QEcEbYLQC9T5pDo1jEJJXlLc3kRdIHUDK72uIlqkuCsCLKDkSLYoMiDMMyEINZT+P4E6
	 //dmLYMO9535IGNohNaEFnobl/CXGMRRLwOrHLnVCvMTDdcq6QWQZdXq9pMIeaneK7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
	b=dTeJBO+qmJziMamjlZNiIoHwgfKPARKrEjAIcjEBAujKKkAmSZccQfu0HxOqnB88KkDM
	 PC/rqrOoga0TqjXwIoXEWc7xzI765W5sCRdx30qe8MYHbjXMqR0rWrsqx53w14n635fZx
	 +/fovif0XfSfsUCC5p8ciUL8FPv6FDypZ0owkmxwxcICooTGRntj5SqBT2uA73KDuXGU+
	 H3p0hiIJeYTIKcDzHIko99rzzEmfwaNSNT4V0+9XWdEgFe4H2w7PtO+OZxxKCCp0wU2ha
	 5Gg0DqtZZQqFiNtGJ8uuRg7suj7AZa2BjW/02zfleKeOJKw/rhMqh4QL/3fVu1XwAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="UgBPG/4H";
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717A1606A321
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 717A1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=UgBPG/4H
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55eb0cae896so4043141cf.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484402; x=1798089202; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
        b=UgBPG/4HKMB62smoHQloP2lOwQpIMPo+OFFCeAUR7p7h6JJDPj/AlDRjD5pGI7xisQ
         bkDaud7V5HGLrKYcAuAUU2ByHXoAtNAbvtv9gIFgDGymmm/g4q4mZNNQZQYp4kK3knN+
         rJl5Y9Cgv1FE9vjdwprjEysE4nGGrnSRCZOkOaPlgiz3Nh38bxyb1KMl3So9THD+u3VP
         kbOdCiPSp3hFtRmHmSOyuvnmqlO06bNB4Lf0diKfYoAQcUaB8RWDiTCCItkfp6rNUT0z
         ifgXWrPg4sajxVAO/xBII8ATAOL6pCZtBH/vRS6SH7HwMd3nYyhbiSGm1L8QxzO/Y3+d
         K0nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484402; x=1798089202;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
        b=xVtqzu9BeNTExbWTyLJX1ZVgeUQRrcLADH0UDEUUEQGJAf86yBNXf4yYIiTGDaCiE/
         0tdQ4pbbyExUMfMpqiophdNKolG1FpVET44AeUiQAgnB3tcLmX+odNqvujqxjVVX8oCa
         9X2jNMcqa92V582ZUyoVVI2N8RSs69nPZQjaxVPuSPFIy1YuEGgVqTZW5ckyqbEE6RWK
         LpWjb8HNjB+Us1f2K7hxT4jcIeXJjW/E22n3l/J6AkEokd3iViBmsE0YYKIPQm3GnqLA
         IuDTqNKNr2aRSHYYSdwtOhILPLjiGx2mdy+k5dRc+2kXfySJpo8thaUoYk+pgu2bDlfd
         4b2g==
X-Forwarded-Encrypted: i=1; AL+hErEMylmAGMHG7aNsISNuRu3fHDTvhfmV8BrQ+w4moQKIDAYxKo8Jy/aOVlK4Ny4QnfT4ZfpMfOOFhyaGUTe+@vger.kernel.org
X-Gm-Message-State: AB4q+uH0dridsaKG8DR0r/LVN5mHPuz5xss9/J+Mx256T8LjtYoRc+Xq
	R7MmkkjipZa2v9UeHX83fBRObl3xVMB5UGYHk/F/O4CxfbUZ2v5KVfnh6BlWiO+mnE8=
X-Gm-Gg: AZFdTZeO1deeyHPgJr3qznrXyPA3+OU40mvV9H7laYkmBJemvJinT8/38xh6j86gTks
	NmVdRPoBQ59Asx4J3xZNFq6s/iTlRn4ivauwp0Fl04KA0xYUa2rsTzqpS3yvmgQbbjU4mLqzA+L
	uzmouScqukgpkghd/naHmrXeXRxUElSeBmoeeWDR/w58d4eHx7R10U4jrt5YiTeSnft8Vv/9jsl
	TudMojJaWOb2tImh80wIBEDRl0cwetS6yboIPDfkkviLgMMj4ZGu/+uBtidqQOXKacMaKLnvGc8
	pwGmVSaReDJoHJ2H1I2LYhoKQf9iNOIvmreq/orq7aEyV7uRpXA5agrnFsibpj6YuJMgfn39gE/
	AhERM6NKmcDSXP6zOoJ5EVBe5pF8tcaTYheGHO+O2ScaWIyo39j81u/z03t9axogBmYpXwMTM3w
	WyrghVknGB4vLZ/xgLGWEt9D9VstEe0vbZLImX1H2VV+Qs5CL1SRxcMXt+AWS0yUJgd5iZkEZnM
	6NeMIWqdhK1IkESkzJbyEIXQH1yWYp99zhKgfHVq2OE+veg9a/26YE5G4kUkQcYKG+cMtHp5XM6
	1UDa+f68xHnoNMjI3ID5L+z422b90feXeAO24fAEq0XrZdEMhsjRfWP3F98EtaK1/PsB5O7aoLf
	/vwrYzDgroeOw60KhqdFAaNzvYHoJFHAVepvMtQwnXflnrOA0
X-Received: by 2002:a05:622a:1a95:b0:560:2999:ed49 with SMTP id d75a77b69052e-56050acb4b7mr8490871cf.38.1797484402437;
        Wed, 16 Dec 2026 21:13:22 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244fc4d319sm10673036d6.37.2026.12.16.21.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:13:22 -0800 (PST)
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
Subject: Re: [PATCH 27/28] mm/migrate: reject move_pages() of more than
 INT_MAX pages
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:13:20 -0500
Message-Id: <179748440089.2329398.10969677620995808648.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> move_pages(2) accepts nr_pages as unsigned long, but do_pages_move() uses
> int for the page indices and for the number of non-migrated pages.
> 
> However, we never check nr_pages. Consequently, with nr_pages > INT_MAX,
> move_pages(2) can return bogus values without updating the status array.
> 
> As we only access user memory through get_user() and put_user(), this
> only causes trouble for the caller.
> 
> Let's fix it by failing with -E2BIG for nr_pages > INT_MAX when moving
> pages, as documented in the man page.
> 
> This has low urgency, as it requires an absurd nr_pages. No need to CC
> stable.
> 
> Fixes: a49bd4d71637 ("mm, numa: rework do_pages_move")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
