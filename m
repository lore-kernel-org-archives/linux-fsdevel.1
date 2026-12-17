Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486320;
	b=TYXGYW7Ltb3ZU68QFalu6Ddw0OVlFvYHfAUE5Aifn8HjDGH1xFkZea59r7+5wd7JT0JI
	 bO2R4aGYzwfXmPwnyISAvA/W+JgZ0SOsD/3mBRZXmtWEbkmeT8n6JfaKquRh4hs4IdAtA
	 5XHJdWC65F9bJa8v+LgyFoIYHFVpHAKKg8Oed/CPklfk/imRIbBTr+whdJUYpPmG5iPTC
	 PykD0UFWPV1b603ypdXAaoQDkQXp1Om8tnxhWQ+jEW8QZIbRNvsxj+/0X9AggYZrSXJep
	 p7PpT1OgFnUcZq1A4UYUeDfE5PRm2tySj9jHIthc7zOmBbg47N16nqDqfmUplzfClyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
	b=oZDbar4zCExnP/YqrBWbutgT9Cps/Bgof3ILQsM8SYLRIqdAMdLFKd1MHSjDD/OUVew+
	 Q82EO1yqoWwxqrgryRbccYEjihwe5OLIgMNWkGFHwiTov7GAbaAGqrHu5QCIiCdzCG7Sg
	 bvfuhXdImCq0UZXWAvBPNtWxCIXHJFGsEB9c2awY5CQKWkhdoRfbvnpaAdPv7iGwu6Jwe
	 5yBKtfJ9Dx4+44NQZ+AHFuz1g8yqMqxGbAh0AcqoIEQq1qY9tOYmeu9GTmF5V1fsTOSyG
	 laXWAYvReEk4cqo4aRBRXIDr38Wzcl6tw+j673NvCxNyoHR0PTZXd3UGmsd9ilNdXpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="bf/jgkrE";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD98C606A320
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD98C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bf/jgkrE
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-930c0f9c1b1so48333085a.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486319; x=1798091119; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
        b=bf/jgkrEmjreufuIRKDAZ2SxE71Zse7ZG7xQfzs6sgr/hVI1kD9cV2Elp7C554nkcj
         6BTsj/yEycJU80r2GtP/h6RgTGmxyII5Y5J/NdGqXwhxPbYmv3jEEdKRkfuUMSXVCgrp
         QTIxYXZAZxvOgdbVuDeXiA1YKj/P69Ck0X8SncYo2m16vlqWNN5WcuS0nmXf6a0iS390
         0WTK4B+xcFSPjrpaBIfCl+tff7gaTfCRHQRFPZDDkhrv45HA//qtdvCJJX5aMYIQ2Kc1
         Bs1UbRtERD4g5+srWjUU791C4iGL9FPh2a59/jKm5hVYhYXcRzDTsy0bX7MQI9Uyhoyj
         KkbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486319; x=1798091119;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
        b=QiadXdubfUK4hxFvfrwISG5wNtks2Xw27raIFoIxFsvH/LE2W1EptiSmFTtZzNHk7c
         pjBBgFSTsxpk4Sukf9zfLbF98R35NMfg5XtILcin7U4T5dQiHJn9ISNf7uKIM7vwTkdS
         eoJBxw3yVH4YzLQ/BmFH/JLEjyOiMiNSHLPPjb+Jr7Jrc7guZuMZ9IJcDKHK+Vre/3cE
         ZakasMjVov8lSfQe08ApxGHAW9rIoz3ozBz12LCSRyQ3mRvHJc7Dl39ut1I3kHFPeDmN
         3BCbxNZcoAeABmsxYRov4GYW3XehiaX4qibcAt7yN4t1dkkci++NGbXo2/Rfgv5iPt57
         DK1w==
X-Forwarded-Encrypted: i=1; AL+hErEcDPRqbZt2Fzbxo8y7dye96bOQUgwBwobvgoLvqDZQyJayP/K0YnjSg1QpjtJYxpoGIfwfRCqbhBwrHgM6@vger.kernel.org
X-Gm-Message-State: AB4q+uHFO89kzBqqYw7K49Xrd1hR4bG2YJxBuw1epeDR+hwtltZEYK3g
	ZE4Qm4FY4wa98qFgDqqCCEm/nsh/IsQgqAf5Zbqh4otFlavNrh24TdSjquClnMEibTo=
X-Gm-Gg: AZFdTZdYVRqzmqut4LRX1Loqk/RNTDvXke+A08mCfHgjjjUs1vFfmkerDcsok9DEYuW
	LsWSfyQ9PCm8pQlHV0cAWzdiPi4dyenaOaS6kG/uItjS+6JWW4WUP2kVsk/6FlgHzpjdlRxRzo7
	P+BJkFczAr+3SDhM0Vy3DORBIXwkVvI41CtSkvCynfd5J4i2bKEfGwK4A5djJ5FdLfbq8/5ahIt
	hyOw4dyuDfkr5Wpgju4OOhEoq/hT2lZRHBQTorw6ZFv/LFAOeCmGa72N2skqqDSg+8wqjeqP9tY
	rua02uMgt03mjZVaboI8K1VRxaVAnmKYi0z++o0XmAJ1UduUzTCRIyNevvInNRSSzlphifZKSbd
	6dT9ITjVraGQPUUkZAovsMUG1CQK30P7GHHe2xB7h2+9Z//IfSYLMOAF+YJVmxZfAU03vFEFs3+
	Dxv4IvtWj+HbVkXYn+P27kvnPz1+W9JhIY+gQxNXrbbKBsjtrBPeQgB5rou9AK3vwna8EkRU1jX
	OhS8EsG+sKiVmdtHi+TuNGOs/fhTRgclDCZA5FcBzM57W3QreK8aIW8tv+AwY2mJgiF8b0C9Wwb
	RTI4x8EyxmvFEynoHiZUHlkpt1vDHkjykbqF70vAn74Tpgoj4RvqqtZhpItyw4+/XC7w+LpDMA2
	QS0sLjqEJRlXPYsAzZ/HM/D6jFEjN
X-Received: by 2002:a05:620a:440c:b0:949:b9db:f736 with SMTP id af79cd13be357-94f11c0e532mr114988885a.25.1797486318648;
        Wed, 16 Dec 2026 21:45:18 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e9290be89sm134552385a.0.2026.12.16.21.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:45:18 -0800 (PST)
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
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that
 get replaced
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
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:45:17 -0500
Message-Id: <179748631706.2329398.2388310753287058594.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_insert_page() can replace a PTE that maps the shared
> zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
> page counters.
> 
> Let's fix it by calling ksm_might_unmap_zero_page(), like other code
> unmapping / replacing such PTEs does.
> 
> It's a shame that migrate_device code duplicates core-mm code in broken
> ways ...
> 
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
> 
> Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
