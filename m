Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062328;
	b=kToRyF4h770+JbYm/T3Lfba54+zfZxHRHUqhW+FWkC5vUqlcaoKE913eqhsp0s9LEgZ2
	 KIjEBCGYbU7mbzleBJ2iNmplIU0m1PpIqW+My00PWkNF7rGJ4ztyR/WyJSvFut2vIr3cZ
	 sz652JnaCx/3NU+xeVvZiwMprOtOAjpY29Qpr4oVsoyJXWnO1QwZp0HfKfChlKI8AbuUu
	 Ezp+n+Fs2sfT9KytREY9NHr/FAle0OQwOAEUAL2Xb6NZsHAPZd+kjCXvL6PXUxf9SweF+
	 z4hwQqo9Pw06aYX/Wbw1Te8xl+OYOz6Qxb4pSAj7HgTLP1JzPWbDvxVi9WAkUhT52vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
	b=S1briTu2N90xigtZ8J6dbE7handaC+ZrTXZmm0UX7e40esaaUcOQagjMt1gXlAGKSxRN
	 3KZ+GEYKmH6W/xTqfAICszJm8tK55q1CUyPWYLdtpqxJUzhTUl910VlHX3At2w8e45bHn
	 HpNvXHKJ3FPc3umMz50sIE0yuHLm9iY93+/lhee7f7ihpi1vvBB0htY8Na+8CmQzk6LzH
	 0wXegaJ7RUo3gCtbA9aXUqKm4JRv1/ZriddS1NYmBiUnMwkq76S6igfG4nLe51vxG6oq2
	 FYIdg5CS6RWsDXhCndYzWgi844P/VWci9QrlhR9Jkm3BaQnYVd9NLT3ISvMTao/4lQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b66pywA5;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31195606A320
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 18:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31195606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b66pywA5
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5ec690faf85so3804008e0c.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 10:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796062327; x=1796667127; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
        b=b66pywA58jJFlyDUrvCn6B4f0Eqj7t9VmrV633zEKhgwzBAtk01Lc4/I+Kp6gtt7jU
         zcNTEQ9/jKmH7Iv1wuybyq8GI58UaGVbpwqlwPOdYCCzsi0nkfh70zLFAOvurlP1NQBc
         J9p8IaJbGWVA/Wx2jpI2lFMh67n6ir7B7z1btykdexT+c5wNXUISYiiQhF8aVwROL3oV
         0nfz8WXpgxD+lSxA9f0EbgCYQzT1OpFrIswZjrIQJcHk1B8eDY1uYaBZGIWA+L7221PM
         uw93GtpXPSel4KLyvgUrcGt+j+RexgvDmN4IlYmFE9GB8QOmeGjAGSOuJbD2Ufp5lyrj
         3WZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062327; x=1796667127;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
        b=mSSORPLUUdjT+iuvgBYjFvBEM5CVYUYrg9ILi+dHpdGw8z+fBFFR/F8Vum5s94r7Sh
         sauTV77Wdw0dPmg3N0wRAAGzAaHeD0wX5K3GkMlmiFqdieBfXCVj6z6624z0ZlUSXwAL
         oV4mkFJ4fKW3JVOfiU/sMINdzhY+yExa6EQ+lOhkGOceLXPWLvszxkXxbWsXFXmn11vy
         eXONg8KImaCrQ9+fPJrcDUI0VQSNcpGBT/aXPu7t8slkt8Wgil7qtzekhH1iH+AJmxwe
         2ReudOKlOormkumiIyiR2+ut41LRtox/Bt1/GGkOMKXzq63elZ9qYe5msGOgaBI44zGv
         KB5Q==
X-Forwarded-Encrypted: i=1; AL+hErHniz2VcvKPddaFzP0DjXYMzPzS9BE6qSx5r1a2NGxWtps+9ihrQiQdknO5+VP5GepU/zwzdrYVihbLV8r0@vger.kernel.org
X-Gm-Message-State: APuU4Z96oJxStfzMlG5AXcGm8+tvnhctGsja4TFWkWxs+z7S5zrJ1HRt
	fCGOv2NFPcsamhDEAW14BGWaUsyudxnqquNDknSKXgBO31jN3rhY4HT+Ml8hVnJifas=
X-Gm-Gg: AZFdTZfpVvOtSRLAhAGZhqwgJek1BMghOMerWAQIRehQs8V0M2p15rexqk64Wh8ll4H
	QmuAspwPETxtx0yErzcPUs2Q6gpMA3+Q7vnIb2vsYyObv618Qm++dS0c79GHALFHuPc0det6YCh
	M1p5PyrvB1uKgYHpkEuQXjsDlavOkKm+lZd0TMQavRV1DlD97XVc5Y+PX3JTDeBaqfcWHq8T0tW
	jSxGXRkqd4IxaDUUOTtf1BL8J15/UJiEQj9wSDggeXQKqddi/3s4gkc/BC5c1OOXP3YPiwsoWkV
	W7oq3Rue+pN6UtypBd6WrMSeroNgYT4WKp9DoZfguwOpDELptw/LH7z2JkOvqlN9NB4AD45KkFT
	IbcrOI3XL7GFCPSF42yyIHYN17oH9pKADvQberVmmwXcV+FuSDwpR2SewRauxAXe+cfP9MDJYMk
	8AXy7kMNjnneMQEBtuNFnZX1kcBORET1siHP3D5Ob6Z/8xe1kVPfGOtG4QA1nO4oWgvEj+zRhRF
	VmWdJMH064Y2WdQTRvMJE8rUYU4mg6/XWPrg+xQtmsuK7xoRTDGHnEZEMAxX3WtNd79EsxBpIZl
	7VlQqCXmUo+2X+X49Qn2PMERDOmIGJQL+Wr/64aNU0I5uX41/QXfObt8XCFAxBiB784gb/J5G6X
	wgyuV/rc=
X-Received: by 2002:a05:6122:552:b0:5ce:d56f:efac with SMTP id 71dfb90a1353d-5ee8af6ef4bmr22545321e0c.21.1796062326379;
        Mon, 30 Nov 2026 10:12:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78880604sm289690801cf.24.2026.11.30.10.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:12:05 -0800 (PST)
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
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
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
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:12:03 -0500
Message-Id: <179606232333.412063.9827468608746549903.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> kmalloc_nolock() must not wait for locks, including seqlocks.
> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> spinning is not allowed.
> 
> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> mempolicy_slab_node() calls interleave_nodes() or
> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> functions with tsk->mems_allowed_seq"). The same applies to
> apply_strict_numa_policy() with slab_strict_numa.
> 
> Consequently, a BPF program that allocates using kmalloc_nolock() within
> the write section of that seqcount, for example in
> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> the seqcount can then even sleep in atomic context.
> 
> Let's fix it by passing whether spinning is allowed to
> mempolicy_slab_node(), simply using the local node for interleave
> policies if disallowed.
> 
> While not perfect, it shouldn't matter in practice, is in line with
> !in_task() handling, and slab interleaving is best-effort either way,
> unless slab_strict_numa is set.
>

Should we just blanket ignore mempolicy when spinning is not allowed?
If another mempolicy gets added later we have moles to whack.

I think then this just becomes a slub.c-only change where we ignore
mempolicy is spinning isn't allowed and always prefer local.

That also makes the behavior consistent - no-spin = no policy.

-- 
~Gregory

