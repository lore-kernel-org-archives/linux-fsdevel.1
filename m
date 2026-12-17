Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495605;
	b=l3DR5G8TgyXZR6JF9sVV3bvtLi0X1sGPCMByPEmoRRjHzh2UxDNo2MbGjjXk1MR1tIa+
	 g//5UzvqSs/aXzepiEhug2+iCw9RH7gAEaFD2QNUhD/iBrQTXLnZCQUrJK8J1aNX/iDcD
	 yLR/QXayzycTTsY/sxAk31VeBTTYNEc2od1h4IcjmRs/4NA5ZWYYFbLk3PbgItF1LG143
	 wc22KA29lFgOf1vedqbmWoTG5ZuwEMoCmArwrXc9qq0V692nsvAPRebOjdnpjDacGAPb/
	 MUyZgF9a+TRc03Xs4KnWQ0PZoI8XmAo/SSd/iJas0TZkz2a0bVNKEmKgh+JuwXaTF0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
	b=UpNpz+3ebEd/R7Qb3QXOu7RydjgUh84eDxIn1NU6ghf8VfsjnH31PxFvDJSEVOb3O7Xt
	 jqnbY9eK3wyk5HYtwCFpO9X+TZ8sGJXeoqQq719PHIVjS1vU0fKph9FQfItUNvvoMgJnU
	 E+R76srkFgqH0Tp7Df6e5SJkb7glNyx4CHR2ELxfyvZ5pEtKluAO3lVFwFgK4y2+THH0+
	 sFoRILizyPmNG1pjUfz7EbHKv8GAd21M02WrgxZ5wEgl7EiE+E6AJXIdYXePI2xwzj8vr
	 dpqPH5qCWka1hXLPHzR0Lj0Re/xxrOaUoH3uttS40Ot1ClpKHWLsT9tx0Y+96/RFOqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=pLbbN9Ti;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4077606A339
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 08:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4077606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=pLbbN9Ti
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e6cf94434so5248881cf.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 00:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797495603; x=1798100403; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
        b=pLbbN9Ti61plHQ2B1eOKXi+l8AcL7Rr+4GN0zcT8txAgkn8TyJgzOGrazChdadUhsp
         JVO5YEzZZ6FHBt0SKIIOY9zL1CCcgM0S403hUz7fgg/amHjZO4enyKdW3UJFjYDjICcS
         D48/ViCsWdMXtRsve+CLtsK/Vcq6LKMCu0XPTtc7Eq+RLNQwL/0IqmdazE1znyMkCD6U
         0lhXuJ95LJgdwd8XyHjUBgoeD0LNukb8FqsLBw1flwkNz7NfOJYvbn5n3469WF6VLez/
         XYq12gmvL+I+aASV0DrcCFP6v9oajE8HEdxQ9v6t2eyTBGsIwvUsLhcb6mdw0sh4RigR
         9LsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495603; x=1798100403;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
        b=nzuW7/dkdfdoabHFDv9nBYzTTQ3emyBmYLiIeJHNRnbTUskYnhqx9n8j269sxJR4F1
         UgB59nzxcd0hDEHV+xZrJQJ3jJlOiMaOuE0I4t/i+BzY2EkVzZcrjZ4X97xRHKtYa8vO
         1nG03N+wfl6zdrQlZd3PYuZGY2uHfNZPFHnMPcA6sa2xM5t4DhleMC3SG++pfx2WctNO
         fsLZsVA199QrHwDvgb5vm2UDYbZxuv8X/52D6k2VXv8rCQHbHVeo5SfCinYQUTUkKEDG
         BR7zPv6qb62pR2i7zC0lNpedzRU0NelwNMuDcsiMF1Nv8slf2DHqozifvg3+3Pf04YjJ
         +/rg==
X-Forwarded-Encrypted: i=1; AL+hErHQunkBqVZCoWUo26i4OaN+ELs1pKfuejmzIOJWZKaM8dAAQKyn69+Iuc3G66qgppXboXFwejtbt96NY+jw@vger.kernel.org
X-Gm-Message-State: AB4q+uGH0o+i3o17k9hV2wN6njy9lAnWFKdPuj5qoCaFg/xbPVoFR44V
	YQ6pzUGd9L331UztvbPqICgiY+Qv8aHo5ogPw/93ZowAedL99epb8iDQEXNPJborK7g=
X-Gm-Gg: AZFdTZewuPdKt4IOBp5CWrgf5QScCe/NCjh2GjwbjprIDQ5hv9Sj+TkGF9zlGc5xagq
	fI/t9V3+kwddl9cOx5EssysN4F+8gCgbohyFlt/lf+gwcZTjVwYUknpKms4s7y6N7OBXNzhOKVK
	g+lLN3Sc9nB3RtnGf++T04BUbLbJH2oS6gq7y90L2vnFgxicJgTtKzIAn3ZWw+lxIkjTwdb1CI4
	nk4eI3ygu2mejdHkuiDMDsdJkcn9VCvaJaZ8Wit1YXHoLkViMvOEVlRve8BLEaCa5TDImGq2b+a
	9pq/4+DhMRtcOXOnzpzOWFMEFffvcilWb2nZmZUDvyGYLjwEfLvBSURkuGgU0PbArDWBZx+lJxU
	wj1tq1bIiflc4braFry0hOwSqmvy5jwg1y/T5XTCBDkhixXLQI2HNujCTA0D8J1teyxi3Im+jHg
	eAnEZG+1IX6Zan+am4SXhLueBGAWE1PI1N/l7cc833veqsUPxEbqcsxb3EL/lTgBVOlaSbLhrLQ
	f/ZA7EsjHzoqLJPr0JONPLjxAFUGQ5Ql98bdL9OHYUilMqstuteg4IBsSWrH1yaQQiOtjuC56/P
	lMpDcu+PYi330Mn8LMh6Lvq4apgxS3Q9yjbbZM44oS6SmIeYy5mGaBQtTH0F+aa9HLlPCi9c+ro
	g44zi9CgoRLElKLPFrN6Hf2/4hdTHp4kjQsUZeHPEnyetM2AC
X-Received: by 2002:a05:622a:1a8f:b0:55d:2e70:a950 with SMTP id d75a77b69052e-56050ad3a3dmr14532391cf.45.1797495602776;
        Thu, 17 Dec 2026 00:20:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b01f9sm40095611cf.16.2026.12.17.00.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:20:02 -0800 (PST)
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
Subject: Re: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in
 migrate_vma_setup()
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
In-Reply-To: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:20:01 -0500
Message-Id: <179749560111.2329398.988813997079993008.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_setup() computes nr_pages from the unaligned start and end,
> but then rounds both down to page boundaries.
> 
> If "start" is not page aligned, the rounded range can cover one page more
> than "nr_pages", and things will start to go south when filling in the
> array, as we would write past the end of the caller's src and dst arrays.
> 
> All in-tree callers pass page-aligned ranges. Let's make sure nobody in
> the future stumbles into that by just rejecting unaligned ranges.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I don't know the stable rules for out-of-tree issues given this
is EXPORT_SYMBOL, but i'd assume any OOB write like this would
be stable fodder?  You know better than I do :P so -

reproduced and validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
