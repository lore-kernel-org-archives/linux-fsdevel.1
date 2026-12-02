Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237827;
	b=Vc1xaE94ngX3EbdUTx4qq2UwAzduJqQYY6u6YJSAN13u2fEYnT0gZnB5s+Z/XaHYR2yf
	 cqpLXW7FcHDKB1OMe4NWblmptAnaZtXmqlCvPAmY68iAr97mUtmN8zgNmzjxyJBQjRZre
	 YvGv/VNFfGteYZ8bwTwi/057kpCoAinpV808yxODtiMfHLp/dp2yU27typMDbyR6v8EQp
	 Eh0vcamFQvJ6Lj4bdyjRcoCedmkSK2YrPIR/V8f6OTSWkoHe4B3ydmog33Q+FYobUWOjd
	 frkHm4vFMSFJATppoSAiKwd3dkcIbURJfVfV8AYh5G+GHZtQtg8AICJDkPL8f83n57w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9x/+sF6du1DMqiHjYKQ+7ZH6cyuvbvgXFHHW7ag/jWA=;
	b=KzDQXe9HQpmitfm+GFMlMEXBgWG/S/mIv/uj8sW93o4reWVw+fJ5W0jlGs3j7Xu+yOQx
	 lwKyB9EbFeYrR6W0PSoaArPXzsjVva4zpfnIis6FitsqUaz4SAxyHo/N8FTk8F8VRrftA
	 WYEv2pxSvGgh9DQE1tLmTthEuk794+6Y15L4gXin/kqLSELgQHRbpV3johCfVbacDSnVS
	 JoJkPOJszcA9qe6alZjYnKRrm81Nn9qV6QXZHCswmQaz+xic+icPMdM5vI5sMKzkiH5Vx
	 TJYCFULLfXJal4+7oVUgj2rwUR7DADw7tGICAhXlb9LjNNCjA14e318pZTJVy3MDRIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwXu3OzO;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5EA606A335
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 18:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5EA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwXu3OzO
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6d68de53053so10302244eaf.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 10:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796237826; x=1796842626; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9x/+sF6du1DMqiHjYKQ+7ZH6cyuvbvgXFHHW7ag/jWA=;
        b=zwXu3OzOZKT8gbr4ZyI89UVObO5jrboz3SS7IGG6FTOLbB4+jaqk7RZ1GYsUwIq3wM
         QgLFKib6lJF8cwAKWoxz3NIz30i+v7KpKcEZ1JCT6YOmtifb1gC7khneBJ4OCRkdLCMd
         qRI/ZZ3KyMDPrBe99Zfs9fkEwQ3ehbvszWp8UtpOp47yTId6mbgYjtKw6ZQwSF7U1PUj
         isPApqMDEbqu46+yJn9qXLhibrw6A+V1gN3ljCur6V89dhNBgxfn/JsWZ8VblSZ/tMpW
         6s8fzVBx5WogsvKUe3Tzkmw2mDezmIRkZHmKHvs6gJNlTI/sCgvMhIHMhyazCN4xlBQp
         b20Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237826; x=1796842626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x/+sF6du1DMqiHjYKQ+7ZH6cyuvbvgXFHHW7ag/jWA=;
        b=emlmyJeaJFbVfNtVIE6PGtxJahmSX5O1YtwVdUJdtte55/4ReYE8hy0uHGUjnTfjd0
         PrPtCMEjQWOLUpF+kSRfcMtOTg40eaPEz1XhyDOTE9joiSLmxxctSBQyEXNYvWvTAF7j
         zizSwJ/l/NwVYr+4ZcH561UK+nZ7Yi1ngjN6eqN0JAvuh8P1F5jQRWzbCE9nXx+V7E64
         cKmDaNEC1uSwmlCX0JmDBXxkpP9/pOnOy0N53isW9/2JHbFOIlo+7zrIuq/1UIVJvsC7
         e6h6UuXu9WeQWFNDFSNJ2TSgbFxdrC4/UAbYV9TkuQgMBtFvl/YFx/yGrX75qXmceia4
         c2KQ==
X-Forwarded-Encrypted: i=1; AL+hErHktttPks9Tyj7IuyH6ah4/WKB6/3BVO9DpyDUu8pwxIpl1gQVupSEqnZLC6MewtmMzWv1y9kmj3RVzKJbh@vger.kernel.org
X-Gm-Message-State: APuU4Z8khyvCd/oKqir6ok5J3GNCVv+tUdNAp5asaTTP1LW/LN5RhSwR
	qNAnNi3cbqFP15vZORNwQjb4BIZe33z4AbSxRGJuH3KX6hxm1BXLAAD+
X-Gm-Gg: AZFdTZcmy9n0b7G/V7BUcq3Fj5FRvRwkGeI5rCDWpVwPY6ov5tHUbwr0jZV4IX6ogEI
	xFWeNtvLuHOQzTK+n0cb8JSEDpOInAVXDnufNOI+qI7m37Mug1gQjx9MXrXsasb1L4TVF9DR2yi
	IlbiZMsKZ70XmFoi+/yzahq2F38Hq8NJvOG04yDBq8VulGHb+Nq5sgfvBhjsOVts1t/D1f+aDfx
	EeK+D8Pojhn8hIzF2ag5ps0DSb0nyytCnxvI3P1boZ10nTJXI3ImyCjwlhSV65UCHDEUouOPm28
	lcqRlBwvVlNuEuCDJ4mIKMlZOGKelOOKY23KQXu7rTlucuf+N2NJeUnKPqRUIKS3ErcaRczthTe
	iVsJMHo5GjHk9e/Z5BhS+m68z6+lkhGy3N1e2Yt8Mlpt7sMVDbLjpi8QRP1eX0iQnDiOvcdGsSL
	ISO8uabwfyMNKDkLNNQWV+6N1oAicl+IafWbeqAGOwWses/3H4riytwUSVciX9jeKDvp++mXQBZ
	atruaFjgdTLN0sFy+I3mwxlUdz3UceHbhycx3+6/5XlLbH7qxjvF85Jt6g3MgNiVDPTgNGUOE/h
	65jYDmzDk3sY8k2JijHBQFRJbO/7XyJJyTZgnR8YW4a+5MWaG0mwMkA3bnVhg4ePfnZVnqp4mrI
	RTSxe
X-Received: by 2002:a05:6820:c2cf:20b0:6f5:217:b0a2 with SMTP id 006d021491bc7-71b3920a765mr24247746eaf.12.1796237825678;
        Wed, 02 Dec 2026 10:57:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f784fsm29908544a34.16.2026.12.02.10.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:57:05 -0800 (PST)
Date: Wed, 2 Dec 2026 10:57:04 -0800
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
Message-ID: <20261202184825.2250433-2-joshua.hahnjy@gmail.com>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <aw2cCGYgk7XnIbv8@devbig011.atn3.facebook.com>
 <0b0086cf-456b-4db6-babf-3841c50845bb@kernel.org>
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
In-Reply-To: <0b0086cf-456b-4db6-babf-3841c50845bb@kernel.org>

On Tue, Dec 01, 2026 at 10:40:17AM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 16:55, Joshua Hahn wrote:
> > On Sun, Nov 29, 2026 at 11:06:56AM +0100, David Hildenbrand (Arm) wrote:
> >> kmalloc_nolock() must not wait for locks, including seqlocks.
> >> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> >> spinning is not allowed.
> >>
> >> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> >> mempolicy_slab_node() calls interleave_nodes() or
> >> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> >> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> >> functions with tsk->mems_allowed_seq"). The same applies to
> >> apply_strict_numa_policy() with slab_strict_numa.
> >>
> >> Consequently, a BPF program that allocates using kmalloc_nolock() within
> >> the write section of that seqcount, for example in
> >> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> >> the seqcount can then even sleep in atomic context.
> >>
> >> Let's fix it by passing whether spinning is allowed to
> >> mempolicy_slab_node(), simply using the local node for interleave
> >> policies if disallowed.
> >>
> >> While not perfect, it shouldn't matter in practice, is in line with
> >> !in_task() handling, and slab interleaving is best-effort either way,
> >> unless slab_strict_numa is set.
> > 
> > In general this one looks good to me but I just want to note that below,
> > we turn the strict slab_strict_numa into a best-effort case when
> > spinning is not allowed. Maybe something that is worth documenting?
> 
> Yes, probably, what would be the best place?

Maybe in Documentation/admin-guide/mm/slab.rst, right below the
slab_strict_numa section? Maybe just a sentence that the memory policies
are best-effort could be good enough:

 ``slab_strict_numa``
         Enables the application of memory policies on each
         allocation. This results in more accurate placement of
         objects which may result in the reduction of accesses
         to remote nodes. The default is to only apply memory
         policies at the folio level when a new folio is acquired
         or a folio is retrieved from the lists. Enabling this
         option reduces the fastpath performance of the slab allocator.
+	 Memory policies are still best-effort, and can be ignored and
+	 allocated from the local node in contexts that cannot spin.

> Meanwhile I figure out if we can drop mempolicy support for kmalloc_nolock()
> entirely.

Yeah, that sounds good to me too! It would also make the contract a bit
easier to follow as well. I had an AI agent look through to see when the
mempolicy is consulted, and I think without slab_strict_numa it's only
in get_from_any_partial() anyways. New slabs come from
alloc_frozen_pages_nolock() which just uses numa_node_id() :p

Thanks David, have a great day!
Joshua
