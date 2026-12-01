Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137025;
	b=visQDgGJV9x6/AFfKAj1gju0NLvQuQP0iuHQeZeT8ZeDtIwblcNEwg5LaNqTtybNAZzc
	 3wKy2ckF1N9miIJQYrs0MAbjHjrnIa7vFzF3eI17I3BCKFsX+WAVosC9piRuVbFXkGkxm
	 SheZphcBMaTpXy1zlMm5PNKJ5b5pGt8MwmIGWb+Pc6YVm+APg5Vb45pE0/A0fSMe0tqrw
	 ETfSFS7hD2aBuLrUjo21Gc5O3s09VMyrnr1oahmvm+sGKsom2nS2xoboH67B6AJ61Yov3
	 y4v3wZDhRULK+VfzFewazG4C0wFhQY5VIoa8jg72J5vZ0xaGOT75qIKB33Lz91OV7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
	b=DpxO5zKcFaPVeQOeyzuE2iiwdzXG3NLq1XeScgQtyk5jMyBRN4uCmHqXgLmCyZs5I6Er
	 JxTJcDdrVVdGLSA+xJcbJhoGpYHBPub+IIcnTZSWJ/5jKIp6oQcw1oUVbYQDYKnjG/BiG
	 SIIMImRDEpwsxb6yKlJrK+ca3uU5A4rK8dFwCkq7TBlxYsvl65Lvy+IafaqjtSsoDjcXk
	 EdhbZ+uh/cLd2zX+SNx5iHYUlKCL+1jtYTuQPN8ah93lHLYJ0IMYM/31J9f76NI2QVmct
	 ZdMGxadjODelCk/p3eLs1qeIScXfgEr7NfK7kUDG565pWF0e6BcSRq06e4JlGqjw/GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kpF2Mq7n;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815D2606A327
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 14:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kpF2Mq7n
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55d360ca878so102284781cf.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 06:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796137024; x=1796741824; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
        b=kpF2Mq7nESFFrj74IhLObCUH7qlCca2WINP+WZJWkdpfBr6uQuP3vlF7RMVGL64sFg
         XdxxUWRYb7NcrBYPmAFw6RApsIvx+0Flb5QAgGtIQeQ8d44HU3NhHPBSCyPK1/CplHqW
         BgVfSlL+jYP2rXgCyI7WTHBYkHP6QBd66X1b5FDMEKo5BqpNgXgyiYanuB7ngBN/DXli
         zKRfKJsg2NJvU6Mo95ToID07XfoPA0ztjpKWkBnKarwnkEEh7SlK0KtVxcmdt3V5iKpF
         lGrRQnrcZElfK35+kDu9qAuas90PP8nGvAwcQFvUsYILPSSM7HmZREykX0jSAwSUWq0p
         A1zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137024; x=1796741824;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
        b=HrLWusPgvA/DfnzMOUGCNEcnlc4i6g7sON7E0gmFVhPfzgt8+q6gIBPxDt1HPrHpZ+
         XCiqe2vixELQL3K/4QCkWx2VqCW+mUJi2ATYxjlaVtHdU+JNhz1LIz2SeiZef5FIel+9
         +ImtzEoKNashRYNlnTJsjqjomCZSrKA4wSWlexDzLqkpYOAvBZoNc9sHDA617DphDig3
         ftGRqOO8cACRdtt2Jgo9Q0vUfMuRlySIfzOcZ6IcZljXKREmf6BPCtJN2nbbUtciGOao
         m3aP+aCdJaVFAv9Bs4mKdXtyNtopxxu0NwqD/LL4wPb0VSwHAzl171zQlv1XXX+6s0FG
         KR2g==
X-Forwarded-Encrypted: i=1; AL+hErGgq9iUCl/EGl6kliEqRtKtPE5NBskjOWHThT4Ad2ZlyJBLR5wqgKz6ewU/n3utZzP4thdeEUh374G3aROU@vger.kernel.org
X-Gm-Message-State: APuU4Z/4/Zzc+Q2hPdvEILI5LOPuP6g6bL4PnMy+wN0ay85oxinU3vpz
	Bz3gPogmo09MD78+LLkVYEcw1ECJs0KuKjd+s4ls75sDQ1/eFSkpyKuhxyZZVx3dkFc=
X-Gm-Gg: AZFdTZenixHbFPxr84hpI7iGZ3vyIkjm7pXQrd8/XepC3FAMwdZ3/DAh4hMyyCPcxUd
	u72o5DsdlOXNE7ExH8wfiFIbrzp5wXbpVRNFlNOZedhVWPWvGAzM8leokJf21P7dRoOITohHma3
	GVFH1CzT8ZPVIGXqmEumwH1KlS31Q9CAer6ydW0foQmo8CC/+9k+txDxNlH7E6TUnz/EIjsjeI4
	2ofXj7aVPoQZYjjRNi9mbs8vJ4Zc84zwQbiXmNAKDnQT4P3D1Vnxcs0VfmiDzKvKT2Lw1tN2Py/
	fRqMqDzvXTe+0nwCL219YlpWWXs/9x0V1u8z2rZyKtCaebcpYGWQqk5X628E37QroKL2H19pqDi
	mEC/xobOgwca7RAWVHs0K/M4cpj5f26rAz+LqoFBz59lz4rATUi0+D9QR1qi57GOd2DkhFEaGub
	1ixm6Luw8Ghk6acxSChjZ88OqJNTe0arKbEs4uRUlTPRnI44K7IPsUgr8mRhZAFwkZrWGf7eEe8
	7akKX9qjP1zRy6qSTSD5iYVOwzf640fHNNVvtkaNrQzERskcF6uUA5yzrVLQmdrfiNVQyyZrA53
	1yL+boPcVJT8v/t8+ZGkTBzDzMZUfY5pzO6Qx8F+SBpz4yw+d9UsYsiQzRbjfg0U6VmTycqvpCz
	O/DhBN8ll6hdiAXJOYPLV0m3riib6
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id af79cd13be357-949bab1df97mr6514796685a.70.1796137024391;
        Tue, 01 Dec 2026 06:57:04 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm1824728485a.31.2026.12.01.06.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:57:03 -0800 (PST)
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
Subject: Re: [PATCH 27/32] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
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
In-Reply-To: <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 09:56:54 -0500
Message-Id: <179613701470.412063.16914787842119276918.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> So far we were under the assumption that only VM_MERGEABLE VMAs may
> contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
> rmap walks) relies on related properties: for example that a KSM folio
> is always mapped at rmap_item->address, also in child processes.
> 
> We ignored one scenario: when unmerging, break_ksm() skips swap entries.
> If the KSM folio is still in the swap cache, swapping it in after
> clearing VM_MERGEABLE will map the KSM folio in a VMA without
> VM_MERGEABLE.
> 
> Consequently, rmap walks can miss such folio mappings, resulting in
> the KSM folio no longer being reclaimable or migratable.
> 
> Worse, until ksmd notices that VM_MERGEABLE was cleared and drops the
> rmap_item of the process, rmap walks still look for the KSM folio at the
> old address. If the rmap_item belongs to the parent process instead,
> that will never happen. If the process calls mremap() while the kernel
> is migrating the KSM folio, mremap() moves the migration entry that
> try_to_migrate() installed, and remove_migration_ptes() will not find it
> at its new address. Once migration frees the source folio, the moved PTE
> still holds a migration entry that refers to the freed, and possibly
> already reused, folio: the next access through that PTE will hang, or
> worse.
> 
> Let's fix it by copying KSM folios during swap-in if the VMA lacks
> VM_MERGEABLE, like we already do while KSM_RUN_UNMERGE is set.
> 
> Note that mremap() in a VM_MERGEABLE VMA can similarly move a swap entry
> of a KSM folio, as break_ksm() skips swap entries. But in that case,
> rmap walks will find the KSM folio again once ksmd scanned the new
> address, and we cannot end up with a stale migration entry, so we'll
> leave that for another day.
> 
> This has medium urgency, as an unprivileged process can trigger a
> use-after-free if KSM is enabled.
> 
> Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: code cleanups; clarify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I could reproduce a stale KPF_KSM flag through some convoluted
interactions with vmsplice, swap, and toggling ksm.  This patch
does fix that.

In theory this could generate a UAF or the hang as suggested, but
I couldn't find a way to reproduce that.

This otherwise does seem fine.  I am now a little worried that
toggling KSM can generate some other degenerate race conditions
that aren't otherwise covered (haven't looked at the other ksm
patches yet).

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

