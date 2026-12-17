Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483833;
	b=NyzYmsXnv74iy5stlwZ/kuxi9CnBmJgSBq8p6a7x1DQoCNwKAnll5jjcc8ZHHECuhjlC
	 EIZhDpRBmeIsKiwJH1HwwfmztaqogdSoaJdI1mVQqphJmjdg4SYr59SrDCTvyY1f9/k7Q
	 kbUgNEnXXn8wNVbTkpKuQ3IKLvG4sqqUAZ1GtorSyF9vgzAsb8iYxMy6u3ADz0etb6WU3
	 BxX53VFWvNkmX74M1OCG7jHYA0IzXJde5N38/SrxlSy+L+wmVbWUOOeUoMxZOcXEK8iQI
	 3CLwKc2ndPyOeoIlxxLoCMQ8xpY46DhMvuEpIWZYPvkI1RP41q9iR8fJHQu5yJb/WXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
	b=qChVLF83a5aps/61P9FwJjzZ5M8/PvU7I8DuRuIfI/pTSnjEXq54JcKFDfuFDp6a5UdO
	 CzUUzPJxcgzQ07gc7qi8w50+3mdPn+rqrv5XTRXyVclgBDcUDvEuJhgqhQ/Yb7EGG2Sk7
	 b1w1DHQfW0sXRpC8yIsgvEx08sjW6huc/ncNgORcqJIfzh9C+sqRuxr0NCwPDP7kMjXmS
	 94ABPXFmWQY8pXX0NUAJ7lbcu1ghVJ/UtKeRcTkOWxIIAMYYTfMFdackFiEjFybk/Jw7h
	 7BsGgBoM26rg9eAbcQ9se1SXk9zNbIjsCOiw+TEfzM8aTynv5+k5ftyclBz+y0ryYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rQawqgTn;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114C1606A321
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114C1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rQawqgTn
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94961ed97bcso49092685a.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483832; x=1798088632; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
        b=rQawqgTnXFpje/agv6O5yqOri2UHfDp2+RpeT5G0S8BMBdiP8rAGuSfyJXKKihVWnW
         PnHvpLmMDf2JIuNY8xJdton3HPNe6BQcg/w4hVekN1W8754FzsPVX7bwnCCPxFMavt8F
         VuQENsaZWrt+iDs7lYq2gjNGXwzjcw5Fq4vlc9d+N5YAPYqVqf/w7MW9iywOAQpQAmZj
         HINj/LMCyeXiuAi+KdijmhSxyPYRafoyS2CiODdWN+a8wTF6hDGioO1vCveeZs0Xssk6
         KBxuBC60jd7hBSRD2UXYyhFyBbkEgryf6UVqKaAhVHiMOSx7M3TLgtR53MuUaLyusx79
         rMAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483832; x=1798088632;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
        b=bwDQ7JiQ4k7OIU2lH0ELnJjAWNm6scuDxGkV7cMTAe4BZvRtURZnv9OsboOyZ4nh7s
         chmS3wZ6D/tM0vXnU/5jMH44yvPCN0FWeXDXPF70s/XtZLOtFfbE6MOH6mpxZVfufHjN
         bQL+Ll13fJuEah4GqG2r9eVhjtXHpzwHk4L3zNbDwey0kPgElwGZR1o/nvO7GFSVvbs/
         frsAa9v5rtWuB5MfjlaK7IuXgu4782WY+gd7mxbUx6/es4vE22HwixRj8urUVFJP4Jmn
         2bAvCxPzWPN16JAUKba8976igcpny0QZ2mJpLVaME8FIMb4AwNvvg2Cgfbo+/oylBOSP
         3feQ==
X-Forwarded-Encrypted: i=1; AL+hErG6bGpGqjnoJUzgua20QAiTJESXctvkacz4i1+myOu+Tpv/2xf8HJobaB4QNKejU0PFlJ84DXZ9xhMYukV1@vger.kernel.org
X-Gm-Message-State: AB4q+uFapLG+3WnFEr1iRWk17H2ihPpaynOjLwHgV4y+AmoKsJSXGiKM
	L9AysyrsV1WBgaHN4X/jsaLUBMFCN59zAsQo8WaF33MLoyWPKneFyQ1JbFp7bXgfoMk=
X-Gm-Gg: AZFdTZflaUBp6zE27Gim90jHSXcvycdFoELHQleKlRYS3m30e//hxTrFeIB1juQQr7Z
	IzFLCvaFnxIOmHX1CQz3Tzm2BuxiMoz5yMWPh/LbZAlUXM2TP1tp9e5/gTWg1Z86GDVwF0D93x3
	itXwAjV9Mzbov/0uOe5OncHmtThbsg+OQ636Dp4VizA4pWkRqKQOGEKacN0C48orGw6VY+JORbV
	0OOG6T6wb6zw9bu/fNzH03uzPWiaEU1uV/75IW0nNtHzmJxsKvTpkqk/vs/hPkGAQzyORnPzNTj
	mollYXPO0aUKeW4XKW1XciIe9O5wuQy4N0NRaLTe6ajqfr2t+f3xpDHuoHNet+V8DaHYIK0y1/X
	ON9CJmzuBnT0y00rI01lQDx31d5qERbNh7Uke6BFrm2LDDcLA9lY+9JztVm5Pp+b6uUWpk5n0XF
	cm6arQUNsuH4Ld4eJOpaqvsEEl6+sYLY8CZhZLGmXtVEnVdX/CzMh2wS8PVx/vhSadSEDGWmEmH
	NYoETOik/L6hIq/rWtZgQtjOfLb4HCTjFkHLBdt89cMUKd4f8L4agxDBUtUX68XFM/jQgKo6Ylx
	2y5ZtrD5wYAyybKUynGWYhtAaPORcIwj9JZVtcBbOqxy37MY/OwI+E+9ttuNeHUvB80KtdEErlU
	oGuwks4NQAnUFSs4pc3I7LVdR7zI=
X-Received: by 2002:a05:620a:400f:b0:93f:3120:6c6d with SMTP id af79cd13be357-94f120f335amr111864885a.35.1797483831858;
        Wed, 16 Dec 2026 21:03:51 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd35fsm35832766d6.23.2026.12.16.21.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:03:51 -0800 (PST)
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
Subject: Re: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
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
In-Reply-To: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:03:50 -0500
Message-Id: <179748383039.2329398.8246917715268221122.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> move_zeropage_pte() installs a new zero page PTE at the destination. If
> KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
> zero page counters never get decremented.
> 
> UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
> move KSM-placed zero pages as well.
> 
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
> 
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
