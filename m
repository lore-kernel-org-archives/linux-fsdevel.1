Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190909;
	b=d5OUPjHOZi78GN0c9SxHnMCVxPVR/tDPxGxhaZ+131QyAiZtQYen5HHvwSBGml2WjIq6
	 UVnHDyIomtQIlHpoDTiFXGUUqzjnAS9pT8wkH/NSzaRdb4niPuu04cBz55+nWf/s7Gfv7
	 hFWoj3MgVDRF0cZyU3Koi8PvJ/SJglpYQv3I9C+W30M02xXWwtmiKOjoPv3uUEGODZnzP
	 ap5fVekyEJBkGP4rN9oabb0CLB4gC3VkrkkHTsO57YMOl0Lk2f3y/PTs2TEo5+4joxp09
	 EEMQQToDwVZPTT/5CQB7wZwq4e3s8Y90i64Qoc/DDKoXPSlb+ZsgfsDTliN4IPtJcIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
	b=YdNJBhIPM9AQwFDVu6c4MWPnv2Ljg+H4ka4+bXXmLJJMJrOfryoxOAazeo56AnExDzFt
	 2AUdDOk/6pckJMlbQWNY7N2nVS6pKTGvuaTKkPMC9V+mKOoaZaDAT3X1A3hha3DB3O1nz
	 hMRpu5FcX0LKfGaAJNWb7ExiLHpkXCkMR5eXf7Rr/ZdkqxYt2nVG2/aG2zSwT84R67iYr
	 hY41NLoRDovzmIsuUMfm9/cOeH+9rrG8Yq9RJN/NP4FKNUKd3MV8GWpvq0Fw/O6IgLnPp
	 UVM9Jt0CE9yZMsq4Phrhf6aosTFZaX0LEGvIjCQ5xbF9R0u8Fdpz/zkYyRTtIaYN7sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uYewq2iR;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490BA606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 05:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uYewq2iR
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-949dcf80821so892561185a.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 21:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796190907; x=1796795707; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
        b=uYewq2iRc4AIL6+a5cMFfAzjWNraBEyU1+k9JIgkQLaFDVXAR+LtNau48mnsLQmTTi
         mnaX0k04YnAPR4OdOdAvC0vy8fij70ar9dZTSoAwmrACWUAehAvm1yQNHhndg6A6k85P
         Iyml3CD2dDyc4Xr1lE2zK26KExAIqcuA+A0OOMH10eqmdNx59HQU8F5LTOuWSZBZg06k
         OtuyxmV9S3/QanwGJpG2lRL26it1x8V1AzjgadfwSAA5gBaoSpFy+eM2jGb54v7lDX5V
         VbqfwVUpo2qL3WYz1/TnNx74GKKe5zc4Kt1bcXmrSSe3sY/IiZ7151lmQT3jhF6/e1r8
         Y9Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190907; x=1796795707;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
        b=RKTTwg6kwoM+a6oQs/Qkvf4XshDTzstk72QfzSmGxVeov/PT+kpcANHrmil5hbxhKO
         4ACwAY7bOhHNxP1HmMdqDr3Hddp62p9sAj0SdxGJpBBNyBR6/ItDXkgMNvK2Z1WfRWwU
         ibNID81nJdV3cAjCSfQbR7efI5sDK3ASXN3vI/dJ1jLetPrqsfvcEJW+NPIHpiIIRrYW
         xosyIwkK+Y+X5FwDMUqOAraF6z/tZ+X9rfHJP5Pg7sWnXbSCKvWreHuPWjt70DCeA0ZG
         sP1/5AAVTBErNqqfVLTDlWEYLNK/YF/JardsfQliRdQSRcxiNoYZeU/8pGdO1vROXvGS
         LfhQ==
X-Forwarded-Encrypted: i=1; AL+hErG/4naY6MRxfdZMj6fcV+EMuGoxZSC3okB7X2+V41XavX/UfJS6lekTpWpLkPuUlO2hmOrny6fN/w8iIuF7@vger.kernel.org
X-Gm-Message-State: APuU4Z99Jx61OXXIpjf2cRKUpZk99z77txUdjjZSsrOs1ABhBrSLGhxU
	FKMV8+iEYGY33iMkQDSIFZr31ENHdEzav1Xtm2/Igahzw8w87pKpUyY9ikqHQ2RuorE=
X-Gm-Gg: AZFdTZdI4RvgG3ogd2VWItM68i+cLCzYcBUgVCs37lZ9uLXHXErUI031HuOtp7p+828
	QZEyCXiPgGSsIuQUtobqHMCEbrcptIN+x2BYiT3X3Bd4zUIIb6MsMWL2KPvO2PfDRBjJHhW0uVg
	UxstFMQyzAab7JKOs+0vXoCoIqVdMFwMpdsXn8x6PyJrdduCf00mR6+22e1SfjR12EA0RpWDsSk
	TN54ur1+zdaUs+Gs6USqDDMHBH5GgSJ9cH9ww0+StijeW4hzjgecbOKEUuaiwolhRI4RZtRagp8
	Y+I+zjq+FfFxi+5TBN7QWyNR6l1kYRo61C/AAuqETQ98er/m7LiXXTA4awb22fd8WjT4QqJcdBP
	n/dZf/+e0t4wyzHjZMIrUktcKidwnbiTf9Y85RY1mvmQSJ30QD53HD5QDItMf0vuP4OvFV3GywB
	vhncDio2/mUbBv/L8P+HoPtLBXH+Z87C+diWltuonqGkwmZplNd4Z/JvRXsGgTPr/iqCP7ywvog
	kEcLw6k0oSYNxa7J+d/blnm9yINuQ3v/WDVhJc70MA4FT4sx3M/JzaQtcG2SZ+mmW/q8tT2bJf9
	p8LJLMxqWr7erBjzIYm8zf4SOJ8/4NvX//MdR1bjxzK8H82xnWoSvovOoTFRaA4liYvf/sw39D9
	OCIqQ8IE=
X-Received: by 2002:a05:620a:1a0e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-949bab0dc04mr7318426585a.49.1796190907214;
        Tue, 01 Dec 2026 21:55:07 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ad6dsm3012489485a.12.2026.12.01.21.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:55:06 -0800 (PST)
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
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed
 nodes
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:55:04 -0500
Message-Id: <179619090494.1767256.4287449844580326358.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
> by zero when racing with memory offlining. I managed to reproduce this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
> 
>   Oops: divide error: 0000 [#1] SMP
>   RIP: 0010:bitmap_fold+0x43/0x60
>   Call Trace:
>    ? mpol_relative_nodemask+0x26/0x40
>    ? mpol_set_nodemask+0x43/0x90
>    ? do_set_mempolicy+0x5e/0xe0
>    ? __x64_sys_set_mempolicy+0x6c/0x80
> 
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
> the result.
> 
> If memory offlining just cleared the task's only allowed node in N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty and
> nodes_fold() divides by zero.
> 
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
> 
> Let's fix it by failing with -EINVAL early if there is no allowed node
> with memory, just like ->create() would later fail for an empty nodemask.
> 
> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
> to effective_mems, not mems_allowed").
> 
> This has low urgency, as it is extremely unlikely to hit in practice.
> 
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

fwiw also reproduced finally

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

while looking at the test, I wondered whether we could fix alot of these
issues by figuring out how do all this work *BEFORE* dropping the node
bit (N_MEMORY) and having people check something like node_has_memory()
instead - but this seems like it'd be a pretty big lift.

I've been learning that node_state[] walks race bigly with hotplug in
non-obvious ways, and I don't like it.

-- 
~Gregory

