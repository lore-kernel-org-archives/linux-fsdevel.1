Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061961;
	b=ew8PEfTOA2OqUW1Tp+cB3UHqiDVRRvwFknI73nyRQYxUyZoJxA1dL6q56wCaTRatsq0J
	 2hmld+yg+Ou1vo9aZAbDrZ4lNIHAv13raz8pSwdjYcwqZSfdUX8OnzWZUzFA4h9xJvtk5
	 2tKOKTtTSk7OT0XuBXiwBixJhw+QM8fTt67f+PFb4GcQkxtNeM0/POGeJRSjesluNyLYZ
	 YvQUcgofZ98L7CVvbDR/shfMxr3lGQK2e/SqxrALgbMYnrPCit3KSXKTSX06Es5pjvHsY
	 mjy0qYsEM0qVMBhBDsUVPBbupHw/lN+zJG1fTKCVf3YChNsRjntXvgyw8tN960u3l/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
	b=qy5X9e4cDK70TPuZZ6lXntdB1/jg0WSnRzSNm65np2qcm0AP0n2lfagr1Kwa9/z5E0Zx
	 2MZxob6fG5xuBlFPB4DMnuxmfEn8nBFVqhNMU9+gx8wN8zDnRpmql1t1fyPVic4ZMIMup
	 KubuXeq/AUfTkNpyf/AGaCuvZcpAufgUTuX6qPOtGMDLa6P6tEH1YRiiupLjqFErtbrE9
	 Y9EeltGW+GaM3sJ2z7lkD/uc7VC8zUOx1Pjioe5Sd0AcVwJq4gg0guq2kdTMNyxK0BdBy
	 l3HWAH1VJo2Rgvgwm9gPPqZcUBVwR8OVmfP4SBPBwhAJ4JbHh6oFwxaNKTfQZl0TNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AA7S9uJ0;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A15D606A32E
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 18:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A15D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AA7S9uJ0
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5366ae57896so110040001cf.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796061960; x=1796666760; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=AA7S9uJ0QXkv2+Pq2FYNTrMX5gZNTms4mZ7e+eR6drZgV85XCQ14UEg2a3l5//ZfN7
         FfFjKYbiqGwE7TFxH05N7eX7hH7JTzh8b2GwIXz9tTTHpmoEAhM2X0esdDoK8pI7p0qv
         aZewK/NNuKyiaSRxfCf3yYXyjWdrBGhHjcusazT7m535Mhc8jYmHbhDLFnPo/BO5aAjt
         F0dvHcprkIGUwk9SyjjRB/9ifb4SW1C5broCawd6lLhBfCf8XXee895UULhquEFc1veI
         yC9AA1JlnF4OsUJVHzioNV0PGiZasrXWKcwyH8B0MdHjK6DEclUUU63MCOJLSHVLt+34
         6lHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061960; x=1796666760;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=BoKhsEMW7UqKogLgXXtVf1xGiIP5VaqKUxnhlYzP9Nd9Ucy0PxpjWgLYoorMTsRHob
         u2ox31kcRui6RvOcEI/HoU678lEZBFQfcSAXYo0OiuKW8epVTUCXYSvZze321W8M3hII
         VwePkZWa5C7THMga+fOaqfOK79hXoZZ+MSrOlZYF/BYERRWQm3MEsKWyGs0HKT5hGESJ
         Dy7r+sseup22gp8MlRxOtaUkS6vfeiinAE3/rVo5f4keEMBmdbWspJzzKywI/F9sReEP
         mr4eGWZmgP8RS9D6tIQmvkxRMm8n6i4bcYIPAIa3GHYCB8Jf4nj4VmyEnbuMSCtXVZzI
         fUbg==
X-Forwarded-Encrypted: i=1; AL+hErHwxnvka1+ahpmp80bW26Pn6DTRiuD8U7rJlEcG2RXcEpzGH1VAgcuW3FAQZVyAP/wBdBWGu/ipWyvxnmeO@vger.kernel.org
X-Gm-Message-State: APuU4Z8oP//qjYwQSwLYSC7992eIKZQclTOUhdxhCQf9//cj1dZVsHKk
	y0JD0oRYhUIFDnjkYxENtWxMArJbVoQIupwLQrZjPUHuQbwS5U3axk5Ubxs/joKKrEw=
X-Gm-Gg: AZFdTZfzWTGm/B9z/WtYA5eSd9YgjcBGgmtN7xq0bbIrjF6catuXa5uERUAgfinG66d
	ADMqkH71/Mpmu7xCUEv6oZWrFMDscV01o+ukCD4ulNbUu1zjYzJmyxRrrZbaSDhtseAhQnbPsjJ
	u5aHWO8qPj/msLF901Mutj7RQluMu5RfM2S2ylCGVddv1Oe8gO5DNPvGPeJmLvXCMmj+raOPohk
	gLE06EHIdz7CbhnKQG88neKVHv88UlzvznJDOty+IOITgXhm1uLA2YtGwgxvZjEwN0drmFk6+gd
	dS+SHQFFxKSYZBKXsRsv7jhyjce0HV4l3oCtTLc2BQHsUo/jT+8GBrGePSDmF302mMCV4hcET5q
	7DCD8aDxo54X044bXJwrktFjbhSffoQbDx7wo3rpFRMOyR0YhlJ1iGuvyvJfrmgBq4AB2ScPrQi
	zfNcm9bsFdYwWCfJhkIOOZn89mdL5bMU39Bn3pAcFgbhjNtyP4ToALlptzEOKLkIlsrdF4+/OOI
	FxspghWJCLVxglBsJAZFxJIoHP5FCwbX72oH9KtlruZctq+QV0Q00E1LszuSMQnN4rbXGQBAGsv
	yloNh0uPBQkuZ/ZAJNwgW42lc9jq8l0e6fu+jYO0HbS67Y+jhhaCljlDLhZ5J/MYXiMeG2JOwbO
	4kBjNwhQ=
X-Received: by 2002:ac8:5f90:0:b0:536:65b5:744b with SMTP id d75a77b69052e-55d76ad1899mr701612961cf.63.1796061959965;
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbeae112bsm135845151cf.8.2026.11.30.10.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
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
Date: Mon, 30 Nov 2026 13:05:56 -0500
Message-Id: <179606195672.412063.17561164874502119.b4-reply@b4>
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

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

