Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189357;
	b=FpljXcXIvsdZCW6kYsdE+DXYaDSsU972McD6mNAYft1xp9i9PRf26goIzK3tYLF/4cBW
	 csCjCh3EIGNAMiRLQxHK9psPygLmWsDGHS/Hoe0cwZpOdVpCaLp4NA1nUMw3eNXUc2XAS
	 PnL4Xs97dwiKREc8dtv30kclXjZAfSL8M3cLXMIDaieUp6Qo0vJgY2mKVcDf+agRP83O8
	 EISFP36NoD0kAXlnbqzVNyiSuqKYcqc8MMCxzh2NBSItMDsmDh+5Ow7sW3nug9r9+Ix27
	 4cYaRKDRL8UrHyoI0pvpe+5EHGNdG06D/HyRkk8NfvPGWNuCkMG6OhT3Kd4fT4qWZ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
	b=dCeBhH1W8SCPOMUdPveXWIWg2f/7E7vxMp2VGemjuynFvFnQx7NaCsBj9lY9dHLIUBqb
	 LrvU+/y3RfqJVIEzmHIkNEuPihdlfTSMZ1kWUV+bOUfKws4mqD9ca8yFNfkl8sLc84j53
	 zuksy42idlET3mZ8ux9MBuxh7KJTc39D6WKCAA3eyyjxw4GAS9VIiVyIGF7N2oI/CfTb3
	 JufipzIYTkEIkUSqlcCz9AOaMn7JYTqH5H3LUEmuNQEUFE35h/8MEldDfHCruEQy8MF2j
	 RgMxySKXXftqvNh1XCAAbP7sjAExoPF6/pam2ojxLhk+ytltIK5VGkDeGUxe2C/mtuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cE7XQO4E;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD87606A327
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 05:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD87606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cE7XQO4E
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921367ef6b3so91124436d6.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 21:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189356; x=1796794156; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=cE7XQO4E/6t1FkaTzc+WF7YXYXabY+OK/+QsenDElID0g8NsqbdA3qeR0ud790MRIw
         5DEIlTK75EuMPsvNPqECvtfmfPF3ySour2ltBqnFVv+b+I9TBnRMkCsJsjLxM0MoWaPH
         2MpEa7TmC63zOZMWYxHGKKad6/wVseMxf1euDgrJyvBDIk6APvmUPJYpbpJW5BFIQC5p
         asQmUFpby28DBJYui0A3aJ10DbHqyvAyzV0C1wao5jPseuQOQbhbAc8iLetNMH3ILzXt
         G8T6VILpIpoE+3KH8E8MgMeiT+2P1di2jy3b88rj+8PUrvIfsA2kMWCieMtb9a4+iEHx
         PUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189356; x=1796794156;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=uZNXqlmDi+PF+QMKk6jso5HJdmvigpbFq0G0otHQ2mlZGv3gyoAwOM+sz0TP5wWoL7
         LyD9roXS5Ogv9M37oVmkhCQH/GzC4S5x0ReqALsjNWlPhiBPFMI2fRDY7NEz7phZ99XG
         Y0qjw+op25enUgIe0WVeZrEVKHbMLwFBoZhUuMCkbYIzrzJzOsBuHzZ0VhvhswVIL8Rd
         01gfDxv2vsxalPfmiaVsMUsooCm0JrNaakJW0A9kqglJFIcQsjv3YZkMlB4OY8cTmDEP
         QFoNq0RkA/zR6WvgP6ZLO0fvhKsqWgZs5XAi1XWA94Ls1dqmd0UgCxtAp8OCs2Wtn5ns
         3fCg==
X-Forwarded-Encrypted: i=1; AL+hErFjGCpgNE7hE/RyCxrF3pMiN0ntWQS88VV4/cXEeuKvhzlLBSzHr/Ds4pGwBtytcvsCmv5H5k/L0qrIRSZ5@vger.kernel.org
X-Gm-Message-State: APuU4Z8TwiDu5yT4drArNpf7ftAroIy7/ViqxqJtLb6hLWKg4h3EWOWu
	ecql1uaOa3dZUnj8jpaOIY14rBsohxAidw6OJGn7Ff6n/X+V7iuQZ8xO4DR3qvdn8LQ=
X-Gm-Gg: AZFdTZdmZI0qWwioh0JXZ3xpwEutkCmLVwMFO0xgcZCVesgxx41/aJe2ompE0qNAU5w
	I2qaJksgNTKsbZaTSOuvVm6hJsM9XutuPnjRfBSvMbUkcNT7i4+A+n5s0C3cc2vmoXnosALC7Tj
	DT50j7cbbFGPi7sGcyyxx3Wu+mgmHvTclxfGdvZ/1Prgmac5Z059flpp6ncY4LHZBHWjmGOXAAa
	trfR0uD2cif6VjhkXzOV9lDupJWZam88QjGQMA5zedQVQxVYEF99gQbPdBRebY3qplnj/UcAgvU
	mD2FyWYVbftghG+NwRB9c0mxPBwOglGDU3TBsbogmdk/6s2TuiHd4FHNI5DCESdFPc/GKl5t6E/
	Pfc+cC4+Y6MrAsT6J347QD8Sbx3aD4LmJcRhwznjweO/ieER0MMZYzlgYRnD/bTSbBvh5YpYYkG
	D1yttLzCQTyJawY2/tM+WNcX6pw14tOgrQ9x1sqvaAd04L2flnmXqMOk/XPhYyyOIc/xH1UI20L
	EkxdCCCLcdd1SqW3ArvUDhesVs1NnEJ6mHHpo9QVqhq0w/LTDbYAjBobrOfqBhRqyBNBubcjY4B
	888wlb917tb7V+2TKNeYGUH4WVyY2zykNQPf8zRFTDt9E2kJwUbP7He+g5M49nry1s9457nueJK
	e6WfezXOvXsTHMua6MrGFnGZHtnVH
X-Received: by 2002:a05:6214:301a:b0:921:7f88:9ae9 with SMTP id 6a1803df08f44-9217f889d14mr429145356d6.3.1796189356059;
        Tue, 01 Dec 2026 21:29:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm241010036d6.24.2026.12.01.21.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:29:15 -0800 (PST)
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
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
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
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:29:13 -0500
Message-Id: <179618935317.1767256.9826095834122728683.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated the fix

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

