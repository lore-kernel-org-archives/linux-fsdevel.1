Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133555;
	b=aPXuzB+Pzv65bynQaOOeJrJtcrNCspc43JaKnLypV8xdwkZiK+Hd6BpOuAMlP59sBaNC
	 wp1mJCPEraWz+S+OWvMiAlnWYQlAQgfz6csE6lK/S8p4jxmv0Mg4LrSnbMscKXhTGasmg
	 4AhjnVgZo/Nw6F3cGi+u8rp+B06ZG60STceLAepzjTzfzjTiqtrALzic5/MXIGlEwoGZg
	 HEzjaqWAWYugICgGBmeLMjsTiZ/XHrql0IdzDC36lf8Pg/dHl1Q2/2I83XjXBq9i6AKlR
	 lGOOQ6j/6M4hrnEEQx53Hmyb0RS0YZfFipEJl55C+VyuLbpGjTZgm+o9O9KTFLX0h0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=DgEYreYxtvlLxVB52sliEZ9SQLmDHsQxrEOjeI96fuk=;
	b=PUlJbc6qfUV89Rc2ce6l72jiN7QlKTgn9FTNVxR5BOezZqTDPyzODTKX4IgaOQxlV7O6
	 Gcakh7uDLf1FnRlBu4QJueq27sPnWhSb2ahTRyObu5bJ875g4RoyN7uVQdYbLfZkpXMnb
	 u8RACgUnmVtvBwQNaEMwFdttVTfCSpON7o/ngiCDP2+zZwVAbZMZn8NjLuVi8k8lIIk7W
	 0nBAE6csz0oB8Hl8EwlADOFmNaAHzZA4IBqIu/vmTkPx1QzdN5r+ad2Hp+Ik2BemOtH9O
	 iU0hXn1UcwRCEs9eq+XVYl+Du4uKpMwr7yFoNPIhq3rhkVcq7+Jgyt65XBWNESlKnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VCi+R+2s;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DD0606A327
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 13:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DD0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VCi+R+2s
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-920fed989b2so110631666d6.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 05:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133554; x=1796738354; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DgEYreYxtvlLxVB52sliEZ9SQLmDHsQxrEOjeI96fuk=;
        b=VCi+R+2si52O3+Pr0ZUMMfjWyovl/G2KG5+0TguZwz1gGaVQzpCsLmShXYB2Cbe22d
         I7sxYhAe8gBKNWwrNrO/o7o2cjTtnbujIViFXf7VcaAKqW2QyaYnx50Gb1V5SobluWY4
         FWP1YGJvX22H6pj77fWKCTmOkzZSSZBKKsJi/9G0HjEjMcvUduzGh6CeOI4XVmu+qAEU
         sVzv2DoCwrsw+nFsFVYwOHZXR+Si2HRvYL2Jozz9QwL4ocBDAwywvD12LMSlAXH8z319
         2WzbZPctxoM0KMKPKmi6Y+s/p3sS4uHAWu//GHbi8fq62gMBDb42dWvyoNXvZ5pVhIrQ
         3xNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133554; x=1796738354;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DgEYreYxtvlLxVB52sliEZ9SQLmDHsQxrEOjeI96fuk=;
        b=F//3jmPKN3oIuaPttvz/czT/tZq0DJw77+W3X6oxnBdTPqbh9Utzkqn0zPQ1b14xng
         ogx2drd3cF1G1p3QBy68lmEEB1l4csqedZDaJII/4bLLNs9Q4Be+2Q7SEaESigNkT4K5
         CVotC3uba/hiRfEpc3knB1QlZmuVSVuWbRZdR3824I7emQyvhE6mFoDrxFx0FlV2MbbN
         eAsA85HUSAPmTPMazJgrMAvN5H8Wp9Tz396wbvnYzwqNTSYbL6onj0tnRlyc9Px83mmI
         ux6gr9gH/7z1d+f+5HX05Q13B9GZnqU0THbh9j44RFjJKafvE3oM5w0FLznaO/zW9Gp9
         385w==
X-Forwarded-Encrypted: i=1; AL+hErF7MDfSJWFLhEMYBC4VKG7HED+Bb48tTfo/J2MCX2TzMJN4E0NBYUwdO0E1enpWv8nhqCh0U46bpH4aVzGs@vger.kernel.org
X-Gm-Message-State: APuU4Z/OJmWC3w7Nzl9wbxzwOHrAQ+VGDxEn9bxetFo8DfUKmtbANtnk
	8bX0wJGEc4/8ynzgjXvuZ01WKu5ewtLYahokfjV5n7WUO5VtwCwvg9zTrCXr/aqkt0A=
X-Gm-Gg: AZFdTZdvV9/vU+F5ze0oiBL4EGenOcmObkMhx/kzxIwY7gMZymWmqU7d0i5mZnjARWI
	iZ9Oe905FaeCA0RDCCqVOw+tzkbxr8s0V5G68fYti4DTt978+T4jHYNqIR46IH5byf9vxxrjQKx
	mWZn7XNuZ+WfyWc0fuJlHKqJmgXJblZT8lmrFfxlnMlD1+rBi5LV7dGsfrs02H5QUjhGeU0QsH4
	+0Cwdcw5/J4imTmEGaBpbQ9J2YawFd7QFMesbdKZ6PaM769s2xkMSM4mRP8uHTYpqXnDLd+i45k
	U1ilOTplDchYWIeIqbGEIpSZorgi2LDQMeEoQSy3P9ZVERUBoU03B3KKo3+0mBQEJ04+qzPgCOb
	Ja6EjLKdM4elvrWdfUqoCGWFZsgVbneTexFrwGfojk6Br7JTrXzVF/y4t0wqvmZjR/baLHspqwW
	eGcwZj7gDtP8dEyNHehzgGcsCdFB9r5ht1jDrAwvYKMvtuvtmjDwjVA0Utc48mA+/9k6DhgRwCN
	BZsBHHdAnDkU4cFUNlwC4PjZhA80mCMdG9prsDt01PDLT8bXeUT2RRjox3Z+uTSQCdzf+p/nDwF
	p1c5BVgvu3BqNp2vG+dS5bP1ZZLq7w3zvW5Lrw9hFjoa1RRD6suOuCPaJAyZC+NyT42KSKeF1A1
	3q/pzwkLcOrOe+sDp6eQAg70mPdy8
X-Received: by 2002:ad4:5d48:0:b0:921:6668:9f4b with SMTP id 6a1803df08f44-9216668ad70mr485119286d6.43.1796133553841;
        Tue, 01 Dec 2026 05:59:13 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm319533876d6.45.2026.12.01.05.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:59:13 -0800 (PST)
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
To: Harry Yoo <harry@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, Hugh Dickins <hughd@google.com>, 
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
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@hansenpartnership.com>, 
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
In-Reply-To: <aw7BfOwVJ0ghUIHT@minisforum>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <aw7BfOwVJ0ghUIHT@minisforum>
Date: Tue, 01 Dec 2026 08:59:11 -0500
Message-Id: <179613355111.412063.15718514507935111070.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 13:13 +0000, Harry Yoo wrote:
> On Tue, Dec 01, 2026 at 12:44:35PM +0100, Vlastimil Babka (SUSE) wrote:
> > On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> > Gregory Price (Meta) wrote:
> > >> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> > >>> kmalloc_nolock() must not wait for locks, including seqlocks.
> > >>> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> > >>> spinning is not allowed.
> > >>>
> > >>> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> > >>> mempolicy_slab_node() calls interleave_nodes() or
> > >>> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> > >>> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> > >>> functions with tsk->mems_allowed_seq"). The same applies to
> > >>> apply_strict_numa_policy() with slab_strict_numa.
> > >>>
> > >>> Consequently, a BPF program that allocates using kmalloc_nolock() within
> > >>> the write section of that seqcount, for example in
> > >>> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> > >>> the seqcount can then even sleep in atomic context.
> > >>>
> > >>> Let's fix it by passing whether spinning is allowed to
> > >>> mempolicy_slab_node(), simply using the local node for interleave
> > >>> policies if disallowed.
> > >>>
> > >>> While not perfect, it shouldn't matter in practice, is in line with
> > >>> !in_task() handling, and slab interleaving is best-effort either way,
> > >>> unless slab_strict_numa is set.
> > >>>
> > >>
> > >> Should we just blanket ignore mempolicy when spinning is not allowed?
> > >> If another mempolicy gets added later we have moles to whack.
> > > 
> > > Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> > >>
> > >> I think then this just becomes a slub.c-only change where we ignore
> > >> mempolicy is spinning isn't allowed and always prefer local.
> > >>
> > >> That also makes the behavior consistent - no-spin = no policy.
> > > 
> > > I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> > > this?
> > 
> > I think it's fine. kmalloc_nolock() are usually bpf allocations from
> > tracepoints/probes that do their own thing not related to the main code
> > and its policies.
> 
> I don't have a good answer to "should BPF programs follow the task's
> mempolicy or have their own memplicy".
>

If you want my real opinion - I think we should kill task mempolicies
and instead convert set_mempolicy() to change a task's VMA policies.

I don't think allowing a task-wide mempolicy to drive kernel allocations
is any definition of sane for a variety of reasons.

-- 
~Gregory

