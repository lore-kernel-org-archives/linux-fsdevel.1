Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246959;
	b=ex2WxQYld6ajRo+AB/DBk4rLtUpHYqW91LsSxj8UoKigmroW0BCRtRPYOXlyBmmPQO3a
	 iXaJKLRoUO4MsdketBnAlTRZKN4UJX1s/ERw6Fzfywp30Y1/42q2fuQSd+uqN0TDj2gDS
	 rbjBfzcSzFPlonvQbWLkpe3+PlJYvf9PWLrgmw5B5mGsf3ixC2DCpa6n5ZEL1AbpwANN/
	 wz8ZSLqAtn3Dv45JSCTP3xbXEMrfSd0URnkDcOdtCx2dh6u3YxPTJtoOlkwl4QAU7XlGB
	 lxjGMz3B6GdY9Oov+MdzTZvgbGPYVFRKRNQgZ4PT9aul5YMkwNNyV4VhwpoYG7mVyGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
	b=y+CRRmdUmk+n1BbmOfUckQS+3qcz7PVYZXrTW92fkm/VB/+3Xd//PllFDq2Fh086lOXn
	 iTKy1dHzqWbtnKJ//LRjoyBGJJVJZMr0BNL+MOd1wyUlD9RRvEMijB8Uh14cocJbsImoP
	 MQeGqlaSq/7uUrrRnyIp/kwF1wwlwHzC/pZvZcv5ET6H5FzWqpdUU1GbRL/kcOUsK3hbF
	 ZPDLrfBYq00j5EE1xs6OxJspbZMWk4O2/Qsye3jlw587cBbBRWWZNkOPS/6KJ2A4rDUuL
	 a+3bthk97vyzjeRiw31e2BYLW7mD/En3gJFn5CNjb1Fj0rdu6Ys3zmAFWaI6o1qz3VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kVTT+5xI;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFAF606A32D
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 21:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFAF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kVTT+5xI
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d44e2d41so436816d6.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 13:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796246957; x=1796851757; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
        b=kVTT+5xIqL5mIWkuOcH2UozlEkuWL1BgrsPEyXV/D5eycgKsqdEF2vZc0Lq3GDLpfN
         cqNuzc8Hw+K/OMAA5/sZYFunBQFVvDtD+RvWuJaCkaPfPYJ3yi+KkmjMwOeU6UKrFUP4
         Sv2sKa8keGJREcxo5wc0dwkCfkT7L+zCD1JGKJ1zgsC6nUnFQL5QKhfGQCws+1lm3cWi
         xQB7kJohUTtTWTsq//EjGrdTRyzr9ibK2lTdEwsse3j7vHvGG7+z34WDZEYNX1jX/35q
         zThQjEVNLdF8VGotW01f3W/XwDYUfVqLIGoI/VJTgQquhe9tdH+mfU2yJkgKiWBwHQkC
         lpZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246957; x=1796851757;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
        b=LP9/G4eInl6ln/3dn8B8WGbhJaY8FVflIneKsL0mc1TUlpNvtW1x6XBnGu4r8TdOy3
         KDg1EqUJ3txpBlJnPh2L196eQmdXYAO5m+IUCf9RvpoQFSFloeu1NFeEFG9RJZfE8Xog
         n7hgUQkNPNZD7n+LdDXwlwIKSaBbWo3X7OcXUvDoTdVthPQiGcZk1iwqjwlSMQ/XV6h1
         3u9ixL69NKcfwa0HNbnKu2o6OI+zxoqvCguCgz0NNPsBnu/0aI2jU0V/8jFr9kgnjD1B
         CGOy5BFqEsyYejVT7KBEwuBmbPH5UuJxIuYbKUmUFyqcCID+cECmzOB1Lywa0TUwsI6T
         8pnA==
X-Forwarded-Encrypted: i=1; AL+hErFOfPJtx49VFo/EGnM1udS8Jd69oC9E5lY4oa+6IbfaOjkA260iv8GAJ9Odz7DfOJ+KQmOxTn3kwHztbeLK@vger.kernel.org
X-Gm-Message-State: APuU4Z+MmhrzBz+IGlX182NxsOVZM2G0tQRi39VZfjqFCY5gtXCokfg1
	tAMLFxCwwB7FQOcIH2P14c+M7R50tZu5aE/Hq8NxAOfu9kfXzpEPPLrqX5vY874OiFQ=
X-Gm-Gg: AZFdTZdt9lwWh6d9U9W5Wf3WP2s6F61y9XrEISLFb5rL9erB4Xws65XfVDVehG6v/TS
	FWsktHazchWago3zwkRhnOA5aLxG2X1wLo780YuZa0sY/q71t1m0JTy2rRY2N+HPkDqaxBwJNu1
	YWFniDgRbWF2uViqZJ8HmSoJvToTiFL1LJCuQhrtsIQvoS8Uh/33l+fJ1gIxiJHSff9+NEDdgl6
	KnUkDv9XLLW50C/3MhThY+KRQ5IMvdaO/wWUVBijXUUZ5R97Rl15y41jtqgzOo18bUai6RrWzPO
	jid2PfbyZKJksrv+IQrFQ7n86xire0MjCYT/mWxlbw1oGn469XDgctrPMThmLcM5LLsZdB7Evmo
	rBBBDrVOKtYp+vksmkKB2OEImgnY+Ve0qAmDaXoIgowCMuA8m3c+kaQCmBjQqPZlHRFj5TAvFUR
	cl5Z7sdHNw3BuVCEWfypxgLrYK3GW1LRDTr1pnQ+/e6+DTrYtHGUWxwMFNERjUtnEXo879LdBEp
	fbrnktICgnRgePOKW3Yb7cFIGcel7qZiPdM31tal/t/1s9lIJLHF1OQaJgjGRQsLSS3Lq3upBlA
	A3ngvBQZRbbTgydLTmi9rUQWlczLdeq1Ag4j6N7XDQ39ssG/etMUXc4G7UyqoMyjzmDvsBKcGV3
	FAqp9oy4=
X-Received: by 2002:a05:6214:41a0:b0:921:b98f:7b7e with SMTP id 6a1803df08f44-921b98f7ba6mr150223306d6.36.1796246957530;
        Wed, 02 Dec 2026 13:29:17 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f2186sm365958666d6.29.2026.12.02.13.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:29:17 -0800 (PST)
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
Subject: Re: [PATCH 05/32] mm/shmem: don't pin inodes with eviction held
 off in the huge shrinker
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
In-Reply-To: <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:29:15 -0500
Message-Id: <179624695522.2841792.15334442200160929358.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> shmem_unuse() disallows eviction of an inode while swapping in its
> pages, and shmem_evict_inode() waits until eviction is allowed again.
> 
> However, swapping in folios will end up allocating memory with __GFP_FS,
> possibly triggering direct reclaim, where the superblock shrinkers can
> drop the last reference to that very inode.
> 
> For example, shmem_unused_huge_shrink() takes and drops an inode reference
> to split large folios beyond i_size:
> 
>     swapoff                             another task
>     =======                             ============
>     shmem_unuse()
>       shmem_disallow_eviction()
>       shmem_swapin_folio()
>         direct reclaim
>           shmem_unused_huge_shrink()
>             igrab()
>                                         unlink(), close()
>             iput()
>               shmem_evict_inode()
>                 waits for eviction to be allowed
> 
> Consequently, swapoff can deadlock against itself.
> 
> Let's fix it by not pinning inodes whose eviction is disallowed in
> shmem_unused_huge_shrink(), effectively skipping them in this reclaim pass.
> Within shmem, shmem_unused_huge_shrink() is the only place where reclaim
> takes and drops a temporary reference to a shmem inode.
> 
> We could also avoid the deadlock by swapping in under NOFS scope in
> shmem_unuse().  However, allocating a lot of folios under NOFS does not
> sound like the right approach.
> 
> This has low urgency, as the race is hard to hit and swapoff is
> privileged.
> 
> Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I was able to produce the condition where the inode was grabbed / 
eviction stopping - but i could not produce the actual deadlock.

regardless, the change looks reasonable and avoiding the grab seems
correct either way.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

