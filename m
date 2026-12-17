Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500929;
	b=SK1H9OMiG5ktfBbaassWpjqL9nmsiFBZD+SDdqu9EcUT9Sf3IL9AAWJLRC5Ig9C9fmcB
	 B2rJxTodkeO8lXKw9Mt0+7Y20nnlB15ndftKWp2Iu3qLRjrscFV6kWHG+I7czesE8PXUm
	 CzjjpwdiGJY5lvFNQ26P8So3BpLYClE5hJzRLVePZIrnobHoCK7voBpxr56iFhdaWwvcb
	 icRmPTnJbUGbADbZxkatRkhLiHvB6q4GHXXRxu0mMD1Gb8Jct3JoXNjEs4gsBQYFeEcFD
	 L6Szmz0L+dFXpB1KHWYuwT1b2Yx0fqip7liA9Lh6XK8OtupWAd5bvfgYbo+YRlwVEhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
	b=H54wB/DATBCL2TyE2DQrcDTZr+Xp7pOjdGCAw8LqDiT0zjpRPCC1/GnYOpPm0vF52VHm
	 c7rrWyS9dEf5nXytEk906cmXfu8Se7yikpMpaLiNgEYDalpSLqnt087Q8Mu0fncDkBDGX
	 2STWj4iJeSk8GV2IQ4oSB5i+Z/hQCBa205HUVT3meq9s7PCUtpra8kVB1Vj+myP16iO7m
	 630rp92hw5Mra4Bp+Pj94aeHgsiaCJg9KOJJqEii3FhfLfN2VcUcU1PUm5lIylILq9066
	 N/aq9co1X3uutBzchu/NzEwVp/1e7Uj+DEIHFltOAlJyP1DI8AbnBmuw83l09uYC7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qd/SqtcG";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C3F606A32D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C3F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd/SqtcG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso335669f8f.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 01:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500927; x=1798105727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=qd/SqtcGqLZ1MPsSDYz27VUStgbgTjY9Mny1pZW/X+bxxYZBbvsMYW9MjvxZ4X4ow6
         NrHDoyjF6oBchZ+7GfHfwW/7qALDGK0el/EJUWKxnD/psUsWDI+TBkYQILgOGeNECjuz
         xHkLbFZle2rrXpuA3Dy98pcKeKrKI1qzfhGagnfBb+B23M493lw9mKUAsMGq6nZjC+V7
         2w4GpR9ye2qQPb7qf0zfGqb1CfuINeP25/XdQlkQEOd153d9va2Iqun7VMlgLVzrfHav
         VCVFLdbTyS65b2s80MIyHtRxR7ScXng4U4Jwq8PtU4NFvdeANWq6Pi0PJ8E0REFBmpp2
         3+4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500927; x=1798105727;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=iWogXSOeIHjjphcSbC1xEiUuo2v9TceckB6/iiv4iMWt0mq0I+9kpMKZjmbOr3Qqor
         121mNo4gc3EcECkGjtotHidGffBlodJkWnBWmm7Omv9f53Vlp9zemo+OZWGHyhiIiGMv
         NgwKl03fDwKIBeY6kO4DqkRehz4puDH6WtZU1I6gxpI6TR/YxebP0VSw8u+yqrx1xDva
         0yvn5KyiAE6bMF7AZlDLVWG5JJnD75ataQMl7IkDz7v0BACjOxcNcUqb6pi6tEADVOXZ
         X3tjU3JWAKdaNrfaWIjCeF1dKCG69QEOUmeoRBViXhxm7qr7EymYfjSdmyAl+3xsYX/v
         4Avg==
X-Forwarded-Encrypted: i=1; AL+hErHiBL3AQo05uaVECIz24zuJhVlJmcLRpqzQJBOuiQL++Zbjt7gBqJisi6SmWBXtBauAuld+K+2hYHMyZom3@vger.kernel.org
X-Gm-Message-State: AB4q+uGp2ZSRfPGmR9JZus3rKh4mfVeUNbZq458G44qH9Zgt0J70ueWL
	zyEKHvXAcPQ6opOLkoFSZ/eZWaCEE54l82hbSnzXu2XrdYlLZBnIcrsj
X-Gm-Gg: AZFdTZfstVfRs1zlynIcv/qsaW5L2qb8gPfrfB2Qcs4RqyPtbsE5SndwnwvNo6ZUi1R
	QqBYTCo7NPr5ijm4eAP4hQWL+ROdrkcadzp13LysOI1GqqMEibvxflWTywswlxA0p21G5YmFcay
	kdxw6P0VxsuUubc02o+szd6Mo5Z3Xv5hQa1KfFgWkAQHWnpLmStl2XaYxOVS8fMOMCgIRVuKXDj
	9yJNzI1tBnydXwpkp9Kaw059SiXxlYi0D0QCH2463DK4W/P5Mo0rVMk0q4phB47MVrDkxEx9wmr
	ybOY5ukBE5DaNMFCeo+1zLps8OXLPeZClHhye4RAOxYGB80ATzNN29gTmvAWRnDv/hh1ZiHjUUg
	ufx83ZotZ7eusthOpsvjlM8HNTFE5EuGAJDDUXX4/mXHxSkQojxmq2Ng+MP32vOaFOvokDVmLmK
	KOzDGO9QabjF0Bqc+3DqYa27Map/4a+q2YRxoAONsZst8pxxwvqz4h9fVXhMo0MB1w68dv73Gwm
	ztCz7Jhh8TriEmlKRdvNARmxDkg0CWWcg79lTF+3t94wY7uIr/wRftGx/TAHqbC7VI735xgz2DU
	nrF++Ck2YwEuCPDz60mvRCTF+jLlE6WxFjyXdzYMDOJoxoYiHcm+ulgKN4L/+QsHcEL8PklIyJW
	mFQ==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr39715f8f.23.1797500927451;
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Message-ID: <e1bcb601-112e-4fe1-aaab-1bf6dc346035@gmail.com>
Date: Thu, 17 Dec 2026 10:48:44 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 24/28] mm/memory: compute vmf.pmd after checking the PUD
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> In __handle_mm_fault(), pmd_alloc() computes vmf.pmd from the PUD entry,
> and we only afterwards check through pud_trans_unstable() whether the PUD
> entry actually points to a PMD table. Commit 625110b5e9da ("mm/memory.c:
> fix a huge pud insertion race during faulting") added the check, but only
> after computing vmf.pmd.
> 
> However, as page faults and some other operations (e.g., MADV_DONTNEED)
> only hold the VMA or mmap lock in read mode, a PUD leaf (e.g.,
> device-dax) observed by pmd_alloc() can get zapped and replaced by a PMD
> table, for example, through a racing page fault, before we call
> pud_trans_unstable(). Consequently, we would treat memory mapped by the
> PUD leaf as a PMD table.
> 
> Let's fix it by computing vmf.pmd only after pud_trans_unstable()
> observed a PMD table, which cannot go away while we hold the VMA or mmap
> lock.
> 
> This has low urgency, as it is very hard to trigger and requires PUD
> leaves. Still CC stable, as the fix is simple.
> 
> Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify code and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
