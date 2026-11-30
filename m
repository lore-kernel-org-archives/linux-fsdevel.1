Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053604;
	b=MDHmm61KLWUPpdH53YviwSe5j3FYis3E3QnSqIaPYajnIbpaw0dPIvcVoveeDzt+q/su
	 viHQ1ttsyC61lMCIhvUdug+0iyrvNovQOp4S0M3yZ6gCVxzVRp5ubnguvcK2D9TJIx9V6
	 2cUYqEOPEuRmVqf+AHI1Zqjgcf1bVrn1wynuRDgThtC9YF6j64JyAqKgg87JhSodCs8Sx
	 Nc/gt2/xcKj9TUcCmPUxdXn1T/7/9SPYh0WuNwUWo1Zujy5ctVcKc80aqvvUu/IFWDwnf
	 cpSihMn9q05Q/HVz7qum1Gm4jUsH9PpLXovChSC0x2BNB9wRjw0+gBXLnOYfEmJeqpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ob3Oibo0VXohLyuh/Gwt7SYScMXtP/VlvpJiqod7hpg=;
	b=huugJCmruyX5Uncp1NshY9K13QFF/SwJ+bM9KRm3FronUAto4+ZezlWaFxenh8KvIYKa
	 YNQLQyBMs9DtD4PDLiAbHPwfCbNnsFZeVG5zZIbbiAgYTsRNwg7K1dxKFDqh0qbonPKWs
	 7YN6yTsy89IDpf/hKvJqtuo6rtK/iq67dsMqZCjzz011ksdONuw16YJ8B+CcqZNmsxMTm
	 y1qQV2usIg8GA2nTGeEtpoelKcNggkm1ZlX2brU+wIKkB5T1d2FjFITvs0XifWMS7Ajxj
	 lvruxJgddMXYgbqWzeAOez0uR/3krkDlYSwHyzdwX0tPOHy+3Pf7ojFuGo4ruey0gyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkQh9wpt;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3150606A68C
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 15:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3150606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkQh9wpt
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-716c0217635so12645563eaf.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 07:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053603; x=1796658403; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ob3Oibo0VXohLyuh/Gwt7SYScMXtP/VlvpJiqod7hpg=;
        b=xkQh9wptjMCny9iXyqYOKogdJkr5K75yOwmwptxWXh4ls6jSoe2CV1GHaWHXTSvnkD
         VW7HwUO9vl4D6u4+hAzn/Xfc15ZEiV/Ak2qf7r/ejx7xMiXuMZMfM9rzHpIfYsTk+1W8
         GfkWsg5bmWOO8QoltVNu/M5v1IMo0S+fpq2UheWe/lPtDpPPvovUAHdVAEy0TvYoR6+i
         loWyHa2ak76b7e7K4Kn8g1uD+Umv24rXy8JvNkTgVING3wu0Ggpc+PE6UJu1pCHSc81k
         2ziqcDsfd3dmRwxV5RgeeuZTBMAwB/kfIgqNwJ+lIOyzh+ohzzxnBlibSN8/5Xcmwj90
         ShbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053603; x=1796658403;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ob3Oibo0VXohLyuh/Gwt7SYScMXtP/VlvpJiqod7hpg=;
        b=yRbkuDYN9Pvwpf/xVw5o+s5+8BUoYCY8PDhk63grqRmbUUdhyBLQ0mPxzs2ACb+Aer
         a4A9Fwgljgb7szON8lbGjr68b3C+OkpGqCSw8ukYaXjrwCgafheCjZTaDYVG8Ez3iYNQ
         VpgWb3G8yHw/k2/YI6dLX8p6N/AywCUwAO7RWoxFkDQ0QfggzKpnWGbyYquFeqxYvRWC
         XsOJ9GemRrSYucSIUSwXaIB4t8JqU8zGQp3ey5UWP5O7hE4iUuysCepROSE2JFxZIEVH
         DLJYJLXf8XCssQ0L0OqMVTM5Nkf3QSl/X1w1itVu6Rt0p86I4sHPNbMwJdvnoeQw/WUW
         RF2g==
X-Forwarded-Encrypted: i=1; AL+hErH6oIYXMSjfXKz8ZeHEUIPfVu2KikmA1wuY2Pky6bYDg/ELA3bf/3JjE5iaTyXboyvpHcPZnXVV4G0bH5gV@vger.kernel.org
X-Gm-Message-State: APuU4Z/cg0KjzWWX9C1wj0pG5abCQk6lexialf98n1IJzWVocJ5uR/n7
	h6IyHJoTdjgEnZ2VHjbzKbpDK6eWU5wRZT/zMbnOY78r86wnORkzmRym
X-Gm-Gg: AZFdTZcOXmm9tP7QSIju1DJuMWQ/20KfNqV4tTzQRpJ46Tm5zco+GvzBMdZsMFVd69d
	OJsdRV9tqh6kMxWk0x8HUQXEokBdbVTM4ApN4bnSjyv6hYbbBZblVHqoaf2SRpvAovLEVXJXGwE
	ru/VJjYJbaw0gt85xWZeuLAtiDzFRs1PNu3m8McdEBkhXUKsj04CrJV2ubXfkGlriYlX0wk+hIu
	DPrnmGa/r1RoZyv9EettHillBbNKCJUr6sT0tCfotYvzyeh5ElXKdx9BBCgOkqB/sU/NfmN1ur4
	5ld6VwK0n7WO7zk00vXlWO4R9WqPVHr/46dmlIhDHjgljf40lrgRPIG0f5KuxgHDF6dET0e0XqL
	Nd11SXZoK0RULLFpnVuoawj3mdI707RQu26ujBRgAWg+BzOvn+qIVx0JDkD6OB2EJkj8Ebv+8ad
	/kZoftQI1ydarTXYkyckfuWLVZGAjTganRWBB8rSPDoexBCVgTb4zYk55J/mdiL5IWwb8vMQmH1
	0mN8taFdws+bgLeUt0iZ8D9jL55+JP6hPgeo6C6l7KfLImsbMKblG/9apQ4R9FvwUTv3LdiB3B/
	GvihH99J34LWhln4ADNVZo5PhAq7/Ur78fzDKRicO+FiFG+7WMa8jdex3/pOY4Bdc/nmYf2ObIY
	Z61RMoA==
X-Received: by 2002:a05:6820:4dc2:b0:6f5:a844:b12 with SMTP id 006d021491bc7-71b327c8826mr24013192eaf.57.1796053602669;
        Mon, 30 Nov 2026 07:46:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:13::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60491337sm28183537fac.12.2026.11.30.07.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:46:42 -0800 (PST)
Date: Mon, 30 Nov 2026 07:46:41 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed nodes
Message-ID: <aw2Z1UxMeHfx-BKb@devbig011.atn3.facebook.com>
Mail-Followup-To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>

On Sun, Nov 29, 2026 at 11:06:55AM +0100, David Hildenbrand (Arm) wrote:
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

Hi David, LGTM!

Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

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
> ---
>  mm/mempolicy.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 1f68a463b3bc7..746fd0a137515 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -491,9 +491,13 @@ static int mpol_set_nodemask(struct mempolicy *pol,
>  	if (!pol || pol->mode == MPOL_LOCAL)
>  		return 0;
>  
> -	/* Check N_MEMORY */
> -	nodes_and(nsc->mask1,
> -		  cpuset_current_mems_allowed, node_states[N_MEMORY]);
> +	/*
> +	 * If we just offlined the last memory on a node, it might be gone from
> +	 * N_MEMORY before cpuset updates mems_allowed. Just fail in that case.
> +	 */
> +	if (!nodes_and(nsc->mask1,
> +		       cpuset_current_mems_allowed, node_states[N_MEMORY]))
> +		return -EINVAL;
>  
>  	VM_BUG_ON(!nodes);
>  
> 
> -- 
> 2.56.1
> 
