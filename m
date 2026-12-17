Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486986;
	b=CT1GFo/JIpGKPQlSLcUtpJYcnL9wPyLxACf5AAbwJMbwMzbCSFFiL2F0EGr08XbWDnEd
	 L6afT012Zkpptm/5/YHvkhAonxPTwROeuD/ROT3q32S5BQVc7Km6+MoAO7NDrYc4Q+GvO
	 rtKfCxWAjSGwCFevAkVxMMnDDI9oPHXdSHXkEUkYnS9knEChWC4yRw2mTWH2V0OwPIvbf
	 XP208eGBbB2Q6vD3rpD4RG8hnUznUdKKKb5FQc8S//R0tkiSfxlzlUcOIXZHiJc8vk0KT
	 uI6qN+5b1vbrrmEK3B8hq7TmMoaDg9GMArayBF8yB468Zg/dxxNEECJjIw9AMKgbc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
	b=44qzNz+KYlo8NqNqZ9Mtah5TLpvZmnoAqFlgxs28A9dz3yWNEjNxHzXqBTb+emSCqTNy
	 w2xJ72JLdI4dOrjJpwo4Kh61vasejFXWTRfHj+srP2zjjwvS+M5Th3hEBdcoz09hGKgLx
	 hz/9r+38PPQWPrK8t7cEAzIScpFIHSF9FiAR8R5hZWTCgrEknAwsQCWjTnwY+kKdbb9+U
	 8MyHk1H99h7z5yQ+g/fFai8Y8f6iH8CGc7ROh6EaUbFTqLcAa1QUU1xcpXWD8hwy6kwk+
	 /0bi1vHcZr689tmuaynuq3VpLuT8qkngS3AJrr+HlxeS9VdqvA5MPZ3T3ffggCeu7yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=smIGxeZe;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC4A606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=smIGxeZe
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-864d8135184so193525a34.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486985; x=1798091785; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
        b=smIGxeZeR7CPB7xiI2Xgy1wFTyVe7CylxpASRQ8E45qAYK/auHa5IfM/tHw7wOglPX
         Zj5o6SvdoYggu4hffVtyTHin0p3MMUO1mAMJf2EibFQGhMS3DCsFD+X0HzwkquP5N7Mz
         nD4VETjhgR4FV//t765hVxlaOj3LA5lh89wN1YFjvZhpC8DrHeGhglKzqe1DOa2wHoD5
         nOubeTbU4v3eYfV41xsj4Y1++x4nRBQSKZ3l98gkPAMO1zEYJT/GlhtrWBYRN5UGl+l/
         KhUXrgHMpWN0IbaqqoWhF5qWMmrqsHixSI6HVF1JlFsNaUX/oox1dhLqQ3SBJM3CrRaq
         Kn9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486985; x=1798091785;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
        b=c8Ounr5NlrwbgAksiw7NDKcCLf0bqaaNnpNZxkx7eGR8xN/x8hIxmdqk9AI6RMsYKx
         +XKUS55bRupNP2jNF8S+lTGGZAJZDj4LFLewrXqzTJ7+kb7mZssbGkLbhBbFiU57Hv00
         Lv8YVbMD0fGtktklxmgbCHyM6CSmF6m7e898vG/6pYlXdEBeoA9UC/G4CZKgC4mia7B3
         gmh9CAiA/96CVaAuV+lyk3oOmb1eK91VRM/lCr7FexVVeTqMRBB/iiVmGSfpi608ui9n
         MWxpSUp8JLW3D9HpOi5UMhmrfXHaiMDqGNZ/UTnskR1n+Xfk9FnGES/bdci0CtnIEvFt
         TiCg==
X-Forwarded-Encrypted: i=1; AL+hErFp7JoHUdXJRQpIqIiYg8SKjpp4bcMKb4wj5AON5Whlu2gMvReauZ6QrpBALs+JOvH+oUNBf/IgNQtj6bQB@vger.kernel.org
X-Gm-Message-State: AB4q+uEhSEMPqHNTnw/1wxT1SC3Oo+rO9+JaV7/88fAVMnrd6V0ubD0v
	GK9Nf4LyliM3nsyv7xQ5jw3Wz41raynJynontfSJc59M2lTJ+m/pPqg/HE4XXLtcwviNwmCy7Gh
	WmAin
X-Gm-Gg: AZFdTZeRbn2eVL+CUTt84Y6BQeE3CzmLuh+OvQ0B5U+OId05ILM/pEoRFBI28PKak4/
	c4QpmIopTmeRKFPK6v0uBMfwyo6B0HG+6oG0ontvlafHy45aRrZeJVf5soaIjUWbz30mUWixX0Y
	E2tbfId+Jv8BeBm1emwPFf83ueIxnpmNBoNbPQ6X8yJy/fpZEbt4SG+VWAvNj9y9crzJzkwFBuN
	hlc3Hne9HVL47r/sD7AnU+rJ6SdWQR2jLDLZvtpSRDvuZJMxhepoteDJoJa0/PSu91EkbTXlXHe
	t4RmOnTA74PotxWET8gjtL5TnOuAfz0h6t5DdNl5fZP2dNSyN24R8YprgmiVJGqIAVXdYJIiADn
	NpbKDGHkgWa2hvNHAOSGg8ubrCqXsV44MLou7qDqyI80AUbMlE5nDOp6yeH7QnSaWPQk1a8JZ37
	dEhuI7zob3ZSZvz2J50Df2IcsiXoZ1iq44sExCO7CsD1RPOMYnpd3HCxml6gAOzW8AORUDLm4nL
	RhRvuOmxOj6HLERtzbpGbGSo9xAolGWHbLDxF2NoYZBVa8cnINT1hfy+Di/5Bdl3iQ/Dnp9Cqi5
	z4wIZOZmFJOLDrJlJd21PKi40U0/oFG7Ac36KUooc/5fuMd5JwAJpPCbn7djzS6OQk+qDqJaJOK
	4nqUMfpN6BJwrGhg7OHhIhiG2Vmk=
X-Received: by 2002:a05:620a:4407:b0:949:caf1:48d2 with SMTP id af79cd13be357-94f11ffa43bmr109984585a.45.1797486488200;
        Wed, 16 Dec 2026 21:48:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aeabsm347008185a.7.2026.12.16.21.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:48:07 -0800 (PST)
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
Subject: Re: [PATCH 13/28] mm/gup: stop populating on a fatal signal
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
In-Reply-To: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:48:06 -0500
Message-Id: <179748648671.2329398.3708916195913146178.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> __mm_populate() ignores errors when populating if ignore_errors is set, and
> simply continues processing the next VMA.
> 
> That includes -EINTR, which is returned on fatal signals. Consequently, a
> killed task continues with all remaining VMAs, getting -EINTR for each of
> them.
> 
> Let's just stop on -EINTR even when ignoring errors.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
